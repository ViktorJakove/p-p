-- LOCK, nil, END - endings 
-- RESET je ending pro choices -da automaticky idle
-- nil - hodi do unfocused state
--recruit = add kaching !

local h = require "scripts/npc/npc_text_helper"
local say, ask = h.say, h.ask
return{
	style = {
		cps = 35,
		blips = {"testblip1"},
		blipLen = 0.3
	},
	
	blocked_states = { locked = true },
	
	thumbnails = {
		default = {"eyyoooooo wassuppp babymama", "t0"},
		completed = {"come again anytime babymama", "t0"},
		locked = {"yo fuckermama", ""}
	},
	start = {
		default = "t0",
		completed = "afterend"
	},
	nodes ={
		t0 = say("a~9o", "t1", "talking"),
		t1 = say("neg neg neg eui ui uibiulzuggzuuzk gzukzugzugkuzgkug kuzvkuvkhugv kjuz guizgzuguzguzguzguzg gg g g g g g g g g g g g g g uzgkuzgiugu ~9 csfztcs kuszg bgggggg", "ask0"),
		ask0 = ask( "co se dějě babyMAMA?", nil,
			{"nic", "RESET"}
			,{ "Come to war with me", "recruit" }
			,{ "chcípni kundo",  "evil" }
		),
		recruit = say("hel",nil,"happy", "END","happyidle"),
		evil = say("sám si naser!!!!!! fucker",nil,"angry", "LOCK", "angryidle"),
		afterend = say("mgfitman babymama",nil,"happy", nil,"happyidle")
	}
}