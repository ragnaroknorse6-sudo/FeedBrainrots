--!strict
-- Offline cash (step 6.2) and the Welcome Back popup. The 2x Collect price is
-- in Config.Monetization.Consumables.

return {
	Share = 0.25, -- of normal cash per second
	CapHours = 8,
	VipCapHours = 12,
	VipPass = "VIP", -- PlayerData.passes key (5.x)
	MinAwaySeconds = 300, -- a quick rejoin pays nothing and shows no popup
	DoubleMult = 2, -- 2x Collect
	Rate = 1, -- ClaimOffline messages per second per player
	Burst = 3,
	DebugAwayHours = 3, -- Studio-only SkipAway command

	Panel = {
		Title = "Welcome back!",
		Size = UDim2.fromOffset(460, 320),
		DisplayOrder = 30, -- above the other panels
		BodyText = "Your creatures earned this in %s away",
		CountSeconds = 1.2,
		CashColor = Color3.fromRGB(112, 222, 150),
		CollectText = "Collect",
		DoubleText = "2x for R$ %d",
		SoonText = "2x (soon)", -- until the product exists
	},
}
