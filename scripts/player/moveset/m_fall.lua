local air = require "scripts.player.shared.air"
local M = {}

function M.enter(vars,from)
	--anim
	print("fall")
	if not from == hash("m_fly") then air.init_gravity_pushdown(vars) end
end

function M.update(vars,dt, fsm)
	air.apply(vars,dt)
end

function M.handle_input(vars, action_id, action, fsm)
	air.try_twirl(vars, action_id, action,fsm)
	air.try_pound(vars, action_id, action,fsm)
	air.try_fly(vars, action_id, action,fsm)
end

function M.handle_message(vars, message_id, message, sender,fsm)
	air.try_fly(vars, message_id, message, sender, fsm)
end

function M.exit(vars)
	--vars.velocity.y = 0
end

return M