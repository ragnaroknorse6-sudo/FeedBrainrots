--!strict
-- The Inventory panel: everything the player owns, and where it is equipped.
-- The Shop only sells. Client: InventoryController.

return {
	Title = "Bag",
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
	HeaderTextSize = 20,
	ScrollBar = 6,

	CardSize = UDim2.fromOffset(140, 170),
	CardGap = 8,
	CardColor = Color3.fromRGB(87, 50, 151),
	CardPad = 6,
	TileHeight = 48,
	IconScale = 0.9, -- of the tile
	NameHeight = 22,
	InfoHeight = 36,
	ButtonHeight = 44,
	TextSize = 17,
	InfoTextSize = 15,

	EquipText = "Equip",
	UnequipText = "Unequip",
	HoldText = "Hold",
	PutAwayText = "Put away",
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
	CartName = "Cart for %d",
	CartInfoText = "Carries %d capsules in one trip",
	-- Names of PlayerData.boosts keys that have none in Config.Speed.Boosts.
	BoostNames = { DoubleCash = "2x Cash", Taco = "Taco Speed" } :: { [string]: string },
	PassColor = Color3.fromRGB(255, 209, 84),
	BoostColor = Color3.fromRGB(143, 208, 238),
	UpgradeColor = Color3.fromRGB(140, 220, 96),
	RefreshSeconds = 1, -- the boosts' countdown while the panel is open
}
