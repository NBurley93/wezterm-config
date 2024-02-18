-- Configure keybinds
local act = require("wezterm").action
local M = {}

function M.config()
	local cfg = {}
	local keys = {
		{
			key = "|",
			mods = "CTRL|SHIFT",
			action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }),
		},
		{
			key = "_",
			mods = "CTRL|SHIFT",
			action = act.SplitVertical({ domain = "CurrentPaneDomain" }),
		},
		{
			key = "LeftArrow",
			mods = "CTRL|SHIFT",
			action = act.ActivatePaneDirection("Left"),
		},
		{
			key = "RightArrow",
			mods = "CTRL|SHIFT",
			action = act.ActivatePaneDirection("Right"),
		},
		{
			key = "UpArrow",
			mods = "CTRL|SHIFT",
			action = act.ActivatePaneDirection("Up"),
		},
		{
			key = "DownArrow",
			mods = "CTRL|SHIFT",
			action = act.ActivatePaneDirection("Down"),
		},
		{
			key = "LeftArrow",
			mods = "CTRL|ALT",
			action = act.AdjustPaneSize({ "Left", 5 }),
		},
		{
			key = "RightArrow",
			mods = "CTRL|ALT",
			action = act.AdjustPaneSize({ "Right", 5 }),
		},
		{
			key = "UpArrow",
			mods = "CTRL|ALT",
			action = act.AdjustPaneSize({ "Up", 5 }),
		},
		{
			key = "DownArrow",
			mods = "CTRL|ALT",
			action = act.AdjustPaneSize({ "Down", 5 }),
		},
		{
			key = "x",
			mods = "CTRL|SHIFT",
			action = act.CloseCurrentPane({ confirm = true }),
		},
	}
	cfg.keys = keys
	return cfg
end

return M.config()
