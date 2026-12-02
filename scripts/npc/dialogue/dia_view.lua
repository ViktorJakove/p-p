local M = {}
local cfg = require("scripts.npc.dialogue.dia_config")

function M.setPos(id,x,y)
	local p = go.get_position(id)
	if type(x) == "number" then p.x = x end
	p.y =y
	go.set_position(p, id)
end

function M.updatePointer(self)
	M.setPos("pointer", -cfg.BIG.x / 2 + cfg.PAD + cfg.POINTER_X, cfg.CHOICES_TOP - cfg.LINE_H * (self.selected - 0.5))
end
function M.showPointer()
end
function M.hidePointer()
end
function M.setChoice(s)
end
function M.setText(s)
end

function M.clear(self)
end
function M.open(self)
end
function M.close(self)
end

return M







