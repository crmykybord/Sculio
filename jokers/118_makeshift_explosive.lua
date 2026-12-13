SMODS.Joker {
  key = 'makeshift_explosive',
  attributes = { 'xmult', 'destroy_joker' },
  eternal_compat = false,
  blueprint_compat = false,
  perishable_compat = false,
  rental_compat = true,
  config = { extra = { x_mult = 4 } },
  unlocked = true,
  discovered = false,
  rarity = 2, -- Uncommon
  atlas = 'Sculio',
  pos = { x = 8, y = 11 },
  pixel_size = { w = 66, h = 89 },
  cost = 8,
  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.x_mult } }
  end,
  calculate = function(self, card, context)
    if context.joker_main then
      return { xmult = card.ability.extra.x_mult }
    end
    if context.end_of_round and context.main_eval and context.beat_boss and not context.game_over and not context.blueprint then
      local detonated = (G.GAME.skips or 0) == 0
      if detonated then
        local to_dissolve = {}
        if G.jokers and G.jokers.cards then
          local index
          for i, joker in ipairs(G.jokers.cards) do
            if joker == card then index = i break end
          end
          for _, offset in ipairs({ -1, 1 }) do
            local adjacent = index and G.jokers.cards[index + offset]
            if adjacent and not adjacent.getting_sliced and not SMODS.is_eternal(adjacent, card) then
              adjacent.getting_sliced = true
              to_dissolve[#to_dissolve + 1] = adjacent
            end
          end
        end
        G.E_MANAGER:add_event(Event({
          func = function()
            if card and not card.REMOVED then card:start_dissolve(nil, nil, 1.6) end
            for _, adjacent in ipairs(to_dissolve) do
              if adjacent and not adjacent.REMOVED then adjacent:start_dissolve(nil, nil, 1.6) end
            end
            play_sound('tarot1')
            return true
          end
        }))
      end
      if detonated then
        return { message = localize('k_Sculio_makeshift_explosive_boom'), colour = G.C.RED, card = card }
      end
    end
  end
}
