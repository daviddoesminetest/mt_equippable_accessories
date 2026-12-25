
if awards.register_trigger and awards.register_award then
awards.register_trigger("eqp_acc_use", {
	type = "counted_key",
	progress = ("@1/@2 Used"),
	auto_description = { ("Use @2"), ("Use @2 @1 times") },
	auto_description_total = { ("Use an item @1 times."), ("Use @1 times") },
	get_key = function(self, def)
		return def.trigger.reason
	end,
})	



	awards.register_award("eqp_acc_rings",{
		title = ("Lord Of The Rings"),
		description = ("Combine the 4 rings from common accessory treasures."),
		icon = "accessories_award_rings.png",
		difficulty = 2.0,
		trigger = {
			type = "craft",
			item = "equippable_accessories:all_rings",
			target = 1
		}
	})
	awards.register_award("eqp_acc_gambling",{
		title = ("Let's go gambling!"),
		description = ("Open 3 rare accessory chests... Though that's not really that much of a gamble, when there's only 1 item you can get from it."),
		icon = "accessories_award_gambling.png",
		difficulty = 4.0,
		trigger = {
			type = "eqp_acc_use",
			item = "equippable_accessories:acc_chect_rare",
			target = 3
		}
	})
	awards.register_award("eqp_acc_attire",{
		title = ("Matching attire"),
		description = ("Wear a full matching set of any armor."),
		icon = "accessories_award_attire.png",
		difficulty = 0.1,
	})

end