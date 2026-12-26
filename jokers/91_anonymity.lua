SMODS.Joker {
  key = 'anonymity',
  attributes = { 'mult', 'scaling', 'face' },
  eternal_compat = true,
  blueprint_compat = false,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = { gain = 1, mult = 0 } },
  unlocked = true,
  discovered = false,
  rarity = 2, -- Uncommon
  atlas = 'Sculio',
  pos = { x = 2, y = 9 },
  cost = 6,
  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.gain, card.ability.extra.mult } }
  end,
  calculate = function(self, card, context)
    local FACE_DOWN = 'Sculio_anonymity_face_down'
    if context.stay_flipped and context.other_card and context.other_card.ability then
      if context.to_area == G.hand then
        if context.other_card:is_face() then
          return { stay_flipped = true }
        end
      elseif context.to_area == G.play then
        context.other_card.ability[FACE_DOWN] = context.other_card.facing == 'back' or nil
      end
    end
    if context.individual and context.cardarea == G.play and context.other_card
        and context.other_card.ability[FACE_DOWN] then
      card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.gain
      return { extra = { message = localize { type = 'variable', key = 'a_mult', vars = { card.ability.extra.gain } }, colour = G.C.MULT } }
    end
    if context.after then
      for _, played in ipairs(context.full_hand or {}) do
        if played.ability then played.ability[FACE_DOWN] = nil end
      end
    end
    if context.joker_main and card.ability.extra.mult > 0 then
      return { mult = card.ability.extra.mult }
    end
  end
}