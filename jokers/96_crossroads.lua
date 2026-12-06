local function queue_random_card(set, area, buffer)
  if not area or not area.config or #area.cards + (G.GAME[buffer] or 0) >= area.config.card_limit then return end

  G.GAME[buffer] = (G.GAME[buffer] or 0) + 1
  G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.4, func = function()
    G.GAME[buffer] = math.max(0, (G.GAME[buffer] or 1) - 1)
    if area.config.card_limit > #area.cards + (G.GAME[buffer] or 0) then
      local created = SMODS.add_card({ set = set, area = area, key_append = 'sculio_crossroads_' .. set })
      if created then play_sound('timpani') end
    end
    return true
  end }))
end

SMODS.Joker {
  key = 'crossroads',
  attributes = {},
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = true,
  rental_compat = true,
  config = {},
  unlocked = true,
  discovered = false,
  rarity = 1,
  atlas = 'Sculio',
  pos = { x = 7, y = 9 },
  cost = 4,
  calculate = function(self, card, context)
    if context.discard and context.full_hand and #context.full_hand == 1 then
      queue_random_card('Consumeables', G.consumeables, 'consumeable_buffer')
    end

    if context.after and context.full_hand and #context.full_hand == 1
        and G.GAME.current_round and G.GAME.current_round.hands_played == 0 then
      queue_random_card('Joker', G.jokers, 'joker_buffer')
    end
  end,
}
