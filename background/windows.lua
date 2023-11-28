bg = {
	{
		source = {
			File = "C:\\Users\\nickb\\Pictures\\vaporgal_render.png",
		},
		opacity = 0.85,
		width = "20%",
		repeat_x = "NoRepeat",
		repeat_y = "NoRepeat",
		height = "45%",
		vertical_align = "Bottom",
		horizontal_align = "Right",
		horizontal_offset = "-10%",
	},
	{
		source = {
			Gradient = {
				colors = {
					--'#0f0c29',
					--'#302b63',
					--'#24243e',
					"#00ffff",
					"#25bfff",
					"#4b7fff",
					"#703fff",
					"#9600ff",
				},
				orientation = "Vertical",
				--orientation = {
				--	Radial = {
				--		cx = 0.75,
				--		cy = 0.75,
				--		radius = 1.25,
				--	},
				--},
				interpolation = "Linear",
				blend = "Rgb",
			},
		},
		width = "100%",
		height = "100%",
		opacity = 0.25,
	},
	{
		source = {
			Color = "black",
		},
		width = "100%",
		height = "100%",
		opacity = 0.85,
	},
}
return bg
