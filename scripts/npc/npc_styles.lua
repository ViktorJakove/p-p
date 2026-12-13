local files = {
	default = require("styles.style_default"),
	test = require("styles.style_test"),
	zkurf = require("styles.style_zkurf"),
}

local M = {}

function M.get(name) 
	if files[name] then return files[name]
	else print("npc_styles: neznámý styl '" .. tostring(name) .. "'") end
	return files.default
	
end

return M