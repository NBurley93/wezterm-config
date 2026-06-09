local M = {}

function M.config()
	local cfg = require("platform.baseline").config()
	cfg.font_size = 12.0
	cfg.window_background_opacity = 0.8
	return cfg
end

return M
