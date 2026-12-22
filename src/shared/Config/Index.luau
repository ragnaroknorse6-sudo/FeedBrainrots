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
	MutationOrder = { "Golden", "Frozen", "Blazing", "Rainbow" }, -- the dots, left to right
	Rate = 2, -- ClaimIndexReward messages per second per player
	Burst = 7,

	Panel = {
		ButtonPosition = UDim2.new(0, 268, 0.4, 2), -- right of the Gift button
		ButtonSize = UDim2.fromOffset(120, 52),
		ButtonText = "Index",
		ButtonReadyText = "Index (%d)", -- rewards to claim
		ButtonColor = "Blue", -- Config.UiTheme.Colors keys
		ReadyColor = "Green",
		HudOrder = 3,

		Title = "CREATURE INDEX",
		Size = UDim2.fromScale(0.64, 0.88),
		ListShare = 0.62, -- of the panel's width; the preview takes the rest
		HeaderHeight = 48, -- px, a row's name, progress and reward
		CardSize = UDim2.fromOffset(100, 124),
		CardGap = 8, -- px
		RowGap = 12,
		ScrollBar = 8,
		TextSize = 22,
		CardColor = Color3.fromRGB(255, 225, 170),
		UnknownColor = Color3.fromRGB(205, 190, 170),
		SelectedColor = Color3.fromRGB(255, 240, 140),
		DotSize = 12, -- px
		DotGap = 4,
		DotEmptyColor = Color3.fromRGB(150, 135, 120),
		ProgressText = "%s  %d / %d",
		RewardText = "%s + Gems",
		ClaimText = "CLAIM",
		ClaimedText = "DONE",
		UnknownName = "???",
		UnknownNote = "Not found yet",
		NoModelText = "?",
		IncomeText = "%s\n$%s per second",
		MutationsText = "Mutations found: %d / %d",

		CameraFov = 30, -- degrees
		CameraDirection = Vector3.new(0.35, 0.25, -1), -- creatures face -Z
		SpinDegreesPerSecond = 45,
	},
}
