SMODS.Joker {
  key = 'bermuda_triangle',
  attributes = { 'hand_type' },
  eternal_compat = true,
  blueprint_compat = false,
  perishable_compat = true,
  rental_compat = true,
  config = {},
  unlocked = true,
  discovered = false,
  rarity = 2, -- Uncommon
  atlas = 'Sculio',
  pos = { x = 3, y = 11 },
  pixel_size = { w = 69, h = 66 },
  cost = 5,
  calculate = function(self, card, context)
    if context.full_hand and #context.full_hand == 3 then
      if context.modify_scoring_hand then
        return { add_to_hand = true }
      end
      if context.evaluate_poker_hand then
        return { replace_scoring_name = 'Three of a Kind' }
      end
    end
  end
}
