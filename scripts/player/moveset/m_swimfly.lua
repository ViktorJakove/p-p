local air = require("scripts.player.shared.air")
local M = {}

function M.enter(vars, from)
	print("šipkaa")
	vars.keepX = true
	vars.cfg.gravity = vars.cfg.gravity*3/4
	vars.velocity.x = vars.velocity.x * 1.1
	vars.velocity.y = vars.velocity.y + vars.cfg.swimEndJumpForce
end

function M.update(vars, dt, fsm)
	air.apply(vars, dt)
	vars.velocity.x = vars.velocity.x - (vars.velocity.x * 0.0025)
end

function M.handle_input(vars, action_id, action, fsm)
	air.try_twirl(vars, action_id, action, fsm)
	air.try_pound(vars, action_id, action, fsm)
end
function M.handle_message(vars, message_id, message, sender,fsm)
	air.try_fly(vars, message_id, message, sender, fsm)
end

function M.exit(vars, dt, fsm)
	vars.keepX=false
	vars.cfg.gravity = vars.cfg.gravity *4/3 
end

return M