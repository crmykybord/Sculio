Sculio = Sculio or {}
Sculio.seeking_gen = Sculio.seeking_gen or 0
Sculio.seeking_remaining = Sculio.seeking_remaining or 0

-- Use to destroy jokers (duh) joker_type_destroyed; used by Impossible Stairs, Gumball, Crooked, Red Dacca and Joker Hazard
function Sculio.destroy_joker(card)
  G.E_MANAGER:add_event(Event({
    func = function()
      play_sound('tarot1')
      card.T.r = -0.2
      card:juice_up(0.3, 0.4)
      card.states.drag.is = true
      card.children.center.pinch.x = true
      G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, blockable = false,
        func = function()
          if SMODS and SMODS.calculate_context then
            SMODS.calculate_context({ joker_type_destroyed = true, card = card })
          end
          G.jokers:remove_card(card)
          card:remove()
          card = nil
          return true
        end
      }))
      return true
    end
  }))
end

-- Add a sold/scored card's Edition bonus to Figurine or Puck; return the displayed gain.
function Sculio.absorb_edition(target_card, sold_card, bonus_mult)
  local ed = sold_card and sold_card.edition
  if not ed then return nil end
  local ed_key = ed.type or ed.key
  local ed_center = G.P_CENTERS[ed_key] or G.P_CENTERS['e_' .. ed_key]
  if not ed_center then return nil end
  local cfg = ed_center.config or {}
  local bonus = bonus_mult or 1
  target_card.ability.extra = target_card.ability.extra or {}
  if cfg.chips and cfg.chips > 0 then
    local gain = cfg.chips * bonus
    target_card.ability.extra.chips = (target_card.ability.extra.chips or 0) + gain
    return localize({ type = 'variable', key = 'a_chips', vars = { gain } })
  elseif cfg.mult and cfg.mult > 0 then
    local gain = cfg.mult * bonus
    target_card.ability.extra.mult = (target_card.ability.extra.mult or 0) + gain
    return localize({ type = 'variable', key = 'a_mult', vars = { gain } })
  elseif cfg.x_mult and cfg.x_mult > 1 then
    local gain = (cfg.x_mult - 1) * bonus
    target_card.ability.extra.x_mult = (target_card.ability.extra.x_mult or 1) + gain
    return '+ ' .. localize({ type = 'variable', key = 'a_xmult', vars = { gain } })
  elseif (cfg.x_chips and cfg.x_chips > 1) or (cfg.Xchips and cfg.Xchips > 1) then
    local xchips_val = cfg.x_chips or cfg.Xchips
    local gain = (xchips_val - 1) * bonus
    target_card.ability.extra.x_chips = (target_card.ability.extra.x_chips or 1) + gain
    return '+ ' .. localize({ type = 'variable', key = 'a_xchips', vars = { gain } })
  end
  return nil
end

