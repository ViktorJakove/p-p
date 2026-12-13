local cfg = require("scripts.npc.dialogue.dia_config")
local M = {}

function M.setPos(id,x,y)
	local p = go.get_position(id)
	if type(x) == "number" then p.x = x end
	p.y =y
	go.set_position(p, id)
end

function M.font() return go.get("text#label", "font") end

function M.updatePointer(selected, f, l)
	go.set("pointer#sprite", "size", vmath.vector3(l.choiceW[selected],cfg.UNDERLINE_H,1))
	M.setPos("pointer", 0, f.choicesTop - cfg.LINE_H * selected + cfg.UNDERLINE_Y)
end
function M.showPointer(selected, frame, layout)
	msg.post("pointer#sprite", "enable")
	M.updatePointer(selected, frame, layout)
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

end

local function anim(id, prop, value, duration)
	go.cancel_animations(id, prop)
	go.animate(id,prop, go.PLAYBACK_ONCE_FORWARD, value, go.EASING_OUTBACK, duration)
end

function M.setFrame(frame, duration)
	duration = duration or cfg.STEP

	local x = -frame.size.x / 2

	anim("bubble#bg", "size", frame.size, duration)
	anim("bubble", "position.y", cfg.BASE_Y + frame.size.y / 2, duration)
	anim("text", "position.x", 0, duration)
	anim("text", "position.y", frame.textTop, duration)
	anim("choices", "position.x", 0, duration)
	anim("choices", "position.y", frame.choicesTop, duration)
end


function M.close()
	msg.post("bubble#bg","disable")
	M.clear()
end

return M