--!strict
-- The Sky Islands world (steps W2, W3): the tags MapService reads, how many
-- sockets and generator points to expect, and where assets/world/
-- studio_setup.luau puts each world-kit piece.
--
-- One arena is one ridge (RidgeId), numbered 1..n in the order of
-- ArenaBearingsDegrees. Bearings are yaw angles seen from the
-- hub: 0 is -Z, 90 is -X. A piece's front is its LookVector.

export type Prop = { piece: string, position: Vector3, yawDegrees: number }

local function prop(piece: string, x: number, y: number, z: number, yaw: number?): Prop
	return { piece = piece, position = Vector3.new(x, y, z), yawDegrees = yaw or 0 }
end

return {
	-- Tags and attributes.
	PlotSocketTag = "PlotSocket",
	GeneratorPointTag = "GeneratorSpawnPoint",
	RidgeIdAttribute = "RidgeId",

	-- Arenas: six of 8 plots, in a ring round the hub and the waterpark
	-- (assets/world/spread_arenas.luau put them there). The first three keep their
	-- old numbers, so the order round the ring is 1, 4, 2, 5, 3, 6.
	ArenaBearingsDegrees = { 0, 120, 240, 60, 180, 300 },
	ArenaCentre = Vector3.new(0, 0, 326), -- the ring's middle; bearings are seen from here
	ArenaDistance = 1850, -- from there to an arena's centre
	-- Studs above the hub, in the order of ArenaBearingsDegrees. Applied by
	-- assets/world/scenery_setup.luau.
	ArenaHeights = { 35, -35, 15, -21, 25, 43 },
	PlotsPerArena = 8,
	-- Size of each arena's island and floor (the hub keeps HubIslandScale).
	ArenaScale = 1.5,
	-- Size of each arena's bubble generator, in step with the island.
	GeneratorScale = 1.5,
	-- Arena centre to plot centre. The walkable floor ends ~705 out (disc 630,
	-- rim strips to ~705), so 615 leaves the plots' far corners ~40 studs from
	-- the ledge. The ring road is derived from this in paths_setup. Plots keep
	-- this radius but slide along the ring to clear the edge ponds
	-- (assets/world/arrange_plots.luau).
	PlotRadius = 615,
	PlotPondClearance = 20, -- studs kept between a plot and a pond's planting
	PlotMinGap = 30, -- studs between neighbouring plots
	PlotMaxShiftDegrees = 16, -- how far a plot may slide from its even spot
	PlotHeight = 0.1,
	SocketSize = Vector3.new(108, 1, 108), -- Config.Plot.Scale x the 60 stud template
	GeneratorPointsPerArena = 1, -- the fixed generator, at the arena's centre
	GeneratorPointHeight = 0.3,
	GeneratorPointSize = Vector3.new(4, 0.2, 4),
	MarkerTransparency = 1, -- sockets and generator points

	-- Player bases (ServerStorage.BaseTemplate) on the sockets.
	BasePivotHeight = 0.5, -- the template's floor is 0.5 above its pivot
	ServerFullMessage = "This server has no free plot. Please join another.",

	-- Hub. HubScale widens the island and spreads everything placed around it
	-- (positions below are before scaling).
	HubScale = 1.8,
	HubSpawnPosition = Vector3.new(0, 0.5, -45), -- the SpawnLocation's centre
	HubProps = {
		prop("Treadmill_Slow", 66, 0, -20),
		prop("Treadmill_Fast", 66, 0, 0),
		prop("Treadmill_Turbo", 66, 0, 20),
		prop("SpinStage", 0, 0, 72),
		prop("Flag_Red", -16, 0, 42),
		prop("Flag_Blue", 16, 0, 42),
		prop("Crystal_Pink", -78, 0, -42),
		prop("Crystal_Cyan", -84, 0, -22),
	} :: { Prop },
	LaunchPadRadius = 103, -- one pad on the hub edge facing each arena

	LaunchPadSink = 0.8, -- studs into the ground, so it can be walked onto

	-- A smaller launch pad inside every player base, against the +X side where
	-- nobody walks into it by accident. Offset is in studs from the base's pivot;
	-- its front gate is -Z. Config.Plot.Roam keeps creatures clear of it.
	BasePadScale = 0.65,
	BasePadOffset = Vector3.new(33, 1.2, 8), -- Y puts it on top of the floor tiles
	BasePadReferenceScale = 1.5, -- the Plot.Scale BasePadOffset's X and Z were set for
	PadTemplateName = "LaunchPadTemplate", -- in ServerStorage

	-- Where a Secret creature can appear: an invisible marker in the middle of
	-- each secondary island (Config.Scenery floaters marked secondary). Huge
	-- creatures go here; LairSize is the clear space meant for one.
	SecretLairTag = "SecretLair",
	LairIdAttribute = "LairId",
	LairSize = Vector3.new(120, 1, 120),

	-- Floating decoration between the islands.
	SkyProps = {
		prop("Cloud_A", 190, 25, -160),
		prop("Cloud_B", -210, -30, -120),
		prop("Cloud_C", 40, -55, 230),
		prop("Cloud_D", -170, 45, 190),
		prop("Cloud_A", 330, -60, 40),
		prop("Cloud_C", -340, 10, 20),
		prop("FloatRock_A", 150, -20, -130),
		prop("FloatRock_B", -160, 5, -60),
		prop("FloatRock_C", -130, 30, 120),
		prop("FloatRock_A", 120, -45, 170),
	} :: { Prop },

	-- Void below. The swirl sits under each arena; the cloud sea tiles cover
	-- a disc around the hub.
	VoidSwirlHeight = -310,
	CloudSeaHeight = -235,
	CloudSeaSpacing = 430,
	CloudSeaRadius = 1600,

	-- The camera is kept this many studs above the island floors, which it would
	-- otherwise pass through (they are invisible). Client only.
	CameraFloorMargin = 0.6,
	CameraFloorNormal = 0.7, -- a surface this level (its normal's Y) is a floor
	CameraMinFlatDistance = 0.5, -- studs; closer than this the lifted camera can't aim
	FloorModelName = "Ground", -- built by assets/world/scenery_setup.luau

	-- Brick paths, plaza and ponds in each arena (assets/world/paths_setup.luau).
	-- Studs. The meshes are assets/world/paths/PathKit.fbx.
	Paths = {
		KitName = "PathKitHD", -- in ServerStorage, from assets/world/paths/PathKitHD.fbx
		Width = 22,
		Rows = 4, -- bricks across
		BrickLength = 5,
		BrickHeight = 1.4,
		BrickTop = 0.55, -- above the ground
		Gap = 0.35,
		GateGap = 2, -- between the plots' front edge and the road
		PlazaInner = 40, -- under the generator
		PlazaOuter = 92,
		StarLength = 46,
		StarWidth = 13,
		EdgeSpacing = 6, -- between leaf nodes along each side
		BloomChance = 0.3, -- of a leaf node also carrying flowers
		Seed = 7,
		BedColor = Color3.fromRGB(92, 76, 62),
		Section = 48, -- studs of path per pattern: random, checker, chevron, bands, diamond or a star medallion
		MedallionRay = 11,
		GapGrass = 0.3, -- share of bricks with a tuft growing in a corner gap
		KerbWidth = 1.8, -- border trim along every edge
		KerbHeight = 1.5,
		KerbRise = 0.9, -- above the bricks
		KerbLength = 6,
		KerbLogChance = 0.08, -- of a trim piece being a log
		KerbRockChance = 0.06,
		KerbColors = {
			Color3.fromRGB(150, 146, 140),
			Color3.fromRGB(176, 170, 160),
			Color3.fromRGB(122, 118, 116),
			Color3.fromRGB(168, 144, 112),
		},
		Raise = 0.7, -- how far design bricks stand above the rest
		-- Path patterns picked per Section. Plain bricks only: medallions,
		-- motifs, neon arrows and raised patterns were removed on request.
		-- The builder also knows: Checker, Chevron, Bands, Diamond, Rainbow,
		-- Medallion, Motif, Neon.
		Styles = { "Mixed" },
		-- Kit pieces players walk through; every other path piece is solid.
		WalkThrough = {
			GrassTuft = true,
			LeafClump = true,
			FlowerPetals = true,
			FlowerHeart = true,
			LilyPad = true,
		} :: { [string]: boolean },
		-- Bright colours for the patterns and medallions (the plain bricks keep BrickColors).
		DesignColors = {
			Color3.fromRGB(255, 70, 90),
			Color3.fromRGB(255, 140, 30),
			Color3.fromRGB(255, 205, 30),
			Color3.fromRGB(110, 210, 50),
			Color3.fromRGB(30, 200, 170),
			Color3.fromRGB(40, 160, 255),
			Color3.fromRGB(150, 90, 255),
			Color3.fromRGB(255, 80, 190),
			Color3.fromRGB(250, 250, 240),
		},
		Rainbow = {
			Color3.fromRGB(235, 50, 60),
			Color3.fromRGB(255, 130, 30),
			Color3.fromRGB(255, 210, 40),
			Color3.fromRGB(80, 200, 70),
			Color3.fromRGB(40, 150, 255),
			Color3.fromRGB(110, 80, 230),
			Color3.fromRGB(220, 80, 200),
		},
		NeonColors = {
			Color3.fromRGB(40, 220, 255),
			Color3.fromRGB(255, 210, 40),
			Color3.fromRGB(255, 90, 190),
		},
		StepStones = 6, -- leading away from each bridge end
		BrickMaterial = Enum.Material.Sandstone,
		-- Deep colours: pale ones wash out to white in the daylight.
		BrickColors = {
			Color3.fromRGB(196, 92, 72), -- terracotta
			Color3.fromRGB(214, 128, 52), -- orange
			Color3.fromRGB(204, 164, 58), -- gold
			Color3.fromRGB(110, 154, 72), -- moss
			Color3.fromRGB(52, 148, 140), -- teal
			Color3.fromRGB(70, 122, 180), -- blue
			Color3.fromRGB(128, 98, 170), -- violet
			Color3.fromRGB(188, 86, 128), -- rose
			Color3.fromRGB(176, 144, 112), -- tan
			Color3.fromRGB(130, 134, 148), -- slate
		},
		StarColor = Color3.fromRGB(255, 196, 70),
		LeafColors = {
			Color3.fromRGB(74, 160, 46),
			Color3.fromRGB(108, 188, 52),
			Color3.fromRGB(52, 134, 58),
		},
		FlowerColors = {
			Color3.fromRGB(255, 252, 244),
			Color3.fromRGB(255, 130, 190),
			Color3.fromRGB(178, 120, 255),
			Color3.fromRGB(255, 214, 40),
		},
	},

	-- Bridge and planting for each arena's edge ponds (Config.Scenery.Pool).
	Ponds = {
		LilyPads = 16,
		Plants = 48, -- leaf nodes, mushrooms and logs round the bank
		BridgeWidth = 15,
		BridgeOverhang = 9, -- past the water at each end
		BridgeRise = 7,
		Planks = 34,
		WoodColor = Color3.fromRGB(150, 98, 58),
		PaintColor = Color3.fromRGB(104, 182, 164),
		RopeColor = Color3.fromRGB(226, 198, 140),

		PebbleColor = Color3.fromRGB(150, 146, 140),
		Pebbles = 26, -- on the bed, seen through the water

		-- Fish, moved by the client (PondController). Times in seconds.
		Fish = {
			Tag = "PondFish",
			CentreAttribute = "PondCentre", -- at swimming height
			RadiusAttribute = "PondRadius",
			SurfaceAttribute = "PondSurface", -- height of the water
			TemplateName = "Fish", -- in ServerStorage, from assets/world/paths/Fish.fbx
			PerPond = 9,
			Length = Vector2.new(4.5, 7),
			Colors = {
				Color3.fromRGB(240, 92, 20),
				Color3.fromRGB(226, 222, 212),
				Color3.fromRGB(236, 170, 16),
				Color3.fromRGB(206, 36, 28),
			},
			Orbit = Vector2.new(0.2, 0.65), -- of the pond radius
			Speed = Vector2.new(4, 8), -- studs per second
			Wag = 0.22, -- radians
			WagRate = 9,
			JumpEvery = Vector2.new(7, 18),
			JumpSeconds = 1,
			JumpHeight = 6,
			UpdateRange = 450, -- studs from the camera
		},

		Splash = {
			Texture = "rbxasset://textures/particles/smoke_main.dds",
			Color = Color3.fromRGB(235, 252, 255),
			Pool = 8, -- splashes that can show at once
			Drops = 24,
			DropSize = 0.8,
			DropSpeed = Vector2.new(9, 17),
			DropLifetime = 0.6,
			Gravity = 45,
			RingSize = 9,
			RingLifetime = 0.9,
		},
	},

	-- World-kit mesh colours, by the "<Piece>_<Colour>" suffix.
	KitColors = {
		Grass = Color3.fromRGB(112, 222, 72),
		Soil = Color3.fromRGB(232, 136, 72),
		Rock = Color3.fromRGB(158, 112, 214),
		RockDark = Color3.fromRGB(118, 82, 180),
		Path = Color3.fromRGB(255, 232, 168),
		White = Color3.fromRGB(255, 252, 244),
		Pink = Color3.fromRGB(255, 105, 170),
		Red = Color3.fromRGB(255, 74, 88),
		Orange = Color3.fromRGB(255, 152, 48),
		Yellow = Color3.fromRGB(255, 214, 40),
		Lime = Color3.fromRGB(168, 232, 52),
		Cyan = Color3.fromRGB(60, 214, 240),
		Blue = Color3.fromRGB(64, 140, 255),
		Purple = Color3.fromRGB(170, 92, 255),
		Dark = Color3.fromRGB(66, 58, 92),
		Cloud = Color3.fromRGB(248, 250, 255),
		CloudPink = Color3.fromRGB(255, 222, 240),
	},
}