-- Mod-wide calculate hook: tracks run state and handles mechanics shared across cards.
function Sculio:calculate(context)
  Sculio.maybe_apply_xchips_texts()

  -- Droste Effect: keep Inverted Arcana pack size/choices in sync (survives reloads)
  -- Orange Seal: one free reroll per seal in the deck, topped up when the shop opens
  if context.starting_shop then
    Sculio.apply_droste_bonus()
    Sculio.grant_orange_rerolls()
  end

  -- The Sane: remember the last Inverted Tarot used
  if context.using_consumeable and context.consumeable and context.consumeable.ability
      and context.consumeable.ability.set == 'inverted_tarot_sculio' then
    G.GAME.Sculio_last_inverted = context.consumeable.config.center_key
  end

  if context.press_play and G.hand and G.hand.highlighted then
    local smeared = 0
    for _, c in ipairs(G.hand.highlighted) do
      if SMODS.has_enhancement(c, 'm_Sculio_smeared') then smeared = smeared + 1 end
    end
    if smeared >= 2 then
      play_sound('tarot1')
      for _, c in ipairs(G.hand.highlighted) do
        if SMODS.has_enhancement(c, 'm_Sculio_smeared') then
          c:set_debuff(true)
          if c.debuff then c.ability.Sculio_smeared_doom = true end
        end
      end
    end
  end

  if context.destroy_card and context.destroy_card.ability
      and context.destroy_card.ability.Sculio_smeared_doom then
    context.destroy_card.ability.Sculio_smeared_doom = nil
    return { remove = true }
  end

  -- The Atoned / Rebirth: remember modifiers of the last destroyed card
  if context.remove_playing_cards and context.removed then
    for _, c in ipairs(context.removed) do
      Sculio.remember_destroyed(c)
    end
  end

  -- Track globally so a newly acquired Handheld can use earlier enhancements.
  if context.setting_ability and context.other_card and context.new ~= context.old then
    local center = G.P_CENTERS[context.new]
    if center and center.set == 'Enhanced' then
      G.GAME.Sculio_last_enhancement = context.new
    end
  end
  if context.playing_card_added and context.cards then
    for _, c in ipairs(context.cards) do
      if type(c) == 'table' and c.ability and c.ability.set == 'Enhanced' and c.config and c.config.center then
        G.GAME.Sculio_last_enhancement = c.config.center.key
      end
    end
  end

  -- Mercy: remember every Joker sold or destroyed this run
  if context.card and context.card.ability and context.card.ability.set == 'Joker'
      and context.card.config and context.card.config.center_key
      and (context.selling_card or context.joker_type_destroyed) then
    local pool = G.GAME.Sculio_mercy_pool or {}
    G.GAME.Sculio_mercy_pool = pool
    pool[#pool + 1] = context.card.config.center_key
  end

  -- Sheriff: count every boss blind defeated this run, even before owning it
  if context.end_of_round and context.main_eval and not context.game_over and context.beat_boss then
    G.GAME.Sculio_bosses_beaten = (G.GAME.Sculio_bosses_beaten or 0) + 1
  end

  -- The Mundane: track all money spent during the current Ante
  if context.ante_change and context.ante_change ~= 0 then
    G.GAME.Sculio_ante_spend = 0
  elseif context.money_altered and context.amount and context.amount < 0 then
    G.GAME.Sculio_ante_spend = (G.GAME.Sculio_ante_spend or 0) - context.amount
  end

end

-- SMODS reset hook: clear run state at run start and reapply Droste's pack bonus.
function Sculio.reset_game_globals(run_start)
  Sculio.seeking_gen = 0
  Sculio.seeking_remaining = 0
  if run_start then
    -- The Sane starts with itself in its own pool, so the first copy works
    G.GAME.Sculio_last_inverted = 'c_Sculio_sane'
    G.GAME.Sculio_mercy_pool = {}
    G.GAME.Sculio_bosses_beaten = 0
    -- Antumbra's gate starts at level 1; Orange Seal's reroll ledger at 0
    G.GAME.Sculio_antumbra_uses = 0
    G.GAME.Sculio_orange_granted = 0
  end
  Sculio.apply_droste_bonus()
end

-- Return the Joker keys Mercy can copy: every Joker sold or destroyed this run.
function Sculio.mercy_pool()
  return (G.GAME and G.GAME.Sculio_mercy_pool) or {}
end

-- Check whether an installed Edition grants XChips before changing Figurine/Puck text.
Sculio._xchips_edition_cache = nil
function Sculio.xchips_editions_exist()
  local n = 0
  for _ in pairs(G.P_CENTERS or {}) do n = n + 1 end
  local cache = Sculio._xchips_edition_cache
  if cache and cache.n == n then return cache.found end
  local found = false
  for _, center in pairs(G.P_CENTERS or {}) do
    if center.set == 'Edition' and center.config then
      local cfg = center.config
      if (cfg.x_chips and cfg.x_chips > 1) or (cfg.Xchips and cfg.Xchips > 1)
        or (cfg.h_x_chips and cfg.h_x_chips > 1) then
        found = true
        break
      end
    end
  end
  Sculio._xchips_edition_cache = { n = n, found = found }
  return found
end

Sculio._stat_text_init_done = Sculio._stat_text_init_done or {}
-- Swap Figurine/Puck descriptions once per language when an XChips Edition exists.
function Sculio.maybe_apply_xchips_texts()
  local lang = (G.SETTINGS and G.SETTINGS.language) or 'en-us'
  if Sculio._stat_text_init_done[lang] or not Sculio.xchips_editions_exist() then return end
  local desc = G.localization and G.localization.descriptions and G.localization.descriptions.Joker
  if not desc then return end
  local alts = {
    j_Sculio_figurine = 'j_Sculio_figurine_xchips',
    j_Sculio_puck = 'j_Sculio_puck_xchips',
  }
  local all_applied = true
  for key, alt_key in pairs(alts) do
    local alt = desc[alt_key]
    if desc[key] and alt and alt.text and alt.text_parsed then
      desc[key].text = copy_table(alt.text)
      desc[key].text_parsed = copy_table(alt.text_parsed)
    else
      all_applied = false
    end
  end
  if all_applied then Sculio._stat_text_init_done[lang] = true end
end

-- Safely ask another center's in_pool callback; used by Fake ID, Mouse Art and The Twilight.
function Sculio.in_pool(center)
  if not center or type(center.in_pool) ~= 'function' then return true end
  local ok, res = pcall(center.in_pool, center, {})
  return ok and res ~= false
end

-- Create one or more centers in an area; used by The Sane, Cartomante, Hoarder, Eerie Statue and Evidence Board.
function Sculio.create_center_card(center_key, area, n, seed, no_delay)
  n = n or 1
  seed = seed or 'sculio_create'
  local center = G.P_CENTERS[center_key]
  if not center then return end
  local set = center.set or 'Tarot'
  for i = 1, n do
    G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.4, func = function()
      if area.config.card_limit > #area.cards then
        play_sound('timpani')
        local new_card = SMODS.create_card({ set = set, area = area, key = center_key, key_append = seed .. i })
        new_card:add_to_deck()
        area:emplace(new_card)
      else
        if sendDebugMessage then sendDebugMessage('Sculio: create_center_card skipped, no space for ' .. tostring(center_key), 'SCULIO') end
      end
      return true
    end }))
  end
  if not no_delay then delay(0.45 * n) end
