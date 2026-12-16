local function count_negative_editions()
  local count = 0
  for _, area in pairs({ G.jokers, G.consumeables }) do
    for _, card in ipairs(area and area.cards or {}) do
      if card.edition and card.edition.negative then count = count + 1 end
    end
  end
  for _, card in ipairs(G.playing_cards or {}) do
    if card.edition and card.edition.negative then count = count + 1 end
  end
  return count
end

SMODS.Edition:take_ownership('negative', {
  calculate = function(self, card, context)
    if next(SMODS.find_card('j_Sculio_dissimulation'))
        and (context.post_joker or (context.main_scoring and context.cardarea == G.play)) then
      return { x_mult = 1.5 }
    end
  end,
})

SMODS.Joker {
  key = 'dissimulation',
  attributes = { 'passive' },
  eternal_compat = true,
  blueprint_compat = false,
  perishable_compat = true,
  rental_compat = true,
  config = {},
  unlocked = true,
  discovered = false,
  rarity = 2, -- Uncommon
  atlas = 'Sculio',
  pos = { x = 7, y = 11 },
  cost = 6,
  in_pool = function(self)
    return count_negative_editions() > 0
  end,
}
