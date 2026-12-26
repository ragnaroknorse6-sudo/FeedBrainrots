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
		ReloadWindow = 10, -- seconds from the first shot to a free refill
		RechargeTime = 4, -- seconds an emptied tank takes to fill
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

	-- Draw meter, above the hotbar.
	DrawHud = {
		Above = 36, -- px over the item bar and the hype bar
		Size = UDim2.fromOffset(180, 10),
		Back = Color3.fromRGB(47, 82, 108),
		Fill = Color3.fromRGB(143, 208, 238),
		Corner = UDim.new(0, 8),
	},

	-- Shot dots in an arc under the crosshair.
	ChargeHud = {
		PhoneScale = 0.68,
		Radius = 25, -- px from the middle of the screen
		HalfAngle = 105, -- degrees each side of straight down
		DotSize = 4,
		DotEdge = 1,
		EdgeColor = Color3.fromRGB(12, 30, 46),
		EmptyColor = Color3.fromRGB(12, 30, 46),
		EmptyTransparency = 0.55,
		LowFraction = 0.3,
		Fill = Color3.fromRGB(0, 229, 255),
		Low = Color3.fromRGB(255, 176, 0),
		Refill = Color3.fromRGB(255, 59, 48), -- while recharging an empty tank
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
