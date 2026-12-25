--!strict
-- The creature info card (step 4.5): tap one of your roaming creatures with
-- no food in hand. Placeholders to tune.

return {
	TapRange = 80, -- studs from the camera
	FeedRange = 100, -- studs from the player, most of a base; the server refuses further ones
	TapRadiusFactor = 0.5, -- of the model's longest side; the tap sphere

	Size = UDim2.fromScale(0.4, 0.8),
	TextSize = 26,
	BarTextSize = 20,
	BarBackColor = Color3.fromRGB(38, 20, 70),
	BarColor = "Green", -- Config.UiTheme.Colors keys
	BarMaxColor = "Yellow",
	FeedColor = "Green",
	SellColor = "Red",

	LevelText = "Level %d - %s", -- level, stage
	XpText = "%d / %d XP",
	MaxText = "Max level",
	IncomeText = "$%s per second",
	MutationText = "%s (%sx income)",
	NoMutationText = "No mutation",
	FavouriteText = "Favourite food: %s (%dx XP)",
	FeedText = "Feed %s",
	-- The food picker: arrows either side of the picked food.
	PickText = "%s (%d)\n%s", -- food, held, what its meal does
	PickEffectText = "%s, %d min",
	PickXpOnlyText = "XP only",
	PickTextSize = 18,
	PickColor = "Yellow",
	PickPrevText = "<",
	PickNextText = ">",
	MealText = "Meal: %s",
	NoMealText = "No meal",
	MealRefreshSeconds = 1,
	NoFoodText = "No food",
	SellText = "Sell $%s",
	NotSoldText = "Can't sell",
	SellTitle = "Sell?",
	SellBody = "Sell %s for $%s? This can't be undone.",
	SellConfirm = "Sell",
	SellCancel = "Keep",

	TooFarText = "Go closer to feed it.",
	CantFeedToast = "You can't feed it that now.",
	NoFoodToast = "You have no food. Buy some in the shop.",
}
