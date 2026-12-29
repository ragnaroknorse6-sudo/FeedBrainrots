--!strict
-- Server events (step 3.4). Every Interval seconds EventService picks one by
-- weight and runs it for Duration. Each event's effect is only the multipliers
-- in `modifiers` (read through Shared.Math.EventModifiers by Bubble, Speed,
-- Feed and Growth code) plus its client visual. Placeholder numbers to tune.
--
-- modifiers (all optional, 1 = no change):
--   bubbleInterval  wait between waves      bubbleBurst  bubbles per wave
--   rareOdds        spawn weight of rarities at RareMinOrder and up
--   walkSpeed       everyone's walk speed
--   mutation        { [mutationId]: chance multiplier }

export type Modifiers = {
	bubbleInterval: number?,
	bubbleBurst: number?,
	rareOdds: number?,
	walkSpeed: number?,
	mutation: { [string]: number }?,
}

export type EventDef = {
	displayName: string,
	weight: number, -- 0 = never picked (still forceable)
	modifiers: Modifiers,
	visual: string?, -- EventController effect key
	duration: number?, -- seconds; Duration if missing
	extra: boolean?, -- comes on top of the timetable: the next event is not put off
}

local Events: { [string]: EventDef } = {
	Rainstorm = {
		displayName = "Rainstorm",
		weight = 20,
		modifiers = {},
		visual = "Rainstorm",
	},
	GoldenHour = {
		displayName = "Golden Hour",
		weight = 20,
		modifiers = { mutation = { Gilded = 25 } },
		visual = "GoldenHour",
	},
	Snowstorm = {
		displayName = "Snowstorm",
		weight = 15,
		modifiers = { mutation = { Frozen = 20 }, walkSpeed = 0.8 },
		visual = "Snowstorm",
	},
	Heatwave = {
		displayName = "Heatwave",
		weight = 15,
		modifiers = { mutation = { Mecha = 20 } },
		visual = "Heatwave",
	},
	RainbowNight = {
		displayName = "Rainbow Night",
		weight = 15,
		modifiers = { mutation = { Prismatic = 20 } },
		visual = "RainbowNight",
	},
	LuckyBubbles = {
		displayName = "Lucky Bubbles",
		weight = 15,
		modifiers = { rareOdds = 3 },
	},
	BubbleStorm = {
		displayName = "Bubble Storm",
		weight = 10,
		modifiers = { bubbleInterval = 0.35, bubbleBurst = 2 },
	},
	BubbleParty = { -- started by a full pop meter (Config.Luck.Fever), which brings the luck
		displayName = "Bubble Party",
		weight = 0,
		modifiers = { bubbleInterval = 0.3, bubbleBurst = 2 },
		visual = "BubbleParty",
		duration = 90, -- as long as Config.Luck.Fever.Seconds
		extra = true,
	},
	BossBrainrot = {
		displayName = "Boss Brainrot",
		weight = 10, -- BossService (3.5)
		modifiers = {},
	},
}

-- Wave multipliers for BubbleWaves, built from the table above so there is one
-- source (Config.Bubbles.EventMultipliers points here).
local BubbleMultipliers: { [string]: { interval: number, burst: number } } = {}
for id, def in Events do
	local m = def.modifiers
	if m.bubbleInterval or m.bubbleBurst then
		BubbleMultipliers[id] = { interval = m.bubbleInterval or 1, burst = m.bubbleBurst or 1 }
	end
end

return {
	Events = Events,
	BubbleMultipliers = BubbleMultipliers,

	Interval = 15 * 60, -- seconds from one event's start to the next
	Duration = 3 * 60,
	FirstDelay = 60, -- seconds after server start before the first event
	RareMinOrder = 3, -- Config.Rarities order: Rare and up get rareOdds

	-- ReplicatedStorage attributes every client reads.
	IdAttribute = "EventId",
	EndsAtAttribute = "EventEndsAt", -- server time
	NextAtAttribute = "NextEventAt", -- server time

	-- Live-ops: who may force an event (AdminCommand). game.CreatorId always may.
	AdminUserIds = {} :: { number },
	AdminRate = 1,
	AdminBurst = 3,

	CheckSeconds = 0.25, -- between looks at the clock

	-- Client visuals (3.4c). Lighting changes are local and undone after.
	Visuals = {
		GoldenTint = Color3.fromRGB(255, 225, 150),
		GoldenBrightness = 0.05,
		HeatTint = Color3.fromRGB(255, 200, 170),
		HeatHaze = 3, -- Atmosphere.Haze during a heatwave
		SnowRate = 200, -- particles per second
		SnowArea = Vector3.new(120, 1, 120), -- the box above the camera
		SnowHeight = 40,
		SnowColor = Color3.fromRGB(240, 248, 255),
		SnowSpeed = NumberRange.new(10, 16),
		SnowLifetime = NumberRange.new(4, 5),
		SnowTint = Color3.fromRGB(215, 230, 255),
		RainRate = 500, -- drops per second
		RainColor = Color3.fromRGB(190, 215, 240),
		RainSpeed = NumberRange.new(75, 90),
		RainLifetime = NumberRange.new(0.8, 1),
		RainSize = 0.22,
		RainSquash = 5, -- drops are long and thin
		RainTint = Color3.fromRGB(195, 210, 230),
		RainBrightness = -0.05,
		RainHaze = 2.2,
		RainbowClockTime = 0, -- midnight
		RainbowCycleSeconds = 8, -- one trip around the hue wheel
		RainbowSaturation = 0.25, -- of the tint colour
		TweenSeconds = 2,
		PartyCycleSeconds = 6,
		PartySaturation = 0.12, -- of the tint colour
		PartyRate = 260, -- confetti per second
		PartySpeed = NumberRange.new(6, 10),
		PartyLifetime = NumberRange.new(5, 6),
		PartySize = 0.9,
		PartyHeight = 24, -- studs above the camera
		PartyColors = {
			Color3.fromRGB(255, 92, 138),
			Color3.fromRGB(255, 200, 60),
			Color3.fromRGB(80, 210, 160),
			Color3.fromRGB(90, 160, 255),
		},
		SnowParticleSize = 0.3,
	},

	-- The corner badge on a food picture: its weather, lit while it is on.
	FoodBadge = {
		Position = UDim2.fromOffset(2, 2),
		Size = UDim2.fromOffset(36, 14),
		TextSize = 9,
		Corner = 4,
		Color = Color3.fromRGB(45, 45, 55),
		TextColor = Color3.fromRGB(210, 210, 220),
		LitColor = Color3.fromRGB(255, 205, 60),
		LitTextColor = Color3.fromRGB(60, 40, 0),
		Text = {
			Rainstorm = "RAIN",
			GoldenHour = "GOLD",
			Snowstorm = "SNOW",
			Heatwave = "HEAT",
			RainbowNight = "NIGHT",
		} :: { [string]: string },
	},

	-- Countdown label (the full banner and HUD come with 4.2e).
	Hud = { LiveText = "%s: %s left", RefreshSeconds = 0.25 }, -- in the goal pill (Config.Hud.Goal)
}
