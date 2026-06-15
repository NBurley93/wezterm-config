local M = {}

function M.config()
	local fonts = require("personalization.font")
	cfg = require("platform.baseline").config({
		colorscheme = "Girlfailure Goth",
		font = fonts.term_font_hack,
		fallback = fonts.term_font_firacode,
		fontsize = 15.0,
	}) ---@type Config
	local wezterm = require("wezterm")

	cfg.term = "xterm"
	cfg.default_prog = { "pwsh", "-NoLogo" }
	cfg.initial_cols = 220
	cfg.initial_rows = 60
	cfg.window_decorations = "RESIZE"

	cfg.window_frame = {
		font = wezterm.font(fonts.font_window_frame),
		font_size = 10,
	}

	wezterm.on("update-status", function(window)
		local SOLID_LEFT_ARROW = ""

		local color_scheme = window:effective_config().resolved_palette
		local bg = color_scheme.background
		local fg = color_scheme.foreground

		window:set_right_status(wezterm.format({
			{ Background = { Color = "none" } },
			{ Foreground = { Color = bg } },
			{ Text = SOLID_LEFT_ARROW },

			{ Background = { Color = bg } },
			{ Foreground = { Color = fg } },
			{ Text = " " .. wezterm.hostname() .. " | " .. wezterm.strftime("%a %b %-d %I:%M %P") .. " " },
		}))
	end)

	wezterm.on("window-config-reloaded", function(window, pane)
		window:toast_notification("wezterm", "Configuration reloaded.", nil, 3000)
	end)

	-- Start maximized window
	local mux = wezterm.mux
	wezterm.on("gui-startup", function()
		local _, _, window = mux.spawn_window({})
		window:gui_window():maximize()
	end)

	cfg.background = require("personalization.background").new_background({
		black_strength = 0.75,
		background = {
			image = "bg.png",
			opacity = 0.00,
			color_correction = {
				hue = 1.0,
				saturation = 1.15,
				brightness = 0.15,
			},
		},
		gradient = {
			name = "dusk",
			opacity = 0.75,
			orientation = {
				Linear = { angle = 90.0 },
			},
		},
		character = {
			opacity = 0.00,
			image = "engineer_america.png",
		},
	})

	-- Transparency
	cfg.window_background_opacity = 0.0
	-- cfg.win32_system_backdrop = "Acrylic"
	cfg.front_end = "WebGpu"
	cfg.webgpu_power_preference = "HighPerformance"
	return cfg
end

return M
