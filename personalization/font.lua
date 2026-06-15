local M = {}

M.font_window_frame = {
	family = "Hack Nerd Font",
	weight = "Bold",
}

M.font_right_status = {
	family = "0xProto Nerd Font",
	weight = "Bold",
	italic = true,
}

M.term_font_proto = {
	family = "0xProto Nerd Font",
	weight = "Regular",
	italic = true,
}

M.term_font_firacode = {
	family = "FiraCode Nerd Font",
	weight = "Regular",
	italic = true,
}

M.term_font_hack = {
	family = "Hack Nerd Font",
	weight = "Regular",
	italic = true,
}

function M.config(opts)
	local wezterm = require("wezterm") ---@type Wezterm
	local cfg = {} ---@type Config

	opts = opts or {
		font = M.term_font_proto,
		fallback = M.term_font_firacode,
		fontsize = 12,
	}

	cfg.font = wezterm.font_with_fallback({
		opts.font,
		opts.fallback,
	})
	cfg.font_size = opts.fontsize

	return cfg
end

return M
