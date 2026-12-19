SMODS.Joker {
  key = 'bismuth',
  attributes = { 'money', 'suit', 'scaling' },
  eternal_compat = true,
  blueprint_compat = false,
  perishable_compat = false,
  rental_compat = true,
  config = { extra = { count = 0, reward = 3, threshold = 7 } },
  unlocked = true,
  discovered = false,
  rarity = 1, -- Common
  atlas = 'Sculio',
  pos = { x = 3, y = 10 },
  cost = 4,
  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.reward, card.ability.extra.count } }
  end,
  calculate = function(self, card, context)
    local triggers = Sculio.mineral_drawn(card, context, 'Diamonds')
    if triggers > 0 then
      return { dollars = triggers * card.ability.extra.reward }
    end
  end
}
