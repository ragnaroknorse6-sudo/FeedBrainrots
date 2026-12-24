--!strict
-- The islands' terrain grass, the ponds' real water and their falls. `Build` is
-- read by server/World/WorldDress (Edit mode); the rest while playing. Studs and
-- seconds.

return {
	Tag = "WaterBody", -- loose parts the water carries
	Folder = "PondData", -- in ReplicatedStorage; without it all of this is off

	Flow = 9, -- current at the lip
	StillShare = 0.33, -- share of it at the far bank
	Drag = 3.5, -- how hard moving water pulls a loose part along (per second)
	SwimmerPush = 13.2, -- measured: this much pull moves a swimmer one stud per second
	SwimLift = 68, -- lifts a swimmer's head and shoulders out of the water
	SwimLiftDepth = 5, -- and lets go of someone diving deeper than this
	SwimBob = 45, -- how strongly the waves lift a swimmer
	SwimSmallest = 8, -- ponds with a smaller radius are too shallow to bob in
	RideHigh = 2.5, -- a light thing's middle can be this far over the water
	FallSpeed = 12, -- down the curtain at the lip
	FallPull = 35, -- studs per second each second the falling water gains
	FallTop = 60, -- its fastest
	-- With the camera under water
	UnderTint = Color3.fromRGB(150, 225, 240),
	UnderSaturation = 0.1,
	UnderBlur = 5,
	UnderDepth = 11, -- studs below the surface that still count as water
	-- Pools dug through an island's mesh: while you are in one, that mesh lets you through
	GroundTag = "PoolGround",
	OpenHigh = 8, -- from this far over the water
	OpenBank = 1.5, -- and this far inside the bank
	FallReach = 10, -- how far past the bank the falls stand
	RecycleDrop = 90, -- loose parts this far under their pond go back

	Splash = {
		Speed = 9, -- slowest fall that splashes
		Full = 60, -- fall speed of the biggest splash
		Pool = 8,
		Drops = 70, -- in the biggest splash
		Texture = "rbxasset://textures/particles/smoke_main.dds",
		Sound = "rbxasset://sounds/impact_water.mp3",
		Range = 150, -- heard this far
		Color = Color3.fromRGB(225, 243, 250),
		Gravity = 45,
		LeastPower = 0.15,
		SpeedLow = NumberRange.new(4, 6), -- drops' speed in the smallest splash
		SpeedAdd = NumberRange.new(10, 30), -- added in the biggest
	},

	Build = {
		GrassColor = Color3.fromRGB(112, 172, 58),
		RockColor = Color3.fromRGB(163, 158, 150),
		BladeLength = 0.55, -- 0.1 to 1
		Lift = 0.12, -- terrain over the old flat ground
		Thickness = 14,
		RimSlope = 0.7, -- thinner towards the rim, so it stays inside the cliffs
		RimThickness = 3,
		-- The pools at the floating islands' falls, in the island models' own units:
		-- the falls' angles, the rim's radius there and the pool's radius.
		IslandPools = {
			A = { Falls = { { 4.55, 84.56 }, { 1.2, 81.82 } }, Radius = 13 },
			B = { Falls = { { 5.0, 112.02 }, { 2.9, 117.12 } }, Radius = 15 },
			Overhang = 0.8, -- the pool's lip past the rim
			Spill = 0.65, -- the lip's width over the pool's
			Margin = 1, -- lowered ground around the water
			Bed = -0.3, -- the ground under it
			Bank = 1.2, -- how steeply it climbs back
		},
		PlotHalf = 60, -- half a base (Config.World.SocketSize) and a margin
		BaseMargin = 1.5, -- BaseClear: nothing may stand this close around a base
		BaseFloor = 1.44, -- top of its floor over the ground (Config.Plot, scaled)
		BaseHeight = 60, -- and nothing under this height over it
		Clear = 1.5, -- no blades this close to anything built
		PathClear = 3, -- nor this close to a path's floor

		-- Solid ground under the grass that hangs past the terrain, all round an
		-- island (WorldDress.addLedges).
		Ledge = {
			Step = 0.5, -- degrees of the rim each slab covers
			Reach = 160, -- studs inwards from the farthest edge that are searched
			Probe = 1, -- studs between samples
			Under = 0.12, -- the slab's top under the grass
			Thickness = 2,
			Droop = 4, -- grass hanging lower than this is not walked on
			Shallowest = 1.5, -- a terrain edge lower than this no longer holds anyone
			Least = 1, -- shorter gaps are left alone
		},

		-- The floating islands: a skin of grass over their hills.
		HillLift = 1.1,
		HillSkin = 5, -- thick
		HillSteepest = 0.6, -- least upward part of a slope's normal
		HillStep = 4, -- a bigger jump between cells is an edge

		WaterColor = Color3.fromRGB(38, 110, 125),
		WaterReflectance = 1,
		WaterTransparency = 0.6,
		WaterWaveSize = 0.18,
		WaterWaveSpeed = 12,
		WaterDrop = 0.5, -- water under the grass
		PondDepth = 12,
		-- The arenas' ponds move this far in from where the scenery put them, so
		-- their falls run down the cliff and mark the island's edge.
		PondInset = 12,
		BankWidth = 10, -- of the ground kept out to the lip, each side of it
		DryCorner = 10, -- studs back from the lip where the banks beside it hold no water
		SillDepth = 2.5, -- of the water at the lip

		FallLength = 52, -- of solid water, before it is all spray
		FallDepth = 8, -- front to back
		FallEnds = { 0.72, 0.95, 0.8, 1, 0.68 }, -- each strand's share of the length
		FallSprayRise = 16, -- the spray starts this far up the sheet
		FallColor = Color3.fromRGB(232, 245, 250),

		LoosePondRadius = 20, -- smaller ponds get no floating log and crate
	},

	-- Bigger ponds turned to follow the island's edge (server/World/PondUpgrade).
	Upgrade = {
		Radius = 60, -- was 51
		Spill = 40, -- half the lip's width
		Search = 48, -- how far each side of the lip the island's edge is followed
		Cliff = 50, -- depth of the rock under the ground that is filled in
		BridgeLength = 134,
		RootHeight = 3, -- a trunk's points this near the water are its foot
		RootBank = 5, -- flat ground kept round a tree that stands in the pond
		-- Studs each end of the bridge stands back from the pond's middle, away from
		-- the falls (first the end on the right, facing the falls), and how far the
		-- whole bridge moves towards that right end: to miss the trees
		-- and bushes baked into the island. Below zero is the other way.
		Inland = {
			Arena1 = {
				Pond1 = { 0, 22 },
				Pond2 = { 22, 0 },
				Pond3 = { 57, -30, -9 },
				Pond4 = { 22, 0 },
			},
			Arena2 = {
				Pond1 = { 22, 0 },
				Pond2 = { 22, 0 },
				Pond3 = { 0, 22 },
				Pond4 = { 57, -30, -9 },
			},
			Arena3 = {
				Pond1 = { 0, 22 },
				Pond2 = { 57, -30, -9 },
				Pond3 = { 22, 0 },
				Pond4 = { 22, 0 },
			},
		},
		OldOverhang = 9, -- how far the plank bridge ran past the water
		LandingGap = 4, -- from the new bridge's end to its first stone
		BridgeHalf = 19, -- half the arched bridge and a margin, kept clear of rocks
		PierAlong = 16, -- its stone piers, from the pond's middle
		PierAcross = 34,
		PierClear = 11, -- no lily pads this close to them
	},
}
