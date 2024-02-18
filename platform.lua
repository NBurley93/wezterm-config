local WINDOWS = "x86_64-pc-windows-msvc"
local MACOS = "x86_64-apple-darwin"
local MACSIL = "aarch64-apple-darwin"
local LINUX = "x86_64-unknown-linux-gnu"

local wezterm = require("wezterm")
local local_platform = wezterm.target_triple

local function config_background(gradient_path)
	return {
		{
			source = {
				File = gradient_path,
			},
			opacity = 0.80,
			width = "100%",
			height = "100%",
		},
		{
			source = {
				Color = "black",
			},
			opacity = 0.68,
			width = "100%",
			height = "100%",
		},
	}
end

local function config_linux()
	local cfg = {}
	cfg.font = wezterm.font_with_fallback({
		{
			family = "Hack Nerd Font",
			weight = "Regular",
			italic = true,
		},
		{ family = "FiraCode Nerd Font", weight = "Regular", italic = true },
	})
	cfg.font_size = 14.0
	cfg.color_scheme = "Everblush"
	cfg.background = config_background("/home/nburley/.config/wezterm/gradient.jpg")
	cfg.window_background_opacity = 0.8
	cfg.automatically_reload_config = true
	return cfg
end

local function config_windows()
	local cfg = {}
	cfg.default_prog = { "pwsh" }
	--cfg.font = wezterm.font("FiraCode Nerd Font Mono", { weight = "Regular", italic = true })
	cfg.font = wezterm.font_with_fallback({
		{ family = "Hack Nerd Font", weight = "Regular", italic = true },
		{ family = "FiraCode Nerd Font", weight = "Regular", italic = true },
	})
	cfg.font_size = 16.0
	cfg.color_scheme = "Everblush"
	cfg.initial_cols = 140
	cfg.initial_rows = 45
	cfg.background = config_background("C:\\Users\\nickb\\.config\\wezterm\\gradient.jpg")
	cfg.automatically_reload_config = true
	return cfg
end

local function config_macos()
	local cfg = {}
	cfg.background = config_background("/users/nburley/.config/wezterm/gradient.jpg")
	cfg.font = wezterm.font_with_fallback({
		{
			family = "Hack Nerd Font",
			weight = "Regular",
			italic = true,
		},

		{ family = "FiraCode Nerd Font", weight = "Regular", italic = true },
	})
	cfg.color_scheme = "Everblush"
	cfg.font_size = 16.0
	cfg.initial_cols = 120
	cfg.initial_rows = 45
	cfg.window_background_opacity = 1.0
	return cfg
end

local M = {}

function M.config()
	local cfg = {}
	if local_platform == WINDOWS then
		print("Platform is Windows")
		cfg = config_windows()
	end
	if local_platform == MACOS or local_platform == MACSIL then
		print("Platform is MacOS")
		cfg = config_macos()
		M.preferred_backend = "Metal"
	end
	if local_platform == LINUX then
		print("Platform is Linux")
		cfg = config_linux()
	end
	return cfg
end

return M.config()
