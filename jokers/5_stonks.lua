SMODS.Joker {
  key = 'stonks',
  attributes = { 'mult', 'scaling' },
  config = { extra = { mult = 0, pending = 0 } },
  unlocked = true,
  discovered = false,
  rarity = 2, -- Uncommon
  atlas = 'Sculio',
  pos = { x = 4, y = 0 },
  cost = 6,
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = false,
  rental_compat = true,
  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.mult } }
  end,
  calculate = function(self, card, context)
    if context.joker_main then
      return { mult = card.ability.extra.mult }
    end

    if context.end_of_round and context.main_eval and not context.game_over and not context.blueprint then
      local interest = 0
      if not G.GAME.modifiers.no_interest and G.GAME.dollars >= 5 then
        interest = (G.GAME.interest_amount or 0)
          * math.min(math.floor(G.GAME.dollars / 5), (G.GAME.interest_cap or 0) / 5)
      end
      card.ability.extra.pending = interest > 0 and interest or 0
    end

    if context.starting_shop and not context.blueprint then
      local pending = card.ability.extra.pending or 0
      if pending > 0 then
        card.ability.extra.pending = 0
        card.ability.extra.mult = card.ability.extra.mult + pending
        return { message = localize('k_upgrade_ex') }
      end
    end
  end
}
