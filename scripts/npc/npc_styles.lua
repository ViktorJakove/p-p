local files = {
	default = require("styles.default"),
	test = require("styles.test"),
}

local M = {}

function M.get(name) 
	if files[name] then return files[name]
	else print("npc_styles: neznámý styl '" .. tostring(name) .. "'") end
	return files.default
	
end

return M