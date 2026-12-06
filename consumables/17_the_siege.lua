SMODS.Consumable {
  key = 'siege',
  set = 'inverted_tarot_sculio',
  atlas = 'Sculio_Consumables',
  pos = { x = 6, y = 1 },
  unlocked = true,
  discovered = false,
  cost = 3,
  config = { max_highlighted = 1 },
  loc_vars = function(self, info_queue, card)
    info_queue[#info_queue + 1] = G.P_CENTERS.m_Sculio_berserk
    return { vars = { 2, 4, 6 } }
  end,
  can_use = function(self, card)
    return Sculio.hand_selection_state() and #G.hand.highlighted >= 1
  end,
  use = function(self, card, area, copier)
    Sculio.track_inverted_use(card)
    Sculio.enhance_highlighted('m_Sculio_berserk', Sculio.max_highlighted(card), card)
  end,
}
