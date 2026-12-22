--!strict
-- Shop panel look and layout (step E1). Prices are in Config.Pricing and
-- Config.Catalog; this file is only the UI.

return {
	-- HUD button, left edge under the Creatures button.
	ButtonPosition = UDim2.new(0, 12, 0.4, 64),
	ButtonSize = UDim2.fromOffset(120, 52),
	ButtonText = "Shop",

	PanelSize = UDim2.fromScale(0.62, 0.7),
	PanelMaxSize = Vector2.new(820, 520),
	TabWidth = 0.2, -- of the panel
	CardSize = UDim2.fromOffset(170, 230),
	CardPadding = 10,
	Corner = UDim.new(0, 12),
	DisplayOrder = 4,
	CloseText = "X",
	OpenSeconds = 0.15,
	OpenFromScale = 0.9,

	-- Tab order; categories not listed follow alphabetically.
	TabOrder = { "Weapon", "Trail", "Treadmill", "Egg", "Skin", "Jetpack" },

	PanelColor = Color3.fromRGB(60, 40, 90),
	TabColor = Color3.fromRGB(85, 60, 125),
	TabActiveColor = Color3.fromRGB(255, 170, 60),
	CardColor = Color3.fromRGB(95, 70, 140),
	TextColor = Color3.fromRGB(255, 255, 255),
	MutedColor = Color3.fromRGB(190, 175, 215),
	CashColor = Color3.fromRGB(110, 235, 130),
	GemsColor = Color3.fromRGB(90, 200, 255),
	RobuxColor = Color3.fromRGB(70, 200, 90),
	DisabledColor = Color3.fromRGB(110, 100, 125),
	OwnedColor = Color3.fromRGB(255, 215, 110),

	BodyTextSize = 16, -- the text of a pass or boost card
	GemsTabName = "Gems", -- the Robux Gem packs tab, after the catalog tabs
	RobuxSoonText = "Soon", -- shown on the Robux button until E2
	OwnedText = "Owned",
	ReachedText = "Reached", -- a speed tier the player is already at or past
	FreeText = "Free",
	EmptyText = "Nothing for sale here yet.",
}
