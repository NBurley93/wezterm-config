local M = {}

local WINDOWS = "x86_64-pc-windows-msvc"
local MACOS = "x86_64-apple-darwin"
local MACSIL = "aarch64-apple-darwin"
local LINUX = "x86_64-unknown-linux-gnu"

local route_table = {
	windows = "platform.windows",
	macos = "platform.macos",
	linux = "platform.linux",
}

function M.config()
	local wezterm = require("wezterm")
	local cfg = {} ---@type Config
	local local_platform = wezterm.target_triple
	local route_key = nil
	if local_platform == WINDOWS then
		print("Platform is Windows")
		route_key = "windows"
	end
	if local_platform == MACOS or local_platform == MACSIL then
		print("Platform is MacOS")
		route_key = "macos"
	end
	if local_platform == LINUX then
		print("Platform is Linux")
		route_key = "linux"
	end
	if not route_key then
		error("Unsupported platform: " .. local_platform)
	else
		cfg = require(route_table[route_key]).config()
	end
	return cfg
end

return M
