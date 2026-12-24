--!strict
-- Playtime gifts (step 6.4): six free gifts for time played this session, and
-- the look of the gift bar and panel. Time restarts when a player rejoins, so
-- keep the early gifts small: rejoining for the first one again must not pay.

local Types = require(script.Parent.Parent.Types)

-- In order of `minutes`.
local Gifts: { Types.Gift } = {
	{ minutes = 5, reward = { kind = "Food", text = "3 Tacos", foodId = "Taco", count = 3 } },
	{
		minutes = 10,
		reward = { kind = "Income", text = "5 min of income", minutes = 5, minCash = 250 },
	},
	{ minutes = 20, reward = { kind = "Gems", text = "10 Gems", count = 10 } },
	{
		minutes = 30,
		reward = { kind = "Food", text = "3 Ice Creams", foodId = "IceCream", count = 3 },
	},
	{
		minutes = 45,
		reward = {
			kind = "Boost",
			text = "10 min of 2x cash",
			minutes = 10,
			boost = "DoubleCash",
		},
	},
	{ minutes = 60, reward = { kind = "Creature", text = "Rare creature", rarity = "Rare" } },
}

return {
	Gifts = Gifts,
	-- Player attributes, set by the server.
	StartAttribute = "GiftsStartedAt", -- server time the session's play time began
	ClaimedAttribute = "GiftsClaimed", -- one bit per claimed gift
	Rate = 2, -- ClaimGift messages per second per player
	Burst = 4,

	Panel = {
		ReadyColor = "Green",
		RefreshSeconds = 1,

		Title = "Gifts",
		Size = UDim2.fromScale(0.64, 0.88),
		Columns = 3,
		Gap = 0.02, -- between cards, as a share of the card area
		CardColor = Color3.fromRGB(87, 50, 151),
		CardReadyColor = Color3.fromRGB(40, 122, 88),
		CardClaimedColor = Color3.fromRGB(72, 48, 115),
		TextSize = 24,
		HeadingText = "%d min",
		ClaimText = "Claim",
		ClaimedText = "Claimed",
	},
}
