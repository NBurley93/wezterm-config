local M = {}

function M.config()
	local cfg = {} ---@type Config
	local funcs = require("funcs")

	funcs.merge_cfg(cfg, require("personalization.font").config())
	funcs.merge_cfg(cfg, require("personalization.color").config())
	cfg.automatically_reload_config = true
	cfg.term = "wezterm"
	cfg.front_end = "WebGpu"
	return cfg
end

return M
