local data = require("scripts.npc.npc_data")
local M = {}

function M.new(self)
	return{
		npc = nil,
		entry = {},
		selected = 1
	}
end
function M.isEvil(choice)return choice[2] == "evil"end

function M.showNode(self, nodeId, npcId)
	local entry = data(npcId).nodes[nodeId]
	if not entry then
		print("npc: chybí node'" .. tostring(nodeId) .. "' na '" .. tostring(self.id) .. "'")
		entry = {text = ""}
	end
	
	if self.npc then
		if entry.anim then msg.post(self.npc, "play_anim", { anim = entry.anim }) end
		if entry.afterEndAnim then msg.post(self.npc, "save_after_end_anim", {anim = entry.afterEndAnim}) end
	end
	
	self.entry = entry
	self.selected = 1

	return entry
end

function M.hasChoices(self) return self.entry.choices ~= nil end

function M.choicesInfo(self)
	local names = {}
	for i, c in ipairs(self.entry.choices) do names[i] = c[1] end
	return names, M.isEvil(self.entry.choices[#names])
end

function M.choicesText(self)
	local names = M.choicesInfo(self)
	return table.concat(names, "\n")
end
function M.move(self,dir)
	local count = #self.entry.choices
	self.selected = (self.selected - 1 + dir) % count + 1
end
function M.advance(self)
	local entry = self.entry
	if entry.choices then
		local target = entry.choices[self.selected][2]
		if target == "RESET" then
			self.entry = {}
			msg.post(self.npc, "save_after_end_anim", {anim = "idle"})
			return "close"
		end
		return "node", target
	elseif entry.next then
		return "node", entry.next
	end
	return "close"
end

function M.ending(self) return self.entry.ending end


return M