local cfg = require("scripts.npc.dialogue.dia_config")

local M = {}

local function strip(s)
	return (s:gsub("~%d?", ""))
end

local function measure(font, s)
	s = strip(s)
	if s == "" then return 0 end
	return resource.get_text_metrics(font, s).width
end

local function even(v)
	return math.ceil(v / 2) * 2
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
		end
		lines[#lines+1] = line
		paragraphs[#paragraphs + 1] = table.concat(lines, "\n")
	end	
	return table.concat(paragraphs, "\n")
end

function M.compute(font, entry)
	local text = M.wrap(font, entry.text,cfg.MAX_W - cfg.PAD * 2)

	local lines, maxBefore = 0, {0}
	
	for line in (text .. "\n"):gmatch("(.-)\n") do 
		lines = lines +1
		maxBefore[lines + 1] = math.max(maxBefore[lines], measure(font,line))
	end

	local choiceMax, n, m = {}, 0, 0

	if entry.choices then
		for i, c in ipairs(entry.choices) do
			n = i
			m = math.max(m,measure(font, c[1]) + cfg.POINTER_X *2)
			choiceMax[i] = m
		end
	end

	return {
		font = font,
		text = text,
		plain = strip(text),
		lines = lines,
		maxBefore = maxBefore,
		choiceMax = choiceMax,
		n = n,
	}
end

function M.frame(l,shown, choicesShown)
	local k = 1
	for _ in shown:gmatch("\n") do k = k+1 end
	k = math.min(k, l.lines)

	local textW = l.maxBefore[l.lines + 1]

	local w,h
	if shown == "" and choicesShown == 0 then 
		w,h = cfg.SMALL.x, cfg.SMALL.y
	else
		local last = shown:match("[^\n]*$")
		local textW = math.max(l.maxBefore[k], measure(l.font, last))
		local choicesW = choicesShown > 0 and l.choiceMax[choicesShown] or 0
		local gap = choicesShown > 0 and cfg.PAD or 0
		w = math.min(cfg.MAX_W, math.max(cfg.SMALL.x, math.max(textW, choicesW) + cfg.PAD *2))
		h = math.max(cfg.SMALL.y, k * cfg.LINE_H + gap + choicesShown * cfg.LINE_H + cfg.PAD *2)
	end

	w,h = even(w),even(h)

	local textTop = cfg.BASE_Y + h - cfg.PAD

	return{
		size = vmath.vector3(w,h,0),
		textTop = textTop,
		textLeft = math.floor(-textW/2),
		choicesTop = textTop - k * cfg.LINE_H - cfg.PAD
	}
end

function M.same(a,b) return a ~= nil and b ~= nil and a.size == b.size and a.textTop == b.textTop and a.choicesTop == b.choicesTop end

return M