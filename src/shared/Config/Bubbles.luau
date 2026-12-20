--!strict
-- Bubble Catch (part 1). Every few seconds a Bubble Generator fires a wave:
-- a short burst of bubbles, each holding a creature. A bubble arcs out of
-- the generator's nozzle, then drifts and wobbles at catching height until
-- it expires. Which rarity a bubble holds uses Config.Rarities spawnWeight;
-- its look comes from the creature's bubbleSkin (Config.BubbleSkins).
--
-- RULE: nothing in this table may depend on rarity. Size, speed, height,
-- lifetime and glow come from one distribution for every bubble, so a
-- bubble's look never gives its rarity away (BubbleSpec.spec checks this).
--
-- Server: BubbleService. Client: BubbleController (bubbles),
-- GeneratorController (machine animation), WaveHudController (countdown).
-- Path maths: shared/Math/BubblePath. Per-bubble look: shared/Math/BubbleSpec.
return {
	-- Waves ------------------------------------------------------------------
	WaveIntervalMin = 20, -- seconds from one wave's end to the next wave firing
	WaveIntervalMax = 35,
	BurstMin = 3, -- bubbles per wave
	BurstMax = 6,
	BurstSpacing = 0.4, -- seconds between bubbles in a wave
	MaxLive = 20, -- a bubble is skipped while this many are out

	-- Events change only these multipliers. The key is the event id in the
	-- ReplicatedStorage attribute EventId (set by EventService, step 3.4).
	-- interval multiplies the wait between waves, burst the bubble count.
	EventMultipliers = {
		BubbleStorm = { interval = 0.35, burst = 2 },
	},
	DebugStormEventId = "BubbleStorm", -- the event the debug panel's storm button toggles

	-- Generators -------------------------------------------------------------
	-- Model contract, so a Blender model can be dropped in with no code change:
	-- a Model tagged GeneratorTag, PrimaryPart named Base, an Attachment named
	-- Nozzle anywhere inside (bubbles launch along its LookVector), and
	-- optional parts named Dome, Lid and Gauge for the animation. A missing
	-- optional part just skips its part of the animation.
	Generator = {
		Tag = "BubbleGenerator",
		BaseName = "Base",
		NozzleName = "Nozzle",
		DomeName = "Dome",
		LidName = "Lid",
		GaugeName = "Gauge",
		IdAttribute = "GeneratorId", -- set by the server, read by clients
		Pick = "RoundRobin", -- which generator fires each wave: "RoundRobin" or "Random"
	},

	-- Built by the server only when no tagged generator is in Workspace.
	-- Plain parts, about 20 studs tall, following the contract above.
	PlaceholderGenerator = {
		Position = Vector3.new(0, 0, -30), -- ground point under its centre
		BaseSize = Vector3.new(3, 14, 14), -- cylinder (X is its height)
		BodySize = Vector3.new(11, 9, 9), -- cylinder (X is its height)
		DomeDiameter = 9,
		LidSize = Vector3.new(1.5, 4, 4), -- cylinder (X is its height)
		GaugeSize = Vector3.new(3, 4, 0.6),
		BaseColor = Color3.fromRGB(70, 74, 88),
		BodyColor = Color3.fromRGB(255, 140, 190),
		DomeColor = Color3.fromRGB(170, 230, 255),
		DomeTransparency = 0.35,
		LidColor = Color3.fromRGB(255, 214, 90),
		GaugeColor = Color3.fromRGB(40, 40, 48),
	},

	-- Creature models are copied here (ReplicatedStorage) so clients can show
	-- them inside bubbles. They carry no rarity.
	CreatureModelsFolder = "CreatureModels",

	-- Flight, read by BubblePath (see that module for what each number does).
	Path = {
		ArcTime = 2.5, -- seconds from the nozzle to drift height
		ArcDistance = 40, -- studs travelled out during the arc
		ArcDistanceJitter = 0.25, -- +/- fraction of ArcDistance per bubble
		ArcHeight = 10, -- studs the arc bulges above a straight line
		ArcHeightJitter = 0.2, -- +/- fraction of ArcHeight per bubble
		SpreadDegrees = 180, -- +/- turn from the nozzle's aim (180 = any way)
		DriftHeight = 6, -- world Y the bubble floats at
		DriftTime = 20, -- seconds of drifting before it expires
		DriftSpeedMin = 0.4, -- studs/s, slow wander in a random direction
		DriftSpeedMax = 1.2,
		GlideDecay = 2, -- 1/s: how fast the arc's sideways speed fades
		SettleDecay = 5, -- 1/s: how fast the arc's downward speed fades
		BobAmplitude = 0.75, -- studs up and down
		BobPeriod = 3, -- seconds per bob
		WobbleAmplitude = 1.2, -- studs side to side
		WobblePeriod = 5, -- seconds per wobble
	},

	-- Bubble look, the same for every bubble (skins add only colour and
	-- pattern). Sizes marked "x d" are fractions of the shell diameter.
	Look = {
		Diameter = 6, -- studs
		DiameterJitter = 0.1, -- +/- fraction, rolled from the bubble's seed
		ShellMaterial = Enum.Material.SmoothPlastic,
		ShellTransparency = 0.6,
		ShellReflectance = 0.35,
		CreatureFill = 0.62, -- creature's largest side = this x d
		CreatureBobAmplitude = 0.04, -- x d
		CreatureBobPeriod = 2.2, -- seconds
		CreatureTurnSpeed = 25, -- degrees per second, slow turn inside
		HighlightSize = 0.16, -- x d, the white specular blob
		HighlightOffset = Vector3.new(-0.2, 0.3, -0.2), -- x d from the centre
		HighlightTransparency = 0.25,
		GlowBrightness = 1.5, -- inner light, same for every bubble
		GlowRange = 7, -- studs
		PatternPartSize = 0.09, -- x d
		PatternTransparency = 0.1,
		DotCount = 10,
		StripeBands = 2,
		StripeSegments = 10,
		SwirlCount = 12,
		StarCount = 6,
		SparkleTexture = "", -- placeholder: "" keeps Roblox's default particle
		PlaceholderCreatureColor = Color3.fromRGB(235, 235, 235),
		PlaceholderCreatureSize = Vector3.new(2, 2, 2), -- before fitting
	},

	-- Sparkle styles a skin can pick.
	Sparkles = {
		Glitter = {
			rate = 8,
			lifetime = 0.8,
			size = 0.25,
			speed = 1.5,
			rise = 0,
			lightEmission = 1,
		},
		Twinkle = { rate = 3, lifetime = 1.6, size = 0.5, speed = 0.3, rise = 0, lightEmission = 1 },
		Fizz = { rate = 10, lifetime = 1, size = 0.15, speed = 0.4, rise = 4, lightEmission = 0.6 },
	},

	-- Wobble styles a skin can pick (how the shell moves, not the path).
	-- tilt rocks about the bubble's X (Rock) or Z (Sway) axis.
	Wobbles = {
		Rock = {
			tiltDegrees = 10,
			tiltAxis = "X",
			period = 2.6,
			spinDegreesPerSecond = 0,
			bounce = 0,
		},
		Sway = {
			tiltDegrees = 10,
			tiltAxis = "Z",
			period = 3.2,
			spinDegreesPerSecond = 0,
			bounce = 0,
		},
		Spin = {
			tiltDegrees = 0,
			tiltAxis = "X",
			period = 1,
			spinDegreesPerSecond = 35,
			bounce = 0,
		},
		Bounce = {
			tiltDegrees = 0,
			tiltAxis = "X",
			period = 1.4,
			spinDegreesPerSecond = 0,
			bounce = 0.06,
		},
	},

	-- Generator animation (client only).
	GeneratorFx = {
		WindupTime = 2, -- seconds of windup before the first bubble
		CooldownTime = 1.5, -- seconds to settle after the last bubble
		IdleBobAmplitude = 0.25, -- studs, Dome and Lid
		IdleBobPeriod = 3,
		GlowColor = Color3.fromRGB(150, 225, 255),
		GlowRange = 18,
		GlowIdleMin = 0.4, -- light brightness while idle (pulses)
		GlowIdleMax = 1.2,
		GlowIdlePeriod = 2.5,
		GlowWindupMax = 6, -- brightness at the end of windup
		ShakeAmplitude = 0.3, -- studs, at the end of windup
		GaugeEmptyColor = Color3.fromRGB(40, 40, 48),
		GaugeFullColor = Color3.fromRGB(255, 90, 90),
		SteamBurst = 25, -- particles when windup starts
		SteamRate = 30, -- particles/s during windup
		SteamColor = Color3.fromRGB(240, 240, 255),
		SteamSize = 1.2,
		SteamLifetime = 1.2,
		SteamSpeed = 8,
		RecoilDistance = 0.8, -- studs the Lid (or Dome) kicks per bubble
		RecoilTime = 0.25,
		FlashBrightness = 10,
		FlashTime = 0.15,
		FireSoundId = "", -- placeholder: "" plays no pop sound
		FireSoundVolume = 0.6,
	},

	-- Wave HUD (client only).
	Hud = {
		TopOffset = 70, -- pixels from the top of the screen
		LabelSize = Vector2.new(260, 34),
		ArrowSize = 34,
		TextSize = 24,
		TextColor = Color3.fromRGB(255, 255, 255),
		StrokeColor = Color3.fromRGB(30, 30, 50),
		IncomingText = "Bubbles incoming!",
	},
}
