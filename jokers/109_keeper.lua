SMODS.Joker {
  key = 'keeper',
  attributes = { 'mult', 'economy', 'scaling', 'destroy' },
  eternal_compat = true,
  blueprint_compat = false,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = { x_mult = 1, x_mult_gain = 0.25, dollars = 3 } },
  unlocked = true,
  discovered = false,
  rarity = 3, -- Rare
  atlas = 'Sculio',
  pos = { x = 8, y = 10 },
  cost = 8,
  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.x_mult_gain, card.ability.extra.dollars, card.ability.extra.x_mult } }
  end,
  calculate = function(self, card, context)
    if context.remove_playing_cards and context.removed and not context.blueprint then
      local gold_cards = 0
      for _, removed in ipairs(context.removed) do
        if SMODS.has_enhancement(removed, 'm_gold') then
          gold_cards = gold_cards + 1
        end
      end
      if gold_cards > 0 then
        card.ability.extra.x_mult = card.ability.extra.x_mult + card.ability.extra.x_mult_gain * gold_cards
        return {
          dollars = card.ability.extra.dollars * gold_cards,
          message = localize('k_upgrade_ex'),
          colour = G.C.MULT,
        }
      end
    end
    if context.joker_main and card.ability.extra.x_mult > 1 then
      return { xmult = card.ability.extra.x_mult }
    end
  end,
}
