local M = {}

function M.config()
	local cfg = {} ---@type Config
	cfg.animation_fps = 165
	cfg.cursor_blink_ease_in = "Linear"
	cfg.cursor_blink_ease_out = "Linear"
	cfg.cursor_thickness = 2
	cfg.cursor_blink_rate = 750
	cfg.default_cursor_style = "BlinkingUnderline"
	cfg.exit_behavior = "CloseOnCleanExit"
	cfg.exit_behavior_messaging = "Brief"
	cfg.enable_csi_u_key_encoding = true
	cfg.enable_tab_bar = true
	cfg.hide_tab_bar_if_only_one_tab = false

	cfg.window_padding = {
		top = 0,
		left = 0,
		bottom = 0,
		right = 0,
	}

	cfg.inactive_pane_hsb = {
		saturation = 1.0,
		brightness = 0.10,
	}

	return cfg
end

return M.config()
