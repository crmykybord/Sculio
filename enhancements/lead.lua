SMODS.Enhancement {
  key = 'lead',
  atlas = 'Sculio_Enhancements',
  pos = { x = 0, y = 0 },
  config = {},
  loc_vars = function(self, info_queue, card)
    return { vars = {} }
  end,
  in_pool = function(self)
    return false
  end,
}
-- Logic is inside the lib files