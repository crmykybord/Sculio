SMODS.Consumable {
  key = 'rebirth',
  set = 'inverted_tarot_sculio',
  atlas = 'Sculio_Consumables',
  pos = { x = 3, y = 1 },
  unlocked = true,
  discovered = false,
  cost = 3,
  config = { max_highlighted = 2, min_highlighted = 2 },
  loc_vars = function(self, info_queue, card)
    local target_count = Sculio.distorted() and 4 or 3
    return { vars = { Sculio.max_highlighted(card), target_count }, key = Sculio.distorted_key(self) }
  end,
  can_use = function(self, card)
    if not Sculio.can_select(card) then return false end
    local target_count = Sculio.distorted() and 4 or 3
    if #G.hand.cards - #G.hand.highlighted < target_count then return false end
    if Sculio.distorted() then
      for _, source in ipairs(G.hand.highlighted) do
        if source.config.center_key ~= 'c_base' or source.seal or source.edition then
          return true
        end
      end
      return false
    end
    return true
  end,
  use = function(self, card, area, copier)
    Sculio.track_inverted_use(card)
    local distorted = Sculio.distorted()
    local target_count = distorted and 4 or 3
    local sources = {}
    for _, c in ipairs(G.hand.highlighted) do sources[#sources + 1] = c end

    local hand = {}
    for _, c in ipairs(G.hand.cards) do hand[#hand + 1] = c end

    local pools = { enhancement = {}, seal = {}, edition = {} }
    for _, source in ipairs(sources) do
      if source.config.center_key ~= 'c_base' then
        pools.enhancement[#pools.enhancement + 1] = source.config.center_key
      end
      if source.seal then pools.seal[#pools.seal + 1] = source.seal end
      if source.edition then pools.edition[#pools.edition + 1] = copy_table(source.edition) end
    end
    local kinds = {}
    for _, kind in ipairs({ 'enhancement', 'seal', 'edition' }) do
      if #pools[kind] > 0 then kinds[#kinds + 1] = kind end
    end

    local targets = {}
    for _, c in ipairs(hand) do
      local selected = false
      for _, source in ipairs(sources) do
        if source == c then selected = true break end
      end
      if not selected then
        targets[#targets + 1] = c
      end
    end
    pseudoshuffle(targets, pseudoseed('sculio_reborn_t'))
    local chosen = {}
    for i = 1, math.min(target_count, #targets) do chosen[#chosen + 1] = targets[i] end

    if not distorted then
      local last_enhanced
      for _, source in ipairs(sources) do
        if source.config.center_key ~= 'c_base' then
          last_enhanced = {
            enhancement = source.config.center_key,
            seal = source.seal,
            edition = source.edition and copy_table(source.edition) or nil,
          }
        end
        Sculio.remember_destroyed(source)
        SMODS.destroy_cards(source)
      end
      if last_enhanced then G.GAME.Sculio_last_destroyed = last_enhanced end
      delay(0.4)
    end
    if #kinds == 0 then return end
    Sculio.flip_highlighted(card, chosen, function()
      for i, target in ipairs(chosen) do
        local got = false
        for _, kind in ipairs(kinds) do
          if pseudorandom(pseudoseed('sculio_reborn_' .. kind .. i)) < 0.4 then
            local value = pseudorandom_element(pools[kind], pseudoseed('sculio_reborn_' .. kind .. '_pick' .. i))
            if Sculio.apply_modifier(target, { kind = kind, value = value }) then got = true end
          end
        end
        if not got then
          local kind = pseudorandom_element(kinds, pseudoseed('sculio_reborn_force' .. i))
          local value = pseudorandom_element(pools[kind], pseudoseed('sculio_reborn_force_' .. kind .. i))
          Sculio.apply_modifier(target, { kind = kind, value = value })
        end
      end
    end)
  end,
}
