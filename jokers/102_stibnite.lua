SMODS.Joker {
  key = 'stibnite',
  attributes = { 'chips', 'suit', 'scaling' },
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = false,
  rental_compat = true,
  config = { extra = { chips = 0, count = 0, gain = 8, threshold = 7 } },
  unlocked = true,
  discovered = false,
  rarity = 1, -- Common
  atlas = 'Sculio',
  pos = { x = 1, y = 10 },
  cost = 4,
  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.gain, card.ability.extra.chips, card.ability.extra.count } }
  end,
  calculate = function(self, card, context)
    if context.joker_main then
      return { chips = card.ability.extra.chips }
    end
    local triggers = Sculio.mineral_drawn(card, context, 'Spades')
    if triggers > 0 then
      card.ability.extra.chips = card.ability.extra.chips + triggers * card.ability.extra.gain
      return { message = localize('k_upgrade_ex'), colour = G.C.CHIPS, card = card }
    end
  end
}
