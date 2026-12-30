--local SHAKE_VARS = {{},{},{}}
local M = {}

local strength, duration, left = 0,0,0

function M.shake(power, len)
	if left > 0 and power < strength * (left/duration) then return end
	strength, duration, left = power,len,len
end

function M.reset() left = 0 end

function M.apply (dt, pos)
	if left <= 0 then return pos end
	left = left -dt
	if left <= 0 then return pos end

	local power = strength * (left / duration)
	return pos + vmath.vector3((math.random() * 2 - 1) * power, (math.random() * 2 - 1) * power * 2, 0)
end

return M