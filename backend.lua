local wezterm = require('wezterm')

local M = {}

local platform_preferred_backend = require('..platform').preferred_backend

function M.config(cfg)
	for _, gpu in ipairs(wezterm.gui.enumerate_gpus()) do
		if gpu.backend == platform_preferred_backend then
			cfg.webgpu_preferred_adapter = gpu
			cfg.front_end = 'WebGpu'
			break
		end
	end
	return cfg
end

return M
