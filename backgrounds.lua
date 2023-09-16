bg = {
	--{
	--	source = {
	--		File = "C:\\Users\\nickb\\OneDrive\\Pictures\\1675907916097944.jpg",
			--File = "C:\\Users\\nickb\\OneDrive\\Pictures\\1691562026051702.png",
	--	},
	--	opacity = 1,
		--width = "100%",
		--height = "100%",
	--	height = 'Cover'
	--},
	{
		source = {
			File = "C:\\Users\\nickb\\OneDrive\\Pictures\\anime_render_96_by_michelleurs_d81cq66-fullview.png",
		},
		--horizontal_align = 'Right',
		horizontal_offset = '-10%',
		vertical_offset = '-10%',
		height = '457',
		width = '434',
		repeat_x = 'NoRepeat',
		repeat_y = 'NoRepeat',
		vertical_align = 'Bottom',
		horizontal_align = 'Right'
	},
	{
		source = {
			Gradient = {
				colors = {
					--'#0f0c29',
					--'#302b63',
					--'#24243e',
					'#00ffff',
					'#25bfff',
					'#4b7fff',
					'#703fff',
					'#9600ff',
				},
				orientation = 'Vertical',
				--orientation = {
				--	Radial = {
				--		cx = 0.75,
				--		cy = 0.75,
				--		radius = 1.25,
				--	},
				--},
				interpolation = 'Linear',
				blend = 'Rgb'
			},
		},
		width = "100%",
		height = "100%",
		opacity = 0.30,
	},
	{
		source = {
			Color = 'black'
		},
		width = "100%",
		height = "100%",
		opacity = 0.55,
	}
}
return bg
