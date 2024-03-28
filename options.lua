local wezterm = require("wezterm")
local M = {}

function M.config()
	local cfg = {}
	cfg.animation_fps = 144
	cfg.cursor_blink_rate = 800
	cfg.default_cursor_style = "BlinkingBlock"
	cfg.exit_behavior = "CloseOnCleanExit"
	cfg.exit_behavior_messaging = "Brief"
	cfg.enable_csi_u_key_encoding = true
	wezterm.on("update-right-status", function(window, _)
		local date = wezterm.strftime("%a, %b %d - %I:%M:%S %P")

		window:set_right_status(wezterm.format({
			{ Attribute = { Underline = "Single" } },
			{ Attribute = { Italic = true } },
			{ Text = date .. "  " },
		}))
	end)

	cfg.enable_tab_bar = true
	cfg.hide_tab_bar_if_only_one_tab = false

	return cfg
end

return M.config()
