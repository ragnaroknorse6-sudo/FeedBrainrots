--!strict
-- Boss Brainrot (step 3.5). Started by the BossBrainrot server event
-- (Config.Events). A giant creature lands on the hub; everyone throws food at
-- it; each hit fills its hunger bar by the food's XP. Full bar = defeated, and
-- every player who hit it is rewarded by share. If the event ends first it
-- leaves and nobody is rewarded. Server: BossService. Client: BossController.
-- Placeholder numbers to tune; ModelId 0 = a placeholder burger of parts.

return {
	ModelName = "BossBrainrot", -- the model in the world
	EventId = "BossBrainrot",
	HungerPerPlayer = 1_000_000, -- design: 1M x players in the server at spawn
	XpMult = 1, -- hunger per food XP

	ModelId = 0, -- 3.5a model (giant hamburger with legs) not made yet
	HubPath = { "World", "Hub", "Ground", "Disc" }, -- the part it lands on
	SpawnOffset = Vector3.new(0, 0, -60), -- from the hub part's centre (clear of the stage)
	Size = 24, -- studs across the placeholder
	HitRadius = 14, -- studs: a food segment this close to its centre hits
	BunColor = Color3.fromRGB(230, 160, 70),
	PattyColor = Color3.fromRGB(110, 60, 30),
	LettuceColor = Color3.fromRGB(90, 200, 70),

	-- Rewards (3.5c).
	CashPerHunger = 0.5, -- cash per point of hunger a player filled
	MinShare = 0.01, -- below this share of the bar: no food pack
	FoodPack = { Taco = 5, GoldenBurger = 1 } :: { [string]: number },
	ExclusiveChance = 0.02, -- each of the top ExclusiveTop rolls this
	ExclusiveTop = 3,
	ExclusiveCreatureId = "", -- placeholder: no Boss creature in Config.Creatures yet
	ExclusiveRarity = "Legendary", -- until then the roll gives a random one of these

	-- BossState to every client.
	StateSeconds = 0.5,
	TopCount = 5,

	-- Client HUD (3.5d).
	Hud = {
		Top = 68, -- px, under the goal pill
		PhoneScale = 0.75,
		TitleColor = Color3.fromRGB(245, 250, 255),
		Size = UDim2.fromOffset(420, 30),
		BackColor = Color3.fromRGB(84, 52, 139),
		FillColor = Color3.fromRGB(255, 184, 120),
		TextColor = Color3.fromRGB(255, 255, 255),
		Title = "Boss Brainrot hunger %s / %s",
		ListRowHeight = 20,
		ListWidth = 220,
		DisplayOrder = 6,
		TweenSeconds = 0.3,
	},

	DebugFillShare = 0.25, -- the debug panel's "Feed boss" button fills this share
}
