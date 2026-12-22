--!strict
-- Income and collecting (steps 2.8a-c) and the cash counter (4.2a). Base
-- incomes are in Config.Creatures, mutation multipliers in Config.Mutations.

return {
	TickSeconds = 1,
	PassMult = 1, -- until the 2x Cash pass (5.x)
	-- Temporary 2x cash (login day 5): the PlayerData.boosts key and its size.
	BoostKey = "DoubleCash",
	BoostMult = 2,
	CollectCooldown = 0.5, -- seconds between collects on one pad
	PadName = "CollectPad", -- in BaseTemplate
	PendingAttribute = "PendingCash", -- on the plot model

	-- Sign over the collect pad.
	SignSize = UDim2.fromOffset(150, 46),
	SignHeight = 6, -- studs above the pad
	SignMaxDistance = 150,
	SignColor = Color3.fromRGB(60, 40, 90),

	-- Cash counter, top centre.
	CounterTopOffset = 4,
	LoadingText = "Loading...", -- in the counter until your save arrives
	LoadingHint = "Getting your save",
	CounterSize = UDim2.fromOffset(220, 58),
	CounterColor = Color3.fromRGB(60, 40, 90),
	CashColor = Color3.fromRGB(255, 255, 255),
	GainColor = Color3.fromRGB(110, 235, 130),
	RateColor = Color3.fromRGB(255, 215, 110),
	TweenSeconds = 0.5,
	PopScale = 1.15,
	PopSeconds = 0.12,

	-- "+$" popup at the pad on a collect.
	PopupSeconds = 1.2,
	PopupRise = 6,
	-- "+$" numbers over each creature and the pad as they earn (4.6a).
	Pop = {
		EverySeconds = 3, -- each shows this much time's income
		Seconds = 1.3,
		Rise = 1.5, -- studs
		Height = -2, -- from the creature's top, under its XP bar
		TowardCamera = 3, -- studs, so the body doesn't hide it
		PadHeight = 2.5, -- over the pad, under its sign
		Size = UDim2.fromOffset(110, 28),
		StrokeTransparency = 0.3,
		Range = 90, -- studs from the camera
		PoolSize = 32, -- more than one round shows
	},
	Corner = UDim.new(0, 12),
}
