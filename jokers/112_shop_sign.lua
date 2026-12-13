local function sculio_shop_sign_sprite_change(card)
  if not (card and card.ability and card.ability.extra) then return end
  local extra = card.ability.extra
  local idx = extra.base_y * 10 + extra.base_x
  if extra.side == 'B' then idx = idx + 1 end
  if card.children and card.children.center and card.children.center.set_sprite_pos then
    card.children.center:set_sprite_pos({ x = idx % 10, y = math.floor(idx / 10) })
  end
end

SMODS.Joker {
  key = 'shop_sign',
  attributes = { 'economy', 'xmult' },
  eternal_compat = true,
  blueprint_compat = true,
  perishable_compat = true,
  rental_compat = true,
  config = { extra = { side = 'A', base_x = 1, base_y = 11, money = 3, x_mult = 0.75 } },
  unlocked = true,
  discovered = false,
  rarity = 3, -- Rare
  atlas = 'Sculio',
  pos = { x = 1, y = 11 },
  cost = 8,
  loc_vars = function(self, info_queue, card)
    local side = card and card.ability and card.ability.extra.side == 'B' and 'b' or 'a'
    return { key = self.key .. '_' .. side, vars = {} }
  end,
  set_sprites = function(self, card, front)
    if not (card and card.ability and card.ability.extra) then return end
    card.ability.extra.side = card.ability.extra.side or 'A'
    if self.discovered or (card and card.bypass_discovery_center) then
      sculio_shop_sign_sprite_change(card)
    end
  end,
  calculate = function(self, card, context)
    local extra = card.ability.extra
    if context.individual and context.cardarea == G.play
        and context.other_card and not context.repetition and context.scoring_hand
        and SMODS.in_scoring(context.other_card, context.scoring_hand) then
      if extra.side == 'A' then
        return { dollars = extra.money, card = context.other_card }
      else
        return { xmult = extra.x_mult, card = context.other_card }
      end
    end
    if context.after and not context.blueprint then
      extra.side = extra.side == 'A' and 'B' or 'A'
      G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
          if not card or card.REMOVED then return true end
          card.pinch.x = true
          if card.VT.w > 0 then return false end
          sculio_shop_sign_sprite_change(card)
          card.pinch.x = false
          play_sound('card1')
          card:juice_up(0.5, 0.5)
          return true
        end
      }))
      local is_open = extra.side == 'A'
      return {
        message = localize(is_open and 'k_Sculio_shop_sign_open' or 'k_Sculio_shop_sign_closed'),
        colour = is_open and G.C.MONEY or G.C.MULT,
        card = card
      }
    end
  end
}
