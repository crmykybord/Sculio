SMODS.Joker {
  key = 'blue_comet',
  attributes = { 'boss_blind', 'planet' },
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = { levels = 1 } },
  unlocked = true,
  discovered = false,
  rarity = 1, -- Common
  atlas = 'Sculio',
  pos = { x = 8, y = 6 },
  cost = 2,
  loc_vars = function(self, info_queue, card)
    return { vars = {} }
  end,
  calculate = function(self, card, context)
    if context.end_of_round and context.main_eval and not context.game_over and G.GAME.blind.boss then
      local eff_card = context.blueprint_card or card
      -- Most played hand of the run
      local best, best_count
      for k, v in pairs(G.GAME.hands) do
        if v.visible and (not best_count or v.played > best_count) then
          best, best_count = k, v.played
        end
      end
      if not best then return nil end

      Sculio.queue_hand_level_animation(eff_card, best, card.ability.extra.levels, false)
      return nil
    end
  end
}
