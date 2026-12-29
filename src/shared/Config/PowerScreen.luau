--!strict
-- The creature's power screen and the warning before a first serving.
-- Colours are Config.UiTheme.Colors keys.

return {
	Title = "Powers",
	Size = UDim2.fromScale(0.62, 0.76),
	OpenText = "Powers",
	OpenColor = "Blue",
	TextSize = 20,
	Cell = UDim2.new(0.25, -6, 0, 46),
	CellGap = 6,

	SlotColor = "Blue",
	ElementColor = "Teal", -- the two powers of its element, always there
	OwnedColor = "Orange",
	EquippedColor = "Green",
	EmpoweredText = "★ %s", -- power name
	PickHeading = "Food combos: tap one to fight with it (2 at a time)",
	MutationHeading = "Mutation shown",
	NoMutationText = "No mutations yet",
	LevelText = "Level %d",

	RecipesText = "Recipe book",
	BackText = "Back to powers",
	KnownRecipeText = "%s", -- combo name
	HiddenRecipeText = "??? needs %s", -- one ingredient
	KnownColor = "Green",
	HiddenColor = "Grey",
	ElementStripe = 6, -- px, the element colour along a power button
	HintAttribute = "ComboHints", -- on ReplicatedStorage: "comboId:FoodId;..."

	Warning = {
		Title = "First %s!", -- food
		Body = "Weather now: %s. %s would empower its power.",
		CalmText = "calm",
		Confirm = "Feed anyway",
		ThrowConfirm = "Throw anyway",
		Cancel = "Wait",
	},
}
