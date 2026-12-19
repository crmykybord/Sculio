SMODS.Joker {
  key = 'jokerium',
  attributes = { 'boss_blind', "planet", "passive" },
  config = { extra = { levels = 1 } },
  unlocked = true,
  discovered = false,
  rarity = 3, -- Rare
  atlas = 'Sculio',
  pos = { x = 4, y = 2 },
  pixel_size = { w = 69, h = 72 },
  cost = 7,
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = true,
  rental_compat = true,
  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.levels } }
  end,
  calculate = function(self, card, context)
    if context.end_of_round and context.main_eval and not context.game_over and G.GAME.blind.boss then
      local eff_card = context.blueprint_card or card
      Sculio.queue_hand_level_animation(eff_card, nil, card.ability.extra.levels, true)
    end
  end
}
