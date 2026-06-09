local M = {}

function M.config()
	cfg = require("platform.baseline").config()
	cfg.term = "xterm"
	cfg.default_prog = { "pwsh" }
	cfg.initial_cols = 180
	cfg.initial_rows = 40
	cfg.background = require("personalization.background").new_background()
	return cfg
end

return M
