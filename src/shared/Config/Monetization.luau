--!strict
-- Robux products (step E2). Developer product ids start at 0: create each
-- product in the Creator Hub, then paste its id here. A pack with id 0 is
-- shown in the shop but can't be bought yet.
--
-- Gem packs are fixed amounts, nothing random, so no PolicyService odds
-- display is needed. Any future random paid item must add that check.

local Types = require(script.Parent.Parent.Types)

local Monetization: {
	GemPacks: { Types.GemPack },
	ItemTiers: { Types.ItemTier },
	IntentSeconds: number,
	ReceiptHistory: number,
	FallbackGemsFactor: number,
	BuyRate: number,
	BuyBurst: number,
} =
	{
		GemPacks = {
			{ id = "Gems25", productId = 0, robux = 25, gems = 250 },
			{ id = "Gems99", productId = 0, robux = 99, gems = 1_090 },
			{ id = "Gems249", productId = 0, robux = 249, gems = 2_990 },
			{ id = "Gems499", productId = 0, robux = 499, gems = 6_490 },
			{ id = "Gems999", productId = 0, robux = 999, gems = 14_985 },
		},

		-- One developer product per Robux price. Any catalog item whose Robux price
		-- matches a tier is sold through it; the server remembers which item the
		-- player chose (robuxIntent) and grants it on the receipt. A product id of 0
		-- is not created yet.
		ItemTiers = {
			{ robux = 25, productId = 0 },
			{ robux = 49, productId = 0 },
			{ robux = 99, productId = 0 },
			{ robux = 199, productId = 0 },
			{ robux = 399, productId = 0 },
			{ robux = 799, productId = 0 },
		},
		-- A saved choice older than this is ignored: the receipt then pays Gems.
		IntentSeconds = 900,

		-- Receipt ids remembered per player to refuse a replay.
		ReceiptHistory = 100,
		-- A receipt for a product that isn't a Gem pack pays Gems at
		-- Config.Pricing.GemsPerRobux x this, so the player is never charged for
		-- nothing. 1 = the plain rate.
		FallbackGemsFactor = 1,

		-- BuyGemPack intents per player.
		BuyRate = 1,
		BuyBurst = 3,
	}

return Monetization
