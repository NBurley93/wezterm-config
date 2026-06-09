local M = {}

M.family = {
	name = "0xProto Nerd Font",
	weight = "Regular",
}

M.fallback = {
	name = "FiraCode Nerd Font",
	weight = "Regular",
}

function M.config()
	local wezterm = require("wezterm") ---@type Wezterm
	local cfg = {} ---@type Config

	cfg.font = wezterm.font_with_fallback({
		{
			family = M.family.name,
			weight = M.family.weight,
			italic = true,
		},
		{
			family = M.fallback.name,
			weight = M.fallback.weight,
			italic = true,
		},
	})
	cfg.font_size = 12

	return cfg
end

return M
