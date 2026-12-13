Sculio = SMODS.current_mod
SMODS.Atlas { key = 'Sculio', path = 'Sculio.png', px = 71, py = 95 }
SMODS.Atlas { key = 'Sculio_Tags', path = 'Tags.png', px = 34, py = 34 }
SMODS.Atlas { key = 'Sculio_Consumables', path = 'Consumables.png', px = 71, py = 95 }
SMODS.Atlas { key = 'Sculio_Enhancements', path = 'Enhancements.png', px = 71, py = 95 }
SMODS.Atlas { key = 'Sculio_Booster', path = 'Booster Packs.png', px = 71, py = 95 }
SMODS.Atlas { key = 'Sculio_Vouchers', path = 'Vouchers.png', px = 71, py = 95 }
SMODS.Atlas { key = 'Sculio_Tags_Golden', path = 'Golden Tags.png', px = 34, py = 34 } -- Requires All in Jest mod
SMODS.Atlas { key = 'Sculio_Sleeves', path = 'sleeves.png', px = 73, py = 95 } -- Requires Cards Sleeves Mod
SMODS.ConsumableType { key = 'inverted_tarot_sculio', primary_colour = HEX 'A84C45', secondary_colour = HEX 'A84C45', collection_rows = { 6, 5 } }
SMODS.UndiscoveredSprite { key = 'inverted_tarot_sculio', atlas = 'Sculio_Consumables', pos = { x = 2, y = 2 } }

local _sculio_init_localization = init_localization
init_localization = function()
  _sculio_init_localization()
  if G and G.ARGS and G.ARGS.LOC_COLOURS and G.C and G.C.SECONDARY_SET then
    G.ARGS.LOC_COLOURS.inverted = G.C.SECONDARY_SET.inverted_tarot_sculio
  end
end

SMODS.current_mod.optional_features = function()
  return { post_trigger = true, retrigger_joker = true, object_weights = true }
end

assert(SMODS.load_file('libs/utils.lua'))()
assert(SMODS.load_file('libs/deckskins.lua'))()

-- Load cards: https://github.com/neatoqueen/NeatoJokers/blob/main/NeatoJokers.lua#L32
local function load_dir(subdir, skip_files)
  local files = NFS.getDirectoryItems(SMODS.current_mod.path .. subdir)

  table.sort(files, function(a, b)
    local a_num = tonumber(a:match('^(%d+)_')) or 0
    local b_num = tonumber(b:match('^(%d+)_')) or 0
    return a_num < b_num
  end)

  for _, filename in ipairs(files) do
    if not (skip_files and skip_files[filename]) then
      assert(SMODS.load_file(subdir .. '/' .. filename))()
    end
  end
end

-- Temporarily disabled content: remove entries to re-enable
local skip_files = {
  -- Disable until they have a proper sprite
  ['berserk.lua'] = true,
  ['trap.lua'] = true,
  -- Disabled until they have an effect
  ['09_arbitrariness.lua'] = true,
  ['17_the_siege.lua'] = true,
  -- Jokers without an effect
  ['105_ambulance_chaser.lua'] = true,
  ['106_roll_call.lua'] = true,
  ['107_psychosis.lua'] = true,
  ['108_anti_piracy.lua'] = true,
  ['109_keeper.lua'] = true,
  ['110_sugary_cereal.lua'] = true,
  ['111_cheque.lua'] = true,
  ['114_petrified_clover.lua'] = true,
  ['116_fake_id.lua'] = true,
  ['117_dissimulation.lua'] = true,
}

load_dir('jokers', skip_files)
load_dir('consumables', skip_files)
load_dir('enhancements', skip_files)
load_dir('seals', skip_files)
load_dir('tags', skip_files)
load_dir('boosters', skip_files)
load_dir('vouchers', skip_files)
load_dir('decks', skip_files)
-- Cross Mod stuff
if CardSleeves then
  load_dir('Crossmod/sleeves')
end

assert(SMODS.load_file('libs/shuffle.lua'))()

-- Multiplayer compatibility
if MP and MP.DECK and MP.DECK.ban_card then
	sendDebugMessage("Sculio MP compatibility active", "MULTIPLAYER")
	for _, mp_banned in ipairs({ 'j_Sculio_reach', 'j_Sculio_getaway_card', 'j_Sculio_skipping_stones' }) do
		MP.DECK.ban_card(mp_banned)
	end
end
