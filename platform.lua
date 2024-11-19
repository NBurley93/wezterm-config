local WINDOWS = "x86_64-pc-windows-msvc"
local MACOS = "x86_64-apple-darwin"
local MACSIL = "aarch64-apple-darwin"
local LINUX = "x86_64-unknown-linux-gnu"

local wezterm = require("wezterm")
local local_platform = wezterm.target_triple
print("Config Location: " .. wezterm.config_dir)

local DEFAULT_FONT_FAMILY = "Hack Nerd Font"
local DEFAULT_FONT_WEIGHT = "Regular"
local DEFAULT_FALLBACK_FONT_WEIGHT = "Regular"
local DEFAULT_FALLBACK_FONT_FAMILY = "FiraCode Nerd Font"
local DEFAULT_FONT_SIZE = 16.0
-- local DEFAULT_COLOR_SCHEME = "tokyonight"
local DEFAULT_COLOR_SCHEME = require("colorschemes.cyberdream")
local DEFAULT_RELOAD_CONFIG = true

local function config_background(gradient_path)
	return {
		{
			source = {
				File = gradient_path,
			},
			opacity = 0.65,
			width = "100%",
			height = "100%",
		},
		{
			source = {
				Color = "black",
			},
			opacity = 0.85,
			width = "100%",
			height = "100%",
		},
	}
end

local function get_baseline_platform_config()
	local cfg = {}
	cfg.font = wezterm.font_with_fallback({
		{
			family = DEFAULT_FONT_FAMILY,
			weight = DEFAULT_FONT_WEIGHT,
			italic = true,
		},
		{ family = DEFAULT_FALLBACK_FONT_FAMILY, weight = DEFAULT_FALLBACK_FONT_WEIGHT, italic = true },
	})
	cfg.font_size = DEFAULT_FONT_SIZE
	cfg.color_scheme = DEFAULT_COLOR_SCHEME
	cfg.window_background_opacity = 0.8
	cfg.automatically_reload_config = DEFAULT_RELOAD_CONFIG
	return cfg
end

local function config_linux()
	local cfg = get_baseline_platform_config()
	cfg.font_size = 12.0
	cfg.background = config_background(wezterm.config_dir .. "/gradient.jpg")
	cfg.window_background_opacity = 0.8
	return cfg
end

local function config_windows()
	local cfg = get_baseline_platform_config()
	cfg.default_prog = { "pwsh" }
	cfg.initial_cols = 140
	cfg.initial_rows = 45
	cfg.background = config_background(wezterm.config_dir .. "\\gradient.jpg")

	local mux = wezterm.mux
	wezterm.on("gui-attached", function(domain)
		local workspace = mux.get_active_workspace()
		for _, window in ipairs(mux.all_windows()) do
			if window:get_workspace() == workspace then
				window:gui_window():maximize()
			end
		end
	end)
	return cfg
end

local function config_macos()
	local cfg = get_baseline_platform_config()
	cfg.background = config_background(wezterm.config_dir .. "/gradient.jpg")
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