end

-- Inverted Tarot helpers: pool used by Cartomante and Regicide, counterparts used by The Sane and Eerie Statue.
function Sculio.inverted_pool()
  local pool = {}
  for key, center in pairs(G.P_CENTERS) do
    if center.set == 'inverted_tarot_sculio' then
      pool[#pool + 1] = key
    end
  end
  return pool
end

-- Apply/remove Droste's extra card and choice to registered and already-open packs.
function Sculio.apply_droste_bonus()
  local wanted = (G.GAME and G.GAME.used_vouchers and G.GAME.used_vouchers['v_Sculio_droste_effect']) and 1 or 0
  for _, center in pairs(G.P_CENTERS or {}) do
    if center.Sculio_base_extra then
      center.config.extra = center.Sculio_base_extra + wanted
      center.config.choose = center.Sculio_base_choose + wanted
    end
  end
  for _, card in ipairs((G.shop_booster and G.shop_booster.cards) or {}) do
    local center = card.config and card.config.center
    if center and center.Sculio_base_extra and card.ability then
      card.ability.extra = center.Sculio_base_extra + wanted
      card.ability.choose = center.Sculio_base_choose + wanted
    end
  end
end

-- Whether the Distorted Flow voucher is active; shared by Inverted cards and altered Enhancements.
function Sculio.distorted()
  return (G.GAME and G.GAME.used_vouchers and G.GAME.used_vouchers['v_Sculio_distorted_flow']) and true or false
end

Sculio.distorted_max = { c_Sculio_scholar = 3, c_Sculio_exiled = 3, c_Sculio_apostate = 3, c_Sculio_pikeman = 3, c_Sculio_weakness = 5, c_Sculio_atoned = 5, }

-- Return the active Inverted Tarot's maximum target count; used by consumables and Wheel.
function Sculio.max_highlighted(card)
  local base = card.ability.consumeable.max_highlighted or 0
  local override = Sculio.distorted() and Sculio.distorted_max[card.config.center_key]
  if base > 0 and override then return override end
  return base
end

-- Map each Inverted Tarot to its vanilla counterpart.
Sculio.inverted_counterparts = {
  c_Sculio_sane = 'c_fool', c_Sculio_scholar = 'c_magician', c_Sculio_secularist = 'c_high_priestess', c_Sculio_exiled = 'c_empress',
  c_Sculio_regicide = 'c_emperor',  c_Sculio_apostate = 'c_hierophant', c_Sculio_adversaries = 'c_lovers',  c_Sculio_pikeman = 'c_chariot',
  c_Sculio_mundane = 'c_hermit', c_Sculio_immutable_wheel = 'c_wheel_of_fortune',  c_Sculio_weakness = 'c_strength',
  c_Sculio_atoned = 'c_hanged_man', c_Sculio_rebirth = 'c_death', c_Sculio_impatient = 'c_temperance',  c_Sculio_archangel = 'c_devil',
  c_Sculio_siege = 'c_tower', c_Sculio_collapse = 'c_star', c_Sculio_eclipse = 'c_moon',  c_Sculio_twilight = 'c_sun',
  c_Sculio_mercy = 'c_judgement', c_Sculio_cave = 'c_world',
}

-- Get the vanilla Tarot paired with an Inverted Tarot (The Sane/Eerie Statue).
function Sculio.counterpart(center_key)
  return Sculio.inverted_counterparts[center_key]
end

-- Get the Inverted Tarot paired with a vanilla Tarot (Eerie Statue).
function Sculio.inverted_counterpart(vanilla_key)
  for inverted, vanilla in pairs(Sculio.inverted_counterparts) do
    if vanilla == vanilla_key then return inverted end
  end
end

-- Select the localization key variant shown when Distorted Flow is active.
function Sculio.distorted_key(self)
  return Sculio.distorted() and (self.key .. '_distorted_flow') or self.key
end

-- Save the last Inverted Tarot used so The Sane can copy it.
function Sculio.track_inverted_use(card)
  G.GAME.Sculio_last_inverted = card.config.center_key
end

-- Check whether the current UI permits selecting cards from hand.
function Sculio.hand_selection_state()
  return G.STATE == G.STATES.SELECTING_HAND
    or G.STATE == G.STATES.TAROT_PACK
    or G.STATE == G.STATES.SPECTRAL_PACK
    or G.STATE == G.STATES.PLANET_PACK
    or G.STATE == G.STATES.SMODS_BOOSTER_OPENED
end

-- Animate a hand upgrade for Jokerium/Blue Comet; nil hand_key upgrades every hand.
function Sculio.queue_hand_level_animation(eff_card, hand_key, levels, show_message)
  if show_message then
    G.E_MANAGER:add_event(Event({
      func = function()
        card_eval_status_text(eff_card, 'extra', nil, nil, nil,
          { message = localize('k_upgrade_ex'), colour = G.C.FILTER })
        return true
      end
    }))
  end
  G.E_MANAGER:add_event(Event({
    trigger = 'after',
    func = function()
      if hand_key then
        update_hand_text({ sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.3 },
          { handname = localize(hand_key, 'poker_hands'), chips = G.GAME.hands[hand_key].chips,
            mult = G.GAME.hands[hand_key].mult, level = G.GAME.hands[hand_key].level })
      else
        update_hand_text({ sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.3 },
          { handname = localize('k_all_hands'), chips = '...', mult = '...', level = '' })
      end
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.2,
        func = function()
          play_sound('tarot1')
          eff_card:juice_up(0.8, 0.5)
          G.TAROT_INTERRUPT_PULSE = true
          return true
        end
      }))
      update_hand_text({ delay = 0 }, { mult = '+', StatusText = true })
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.9,
        func = function()
          play_sound('tarot1')
          eff_card:juice_up(0.8, 0.5)
          return true
        end
      }))
      update_hand_text({ delay = 0 }, { chips = '+', StatusText = true })
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.3,
        func = function()
          play_sound('tarot1')
          eff_card:juice_up(0.8, 0.5)
          G.TAROT_INTERRUPT_PULSE = nil
          return true
        end
      }))
      update_hand_text({ sound = 'button', volume = 0.7, pitch = 0.9, delay = 0 }, { level = '+' .. levels })
      delay(1.3)
      if hand_key then
        level_up_hand(eff_card, hand_key, true, levels)
      else
        for k in pairs(G.GAME.hands) do
          level_up_hand(eff_card, k, true, levels)
        end
      end
      update_hand_text({ sound = 'button', volume = 0.7, pitch = 1.1, delay = 0 },
        { mult = 0, chips = 0, handname = '', level = '' })
      return true
    end
  }))
