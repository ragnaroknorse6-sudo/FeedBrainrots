--!strict
-- Robux products (step E2). Developer product ids start at 0: create each
-- product in the Creator Hub, then paste its id here. A pack with id 0 is
-- shown in the shop but can't be bought yet.
--
-- Gem packs are fixed amounts, nothing random, so no PolicyService odds
-- display is needed. The Extra Spin is random: its odds are on the wheel and
-- SpinService checks PolicyService.

local Types = require(script.Parent.Parent.Types)

local Monetization: {
	GemPacks: { Types.GemPack },
	ItemTiers: { Types.ItemTier },
	Consumables: { [string]: Types.Consumable },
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
			{ robux = 10, productId = 0 },
			{ robux = 15, productId = 0 },
			{ robux = 25, productId = 0 },
			{ robux = 49, productId = 0 },
			{ robux = 99, productId = 0 },
			{ robux = 199, productId = 0 },
			{ robux = 399, productId = 0 },
			{ robux = 799, productId = 0 },
		},
		-- One-use purchases, sold through the tier of the same price. The service
		-- that owns each one registers what it does (PurchaseService).
		Consumables = {
			StreakSaver = { name = "Streak Saver", robux = 25 },
			-- Random contents: SpinService refuses it where PolicyService says so.
			ExtraSpin = { name = "Extra Spin", robux = 15 },
			OfflineDouble = { name = "2x Offline Cash", robux = 10 },
			-- The Boosts tab (5.2): what each gives is in Config.Boosts.
			BaseLock = { name = "Base Lock (60 s)", robux = 25, order = 1 },
			LuckyFood = { name = "5 Lucky Tacos (3x mutations)", robux = 25, order = 2 },
			GoldenBurger = { name = "Golden Burger", robux = 25, order = 3 },
			CashSmall = { name = "Bag of Cash", robux = 25, order = 4 },
			CashMedium = { name = "Chest of Cash", robux = 99, order = 5 },
			CashLarge = { name = "Vault of Cash", robux = 199, order = 6 },
			ServerLuck = { name = "Server Luck x2 (15 min)", robux = 49, order = 7 },
			-- Sold by its popup only (5.3g).
			StarterPack = { name = "Starter Pack", robux = 49 },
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
