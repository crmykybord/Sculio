SMODS.Consumable {
  key = 'mercy',
  set = 'inverted_tarot_sculio',
  atlas = 'Sculio_Consumables',
  pos = { x = 0, y = 2 },
  unlocked = true,
  discovered = false,
  cost = 3,
  loc_vars = function(self, info_queue, card)
    local count = #Sculio.mercy_pool()
    if Sculio.distorted() then
      local numerator, denominator = SMODS.get_probability_vars(card, 1, 3, 'sculio_mercy_perishable')
      return { vars = { count, numerator, denominator }, key = Sculio.distorted_key(self) }
    end
    return { vars = { count } }
  end,
  can_use = function(self, card)
    return #Sculio.mercy_pool() > 0
  end,
  use = function(self, card, area, copier)
    Sculio.track_inverted_use(card)
    local pool = Sculio.mercy_pool()
    local key = pseudorandom_element(pool, pseudoseed('sculio_mercy'))
    for i = #pool, 1, -1 do
      if pool[i] == key then table.remove(pool, i) end
    end
    local distorted = Sculio.distorted()
    local perishable = not (distorted and SMODS.pseudorandom_probability(
      card, 'sculio_mercy_perishable', 1, 3, 'sculio_mercy_perishable'))
    G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.4, func = function()
      play_sound('timpani')
      local new_card = SMODS.create_card({
        set = 'Joker',
        area = G.jokers,
        key = key,
        key_append = 'sculio_mercy',
        no_edition = true,
      })
      new_card:add_to_deck()
      G.jokers:emplace(new_card)
      new_card:set_edition({ negative = true }, true)
      if perishable and SMODS.Stickers.perishable and SMODS.Stickers.perishable.apply then
        SMODS.Stickers.perishable:apply(new_card, true)
      end
      new_card.ability.extra_value = (new_card.ability.extra_value or 0) - new_card.sell_cost + 1
      new_card:set_cost()
      card:juice_up(0.3, 0.5)
      return true
    end }))
    delay(0.6)
  end,
}