end

-- Count qualifying drawn cards and return how many threshold payouts a mineral Joker triggers.
function Sculio.mineral_drawn(card, context, suit)
  local drawn_cards = context.hand_drawn or context.other_drawn
  if not drawn_cards or context.blueprint then return 0 end
  local drawn = 0
  for _, c in ipairs(drawn_cards) do
    if not c.debuff and not SMODS.has_no_suit(c)
        and (SMODS.has_any_suit(c) or c:is_suit(suit)) then
      drawn = drawn + 1
    end
  end
  if drawn == 0 then return 0 end
  local extra = card.ability.extra
  extra.count = (extra.count or 0) + drawn
  local triggers = math.floor(extra.count / extra.threshold)
  extra.count = extra.count % extra.threshold
  return triggers
end

-- Animate flipping target cards, apply the effect between flips, then clear the selection.
function Sculio.flip_highlighted(card, cards, apply_fn)
  if card then
    G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.4, func = function()
      play_sound('tarot1')
      card:juice_up(0.3, 0.5)
      return true
    end }))
  end

  for i = 1, #cards do
    local c = cards[i]
    local percent = 1.15 - (i - 0.999) / (#cards - 0.998) * 0.3
    G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.15, func = function()
      c:flip()
      play_sound('card1', percent)
      c:juice_up(0.3, 0.3)
      return true
    end }))
  end

  delay(0.2)

  G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.1, func = function()
    if apply_fn then apply_fn() end
    return true
  end }))

  for i = 1, #cards do
    local c = cards[i]
    local percent = 0.85 + (i - 0.999) / (#cards - 0.998) * 0.3
    G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.15, func = function()
      c:flip()
      play_sound('tarot2', percent)
      c:juice_up(0.3, 0.3)
      return true
    end }))
  end

  G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.2, func = function()
    G.hand:unhighlight_all()
    return true
  end }))
