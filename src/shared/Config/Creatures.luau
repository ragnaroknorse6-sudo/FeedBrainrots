--!strict
-- The 15 starter creatures (design doc 2.1), then the admin-only ones. Each price and baseIncome sits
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
		element = "Fire",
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
		modelName = "PagodaPanda",
		favouriteFood = "Taco",
		element = "Mind",
	},
	SockitoStinko = {
		id = "SockitoStinko",
		displayName = "Sockito Stinko",
		rarity = "Common",
		price = 500,
		baseIncome = 5,
		modelName = "CanoeGondolier",
		favouriteFood = "BreadCrumb",
		element = "Poison",
	},

	-- Uncommon (1K to 10K, income 15 to 60)
	BananitoBallerino = {
		id = "BananitoBallerino",
		displayName = "Bananito Ballerino",
		rarity = "Uncommon",
		price = 1_000,
		baseIncome = 15,
		modelName = "RhinoConductor",
		favouriteFood = "Taco",
		element = "Nature",
	},
	CactoniHuggini = {
		id = "CactoniHuggini",
		displayName = "Cactoni Huggini",
		rarity = "Uncommon",
		price = 4_000,
		baseIncome = 30,
		modelName = "QueenBee",
		favouriteFood = "IceCream",
		element = "Earth",
	},
	LampadinoFlickero = {
		id = "LampadinoFlickero",
		displayName = "Lampadino Flickero",
		rarity = "Uncommon",
		price = 10_000,
		baseIncome = 60,
		modelName = "LighthouseSeahorse",
		favouriteFood = "Taco",
		element = "Light",
	},

	-- Rare (25K to 150K, income 200 to 800)
	FridgerinoGrumpo = {
		id = "FridgerinoGrumpo",
		displayName = "Fridgerino Grumpo",
		rarity = "Rare",
		price = 25_000,
		baseIncome = 200,
		modelName = "BuffaloLocomotive",
		favouriteFood = "IceCream",
		element = "Ice",
	},
	WasherinoSpinnolo = {
		id = "WasherinoSpinnolo",
		displayName = "Washerino Spinnolo",
		rarity = "Rare",
		price = 150_000,
		baseIncome = 800,
		modelName = "CarouselHorse",
		favouriteFood = "HotSauce",
		element = "Wind",
	},

	-- Epic (500K to 3M, income 3K to 12K)
	CapybaraTurbina = {
		id = "CapybaraTurbina",
		displayName = "Capybara Turbina",
		rarity = "Epic",
		price = 500_000,
		baseIncome = 3_000,
		modelName = "StarButterfly",
		favouriteFood = "HotSauce",
		element = "Electric",
	},
	PinguinoTrombonino = {
		id = "PinguinoTrombonino",
		displayName = "Pinguino Trombonino",
		rarity = "Epic",
		price = 3_000_000,
		baseIncome = 12_000,
		modelName = "SunMoonKing",
		favouriteFood = "IceCream",
		element = "Sound",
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
		element = "Water",
	},
	VolcanitoBubbolo = {
		id = "VolcanitoBubbolo",
		displayName = "Volcanito Bubbolo",
		rarity = "Legendary",
		price = 80_000_000,
		baseIncome = 200_000,
		modelName = "VolcanitoBubbolo",
		favouriteFood = "GoldenBurger",
		element = "Magma",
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
		element = "Cosmic",
	},
	GalactoMozzarello = {
		id = "GalactoMozzarello",
		displayName = "Galacto Mozzarello",
		rarity = "Mythic",
		price = 2_000_000_000,
		baseIncome = 5_000_000,
		modelName = "GalactoMozzarello",
		favouriteFood = "GoldenBurger",
		element = "Shadow",
	},

	-- Secret (not sold, income 20M+; unlocked by a food combo in 2.12)
	CroissantinoReale = {
		id = "CroissantinoReale",
		displayName = "Croissantino Reale",
		rarity = "Secret",
		baseIncome = 20_000_000,
		modelName = "CroissantinoReale",
		favouriteFood = "GoldenBurger",
		element = "Metal",
	},

	-- Admin only: made, but not out in the game. Given from the admin panel. No
	-- price, so they can't be sold. To release one, take adminOnly off, give it a
	-- price and put it in a team (Config.Teams). PLACEHOLDER numbers; the last six
	-- also have placeholder rarities, elements and foods.
	LunarDrakino = {
		id = "LunarDrakino",
		displayName = "Lunar Drakino",
		rarity = "Legendary",
		baseIncome = 100_000,
		modelName = "LunarDrakino",
		favouriteFood = "GoldenBurger",
		element = "Cosmic",
		adminOnly = true,
	},
	Cometclaw = {
		id = "Cometclaw",
		displayName = "Cometclaw",
		rarity = "Common",
		baseIncome = 3,
		modelName = "Cometclaw",
		favouriteFood = "IceCream",
		element = "Ice",
		adminOnly = true,
	},
	OrreryForgemaster = {
		id = "OrreryForgemaster",
		displayName = "Orrery Forgemaster",
		rarity = "Rare",
		baseIncome = 500,
		modelName = "OrreryForgemaster",
		favouriteFood = "HotSauce",
		element = "Metal",
		adminOnly = true,
	},
	CathedralDragon = {
		id = "CathedralDragon",
		displayName = "Cathedral Dragon",
		rarity = "Legendary",
		baseIncome = 100_000,
		modelName = "CathedralDragon",
		favouriteFood = "GoldenBurger",
		element = "Light",
		adminOnly = true,
	},
	DemonBeast = {
		id = "DemonBeast",
		displayName = "Demon Beast",
		rarity = "Epic",
		baseIncome = 6_000,
		modelName = "DemonBeast",
		favouriteFood = "HotSauce",
		element = "Shadow",
		adminOnly = true,
		-- From the materials in DemonBeast.fbx.
		colours = {
			DemonBeast_Body = { color = Color3.fromRGB(37, 34, 42) },
			DemonBeast_Glow = {
				color = Color3.fromRGB(255, 178, 79),
				material = Enum.Material.Neon,
			},
			DemonBeast_Horns = { color = Color3.fromRGB(70, 66, 70) },
			DemonBeast_Wings = { color = Color3.fromRGB(29, 25, 32) },
		},
	},
	IPadKid = {
		id = "IPadKid",
		displayName = "iPad Kid",
		rarity = "Common",
		baseIncome = 3,
		modelName = "IPadKid",
		favouriteFood = "IceCream",
		element = "Electric",
		adminOnly = true,
	},
	PastelPlanet = {
		id = "PastelPlanet",
		displayName = "Pastel Planet",
		rarity = "Rare",
		baseIncome = 500,
		modelName = "PastelPlanet",
		favouriteFood = "IceCream",
		element = "Cosmic",
		adminOnly = true,
	},
	PizzaChef = {
		id = "PizzaChef",
		displayName = "Pizza Chef",
		rarity = "Uncommon",
		baseIncome = 30,
		modelName = "PizzaChef",
		favouriteFood = "Taco",
		element = "Fire",
		adminOnly = true,
	},
}

return Creatures
