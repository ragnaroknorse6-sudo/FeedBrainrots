--!strict
-- The creature Index (step 4.4): rarity rows, their rewards and the panel look.
-- A finished row also pays Gems (Config.Gems.IndexRowPerTier x rarity order).
-- Creatures come from Config.Creatures, so a new one joins its row by itself;
-- a row already claimed stays claimed.

local Types = require(script.Parent.Parent.Types)

-- Placeholders to balance. Paid once, for finding every creature of a rarity.
local RowRewards: { [Types.RarityId]: Types.Reward } = {
	Common = { kind = "Food", text = "5 Tacos", foodId = "Taco", count = 5 },
	Uncommon = { kind = "Food", text = "15 Tacos", foodId = "Taco", count = 15 },
	Rare = { kind = "Food", text = "5 Ice Creams", foodId = "IceCream", count = 5 },
	Epic = { kind = "Boost", text = "30 min of 2x cash", minutes = 30, boost = "DoubleCash" },
	Legendary = { kind = "Food", text = "5 Hot Sauces", foodId = "HotSauce", count = 5 },
	Mythic = { kind = "Boost", text = "2 hours of 2x cash", minutes = 120, boost = "DoubleCash" },
	Secret = { kind = "Food", text = "3 Golden Burgers", foodId = "GoldenBurger", count = 3 },
}

return {
	RowRewards = RowRewards,
	Rows = { "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic", "Secret" } :: { Types.RarityId },
	BaseKey = "None", -- PlayerData.discovered key of a creature with no mutation
	MutationOrder = { -- the dots, left to right
		"Overgrown",
		"Gilded",
		"Toxic",
		"Frozen",
		"Ancient",
		"Mecha",
		"Voidtouched",
		"Cosmic",
		"Prismatic",
		"Celestial",
		"Genesis",
		"Supernova",
		"Eclipse",
		"Nebula",
		"Singularity",
	},
	Rate = 2, -- ClaimIndexReward messages per second per player
	Burst = 7,

	Panel = {
		ReadyColor = "Green",

		Title = "Collection",
		Size = UDim2.fromScale(0.64, 0.88),
		ListShare = 0.62, -- of the panel's width; the preview takes the rest
		HeaderHeight = 48, -- px, a row's name, progress and reward
		CardSize = UDim2.fromOffset(112, 150),
		CardGap = 8, -- px
		RowGap = 12,
		ScrollBar = 8,
		TextSize = 22,
		HeaderFade = 0.55, -- how far a rarity row fades into the window
		CardColor = Color3.fromRGB(87, 50, 151),
		UnknownColor = Color3.fromRGB(98, 78, 135),
		SelectedColor = Color3.fromRGB(146, 108, 40),
		DotSize = 8, -- px; all of them fit in a card
		DotGap = 2,
		DotEmptyColor = Color3.fromRGB(38, 20, 70),
		ProgressText = "%s  %d / %d",
		RewardText = "%s + Gems",
		ClaimText = "Claim",
		ClaimedText = "Done",
		UnknownName = "???",
		UnknownNote = "Not found yet",
		NoModelText = "?",
		StageButtonColor = "Blue", -- Baby, Grown, Apex under the preview
		StageSelectedColor = "Yellow",
		IncomeText = "%s\n$%s per second",
		CardIncomeText = "$%s/s",
		CardOwnedText = "$%s/s   x%d", -- with how many of it you have
		CardIncomeColor = Color3.fromRGB(112, 222, 150),
		MutationsText = "Mutations found: %d / %d",

		CameraFov = 30, -- degrees
		CameraDirection = Vector3.new(0.35, 0.25, -1), -- creatures face -Z
		SpinDegreesPerSecond = 45,
	},
}
