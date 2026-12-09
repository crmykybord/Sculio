SMODS.Joker {
  key = 'wacky',
  attributes = { 'generation', 'tarot' },
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = { required_chip_percentage = 1.5, current_hand_chips = nil, current_hand_mult = nil } },
  unlocked = true,
  discovered = false,
  rarity = 2, -- Uncommon
  atlas = 'Sculio',
  pos = { x = 5, y = 4 },
  cost = 6,
  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.required_chip_percentage * 100 } }
  end,
  calculate = function(self, card, context)
    if context.final_scoring_step and not context.blueprint then
      G.E_MANAGER:add_event(Event({
        func = function()
          card.ability.extra.current_hand_chips = G.GAME.current_round.current_hand.chips
          card.ability.extra.current_hand_mult = G.GAME.current_round.current_hand.mult
          return true
        end
      }))
    end

    if context.end_of_round and context.main_eval and not context.game_over and card.ability.extra.current_hand_chips and card.ability.extra.current_hand_mult then
      local chips = card.ability.extra.current_hand_chips
      local mult = card.ability.extra.current_hand_mult
      local required_score = G.ARGS.score_intensity.required_score

      if G.GAME.selected_back:get_name() == "Plasma Deck" then
        local total = chips + mult
        chips = math.floor(total / 2)
        mult = math.floor(total / 2)
      end

      local score = chips * mult

      if score >= required_score * card.ability.extra.required_chip_percentage and required_score > 0 and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
        G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1

        return {
          extra = {
            focus = card,
            message = '+1 Fool',
            func = function()
              G.E_MANAGER:add_event(Event({
                delay = 0.0,
                func = function()
                  local card = SMODS.create_card({ set = 'Tarot', area = G.consumeables, key = 'c_fool' })
                  card:add_to_deck()
                  G.consumeables:emplace(card)
                  G.GAME.consumeable_buffer = 0
                  return true
                end
              }))
            end
          },
          colour = G.C.SECONDARY_SET.Tarot,
          card = card
        }
      end
    end
  end
}