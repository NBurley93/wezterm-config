local M = {}

function M.config()
	local cfg = {} ---@type Config
	cfg.max_fps = 165
	cfg.animation_fps = 60
	cfg.scrollback_lines = 10000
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
		saturation = 0.9,
		brightness = 0.6,
	}

	return cfg
end

return M.config()
