--!strict
-- Capsules kept at the base, and eggs hatched in incubators. Server:
-- HatchService. Client: ItemController, CapsuleController.
--
-- A delivered capsule is NOT opened: it joins the player's capsule bag. They
-- equip it (it appears in their hand), walk to an empty incubator and use it:
-- the capsule opens and an egg of the creature's rarity is set inside. When the
-- timer ends, using the incubator hatches the creature.

return {
	MaxCapsules = 20, -- the bag; a full bag refuses delivery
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

	-- Capsule bag bar (client).
	SlotSize = 54,
	SlotGap = 6,
	SlotColor = Color3.fromRGB(60, 40, 90),
	SlotEquippedColor = Color3.fromRGB(255, 210, 80),
	BarBottom = 150, -- pixels above the bottom edge (clear of the weapon charge and jetpack fuel bars)
	Corner = UDim.new(0, 10),
}
