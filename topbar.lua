local wezterm = require("wezterm")
local M = {}

function M.config(cfg)
	wezterm.on("update-right-status", function(window, _)
		local date = wezterm.strftime("%a, %b %d - %I:%M:%S %P")

		local frontend = cfg.front_end
		local adapter = { backend = "Unknown" }
		if frontend == 'WebGpu' then
			adapter = cfg.webgpu_preferred_adapter
		end

		window:set_right_status(wezterm.format({
			{ Attribute = { Underline = "Single" } },
			{ Attribute = { Italic = true } },
			{ Text = adapter.backend .. " " .. frontend .. " | " .. date .. "  " },
		}))
	end)

	cfg.enable_tab_bar = true
	cfg.hide_tab_bar_if_only_one_tab = false
	return cfg
end

return M
