local WINDOWS = "x86_64-pc-windows-msvc"
local MACOS = "x86_64-apple-darwin"
local MACSIL = "aarch64-apple-darwin"
local LINUX = "x86_64-unknown-linux-gnu"

local wezterm = require("wezterm")
local local_platform = wezterm.target_triple

print(local_platform)

local M = {}

function M.get_preferred_backend()
	if local_platform == MACOS or local_platform == MACSIL then
		return 'Metal'
	end
	return 'Vulkan'
end

function M.config(cfg)
	if local_platform == WINDOWS then
		cfg = require("platform.windows").configure(cfg)
	end
	if local_platform == MACOS or local_platform == MACSIL then
		cfg = require("platform.macos").configure(cfg)
		M.preferred_backend = 'Metal'
	end
	if local_platform == LINUX then
		cfg = require("platform.linux").configure(cfg)
	end
	return cfg
end

return M
