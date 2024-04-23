-- Configure keybinds
local act = require("wezterm").action
local M = {}

local SplitMod = "SHIFT|ALT"
local SizeMod = "ALT"

function M.config()
	local cfg = {}
	local keys = {
		{
			key = "h",
			mods = SplitMod,
			action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }),
		},
		{
			key = "v",
			mods = SplitMod,
			action = act.SplitVertical({ domain = "CurrentPaneDomain" }),
		},
		{
			key = "LeftArrow",
			mods = SplitMod,
			action = act.ActivatePaneDirection("Left"),
		},
		{
			key = "RightArrow",
			mods = SplitMod,
			action = act.ActivatePaneDirection("Right"),
		},
		{
			key = "UpArrow",
			mods = SplitMod,
			action = act.ActivatePaneDirection("Up"),
		},
		{
			key = "DownArrow",
			mods = SplitMod,
			action = act.ActivatePaneDirection("Down"),
		},
		{
			key = "x",
			mods = SplitMod,
			action = act.CloseCurrentPane({ confirm = true }),
		},
		{
			key = "s",
			mods = SplitMod,
			action = act.PaneSelect({ alphabet = "1234567890" }),
		},
		{
			key = "RightArrow",
			mods = SizeMod,
			action = act.AdjustPaneSize({ "Right", 5 }),
		},
		{
			key = "LeftArrow",
			mods = SizeMod,
			action = act.AdjustPaneSize({ "Left", 5 }),
		},
		{
			key = "UpArrow",
			mods = SizeMod,
			action = act.AdjustPaneSize({ "Up", 5 }),
		},
		{
			key = "DownArrow",
			mods = SizeMod,
			action = act.AdjustPaneSize({ "Down", 5 }),
		},
		{
			key = "V",
			mods = "CTRL",
			action = act.PasteFrom("Clipboard"),
		},
	}
	cfg.keys = keys
	return cfg
end

return M.config()
