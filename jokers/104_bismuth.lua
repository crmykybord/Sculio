SMODS.Joker {
  key = 'bismuth',
  attributes = { 'sell_value', 'suit', 'scaling' },
  eternal_compat = true,
  blueprint_compat = false,
  perishable_compat = false,
  rental_compat = true,
  config = { extra = { count = 0, sell_gain = 2, threshold = 6 } },
  unlocked = true,
  discovered = false,
  rarity = 1, -- Common
  atlas = 'Sculio',
  pos = { x = 3, y = 10 },
  cost = 4,
  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.sell_gain, card.ability.extra.count } }
  end,
  calculate = function(self, card, context)
    local drawn_cards = context.hand_drawn or context.other_drawn
    if drawn_cards and not context.blueprint then
      local drawn = 0
      for _, c in ipairs(drawn_cards) do
        if c:is_suit('Diamonds') then drawn = drawn + 1 end
      end
      if drawn > 0 then
        card.ability.extra.count = (card.ability.extra.count or 0) + drawn
        local triggers = math.floor(card.ability.extra.count / card.ability.extra.threshold)
        if triggers > 0 then
          card.ability.extra.count = card.ability.extra.count - triggers * card.ability.extra.threshold
          card.ability.extra_value = (card.ability.extra_value or 0) + triggers * card.ability.extra.sell_gain
          card:set_cost()
          return { message = localize { type = 'variable', key = 'k_Sculio_plus_sell', vars = { triggers * card.ability.extra.sell_gain } }, colour = G.C.MONEY, card = card }
        end
      end
    end
  end
}
