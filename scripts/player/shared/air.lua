--sharovany airbourne stavama (jump, fall...)

local M = {}
local JUMP = hash("jump")
local ATTACK = hash("attack")
local DEBUG = hash("menu")

function M.apply(vars,dt)
	
	local gravVar = vars.cfg.gravity
	if vars.velocity.y < 200 and vars.velocity.y > -200 then 
		gravVar = gravVar + vars.cfg.jumpEndPushdown
	end
	
	vars.velocity.y = vars.velocity.y - gravVar *dt
	if not vars.keepX then vars.velocity.x = vars.moveDir * vars.currentSpeed end
end

function M.init_gravity_pushdown(vars)
	vars.velocity.y = vars.velocity.y - vars.cfg.initFallForce
end

function M.try_jump_cut(vars, action_id, action)
	--zpomaleni po releasu
	if action_id == JUMP and action.released and vars.velocity.y > 0 then
		vars.velocity.y = vars.velocity.y * 0.33
	end
end

function M.try_twirl(vars, action_id, action,fsm)
	if action_id == JUMP and action.pressed and vars.twirlCooldown <= 0 then
		fsm:change("m_twirl")
	end
end

function M.try_pound(vars, action_id, action,fsm)
	if action_id == ATTACK and action.pressed and not vars.pounded then
		--spustit anticipation frames, fsm az po tom
		--hovno pica takhle se to ovlada mnohem lip nez kdyby se ti to furt zastavovalo jebat to
		
		--msg.post("main:/controller#world_fx", "freeze_frame", {delay =0.12})
		fsm:change("m_pound")
	end
	
end

function M.try_fly(vars, message_id, message, sender,fsm, fromFly)
	if message_id == hash("trigger_response") then
		if message.other_group == hash("flybubble") and message.enter then
			msg.post(message.other_id, "timeout")
			if fromFly then fsm:change("m_fall") end
			fsm:change("m_fly")
		end
	end
end

return M