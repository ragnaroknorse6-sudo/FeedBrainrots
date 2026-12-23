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
	FullWarningSeconds = 3, -- at most one "full" warning this often
	AnnounceRarities = { Legendary = true, Mythic = true, Secret = true },

	-- Reveal (client).
	RevealSeconds = 1.8,
	PunchRarities = { Rare = true, Epic = true, Legendary = true, Mythic = true, Secret = true },
	PunchDegrees = 10, -- field of view taken off for a moment
	PunchSeconds = 0.12,
	BannerSeconds = 4,
	BannerSlideSeconds = 0.35,
	PopupSeconds = 1.2,
	PopupRise = 6, -- studs
	BurstParts = 8, -- per popped bubble
	BurstPool = 48,
	BurstSeconds = 0.35,
	BurstSize = 0.8,
	BurstColor = Color3.fromRGB(235, 245, 255),
	MutationColors = {
		Golden = Color3.fromRGB(255, 205, 40),
		Frozen = Color3.fromRGB(140, 220, 255),
		Blazing = Color3.fromRGB(255, 110, 40),
		Rainbow = Color3.fromRGB(255, 120, 230),
	},
	PanelColor = Color3.fromRGB(60, 40, 90),
	SellColor = Color3.fromRGB(70, 160, 90),
	PlaceColor = Color3.fromRGB(60, 150, 245),
	ConfirmColor = Color3.fromRGB(200, 80, 80),
	NotSoldColor = Color3.fromRGB(110, 100, 125), -- greyed: these can't be sold
	CloseSize = 36, -- pixels, the panel's close button
	DisplayOrder = 6, -- the open window covers the other HUD buttons
	Corner = UDim.new(0, 12),
}
