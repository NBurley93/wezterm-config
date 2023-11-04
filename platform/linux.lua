local wezterm = require("wezterm")
local M = {}

function M.configure(cfg)
	cfg.font = wezterm.font_with_fallback({
		{
			family = "Hack Nerd Font",
			weight = "Regular",
			italic = true,
		},
		{ family = "FiraCode Nerd Font", weight = "Regular", italic = true },
	})
	cfg.font_size = 12.0
	cfg.color_scheme = "Kanagawa (Gogh)"
	cfg.background = require("background.linux")
	cfg.window_background_opacity = 0.8
	cfg.automatically_reload_config = true
	return cfg
end

return M
