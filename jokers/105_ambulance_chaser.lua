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
    if context.after and not SMODS.last_hand_oneshot then
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.4,
        func = function()
          if G.consumeables and G.consumeables.config.card_limit > #G.consumeables.cards then
            SMODS.add_card({
              set = 'Tarot',
              area = G.consumeables,
              key_append = 'sculio_ambulance_chaser',
            })
          end
          return true
        end
      }))
    end
  end,
}
