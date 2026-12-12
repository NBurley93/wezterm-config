-- Pull in the wezterm API
local wezterm = require("wezterm") ---@type Wezterm
local funcs = require("funcs")

local config = wezterm.config_builder and wezterm.config_builder() or {} ---@type Config

funcs.merge_cfg(config, require("platform.route").config())
funcs.merge_cfg(config, require("options"))
funcs.merge_cfg(config, require("keybinds"))

-- and finally, return the configuration to wezterm
return config
