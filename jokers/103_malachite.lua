SMODS.Joker {
  key = 'malachite',
  attributes = { 'mult', 'suit', 'scaling' },
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = false,
  rental_compat = true,
  config = { extra = { mult = 0, count = 0, gain = 3, threshold = 7 } },
  unlocked = true,
  discovered = false,
  rarity = 1, -- Common
  atlas = 'Sculio',
  pos = { x = 2, y = 10 },
  cost = 4,
  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.gain, card.ability.extra.mult, card.ability.extra.count } }
  end,
  calculate = function(self, card, context)
    if context.joker_main then
      return { mult = card.ability.extra.mult }
    end
    local triggers = Sculio.mineral_drawn(card, context, 'Clubs')
    if triggers > 0 then
      card.ability.extra.mult = card.ability.extra.mult + triggers * card.ability.extra.gain
      return { message = localize('k_upgrade_ex'), colour = G.C.MULT, card = card }
    end
  end
}
