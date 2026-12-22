--!strict
-- The creature info card (step 4.5): tap one of your roaming creatures with
-- no food in hand. Placeholders to tune.

return {
	TapRange = 80, -- studs from the camera
	FeedRange = 100, -- studs from the player, most of a base; the server refuses further ones
	TapRadiusFactor = 0.5, -- of the model's longest side; the tap sphere

	Size = UDim2.fromScale(0.4, 0.62),
	TextSize = 26,
	BarTextSize = 20,
	BarBackColor = Color3.fromRGB(120, 100, 90),
	BarColor = "Green", -- Config.UiTheme.Colors keys
	BarMaxColor = "Yellow",
	FeedColor = "Green",
	SellColor = "Red",

	LevelText = "Level %d",
	XpText = "%d / %d XP",
	MaxText = "MAX LEVEL",
	IncomeText = "$%s per second",
	MutationText = "%s (%sx income)",
	NoMutationText = "No mutation",
	FavouriteText = "Favourite food: %s (%dx XP)",
	FeedText = "FEED %s (%d)",
	NoFoodText = "NO FOOD",
	SellText = "SELL $%s",
	NotSoldText = "CAN'T SELL",
	SellTitle = "Sell?",
	SellBody = "Sell %s for $%s? This can't be undone.",
	SellConfirm = "SELL",
	SellCancel = "KEEP",

	TooFarText = "Go closer to feed it.",
	NoFoodToast = "You have no food. Buy some in the shop.",
}
