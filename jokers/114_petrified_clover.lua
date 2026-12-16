SMODS.Joker {
  key = 'petrified_clover',
  attributes = { 'passive', 'mod_chance', 'economy' },
  eternal_compat = true,
  blueprint_compat = false,
  perishable_compat = true,
  rental_compat = true,
  config = {},
  unlocked = true,
  discovered = false,
  rarity = 1, -- Common
  atlas = 'Sculio',
  pos = { x = 4, y = 11 },
  cost = 4,
  calculate = function(self, card, context)
    if context.mod_probability then
      return { numerator = context.numerator * 0.25 }
    end

    if context.pseudorandom_result and not context.result then
      return { dollars = 1, card = card }
    end
  end,
}
