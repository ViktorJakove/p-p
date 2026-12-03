local M = {}
local cfg = require("scripts.npc.dialogue.dia_config")

function M.new(self)
end
function M.strip(s)
	return s:gsub("~%d?", "")
end
function M.startText(s)
end
function M.startChoices(s)
end
function M.stop(s)
end
function M.locked(s)
end
function M.updateChoices(s)
end
function M.updateText(s)
end

function M.update(s)
end


return M







