--!strict
-- Weapon base (step C1). Items, prices and names are in Config.Catalog. Fire
-- rate, charge and draw numbers come with C2 and C3.

return {
	IdAttribute = "WeaponId", -- on a weapon Tool: its Config.Catalog id
	Default = "BubbleBlaster", -- held by a new player

	-- Shots. The client sends weapon, aim direction and time only.
	OriginHeight = 1.5, -- studs above the HumanoidRootPart, both sides
	MaxShotAge = 1, -- seconds a shot's time may lie in the past
	ClockSlack = 0.25, -- and in the future
	ShotRate = 8, -- messages per second (C2/C3 add each weapon's own rate)
	ShotBurst = 4,
	SafeRadius = 220, -- no shots from within this distance of the hub's centre
	LogShotsInStudio = true,

	-- GILL-O-WATT (step C2). Upgrades come with E1.
	Blaster = {
		FireRate = 4, -- shots per second
		Burst = 2, -- shots that may arrive together after network jitter
		Range = 300, -- studs; no bubble comes nearer than ~360 to a base, so none pops from there
		MaxCharge = 10, -- shots in a full tank
		RefillTime = 4, -- seconds for each spent shot to come back, one at a time
		ChargeSlack = 0.1, -- the server takes a shot this many seconds early
		Forgiveness = 0.15, -- seconds a bubble's past position still counts
		HitPadding = 0.5, -- studs added to a bubble's radius
		ResultRadius = 300, -- players this near see the tracer
		TracerPool = 24,
		TracerTime = 0.08,
		TracerWidth = 0.2,
		TracerColor = Color3.fromRGB(255, 170, 230),
	},

	-- Sky Bow (step C3). Upgrades come with E1; Pierce goes up to MaxPierce.
	Bow = {
		DrawTime = 1, -- seconds to full draw
		MinDraw = 0.25, -- part of a full draw needed to shoot
		DrawSlack = 0.1, -- seconds the server adds for network jitter
		MinSpeed = 90, -- studs per second at MinDraw
		MaxSpeed = 220, -- at full draw
		Gravity = 40, -- studs per second squared
		Range = 250, -- studs flown
		MaxFlight = 6, -- seconds
		Pierce = 1, -- bubbles one arrow can pop
		MaxPierce = 4,
		Step = 1 / 60, -- seconds per simulation step
		Forgiveness = 0.15,
		HitPadding = 0.75,
		ResultRadius = 300,
		ArrowPool = 24,
		ArrowSize = Vector3.new(0.25, 0.25, 3),
		ArrowColor = Color3.fromRGB(150, 220, 255),
		TouchHoldSeconds = 0.15, -- a finger held still this long starts the draw
		TouchSlidePixels = 12, -- one that slides this far first turns the camera
	},

	-- Equipping: how long to wait for the weld to the hand, and how
	-- many times to try before leaving the weapon in the backpack.
	GripCheck = 0.25,
	GripTries = 8,

	-- The quiver worn on the back by anyone who owns the Sky Bow:
	-- ServerStorage[ModelName], built by assets/weapons/quiver/quiver_setup.luau with
	-- a RootPart at the centre of the torso it is welded to.
	Quiver = {
		ModelName = "ArcherQuiver",
		RootName = "RootPart",
		WornName = "Quiver", -- name of the worn copy in the character
		-- The body the straps were made for, from its UpperTorso's centre: the
		-- chest, the back and the shoulders' top (its R15 attachments), and its
		-- width. They are stretched to each wearer so they lie on the body.
		Straps = {
			Prefix = "Quiver_Strap", -- the parts that stretch; the pack does not
			Front = -0.387,
			Back = 0.463,
			Top = 0.77,
			Width = 1.271,
		},
	},

	-- The bow's crosshair: a frame round the middle, and two arrows that slide
	-- in as the bow is drawn and lock when it is full. Pictures in assets/ui.
	DrawHud = {
		Frame = "rbxassetid://125562737133200",
		Arrow = "rbxassetid://120183277485159", -- points right
		FrameSize = Vector2.new(36, 32),
		ArrowSize = Vector2.new(5, 8),
		ArrowAt = 16, -- px from the middle to each arrow once locked
		Travel = 10, -- px further out they start
		Color = Color3.fromRGB(255, 255, 255),
		LockColor = Color3.fromRGB(255, 30, 110),
		-- The lock: the arrows bite inwards and spring back, the frame squeezes
		-- and settles, and a copy of it bursts outwards and fades.
		Bite = 3, -- px past their resting place
		Squeeze = 0.78,
		ArrowPop = 1.7,
		SnapSeconds = 0.35,
		BurstScale = 1.8,
		BurstSeconds = 0.3,
	},

	-- The gun's crosshair: its two thick bars are a tank of shots that drains
	-- from both ends and fills again. The picture is in assets/ui. It is drawn
	-- as wide as the bow's.
	ChargeHud = {
		PhoneScale = 0.68,
		Frame = "rbxassetid://95251406131631",
		FrameSize = Vector2.new(31, 31),
		TankY = 13.8, -- px from the middle to each bar
		TankSize = Vector2.new(14, 3),
		LowFraction = 0.3,
		Fill = Color3.fromRGB(0, 229, 255),
		Low = Color3.fromRGB(255, 90, 60),
	},

	-- The GILL-O-WATT running dry (seen by its holder only).
	EmptyFx = {
		GlowParts = {
			"Barrel",
			"GlowCore",
			"EnergyRing1",
			"EnergyRing2",
			"AntennaTip_L",
			"AntennaTip_R",
		},
		DimColor = Color3.fromRGB(35, 50, 40),
		SacParts = { "SideOrgan", "OrganShell" },
		SacScale = 0.65, -- size of a drained sac
		DeflateTime = 0.35,
		Droop = 25, -- degrees the gun sags
		ShakeDegrees = 0, -- off: it read as extra recoils after the last shot
		ShakeTime = 0.06, -- seconds per swing
		Shakes = 5,
		ChokeVolume = 0.8,
	},

	-- Aiming (client only).
	AimRange = 5000, -- studs the aim ray reaches; further than any weapon shoots
	TouchShootFrom = 0.5, -- on touch, taps right of this share of the screen shoot
	TouchAssistDegrees = 5, -- on touch, a bubble this close to the crosshair is aimed at
	Aim = {
		Shoulder = Vector3.new(2, 0.5, 0), -- studs the camera moves while aiming
		ShoulderSmooth = 0.06, -- seconds to settle there
		ShoulderSnap = 0.01, -- close enough to call settled
		WallMargin = 0.5, -- studs the camera keeps from a wall beside it
		FirstPersonDistance = 1, -- camera this near the head is first person
		InvisibleFrom = 0.95, -- parts this transparent don't stop the aim
		MaxInvisible = 12, -- of them one look may pass through
		SkipStuds = 0.05, -- step past each one's surface
		TouchTurnSeconds = 0.6, -- the body stays turned this long after a shot
		GunSmooth = 0.05, -- seconds for the GILL-O-WATT's arm to raise
		GunMaxTurn = 100, -- degrees the arm may swing to point it
		MouseHint = "Hold RIGHT CLICK to aim",
		GamepadHint = "Hold L2 to aim",
	},
	Crosshair = {
		ScopeSize = 44, -- px, the laser scope ring
		ScopeColor = Color3.fromRGB(190, 240, 255),
		Thickness = 3,
		Outline = 1,
		Color = Color3.fromRGB(255, 255, 255),
		TargetColor = Color3.fromRGB(90, 255, 110), -- on a bubble in range
		OutlineColor = Color3.fromRGB(30, 20, 50),
		HintPosition = UDim2.new(0.5, 0, 0.5, -100),
		HintSize = UDim2.fromOffset(400, 30),
		HintTextSize = 24,
		HintSeconds = 1.5,
	},
	-- Tool names in ServerStorage.Weapons, where they differ from the id. The
	-- GILL-O-WATT keeps the id "BubbleBlaster", which saved profiles hold.
	Templates = {
		BubbleBlaster = "GillOWatt",
		SkyBow = "FantasyBow", -- Config.SkyBow.Template
	} :: { [string]: string },

	-- Placeholder Tools, built when ServerStorage.Weapons has no template.
	Looks = {
		BubbleBlaster = {
			size = Vector3.new(0.6, 0.8, 2),
			color = Color3.fromRGB(255, 120, 200),
		},
		SkyBow = {
			size = Vector3.new(0.3, 3.6, 0.6),
			color = Color3.fromRGB(120, 200, 255),
		},
	},
}
