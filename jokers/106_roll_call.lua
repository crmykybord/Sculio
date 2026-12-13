SMODS.Joker {
  key = 'roll_call',
  attributes = { 'mult', 'rank' },
  eternal_compat = true,
  blueprint_compat = false,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = { mult = 20, played_ranks = {} } },
  unlocked = true,
  discovered = false,
  rarity = 1, -- Common
  atlas = 'Sculio',
  pos = { x = 5, y = 10 },
  cost = 5,
  loc_vars = function(self, info_queue, card)
    local extra = card and card.ability and card.ability.extra or self.config.extra
    local ranks = {}
    for _, rank in ipairs(extra.played_ranks or {}) do
      ranks[#ranks + 1] = localize(rank, 'ranks')
    end
    return { vars = { extra.mult, #ranks > 0 and table.concat(ranks, ', ') or '-' } }
  end,
  calculate = function(self, card, context)
    local extra = card.ability.extra
    if context.joker_main and not context.blueprint then
      local played_ranks = extra.played_ranks or {}
      local seen = {}
      for _, rank in ipairs(played_ranks) do seen[rank] = true end
      local has_new_rank = false
      for _, hand_card in ipairs(context.full_hand or {}) do
        local rank = hand_card.base and hand_card.base.value
        if rank and not seen[rank] then
          has_new_rank = true
          seen[rank] = true
          played_ranks[#played_ranks + 1] = rank
        end
      end
      extra.played_ranks = played_ranks
      if has_new_rank then return { mult = extra.mult } end
    end
    if context.end_of_round and context.main_eval and context.beat_boss and not context.blueprint then
      extra.played_ranks = {}
    end
  end,
}
