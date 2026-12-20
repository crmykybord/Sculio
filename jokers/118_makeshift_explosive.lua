local function next_beep_delay(interval)
  return interval + math.random() * math.min(0.1, interval * 0.25)
end

local function reset_beep(extra)
  extra.beep_timer = G.TIMERS.REAL
  extra.beep_delay = nil
end

SMODS.Joker {
  key = 'makeshift_explosive',
  attributes = { 'xmult', 'destroy_joker' },
  eternal_compat = false,
  blueprint_compat = false,
  perishable_compat = false,
  rental_compat = true,
  config = { extra = { x_mult = 4, beep_timer = 0, beep_delay = nil, phase = nil, armed = true } },
  unlocked = true,
  discovered = false,
  rarity = 2, -- Uncommon
  atlas = 'Sculio',
  pos = { x = 8, y = 11 },
  pixel_size = { w = 66, h = 89 },
  cost = 8,
  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.x_mult } }
  end,
  update = function(self, card, dt)
    if not G.GAME or card.area ~= G.jokers or card.ability.extra.armed == false then return end

    local extra = card.ability.extra
    if G.SETTINGS.paused then
      extra.beep_timer = G.TIMERS.REAL
      return
    end

    local phase = extra.phase or 1
    local beep_interval = phase == 3 and 0.25 or phase == 2 and 0.5 or 0.7

    local now = G.TIMERS.REAL
    if not extra.beep_timer or extra.beep_timer <= 0 then
      extra.beep_timer = now
      extra.beep_delay = next_beep_delay(beep_interval)
      return
    end
    extra.beep_delay = extra.beep_delay or next_beep_delay(beep_interval)
    if now - extra.beep_timer >= extra.beep_delay then
      extra.beep_timer = now
      extra.beep_delay = next_beep_delay(beep_interval)
      play_sound('Sculio_Beep')
      local round = math.max(0, G.GAME.round or 0)
      local shake = 0.1 + math.min(round * 0.002, 0.06)
      card:juice_up(shake, shake)
    end
  end,
  calculate = function(self, card, context)
    if context.skip_blind and not context.blueprint and card.ability.extra.armed ~= false then
      card.ability.extra.armed = false
      reset_beep(card.ability.extra)
      card.ability.extra.phase = nil
      return { message = localize('k_Sculio_makeshift_explosive_disarmed'), colour = G.C.BLUE, card = card }
    end
    if context.ante_change and not context.blueprint and card.ability.extra.armed == false then
      card.ability.extra.armed = true
      reset_beep(card.ability.extra)
      card.ability.extra.phase = 1
      return { message = localize('k_Sculio_makeshift_explosive_armed'), colour = G.C.RED, card = card }
    end
    if context.ante_change and not context.blueprint then
      card.ability.extra.phase = 1
      reset_beep(card.ability.extra)
    end
    if context.setting_blind and not context.blueprint then
      local phase = context.blind and context.blind.boss and 3 or 2
      if phase > (card.ability.extra.phase or 1) then
        card.ability.extra.phase = phase
        reset_beep(card.ability.extra)
      end
    end
    if context.joker_main then
      return { xmult = card.ability.extra.x_mult }
    end
    if context.end_of_round and context.main_eval and context.beat_boss and not context.game_over and not context.blueprint then
      local detonated = card.ability.extra.armed ~= false
      if detonated then
        local to_dissolve = {}
        if G.jokers and G.jokers.cards then
          local index
          for i, joker in ipairs(G.jokers.cards) do
            if joker == card then index = i break end
          end
          for _, offset in ipairs({ -1, 1 }) do
            local adjacent = index and G.jokers.cards[index + offset]
            if adjacent and not adjacent.getting_sliced and not SMODS.is_eternal(adjacent, card) then
              adjacent.getting_sliced = true
              to_dissolve[#to_dissolve + 1] = adjacent
            end
          end
        end
        G.E_MANAGER:add_event(Event({
          func = function()
            if card and not card.REMOVED then card:start_dissolve(nil, nil, 1.6) end
            for _, adjacent in ipairs(to_dissolve) do
              if adjacent and not adjacent.REMOVED then adjacent:start_dissolve(nil, nil, 1.6) end
            end
            play_sound('tarot1')
            return true
          end
        }))
      end
      if detonated then
        return { message = localize('k_Sculio_makeshift_explosive_boom'), colour = G.C.RED, card = card }
      end
    end
  end
}
