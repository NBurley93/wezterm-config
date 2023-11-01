local wezterm = require('wezterm')

local M = {}

local platform_preferred_backend = require('..platform').get_preferred_backend()

function M.config(cfg)
	cfg.front_end = 'WebGpu'
	for _, gpu in ipairs(wezterm.gui.enumerate_gpus()) do
		if gpu.backend == platform_preferred_backend and gpu.device_type == 'DiscreteGpu' then
			cfg.webgpu_preferred_adapter = gpu
			break
		end
	end
	return cfg
end

return M
