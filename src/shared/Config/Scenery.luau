--!strict
-- The floating-island look (built in Studio by assets/world/scenery_setup.luau):
-- the imported islands, their waterfalls, light and haze. Only the base islands
-- collide; nothing here is read at run time. Bearings are yaw angles from the
-- hub, as in Config.World (0 is -Z); the flight lanes to the arenas are left
-- clear.

export type Floater = {
	island: string, -- "A" or "B"
	bearing: number,
	distance: number,
	height: number, -- of its grass
	scale: number,
	yaw: number,
	-- A big island players visit: full detail, a launch pad and a secret lair.
	secondary: boolean?,
}

local function secondary(entry: Floater): Floater
	entry.secondary = true
	return entry
end

local function floater(
	island: string,
	bearing: number,
	distance: number,
	height: number,
	scale: number,
	yaw: number
): Floater
	return {
		island = island,
		bearing = bearing,
		distance = distance,
		height = height,
		scale = scale,
		yaw = yaw,
	}
end

return {
	-- Models in ServerStorage.Islands, imported from assets/world/islands.
	TemplateFolder = "Islands",
	BaseIsland = "Main_World_Base_Island", -- under every arena and the hub
	FloaterIslands = { A = "Floating_Island_A", B = "Floating_Island_B" },
	-- The uploaded models, for re-inserting.
	AssetIds = {
		Main_World_Base_Island = "rbxassetid://126310082137313",
		Floating_Island_A = "rbxassetid://111821605180667",
		Floating_Island_B = "rbxassetid://119234325055954",
	},
	-- Written by assets/world/islands/build_islands.py.
	Layout = require(script.Parent.IslandLayout),
	HubIslandScale = 0.48,

	-- Islands A and B drifting between the arenas, then far off. These are their
	-- places before the map grew to six arenas; assets/world/spread_arenas.luau
	-- moved them on from here. Kinds, heights and sizes still hold.
	Floaters = {
		secondary(floater("A", 60, 1200, 120, 2.8, 20)),
		secondary(floater("B", 180, 1200, 90, 2.0, 140)),
		secondary(floater("A", 300, 1200, 170, 2.8, 260)),
		floater("B", 48, 420, -60, 0.3, 75),
		floater("A", 196, 470, 100, 0.3, 190),
		floater("B", 288, 390, 20, 0.28, 310),
		floater("A", 35, 1750, 330, 1.7, 100),
		floater("B", 88, 2100, 210, 1.9, 220),
		floater("A", 155, 1900, 300, 1.6, 330),
		floater("B", 215, 2200, 420, 1.8, 45),
		floater("A", 272, 1800, 190, 1.4, 170),
		floater("B", 333, 2050, 370, 1.7, 290),
		floater("A", 74, 625, -70, 0.43, 240),
		floater("B", 52, 604, 161, 0.22, 30),
		floater("A", 325, 405, 110, 0.34, 190),
		floater("B", 167, 345, 53, 0.21, 240),
		floater("A", 76, 762, 48, 0.43, 137),
		floater("B", 304, 528, 49, 0.22, 243),
		floater("A", 173, 650, 132, 0.41, 54),
		floater("B", 72, 439, 162, 0.24, 80),
		floater("A", 284, 711, -66, 0.44, 321),
		floater("B", 43, 776, 104, 0.21, 168),
		floater("A", 182, 390, 99, 0.27, 322),
		floater("B", 164, 468, -11, 0.28, 49),
		floater("A", 294, 1510, 13, 0.70, 250),
		floater("B", 271, 1621, 175, 0.54, 200),
		floater("A", 80, 1170, 220, 0.50, 358),
		floater("B", 316, 1468, 17, 0.41, 220),
		floater("A", 66, 1502, 89, 0.59, 6),
		floater("B", 162, 1317, 204, 0.48, 267),
		floater("A", 319, 1199, 24, 0.42, 4),
		floater("B", 308, 1494, 130, 0.50, 202),
		floater("A", 51, 1483, 109, 0.49, 147),
		floater("B", 282, 1321, 26, 0.48, 271),
		floater("A", 71, 1806, 266, 1.15, 357),
		floater("B", 141, 1934, 459, 1.05, 146),
		floater("A", 301, 1572, 266, 1.20, 205),
		floater("B", 360, 2439, 315, 1.17, 336),
		floater("A", 258, 2417, 220, 1.22, 232),
		floater("B", 304, 1976, 302, 1.21, 305),
		floater("A", 124, 2439, 188, 1.69, 28),
		floater("B", 354, 2082, 412, 0.95, 66),
		floater("A", 180, 2648, 249, 1.14, 32),
		floater("B", 38, 2410, 196, 0.98, 143),
		floater("A", 231, 2329, 247, 0.94, 283),
		floater("B", 126, 2077, 357, 0.82, 222),
		floater("A", 138, 2465, 142, 1.31, 193),
		floater("B", 250, 2170, 134, 1.04, 61),
	} :: { Floater },

	-- On each secondary island, and on every floater at or above MinScale (the
	-- big, mountain-like ones): a launch pad this far from the middle (a share
	-- of the island's radius), towards the hub.
	SecondaryPad = { Out = 0.55, Scale = 1, RayHeight = 400, MinScale = 0.9 },

	-- Collision under each base island: a flat disc, then strips out to the rim.
	Ground = { DiscRadius = 420, Thickness = 6, RimInset = 2 },
	Surfaces = { -- imported mesh name part -> how it behaves
		Solid = { "_FloatRock" }, -- can be stood on
		-- The same for the floating islands, which have no invisible floor:
		-- players can land on their tops and bump into their sides.
		Landable = { "_Grass", "_Dirt", "_Cliff", "_FloatRock" },
		Water = "_Water",
		-- "_Grass" and "_Dirt" are flat and would shadow themselves dark.
		NoShadow = {
			"_Leaves",
			"_Moss",
			"_Tufts",
			"_Vines",
			"_Water",
			"_Bushes",
			"_Dirt",
			"_Grass",
		},
	},
	-- The grass texture repeats visibly across so wide a top, so grass meshes
	-- use the engine's material instead. The dirt patches are too: their few,
	-- long triangles read as planks lying on the ground.
	Grass = {
		Parts = { "_Grass", "_Dirt", "_Lip", "_Tufts", "_Turf" },
		Color = Color3.fromRGB(96, 158, 52),
	},

	-- Floating islands this far from the hub lose their small meshes, pools and
	-- spray.
	FarDistance = 800,
	FarDropParts = { "_Tufts", "_Stones", "_Roots", "_Moss", "_Bushes" },

	-- World kit pieces the islands replace, and models in Workspace.World (and in
	-- each arena).
	RetiredModels = { "Sky", "Void_Swirl", "Hub_Base", "Arena_Base" },
	Fall = {
		Color = Color3.fromRGB(196, 228, 250),
		Gravity = 10, -- low, so the water glides down rather than rushes
		Bottom = -600, -- height the spray falls to, fading out into the sky
		FadeAt = 0.6, -- share of a drop's life at which it starts to fade
		Mouth = Vector2.new(2, 4), -- high and deep; as wide as the pool's spill
		-- The mouth is past the lip and under it, so no spray rises over the grass.
		Out = 7,
		Sink = 8,
		-- Drops leave the lip small, swell to Size, then spread to SpreadSize.
		TopSize = 4,
		Size = 14,
		SizeAt = 0.2, -- share of a drop's life at which it reaches Size
		SpreadSize = 36,
		Squash = 0.6, -- how much taller than wide
		TopTransparency = 0.6,
		Transparency = 0.45,
		Glow = 0.05, -- more than this and overlapping drops burn out to white
		Rate = 30,
		Speed = Vector2.new(3, 5), -- off the lip
		Spread = 10, -- degrees
		MinBulk = 0.5, -- limits on how far an island's scale resizes the spray
		MaxBulk = 1.3,
	},

	-- A pool at the head of every fall, cut off by the cliff edge it pours
	-- over. Studs are at island scale 1.
	Pool = {
		Radius = {
			Main_World_Base_Island = 34,
			Floating_Island_A = 13,
			Floating_Island_B = 15,
		},
		Spill = 1.3, -- width of the lip it pours over, in radii
		Slices = 14,
		Overhang = 1.5, -- past the edge
		Height = 1.2, -- of the surface over the grass
		BedHeight = 0.3,
		Color = Color3.fromRGB(96, 196, 224),
		BedColor = Color3.fromRGB(46, 104, 112),
		Transparency = 0.72,
		Tongue = Vector2.new(9, 14), -- how far out and down the water bends
		Rock = "_FloatRock2", -- base island mesh the bank is built from
		Rocks = 28,
		RockSize = 6,
		FoamSize = 3,
		FoamRate = 10,
		FoamLifetime = Vector2.new(1.4, 2.2),
		FoamSpeed = Vector2.new(0.3, 1),
		RippleRate = 1.5,
		RippleTransparency = 0.8,
	},

	Mist = {
		Texture = "rbxasset://textures/particles/smoke_main.dds",
		Color = Color3.fromRGB(232, 240, 248),
		Height = -215, -- world height of the cloud layer under the islands
		ArenaArea = Vector3.new(900, 30, 900),
		HubArea = Vector3.new(520, 30, 520),
		Size = 170,
		Transparency = 0.55,
		Lifetime = 18,
		Rate = 9, -- per island
		FloaterRate = 1, -- around each floating island
		-- A cloud sea filling the gaps: big soft sheets lying flat, well under
		-- every base island so none of them is hidden.
		Sea = {
			Spacing = 240,
			Radius = 2600,
			Jitter = 90, -- sideways, from the grid
			Height = Vector2.new(-240, -175),
			Size = Vector2.new(420, 620),
			Transparency = 0.2,
		},
	},

	-- Anyone who drops below this respawns.
	RespawnHeight = -304,

	-- Drifting seeds over the islands.
	Motes = {
		Color = Color3.fromRGB(215, 255, 235),
		Size = 0.6,
		Rate = 14,
		Lifetime = 12,
		Height = 30,
	},

	Lighting = {
		ClockTime = 15.8,
		Brightness = 2.6,
		Ambient = Color3.fromRGB(90, 98, 110),
		OutdoorAmbient = Color3.fromRGB(128, 142, 160),
		-- Image-based lighting: the sky lights the scene.
		EnvironmentDiffuseScale = 1,
		EnvironmentSpecularScale = 1,
		-- Soft shadows: blurrier the further they fall.
		ShadowSoftness = 0.4,
		-- Pulled down so looking into the sun doesn't wash the screen out.
		ExposureCompensation = -0.25,
	},
	-- Rayleigh-style aerial haze: distant islands fade to blue. No Glare: it covers
	-- the water in the sky below. No Haze: it draws a navy band along the horizon.
	Atmosphere = {
		Density = 0.3,
		Offset = 0,
		Haze = 0,
		Glare = 0,
		Color = Color3.fromRGB(158, 196, 240),
		Decay = Color3.fromRGB(150, 150, 165),
	},
	-- Smaller sun disc, so less of the screen is pure white.
	Sky = { SunAngularSize = 11 },
	-- Film-style grade: deeper contrast, slightly warm.
	ColorCorrection = {
		Brightness = -0.02,
		Contrast = 0.12,
		Saturation = 0.16,
		TintColor = Color3.fromRGB(255, 249, 240),
	},
	-- Bright lights (lanterns) bloom; the sun and sky stay under the threshold.
	Bloom = { Intensity = 0.2, Size = 18, Threshold = 2.2 },
	-- Faint light shafts: they add light, so keep them low.
	SunRays = { Intensity = 0.035, Spread = 0.5 },
	-- Only the far background softens; the play area stays sharp.
	DepthOfField = {
		FocusDistance = 60,
		InFocusRadius = 140,
		NearIntensity = 0,
		FarIntensity = 0.15,
	},

	-- Lanterns: glow harder and throw light, so bloom picks them up.
	Lantern = { Name = "lantern", Material = Enum.Material.Neon, Brightness = 2.2, Range = 22 },
	-- Foliage sways in the wind: terrain grass, and the leaf meshes' tilt.
	Wind = { Direction = Vector3.new(1, 0, 0.35), Speed = 14, Strength = 0.45 },
	-- Soft particles: mist and spray fade where they meet a surface.
	SoftParticles = { LightInfluence = 0.5, Squash = Vector2.new(0, 0) },
}
