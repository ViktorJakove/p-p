local M = {}
function M.say (text, next, anim, ending, afterEndAnim)
	return{text = text, next = next, anim = anim, ending = ending, afterEndAnim = afterEndAnim}
end
function M.ask (text,anim,...)
	return{text = text, anim = anim, choices = {...}}
end

function M.with(node, extra)
	for k, v in pairs(extra) do node[k] = v end
	return node
end

function M.set(target, props, at)
	return {type = "set", target = target, props = props, at = at}
end
function M.anim (target,anim,at)
	return{type = "anim", target = target, anim = anim, at = at}
end
function M.move (target,to,time,at,easing)
	return{type = "move", target = target, to = to, time = time, at = at, easing = easing}
end
function M.sound (url,at,gain)
	return{type = "sound", url = url, gain = gain, at = at}
end
function M.post (url, message,data,at)
	return{type = "post", url = url, message = message, data = data, at = at}
end
function M.call (fn,at)
	return{type = "call", fn = fn, at = at}
end
return M