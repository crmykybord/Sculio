SMODS.Seal {
  key = 'orange',
  atlas = 'Sculio_Enhancements',
  pos = { x = 3, y = 1 },
  badge_colour = HEX 'E87422',
  config = {},
}

-- Count non-removed playing cards carrying this seal.
function Sculio.count_seal(seal_key)
  local count = 0
  for _, card in ipairs(G.playing_cards or {}) do
    if card.seal == seal_key and not card.REMOVED then count = count + 1 end
  end
  return count
end

-- One free reroll per Orange Seal; apply only the difference to preserve other mods' grants.
function Sculio.grant_orange_rerolls()
  if not (G.GAME and G.GAME.round_resets and G.GAME.current_round) then return end
  local count = Sculio.count_seal('Sculio_orange')
  local granted = G.GAME.Sculio_orange_granted or 0
  if count ~= granted then
    SMODS.change_free_rerolls(count - granted)
    G.GAME.Sculio_orange_granted = count
  end
end

-- Update immediately when a seal is changed, including during the shop.
local set_seal_ref = Card.set_seal
function Card:set_seal(...)
  local ret = set_seal_ref(self, ...)
  Sculio.grant_orange_rerolls()
  return ret
end
