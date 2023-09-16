local M = {}

function M.configure(cfg)
	cfg.front_end = "WebGpu"
	cfg.animation_fps = 144
	cfg.cursor_blink_rate = 800
	cfg.default_cursor_style = "BlinkingBlock"

	return cfg
end

return M
