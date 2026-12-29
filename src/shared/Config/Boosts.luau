--!strict
-- What the one-use purchases give (step 5.2). Names and prices are in
-- Config.Monetization.Consumables. Placeholders to tune.

return {
	LuckyTacos = 5,
	BaseLockSeconds = 60,
	-- Never less than minCash, so a new player's bundle is still worth it.
	CashBundles = {
		CashSmall = { minutes = 30, minCash = 5_000 },
		CashMedium = { minutes = 150, minCash = 30_000 },
		CashLarge = { minutes = 360, minCash = 100_000 },
	},
	Starter = {
		CreatureId = "FridgerinoGrumpo",
		BoostSeconds = 3600,
		Tacos = 50,
	},
	-- Server Luck x2: better odds for everyone. Buying again adds time.
	LuckSeconds = 900,
	LuckMult = 2, -- weight of rarities from Config.Events.RareMinOrder up
	LuckAttribute = "ServerLuckUntil", -- on ReplicatedStorage, server time
	LuckText = "%s bought 2x Server Luck for everyone!",
	-- Shop card texts.
	Texts = {
		BaseLock = "Nobody can steal from your base for 60 seconds.",
		LuckyFood = "Each level-up they cause has 3x the mutation chance.",
		GoldenBurger = "Gives a big XP boost and a 30 minute Feast. Only Legendary, Mythic and Secret creatures can eat it.",
		CashSmall = "30 minutes of your income, at least $5K.",
		CashMedium = "150 minutes of your income, at least $30K.",
		CashLarge = "6 hours of your income, at least $100K.",
		ServerLuck = "Rare or better creatures are twice as likely for everyone here.",
	} :: { [string]: string },
	Shop = { TabName = "Boosts" },
}
