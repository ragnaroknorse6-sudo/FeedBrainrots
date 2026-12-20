--!strict
-- The 15 starter creatures (design doc 2.1). Each price and baseIncome sits
-- inside its rarity's range in Config.Rarities. modelName is the model in
-- ServerStorage.Creatures (saved as assets/creatures/<modelName>.rbxm,
-- made in step 2.2); creatures without one use a placeholder block.
-- Animation ids are added in 2.2g.

local Types = require(script.Parent.Parent.Types)

type CreatureDef = Types.CreatureDef

local Creatures: { [string]: CreatureDef } = {
	-- Common (50 to 500, income 1 to 5)
	SneakeroToastini = {
		id = "SneakeroToastini",
		displayName = "Sneakero Toastini",
		rarity = "Common",
		price = 50,
		baseIncome = 1,
		modelName = "SneakeroToastini",
		favouriteFood = "BreadCrumb",
		bubbleSkin = "Sunset", -- Config.BubbleSkins, picked by theme
		colours = {
			Body_Crust = { color = Color3.fromRGB(115, 56, 15) },
			Body_Face = { color = Color3.fromRGB(250, 184, 82) },
			Eye = { color = Color3.fromRGB(247, 247, 247) },
			Shine = { color = Color3.fromRGB(247, 247, 247) },
			Sole = { color = Color3.fromRGB(247, 247, 247) },
			Lace = { color = Color3.fromRGB(247, 247, 247) },
			Pupil = { color = Color3.fromRGB(5, 5, 8) },
			Cheek = { color = Color3.fromRGB(255, 115, 140) },
			Mouth = { color = Color3.fromRGB(64, 15, 10) },
			Arm = { color = Color3.fromRGB(250, 184, 82) },
			Hand = { color = Color3.fromRGB(250, 184, 82) },
			Leg = { color = Color3.fromRGB(250, 184, 82) },
			Shoe = { color = Color3.fromRGB(217, 13, 13) },
		},
	},
	MuggloSippito = {
		id = "MuggloSippito",
		displayName = "Mugglo Sippito",
		rarity = "Common",
		price = 200,
		baseIncome = 3,
		modelName = "MuggloSippito",
		favouriteFood = "Taco",
		bubbleSkin = "Cola", -- Config.BubbleSkins, picked by theme
	},
	SockitoStinko = {
		id = "SockitoStinko",
		displayName = "Sockito Stinko",
		rarity = "Common",
		price = 500,
		baseIncome = 5,
		modelName = "SockitoStinko",
		favouriteFood = "BreadCrumb",
		bubbleSkin = "Lime", -- Config.BubbleSkins, picked by theme
	},

	-- Uncommon (1K to 10K, income 15 to 60)
	BananitoBallerino = {
		id = "BananitoBallerino",
		displayName = "Bananito Ballerino",
		rarity = "Uncommon",
		price = 1_000,
		baseIncome = 15,
		modelName = "BananitoBallerino",
		favouriteFood = "Taco",
		bubbleSkin = "Lemon", -- Config.BubbleSkins, picked by theme
	},
	CactoniHuggini = {
		id = "CactoniHuggini",
		displayName = "Cactoni Huggini",
		rarity = "Uncommon",
		price = 4_000,
		baseIncome = 30,
		modelName = "CactoniHuggini",
		favouriteFood = "IceCream",
		bubbleSkin = "Lime", -- Config.BubbleSkins, picked by theme
	},
	LampadinoFlickero = {
		id = "LampadinoFlickero",
		displayName = "Lampadino Flickero",
		rarity = "Uncommon",
		price = 10_000,
		baseIncome = 60,
		modelName = "LampadinoFlickero",
		favouriteFood = "Taco",
		bubbleSkin = "Ocean", -- Config.BubbleSkins, picked by theme
	},

	-- Rare (25K to 150K, income 200 to 800)
	FridgerinoGrumpo = {
		id = "FridgerinoGrumpo",
		displayName = "Fridgerino Grumpo",
		rarity = "Rare",
		price = 25_000,
		baseIncome = 200,
		modelName = "FridgerinoGrumpo",
		favouriteFood = "IceCream",
		bubbleSkin = "Ice", -- Config.BubbleSkins, picked by theme
	},
	WasherinoSpinnolo = {
		id = "WasherinoSpinnolo",
		displayName = "Washerino Spinnolo",
		rarity = "Rare",
		price = 150_000,
		baseIncome = 800,
		modelName = "WasherinoSpinnolo",
		favouriteFood = "HotSauce",
		bubbleSkin = "Ocean", -- Config.BubbleSkins, picked by theme
	},

	-- Epic (500K to 3M, income 3K to 12K)
	CapybaraTurbina = {
		id = "CapybaraTurbina",
		displayName = "Capybara Turbina",
		rarity = "Epic",
		price = 500_000,
		baseIncome = 3_000,
		modelName = "CapybaraTurbina",
		favouriteFood = "HotSauce",
		bubbleSkin = "Lemon", -- Config.BubbleSkins, picked by theme
	},
	PinguinoTrombonino = {
		id = "PinguinoTrombonino",
		displayName = "Pinguino Trombonino",
		rarity = "Epic",
		price = 3_000_000,
		baseIncome = 12_000,
		modelName = "PinguinoTrombonino",
		favouriteFood = "IceCream",
		bubbleSkin = "Ice", -- Config.BubbleSkins, picked by theme
	},

	-- Legendary (10M to 80M, income 50K to 200K)
	SharkoPizzeria = {
		id = "SharkoPizzeria",
		displayName = "Sharko Pizzeria",
		rarity = "Legendary",
		price = 10_000_000,
		baseIncome = 50_000,
		modelName = "SharkoPizzeria",
		favouriteFood = "HotSauce",
		bubbleSkin = "Cola", -- Config.BubbleSkins, picked by theme
	},
	VolcanitoBubbolo = {
		id = "VolcanitoBubbolo",
		displayName = "Volcanito Bubbolo",
		rarity = "Legendary",
		price = 80_000_000,
		baseIncome = 200_000,
		modelName = "VolcanitoBubbolo",
		favouriteFood = "GoldenBurger",
		bubbleSkin = "Berry", -- Config.BubbleSkins, picked by theme
	},

	-- Mythic (300M to 2B, income 1M to 5M)
	CosmoSpaghettini = {
		id = "CosmoSpaghettini",
		displayName = "Cosmo Spaghettini",
		rarity = "Mythic",
		price = 300_000_000,
		baseIncome = 1_000_000,
		modelName = "CosmoSpaghettini",
		favouriteFood = "GoldenBurger",
		bubbleSkin = "Berry", -- Config.BubbleSkins, picked by theme
	},
	GalactoMozzarello = {
		id = "GalactoMozzarello",
		displayName = "Galacto Mozzarello",
		rarity = "Mythic",
		price = 2_000_000_000,
		baseIncome = 5_000_000,
		modelName = "GalactoMozzarello",
		favouriteFood = "GoldenBurger",
		bubbleSkin = "Ice", -- Config.BubbleSkins, picked by theme
	},

	-- Secret (not sold, income 20M+; unlocked by a food combo in 2.12)
	CroissantinoReale = {
		id = "CroissantinoReale",
		displayName = "Croissantino Reale",
		rarity = "Secret",
		baseIncome = 20_000_000,
		modelName = "CroissantinoReale",
		favouriteFood = "GoldenBurger",
		bubbleSkin = "Sunset", -- Config.BubbleSkins, picked by theme
	},
}

return Creatures
