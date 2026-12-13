local cfg = require("scripts.npc.dialogue.dia_config")
local utf_helper = require("scripts.npc.utf_helper")

local M = {}

function M.new()
	return {
		typing = false,
		phase = "text",

		stall = 0,
		paused = {},
		text = "",
		cps = 30,
		names = {},
		shown = 0,
		total = 0,
		evilEnd = false,
		timer = 0
	}
end
function M.strip(s)
	return (s:gsub("~%d?", ""))
end
function M.startText(t, text, cps, delay)
	t.typing = true
	t.phase = "text"
	t.timer = delay or 0
	t.stall = 0
	t.paused = {}
	t.text = text
	t.cps = cps or 0
end
function M.startChoices(t, names,evilEnd)
	t.typing = true
	t.phase = "choices"
	t.timer = -cfg.EVIL_DELAY
	t.stall = 0
	t.shownChoices = 0
	t.names = names
	t.evilEnd = evilEnd
	t.total = evilEnd and #names-1 or #names --pokud je evil tak to sníží total a evil se ukáže až po evildelayi
	
end
function M.stop(t)
	t.typing = false
	t.timer = 0
end
function M.locked(t)
	return t.timer < 0
end
function M.updateChoices(t)
	local k = math.floor(t.timer / cfg.CHOICE_DELAY) + 1
	if k > t.total then 
		if not t.evilEnd then return "choices_done" end
		t.stall = cfg.EVIL_DELAY
		t.evilEnd = false
	elseif k ~= t.shownChoices then
		t.shownChoices = k

		local lines = {}
		for i = 1, t.total do
			lines[i] = (i <= k) and t.names[i] or " "
		end
		
		return "choice", table.concat(lines,"\n"), true
	end
end

function M.updateText(t)
	local n = math.floor(t.timer * t.cps)
	
	if n>= utf_helper.utf8Len(t.text) then
		return "text_done"
	end
	
	local shown = utf_helper.utf8Sub(t.text,n)
	local len = shown:match("~(%d)$")
	if len and not t.paused[n] then
		t.paused[n] = true
		t.stall = tonumber(len) /10
	end
	return "text", M.strip(shown)
end

function M.update(t, dt)
	if not t.typing then return end
	
	if t.stall > 0 then t.stall = t.stall - dt return end
	
	t.timer = t.timer + dt
	if t.timer < 0 then return end

	if t.phase == "choices" then return M.updateChoices(t) end
	return M.updateText(t) --pokud zadnej problem tak se prida pismenko
end

return M