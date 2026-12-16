SMODS.Joker {
  key = 'anti_piracy',
  attributes = { 'shop', 'consumables', 'chance' },
  eternal_compat = true,
  blueprint_compat = false,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = { odds = 6 } },
  unlocked = true,
  discovered = false,
  rarity = 2, -- Uncommon
  atlas = 'Sculio',
  pos = { x = 7, y = 10 },
  cost = 6,
  loc_vars = function(self, info_queue, card)
    local numerator, denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'anti_piracy')
    return { vars = { numerator, denominator } }
  end,
  calculate = function(self, card, context)
    if (context.starting_shop or context.reroll_shop) and not context.blueprint then
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.4,
        func = function()
          if not G.shop_jokers or not G.shop_jokers.cards then return true end

          local candidates = {}
          for _, shop_card in ipairs(G.shop_jokers.cards) do
            local is_joker = shop_card.ability.set == 'Joker'
            local is_consumable = shop_card.ability.consumeable
            local area = is_joker and G.jokers or G.consumeables
            if (is_joker or is_consumable) and shop_card.cost and shop_card.cost > 0 and area
                and area.config.card_limit > #area.cards then
              candidates[#candidates + 1] = { card = shop_card, area = area }
            end
          end

          if #candidates == 0
              or not SMODS.pseudorandom_probability(card, 'anti_piracy', 1, card.ability.extra.odds, 'anti_piracy') then
            return true
          end

          local stolen = pseudorandom_element(candidates, pseudoseed('sculio_anti_piracy'))
          local stolen_card = stolen.card
          stolen_card.from_area = G.shop_jokers
          G.shop_jokers:remove_card(stolen_card)
          stolen_card:add_to_deck()
          stolen.area:emplace(stolen_card)
          if stolen_card.children.price then stolen_card.children.price:remove(); stolen_card.children.price = nil end
          if stolen_card.children.buy_button then stolen_card.children.buy_button:remove(); stolen_card.children.buy_button = nil end
          if stolen_card.children.buy_and_use_button then stolen_card.children.buy_and_use_button:remove(); stolen_card.children.buy_and_use_button = nil end
          remove_nils(stolen_card.children)
          stolen_card:juice_up(0.3, 0.3)
          play_sound('timpani')
          card_eval_status_text(card, 'extra', nil, nil, nil, {
            message = localize('k_Sculio_stolen'),
            colour = G.C.GREEN,
          })
          return true
        end
      }))
    end
  end,
}
