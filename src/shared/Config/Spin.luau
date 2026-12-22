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
		color = Color3.fromRGB(88, 204, 72),
	},
	{
		reward = { kind = "Gems", text = "10 Gems", count = 10 },
		label = "10 Gems",
		weight = 18,
		color = Color3.fromRGB(60, 150, 245),
	},
	{
		reward = { kind = "Food", text = "5 Tacos", foodId = "Taco", count = 5 },
		label = "5 Tacos",
		weight = 20,
		color = Color3.fromRGB(255, 205, 50),
	},
	{
		reward = { kind = "Creature", text = "Legendary creature", rarity = "Legendary" },
		label = "Legendary!",
		weight = 1,
		color = Color3.fromRGB(235, 70, 70),
	},
	{
		reward = { kind = "Income", text = "15 min of income", minutes = 15, minCash = 750 },
		label = "15 min cash",
		weight = 14,
		color = Color3.fromRGB(40, 175, 150),
	},
	{
		reward = { kind = "Gems", text = "50 Gems", count = 50 },
		label = "50 Gems",
		weight = 4,
		color = Color3.fromRGB(150, 90, 235),
	},
	{
		reward = { kind = "Food", text = "2 Ice Creams", foodId = "IceCream", count = 2 },
		label = "2 Ice Creams",
		weight = 10,
		color = Color3.fromRGB(255, 130, 190),
	},
	{
		reward = { kind = "Boost", text = "10 min of 2x cash", minutes = 10, boost = "DoubleCash" },
		label = "2x cash",
		weight = 8,
		color = Color3.fromRGB(255, 150, 50),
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
		ButtonPosition = UDim2.new(0, 140, 0.4, 126), -- under the Daily button
		ButtonSize = UDim2.fromOffset(120, 52),
		ButtonText = "Spin",
		ButtonColor = "Blue", -- Config.UiTheme.Colors keys
		ReadyColor = "Green",
		HudOrder = 3,
		Title = "LUCKY WHEEL",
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
		PointerColor = Color3.fromRGB(235, 70, 70),
		Turns = 5, -- full turns before it lands
		LandSpread = 0.7, -- how much of the slice it may stop on, 0 to 1

		OddsTitle = "CHANCES",
		TextSize = 22,
		SpinText = "SPIN (%d)",
		SpinningText = "SPINNING...",
		NoSpinText = "NO SPINS",
		NextText = "Free spin in %s",
		WonText = "You won %s!",
		WonColor = Color3.fromRGB(40, 140, 50),
		BuyText = "+1 SPIN: R$ %d",
		SoonText = "+1 SPIN: SOON", -- until the product exists
	},
}
