--!strict
-- The admin panel (step 7.2d) and live codes (8.5e). Who is an admin is in
-- Config.Events.AdminUserIds; the owner always is. Bans and live codes are
-- DataStores, so they need no update.

return {
	Attribute = "IsAdmin", -- player attribute: shows the panel, grants nothing
	BanStore = "BansV1",
	BanKeyPrefix = "Ban_",
	MaxBanHours = 24 * 365 * 10,
	DefaultReason = "Breaking the rules",
	KickText = "You were removed by a moderator: %s",
	BanText = "You are banned from this game (%s). Reason: %s",
	ForeverText = "forever",
	MaxGiveCash = 1e12,
	GaveText = "Gave %s to %s.",
	GaveStashText = "Gave %s to %s. Their base is full, so it is in the stash.",
	NoRoomText = "Not given: %s has a full base and stash.",

	CodeStore = "LiveCodesV1",
	CodeKey = "Codes",
	CodeRefreshSeconds = 60, -- other servers see a new code within this
	CodeRewards = { "Gems", "Income", "Taco", "LuckyTaco" }, -- what a live code may give
	MaxCodeAmount = 10_000,
	MaxCodeDays = 365,
	StoreAttempts = 3,
	StoreRetryDelay = 1,

	Panel = {
		ButtonText = "ADMIN",
		ButtonPosition = UDim2.new(0, 12, 1, -12),
		ButtonSize = UDim2.fromOffset(90, 34),
		HudOrder = 90,
		Title = "ADMIN",
		Size = UDim2.fromScale(0.5, 0.75),
		TextSize = 20,
		-- The give buttons, one for every row of Config.Creatures.
		CreatureColor = "Green",
		NoModelColor = "Grey", -- its 3D model isn't in the place: it looks like a block
		NoModelText = "%s (block)",
	},
}
