local M = {}

function M.config()
	local fonts = require("personalization.font")
	local cfg = require("platform.baseline").config({
		-- colorscheme = "Girlfailure Goth",
		-- colorscheme = "Kanagawa Dragon (Gogh)",
		-- colorscheme = "kanagawabones",
		colorscheme = "Neo Gotham",
		font = fonts.term_font_openmono_kinky,
		fallback = fonts.term_font_openmono_nerd,
		fontsize = 14.0,
	}) ---@type Config

	local wezterm = require("wezterm") ---@type Wezterm

	cfg.term = "xterm-256color"
	cfg.default_prog = { "pwsh", "-NoLogo" }
	cfg.initial_cols = 120
	cfg.initial_rows = 50
	cfg.window_decorations = "TITLE|RESIZE"

	cfg.window_frame = {
		font = wezterm.font(fonts.font_window_frame),
		font_size = 10,
		active_titlebar_bg = "#050506",
		inactive_titlebar_bg = "#050506",
	}

	cfg.background = require("personalization.background").new_background({
		black_strength = 0.45,
		background = {
			image = "bg.png",
			opacity = 1.00,
			color_correction = {
				hue = 1.0,
				saturation = 1.15,
				brightness = 0.15,
			},
		},
		gradient = {
			name = "batman_beyond",
			opacity = 0.15,
			orientation = {
				Linear = { angle = -90.0 },
			},
		},
	})

	cfg.webgpu_power_preference = "HighPerformance"
	return cfg
end

return M
