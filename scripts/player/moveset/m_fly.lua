--reset pound
--do země pod dostatečnym úhlem swim jinak crash
--do zdi pod moc velkym úhlem = bounce jinak nic a prostě tě to srovná
local air = require("scripts.player.shared.air")
local M = {}

local velocity = vmath.vector3()

local function initSpeedBoost(vars)
	velocity = velocity * 1.2
	
	local velocityLen = vmath.length(vars.velocity)
	local min = vars.cfg.flightMinSpeed

	if velocityLen > 0 and velocityLen < min then velocity = vmath.normalize(velocity) * min end
end

function M.enter (vars, from,fsm,self)
	print("fly")
	--if from == hash("m_fly") or from == hash("m_swimfly") then play_sound(specialnizvuk)
	velocity = vars.velocity
	
	initSpeedBoost(vars)
	
	vars.pounded = true
	timer.delay(vars.cfg.crouchMarginTime/1.5, false, function()
		vars.pounded = false
	end)

	if self.fly_timer then
		timer.cancel(self.fly_timer)
	end
	self.fly_timer = timer.delay(vars.cfg.flightLenght, false, function()
		fsm:change("m_poundfly")
	end)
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
	air.try_twirl(vars, action_id, action,fsm)
	air.try_pound(vars, action_id, action,fsm)
end

function M.handle_message(vars, message_id, message, sender,fsm)
	air.try_fly(vars, message_id, message, sender, fsm, true)
end
function M.exit(vars,self)
	if self.fly_timer then
		timer.cancel(self.fly_timer)
		self.fly_timer = nil
	end
end
return M