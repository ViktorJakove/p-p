local h = require "scripts/npc/npc_text_helper"
local say, ask, with, set = h.say, h.ask, h.with, h.set
return{

	style = "zkurf",
	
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
		t0 = with(say("a~9o", "t1", "talking"),{
			fx = {
				set("zkurf",{alwaysShow = false}),
				set("test",{alwaysShow = true},1.5 )
			}
		}),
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