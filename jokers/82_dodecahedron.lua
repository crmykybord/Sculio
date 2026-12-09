SMODS.Joker {
  key = 'dodecahedron',
  attributes = { 'xmult', 'chips', 'mult', 'money', 'planet', 'random' },
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = { x_mult = 2, money = 8, chips = 250, mult = 35, levels = 1, effect = 'xmult' } },
  unlocked = true,
  discovered = false,
  rarity = 2, -- Uncommon
  atlas = 'Sculio',
  pos = { x = 4, y = 8 },
  cost = 7,
  EFFECTS = { 'xmult', 'money', 'chips', 'mult', 'level' },
  copied_effects = setmetatable({}, { __mode = 'k' }),
  roll_effect = function(self, card)
    local extra = card.ability.extra
    local hands_played = G.GAME.current_round.hands_played
    local salt = 'dodecahedron_' .. tostring(hands_played) .. '_' .. tostring(G.GAME.round or 0)
    extra.effect = self.EFFECTS[math.floor(pseudoseed(salt) * #self.EFFECTS) + 1]
  end,
  roll_copied_effect = function(self, card, copier, extra, hands_played)
    local by_copier = self.copied_effects[card]
    if not by_copier then
      by_copier = setmetatable({}, { __mode = 'k' })
      self.copied_effects[card] = by_copier
    end

    local roll = by_copier[copier]
    if not roll or roll.hands_played ~= hands_played then
      local choices = {}
      for _, effect in ipairs(self.EFFECTS) do
        if effect ~= extra.effect then choices[#choices + 1] = effect end
      end
      local salt = 'sculio_dodecahedron_copy_' .. tostring(hands_played) .. '_' .. tostring(G.GAME.round or 0)
      local index = math.floor(pseudoseed(salt) * #choices) + 1
      roll = { hands_played = hands_played, effect = choices[index] }
      by_copier[copier] = roll
    end
    return roll.effect
  end,
  calculate = function(self, card, context)
    if context.before then
      local extra = card.ability.extra
      local hands_played = G.GAME.current_round.hands_played
      if extra.last_hand ~= hands_played then
        self:roll_effect(card)
        extra.last_hand = hands_played
      end
      local eff_card = context.blueprint_card or card
      local effect = extra.effect
      local copier = context.blueprint_copier or context.blueprint_card
      if context.blueprint and copier then
        effect = self:roll_copied_effect(card, copier, extra, hands_played)
      end
      if effect == 'money' then
        ease_dollars(extra.money)
        card_eval_status_text(eff_card, 'dollars', extra.money)
      elseif effect == 'level' and context.scoring_name and G.GAME.hands[context.scoring_name] then
        level_up_hand(eff_card, context.scoring_name, false, extra.levels)
      end
    end

    if context.joker_main then
      local extra = card.ability.extra
      local effect = extra.effect
      local copier = context.blueprint_copier or context.blueprint_card
      if context.blueprint and copier then
        effect = self:roll_copied_effect(card, copier, extra, G.GAME.current_round.hands_played)
      end
      if effect == 'xmult' then return { xmult = extra.x_mult } end
      if effect == 'chips' then return { chips = extra.chips } end
      if effect == 'mult' then return { mult = extra.mult } end
    end
  end
}