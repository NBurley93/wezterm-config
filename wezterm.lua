-- Pull in the wezterm API
local wezterm = require("wezterm") ---@type Wezterm
local funcs = require("funcs")

local window_status_texts = {}

wezterm.on("update-status", function(_, pane)
	local dimensions = pane:get_dimensions()
	local cols = dimensions and dimensions.cols or "N/a"
	local rows = dimensions and dimensions.viewport_rows or "N/a"

	local status_text = string.format("  %sx%s", cols, rows)

	window_status_texts[pane:pane_id()] = status_text
end)

wezterm.on("format-window-title", function(tab, _, tabs, _, _)
	local zoomed = ""
	local id = tab.active_pane.pane_id
	if tab.active_pane.is_zoomed then
		zoomed = "[Z] "
	end
	local index = ""
	if #tabs > 1 then
		index = string.format("[%d/%d] ", tab.tab_index + 1, #tabs)
	end

	local status_text = window_status_texts[id] or ""
	return zoomed .. index .. tab.active_pane.title .. status_text
end)

local config = wezterm.config_builder and wezterm.config_builder() or {} ---@type Config

funcs.merge_cfg(config, require("platform.route").config())
funcs.merge_cfg(config, require("options"))
funcs.merge_cfg(config, require("keybinds"))

-- and finally, return the configuration to wezterm
return config
