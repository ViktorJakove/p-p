local data = require("scripts.npc.npc_data")
local npc_states = require("scripts.npc.npc_states")
local sfx = require("scripts.npc.npc_sound")
local cam = require("scripts.camera.camera_state")
local player_style = require("scripts.npc.player_style")

local cfg = require("scripts.npc.dialogue.dia_config")
local typer = require("scripts.npc.dialogue.dia_typer")
local dia = require("scripts.npc.dialogue.dialogue")
local view = require("scripts.npc.dialogue.dia_view")
local M = {}

function M.init(self)
	self.id = nil
	self.talking = false
	self.typer = typer.new()
	self.dia = dia.new()
	view.close()
end

local function startNode(self,nodeId, delay)
	local entry =  dia.showNode(self.dia,nodeId,self.id)
	local style = data(self.id).style
	if style == nil then print("chybějící style pro " .. tostring(self.id)) return end

	view.clear()
	typer.startText(self.typer,entry.text,style.cps, delay)

	sfx.playBlips(entry.text,data(self.id).style,cfg.IGNORE,cfg.GROW_TIME)

end
local function finishText(self)
	view.setText(typer.strip(self.dia.entry.text))

	if dia.hasChoices(self.dia) then
		local names, evilEnd = dia.choicesInfo(self.dia)
		typer.startChoices(self.typer, names, evilEnd)
	else typer.stop(self.typer) end
end
local function finishChoices(self)
	typer.stop(self.typer)
	view.setChoices(dia.choicesText(self.dia))
	view.showPointer(self.dia.selected)
end
local function skip(self)
	if self.typer.phase == "text" then finishText(self)end
	if self.typer.typing and self.typer.phase == "choices" then finishChoices(self) end
	sfx.stop()
end

function M.open(self,player)
	self.talking = true
	self.player = player

	view.open()
	go.set_position(self.pos)

	msg.post(".","acquire_input_focus")
	msg.post(player,"dialogue_started")
	msg.post(self.npcUrl,"dialogue_started")
	
	startNode(self, npc_states.getStart(self.id), -cfg.GROW_TIME)
	
	msg.post("/vignette#vignette", "show")

	cam.focus = self.pos
	--sound.play("/sfx#shhIN")
end

function M.close(self)
	npc_states.applyEnding(self.id,dia.ending(self.dia))

	self.talking = false
	view.close()
	
	msg.post(".", "release_input_focus")
	msg.post(self.player, "dialogue_finished")
	msg.post(self.npcUrl, "dialogue_finished")

	msg.post("/vignette#vignette", "hide")

	cam.focus = nil
end

function M.on_message(self, message_id, message, sender)
	if message_id == hash("npc_enter") then
		if self.talking then return end
		self.id, self.pos, self.npcUrl = message.id, message.pos, sender
	elseif message_id == hash("npc_exit") then
		if not self.talking and self.id == message.id then self.id = nil end
	elseif message_id == hash("talk") then
		if not self.talking and self.id then
			if npc_states.canInteract(self.id) then
				M.open(self, sender)
			else
				print("zatrepat bublinou")
			end
		end
	end
end

function M.update(self,dt)
	if not self.talking then return end

	local returnMess, a, b = typer.update(self.typer,dt)
	if not returnMess then return end

	if returnMess == "text" then view.setText(a)
	elseif returnMess == "text_done" then finishText(self)
	elseif returnMess == "choice" then
			view.setChoices(a)
			if b then sfx.remotePlay(player_style.style.blips) end
	elseif returnMess == "choices_done" then finishChoices(self) end
end

function M.on_input(self, action_id, action)
	if not self.talking then return false end
	if not action.pressed then return true end
	if typer.locked(self.typer) then return true end

	if action_id == hash("attack") then
		if self.typer.typing then skip(self)
		else
			local typee, target = dia.advance(self.dia)
			if typee == "node" then startNode(self, target)
			else M.close(self) end
		end
	elseif not self.typer.typing and dia.hasChoices(self.dia) then
		if action_id == hash("down") then dia.move(self.dia, 1) end
		if action_id == hash("up") then dia.move(self.dia, -1) end
		view.updatePointer(self.dia.selected)
	end
	return true
end

return M









