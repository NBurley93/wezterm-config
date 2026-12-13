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
	cfg.window_decorations = "TITLE|RESIZE"

	cfg.window_frame = {
		font = wezterm.font(fonts.font_window_frame),
		font_size = 11,
		active_titlebar_bg = "#050506",
		inactive_titlebar_bg = "#050506",
	}

	wezterm.on("gui-startup", function(cmd)
		local screens = wezterm.gui.screens()
		local screen = screens.active or screens.main

		local width = math.floor(screen.width * 0.65)
		local height = math.floor(screen.height * 0.88)
		local x = math.floor(screen.width * 0.02)
		local y = math.floor(screen.height * 0.02)

		cmd = cmd or {}
		cmd.position = cmd.position or {
			x = x,
			y = y,
			origin = "ActiveScreen",
		}

		local _, _, window = wezterm.mux.spawn_window(cmd)
		window:gui_window():set_inner_size(width, height)
	end)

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
