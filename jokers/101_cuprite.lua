SMODS.Joker {
  key = 'cuprite',
  attributes = { 'xmult', 'suit', 'scaling' },
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = false,
  rental_compat = true,
  config = { extra = { x_mult = 1, count = 0, gain = 0.05, threshold = 6 } },
  unlocked = true,
  discovered = false,
  rarity = 1, -- Common
  atlas = 'Sculio',
  pos = { x = 0, y = 10 },
  cost = 4,
  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.gain, card.ability.extra.x_mult, card.ability.extra.count } }
  end,
  calculate = function(self, card, context)
    local drawn_cards = context.hand_drawn or context.other_drawn
    if drawn_cards and not context.blueprint then
      local drawn = 0
      for _, c in ipairs(drawn_cards) do
        if c:is_suit('Hearts') then drawn = drawn + 1 end
      end
      if drawn > 0 then
        card.ability.extra.count = (card.ability.extra.count or 0) + drawn
        local triggers = math.floor(card.ability.extra.count / card.ability.extra.threshold)
        if triggers > 0 then
          card.ability.extra.count = card.ability.extra.count - triggers * card.ability.extra.threshold
          card.ability.extra.x_mult = card.ability.extra.x_mult + triggers * card.ability.extra.gain
          return { message = localize('k_upgrade_ex'), colour = G.C.MULT, card = card }
        end
      end
    end
    if context.joker_main then
      return { xmult = card.ability.extra.x_mult }
    end
  end
}
