local M = {}
function M.say (text, next, anim, ending, afterEndAnim)
	return{text = text, next = next, anim = anim, ending = ending, afterEndAnim = afterEndAnim}
end
function M.ask (text,anim,...)
	return{text = text, anim = anim, choices = {...}}
end
return M