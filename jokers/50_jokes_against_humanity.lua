local function pick_two_distinct(list)
  local n = #list
  if n == 0 then return nil, nil end
  if n == 1 then return list[1], nil end
  local a = pseudorandom('jokes_against_humanity_pick_a', 1, n)
  local b = pseudorandom('jokes_against_humanity_pick_b', 1, n - 1)
  if b >= a then b = b + 1 end
  return list[a], list[b]
end

local function can_be_victim(card, target)
  return target and target ~= card and not target.gone and not target.REMOVED and not target.debuff
    and target.config and target.config.center
    and target.config.center.key ~= card.config.center.key
end

local function debuff_source(card)
  -- Keep each copy's cleanup from removing another copy's debuff.
  return 'sculio_jokes_against_humanity_' .. tostring(card.sort_id)
end

local function clear_victims(card)
  for _, target in ipairs(card.ability.extra.debuffed_jokers or {}) do
    if target and target.ability then
      SMODS.debuff_card(target, false, debuff_source(card))
    end
  end
  card.ability.extra.debuffed_jokers = {}
end

SMODS.Joker {
  key = 'jokes_against_humanity',
  attributes = { 'xmult', 'chance', 'joker' },
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = { x_mult = 4, odds = 4, debuffed_jokers = {} } },
  unlocked = true,
  discovered = false,
  rarity = 3,
  atlas = 'Sculio',
  pos = { x = 2, y = 5 },
  cost = 10,
  loc_vars = function(self, info_queue, card)
    local n, d = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'jokes_against_humanity')
    return { vars = { card.ability.extra.x_mult, n, d } }
  end,
  remove_from_deck = function(self, card, from_debuff)
    clear_victims(card)
  end,
  calculate = function(self, card, context)
    if context.press_play and not context.blueprint then
      clear_victims(card)

      local available = {}
      for _, j in ipairs(G.jokers.cards) do
        if can_be_victim(card, j) then
          table.insert(available, j)
        end
      end
      local a, b = pick_two_distinct(available)

      for _, target in ipairs({ a, b }) do
        if can_be_victim(card, target)
            and SMODS.pseudorandom_probability(card, 'jokes_against_humanity', 1, card.ability.extra.odds, 'jokes_against_humanity') then
          SMODS.debuff_card(target, true, debuff_source(card))
          if target.debuff then
            table.insert(card.ability.extra.debuffed_jokers, target)
            local victim = target
            G.E_MANAGER:add_event(Event({
              trigger = 'immediate',
              func = function()
                if not victim.REMOVED and not victim.gone then victim:juice_up(0.3, 0.3) end
                return true
              end
            }))
          end
        end
      end
    end

    if context.final_scoring_step and not context.blueprint then
      G.E_MANAGER:add_event(Event({
        func = function()
          clear_victims(card)
          return true
        end
      }))
    end

    if context.joker_main then
      return { xmult = card.ability.extra.x_mult }
    end
  end
}
