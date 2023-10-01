local wezterm = require("wezterm")
local M = {}

function M.configure(cfg)
	cfg.default_prog = { "pwsh" }
	cfg.font = wezterm.font("FiraCode Nerd Font Mono", { weight = "Regular", italic = true })
	cfg.font_size = 14.0
	cfg.color_scheme = "Kanagawa (Gogh)"
	cfg.initial_cols = 120
	cfg.initial_rows = 45
	cfg.background = require("background.windows")
	return cfg
end

return M
