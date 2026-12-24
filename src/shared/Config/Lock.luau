--!strict
-- Base lock (step 2.10b). Server: LockService. Client: LockController.
-- The owner presses the LockButton at the door: for Seconds the laser wall is
-- solid to everyone else and steal prompts are off (Config.Steal
-- LockedAttribute), then the button needs CooldownSeconds before it works
-- again. Longer locks are bought in 2.10c (Config.Upgrades lockTime).

return {
	-- Lock length: Config.Upgrades.LockTime.seconds (tier 1 free, 2.10c).
	CooldownSeconds = 30, -- after the lock ends

	ButtonName = "LockButton", -- in BaseTemplate
	WallName = "LaserWall", -- in BaseTemplate
	UntilAttribute = "LockUntil", -- on the plot: server time the lock ends
	ReadyAttribute = "LockReadyAt", -- on the plot: server time the button works again

	WallLockedTransparency = 0.35,
	WallOpenTransparency = 1,
	WallColor = Color3.fromRGB(70, 190, 255), -- the Arcane Shield's blue (Config.LockShield)

	ActionText = "Lock base",
	ObjectText = "Lock",
	PromptHold = 0.3,
	PromptDistance = 8,
	UseRadius = 14, -- studs from the root; checked on the server
	CooldownToast = "The lock is recharging.",
	LockedToast = "Base locked!",

	-- The countdown over the door (client).
	LabelSize = UDim2.fromOffset(220, 46),
	LabelHeightStuds = 1.5, -- above the wall's top
	LabelMaxDistance = 120,
	LabelRefreshSeconds = 0.25,
	LockedText = "LOCKED %s",
	CooldownText = "Lock ready in %s",
	ReadyText = "", -- nothing while the lock can be used
	LockedColor = Color3.fromRGB(255, 70, 90),
	CooldownColor = Color3.fromRGB(200, 200, 210),
	StrokeColor = Color3.fromRGB(40, 10, 20),
}
