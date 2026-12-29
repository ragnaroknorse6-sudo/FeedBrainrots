--!strict
-- What happens to a popped creature (step C4): stash, selling, the reveal and
-- the announcements.

return {
	StashSize = 10, -- creatures held while the base is full
	SellRatio = 0.5, -- of Config.Creatures price; no price = can't be sold
	ActionRate = 4, -- CreatureAction messages per second
	ActionBurst = 6,
	PlaceText = "Place", -- the stash rows' button
	PlacedText = "%s is on your base!",
	SwappedText = "%s is on your base! %s went to the stash.", -- the lowest earner
	-- Rarities a player may have sold as they hatch, once the base is full, and
	-- the PlayerData.settings key of each.
	AutoSell = {
		Common = "autoSellCommon",
		Uncommon = "autoSellUncommon",
	} :: { [string]: string },
	AutoSellRows = { "Common", "Uncommon" },
	AutoSellTitle = "Auto-sell on a full base",
	AutoSellText = "%s: %s",
	AutoSoldText = "%s hatched and sold for $%s",
	AutoSellHeight = 48, -- px
	-- Fusing: this many of one creature, none mutated, become one with FuseMutation.
	FuseCount = 3,
	FuseMutation = "Gilded",
	FuseText = "Fuse %d", -- the rows' button
	FusedText = "%d %s fused into a %s one! %sx income",
	FullWarningSeconds = 3, -- at most one "full" warning this often
	AnnounceRarities = { Legendary = true, Mythic = true, Secret = true },

	-- Reveal (client).
	RevealSeconds = 1.8,
	PunchRarities = { Rare = true, Epic = true, Legendary = true, Mythic = true, Secret = true },
	PunchDegrees = 10, -- field of view taken off for a moment
	PunchSeconds = 0.12,
	BannerSeconds = 4,
	BannerSlideSeconds = 0.35,
	-- The announcement and message pills at the top.
	Messages = {
		BannerY = 0.17, -- of the screen height
		ToastY = 0.24,
		Height = 40,
		TextSize = 20,
		MaxWidth = 620,
		Ring = 3,
	},
	PopupSeconds = 1.2,
	PopupRise = 6, -- studs
	BurstParts = 8, -- per popped bubble
	BurstPool = 48,
	BurstSeconds = 0.35,
	BurstSize = 0.8,
	BurstColor = Color3.fromRGB(235, 245, 255),
	MutationColors = {
		Overgrown = Color3.fromRGB(110, 200, 70),
		Gilded = Color3.fromRGB(255, 205, 40),
		Toxic = Color3.fromRGB(190, 255, 40),
		Frozen = Color3.fromRGB(140, 220, 255),
		Ancient = Color3.fromRGB(70, 215, 200),
		Mecha = Color3.fromRGB(190, 205, 220),
		Voidtouched = Color3.fromRGB(185, 80, 255),
		Cosmic = Color3.fromRGB(110, 120, 255),
		Prismatic = Color3.fromRGB(255, 120, 230),
		Celestial = Color3.fromRGB(255, 240, 200),
		Genesis = Color3.fromRGB(90, 255, 190),
		Supernova = Color3.fromRGB(255, 150, 70),
		Eclipse = Color3.fromRGB(200, 160, 90),
		Nebula = Color3.fromRGB(215, 130, 255),
		Singularity = Color3.fromRGB(130, 100, 190),
	},
	Title = "Creatures",
	StashTitle = "Creatures (stash %d/%d)",
	PanelSize = UDim2.fromScale(0.56, 0.76),
	RowHeight = 80, -- px, a row of the Creatures window
	PictureSize = 64,
	PictureFade = 0.55, -- of the rarity colour towards navy, behind the picture
	IncomeSize = 18,
	IncomeText = "+$%s/s   Lv %d",
	StashedText = "In the stash",
	OnBaseText = "On your base",
	NotSoldText = "Not sold",
	ConfirmText = "Sure?",
	EmptyText = "No creatures yet. Pop bubbles to find one!",
	DisplayOrder = 6, -- the open window covers the other HUD buttons
	Corner = UDim.new(0, 12),
}
