--!strict
-- The Inventory panel: everything the player owns, and where it is equipped.
-- The Shop only sells. Client: InventoryController.

return {
	ButtonText = "Inventory",
	ButtonPosition = UDim2.new(0, 12, 0.4, -62), -- above the Creatures button
	ButtonSize = UDim2.fromOffset(120, 52),
	ButtonColor = "Orange", -- Config.UiTheme.Colors keys
	HudOrder = 3,

	Title = "INVENTORY",
	Size = UDim2.fromScale(0.62, 0.8),
	-- Sections in order; one with nothing in it is hidden.
	Sections = {
		{ id = "Weapon", text = "Weapons" },
		{ id = "Food", text = "Food" },
		{ id = "Trail", text = "Trails" },
		{ id = "Skin", text = "Weapon skins" },
		{ id = "Jetpack", text = "Jetpacks" },
		{ id = "Boost", text = "Active boosts" },
		{ id = "Pass", text = "Passes" },
		{ id = "Upgrade", text = "Upgrades" },
	},
	SectionGap = 10, -- px
	HeaderHeight = 28,
	HeaderTextSize = 24,
	ScrollBar = 6,

	CardSize = UDim2.fromOffset(140, 156),
	CardGap = 8,
	CardColor = Color3.fromRGB(255, 226, 180),
	CardPad = 6,
	TileHeight = 34,
	NameHeight = 22,
	InfoHeight = 36,
	ButtonHeight = 44,
	TextSize = 20,
	InfoTextSize = 15,

	EquipText = "EQUIP",
	UnequipText = "UNEQUIP",
	HoldText = "HOLD",
	PutAwayText = "PUT AWAY",
	EquipColor = "Green",
	UnequipColor = "Orange",

	FoodInfoText = "x%d: %s",
	XpOnlyText = "XP only",
	SkinInfoText = "For %s",
	JetpackInfoText = "%.1fs of fuel",
	BoostInfoText = "%d:%02d left",
	SpeedName = "Speed Tier %d",
	SpeedInfoText = "%d walk speed",
	LockName = "Base Lock %d",
	LockInfoText = "%d second lock",
	CarryName = "Carry Speed %d",
	CarryInfoText = "%d%% speed with a stolen creature",
	PierceName = "Bow Pierce %d",
	PierceInfoText = "Arrows pop up to %d bubbles",
	IncubatorName = "%d Incubators",
	IncubatorInfoText = "Hatch %d eggs at once",
	-- Names of PlayerData.boosts keys that have none in Config.Speed.Boosts.
	BoostNames = { DoubleCash = "2x Cash", Taco = "Taco Speed" } :: { [string]: string },
	PassColor = Color3.fromRGB(255, 205, 50),
	BoostColor = Color3.fromRGB(60, 150, 245),
	UpgradeColor = Color3.fromRGB(88, 204, 72),
	RefreshSeconds = 1, -- the boosts' countdown while the panel is open
}
