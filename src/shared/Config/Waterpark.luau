--!strict
-- The waterpark island beside the hub: its motion, currents, tubes, splashes and sound. Client:
-- WaterparkController. Server: WaterparkService. Places are measured from Origin.
return {
	Folder = "Waterpark", -- in Workspace; without it all of this is off
	Origin = Vector3.new(0, 40, 652), -- the middle of the lake, at the water's surface
	WaitSeconds = 30, -- the client waits this long for the folder while joining
	Near = 480, -- studs from Origin where the wind, water look and motion switch on
	-- the lake's own water while near it; the ponds elsewhere keep theirs
	WaterLook = {
		WaterColor = Color3.fromRGB(14, 104, 138),
		WaterTransparency = 0.72,
		WaterWaveSize = 0.42,
		WaterWaveSpeed = 16,
	} :: { [string]: any },

	-- Wind: one gust travels over the island and moves everything.
	WindDirection = Vector3.new(0.87, 0, 0.5),
	WindMin = 4,
	WindMax = 13,
	GustSeconds = 9,
	GustLength = 140,
	-- name pattern, sway in degrees, seconds per sway
	Sway = {
		{ "ENV_TREE_V02_%u_CROWN", 1.3, 4.2 },
		{ "ENV_BUSH_V02_", 2.2, 3.1 },
		{ "ENV_FLOWERS_V01_", 6, 2.3 },
		{ "ENV_VINE_V01_", 2.6, 3.6 },
	},
	-- hang from the bridge, so they swing around its length
	Hang = {
		{ "BRIDGE_BUNTING_V01_", 7, 2.6 },
		{ "BRIDGE_LANTERN_V01_", 5, 3.4 },
		{ "LANTERN_POST_V01_LAMP_", 4, 3.4 },
	},
	BridgeDirection = Vector3.new(0.832, 0, -0.555),
	-- share of the wave's height, share of its lean, studs it sinks and degrees it tips under one player
	Float = {
		{ name = "OBBY_LILY_PAD_V01", rise = 1, tip = 2.5, sink = 0.5, lean = 9 },
		{ name = "ENV_LILY_FLOWER_V01", rise = 1, tip = 2.5, sink = 0, lean = 0 },
		{ name = "OBBY_FLOATING_LOG_V01", rise = 0.9, tip = 2, sink = 0.4, lean = 5 },
		{ name = "OBBY_TRAMPOLINE_", rise = 0.6, tip = 0.8, sink = 0.2, lean = 1.5 },
		{ name = "OBBY_JUMP_MAT_", rise = 0.6, tip = 0.8, sink = 0.2, lean = 1.5 },
		{ name = "BUBBLE_TARGET_RING_V01", rise = 1, tip = 3, sink = 0.4, lean = 5 },
	},
	FloatStiffness = 55,
	FloatDamping = 5,
	FloatMaxPlayers = 1.8, -- more players than this do not push it deeper
	CloudName = "ENV_CLOUD_V01",
	CloudRise = 1.6,
	CloudSeconds = 22,
	-- waves the floating things ride: direction, studs long, studs high, seconds
	Waves = {
		{ x = 0.8, z = 0.6, length = 46, height = 0.2, seconds = 4.6 },
		{ x = -0.5, z = 0.866, length = 27, height = 0.11, seconds = 3.3 },
		{ x = 0.98, z = -0.2, length = 15, height = 0.06, seconds = 2.2 },
	},
	MoveDistance = 260, -- plants and floats further than this from the camera stay still

	WheelCentre = Vector3.new(-36, 12.5, -52),
	WheelAxis = Vector3.new(0.7071, 0, -0.7071), -- turns so the bottom paddles go with the current
	WheelSeconds = 12,

	-- River layers: studs per second
	Flow = {
		FlowA = Vector2.new(1.1, 1.9),
		FlowB = Vector2.new(-1.5, 0.9),
		CausticA = Vector2.new(1.3, 1.6),
		CausticB = Vector2.new(-1.1, 1.2),
	},

	-- Currents: they run from the lake to each edge fall. speed in studs per second, wide = studs to each side
	Currents = {
		{ -- out from the main waterfall
			points = { Vector2.new(60, 104), Vector2.new(48, 60), Vector2.new(20, 0) },
			wide = 46,
			speed = 3.2,
			brim = false,
		},
		{
			points = { Vector2.new(-30, 96), Vector2.new(-28, 180), Vector2.new(-36, 266) },
			wide = 26,
			speed = 6.5,
			brim = true,
		},
		{
			points = {
				Vector2.new(-20, -24),
				Vector2.new(-120, -26),
				Vector2.new(-200, -62),
				Vector2.new(-274, -84),
			},
			wide = 36,
			speed = 6.5,
			brim = true,
		},
		{
			points = {
				Vector2.new(50, -14),
				Vector2.new(130, -28),
				Vector2.new(200, -62),
				Vector2.new(268, -98),
			},
			wide = 36,
			speed = 6.5,
			brim = true,
		},
		{
			points = {
				Vector2.new(-36, -52),
				Vector2.new(-62, -130),
				Vector2.new(-88, -200),
				Vector2.new(-100, -252),
			},
			wide = 44,
			speed = 7,
			brim = true,
		},
		{
			points = { Vector2.new(-6, -70), Vector2.new(12, -130), Vector2.new(2, -268) },
			wide = 24,
			speed = 7,
			brim = true,
		},
	},
	-- The pool on the falls hill, 40 studs up: it runs through an outlet and over the lip
	Hill = {
		Level = 39.5, -- its surface, above the lake
		Middle = Vector2.new(60, 146),
		Radius = Vector2.new(18, 14.5),
		OutletHalf = 10,
		LipZ = 104,
		Aim = 8, -- the pool's water heads this far into the outlet
		PoolSpeed = 3,
		LipSpeed = 9,
		Gather = 0.5, -- pull to the outlet's middle, per second
	},
	Depth = 9, -- studs under a surface that still count as its water
	-- Falling water: where it leaves (or its angle on the rim), which way, width, drop, how far out it reaches,
	-- and how fast it runs outward. Only the first ends in the lake.
	Falls = {
		{
			lip = Vector3.new(60, 39.5, 104),
			out = Vector3.new(0, 0, -1),
			wide = 18,
			drop = 38,
			reach = 13,
			run = 6.5,
		},
		{ angle = -2.763, wide = 58, drop = 90, reach = 20, run = 12 },
		{ angle = -1.5757, wide = 52, drop = 90, reach = 20, run = 12 },
		{ angle = -1.2279, wide = 90, drop = 90, reach = 20, run = 12 },
		{ angle = -0.3065, wide = 81, drop = 90, reach = 20, run = 12 },
		{ angle = 1.4506, wide = 38, drop = 90, reach = 20, run = 12 },
	} :: { any },
	FallPull = 35, -- studs per second each second the falling water gains
	FallHead = 3, -- the sheet also catches bodies this far above its lip
	FallCarry = 12, -- dropping faster than this in a waterfall, the water carries the body
	FallThrow = 14, -- studs per second it throws them out, clear of the bank below
	FallGrip = 5, -- how firmly it carries a body: share of the speed difference made up per second
	BrimFade = 40, -- the pull dies out over this many studs before an edge fall
	-- under the main fall: middle, half size, push in studs per second
	FallMiddle = Vector3.new(60, 0, 103),
	FallHalf = Vector3.new(12, 30, 6),
	FallPush = Vector3.new(0, -5, -11),
	SwimPush = 13.2, -- measured: this much pull moves a swimmer one stud per second
	SwimLift = 68, -- lifts a swimmer's head and shoulders out of the water
	SwimLiftDepth = 5, -- and lets go of someone diving deeper than this
	SwimBob = 45, -- how strongly the waves lift a swimmer

	-- jump against a bank to climb out: how near, how deep, studs per second up and forward, seconds between tries
	ClimbReach = 5,
	ClimbDepth = 4,
	ClimbUp = 66,
	ClimbForward = 14,
	ClimbSeconds = 1,

	-- Tubes with real physics
	TubeDensity = 0.22,
	TubeFriction = 0.6,
	TubeBounce = 0.45,
	TubeRope = 13,
	TubePull = 1.4,
	TubeHeight = 0.3, -- where its middle rides; Roblox's own water would hold it two studs lower
	TubeReach = 2.8, -- its four float points, studs from the middle
	TubeStiffness = 110,
	TubeDamping = 9,

	-- With the camera under water
	UnderTint = Color3.fromRGB(150, 225, 240),
	UnderBlur = 5,
	UnderSaturation = 0.1,
	UnderDepth = 8, -- studs below the surface that still count as water

	-- Players
	CheckSeconds = 0.08,
	WaterHeight = 0,
	IslandRadius = Vector2.new(300, 279),
	SplashSpeed = 14, -- slower than this makes only a ripple
	BigSplashSpeed = 45,
	RippleSeconds = 0.24,
	WakeSpeed = 5, -- swimmers faster than this leave foam
	KickRadius = 30, -- a splash rocks floating things this close
	KickSpeed = 20, -- studs per second the ring travels
	KickPower = 3.2,
	DripSeconds = 1.8,
	ShakeStuds = 0.35,
	ShakeSeconds = 0.3,
	SlideSpeed = 9,
	-- The water on the slides: first speed, gain, top speed (under the server's speed check), then how it carries a rider
	SlideStart = 9,
	SlidePull = 24,
	SlideTop = 26,
	SlideGrip = 3.5, -- share of the speed difference made up per second
	SlideBrake = 20, -- the same for a rider faster than the water, so steep chutes stay under the speed check
	SlideRest = 1, -- seconds after jumping off before the water sits someone down again
	SlideGather = 6, -- pull back to the middle of the chute
	SlideReach = 3.2, -- studs to each side of the middle
	SlideHead = 5, -- and above the water
	-- the middle of the water in each chute, top to bottom, measured on the chutes
	Slides = {
		{
			Vector3.new(133.5, 36.4, 66.5),
			Vector3.new(131.6, 36.4, 65.5),
			Vector3.new(128.9, 35.5, 64.1),
			Vector3.new(126.2, 33.1, 62.7),
			Vector3.new(124.4, 30.8, 61.7),
			Vector3.new(122.8, 28.5, 60.9),
			Vector3.new(121.5, 26.2, 60.1),
			Vector3.new(120.1, 23.8, 59.4),
			Vector3.new(118.8, 21.4, 58.7),
			Vector3.new(117.5, 19.1, 58.0),
			Vector3.new(116.2, 16.8, 57.4),
			Vector3.new(114.9, 14.5, 56.7),
			Vector3.new(113.6, 12.1, 55.9),
			Vector3.new(112.2, 9.6, 55.2),
			Vector3.new(110.7, 7.2, 54.4),
			Vector3.new(108.9, 4.7, 53.4),
			Vector3.new(106.6, 2.3, 52.2),
			Vector3.new(104.4, 1.1, 51.1),
			Vector3.new(102.9, 0.6, 50.3),
		},
		{
			Vector3.new(139.2, 36.5, 78.0),
			Vector3.new(138.2, 36.4, 79.8),
			Vector3.new(136.8, 36.2, 82.4),
			Vector3.new(135.3, 35.6, 85.1),
			Vector3.new(134.1, 35.0, 87.5),
			Vector3.new(133.0, 34.2, 90.0),
			Vector3.new(131.7, 33.3, 92.2),
			Vector3.new(129.9, 32.5, 94.0),
			Vector3.new(127.3, 31.3, 95.5),
			Vector3.new(124.5, 30.4, 96.3),
			Vector3.new(122.0, 29.7, 96.2),
			Vector3.new(119.3, 28.6, 95.0),
			Vector3.new(117.0, 27.8, 93.1),
			Vector3.new(115.7, 26.8, 90.9),
			Vector3.new(115.2, 25.8, 88.1),
			Vector3.new(115.4, 24.7, 85.1),
			Vector3.new(116.5, 24.0, 82.7),
			Vector3.new(118.5, 22.9, 80.6),
			Vector3.new(121.1, 22.2, 79.1),
			Vector3.new(123.7, 21.4, 78.6),
			Vector3.new(126.5, 20.2, 79.1),
			Vector3.new(129.2, 19.2, 80.4),
			Vector3.new(131.1, 18.4, 82.3),
			Vector3.new(132.3, 17.2, 84.9),
			Vector3.new(132.8, 16.3, 87.8),
			Vector3.new(132.3, 15.4, 90.4),
			Vector3.new(130.8, 15.3, 92.9),
			Vector3.new(128.7, 14.8, 94.9),
			Vector3.new(126.3, 14.1, 96.0),
			Vector3.new(123.6, 13.1, 96.1),
			Vector3.new(120.7, 11.4, 95.4),
			Vector3.new(118.0, 9.8, 94.6),
			Vector3.new(115.7, 9.0, 93.5),
			Vector3.new(113.5, 8.1, 92.2),
			Vector3.new(111.2, 7.2, 90.9),
			Vector3.new(108.9, 6.4, 89.7),
			Vector3.new(106.6, 5.5, 88.4),
			Vector3.new(104.3, 4.7, 87.2),
			Vector3.new(102.0, 3.8, 86.0),
			Vector3.new(99.7, 2.9, 84.8),
			Vector3.new(97.4, 2.3, 83.6),
			Vector3.new(95.0, 1.8, 82.4),
			Vector3.new(92.3, 1.1, 80.9),
			Vector3.new(89.7, 0.8, 79.5),
			Vector3.new(87.9, 0.6, 78.5),
		},
	},
	SlideViewAngle = 6,
	MatDip = 1.1,
	MatStiffness = 160,
	MatDamping = 7,

	Textures = {
		drop = "rbxassetid://132738044193152",
		mist = "rbxassetid://108063257133734",
		ring = "rbxassetid://118734025539669",
		bubble = "rbxassetid://81290481694323",
	},
	Sounds = {
		waterfall = "rbxassetid://9120550276",
		birds = "rbxassetid://9112832297",
		splash = "rbxassetid://9125703162",
	},
	-- where, volume, heard up to this many studs, speed
	WaterSounds = {
		{ Vector3.new(60, 6, 95), 0.55, 150, 1 },
		{ Vector3.new(118, 14, 72), 0.16, 70, 1.35 },
		{ Vector3.new(-36, 3, -52), 0.14, 60, 1.25 },
		{ Vector3.new(1, 0, -279), 0.25, 110, 1 },
		{ Vector3.new(-101, 0, -263), 0.3, 120, 1 },
		{ Vector3.new(-286, 0, -84), 0.3, 120, 1 },
		{ Vector3.new(279, 0, -103), 0.25, 110, 1 },
		{ Vector3.new(-36, 0, 277), 0.2, 100, 1 },
	},
	CavePosition = Vector3.new(60, 8, 125),
	CaveVolume = 0.4,
	CaveRange = 32,
	BirdVolume = 0.12,
}
