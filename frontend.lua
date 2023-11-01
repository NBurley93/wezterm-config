local M = {}

function M.config(cfg)
	cfg.animation_fps = 144
	cfg.cursor_blink_rate = 800
	cfg.default_cursor_style = "BlinkingBlock"
	cfg.exit_behavior = 'CloseOnCleanExit'
	cfg.exit_behavior_messaging = 'Brief'

	return cfg
end

return M
