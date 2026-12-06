SMODS.Joker {
  key = 'jar_of_dill',
  attributes = { 'chance', 'scaling' },
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = { probability = 0 } },
  unlocked = true,
  discovered = false,
  rarity = 2,
  atlas = 'Sculio',
  pos = { x = 3, y = 9 },
  cost = 5,
  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.probability } }
  end,
  calculate = function(self, card, context)
    if context.remove_playing_cards and context.removed and not context.blueprint then
      local gained = 0
      for _, removed in ipairs(context.removed) do
        if SMODS.has_enhancement(removed, 'm_lucky') and card.ability.extra.probability < 5 then
          local amount = math.min(0.25, 5 - card.ability.extra.probability)
          card.ability.extra.probability = card.ability.extra.probability + amount
          gained = gained + amount
        end
      end
      if gained > 0 then return { message = localize('k_upgrade_ex'), colour = G.C.GREEN } end
    end

    if context.mod_probability and card.ability.extra.probability > 0 then
      return { numerator = card.ability.extra.probability }
    end
  end,
}
