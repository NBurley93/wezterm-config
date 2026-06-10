local M = {}

function M.config()
	cfg = require("platform.baseline").config() ---@type Config
	cfg.term = "xterm"
	cfg.default_prog = { "pwsh", "-NoLogo" }
	cfg.initial_cols = 220
	cfg.initial_rows = 60
	cfg.background = require("personalization.background").new_background({
		black_strength = 0.90,
		background = {
			image = "bg.png",
			opacity = 1.00,
			color_correction = {
				hue = 1.0,
				saturation = 1.15,
				brightness = 0.85,
			},
		},
		gradient = {
			name = "dusk",
			opacity = 0.85,
			orientation = {
				Linear = { angle = 90.0 },
			},
		},
		character = {
			opacity = 0.98,
			image = "engineer_america.png",
		},
	})

	-- Transparency
	cfg.window_background_opacity = 0.0
	-- cfg.win32_system_backdrop = "Mica"
	cfg.front_end = "WebGpu"
	cfg.webgpu_power_preference = "HighPerformance"
	return cfg
end

return M
