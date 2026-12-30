local air = require("scripts.player.shared.air")
local M = {}

function M.enter(vars)
	vars.isGrounded = false
	vars.velocity.y = vars.cfg.highjumpForce
	print("hijump")
end

function M.update(vars,dt, fsm)
	air.apply(vars, dt)
end

function M.handle_input(vars,action_id,action,fsm)
	air.try_pound(vars, action_id, action,fsm)
end
function M.handle_message(vars, message_id, message, sender,fsm)
	air.try_fly(vars, message_id, message, sender, fsm)
end

return M