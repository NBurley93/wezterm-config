local M = {}

function M.config(opts)
	local cfg = {} ---@type Config

	opts = opts or { colorscheme = "Girlfailure Goth" }

	cfg.color_scheme = opts.colorscheme

	return cfg
end

return M
