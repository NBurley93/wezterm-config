local M = {}
local wezterm = require("wezterm") ---@type Wezterm

M.background_basepath = "images"

function M.get_full_filepath(fname)
	return wezterm.config_dir .. "\\" .. M.background_basepath .. "\\" .. fname
end

function M.pick_random_bg()
	return M.background_images[math.random(#M.background_images)]
end

function M.get_random_bg()
	local bg = M.pick_random_bg()
	return M.config_background(M.get_full_filepath(bg.image), bg.black_strength)
end

function M.make_bg(file, opacity)
	return M.config_background(M.get_full_filepath(file), opacity)
end

M.gradient_palettes = {
	twilight = {
		"#432E54",
		"#4B4376",
		"#AE445A",
		"#E8BCB9",
	},
	warm_pastel = {
		"#FEEAC9",
		"#FFCDC9",
		"#FDACAC",
		"#FD7979",
	},
	vintage_pastel = {
		"#5D688A",
		"#F7A5A5",
		"#FFDBB6",
		"#FFF2EF",
	},
	dark_maroon = {
		"#280905",
		"#740A03",
		"#C3110C",
		"#E6501B",
	},
	batman_beyond = {
		"#0b0306",
		"#0b0306",
		"#0b0306",
		"#ea0106",
		"#ea0106",
	},
	dusk = {
		"#37306B",
		"#66347F",
		"#9E4784",
		"#D27685",
	},
	goth = {
		"#1A1A1D",
		"#3B1C32",
		"#6A1E55",
		"#A64D79",
	},
	greek = {
		"#19183B",
		"#708993",
		"#A1C2BD",
		"#E7F2EF",
	},
}

function M.get_gradient(name)
	local palette = M.gradient_palettes[name]
	if not palette then
		palette = { "#000000", "#FFFFFF" }
		error("Gradient palette '" .. name .. "' not found.")
	end
	return palette
end

function M.new_background(config)
	if not config then
		config = {}
	end

	return {
		{
			source = {
				File = M.get_full_filepath(config.background.image),
			},
			opacity = config.background.opacity,
			hsb = {
				hue = config.background.color_correction.hue or 1.0,
				saturation = config.background.color_correction.saturation or 1.0,
				brightness = config.background.color_correction.brightness or 1.0,
			},
			height = "Cover",
		},
		{
			source = {
				Gradient = {
					colors = M.get_gradient(config.gradient.name),
					orientation = config.gradient.orientation,
				},
			},
			opacity = config.gradient.opacity,
			width = "100%",
			height = "100%",
		},
		{
			source = {
				Color = "black",
			},
			opacity = config.black_strength,
			width = "100%",
			height = "100%",
		},
		{
			source = {
				File = M.get_full_filepath(config.character.image),
			},
			height = "20%",
			width = "8%",
			repeat_x = "NoRepeat",
			repeat_y = "NoRepeat",
			vertical_align = "Bottom",
			horizontal_align = "Right",
			horizontal_offset = -24,
			vertical_offset = 0,
			opacity = config.character.opacity,
		},
	}
end

return M
