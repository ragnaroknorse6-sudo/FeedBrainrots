--!strict
-- Capsules kept at the base, and eggs hatched in incubators. Server:
-- HatchService. Client: ItemController, CapsuleController.
--
-- A delivered capsule is NOT opened: it joins the player's capsule bag. They
-- equip it (it appears in their hand), walk to an empty incubator and use it:
-- the capsule opens and an egg of the creature's rarity is set inside. When the
-- timer ends, using the incubator hatches the creature.

return {
	MaxCapsules = 30, -- the bag; a full bag refuses delivery. At least one full cart
	ActionRate = 6, -- ItemAction messages per second
	ActionBurst = 8,

	-- Seconds an egg takes to hatch, by rarity.
	HatchSeconds = {
		Common = 30,
		Uncommon = 90,
		Rare = 300,
		Epic = 900,
		Legendary = 1800,
		Mythic = 3600,
		Secret = 7200,
	},

	PopHurrySeconds = 10, -- each bubble the player pops takes this off all their eggs

	-- Incubators stand in one line along the left wall, from the back towards the
	-- gate; a bought one (Config.Upgrades.Incubators) joins the end. Offsets are
	-- from the plot's pivot, in template studs (they scale with the plot).
	-- Creatures roam beside the line (Config.Plot.Roam MinX).
	IncubatorRows = {
		{ first = Vector3.new(-25, 0, 18), step = Vector3.new(0, 0, -7), count = 6 },
	},
	IncubatorSize = Vector3.new(5, 1, 5), -- footprint of the use zone, template studs
	-- Each incubator is a clone of ServerStorage[CapsuleModelName] (the
	-- ContainmentCapsule import), pivot at its bottom centre. The egg sits
	-- inside the part named CapsuleGlassName (see-through walls).
	CapsuleModelName = "IncubatorCapsule",
	CapsuleGlassName = "Capsule_Glass",
	CapsuleScale = 0.85, -- times Config.Plot.Scale; the model is ~6.6 x 10.3 studs at 1
	PlatformColor = Color3.fromRGB(112, 186, 245), -- blue tile under the corner
	PlatformHeight = 0.3,
	PlatformMargin = 1.5, -- template studs around the incubators
	FloorPattern = "^Tiles_", -- the plot's floor tiles: incubators stand on their top (else the pad top)
	UseRadius = 14, -- studs from the root to an incubator it can use
	PromptDistance = 10,
	PromptHold = 0.4, -- seconds

	-- The next incubator to buy: a see-through one with its price over it.
	SaleTransparency = 0.7,
	SalePromptHold = 0.8, -- seconds; it spends cash
	SaleText = "Incubator %d\n$%s",
	SaleColor = Color3.fromRGB(120, 255, 140),
	SaleLabelSize = UDim2.fromScale(9, 3), -- studs
	SaleLabelHeight = 6, -- template studs above the floor
	SaleLabelDistance = 120,

	EggTag = "IncubatingEgg", -- CollectionService tag the client labels

	-- Egg (simple model; replace with a real one later).
	EggSize = Vector3.new(2.4, 3, 2.4),
	EggLift = 0.2, -- studs above the capsule glass floor
	EggSpotColor = Color3.fromRGB(255, 255, 255),
	LabelSize = UDim2.fromOffset(150, 34),
	LabelHeight = 4, -- studs above the incubator
	LabelDistance = 90,
	LabelRefreshSeconds = 0.25,
	ReadyText = "Ready!",

	-- Equipped capsule (character attributes, set by the server).
	HeldAttribute = "HeldCapsule", -- true while one is equipped
	HeldAuraAttribute = "HeldAura",
	HeldOffset = CFrame.new(1.4, -0.6, -1.2), -- from the root
	HeldScale = 0.45,

	-- The egg bag (client, ItemController): one button beside the item bar, and a
	-- window with a card for each kind of egg.
	Corner = UDim.new(0, 12),
	Bag = {
		Title = "Eggs %d/%d",
		CountText = "x%d",
		HoldText = "Hold",
		PutAwayText = "Put away",
		EmptyText = "No eggs yet. Pop bubbles and bring the capsules to your base!",
		DisplayOrder = 3,
		Gap = 12, -- px to the item bar
		ButtonSize = 58,
		ButtonEgg = 38, -- height of the egg on it
		Color = Color3.fromRGB(150, 72, 226),
		BorderColor = Color3.fromRGB(42, 21, 77),
		HeldColor = Color3.fromRGB(255, 210, 80), -- while an egg is in hand
		Size = UDim2.fromScale(0.42, 0.36),
		CardSize = UDim2.fromOffset(168, 208),
		CardGap = 14,
		EggSize = 84,
		EggY = 66,
		NameY = 116,
		NameSize = 20,
		CountSize = 26,
		ButtonHeight = 46,
		-- By glow (Config.Bubbles.Auras); the first is a capsule with none.
		Kinds = {
			{
				name = "Mystery Egg",
				accent = "Purple",
				color = Color3.fromRGB(214, 176, 255),
			},
			{
				aura = "GoldPulse",
				name = "Golden Egg",
				accent = "Orange",
				color = Color3.fromRGB(255, 226, 92),
			},
			{
				aura = "RainbowSwirl",
				name = "Rainbow Egg",
				accent = "Pink",
				color = Color3.fromRGB(96, 226, 255),
				second = Color3.fromRGB(255, 80, 200),
			},
		} :: { { aura: string?, name: string, accent: string, color: Color3, second: Color3? } },
		EggWidth = 0.78, -- of its height
		EggEdge = Color3.fromRGB(42, 21, 77),
		EggShade = 0.35, -- how far its far side goes to the edge colour
		SpotColor = Color3.fromRGB(255, 255, 255),
		SpotTransparency = 0.6,
		-- x, y and size are shares of the egg.
		Spots = {
			{ x = 0.28, y = 0.24, size = 0.15 },
			{ x = 0.76, y = 0.34, size = 0.1 },
			{ x = 0.7, y = 0.8, size = 0.14 },
			{ x = 0.24, y = 0.7, size = 0.09 },
		},
		MarkSize = 0.46,
	},
}
