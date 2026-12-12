local M = {}

M.font_window_frame = {
	family = "OpenMono Nerd",
	weight = "Bold",
}

M.term_font_openmono_kinky = {
	family = "OpenMono Kinky",
	weight = "Regular",
	stretch = "Normal",
}

M.term_font_openmono_nerd = {
	family = "OpenMono Nerd",
	weight = "Regular",
}

M.term_font_proto = {
	family = "0xProto Nerd Font",
	weight = "Regular",
}

M.term_font_firacode = {
	family = "FiraCode Nerd Font",
	weight = "Regular",
}

M.term_font_hack = {
	family = "Hack Nerd Font",
	weight = "Regular",
}

function M.config(opts)
	local wezterm = require("wezterm") ---@type Wezterm
	local cfg = {} ---@type Config

	opts = opts or {}
	cfg.font = wezterm.font_with_fallback({
		opts.font or M.term_font_proto,
		opts.fallback or M.term_font_firacode,
	})
	cfg.font_size = opts.fontsize or 12.0

	return cfg
end

return M
