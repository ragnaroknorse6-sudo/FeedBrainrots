--!strict
-- Rarity tiers (design doc 2.1, glows from 8.2c). Spawn weights are the
-- conveyor chances in percent and sum to 100. Prices and incomes are the
-- ranges every creature of that rarity must fall in.

local Types = require(script.Parent.Parent.Types)

local Rarities: { [Types.RarityId]: Types.RarityDef } = {
	Common = {
		order = 1,
		displayName = "Common",
		spawnWeight = 55,
		color = Color3.fromRGB(190, 190, 190),
		glow = "None",
		buyable = true,
		priceRange = { min = 50, max = 500 },
		incomeRange = { min = 1, max = 5 },
	},
	Uncommon = {
		order = 2,
		displayName = "Uncommon",
		spawnWeight = 25,
		color = Color3.fromRGB(90, 210, 90),
		glow = "None",
		buyable = true,
		priceRange = { min = 1_000, max = 10_000 },
		incomeRange = { min = 15, max = 60 },
	},
	Rare = {
		order = 3,
		displayName = "Rare",
		spawnWeight = 12,
		color = Color3.fromRGB(60, 150, 255),
		glow = "None",
		buyable = true,
		priceRange = { min = 25_000, max = 150_000 },
		incomeRange = { min = 200, max = 800 },
	},
	Epic = {
		order = 4,
		displayName = "Epic",
		spawnWeight = 6,
		color = Color3.fromRGB(170, 80, 255),
		glow = "Solid",
		glowColor = Color3.fromRGB(170, 80, 255),
		buyable = true,
		priceRange = { min = 500_000, max = 3_000_000 },
		incomeRange = { min = 3_000, max = 12_000 },
	},
	Legendary = {
		order = 5,
		displayName = "Legendary",
		spawnWeight = 1.8,
		color = Color3.fromRGB(255, 200, 40),
		glow = "Solid",
		glowColor = Color3.fromRGB(255, 200, 40),
		buyable = true,
		priceRange = { min = 10_000_000, max = 80_000_000 },
		incomeRange = { min = 50_000, max = 200_000 },
	},
	Mythic = {
		order = 6,
		displayName = "Mythic",
		spawnWeight = 0.19,
		color = Color3.fromRGB(255, 50, 60),
		glow = "Solid",
		glowColor = Color3.fromRGB(255, 50, 60),
		buyable = true,
		priceRange = { min = 300_000_000, max = 2_000_000_000 },
		incomeRange = { min = 1_000_000, max = 5_000_000 },
	},
	Secret = {
		order = 7,
		displayName = "Secret",
		spawnWeight = 0.01,
		color = Color3.fromRGB(255, 255, 255), -- UI cycles rainbow colours
		glow = "Rainbow",
		buyable = false, -- "Not sold"; mainly unlocked by food combos (2.12)
		incomeRange = { min = 20_000_000, max = 100_000_000 },
	},
}

return Rarities
