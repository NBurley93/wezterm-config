local wezterm = require("wezterm")
local M = {}

function M.config(cfg)
	wezterm.on("update-right-status", function(window, _)
		local date = wezterm.strftime("%Y-%m-%d %H:%M:%S")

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

return M
