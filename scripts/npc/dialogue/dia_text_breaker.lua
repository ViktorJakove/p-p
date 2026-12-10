local cfg = require("scripts.npc.dialogue.dia_config")
local dia = require("scripts.npc.dialogue.dialogue")

local M = {}

function M.strip(s)
	return (s:gsub("~%d?", ""))
end

function measure(font, s)
	s = M.strip(s)
	if s == "" then return 0 end
	return resource.get_text_metrics(font, s).width
end

function M.wrap(font, s, maxWidth)
	local paragraphs = {}
	for para in (s .. "\n"):gmatch("(.-)\n") do 
		local lines, line = {}, ""
		for word in para:gmatch("%S+") do
			local candidate = (line == "") and word or (line .. " " .. word)
			if line ~= "" and measure(font,candidate) > maxWidth then
				lines[#lines+1] = line
				line = word
			else line = candidate end
			lines[#lines+1] = line
			paragraphs[#paragraphs + 1] = table.concat(line, "\n")
		end
	end	
end

function M.compute(font, entry)
	local text = M.wrap(font, entry,cfg.MAX_W - cfg.PAD * 2)

	local textW, lines = 0, 0

	for line in (text .. "\n"):gmatch("(.-)\n") do 
		lines = lines +1
		textW = math.max(textW, measure(font,line))
	end

	local choicesW, n = 0, 0

	if dia.hasChoices(entry) then
		for _, c in ipairs(entry.choices) do
			n =n +1
			choicesW = math.max(choicesW, measure(font, c[1]) + cfg.POINTER_X * 2)
		end
	end

	local w = math.min (cfg.MAX_W, math.max(cfg.SMALL.x, math.max(textW, choicesW + cfg.PAD * 2)))
	
	local textH = lines * cfg.LINE_H
	local choicesH = n * cfg.LINE_H
	local gap = n> 0 and cfg.PAD or 0
	local h = math.max(cfg.SMALL.y, cfg.PAD *2 + textH + gap + choicesH)
	
	return{
		text = text,
		size = vmath.vector3(w,h,0),
		textTop = cfg.BASE_Y + h - cfg.PAD,
		choicesTop = cfg.BASE_Y + cfg.PAD + choicesH
	}
end

return M