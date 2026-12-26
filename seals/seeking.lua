-- Deck picker for Seeking Seal: pause + overlay with visual copies of real deck cards.
-- Picking draws the exact real card; count = picks needed before the overlay closes.
function Sculio.open_deck_picker(count)
  if not (G.deck and G.hand and #G.deck.cards > 0) then return end
  Sculio.seeking_remaining, Sculio.seeking_gen = math.max(1, count or 1), 0
  G.SETTINGS.paused = true
  G.FUNCS.overlay_menu { definition = Sculio.deck_picker_UIBox(G.deck.cards) }
end

function Sculio.deck_picker_UIBox(pool)
  G.your_collection = {}
  local suits_order = { 'Spades', 'Hearts', 'Clubs', 'Diamonds', 'Other' }
  local groups = {}
  for _, s in ipairs(suits_order) do groups[s] = {} end
  for _, c in ipairs(pool) do
    local suit = c.base and c.base.suit
    local bucket = groups[suit] and suit or 'Other'
    groups[bucket][#groups[bucket] + 1] = c
  end
  local function by_rank(a, b) return (a:get_nominal() or 0) > (b:get_nominal() or 0) end
  local deck_tables = {}
  for _, suit in ipairs(suits_order) do
    local cards = groups[suit]
    if #cards > 0 then
      table.sort(cards, by_rank)
      local n = #cards
      local view_deck = CardArea(G.ROOM.T.x + 0.2 * G.ROOM.T.w / 2, G.ROOM.T.h, 6.5 * G.CARD_W, 0.6 * G.CARD_H,
        { card_limit = n, type = 'title', view_deck = true, highlight_limit = 0, card_w = G.CARD_W * 0.7, draw_layers = { 'card' } })
      G.your_collection[#deck_tables + 1] = view_deck
      deck_tables[#deck_tables + 1] = { n = G.UIT.R, config = { align = 'cm', padding = 0, no_fill = true },
        nodes = { { n = G.UIT.O, config = { object = view_deck } } } }
      for i = 1, n do
        local real = cards[i]
        -- no_add keeps the copy visual only (not in G.deck/G.playing_cards).
        local preview = SMODS.copy_card(real, { no_add = true, card_scale = 0.7, playing_card = false })
        preview.Sculio_real, preview.no_ui = real, true
        preview:hard_set_T(view_deck.T.x + view_deck.T.w / 2, view_deck.T.y)
        preview.children.Sculio_select = UIBox {
          definition = {
            n = G.UIT.ROOT,
            config = { ref_table = preview, minw = 0.45, maxw = 0.8, padding = 0.06, align = 'bm',
              colour = G.C.GREEN, shadow = true, r = 0.08, minh = 0.22, one_press = true,
              button = 'Sculio_deck_pick', data = { real }, hover = true },
            nodes = { { n = G.UIT.T, config = { text = localize('k_Sculio_select'), colour = G.C.WHITE, scale = 0.38, shadow = true } } },
          },
          config = { align = 'bm', offset = { x = 0, y = -0.08 }, major = preview, bond = 'Weak', parent = preview } }
        preview.children.Sculio_select.states.visible = false
        preview.states.click.can, preview.states.hover.can, preview.states.collide.can = true, true, true
        preview.click = function(self)
          for _, area in ipairs(G.your_collection) do
            for _, c in ipairs(area.cards) do
              c.highlighted = false
              c.children.Sculio_select.states.visible = false
            end
          end
          self.highlighted = true
          self:juice_up(0.12, 0.06)
          play_sound('cardSlide1')
          self.children.Sculio_select.states.visible = true
        end
        view_deck:emplace(preview)
      end
    end
  end
  local counter = DynaText({
    string = { { prefix = localize('k_Sculio_choose_prefix'), ref_table = Sculio, ref_value = 'seeking_remaining', suffix = localize('k_Sculio_choose_suffix') } },
    colours = { G.C.WHITE }, scale = 0.45, shadow = true })
  return create_UIBox_generic_options({
    back_func = 'Sculio_deck_picker_back',
    contents = {
      { n = G.UIT.R, config = { align = 'cm', padding = 0.05 }, nodes = { { n = G.UIT.O, config = { object = counter } } } },
      { n = G.UIT.R, config = { align = 'cm', r = 0.1, colour = G.C.BLACK, emboss = 0.05, padding = 0.05 }, nodes = deck_tables },
    },
  })
end

local function close_picker()
  Sculio.seeking_remaining, Sculio.seeking_gen = 0, 0
  G.FUNCS.exit_overlay_menu()
  G.your_collection = {}
end

-- Picks draw the real card; the discard moves stay queued while paused and run after unpausing.
function Sculio.deck_pick_card(real)
  if real and not real.REMOVED and real.area == G.deck then
    draw_card(G.deck, G.hand, nil, 'up', true, real, 0)
  end
  for _, area in ipairs(G.your_collection) do
    for i = #area.cards, 1, -1 do
      local c = area.cards[i]
      if c.Sculio_real == real then area:remove_card(c); c:remove() end
    end
  end
  Sculio.seeking_remaining = Sculio.seeking_remaining - 1
  if Sculio.seeking_remaining <= 0 then close_picker() end
end
G.FUNCS.Sculio_deck_pick = function(e) Sculio.deck_pick_card(e.config.data[1]) end
-- Cancel: the sealed card was still discarded, nothing drawn.
G.FUNCS.Sculio_deck_picker_back = close_picker

SMODS.Seal {
  key = 'seeking',
  atlas = 'Sculio_Enhancements',
  pos = { x = 2, y = 1 },
  badge_colour = HEX '78E1AA',
  config = {},
  calculate = function(self, card, context)
    if context.discard and context.other_card == card then
      local count = 0
      if G.hand and G.hand.highlighted then
        for _, c in ipairs(G.hand.highlighted) do
          if c.seal == 'Sculio_seeking' then count = count + 1 end
        end
      end
      if count < 1 then return end

      Sculio.seeking_gen = (Sculio.seeking_gen or 0) + 1
      local my_gen = Sculio.seeking_gen
      G.E_MANAGER:add_event(Event({ trigger = 'after', delay = 0.0, func = function()
        if Sculio.seeking_gen ~= my_gen then return true end
        if G.OVERLAY_MENU then return true end
        if not G.hand or not G.deck or #G.deck.cards <= 0 then return true end
        Sculio.open_deck_picker(math.min(count, #G.deck.cards))
        return true
      end }))
    end
  end,
}
