--!strict
-- Feeding (step 2.6d). Server: FeedService. Placeholders to tune.

return {
	FavouriteMult = 2, -- XP multiplier for a creature's favourite food
	LegendaryRarities = { Legendary = true, Mythic = true, Secret = true } :: { [string]: boolean },
	LegendaryToast = "Only Mythic, Legendary and Secret creatures can eat that.",
	-- A mutation from food earns at most this; luck drops earn in full.
	FoodMutationCap = 3,
	LearnToast = "%s learned %s and can turn %s!",
	GlowToast = "%s learned an empowered %s and can turn glowing %s!",
	ComboToast = "Combo found: %s!",
	Rate = 4, -- ThrowFood intents per second per player
	Burst = 6,
	MaxHeld = 100, -- most of one food a player can hold
	ThrowSpeed = 70, -- studs/s the food leaves the hand
	Gravity = 120, -- studs/s^2, the food's arc
	MaxFlightSeconds = 3, -- then it is gone
	BodyHeight = 2, -- studs above the ground point at level 1, for hit tests
	HitRadius = 4, -- studs from a level-1 creature's centre that counts as a hit; grows with it
	StepSeconds = 1 / 30, -- server flight step
	MaxInFlight = 12, -- per player; extra throws are dropped
	HandOffset = Vector3.new(0, 1.5, 0), -- from the root part, flight start
	EatEffect = "Eat", -- Fx kind; the client plays the creature's Eat clip
	EatAttribute = "EatingAt", -- on the creature model, server time of the last bite

	-- The Food tool (step 2.6c). One Tool per food the player holds, in the
	-- Backpack; the server keeps its Count attribute equal to the held amount.
	ToolFoodAttribute = "FoodId",
	ToolCountAttribute = "Count",
	-- Food meshes (2.6a), in ReplicatedStorage. Foods not listed are a coloured
	-- ball until they have one. HandleColors also colours trails and splats.
	ModelFolder = "FoodModels",
	Models = {
		Taco = "Taco",
		LuckyTaco = "Taco",
		BreadCrumb = "BreadCrumb",
		IceCream = "IceCream",
		HotSauce = "HotSauce",
		GoldenBurger = "GoldenBurger",
		Banana = "Banana",
		Noodles = "Noodles",
		Sushi = "Sushi",
		Pizza = "Pizza",
		EnergySoda = "EnergySoda",
		DragonFruit = "DragonFruit",
		StarCandy = "StarCandy",
		MoonCheese = "MoonCheese",
		NebulaSmoothie = "NebulaSmoothie",
		BlackHoleDonut = "BlackHoleDonut",
	} :: { [string]: string },
	SpinPerSecond = 9, -- radians, food in the air
	HandleSize = Vector3.new(0.9, 0.9, 0.9),
	HandleColors = {
		BreadCrumb = Color3.fromRGB(222, 184, 120),
		Taco = Color3.fromRGB(240, 200, 80),
		LuckyTaco = Color3.fromRGB(110, 230, 90),
		IceCream = Color3.fromRGB(255, 190, 220),
		HotSauce = Color3.fromRGB(220, 50, 40),
		GoldenBurger = Color3.fromRGB(255, 205, 60),
	} :: { [string]: Color3 },
	DefaultHandleColor = Color3.fromRGB(230, 230, 230),

	-- The creature's wobble as it eats (8.2a).
	Pulse = { Seconds = 0.45, Waves = 1.5, Size = 0.12 },
	-- Food in the air (8.2b, client): a trail, and a splat where it misses.
	Trail = { Seconds = 0.25, Transparency = 0.4 },
	Splat = { Size = 2.4, Thickness = 0.08, Seconds = 2.5, Pool = 12 },
	-- The touch Throw button (4.2d): aims at the middle of the screen.
	ThrowButton = {
		Position = UDim2.new(1, -250, 1, -240), -- above the Sprint button
		Scale = 0.16,
	},

	-- Client throw input.
	ThrowCooldown = 0.25, -- seconds between client throws (the server rate limit still rules)
	AimRange = 400, -- studs; a ray this far finds the point the player aims at
	-- Meals: the timed passive in Config.Foods[...].meal (Math/Meal).
	Meal = {
		TickSeconds = 1, -- how often the server runs meals down
		MaxStacks = 3, -- the same food adds time up to this many times its own
		FavouriteMult = 1.5, -- effect of a creature's favourite food
		FoodAttribute = "MealFood", -- on the creature model
		EndsAtAttribute = "MealEndsAt", -- on the creature model, server time
		Text = "%s %d:%02d",
		UselessToast = "It is fully grown: that food won't help it now.",
	},

	-- The shop's Food tab: every Config.Foods row with a cost, sold for Cash.
	Shop = {
		ShowTab = false, -- true adds a Food tab to the main Shop
		InMenu = true, -- the Snack Shop in the menu, until the island sells food
		TabName = "Food",
		TabIndex = 2,
		-- Amounts a card sells. Price = cost x count x mult (below 1 = a discount).
		Packs = {
			{ count = 1, mult = 1 },
			{ count = 5, mult = 1 },
			{ count = 25, mult = 1 },
			{ count = 50, mult = 1 },
		},
		ButtonGap = 4, -- px between a card's pack buttons
		Rate = 4, -- BuyFood intents per second per player
		Burst = 6,
	},
	DebugGiveCount = 20, -- Studio-only GiveFood command
}
