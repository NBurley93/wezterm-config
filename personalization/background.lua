local M = {}
local wezterm = require("wezterm") ---@type Wezterm

M.background_basepath = "images"

function M.get_full_filepath(fname)
	return wezterm.config_dir .. "/" .. M.background_basepath .. "/" .. fname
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
		error("Gradient palette '" .. name .. "' not found.")
	end
	return palette
end

function M.new_background(config)
	config = config or {}
	local layers = {}

	if config.background and (config.background.opacity or 1.0) > 0 then
		local cc = config.background.color_correction or {}
		table.insert(layers, {
			source = { File = M.get_full_filepath(config.background.image) },
			opacity = config.background.opacity,
			hsb = {
				hue = cc.hue or 1.0,
				saturation = cc.saturation or 1.0,
				brightness = cc.brightness or 1.0,
			},
			height = "Cover",
		})
	end

	if config.gradient and (config.gradient.opacity or 1.0) > 0 then
		table.insert(layers, {
			source = {
				Gradient = {
					colors = M.get_gradient(config.gradient.name),
					orientation = config.gradient.orientation,
				},
			},
			opacity = config.gradient.opacity,
			width = "100%",
			height = "100%",
		})
	end

	if config.black_strength and config.black_strength > 0 then
		table.insert(layers, {
			source = { Color = "black" },
			opacity = config.black_strength,
			width = "100%",
			height = "100%",
		})
	end

	if config.character and (config.character.opacity or 1.0) > 0 then
		table.insert(layers, {
			source = { File = M.get_full_filepath(config.character.image) },
			height = "20%",
			width = "8%",
			repeat_x = "NoRepeat",
			repeat_y = "NoRepeat",
			vertical_align = "Bottom",
			horizontal_align = "Right",
			horizontal_offset = -24,
			vertical_offset = 0,
			opacity = config.character.opacity,
		})
	end

	return layers
end

return M
