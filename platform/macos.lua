local wezterm = require("wezterm")
local M = {}

function M.configure(cfg)
	cfg.background = require("background.macos")
	cfg.font = wezterm.font_with_fallback({
		{
			family = "Hack Nerd Font",
			weight = "Regular",
			italic = true,
		},

		{ family = "FiraCode Nerd Font", weight = "Regular", italic = true },
	})
	cfg.color_scheme = "Everblush"
	cfg.font_size = 18.0
	cfg.initial_cols = 120
	cfg.initial_rows = 45
	cfg.window_background_opacity = 1.0
	return cfg
end

return M
