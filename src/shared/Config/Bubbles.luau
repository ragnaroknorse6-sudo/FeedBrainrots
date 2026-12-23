--!strict
-- Bubble Catch (part 1). Every few seconds a Bubble Generator fires a wave:
-- a short burst of bubbles. A bubble leaves the generator's nozzle sideways,
-- rises to its full height, hovers, then fades out. It never pops on its own.
-- Its look is a random skin (Config.BubbleSkins); what it gives is rolled
-- when it is popped (Config.Pop).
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
	BurstMin = 24, -- bubbles per wave
	BurstMax = 24,
	BurstSpacing = 0.4, -- seconds between bubbles in a wave
	PoolRefreshSeconds = 60, -- how often limited-time creatures are rechecked
	MaxLive = 144, -- bubbles out at once, shared by every generator on the server

	-- Events change only these multipliers. The key is the event id in the
	-- ReplicatedStorage attribute EventId (set by EventService, step 3.4).
	-- interval multiplies the wait between waves, burst the bubble count.
	-- Built from Config.Events (one source for every event effect).
	EventMultipliers = require(script.Parent.Events).BubbleMultipliers,
	DebugStormEventId = "BubbleStorm", -- the event the debug panel's storm button toggles

	-- A bubble only pops for a player standing within this many studs (flat)
	-- of the centre of the generator that made it.
	PopRadius = 110,
	PopRadiusWarnSeconds = 3, -- at most one "too far" toast this often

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
	},

	-- Built by the server only for an arena whose GeneratorSpawnPoint has no
	-- tagged generator, standing on that point.
	-- Plain parts, about 20 studs tall, following the contract above.
	PlaceholderGenerator = {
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
		RiseTime = 18, -- seconds from the nozzle to the top
		RiseHeight = 40, -- studs above the nozzle: low enough to aim without looking straight up
		HoverTime = 30, -- seconds at the top
		FadeTime = 1.5, -- seconds fading out, then it is gone
		Distance = 150, -- studs travelled out on the way up: spread wide so shots are shallow
		DistanceJitter = 0.25, -- +/- fraction of Distance per bubble
		SpreadDegrees = 180, -- +/- turn from the nozzle's aim (180 = any way)
		BobAmplitude = 0.75, -- studs up and down
		BobPeriod = 3, -- seconds per bob
		WobbleAmplitude = 1.5, -- studs side to side
		WobblePeriod = 5, -- seconds per wobble
	},

	-- Bubble look, the same for every bubble (skins add only colour and
	-- pattern). Sizes marked "x d" are fractions of the shell diameter.
	Look = {
		Diameter = 14, -- studs
		DiameterJitter = 0.1, -- +/- fraction, rolled from the bubble's seed
		ShellMaterial = Enum.Material.SmoothPlastic,
		ShellTransparency = 0.6,
		ShellReflectance = 0.35,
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
	},

	-- The hint around an aura bubble, by style name (Config.Pop.AuraStyles
	-- says which bubbles get one). Sizes "x d" are fractions of the diameter.
	Auras = {
		GoldPulse = {
			color = Color3.fromRGB(255, 200, 40),
			haloScale = 1.3, -- x d
			haloTransparency = 0.7,
			pulse = 0.15, -- transparency swing either side
			pulsePeriod = 1.2, -- seconds
			lightBrightness = 4,
			lightRange = 16,
			hueCycleSeconds = 0, -- 0 = keep the colour
			orbitCount = 0, -- sparkles circling the bubble
			orbitSize = 0, -- x d
			orbitRadius = 0, -- x d
			orbitDegreesPerSecond = 0,
		},
		RainbowSwirl = {
			color = Color3.fromRGB(255, 80, 200),
			haloScale = 1.3,
			haloTransparency = 0.7,
			pulse = 0.1,
			pulsePeriod = 0.8,
			lightBrightness = 4,
			lightRange = 16,
			hueCycleSeconds = 2.5,
			orbitCount = 5,
			orbitSize = 0.12,
			orbitRadius = 0.85,
			orbitDegreesPerSecond = 160,
		},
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
		FireSoundId = "rbxassetid://9119669074", -- Pro Sound Effects suction pop; "" = silent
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
