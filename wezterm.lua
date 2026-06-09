-- Pull in the wezterm API
local wezterm = require("wezterm") ---@type Wezterm
local funcs = require("funcs")

-- This table will hold the configuration.
local config = {} ---@type Config
local base_config = {}

-- In newer versions of wezterm, use the config_builder which will
-- help provide clearer error messages
if wezterm.config_builder then
	base_config = wezterm.config_builder()
end

funcs.merge_cfg(config, base_config)
funcs.merge_cfg(config, require("platform.route").config())
funcs.merge_cfg(config, require("options"))
funcs.merge_cfg(config, require("keybinds"))

-- and finally, return the configuration to wezterm
return config
