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
	SlideGrip = 6, -- share of the speed difference made up per second
	SlideBrake = 20, -- the same for a rider faster than the water, so steep chutes stay under the speed check
	SlideRest = 1, -- seconds after jumping off before the water sits someone down again
	SlideStuck = 5, -- a rider slower than this is caught on a seam
	SlideLift = 45, -- and is lifted over it at this many studs per second
	SlideSeat = 1.5, -- a seated rider's middle above the chute
	SlideReach = 3.2, -- studs to each side of the middle
	SlideHead = 5, -- and above the water
	-- the middle of the water in each chute, top to bottom: the loop, then the tube (printed by SwapSlides)
	Slides = {
		{
			Vector3.new(133.5, 36.5, 66.5),
			Vector3.new(127.9, 36.0, 63.5),
			Vector3.new(122.7, 35.4, 60.1),
			Vector3.new(118.1, 34.5, 55.9),
			Vector3.new(114.0, 33.5, 51.3),
			Vector3.new(113.9, 31.9, 46.0),
			Vector3.new(119.5, 30.5, 45.1),
			Vector3.new(124.6, 29.5, 48.6),
			Vector3.new(130.3, 28.4, 50.8),
			Vector3.new(135.8, 27.1, 48.5),
			Vector3.new(136.4, 25.7, 42.8),
			Vector3.new(132.1, 24.3, 38.7),
			Vector3.new(126.1, 23.1, 38.4),
			Vector3.new(120.2, 22.1, 40.3),
			Vector3.new(114.2, 21.2, 42.0),
			Vector3.new(109.4, 20.2, 45.8),
			Vector3.new(108.2, 19.1, 51.7),
			Vector3.new(111.4, 17.9, 56.7),
			Vector3.new(117.2, 16.8, 58.3),
			Vector3.new(122.4, 15.5, 55.3),
			Vector3.new(123.1, 13.8, 49.6),
			Vector3.new(119.0, 11.1, 46.1),
			Vector3.new(114.1, 7.7, 43.9),
			Vector3.new(109.7, 4.1, 41.3),
			Vector3.new(106.0, 0.4, 37.7),
		},
		{
			Vector3.new(136.0, 19.0, 96.8),
			Vector3.new(131.4, 18.4, 95.9),
			Vector3.new(126.9, 17.7, 94.9),
			Vector3.new(122.7, 16.3, 93.4),
			Vector3.new(118.6, 14.6, 91.7),
			Vector3.new(114.8, 12.5, 90.0),
			Vector3.new(111.1, 10.0, 88.5),
			Vector3.new(107.3, 7.5, 87.2),
			Vector3.new(103.4, 4.9, 86.4),
			Vector3.new(99.2, 3.2, 85.5),
			Vector3.new(94.6, 3.2, 84.5),
			Vector3.new(91.2, 3.0, 81.5),
			Vector3.new(90.0, 2.4, 77.0),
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

	-- Added at run time (FixtureService): the island's ladders and benches are
	-- only pictures with flat colliders, and tree trunks had none.
	Ladders = { -- centre and height of an unseen climbable truss
		{ Vector3.new(-104.8, 59.6, 796.9), 20 }, -- snacks shop
		{ Vector3.new(-4.6, 41.5, 577), 10 }, -- fishing dock
		{ Vector3.new(64.3, 40, 647.1), 10 }, -- round trampoline
		{ Vector3.new(95.2, 40.2, 639.6), 10 }, -- eight-sided trampoline
		{ Vector3.new(-11.1, 68.4, 779.6), 18 }, -- diving platform, to the high board
	},
	Benches = { -- the middle of the seats' tops; `yaw` turns the bench, degrees
		{
			at = Vector3.new(-140, 52.4, 748.4),
			yaw = 0,
			seats = { { -2.6, 0, 0 }, { 0, 0, 0 }, { 2.6, 0, 0 } },
		},
		-- picnic tables: {along, across, which way the sitter is turned}
		{
			at = Vector3.new(-94, 52.1, 756),
			yaw = 12,
			seats = { { -2.6, -4.5, 180 }, { 2.6, -4.5, 180 }, { -2.6, 4.5, 0 }, { 2.6, 4.5, 0 } },
		},
		{
			at = Vector3.new(-121, 52.1, 759),
			yaw = -14,
			seats = { { -2.6, -4.5, 180 }, { 2.6, -4.5, 180 }, { -2.6, 4.5, 0 }, { 2.6, 4.5, 0 } },
		},
	},
	SeatSize = Vector3.new(2, 0.4, 1.6),
	SitText = "Sit",
	SitDistance = 7,
	SolidFolder = "WaterparkTrees", -- parts in folders of this name
	SolidName = "^Trunk", -- with names like this collide

	-- Diving boards (DiveController): the parts of each are BoardNames .. "_BOARD..."
	Dive = {
		BoardNames = { "WATERPARK_DIVING_PLATFORM_V01", "WATERPARK_DIVING_HIGH_BOARD_V01" },
		PivotFromMiddle = 5.5, -- studs from a board's middle to where it bends
		Stiffness = 130,
		Damping = 4,
		StandDip = 3, -- degrees with someone at the tip
		LandKick = 55, -- degrees per second on landing
		BounceBoost = 7, -- extra studs per second for each jump in a row
		MaxBoosts = 3, -- jumps that still add height (a jump plus this stays under Tumble's limit)
		RestSeconds = 3, -- standing this long on a board starts the count again
		MinDrop = 10, -- studs of air under the feet needed to dive
		MinSeconds = 0.45, -- the quickest a trick is done
		-- By the number of jumps, the last for that many and more. `degrees`
		-- turned before the water, positive forwards; 180 is head first.
		Tricks = {
			{ degrees = 175, tuck = false }, -- swan dive
			{ degrees = 535, tuck = true }, -- front flip
			{ degrees = -545, tuck = true }, -- back flip
			{ degrees = 895, tuck = true }, -- double front flip
		},
		TuckIn = 0.18, -- shares of the fall: curling up takes this
		OpenBy = 0.82, -- and the body is straight again by this
		TuckArm = 55, -- degrees, curled up
		TuckHip = 105,
		TuckKnee = 125,
		ArmDegrees = 172, -- arms over the head
	},
}
