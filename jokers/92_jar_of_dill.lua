SMODS.Joker {
  key = 'jar_of_dill',
  attributes = { 'chance', 'scaling' },
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = { odds = 0 } },
  unlocked = true,
  discovered = false,
  rarity = 2,
  atlas = 'Sculio',
  pos = { x = 3, y = 9 },
  cost = 5,
  in_pool = function(self)
    for _, c in ipairs(G.playing_cards or {}) do
      if SMODS.has_enhancement(c, 'm_lucky') then return true end
    end
    return false
  end,
  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.odds } }
  end,
  calculate = function(self, card, context)
    if context.remove_playing_cards and context.removed and not context.blueprint then
      local gained = 0
      for _, removed in ipairs(context.removed) do
        if SMODS.has_enhancement(removed, 'm_lucky') and card.ability.extra.odds < 5 then
          local amount = math.min(0.25, 5 - card.ability.extra.odds)
          card.ability.extra.odds = card.ability.extra.odds + amount
          gained = gained + amount
        end
      end
      if gained > 0 then return { message = localize('k_upgrade_ex'), colour = G.C.GREEN } end
    end
    if context.mod_odds and card.ability.extra.odds > 0 then
      return { numerator = card.ability.extra.odds }
    end
  end,
}
