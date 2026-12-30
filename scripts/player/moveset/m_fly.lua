--reset pound
--do země pod dostatečnym úhlem swim jinak crash
--do zdi pod moc velkym úhlem = bounce jinak nic a prostě tě to srovná
--camera state -1??


local air = require("scripts.player.shared.air")
local M = {}

local velocity = vmath.vector3()

function M.enter (vars, from)
	print("fly")
	velocity = vars.velocity * 1.2
	vars.pounded = false
end

--if action_id == hash("menu") then fsm:change("m_fly") end

function M.update (vars, dt, fsm)
	local dirH = vars.moveDir
	local dirV = (vars.upHeld and 1 or 0) - (vars.crouchHeld and 1 or 0)

	if dirH ~= 0 or dirV ~= 0 then
		local targetAngle = math.atan2(dirV, dirH)
		local currentAngle = math.atan2(velocity.y, velocity.x) 

		local difference = (targetAngle - currentAngle + math.pi) % (2*math.pi) - math.pi

		local step = vars.cfg.flightAngular * dt
		if math.abs(difference) < step then step = difference
		else step = (difference > 0 and 1 or -1) * step end


		local rotation = vmath.quat_rotation_z(step)
		velocity = vmath.rotate(rotation, velocity)
	end

	vars.velocity = velocity
end

function M.handle_input(vars, action_id, action, fsm)
	air.try_debug(vars, action_id, action,fsm)
end

return M