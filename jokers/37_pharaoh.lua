local function pharaoh_debuff_immune(target)
  if not target then return false end
  for _, mod in ipairs(SMODS.mod_list or {}) do
    if mod.set_debuff and type(mod.set_debuff) == 'function' then
      local ok, res = pcall(mod.set_debuff, target)
      if ok and res == 'prevent_debuff' then return true end
    end
  end
  if BUNCOMOD and BUNCOMOD.content and type(BUNCOMOD.content.set_debuff) == 'function' then
    local ok, res = pcall(BUNCOMOD.content.set_debuff, target)
    if ok and res == 'prevent_debuff' then return true end
  end
  for _, v in pairs(target.ability and target.ability.debuff_sources or {}) do
    if v == 'prevent_debuff' then return true end
  end
  return false
end

SMODS.Joker {
  key = 'pharaoh',
  attributes = { 'xmult', 'face', 'modify_card' },
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = { x_mult_bonus = 1.5 } },
  unlocked = true,
  discovered = false,
  rarity = 2, -- Uncommon
  atlas = 'Sculio',
  pos = { x = 8, y = 3 },
  cost = 10,
  loc_vars = function(self, info_queue, card)
    return { vars = { card.ability.extra.x_mult_bonus } }
  end,
  add_to_deck = function(self, card, from_debuff)
    if G.hand and G.hand.cards then
      for _, v in ipairs(G.hand.cards) do
        SMODS.recalc_debuff(v)
      end
    end
  end,
  remove_from_deck = function(self, card, from_debuff)
    if G.hand and G.hand.cards then
      for _, v in ipairs(G.hand.cards) do
        SMODS.recalc_debuff(v)
      end
    end
  end,
  calculate = function(self, card, context)
    if context.debuff_card
        and (context.debuff_card.ability.set == 'Default' or context.debuff_card.ability.set == 'Enhanced')
        and not SMODS.has_no_rank(context.debuff_card)
        and not context.debuff_card:is_face(true)
        and not pharaoh_debuff_immune(context.debuff_card) then
      return { debuff = true }
    end

    if context.individual and context.cardarea == G.play and context.other_card then
      if not context.other_card.debuff and context.other_card:is_face() then
        return { xmult = card.ability.extra.x_mult_bonus, card = card }
      end
    end
  end
}
