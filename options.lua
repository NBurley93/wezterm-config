local wezterm = require("wezterm")
local M = {}

function M.config()
	local cfg = {}
	cfg.animation_fps = 144
	cfg.cursor_blink_rate = 0
	cfg.default_cursor_style = "SteadyBlock"
	cfg.exit_behavior = "CloseOnCleanExit"
	cfg.exit_behavior_messaging = "Brief"
	cfg.enable_csi_u_key_encoding = true
	cfg.enable_tab_bar = true
	cfg.hide_tab_bar_if_only_one_tab = false

    cfg.enable_scroll_bar = false
    cfg.enable_tab_bar = false

    cfg.window_padding = {
        top = 15,
        left = 15,
        bottom = 15,
        right = 15
    }

    cfg.term = 'wezterm'

	return cfg
end

return M.config()
