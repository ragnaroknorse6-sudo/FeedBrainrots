--!strict
-- Every number for the waterpark's motion, splashes and sound.
return {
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
