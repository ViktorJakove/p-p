local M = {}

function M.new(props)
	return{
		cfg = {
			speed = props.speed,
			jumpForce = props.jumpForce,
			gravity = props.gravity,
			initFallForce = props.initFallForce,
			jumpEndPushdown = props.jumpEndPushdown,
			coyoteTime = props.coyoteTime,
			twirlTime = props.twirlTime,
			twirlDelay = props.twirlDelay,
			poundForce = props.poundForce,
			poundTime = props.poundTime,
			poundFlyDecay = props.poundFlyDecay,
			poundBounceMultiplier = props.poundBounceMultiplier,
			crashTime = props.crashTime,
			speedupTime = props.speedupTime,
			speed2 = props.speed2,
			crouchSpeed = props.crouchSpeed,
			highjumpForce = props.highjumpForce,
			highjumpUnlockTime = props.highjumpUnlockTime,
			crouchMarginTime = props.crouchMarginTime,
			swimEndJumpForce = props.swimEndJumpForce,
			--anticipationLen = props.anticipationLen,
			flightMinSpeed = props.flightMinSpeed,
			flightAngular = props.flightAngular,
			flightLenght = props.flightLenght,
		},
		saveData = {
			maxHealth = 0,
			pounds = 0,
			canSwim = true,
		},
		
		currentSpeed = 0,
		
		velocity = vmath.vector3(),
		moveDir = 0,
		dirKeys = {left = false, right = false},
		poundDir = vmath.vector3(),
		bounceDir = vmath.vector3(),
		facing = 1,
		crashSpeed = 0,
		keepX = false,
		isGrounded = false,
		isAttacking = false,
		crouchHeld = false,
		crouchTimer = 0,
		coyoteTimer = 0,
		upHeld = false,
		pounded = true,
		wallNormal = vmath.vector3(),
		twirlCooldown = 0,
		health = 0,
	}
end

return M