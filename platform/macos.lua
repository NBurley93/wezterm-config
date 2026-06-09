local M = {}

function M.config()
	local cfg = require("platform.baseline").config()
	cfg.initial_cols = 120
	cfg.initial_rows = 45
	cfg.window_background_opacity = 1.0
	return cfg
end

return M
