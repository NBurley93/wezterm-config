-- Configure keybinds
local act = require("wezterm").action
local M = {}

function M.config()
	local cfg = {}
	local keys = {
		{
			key = "h",
			mods = "CTRL|SHIFT",
			action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }),
		},
		{
			key = "v",
			mods = "CTRL|SHIFT",
			action = act.SplitVertical({ domain = "CurrentPaneDomain" }),
		},
		{
			key = "h",
			mods = "ALT",
			action = act.ActivatePaneDirection("Left"),
		},
		{
			key = "l",
			mods = "ALT",
			action = act.ActivatePaneDirection("Right"),
		},
		{
			key = "k",
			mods = "ALT",
			action = act.ActivatePaneDirection("Up"),
		},
		{
			key = "j",
			mods = "ALT",
			action = act.ActivatePaneDirection("Down"),
		},
		{
			key = "x",
			mods = "ALT",
			action = act.CloseCurrentPane({ confirm = true }),
		},
		{
			key = "s",
			mods = "CTRL|SHIFT",
			action = act.PaneSelect({ alphabet = '1234567890' }),
		},
		{
			key = "RightArrow",
			mods = "ALT",
			action = act.AdjustPaneSize( { 'Right', 5 } ),
		},
		{
			key = "LeftArrow",
			mods = "ALT",
			action = act.AdjustPaneSize( { 'Left', 5 } ),
		},
		{
			key = "UpArrow",
			mods = "ALT",
			action = act.AdjustPaneSize( { 'Up', 5 } ),
		},
		{
			key = "DownArrow",
			mods = "ALT",
			action = act.AdjustPaneSize( { 'Down', 5 } ),
		},
	}
	cfg.keys = keys
	return cfg
end

return M.config()
