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
		Range = 5000, -- effectively unlimited: reaches any bubble in the world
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
		TouchCancelPixels = 20, -- a touch that moves this far is a camera drag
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
		Position = UDim2.new(0.5, 0, 1, -90),
		Size = UDim2.fromOffset(200, 16),
		Back = Color3.fromRGB(60, 40, 90),
		Fill = Color3.fromRGB(120, 200, 255),
		Corner = UDim.new(0, 8),
	},

	-- Charge bar, above the hotbar.
	ChargeHud = {
		Position = UDim2.new(0.5, 0, 1, -90),
		Size = UDim2.fromOffset(200, 16),
		Back = Color3.fromRGB(60, 40, 90),
		Fill = Color3.fromRGB(80, 245, 100),
		Refill = Color3.fromRGB(255, 120, 90), -- while recharging an empty tank
		Corner = UDim.new(0, 8),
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
	AimRange = 5000, -- studs the aim ray reaches (matches Blaster.Range)
	TouchAssistDegrees = 5, -- a tap this close to a bubble aims at it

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
