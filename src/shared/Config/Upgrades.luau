--!strict
-- Upgrade tracks (slots, lock time, walk speed, carry speed): per-level values and prices. Filled in steps 2.5c, 2.10c and 3.6a.
return {
	-- Base slots (design doc 2.5c). Slot count = startSlots + slotsPerLevel x
	-- levels bought, capped at maxSlots. prices[n] buys level n, so there are
	-- (maxSlots - startSlots) / slotsPerLevel levels. Rebirth and pass bonuses
	-- are added in 2.13a and 5.3e.
	Slots = {
		startSlots = 10,
		slotsPerLevel = 2,
		maxSlots = 30,
		prices = {
			1_000,
			5_000,
			25_000,
			100_000,
			500_000,
			2_500_000,
			10_000_000,
			50_000_000,
			250_000_000,
			1_000_000_000,
		},
	},

	-- Base lock length (design doc 2.10c). Tier 1 is free (Config.Lock.Seconds);
	-- tiers 2+ are catalog items bought in order, each needing the one before.
	-- PLACEHOLDER prices.
	LockTime = {
		seconds = { 60, 75, 90, 120 },
		prices = { 0, 5_000, 50_000, 500_000 }, -- cash; [1] is unused (free)
		rarities = { "Common", "Uncommon", "Rare", "Epic" },
		itemPrefix = "LockTime", -- catalog ids LockTime2, LockTime3, LockTime4
		category = "Base Lock", -- the shop tab
	},
}
