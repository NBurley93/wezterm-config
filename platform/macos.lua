local wezterm = require("wezterm")
local M = {}

function M.configure(cfg)
	cfg.background = require("background.macos")
	cfg.font = wezterm.font("3270 Nerd Font Mono", { weight = "Bold", italic = true })
	cfg.color_scheme = "Kanagawa (Gogh)"
	cfg.font_size = 18.0
	cfg.initial_cols = 120
	cfg.initial_rows = 45
	cfg.window_background_opacity = 0.8
	return cfg
end

return M
