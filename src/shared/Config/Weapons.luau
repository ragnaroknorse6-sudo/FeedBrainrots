--!strict
-- Weapon base (step C1). Items, prices and names are in Config.Catalog. Fire
-- rate, magazine and draw numbers come with C2 and C3.

return {
	Default = "BubbleBlaster", -- held by a new player

	-- Shots. The client sends weapon, aim direction and time only.
	OriginHeight = 1.5, -- studs above the HumanoidRootPart, both sides
	MaxShotAge = 1, -- seconds a shot's time may lie in the past
	ClockSlack = 0.25, -- and in the future
	ShotRate = 8, -- messages per second (C2/C3 add each weapon's own rate)
	ShotBurst = 4,
	SafeRadius = 220, -- no shots from within this distance of the hub's centre
	LogShotsInStudio = true,

	-- Bubble Blaster (step C2). Upgrades come with E1.
	Blaster = {
		FireRate = 4, -- shots per second
		Burst = 2, -- shots that may arrive together after network jitter
		Range = 150,
		Magazine = 12,
		ReloadTime = 1.2,
		ReloadSlack = 0.1, -- the server takes a shot this early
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

	-- Draw meter, above the hotbar.
	DrawHud = {
		Position = UDim2.new(0.5, 0, 1, -90),
		Size = UDim2.fromOffset(200, 16),
		Back = Color3.fromRGB(60, 40, 90),
		Fill = Color3.fromRGB(120, 200, 255),
		Corner = UDim.new(0, 8),
	},

	-- Ammo counter and reload button, above the hotbar.
	AmmoHud = {
		Position = UDim2.new(0.5, 0, 1, -90),
		Gap = 8,
		LabelSize = UDim2.fromOffset(130, 40),
		ButtonSize = UDim2.fromOffset(110, 40),
		Color = Color3.fromRGB(60, 40, 90),
		Corner = UDim.new(0, 12),
	},

	-- Aiming (client only).
	AimRange = 400, -- studs the aim ray reaches
	TouchAssistDegrees = 5, -- a tap this close to a bubble aims at it

	-- Placeholder Tools, built when ServerStorage.Weapons has no Tool named
	-- after the id.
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
