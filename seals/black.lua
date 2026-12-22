local debuff_source = 'Sculio_black_seal'

SMODS.Seal {
  key = 'black',
  atlas = 'Sculio_Enhancements',
  pos = { x = 4, y = 1 },
  badge_colour = HEX '303030',
  config = {},
  calculate = function(self, card, context)
    if context.press_play and context.cardarea == G.play then
      Sculio.black_seal_played = Sculio.black_seal_played or {}
      Sculio.black_seal_played[#Sculio.black_seal_played + 1] = card
      SMODS.debuff_card(card, true, debuff_source)
    end
  end,
}

-- Route held Black Seals through the same score and destruction contexts as played cards.
local function include_black_seals(cards)
  local included = SMODS.shallow_copy(cards or {})
  for _, held_card in ipairs(G.hand and G.hand.cards or {}) do
    if held_card.seal == 'Sculio_black' and not SMODS.in_scoring(held_card, included) then
      included[#included + 1] = held_card
    end
  end
  return included
end

local score_card_ref = SMODS.score_card
SMODS.score_card = function(card, context, ...)
  if context and G.hand and context.cardarea == G.hand and card.seal == 'Sculio_black'
      and type(context.full_hand) == 'table' and type(context.scoring_hand) == 'table' then
    local scoring_context = SMODS.shallow_copy(context)
    scoring_context.cardarea = G.play
    scoring_context.full_hand = include_black_seals(context.full_hand)
    scoring_context.scoring_hand = include_black_seals(context.scoring_hand)
    return score_card_ref(card, scoring_context, ...)
  end
  return score_card_ref(card, context, ...)
end

local calculate_destroying_cards_ref = SMODS.calculate_destroying_cards
SMODS.calculate_destroying_cards = function(context, cards_destroyed, scoring_hand, ...)
  if context and G.hand and context.cardarea == G.hand then
    local scoring_context = SMODS.shallow_copy(context)
    scoring_context.full_hand = include_black_seals(context.full_hand)
    scoring_context.scoring_hand = include_black_seals(scoring_hand or context.scoring_hand)
    return calculate_destroying_cards_ref(scoring_context, cards_destroyed, scoring_context.scoring_hand, ...)
  end
  return calculate_destroying_cards_ref(context, cards_destroyed, scoring_hand, ...)
end

local calculate_ref = Sculio.calculate
Sculio.calculate = function(self, context)
  if context.after or context.debuffed_hand then
    for _, card in ipairs(Sculio.black_seal_played or {}) do
      SMODS.debuff_card(card, nil, debuff_source)
    end
    Sculio.black_seal_played = nil
  end
  return calculate_ref(self, context)
end
