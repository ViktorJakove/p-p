local M = {}

local npcs = {}
local hidden = {} --thumbs

function M.register(id,sender) npcs[id] = {script = sender, go = msg.url(sender.socket,sender.path,nil)} end

function M.unregister(id,sender) npcs[id] = nil end

function M.pos(id)
	local n = npcs[id]
	return n and go.get_world_position(n.go)
end

function M.hideThumb(id)
	local n = npcs[id]
	if n and not hidden[id] then
		hidden[id] = true
		msg.post(n.script, "dialogue_started")
	end
end

function M.restoreThumbs()
	for id in pairs(hidden) do
		if npcs[id] then msg.post(npcs[id].script, "dialogue_finished") end
	end
	hidden = {}
end

local function resolve(target)
	local n = npcs[target]
	if n then return n end
	if type(target) == "string" and target:sub(1, 1) == "/" then
		local u = msg.url(target)
		return {script = u, go = msg.url(u.socket, u.path, nil), raw = true}
	end
	print("dia_fx: neznámý cíl '" .. tostring(target) .. "'")
end

local actions = {
	anim = function(a)
		local t = resolve(a.target)
		if not t then return end
		if t.raw then msg.post(t.script, "play_animation", {id = hash(a.anim)}) -- např. "/door#sprite"
		else msg.post(t.script, "play_anim", {anim = a.anim}) end
	end,
	move = function(a)
		local t = resolve(a.target)
		if not t then return end
		go.animate(t.go, "position", go.PLAYBACK_ONCE_FORWARD, a.to, a.easing or go.EASING_INOUTSINE, a.time or 1)
	end,
	sound = function(a) sound.play(a.url, {gain = a.gain or 1}) end,
	post = function(a) msg.post(a.url, a.message, a.data) end,
	call = function(a) a.fn() end,
	set = function(a)
		local t = resolve(a.target)
		if not t then return end
		if t.raw then
			for k, v in pairs(a.props) do go.set(t.script, k, v) end
		else
			msg.post(t.script, "set_props", a.props)
		end
	end,
}

function M.run(list)
	for _, a in ipairs(list or {}) do
		local act = actions[a.type]
		if not act then
			print("dia_fx: neznámá akce '" .. tostring(a.type) .. "'")
		elseif a.at and a.at > 0 then
			timer.delay(a.at, false, function() act(a) end)
		else
			act(a)
		end
	end
end

return M





