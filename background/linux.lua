local bg = {
	{
		source = {
			File = "Pictures/termbg-render.png",
		},
		width = "40cell",
		height = "35cell",
		repeat_x = "NoRepeat",
		repeat_y = "NoRepeat",
		vertical_align = "Bottom",
		horizontal_align = "Right",
		horizontal_offset = "-12cell",
		opacity = 1.00,
	},
	{
		source = {
			Gradient = {
				colors = {
					"#00ffff",
					"#25bfff",
					"#4b7fff",
					"#703fff",
					"#9600ff",
				},
				orientation = "Vertical",
				interpolation = "Linear",
				blend = "Rgb",
			},
		},
		width = "100%",
		height = "100%",
		opacity = 0.55,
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
