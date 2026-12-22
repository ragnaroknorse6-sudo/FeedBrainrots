--!strict
-- Feeding (step 2.6d). Server: FeedService. Placeholders to tune.

return {
	FavouriteMult = 2, -- XP multiplier for a creature's favourite food
	Rate = 4, -- ThrowFood intents per second per player
	Burst = 6,
	MaxHeld = 99, -- most of one food a player can hold
	ThrowSpeed = 70, -- studs/s the food leaves the hand
	Gravity = 120, -- studs/s^2, the food's arc
	MaxFlightSeconds = 3, -- then it is gone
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
	-- PLACEHOLDER hand models until the food meshes (2.6a, [FG]) have asset ids.
	HandleSize = Vector3.new(0.9, 0.9, 0.9),
	HandleColors = {
		BreadCrumb = Color3.fromRGB(222, 184, 120),
		Taco = Color3.fromRGB(240, 200, 80),
		IceCream = Color3.fromRGB(255, 190, 220),
		HotSauce = Color3.fromRGB(220, 50, 40),
		GoldenBurger = Color3.fromRGB(255, 205, 60),
	} :: { [string]: Color3 },
	DefaultHandleColor = Color3.fromRGB(230, 230, 230),

	-- Client throw input.
	ThrowCooldown = 0.25, -- seconds between client throws (the server rate limit still rules)
	AimRange = 400, -- studs; a ray this far finds the point the player aims at
	Hud = {
		Bottom = 150, -- px above the screen bottom
		Size = UDim2.fromOffset(260, 36),
		TextSize = 22,
		TextColor = Color3.fromRGB(255, 244, 214),
		StrokeColor = Color3.fromRGB(60, 40, 20),
	},
	-- The shop's Food tab: every Config.Foods row with a cost, sold for Cash.
	Shop = {
		TabName = "Food",
		TabIndex = 2,
		Counts = { 1, 10 }, -- amounts a card sells
		Rate = 4, -- BuyFood intents per second per player
		Burst = 6,
	},
	DebugGiveCount = 20, -- Studio-only GiveFood command
}
