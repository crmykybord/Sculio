local function reward_scale(base, count)
  if count and count > 5 then return base * 5 / count end
  return base
end

local function scale_reward_text(node, expected, count)
  if type(node) ~= 'table' then return end
  local cfg = node.config
  if node.n == G.UIT.T and cfg and cfg.text == expected then
    cfg.scale = reward_scale(cfg.scale or 0.35, count)
  end
  for _, child in ipairs(node.nodes or {}) do
    scale_reward_text(child, expected, count)
  end
end

local function update_hud_reward_scale(count)
  if not (G and G.HUD_blind and G.HUD_blind.get_UIE_by_ID) then return end
  local uie = G.HUD_blind:get_UIE_by_ID('dollars_to_be_earned')
  local obj = uie and uie.config and uie.config.object
  if obj and obj.config then
    local scale = reward_scale(0.45, count)
    obj.config.scale = scale
    obj.scale = scale
    if obj.update_text then obj:update_text() end
  end
end

local create_UIBox_blind_choice_ref = create_UIBox_blind_choice
create_UIBox_blind_choice = function(type, run_info)
  type = type or 'Small'
  if run_info or not (G and G.GAME and G.jokers) then
    return create_UIBox_blind_choice_ref(type, run_info)
  end

  local copies = #SMODS.find_card('j_Sculio_cheque')
  local choices = G.GAME.round_resets and G.GAME.round_resets.blind_choices
  local blind = choices and G.P_BLINDS[choices[type]]
  if copies == 0 or not blind then return create_UIBox_blind_choice_ref(type, run_info) end

  -- The selection UI reads blind prototypes before the live reward is changed.
  local no_reward = G.GAME.modifiers.no_blind_reward and G.GAME.modifiers.no_blind_reward[type]
  local original_dollars = blind.dollars
  local total_dollars = (no_reward and 0 or original_dollars or 0) + 4 * copies
  blind.dollars = total_dollars
  if no_reward then G.GAME.modifiers.no_blind_reward[type] = nil end
  local ok, result = pcall(create_UIBox_blind_choice_ref, type, run_info)
  blind.dollars = original_dollars
  if no_reward then G.GAME.modifiers.no_blind_reward[type] = no_reward end
  if not ok then error(result) end
  local expected = string.rep(localize('$'), total_dollars) .. '+'
  scale_reward_text(result, expected, total_dollars)
  return result
end

local blind_load_ref = Blind.load
function Blind:load(...)
  local ret = blind_load_ref(self, ...)
  if G and G.E_MANAGER and G.E_MANAGER.add_event then
    G.E_MANAGER:add_event(Event({
      trigger = 'after',
      delay = 0.05,
      func = function()
        update_hud_reward_scale(self.dollars or 0)
        return true
      end
    }))
  end
  return ret
end

SMODS.Joker {
  key = 'cheque',
  attributes = { 'passive' },
  eternal_compat = true,
  blueprint_compat = false,
  perishable_compat = true,
  rental_compat = true,
  config = {},
  unlocked = true,
  discovered = false,
  rarity = 3, -- Rare
  atlas = 'Sculio',
  pos = { x = 0, y = 11 },
  pixel_size = { w = 48, h = 93 },
  cost = 7,
  calculate = function(self, card, context)
    if context.setting_blind and not context.blueprint and G.GAME.blind then
      G.GAME.blind.dollars = (G.GAME.blind.dollars or 0) + 4
      G.GAME.blind.sound_pings = G.GAME.blind.dollars + 2
      G.GAME.current_round.dollars_to_be_earned = string.rep(localize('$'), G.GAME.blind.dollars)
      update_hud_reward_scale(G.GAME.blind.dollars)
    end
  end,
}
