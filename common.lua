local M = {}

function M.merge_cfg(target, source)
	for k,v in pairs(source) do
		target[k] = v
	end
end

return M
