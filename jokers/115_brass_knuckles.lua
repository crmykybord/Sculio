SMODS.Joker {
  key = 'brass_knuckles',
  attributes = { 'mult', 'scaling' },
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = { mult_per_hand = 8 } },
  unlocked = true,
  discovered = false,
  rarity = 2, -- Uncommon
  atlas = 'Sculio',
  pos = { x = 5, y = 11 },
  cost = 6,
  loc_vars = function(self, info_queue, card)
    local mult_per_hand = card and card.ability and card.ability.extra and card.ability.extra.mult_per_hand
      or self.config.extra.mult_per_hand
    local hands_left = (G and G.GAME and G.GAME.current_round and G.GAME.current_round.hands_left) or 0
    return { vars = { mult_per_hand, mult_per_hand * hands_left } }
  end,
  calculate = function(self, card, context)
    if context.joker_main then
      local hands_left = (G.GAME and G.GAME.current_round and G.GAME.current_round.hands_left) or 0
      return { mult = card.ability.extra.mult_per_hand * hands_left }
    end
  end
}
