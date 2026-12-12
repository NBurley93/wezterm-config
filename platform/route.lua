local M = {}

function M.config()
	local wezterm = require("wezterm") ---@type Wezterm
	local triple = wezterm.target_triple

	if triple:find("windows") then
		return require("platform.windows").config()
	elseif triple:find("darwin") then
		return require("platform.macos").config()
	elseif triple:find("linux") then
		return require("platform.linux").config()
	end

	error("Unsupported platform: " .. triple)
end

return M
