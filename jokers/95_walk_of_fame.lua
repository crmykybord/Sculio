SMODS.Joker {
  key = 'walk_of_fame',
  attributes = { 'editions' },
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = { editions = { 'foil', 'holo', 'polychrome' } } },
  unlocked = true,
  discovered = false,
  rarity = 2, -- Uncommon
  atlas = 'Sculio',
  pos = { x = 6, y = 9 },
  pixel_size = { w = 69, h = 70 },
  cost = 6,
  calculate = function(self, card, context)
    if context.setting_blind then
      G.GAME.Sculio_walk_of_fame_targets = {}
    end

    if context.end_of_round and context.main_eval and context.beat_boss and not context.game_over then
      local targets = G.GAME.Sculio_walk_of_fame_targets or {}
      G.GAME.Sculio_walk_of_fame_targets = targets

      local pool = {}
      for _, joker in ipairs(G.jokers.cards) do
        if (not joker.edition or not next(joker.edition)) and not targets[joker] then
          pool[#pool + 1] = joker
        end
      end
      -- All Jokers have edition
      if #pool == 0 then return end
      local editions = card.ability.extra.editions
      local target = pool[math.floor(pseudoseed('Sculio_walk_of_fame') * #pool) + 1]
      local edition = editions[math.floor(pseudoseed('Sculio_walk_of_fame_edition') * #editions) + 1]
      targets[target] = true
      G.E_MANAGER:add_event(Event({
        func = function()
          target:set_edition({ [edition] = true }, true)
          return true
        end
      }))
      return { message = localize('k_upgrade_ex'), colour = G.C.DARK_EDITION }
    end
  end
}