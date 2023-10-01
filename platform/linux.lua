local wezterm = require("wezterm")
local M = {}

function M.configure(cfg)
	cfg.font = wezterm.font("3270 Nerd Font Mono", { weight = "Bold", italic = true })
	cfg.font_size = 16.0
	cfg.color_scheme = "Kanagawa (Gogh)"
	cfg.background = require("background.linux")
	cfg.window_background_opacity = 0.8
	return cfg
end

return M
