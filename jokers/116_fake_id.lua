local fake_id_hands = {}
local fake_id_blacklist = {
  m_Sculio_smeared = true,
  m_Sculio_experimental = true,
  m_Sculio_lead = true,
  m_wild = true,
  m_gold = true,
  m_steel = true,
}

local function enhancement_pool()
  local options = {}
  for _, center in pairs(G.P_CENTERS) do
    if center.set == 'Enhanced' and not center.no_rank and center.key ~= 'm_wild'
        and not fake_id_blacklist[center.key] and Sculio.in_pool(center) then
      options[#options + 1] = center.key
    end
  end
  table.sort(options)
  return options
end

local function pick_enhancement(card)
  local options = enhancement_pool()
  if #options == 0 then return nil end
  local hand = G.GAME.current_round and G.GAME.current_round.hands_played or 0
  local salt = 'sculio_fake_id_mimic_' .. tostring(G.GAME.round or 0) .. '_'
    .. tostring(hand) .. '_' .. tostring(card.ID)
  return options[math.floor(pseudohash(salt) * #options) + 1]
end

local function mimic_name(card)
  local key = card and pick_enhancement(card)
  if not key then return '?' end
  return localize { type = 'name_text', key = key, set = 'Enhanced' }
end

SMODS.Joker {
  key = 'fake_id',
  attributes = { 'enhancements', 'modify_card' },
  eternal_compat = true,
  blueprint_compat = false,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = {} },
  unlocked = true,
  discovered = false,
  rarity = 2, -- Uncommon
  atlas = 'Sculio',
  pos = { x = 6, y = 11 },
  cost = 6,
  loc_vars = function(self, info_queue, card)
    return { vars = { mimic_name(card) } }
  end,
  calculate = function(self, card, context)
    if context.before and not context.blueprint and context.scoring_hand then
      local enhancement = pick_enhancement(card)
      card.ability.extra = card.ability.extra or {}
      card.ability.extra.mimic = enhancement
      local state = { map = {}, targets = {} }
      for i = 1, math.min(3, #context.scoring_hand) do
        local scored = context.scoring_hand[i]
        state.map[scored] = enhancement
        state.targets[#state.targets + 1] = scored
        if SMODS.enh_cache then SMODS.enh_cache:write(scored, nil) end
      end
      fake_id_hands[card.ID] = state
    end

    if context.check_enhancement and context.other_card and not context.blueprint then
      local state = fake_id_hands[card.ID]
      local enhancement = state and state.map[context.other_card]
      if enhancement then return { [enhancement] = true } end
    end

    if context.after and not context.blueprint and context.scoring_hand then
      local state = fake_id_hands[card.ID]
      if state and SMODS.enh_cache then
        for _, scored in ipairs(state.targets) do
          SMODS.enh_cache:write(scored, nil)
        end
      end
      fake_id_hands[card.ID] = nil
    end
  end,
}
