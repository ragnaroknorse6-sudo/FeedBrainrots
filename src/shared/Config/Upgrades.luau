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

	-- Walk speed while carrying a stolen creature (design doc 3.6a), as a part
	-- of normal speed. Tier 1 is free; a rebirth resets it. PLACEHOLDER prices.
	CarrySpeed = {
		factors = { 0.6, 0.65, 0.7, 0.75, 0.8 },
		prices = { 0, 10_000, 100_000, 1_000_000, 10_000_000 },
		rarities = { "Common", "Uncommon", "Rare", "Epic", "Legendary" },
		itemPrefix = "CarrySpeed", -- catalog ids CarrySpeed2 to CarrySpeed5
		category = "Carry Speed",
	},

	-- Bubbles one Sky Bow arrow can pop (steps C3, E1). Tier 1 is free with the
	-- bow (Config.Weapons.Bow.Pierce); kept through a rebirth, like the bow.
	-- PLACEHOLDER prices.
	BowPierce = {
		pierces = { 1, 2, 3, 4 },
		prices = { 0, 100_000, 1_000_000, 10_000_000 },
		rarities = { "Common", "Rare", "Epic", "Legendary" },
		itemPrefix = "BowPierce", -- catalog ids BowPierce2 to BowPierce4
		category = "Bow Pierce",
		weapon = "SkyBow", -- must be owned before the first tier
	},

	-- Incubators on the base. Tier 1 is free. Bought in the shop or at the
	-- see-through one on the base; kept through a rebirth, like the eggs in them.
	-- Spots: Config.Hatch. PLACEHOLDER prices.
	Incubators = {
		counts = { 3, 4, 5, 6 },
		prices = { 0, 25_000, 500_000, 10_000_000 },
		rarities = { "Common", "Rare", "Epic", "Legendary" },
		itemPrefix = "Incubator", -- catalog ids Incubator2 to Incubator4
		category = "Incubators",
	},

	-- Mystery capsules carried at once. Tier 1 is free: one, in your arms. The
	-- rest are carts (Config.Cart), kept through a rebirth. PLACEHOLDER prices.
	Cart = {
		counts = { 1, 3, 6, 9, 12, 18, 24 },
		prices = { 0, 15_000, 100_000, 750_000, 5_000_000, 40_000_000, 250_000_000 },
		rarities = { "Common", "Common", "Uncommon", "Rare", "Epic", "Legendary", "Mythic" },
		itemPrefix = "Cart", -- catalog ids Cart2 to Cart7
		category = "Carts",
	},
}
