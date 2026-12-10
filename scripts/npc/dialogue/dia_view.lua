local cfg = require("scripts.npc.dialogue.dia_config")
local M = {}

function M.setPos(id,x,y)
	local p = go.get_position(id)
	if type(x) == "number" then p.x = x end
	p.y =y
	go.set_position(p, id)
end

function M.font() return go.get("text#label", "font") end

function M.updatePointer(selected)
	M.setPos("pointer", -cfg.BIG.x / 2 + cfg.PAD + cfg.POINTER_X, cfg.CHOICES_TOP - cfg.LINE_H * (selected - 0.5))
end
function M.showPointer(selected)
	msg.post("pointer#sprite", "enable")
	M.updatePointer(selected)
end
function M.hidePointer()
	msg.post("pointer#sprite","disable")
end
function M.setChoices(s)
	label.set_text("choices#label", s)
end
function M.setText(s)
	label.set_text("text#label", s)
end

function M.clear()
	M.setText("")
	M.setChoices("")
	M.hidePointer()
end
function M.open()
	go.cancel_animations("bubble#bg", "size")
	go.cancel_animations("bubble", "position.y")
	go.set("bubble#bg", "size", cfg.SMALL)
	M.setPos("bubble", nil, cfg.BASE_Y + cfg.SMALL.y /2)

	msg.post("bubble#bg", "enable")

	go.animate("bubble#bg", "size", go.PLAYBACK_ONCE_FORWARD, cfg.BIG, go.EASING_OUTQUAD, cfg.GROW_TIME)
	go.animate("bubble", "position.y", go.PLAYBACK_ONCE_FORWARD, cfg.BASE_Y + cfg.BIG.y /2, go.EASING_OUTQUAD, cfg.GROW_TIME)

	M.setPos("text", -cfg.BIG.x /2 + cfg.PAD, cfg.BASE_Y + cfg.BIG.y - cfg.PAD)
	M.setPos("choices", -cfg.BIG.x /2 + cfg.PAD + cfg.POINTER_X * 2, cfg.CHOICES_TOP)
end

local function anim(id, prop, value, duration)
	go.cancel_animations(id, prop)
	go.animate(id,prop, go.PLAYBACK_ONCE_FORWARD, value, go.EASING_OUTBACK, duration)
end

function M.setFrame(frame, duration)
	duration = duration or cfg.STEP

	local x = -frame.size.x / 2

	anim("bubble#bg", "size", frame.size, duration)
	anim("bubble", "size", frame.size, duration)
	anim("bubble#bg", "size", frame.size, duration)
end


function M.close()
	msg.post("bubble#bg","disable")
	M.clear()
end

return M