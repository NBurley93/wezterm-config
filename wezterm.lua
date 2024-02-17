-- Pull in the wezterm API
local wezterm = require("wezterm")

local function merge_cfg(target, source)
	for k,v in pairs(source) do
		target[k] = v
	end
end

-- This table will hold the configuration.
local config = {}
local base_config = {}
local topbar_cfg = {}
local frontend_cfg = {}
local backend_cfg = {}
local platform_cfg = {}

-- In newer versions of wezterm, use the config_builder which will
-- help provide clearer error messages
if wezterm.config_builder then
	base_config = wezterm.config_builder()
end

topbar_cfg = require("topbar").config({})
frontend_cfg = require("frontend").config({})
backend_cfg = require("backend").config({})
platform_cfg = require("platform").config({})

merge_cfg(config, platform_cfg)
merge_cfg(config, frontend_cfg)
merge_cfg(config, topbar_cfg)
merge_cfg(config, backend_cfg)
--print(config)
config.keys = require("keybinds")


-- and finally, return the configuration to wezterm
return config
