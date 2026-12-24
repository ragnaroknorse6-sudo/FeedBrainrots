--!strict
-- Launch pad flight: jumping on a hub launch pad shoots the player into the
-- sky the way they face. They free fall belly down, and open or close the
-- parachute backpack with Space. Server: DropService. Client: DropController.

return {
	Launch = {
		PadTag = "LaunchPad", -- on each pad Model (assets/world/studio_setup.luau)
		UpSpeed = 330, -- studs per second (the climb peaks at about UpSpeed^2 / (2 * Gravity))
		ForwardSpeed = 90,
		Cooldown = 1, -- seconds after landing before a pad fires again
		MinAbovePad = -3, -- the pad's top is its raised end, above most of the ramp
		MaxAbovePad = 6,
		PadMargin = 1, -- studs past the pad's edge that still count
		ServerMargin = 6, -- extra leeway for the server, which sees the player late
	},

	Flight = {
		Gravity = 50, -- gentle, so the rise and fall can be enjoyed
		FreeFallMaxFall = 60, -- studs per second downwards
		FreeFallSpeed = 65, -- across the ground
		FreeFallTurnDegrees = 70, -- per second
		SinkSpeed = 16, -- downwards under the canopy
		CruiseSpeed = 55, -- across the ground under the canopy
		Boost = 1.35, -- speed with forward held
		-- Speed with back held: a long, shallow glide. Between hands off (1) and
		-- a full nose dive (Boost * (1 + Dive.ForwardExtra), about 2.6).
		Glide = 1.75,
		-- Nose dive: forward held tips the player head first and speeds the fall,
		-- in free fall and under the canopy alike.
		Dive = {
			FreeFallExtra = 110, -- studs per second added to the free-fall speed limit
			OpenExtra = 40, -- studs per second added to the canopy's sink speed
			Pull = 90, -- extra downward acceleration, studs per second squared
			PitchDegrees = 55, -- extra nose-down tilt, on top of the belly pitch
			MinToPlunge = 0.1, -- dive amount from which the climb is cut into a plunge
			PlungeResponse = 3, -- how fast the vertical speed swings to the dive speed
			ForwardExtra = 0.9, -- extra speed across the ground at a full dive (1 = double)
			GlideSinkFactor = 0.55, -- back held: falls at this share of the normal speed
			ActivateRise = 120, -- the dive can start once still climbing slower than this (studs/s), so higher up
			Response = 2.5, -- how fast the dive and its tilt build
			ReleaseResponse = 0.9, -- how fast it recedes after W is let go (lower is slower)
		},
		TurnDegrees = 100,
		SpeedResponse = 1.5, -- how fast the speed settles
		OpenResponse = 4, -- how fast an opening canopy slows the fall
		BellyPitchDegrees = 82, -- face down
		TumbleSeconds = 1.6, -- from upright to face down after launch
		ToggleDelay = 0.35, -- seconds after launch before Space counts
		WallRadius = 2, -- size of the sweep that stops at walls
		SlideSteps = 4, -- surfaces one frame of flight can slide along
		SkinStuds = 0.05, -- gap kept from a surface, so the next sweep sees it
		FloorNormalY = 0.6, -- a surface this flat can be landed on
		-- Landing in awkward spots: a flight that has nearly stopped falling (wedged
		-- between rocks) ends there, and one inside an island is lifted onto it.
		StallShare = 0.2, -- of the fall it wanted; less than this is a stall
		StallSeconds = 0.25,
		StuckCheckSeconds = 0.2, -- between checks for being inside something
		StuckProbe = 0.8, -- studs, the probe at the player's centre
		StuckLift = 400, -- studs above, where the search for the island's top starts
		-- A backstop: the server ends a flight whose client never says it landed.
		-- Longer than the longest glide from the top of a launch to the clouds.
		MaxSeconds = 600,
		-- On a slow device a frame takes longer than Roblox's physics counts, so
		-- the flight keeps its own time and catches up in steps this long.
		StepSeconds = 1 / 30,
		MaxCatchUp = 0.5, -- seconds in one frame; a longer freeze is skipped
	},

	-- The pad's spring jump (client Chute/PadSpring): the platform swings on its
	-- hinge and the springs follow. The player rides the squash before take-off.
	Spring = {
		SwingDegrees = 12, -- platform swing for a stretch of 2 (rest is 1)
		Squash = 0.45, -- 1 is rest; below pushes the platform down
		Stretch = 2.3,
		SquashSeconds = 0.18,
		ReleaseSeconds = 0.09,
		Damping = 4.5,
		Frequency = 17,
		SettleSeconds = 1.3,
		SearchMargin = 14, -- how far off another player may look and still fire it
	},

	-- The jolt as the canopy catches the air: a damped swing.
	Jerk = {
		Seconds = 1.4,
		Damping = 3.6, -- how fast it dies out
		Frequency = 9, -- radians per second
		BodyDegrees = 24, -- the body swings, feet first
		LegDegrees = 40, -- the legs swing further
		HandStuds = 0.5, -- the hands are dragged down
		BobStuds = 1.8, -- the tug upwards
		CameraStuds = 1.6, -- the view dips
	},

	-- The server ends a flight that has stopped sinking. The times are long on
	-- purpose: on a slow phone the whole flight runs in slow motion, and a flight
	-- ended too early drops the player from the sky.
	ServerCheck = {
		ClimbSeconds = 25, -- the climb and the turn at its top take about 7 at full speed
		StepSeconds = 1, -- between looks
		WindowSeconds = 12, -- the longest it may go without sinking MinSink further
		MinSink = 10, -- studs
	},

	-- Client -> server intents on the Flight remote.
	Remote = { Rate = 8, Burst = 8 },

	-- Attributes on the character.
	FlyingAttribute = "Flying",
	OpenAttribute = "ChuteOpen",

	Steer = {
		Deadzone = 0.15,
		Response = 6, -- how fast the handles and bank follow the input
		BankDegrees = 18,
		TurnDegrees = 100, -- used to read other players' steering
	},

	-- Skydive and hanging poses. Hand places are for the right hand, from the
	-- torso's centre (the character faces -Z); the left is mirrored.
	Pose = {
		HoldHand = Vector3.new(1.4, 1.75, -0.55), -- on the handles
		PullStuds = 0.95, -- how far a hand comes down to steer or brake
		FreeHand = Vector3.new(2.3, 1.3, 0.35), -- spread wide in free fall
		FreeFlail = 0.18, -- studs the hands shake in the wind
		FreeFlailSpeed = 14,
		FreeKnee = 45,
		FreeKickDegrees = 7,
		ElbowOut = 0.9,
		ElbowDown = 0.3,
		R6GripY = -0.78, -- where the R6 arm block holds
		BlendSeconds = 0.45, -- free fall to hanging
		HipForward = 16, -- degrees
		HipBack = 14,
		Knee = 24,
		LegSpread = 7,
		SwingDegrees = 6,
		SwingSpeed = 2.3,
	},

	-- The steering handles.
	Toggle = {
		GripLength = 0.75,
		GripThickness = 0.22,
		CapLength = 0.08,
		LoopHeight = 0.45,
		WebWidth = 0.07,
		RingSize = 0.15,
		LineWidth = 0.07,
		GripColor = Color3.fromRGB(245, 148, 34),
		MetalColor = Color3.fromRGB(172, 178, 188),
		WebColor = Color3.fromRGB(68, 38, 121),
		LineColor = Color3.fromRGB(232, 233, 236),
	},

	Input = {
		Priority = 2000, -- above the default movement controls
		ButtonScale = 0.2, -- of the screen height
		ButtonPad = 0.12, -- of the button, each side of its label
		ButtonColor = Color3.fromRGB(84, 52, 139),
		LeftPosition = UDim2.fromScale(0.1, 0.78),
		RightPosition = UDim2.fromScale(0.24, 0.78),
		GlidePosition = UDim2.fromScale(0.9, 0.78),
		ChutePosition = UDim2.fromScale(0.9, 0.54),
		-- Touch: a finger that starts here and slides down glides, like S.
		SlidePosition = UDim2.fromScale(0, 0.25),
		SlideSize = UDim2.fromScale(0.45, 0.75),
		SlideTravel = 0.12, -- of the screen height, for a full glide
		SlideDeadzone = 0.15, -- of the travel, so a resting thumb does nothing
		-- Buttons of no use in the air, hidden for the flight (ScreenGui names).
		HiddenHud = { "Sprint", "Jetpack" },
	},

	Chute = {
		-- The worn parachute backpack: ServerStorage[ModelName], built by
		-- assets/chute/studio_setup.luau around a ReferenceSize torso.
		ModelName = "ParachuteBackpack",
		ReferencePart = "RootPart", -- torso centre, holds the bones
		SkinnedAttribute = "Skinned", -- set on the model when it has bones
		ReferenceSize = Vector3.new(2, 2, 1),
		CanopyPrefix = "Canopy", -- these parts and the cords fold away
		CordsName = "Cords",

		InflateSeconds = 0.8,
		InflateOvershoot = 1.4, -- how hard it snaps past full (0 = none)
		FoldSeconds = 0.6, -- after landing; keep under GraceSeconds
		ClosedWidth = 0.06, -- fraction of the open canopy when packed
		ClosedHeight = 0.22,
		SwayStuds = 0.45,
		SwaySpeed = 1.7,
		BreatheFraction = 0.025,
		BreatheSpeed = 3.2,
		FlutterStuds = 0.16,
		FlutterSpeed = 9,
		FlutterPhase = 1.7, -- between one rim bone and the next
		PullStuds = 0.9, -- how far a pulled handle draws the rear rim down

		-- Placeholder built from parts, used when the model is missing.
		Panels = 7,
		PanelSize = Vector3.new(3.4, 0.35, 8),
		Radius = 9, -- of the canopy's arc
		ArcDegrees = 130,
		Height = 5, -- the arc's centre above the player
		CordThickness = 0.15,
		Colors = {
			Color3.fromRGB(255, 105, 170),
			Color3.fromRGB(255, 252, 244),
		},
		CordColor = Color3.fromRGB(66, 58, 92),
	},

	CameraZoom = 30, -- the camera stays this far out while flying
	CameraLift = 5, -- and looks this far above the player, to show the canopy
	CameraRestoreSeconds = 0.3, -- how long the old zoom is held after landing
}
