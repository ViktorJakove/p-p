local air = require "scripts.player.shared.air"
local ground = require "scripts.player.shared.ground"
local M = {}

local COYOTE_FROM = { m_idle = true, m_run = true, m_crouch = true }

function M.enter(vars,from)
	--anim
	print("fall")
	vars.coyoteTimer = COYOTE_FROM[from] and vars.cfg.coyoteTime or 0
	if from ~= hash("m_fly") then air.init_gravity_pushdown(vars) end
end

function M.update(vars,dt, fsm)
	vars.coyoteTimer = math.max(vars.coyoteTimer - dt, 0)
	air.apply(vars,dt)
end

function M.handle_input(vars, action_id, action, fsm)
	if vars.coyoteTimer > 0 then
		ground.try_jump(vars, action_id, action, fsm)
		if fsm.current ~= "m_fall" then return end
	end
	
	air.try_twirl(vars, action_id, action,fsm)
	air.try_pound(vars, action_id, action,fsm)
	air.try_fly(vars, action_id, action,fsm)
end

function M.handle_message(vars, message_id, message, sender,fsm)
	air.try_fly(vars, message_id, message, sender, fsm)
end

return M