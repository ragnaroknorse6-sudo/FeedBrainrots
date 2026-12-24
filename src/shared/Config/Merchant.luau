--!strict
-- The travelling merchant: every Interval he stands at one of the Spots for
-- Stay seconds and sells a few things below the usual price, each once per
-- player and visit. Visits follow the clock, so every server has the same one
-- and changing server never changes the offers. Nothing he sells is random.
-- Math: shared/Math/Merchant. Server: MerchantService. Client:
-- MerchantController. PLACEHOLDER numbers and look.

local Types = require(script.Parent.Parent.Types)

export type Offer = {
	id: string,
	name: string,
	note: string,
	icon: string,
	currency: "Cash" | "Gems",
	price: number,
	foodId: Types.FoodId?,
	count: number?,
	boost: string?, -- PlayerData.boosts key
	seconds: number?,
}
export type Spot = { name: string, position: Vector3 }

return {
	Interval = 1200, -- seconds from one arrival to the next
	Stay = 300,
	OfferCount = 3,
	Rate = 3, -- BuyMerchant messages per second per player
	Burst = 5,
	UseRadius = 24, -- studs from him, checked on the server

	Offers = {
		{
			id = "Tacos",
			name = "25 Tacos",
			note = "40% off",
			icon = "taco",
			currency = "Cash",
			price = 7_500,
			foodId = "Taco",
			count = 25,
		},
		{
			id = "IceCreams",
			name = "10 Ice Creams",
			note = "40% off",
			icon = "ice",
			currency = "Cash",
			price = 30_000,
			foodId = "IceCream",
			count = 10,
		},
		{
			id = "HotSauces",
			name = "10 Hot Sauces",
			note = "40% off",
			icon = "sauce",
			currency = "Cash",
			price = 300_000,
			foodId = "HotSauce",
			count = 10,
		},
		{
			id = "Burger",
			name = "Golden Burger",
			note = "Half price",
			icon = "burger",
			currency = "Cash",
			price = 50_000_000,
			foodId = "GoldenBurger",
			count = 1,
		},
		{
			id = "CashShort",
			name = "2x Cash, 10 min",
			note = "Starts right away",
			icon = "boost",
			currency = "Gems",
			price = 10,
			boost = "DoubleCash",
			seconds = 600,
		},
		{
			id = "CashLong",
			name = "2x Cash, 30 min",
			note = "Starts right away",
			icon = "boost",
			currency = "Gems",
			price = 25,
			boost = "DoubleCash",
			seconds = 1800,
		},
	} :: { Offer },

	-- He is put on the ground found straight below each position.
	Spots = {
		{ name = "the Spin Wheel", position = Vector3.new(0, 60, 175) },
		{ name = "the North Generator", position = Vector3.new(40, 95, -1414) },
		{ name = "the Southwest Generator", position = Vector3.new(-1509, 25, 1197) },
		{ name = "the Southeast Generator", position = Vector3.new(1509, 75, 1197) },
		{ name = "the Northwest Generator", position = Vector3.new(-1564, 39, -490) },
		{ name = "the South Generator", position = Vector3.new(95, 85, 2121) },
		{ name = "the Northeast Generator", position = Vector3.new(1509, 103, -655) },
	} :: { Spot },
	DropSearch = 200, -- studs

	-- On ReplicatedStorage: the visit he is here for (nil while away), when he leaves.
	VisitAttribute = "MerchantVisit",
	LeavesAttribute = "MerchantLeavesAt",
	BoughtPrefix = "MerchantBought", -- on the player, + offer number: the visit

	-- His model: ServerStorage[ModelAsset], feet on the bottom, front facing -Z.
	-- Without one, a stand-in block.
	ModelAsset = "MerchantModel",
	ModelName = "Merchant",
	Size = Vector3.new(4, 8, 4), -- the stand-in block
	Color = Color3.fromRGB(150, 80, 220),
	SignText = "Merchant",
	SignOffset = 7, -- studs above his middle
	SignDistance = 400,
	PromptName = "MerchantPrompt",
	ActionText = "Trade",
	PromptDistance = 16,

	-- On the map and minimap while he is here.
	MapIcon = "shop", -- a Config.Hud.Icons name
	MapName = "Travelling Merchant",
	MapText = "Leaves in %d:%02d",
	MapMarkerSize = 26, -- on the minimap, pixels
	MapBadge = "Butter", -- the disc behind it, a Config.Hud.Colors name
	MapAnchor = Vector2.new(0.1, 0), -- beside the spot, off the bubble countdown

	ArriveText = "The Travelling Merchant is at %s for 5 minutes! See your map.",
	LeaveText = "The Travelling Merchant has left.",
	BoughtText = "Bought %s!",
	PoorText = { Cash = "Not enough Cash.", Gems = "Not enough Gems." } :: { [string]: string },
	FullText = "You can't carry that much food.",
	BoostText = "You already have a longer 2x Cash boost.",
	Panel = {
		Title = "Travelling Merchant",
		Size = UDim2.fromScale(0.5, 0.55),
		HeaderHeight = 34,
		LeavesText = "Leaves in %d:%02d. One of each per visit.",
		CashText = "$%s",
		GemsText = "%d Gems",
		SoldText = "Bought",
	},
}
