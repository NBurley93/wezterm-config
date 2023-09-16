local WINDOWS = "x86_64-pc-windows-msvc"
local MACOS = "x86_64-apple-darwin"
local MACSIL = "aarch64-apple-darwin"
local LINUX = "x86_64-unknown-linux-gnu"

local wezterm = require("wezterm")
local local_platform = wezterm.target_triple

local M = {}

function M.configure(cfg)
	if local_platform == WINDOWS then
		cfg.default_prog = { "pwsh" }
		cfg.font = wezterm.font("3270 NFM", { weight = "Bold", italic = true })
		cfg.font_size = 14.0
		cfg.color_scheme = "Kanagawa (Gogh)"
		cfg.initial_cols = 120
		cfg.initial_rows = 45
	end
	if local_platform == MACOS or local_platform == MACSIL then
	end
	if local_platform == LINUX then
	end

	return cfg
end

return M
