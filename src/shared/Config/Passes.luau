--!strict
-- Game passes and Premium (steps 5.1, 5.3, 5.5b). A passId of 0 is not created
-- yet: the shop shows it as "Soon" and nobody owns it. Prices shown here must
-- match the Creator Hub. All numbers are placeholders to tune.

local Types = require(script.Parent.Parent.Types)

local Passes: { [string]: Types.PassDef } = {
	DoubleCash = {
		passId = 0,
		order = 1,
		name = "2x Cash",
		robux = 199,
		text = "Double income, forever",
		incomeMult = 2,
	},
	AutoCollect = {
		passId = 0,
		order = 2,
		name = "Auto Collect",
		robux = 149,
		text = "Cash goes straight to your wallet",
	},
	AutoFeeder = {
		passId = 0,
		order = 3,
		name = "Auto Feeder",
		robux = 249,
		text = "Feeds your creatures, even while you are away",
	},
	ExtraSlots = {
		passId = 0,
		order = 4,
		name = "Extra Slots",
		robux = 179,
		text = "+5 creature slots",
		slots = 5,
	},
	VIP = {
		passId = 0,
		order = 5,
		name = "VIP",
		robux = 299,
		text = "10% more cash, gold name, chat tag, daily gift",
		incomeMult = 1.1,
	},
	FastSteal = {
		passId = 0,
		order = 6,
		name = "Fast Steal",
		robux = 99,
		text = "Steal in half the time",
		stealHoldSeconds = 0.8,
	},
}

return {
	Passes = Passes,
	Rate = 1, -- BuyPass messages per second per player
	Burst = 3,

	AutoCollectSeconds = 5,
	AutoFeeder = {
		EverySeconds = 10,
		FoodId = "BreadCrumb" :: Types.FoodId,
	},
	Vip = {
		Pass = "VIP",
		ChatTag = "[VIP]",
		Color = Color3.fromRGB(255, 205, 60),
		DailyGift = { kind = "Gems", text = "10 Gems", count = 10 } :: Types.Reward,
	},
	Premium = {
		IncomeMult = 1.1,
		DailyGift = {
			kind = "Food",
			text = "5 Tacos",
			foodId = "Taco",
			count = 5,
		} :: Types.Reward,
	},
	DailyCheckSeconds = 60,

	-- Player attributes, set by the server.
	BonusAttribute = "IncomeBonus", -- passes x Premium x friends x element teams
	VipAttribute = "VIP",
	StealHoldAttribute = "StealHold", -- seconds

	Shop = { TabName = "Passes", OwnedText = "Owned" },
}
