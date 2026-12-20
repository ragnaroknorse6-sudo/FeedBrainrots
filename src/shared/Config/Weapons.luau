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
