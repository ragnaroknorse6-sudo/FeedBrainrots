--!strict
-- How the GILL-O-WATT creature moves (client only). Angles are degrees,
-- times seconds, distances studs. Sound ids are in Config.Sounds.

return {
	-- Distant players' guns: no idle past Near, nothing at all past Far.
	NearDistance = 60,
	FarDistance = 220,

	Idle = {
		BreathRate = 2.2, -- radians per second
		JawBreath = 2.5,
		TailRate = 1.6,
		TailSway = 7,
		TailCurl = 5,
		TailLag = 0.7, -- radians of delay per tail segment
		FinRate = 3.1,
		FinFlap = 15,
		StalkRate = 2.4,
		StalkSway = 8,
		BlinkMin = 1.8,
		BlinkMax = 5,
		BlinkTime = 0.16,
		LookMin = 0.9,
		LookMax = 2.6,
		LookAngle = 20,
		LookSpeed = 14, -- how fast the eyes settle
	},

	-- One shot. Must finish within 1 / Weapons.Blaster.FireRate.
	Fire = {
		Time = 0.22,
		Back = 0.14,
		Pitch = 7,
		JawChomp = 11,
		Trigger = 16,
		TailWhip = 16,
		FinFlare = 18,
		StalkWhip = 22,
		RingSlide = 0.07,
		RingDelay = 0.04, -- between the two rings
		FlashCount = 8,
	},

	Empty = {
		Below = 1, -- shots left that counts as empty
		Perk = 6, -- shots that count as recovered
		Gasp = 11,
		GaspRate = 8,
		TailDroop = 18,
		StalkDroop = 30,
		LidClosed = 0.45,
		Blend = 8, -- how fast it droops and recovers
		DrainTransparency = 0.25,
		BubbleRate = 14, -- tank bubbles per second while refilling
		PuffCount = 14,
	},

	Equip = {
		Time = 0.6,
		Stretch = 14, -- yawn
		TailUnfurl = 40,
		Roll = 18,
		EyePop = 0.25, -- part of the eye's size
	},

	Wiggle = { Time = 0.45, Roll = 8, Waves = 2, Tail = 14 },
	Celebrate = { Time = 1.4, Roll = 16, Waves = 4, Tail = 28, EyePop = 0.35, Sparkles = 30 },

	Effects = {
		Flash = Color3.fromRGB(130, 255, 140),
		Sparkle = Color3.fromRGB(255, 225, 90),
		Bubble = Color3.fromRGB(190, 255, 190),
		SoundMaxDistance = 80,
		SoundVolume = 0.6,
	},
}
