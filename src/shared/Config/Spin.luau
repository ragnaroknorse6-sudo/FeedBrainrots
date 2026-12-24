--!strict
-- The spin wheel (step 6.3): slices, free spins and the panel look. The Extra
-- Spin's price is in Config.Monetization.Consumables.
--
-- The odds shown to players are worked out from these weights, so they are
-- always the real ones.

local Types = require(script.Parent.Parent.Types)

-- Clockwise from the top.
local Slices: { Types.SpinSlice } = {
	{
		reward = { kind = "Income", text = "5 min of income", minutes = 5, minCash = 250 },
		label = "5 min cash",
		weight = 25,
		color = Color3.fromRGB(111, 211, 176),
	},
	{
		reward = { kind = "Gems", text = "10 Gems", count = 10 },
		label = "10 Gems",
		weight = 18,
		color = Color3.fromRGB(143, 208, 238),
	},
	{
		reward = { kind = "Food", text = "5 Tacos", foodId = "Taco", count = 5 },
		label = "5 Tacos",
		weight = 20,
		color = Color3.fromRGB(255, 214, 121),
	},
	{
		reward = { kind = "Creature", text = "Legendary creature", rarity = "Legendary" },
		label = "Legendary!",
		weight = 1,
		color = Color3.fromRGB(255, 157, 138),
	},
	{
		reward = { kind = "Income", text = "15 min of income", minutes = 15, minCash = 750 },
		label = "15 min cash",
		weight = 14,
		color = Color3.fromRGB(150, 220, 205),
	},
	{
		reward = { kind = "Gems", text = "50 Gems", count = 50 },
		label = "50 Gems",
		weight = 4,
		color = Color3.fromRGB(195, 176, 242),
	},
	{
		reward = { kind = "Food", text = "2 Ice Creams", foodId = "IceCream", count = 2 },
		label = "2 Ice Creams",
		weight = 10,
		color = Color3.fromRGB(255, 190, 214),
	},
	{
		reward = { kind = "Boost", text = "10 min of 2x cash", minutes = 10, boost = "DoubleCash" },
		label = "2x cash",
		weight = 8,
		color = Color3.fromRGB(255, 196, 140),
	},
}

return {
	Slices = Slices,
	SecondsPerFreeSpin = 3600, -- of play time
	TickSeconds = 10, -- how often play time is added
	SpinSeconds = 4.5, -- the wheel's turn; the server allows one spin per turn
	PaidAttribute = "PaidSpinsAllowed", -- Player attribute: PolicyService allows Extra Spins
	Rate = 1, -- Spin messages per second per player
	Burst = 2,

	Panel = {
		ReadyColor = "Green",
		Title = "Spin",
		Size = UDim2.fromScale(0.64, 0.88),

		WheelImage = 0, -- 6.3a art: 8 empty slices, the first centred at the top; 0 = drawn from frames
		WheelShare = 0.56, -- of the panel's width
		WheelInset = 0.94, -- wheel size inside its area, leaves room for the pointer
		BarsPerSlice = 12, -- frames that draw one slice
		BarOverlap = 1.25, -- hides the seams between them
		RimThickness = 6,
		HubSize = 0.16, -- of the wheel
		LabelRadius = 0.36, -- label centre, share of the wheel's width
		LabelSize = UDim2.fromScale(0.2, 0.15),
		PointerSize = 0.09,
		PointerColor = Color3.fromRGB(255, 157, 138),
		Turns = 5, -- full turns before it lands
		LandSpread = 0.7, -- how much of the slice it may stop on, 0 to 1

		OddsTitle = "Chances",
		TextSize = 22,
		SpinText = "Spin (%d)",
		SpinningText = "Spinning...",
		NoSpinText = "No spins",
		NextText = "Free spin in %s",
		WonText = "You won %s!",
		WonColor = Color3.fromRGB(47, 154, 117),
		BuyText = "+1 spin: R$ %d",
		SoonText = "+1 spin: soon", -- until the product exists
	},
}
