SMODS.Joker {
  key = 'crossroads',
  attributes = { 'consumables', 'joker', 'generation' },
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = { used_this_round = false } },
  unlocked = true,
  discovered = false,
  rarity = 2,
  atlas = 'Sculio',
  pos = { x = 7, y = 9 },
  cost = 5,
  queue_random_card = function(self, card, set, area, buffer)
    if not area or not area.config or #area.cards + (G.GAME[buffer] or 0) >= area.config.card_limit then return end

    card.ability.extra.used_this_round = true
    G.GAME[buffer] = (G.GAME[buffer] or 0) + 1
    G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.4, func = function()
      G.GAME[buffer] = math.max(0, (G.GAME[buffer] or 1) - 1)
      local created
      if area.config.card_limit > #area.cards + (G.GAME[buffer] or 0) then
        created = SMODS.add_card({ set = set, area = area, key_append = 'sculio_crossroads_' .. set })
      end
      if created then
        play_sound('timpani')
        if card and not card.REMOVED then
          local created_set = created.ability.set or set
          card_eval_status_text(card, 'extra', nil, nil, nil, {
            message = localize { type = 'name_text', key = created.key, set = created_set },
            colour = G.C.SECONDARY_SET[created_set] or G.C.SET[created_set] or G.C.BLUE,
          })
        end
      elseif card and card.ability and card.ability.extra then
        card.ability.extra.used_this_round = false
      end
      return true
    end }))
  end,
  calculate = function(self, card, context)
    local eff_card = context.blueprint_card or card
    eff_card.ability.extra = eff_card.ability.extra or {}
    if context.setting_blind then
      eff_card.ability.extra.used_this_round = false
      return
    end
    if eff_card.ability.extra.used_this_round then return end

    if context.discard and context.full_hand and #context.full_hand == 1 then
      self:queue_random_card(eff_card, 'Consumeables', G.consumeables, 'consumeable_buffer')
    elseif context.after and context.full_hand and #context.full_hand == 1
        and G.GAME.current_round and G.GAME.current_round.hands_played == 0 then
      self:queue_random_card(eff_card, 'Joker', G.jokers, 'joker_buffer')
    end
  end,
}