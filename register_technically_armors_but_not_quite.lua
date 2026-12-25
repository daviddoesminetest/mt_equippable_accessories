	eqp_accessories.FalseArmorSlots = {
		["helmet"] = "helmet",
		["breastplate"] = "breastplate",
		["leggings"] = "leggings",
	}


if not eqp_accessories.settings.UseArmor then
	if eqp_accessories.settings.preset <= 3 then
	eqp_accessories.RegisterInvSlot({slotID="hat",slotIcon="eq_acc_slot_helmet_vanity.png"})
	eqp_accessories.RegisterInvSlot({slotID="shirt",slotIcon="eq_acc_slot_breastplate_vanity.png"})
	eqp_accessories.RegisterInvSlot({slotID="pants",slotIcon="eq_acc_slot_leggings_vanity.png"})
	end

	eqp_accessories.FalseArmorSlots["helmet"] = "hat"
	eqp_accessories.FalseArmorSlots["breastplate"] = "shirt"
	eqp_accessories.FalseArmorSlots["leggings"] = "pants"
end

local craftMat = eqp_accessories.craftMaterials
local eSlot = eqp_accessories.FalseArmorSlots

---
--- Miner set
---

core.register_tool("equippable_accessories:mining_helmet", {
	description = ("Miner's Headlamp"),
	inventory_image = "accessories_mining_helmet_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1,accessory = 1,tool = 1},
	equipParams = {
		durability = 800,
		extraAccDesc = core.colorize("#00ff88","Provides light in your looking direction"),
		OnEquip = function(player,reason) 
			local name = player:get_player_name()
			if eqp_accessories.plrTempData[name] == nil then eqp_accessories.plrTempData[name] = {} end
			eqp_accessories.plrTempData[name].lastLightCast = os.clock()
			eqp_accessories.AddPlayerStep(player,"CastLight",function(player,dtime)	eqp_accessories.LightCast(player) end)
		end,
		OnUnEquip = function(player,reason) 
			eqp_accessories.RemovePlayerStep(player,"CastLight")
		end,
		equipSlots = {[eSlot["helmet"]]=1},
		stats = {["defense"]={add=3},["digSpeed"]={add=15}},
		visual = {
	["Head"]={mesh = "accessory_mining_helmet.b3d",size={x=2.5,y=2.5},textures = {"accessories_mining_helmet.png"},overlay = {"accessories_mining_helmet_overlay.png"},position = {x=0,y=2.5,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})

core.register_tool("equippable_accessories:safety_vest", {
	description = ("Safety vest"),
	inventory_image = "accessories_safety_vest_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1,accessory = 1,tool = 1},
	equipParams = {
		durability = 480,
		equipSlots = {[eSlot["breastplate"]]=1},
		stats = {["dodge"]={add=3},["digSpeed"]={add=10}},
		visual = {
	["Body"]={mesh = "simple_body.obj",size={x=10.5,y=9.0},textures = {"accessories_safety_vest.png"},overlay = {"accessories_safety_vest_overlay.png"},position = {x=0,y=1.5,z=0},rotation={x=0,y=180,z=0},glow=3},
			},	
	},
})

core.register_tool("equippable_accessories:overalls", {
	description = ("Miner's Overalls"),
	inventory_image = "accessories_overalls_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1,accessory = 1,tool = 1},
	equipParams = {
		durability = 640,
		equipSlots = {[eSlot["leggings"]]=1},
		stats = {["defense"]={add=2},["digSpeed"]={add=15}},
		visual = {
	["Leg_Left"]={mesh = "simple_hand.obj",size={x=9.125,y=9.125},textures = {"accessories_overalls_leg.png"},position = {x=0,y=4.75,z=0},rotation={x=0,y=0,z=180}},
	["Leg_Right"]={mesh = "simple_hand.obj",size={x=9.125,y=9.125},textures = {"accessories_overalls_leg.png"},position = {x=0,y=4.75,z=0},rotation={x=0,y=0,z=180}},
	["Body"]={mesh = "simple_body.obj",size={x=10.25,y=9.5},textures = {"accessories_overalls_top.png"},position = {x=0,y=1.5,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})

core.register_craft({
	output = "equippable_accessories:mining_helmet",
	recipe = {
		{craftMat.gold, craftMat.meseLamp, craftMat.gold},
		{craftMat.gold, craftMat.meseLamp, craftMat.gold},
	}
})
core.register_craft({
	output = "equippable_accessories:safety_vest",
	recipe = {
		{craftMat.wool.."orange", "", craftMat.wool.."orange"},
		{craftMat.meseFrag, craftMat.wool.."white", craftMat.meseFrag},
		{craftMat.wool.."orange", craftMat.wool.."orange", craftMat.wool.."orange"},
	}
})
core.register_craft({
	output = "equippable_accessories:overalls",
	recipe = {
		{craftMat.string, craftMat.wool.."blue", craftMat.string},
		{craftMat.wool.."blue", craftMat.wool.."blue", craftMat.wool.."blue"},
		{craftMat.wool.."blue", "", craftMat.wool.."blue"},
	}
})

---
--- Santa's set
---

core.register_tool("equippable_accessories:santa_hat", {
	description = ("Santa's hat"),
	inventory_image = "accessories_santa_hat_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1,accessory = 1,tool = 1},
	equipParams = {
		durability = 384,
		equipSlots = {[eSlot["helmet"]]=1},
		stats = {["max_hp"]={add=2},["defense"]={add=1}},
		visual = {
	["Head"]={mesh = "accessory_santa_hat.obj",size={x=9.5,y=9.5},textures = {"accessories_santa_hat.png"},overlay = {"accessories_santa_hat_overlay.png"},position = {x=0,y=1.375,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})

core.register_tool("equippable_accessories:santa_robe", {
	description = ("Santa's robe"),
	inventory_image = "accessories_santa_robe_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1,accessory = 1,tool = 1},
	equipParams = {
		durability = 576,
		equipSlots = {[eSlot["breastplate"]]=1},
		stats = {["max_hp"]={add=4},["defense"]={add=1}},
		visual = {
	["Arm_Left"]={mesh = "double_hand.obj",size={x=9.25,y=9.25},textures = {"accessories_santa_arm.png"},overlay = {"accessories_santa_arm_overlay.png"},position = {x=0,y=3.875,z=0},rotation={x=0,y=0,z=180}},
	["Arm_Right"]={mesh = "double_hand.obj",size={x=9.25,y=9.25},textures = {"accessories_santa_arm.png"},overlay = {"accessories_santa_arm_overlay.png"},position = {x=0,y=3.875,z=0},rotation={x=0,y=0,z=180}},
	["Body"]={mesh = "accessories_long_body.obj",size={x=11.25,y=10.0},textures = {"accessories_santa_robe.png"},overlay = {"accessories_santa_robe_overlay.png"},position = {x=0,y=1.0,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})
core.register_tool("equippable_accessories:santa_pants", {
	description = ("Santa's Pants"),
	inventory_image = "accessories_santa_pants_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1,accessory = 1,tool = 1},
	equipParams = {
		durability = 480,
		equipSlots = {[eSlot["leggings"]]=1},
		stats = {["max_hp"]={add=2},["defense"]={add=1}},
		visual = {
	["Leg_Left"]={mesh = "double_hand.obj",size={x=9.125,y=8.5},textures = {"accessories_santa_arm.png"},overlay = {"accessories_santa_arm_overlay.png"},position = {x=0,y=4.5,z=0},rotation={x=0,y=0,z=180}},
	["Leg_Right"]={mesh = "double_hand.obj",size={x=9.125,y=8.5},textures = {"accessories_santa_arm.png"},overlay = {"accessories_santa_arm_overlay.png"},position = {x=0,y=4.5,z=0},rotation={x=0,y=0,z=180}},
			},	
	},
})

core.register_craft({
	output = "equippable_accessories:santa_hat",
	recipe = {
		{"", craftMat.wool.."red", craftMat.wool.."white"},
		{craftMat.wool.."red", craftMat.wool.."red", ""},
		{craftMat.wool.."white",craftMat.wool.."white",""},
	}
})
core.register_craft({
	output = "equippable_accessories:santa_robe",
	recipe = {
		{craftMat.wool.."red", craftMat.wool.."white", craftMat.wool.."red"},
		{craftMat.wool.."red", craftMat.wool.."white", craftMat.wool.."red"},
		{craftMat.wool.."white", craftMat.gold, craftMat.wool.."white"},
	}
})
core.register_craft({
	output = "equippable_accessories:santa_pants",
	recipe = {
		{craftMat.wool.."red", craftMat.wool.."red", craftMat.wool.."red"},
		{craftMat.wool.."red", "", craftMat.wool.."red"},
		{craftMat.wool.."white", "", craftMat.wool.."white"},
	}
})

---
--- IS THIS A F***ING JoJo REFFERENCE?!!?
---

core.register_tool("equippable_accessories:menacing_student_hat", {
	description = ("Menacing student hat"),
	inventory_image = "accessories_JoJo_hat_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1,accessory = 1,tool = 1},
	equipParams = {
		durability = 256,
		equipSlots = {[eSlot["helmet"]]=1},
		stats = {["defense"]={add=2},["attack"]={add=11}},
		visual = {
	["Head"]={mesh = "accessory_cap.b3d",size={x=2.5,y=2.5},textures = {"accessories_JoJo_hat.png"},overlay = {"accessories_JoJo_hat_overlay.png"},position = {x=0,y=3.5,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})
core.register_tool("equippable_accessories:menacing_student_jacket", {
	description = ("Menacing student jacket"),
	inventory_image = "accessories_JoJo_shirt_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1,accessory = 1,tool = 1},
	equipParams = {
		durability = 384,
		equipSlots = {[eSlot["breastplate"]]=1},
		stats = {["defense"]={add=3},["attack"]={add=5}},
		visual = {
	["Arm_Left"]={mesh = "double_hand.obj",size={x=9.25,y=9.25},textures = {"accessories_JoJo_arm_a.png"},overlay = {"accessories_JoJo_arm_a_overlay.png"},position = {x=0,y=3.875,z=0},rotation={x=0,y=0,z=180}},
	["Arm_Right"]={mesh = "double_hand.obj",size={x=9.25,y=9.25},textures = {"accessories_JoJo_arm_b.png"},overlay = {"accessories_JoJo_arm_b_overlay.png"},position = {x=0,y=3.875,z=0},rotation={x=0,y=0,z=180}},
	["Body"]={mesh = "double_body.obj",size={x=9.875,y=11.25},textures = {"accessories_JoJo_shirt.png"},overlay = {"accessories_JoJo_shirt_overlay.png"},position = {x=0,y=0.25,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})
core.register_tool("equippable_accessories:menacing_student_pants", {
	description = ("Menacing Student Pants"),
	inventory_image = "accessories_JoJo_pants_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1,accessory = 1,tool = 1},
	equipParams = {
		durability = 320,
		equipSlots = {[eSlot["leggings"]]=1},
		stats = {["defense"]={add=2},["attack"]={add=4}},
		visual = {
	["Leg_Left"]={mesh = "double_hand.obj",size={x=9.125,y=8.5},textures = {"accessories_JoJo_leg.png"},position = {x=0,y=4.5,z=0},rotation={x=0,y=0,z=180}},
	["Leg_Right"]={mesh = "double_hand.obj",size={x=9.125,y=8.5},textures = {"accessories_JoJo_leg.png"},position = {x=0,y=4.5,z=0},rotation={x=0,y=0,z=180}},
	["Body"]={mesh = "simple_body.obj",size={x=9.5,y=9.5},textures = {"accessories_JoJo_pants_up.png"},overlay = {"accessories_JoJo_pants_up_overlay.png"},position = {x=0,y=1.825,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})
core.register_craft({
	output = "equippable_accessories:menacing_student_hat",
	recipe = {
		{craftMat.gold, craftMat.wool.."black", craftMat.wool.."black"},
		{craftMat.wool.."black", craftMat.wool.."black", craftMat.wool.."black"},
		{"", craftMat.gold, ""},
	}
})
core.register_craft({
	output = "equippable_accessories:menacing_student_jacket",
	recipe = {
		{craftMat.wool.."black", craftMat.gold, craftMat.wool.."black"},
		{craftMat.wool.."black", craftMat.wool.."black", craftMat.gold},
		{craftMat.wool.."black", craftMat.wool.."black", craftMat.wool.."black"},
	}
})
core.register_craft({
	output = "equippable_accessories:menacing_student_pants",
	recipe = {
		{craftMat.wool.."blue", craftMat.wool.."yellow", craftMat.wool.."red"},
		{craftMat.wool.."black", "", craftMat.wool.."black"},
		{craftMat.wool.."black", "", craftMat.wool.."black"},
	}
})

---
--- Gangster set
---

core.register_tool("equippable_accessories:fedora", {
	description = ("Fedora"),
	inventory_image = "accessories_fedora_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1,accessory = 1,tool = 1},
	equipParams = {
		durability = 320,
		equipSlots = {[eSlot["helmet"]]=1},
		stats = {["defense"]={add=1},["attack"]={add=12}},
		visual = {
	["Head"]={mesh = "accessory_fedora.obj",size={x=9.5,y=9.5},textures = {"accessories_fedora.png"},overlay = {"accessories_fedora_overlay.png"},position = {x=0,y=-0.75,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})
core.register_craft({
	output = "equippable_accessories:fedora",
	recipe = {
		{craftMat.string, craftMat.wool.."dark_grey", craftMat.string},
		{craftMat.wool.."dark_grey", craftMat.wool.."dark_grey", craftMat.wool.."dark_grey"},
	}
})
core.register_tool("equippable_accessories:pinstripe_suit", {
	description = ("Pinstripe Suit"),
	inventory_image = "accessories_pinstripe_suit_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1},
	equipParams = {
		durability = 480,
		equipSlots = {[eSlot["breastplate"]]=1},
		stats = {["defense"]={add=1},["attack"]={add=10}},
		visual = {
	["Arm_Left"]={mesh = "simple_hand.obj",size={x=9.75,y=9.75},textures = {"accessories_pinstripe_l_arm.png"},overlay = {"accessories_pinstripe_l_arm_overlay.png"},position = {x=0,y=3.875,z=0},rotation={x=0,y=0,z=180}},
	["Arm_Right"]={mesh = "simple_hand.obj",size={x=9.75,y=9.75},textures = {"accessories_pinstripe_r_arm.png"},overlay = {"accessories_pinstripe_r_arm_overlay.png"},position = {x=0,y=3.875,z=0},rotation={x=0,y=0,z=180}},
	["Body"]={mesh = "double_body.obj",size={x=9.0,y=9.5},textures = {"accessories_pinstripe_suit.png"},overlay = {"accessories_pinstripe_suit_overlay.png"},position = {x=0,y=1.0,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})
core.register_craft({
	output = "equippable_accessories:pinstripe_suit",
	recipe = {
		{craftMat.wool.."dark_grey", "", craftMat.wool.."dark_grey"},
		{craftMat.wool.."dark_grey", craftMat.steel, craftMat.wool.."dark_grey"},
		{craftMat.wool.."dark_grey", craftMat.wool.."white", craftMat.wool.."dark_grey"},
	}
})
core.register_tool("equippable_accessories:pinstripe_pants", {
	description = ("Pinstripe Pants"),
	inventory_image = "accessories_pinstripe_pants_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1},
	equipParams = {
		durability = 384,
		equipSlots = {[eSlot["leggings"]]=1},
		stats = {["defense"]={add=1},["attack"]={add=8}},
		visual = {
	["Leg_Left"]={mesh = "simple_hand.obj",size={x=9.0,y=9.5},textures = {"accessories_pinstripe_l_leg.png"},position = {x=0,y=5.0,z=0},rotation={x=0,y=0,z=180}},
	["Leg_Right"]={mesh = "simple_hand.obj",size={x=9.0,y=9.5},textures = {"accessories_pinstripe_r_leg.png"},position = {x=0,y=5.0,z=0},rotation={x=0,y=0,z=180}},
			},	
	},
})
core.register_craft({
	output = "equippable_accessories:pinstripe_pants",
	recipe = {
		{craftMat.wool.."dark_grey", craftMat.steel, craftMat.wool.."dark_grey"},
		{craftMat.wool.."dark_grey", "", craftMat.wool.."dark_grey"},
		{craftMat.wool.."dark_grey", "", craftMat.wool.."dark_grey"},
	}
})

---
--- yankeedoodle ahh set
---


core.register_tool("equippable_accessories:tricorn_hat", {
	description = ("Tricorn_hat"),
	inventory_image = "accessories_tricorn_hat_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1,accessory = 1,tool = 1},
	equipParams = {
		durability = 320,
		equipSlots = {[eSlot["helmet"]]=1},
		stats = {["defense"]={add=2},["attack"]={add=10},["speed"]={add=0.04}},
		visual = {
	["Head"]={mesh = "accessory_tricorn_hat.obj",size={x=9.625,y=9.625},textures = {"accessories_tricorn_hat.png"},overlay = {"accessories_tricorn_hat_overlay.png"},position = {x=0,y=-0.675,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})

core.register_craft({
	output = "equippable_accessories:tricorn_hat",
	recipe = {
		{craftMat.gold, craftMat.wool.."dark_grey", craftMat.gold},
		{craftMat.wool.."dark_grey", craftMat.wool.."dark_grey", craftMat.wool.."dark_grey"},
	}
})

core.register_tool("equippable_accessories:yankeedoodle_suit", {
	description = ("Continental Army Suit"),
	inventory_image = "accessories_continental_army_suit_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1},
	equipParams = {
		durability = 480,
		equipSlots = {[eSlot["breastplate"]]=1},
		stats = {["defense"]={add=3},["attack"]={add=8},["speed"]={add=0.04}},
		visual = {
	["Arm_Left"]={mesh = "simple_hand.obj",size={x=9.75,y=9.75},textures = {"accessories_continental_army_l_arm.png"},overlay = {"accessories_continental_army_l_arm_overlay.png"},position = {x=0,y=3.875,z=0},rotation={x=0,y=0,z=180}},
	["Arm_Right"]={mesh = "simple_hand.obj",size={x=9.75,y=9.75},textures = {"accessories_continental_army_r_arm.png"},overlay = {"accessories_continental_army_r_arm_overlay.png"},position = {x=0,y=3.875,z=0},rotation={x=0,y=0,z=180}},
	["Body"]={mesh = "double_body.obj",size={x=9.0,y=9.675},textures = {"accessories_continental_army_suit.png"},overlay = {"accessories_continental_army_suit_overlay.png"},position = {x=0,y=0.95,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})

core.register_craft({
	output = "equippable_accessories:yankeedoodle_suit",
	recipe = {
		{craftMat.wool.."red", craftMat.gold, craftMat.wool.."red"},
		{craftMat.wool.."blue", craftMat.wool.."white", craftMat.wool.."blue"},
		{craftMat.wool.."blue", craftMat.wool.."red", craftMat.wool.."blue"},
	}
})

core.register_tool("equippable_accessories:yankeedoodle_leggings", {
	description = ("Continental Army Leggings"),
	inventory_image = "accessories_continental_army_pants_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1},
	equipParams = {
		durability = 384,
		equipSlots = {[eSlot["leggings"]]=1},
		stats = {["defense"]={add=1},["attack"]={add=6},["speed"]={add=0.09}},
		visual = {
	["Leg_Left"]={mesh = "simple_hand.obj",size={x=9.0,y=9.25},textures = {"accessories_continental_army_leg.png"},position = {x=0,y=4.75,z=0},rotation={x=0,y=0,z=180}},
	["Leg_Right"]={mesh = "simple_hand.obj",size={x=9.0,y=9.25},textures = {"accessories_continental_army_leg.png"},position = {x=0,y=4.75,z=0},rotation={x=0,y=0,z=180}},
			},	
	},
})

core.register_craft({
	output = "equippable_accessories:yankeedoodle_leggings",
	recipe = {
		{craftMat.wool.."white", craftMat.gold, craftMat.wool.."white"},
		{craftMat.wool.."white", "", craftMat.wool.."white"},
		{craftMat.wool.."white", "", craftMat.wool.."white"},
	}
})

---
--- misc
---



core.register_tool("equippable_accessories:white_baseball_cap", {
	description = ("White Baseball Cap"),
	inventory_image = "accessories_white_baseball_cap_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1,accessory = 1,tool = 1},
	equipParams = {
		durability = 256,
		equipSlots = {[eSlot["helmet"]]=1},
		stats = {["defense"]={add=1},["speed"]={add=0.05}},
		visual = {
	["Head"]={mesh = "accessory_cap.b3d",size={x=2.5,y=2.5},textures = {"accessories_white_baseball_cap.png"},position = {x=0,y=3.75,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})
core.register_tool("equippable_accessories:white_baseball_cap_back", {
	description = ("White Backwards Baseball Cap"),
	inventory_image = "accessories_white_baseball_cap_back_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1,accessory = 1,tool = 1},
	equipParams = {
		durability = 256,
		equipSlots = {[eSlot["helmet"]]=1},
		stats = {["defense"]={add=1},["speed"]={add=0.05}},
		visual = {
	["Head"]={mesh = "accessory_cap.b3d",size={x=2.5,y=2.5},textures = {"accessories_white_baseball_cap.png"},position = {x=0,y=3.75,z=0},rotation={x=0,y=0,z=0}},
			},	
	},
})

core.register_craft({
	output = "equippable_accessories:white_baseball_cap",
	recipe = {
		{"", craftMat.wool.."white", craftMat.wool.."white"},
		{craftMat.wool.."white", craftMat.wool.."white", craftMat.wool.."white"},
		{"", "", ""},
	}
})
core.register_craft({
	output = "equippable_accessories:white_baseball_cap_back",
	recipe = {
		{craftMat.wool.."white", craftMat.wool.."white",""},
		{craftMat.wool.."white", craftMat.wool.."white", craftMat.wool.."white"},
		{"", "", ""},
	}
})



---
--- wizard
---

core.register_tool("equippable_accessories:wizard_hat", {
	description = ("Wizard Hat"),
	inventory_image = "accessories_wizard_hat_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1},
	equipParams = {
		durability = 1536,
		equipSlots = {[eSlot["helmet"]]=1},
		stats = {["defense"]={add=3},["max_mp"]={add=25},["mp_regen"]={add=0.2}},
		visual = {
	["Head"]={mesh = "accessory_wizard_hat.obj",size={x=10.25,y=10.25},textures = {"accessories_wizard_hat.png"},overlay = {"accessories_wizard_hat_overlay.png"},position = {x=0,y=0.125,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})
core.register_tool("equippable_accessories:wizard_robe", {
	description = ("Wizard Robe"),
	inventory_image = "accessories_wizard_robe_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1},
	equipParams = {
		durability = 2048,
		equipSlots = {[eSlot["breastplate"]]=1},
		stats = {["defense"]={add=3},["max_mp"]={add=25},["mp_regen"]={add=0.2}},
		visual = {
	["Arm_Left"]={mesh = "double_hand.obj",size={x=9.25,y=9.25},textures = {"accessories_wizard_robe_arm.png"},overlay = {"accessories_wizard_robe_arm_overlay.png"},position = {x=0,y=3.875,z=0},rotation={x=0,y=0,z=180}},
	["Arm_Right"]={mesh = "double_hand.obj",size={x=9.25,y=9.25},textures = {"accessories_wizard_robe_arm.png"},overlay = {"accessories_wizard_robe_arm_overlay.png"},position = {x=0,y=3.875,z=0},rotation={x=0,y=0,z=180}},
	["Body"]={mesh = "accessories_long_body.obj",size={x=10.75,y=10.0},textures = {"accessories_wizard_robe.png"},overlay = {"accessories_wizard_robe_overlay.png"},position = {x=0,y=1.0,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})
core.register_tool("equippable_accessories:wizard_pants", {
	description = ("Wizard Pants"),
	inventory_image = "accessories_wizard_pants_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1},
	equipParams = {
		durability = 1792,
		equipSlots = {[eSlot["leggings"]]=1},
		stats = {["defense"]={add=2},["max_mp"]={add=20},["mp_regen"]={add=0.1}},
		visual = {
	["Leg_Left"]={mesh = "double_hand.obj",size={x=8.5,y=8.5},textures = {"accessories_wizard_leg.png"},overlay = {"accessories_wizard_leg_overlay.png"},position = {x=0,y=4.5,z=0},rotation={x=0,y=0,z=180}},
	["Leg_Right"]={mesh = "double_hand.obj",size={x=8.5,y=8.5},textures = {"accessories_wizard_leg.png"},overlay = {"accessories_wizard_leg_overlay.png"},position = {x=0,y=4.5,z=0},rotation={x=0,y=0,z=180}},
			},	
	},
})

core.register_craft({
	output = "equippable_accessories:wizard_hat",
	recipe = {
		{"", craftMat.wool.."blue", craftMat.wool.."blue"},
		{craftMat.mese, craftMat.mese, ""},
		{craftMat.wool.."blue",craftMat.wool.."blue",craftMat.wool.."blue"},
	}
})
core.register_craft({
	output = "equippable_accessories:wizard_robe",
	recipe = {
		{craftMat.wool.."blue", "", craftMat.wool.."blue"},
		{craftMat.wool.."blue", craftMat.mese, craftMat.wool.."blue"},
		{craftMat.mese, craftMat.mese, craftMat.mese},
	}
})
core.register_craft({
	output = "equippable_accessories:wizard_pants",
	recipe = {
		{craftMat.wool.."blue", craftMat.mese, craftMat.wool.."blue"},
		{craftMat.wool.."blue", "", craftMat.wool.."blue"},
		{craftMat.mese, "", craftMat.mese},
	}
})

core.register_tool("equippable_accessories:mermaid_tail", {
	description = ("Mermaid Tail"),
	inventory_image = "accessories_mermaid_tail_inv.png",
	groups = {accessory = 1,tool = 1},
	equipParams = {

	OnEquip = function(player,reason) 
		eqp_accessories.AddPlayerStep(player,"MerTail",
			function(player,dtime)
				local pos = player:get_pos()
				pos.y = pos.y + 0.05
				if pos then
					local name = player:get_player_name()
					local wNode = core.get_node(pos)
					local regNode = core.registered_nodes[wNode.name] 
					if regNode and regNode.liquidtype and regNode.liquidtype~="none" then
						if not eqp_accessories.plrTempData[name].InWater then
						eqp_accessories.plrTempData[name].InWater = true
						eqp_accessories.AddTempSpeed(player,3.0,"acc_mer_tail")
						end
					else
						if eqp_accessories.plrTempData[name].InWater then
						eqp_accessories.plrTempData[name].InWater = false
						eqp_accessories.AddTempSpeed(player,0,"acc_mer_tail")
						end
					end
				end
			end)

	end,
	OnUnEquip = function(player,reason) 
		local name = player:get_player_name()
		eqp_accessories.RemovePlayerStep(player,"MerTail")
		eqp_accessories.plrTempData[name].InWater=nil
		eqp_accessories.AddTempSpeed(player,0,"acc_mer_tail")
	end,
	extraAccDesc = core.colorize("#00ff88","Greatly increases movement speed in liquids."),

		WearReasons = {["walking"]=true,["hurt"]=true},
		durability = 2560,
		equipSlots = {[eSlot["leggings"]]=1},
		stats = {["defense"]={add=4},["max_breath"]={add=20},["speed"]={mult=0.75}},
		boneOvers = {
	["Leg_Left"]={priority=10,override={ scale = { vec = {x=0,y=0,z=0}} }},
	["Leg_Right"]={priority=10,override={ scale = { vec = {x=0,y=0,z=0}} }},
		},
		visual = {
	["Body"]={mesh = "accessory_mermaid_tail.glb",size={x=8.0,y=8.5},textures = {"accessories_mermaid_tail.png"},overlay = {"accessories_mermaid_tail_overlay.png"},position = {x=0,y=-3.125,z=0},rotation={x=0,y=0,z=0},anim={x=1,y=36,s=8}},
			},	
	},
})
core.register_craft({
	output = "equippable_accessories:mermaid_tail",
	recipe = {
		{craftMat.wool.."green", craftMat.obsidian, craftMat.obsidian},
		{craftMat.wool.."green",craftMat.meseBlock, craftMat.wool.."green"},
		{craftMat.wool.."green",craftMat.wool.."green",craftMat.wool.."green"},
	}
})

core.register_tool("equippable_accessories:seashell_bikini", {
	description = ("Seashell Bikini"),
	inventory_image = "accessories_seashell_bikini_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1,accessory = 1,tool = 1},
	equipParams = {
		durability = 480,
		equipSlots = {[eSlot["breastplate"]]=1},
		stats = {["defense"]={add=1},["max_breath"]={add=5}},
		visual = {
	["Body"]={mesh = "simple_body.obj",size={x=9.5,y=9.5},textures = {"accessories_seashell_bikini.png"},position = {x=0,y=1.0,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})
core.register_craft({
	output = "equippable_accessories:seashell_bikini",
	recipe = {
		{craftMat.string, "", craftMat.string},
		{craftMat.wool.."violet",craftMat.steel, craftMat.wool.."violet"},
	}
})

core.register_tool("equippable_accessories:neck_tie", {
	description = ("Neck Tie"),
	inventory_image = "accessories_necktie_inv.png",
	groups = {equipment = 1,accessory = 1},
	equipParams = {
		durability = 144,
		equipSlots = {["neck"]=1},
		stats = {["speed"]={add=0.10}},
		visual = {
	["Body"]={mesh = "simple_body.obj",size={x=8.5,y=8.5},textures = {"accessories_necktie.png"},position = {x=0,y=1.5,z=-0.175},rotation={x=0,y=180,z=0}},
			},	
	},
})
core.register_craft({
	output = "equippable_accessories:neck_tie",
	recipe = {
		{craftMat.wool.."grey"},
		{craftMat.string},
		{craftMat.wool.."dark_grey"},
	}
})

core.register_tool("equippable_accessories:tophat", {
	description = ("Top Hat"),
	inventory_image = "accessories_tophat_inv.png",
	groups = {equipment = 1,eqp_acc_armor = 1,accessory = 1,tool = 1},
	equipParams = {
		durability = 320,
		equipSlots = {[eSlot["helmet"]]=1},
		stats = {["defense"]={add=2},["max_hp"]={add=1},["speed"]={add=0.05}},
		visual = {
	["Head"]={mesh = "accessory_tophat.obj",size={x=9.5,y=9.5},textures = {"accessories_tophat.png"},overlay = {"accessories_tophat_overlay.png"},position = {x=0,y=-0.75,z=0},rotation={x=0,y=180,z=0}},
			},	
	},
})
core.register_craft({
	output = "equippable_accessories:tophat",
	recipe = {
		{"", craftMat.wool.."dark_grey", ""},
		{craftMat.string, craftMat.wool.."dark_grey", craftMat.string},
		{craftMat.wool.."dark_grey", craftMat.wool.."dark_grey", craftMat.wool.."dark_grey"},
	}
})

