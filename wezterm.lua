-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This table will hold the configuration.
local config = {}

-- In newer versions of wezterm, use the config_builder which will
-- help provide clearer error messages
if wezterm.config_builder then
	config = wezterm.config_builder()
end

config = require('platform').configure(config)
config = require('frontend').configure(config)

config.background = require('backgrounds')

wezterm.on("update-right-status", function(window, pane)
	local date = wezterm.strftime("%Y-%m-%d %H:%M:%S")

	window:set_right_status(wezterm.format({
		{ Attribute = { Underline = "Single" } },
		{ Attribute = { Italic = true } },
		{ Text = date .. "  " },
	}))
end)

config.window_background_opacity = 1
config.enable_tab_bar = true
config.hide_tab_bar_if_only_one_tab = false

config.keys = require('keybinds')

-- and finally, return the configuration to wezterm
return config