end

-- Shared can_use gate for consumables that target highlighted cards.
function Sculio.can_select(card)
  return Sculio.hand_selection_state()
    and #G.hand.highlighted >= (card.ability.consumeable.min_highlighted or 1)
    and #G.hand.highlighted <= (Sculio.max_highlighted(card) or 5)
end

-- Apply a callback to up to n highlighted cards with the shared flip animation.
function Sculio.apply_highlighted(apply_fn, n, card)
  local cards = {}
  for i = 1, math.min(#G.hand.highlighted, n or #G.hand.highlighted) do
    cards[#cards + 1] = G.hand.highlighted[i]
  end
  Sculio.flip_highlighted(card, cards, function()
    if apply_fn then apply_fn(cards) end
  end)
end

-- Set an Enhancement on up to n highlighted cards (used by Inverted Tarots).
function Sculio.enhance_highlighted(enh_key, n, card)
  Sculio.apply_highlighted(function(cards)
    for _, c in ipairs(cards) do
      c:set_ability(G.P_CENTERS[enh_key], false)
    end
  end, n, card)
end

-- Save the last destroyed playing card's Enhancement, Seal and Edition for The Atoned/Rebirth.
function Sculio.remember_destroyed(card)
  if type(card) ~= 'table' or not card.base then return end
  G.GAME.Sculio_last_destroyed = {
enhancement = (card.config.center_key ~= 'c_base') and card.config.center_key or nil,
seal = card.seal,
edition = card.edition and copy_table(card.edition) or nil,
}
end

-- Apply one Enhancement, Seal or Edition selected for The Atoned/Rebirth.
function Sculio.apply_modifier(target, picked)
  if not picked then return false end
  if picked.kind == 'enhancement' and G.P_CENTERS[picked.value] then
    target:set_ability(G.P_CENTERS[picked.value], false)
  elseif picked.kind == 'seal' then
    target:set_seal(picked.value, true)
  elseif picked.kind == 'edition' then
    target:set_edition(copy_table(picked.value), true)
  else
    return false
  end
  target:juice_up(0.3, 0.5)
  return true
end

-- Convert an Edition table/key into the center key needed for localization.
local function edition_center_key(edition)
  if type(edition) ~= 'table' then return edition end
  local key = edition.type or edition.key
  if key then return key end
  for k, v in pairs(edition) do
    if v == true or (type(v) == 'number' and v > 0) then return 'e_' .. k end
  end
end

-- Localize one saved modifier's name for The Atoned.
function Sculio.modifier_label(mods, kind)
  if not mods then return nil end
  if kind == 'enhancement' and mods.enhancement then
    return localize { type = 'name_text', key = mods.enhancement, set = 'Enhanced' }
  elseif kind == 'seal' and mods.seal then
    return localize { type = 'name_text', key = tostring(mods.seal):lower() .. '_seal', set = 'Other' }
  elseif kind == 'edition' and mods.edition then
    local key = edition_center_key(mods.edition)
    if key then
      if key:sub(1, 2) ~= 'e_' then key = 'e_' .. key end
      return localize { type = 'name_text', key = key, set = 'Edition' }
    end
  end
end

-- Return cards currently held with an Edition; used by The Collapse.
function Sculio.edition_in_hand()
  local targets = {}
  for _, c in ipairs(G.hand and G.hand.cards or {}) do
    if c.edition then targets[#targets + 1] = c end
  end
  return targets
end

-- Return held cards without an Edition; used by The Collapse and Quincunx.
function Sculio.blank_in_hand()
  local targets = {}
  for _, c in ipairs(G.hand and G.hand.cards or {}) do
    if not c.REMOVED and not c.edition then targets[#targets + 1] = c end
  end
  return targets
end

-- Count cards of a suit, including wild cards; used by the suit-counting Inverted Tarots.
function Sculio.count_suit_deck(suit)
  local count = 0
  for _, c in ipairs(G.playing_cards or {}) do
    if c.base.suit == suit or SMODS.has_any_suit(c) then count = count + 1 end
  end
  return count
end

-- Immutable Wheel: one exceptions table. `false` = never invoke; otherwise the
Sculio.wheel_overrides = {
  ['c_Sculio_immutable_wheel'] = false,
  ['c_aij_osiris'] = false,
  ['c_aij_osiris_controller'] = false,
  c_fool = 'consumable', c_judgement = 'consumable',
  c_Sculio_sane = 'consumable', c_Sculio_regicide = 'consumable', c_Sculio_mercy = 'consumable',
  c_Sculio_eclipse = 'card', c_Sculio_cave = 'card',
  c_Sculio_twilight = 'card', c_Sculio_collapse = 'card',
}

local default_weights = { card = 4, consumable = 2, econ = 1 }
local shop_weights = { card = 1, consumable = 3, econ = 3 }

-- Functional class of a Tarot, used to bias the Immutable Wheel by context.
-- Auto-derived from config; wheel_overrides wins for special cases.
local function wheel_class(center)
  local forced = Sculio.wheel_overrides[center.key]
  if forced then return forced end
  local cfg = center.config or {}
  if cfg.tarots or cfg.planets then return 'consumable' end
  if cfg.mod_conv or cfg.suit_conv or cfg.rank_conv or cfg.max_highlighted then return 'card' end
  return 'econ'
end

-- Weighted candidate pool; Blind and Booster share odds, Shop is the only different context.
local function wheel_candidates(only_set)
  local ctx_w = G.STATE == G.STATES.SHOP and shop_weights or default_weights
  local pool = {}
  for key, center in pairs(G.P_CENTERS) do
    if (center.set == 'Tarot' or center.set == 'inverted_tarot_sculio')
        and (not only_set or center.set == only_set)
        and not center.hidden
        and Sculio.wheel_overrides[key] ~= false then
      local w = ctx_w[wheel_class(center)] or 1
      for _ = 1, w do pool[#pool + 1] = key end
    end
  end
  table.sort(pool)
  return pool
end

-- True if a center can actually be activated in the current context
local function tarot_usable(card)
  local ok, res = pcall(function() return card:can_use_consumeable(true, true) end)
  return ok and res and true or false
end

-- Highlight `count` random cards from hand so targeting Tarots can activate
local function highlight_random_hand(count, seed)
  if not (G.hand and count and count > 0) then return end
  local targets = {}
  for _, c in ipairs(G.hand.cards) do targets[#targets + 1] = c end
  pseudoshuffle(targets, pseudoseed(seed))
  for i = 1, math.min(count, #targets) do
    G.hand:add_to_highlighted(targets[i], true)
  end
end

local function new_wheel_card(center, x_off)
  local card = Card(
    G.play.T.x + G.play.T.w / 2 - G.CARD_W / 2 + (x_off or 0),
    G.play.T.y + G.play.T.h / 2 - G.CARD_H / 2,
    G.CARD_W, G.CARD_H, G.P_CARDS.empty, center,
    { bypass_discovery_center = true, bypass_discovery_ui = true }
  )
  card.cost = 0
  local cfg = card.ability.consumeable or {}
  -- can_use_consumeable expects this field, normally set later by Card:update
  if cfg.max_highlighted then cfg.mod_num = math.min(5, cfg.max_highlighted) end
  return card, cfg
end

-- Pick a random usable Tarot card; failed probes are removed.
local function roll_wheel_card(slot, only_set, highlight_prefix, x_off)
  local pool = wheel_candidates(only_set)
  if #pool == 0 then return nil end
  if G.hand then G.hand:unhighlight_all() end
  for i = 1, 15 do
    local salt = 'sculio_immutable' .. tostring(slot or '') .. i .. tostring(G.GAME.round or 0)
    local key = pool[math.floor(pseudoseed(salt) * #pool) + 1]
    local center = key and G.P_CENTERS[key]
    if center then
      local card, cfg = new_wheel_card(center, x_off)
      local available = G.hand and #G.hand.cards or 0
      local enough = (not cfg.max_highlighted) or available >= (cfg.min_highlighted or 1)
      if enough and cfg.max_highlighted then
        highlight_random_hand(math.min(Sculio.max_highlighted(card), available),
          highlight_prefix .. tostring(slot or '') .. i)
      end
      if enough and tarot_usable(card) then
        return card, center
      end
      if G.hand then G.hand:unhighlight_all() end
      card:remove()
    end
  end
  return nil
end

function Sculio.invoke_random_tarot(slot, only_set, x_off)
  local new_card, center = roll_wheel_card(slot, only_set, 'sculio_wheel_hl', x_off)
  if not new_card then return nil end

  local name = localize { type = 'name_text', key = center.key, set = center.set }
  card_eval_status_text(new_card, 'extra', nil, nil, nil,
    { message = name, colour = G.C.SECONDARY_SET[center.set] or G.C.SET[center.set] })
  G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.2, func = function()
    new_card:start_materialize()
    local ok, err = pcall(function() new_card:use_consumeable(G.consumeables) end)
    if not ok and sendDebugMessage then
      sendDebugMessage('Sculio wheel: ' .. tostring(err), 'SCULIO')
    end
    G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 1.8, func = function()
      if G.hand then G.hand:unhighlight_all() end
      new_card:start_dissolve()
      return true
    end }))
    return true
  end }))
  return new_card
end

function Sculio.morph_wheel_into_tarot(card, slot, only_set)
  local probe, center = roll_wheel_card(slot, only_set, 'sculio_wheel_pick', 0)
  if not probe then return nil end
  probe:remove()
  if G.hand then G.hand:unhighlight_all() end

  -- One Tarot is centered; with Distorted Flow the first of two sits on the left
  G.E_MANAGER:add_event(Event({ func = function()
    if card.REMOVED then return true end
    if card.area ~= G.play then G.play:emplace(card) end
    local x_off = Sculio.distorted() and -G.CARD_W / 2 or 0
    card:hard_set_T(G.play.T.x + G.play.T.w / 2 - G.CARD_W / 2 + x_off,
      G.play.T.y + G.play.T.h / 2 - G.CARD_H / 2, G.CARD_W, G.CARD_H)
    card:flip()
    play_sound('card1')
    card:juice_up(0.3, 0.3)
    return true
  end }))

  G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.3, func = function()
    if card.REMOVED then return true end
    card:set_ability(center, false)
    local cfg = card.ability.consumeable or {}
    if cfg.max_highlighted then cfg.mod_num = math.min(5, cfg.max_highlighted) end
    return true
  end }))

  local name = localize { type = 'name_text', key = center.key, set = center.set }
  local colour = G.C.SECONDARY_SET[center.set] or G.C.SET[center.set]
  G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.35, func = function()
    if card.REMOVED then return true end
    card:flip()
    play_sound('tarot2')
    card:juice_up(0.3, 0.3)
    card_eval_status_text(card, 'extra', nil, nil, nil, { message = name, colour = colour })
    return true
  end }))

  G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.35, func = function()
    if card.REMOVED then return true end
    if G.hand then
      G.hand:unhighlight_all()
      local cfg = card.ability.consumeable or {}
      if cfg.max_highlighted and #G.hand.cards >= (cfg.min_highlighted or 1) then
        highlight_random_hand(math.min(Sculio.max_highlighted(card), #G.hand.cards), 'sculio_wheel_hl' .. tostring(slot or ''))
      end
    end
    return true
  end }))

  G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.3, func = function()
    if card.REMOVED then return true end
    local ok, err = pcall(function() card:use_consumeable(G.consumeables) end)
    if not ok and sendDebugMessage then
      sendDebugMessage('Sculio wheel: ' .. tostring(err), 'SCULIO')
    end
    return true
  end }))

  return center
end
