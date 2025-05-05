-- Pull in the wezterm API
local wezterm = require("wezterm")
local common = require('common')

-- This table will hold the configuration.
local config = {}
local base_config = {}

-- In newer versions of wezterm, use the config_builder which will
-- help provide clearer error messages
if wezterm.config_builder then
	base_config = wezterm.config_builder()
end

common.merge_cfg(config, base_config)
common.merge_cfg(config, require('platform'))
common.merge_cfg(config, require('options'))
common.merge_cfg(config, require('keybinds'))
common.merge_cfg(config, require('commands'))

-- and finally, return the configuration to wezterm
return config
