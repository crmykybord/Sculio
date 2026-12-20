SMODS.Joker {
  key = 'ambulance_chaser',
  attributes = { 'passive' },
  eternal_compat = true,
  blueprint_compat = false,
  perishable_compat = true,
  rental_compat = true,
  config = {},
  unlocked = true,
  discovered = false,
  rarity = 3, -- Rare
  atlas = 'Sculio',
  pos = { x = 4, y = 10 },
  cost = 8,
  calculate = function(self, card, context)
    if not context.after or context.blueprint then return end

    local round_score = (G.GAME.chips or 0) + (SMODS.last_hand_score or 0)
    if not (G.GAME.blind and G.GAME.blind.chips) or round_score >= G.GAME.blind.chips then return end

    G.E_MANAGER:add_event(Event({
      trigger = 'after',
      delay = 0.4,
      func = function()
        if G.consumeables and G.consumeables.config.card_limit > #G.consumeables.cards then
          local created = SMODS.add_card({
            set = 'Tarot',
            area = G.consumeables,
            key_append = 'sculio_ambulance_chaser',
          })
          if created and card and not card.REMOVED then
            local created_set = created.ability.set or 'Tarot'
            card_eval_status_text(card, 'extra', nil, nil, nil, {
              message = localize { type = 'name_text', key = created.key, set = created_set },
              colour = G.C.SECONDARY_SET[created_set] or G.C.SET[created_set] or G.C.BLUE,
            })
          end
        end
        return true
      end
    }))
  end,
}
