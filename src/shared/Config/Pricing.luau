--!strict
-- The E1 price formula. A shop item is priced once, in Robux; its Cash and
-- Gems prices follow from these numbers, so retuning the whole economy means
-- changing this file only.
--
--   cash = robux x CashPerRobux x TierMultiplier ^ (rarity order - 1)
--   gems = robux x GemsPerRobux x GemsFactor
--
-- Both are rounded to SigFigs significant figures so prices read cleanly.
-- An item with an explicit Cash `price` in Config.Catalog keeps that price.

return {
	CashPerRobux = 5_000, -- "Grindy" set: 1 R$ is worth this much Cash at Common
	TierMultiplier = 3, -- each rarity step multiplies the Cash price by this
	GemsPerRobux = 10, -- Gems are sold at this rate for Robux
	GemsFactor = 1, -- below 1 makes buying with Gems cheaper than the rate
	SigFigs = 3,

	-- BuyShopItem intents per player.
	BuyRate = 2,
	BuyBurst = 4,
}
