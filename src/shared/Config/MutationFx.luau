--!strict
-- Mutation looks and announcements (steps 2.11b, 2.11c). Chances and income
-- multipliers are in Config.Mutations, label colours in Config.Collection.
-- Placeholders to tune.

export type Look = {
	color: Color3,
	blend: number, -- 0..1, how far each part's own colour moves to `color`
	material: Enum.Material?,
	reflectance: number,
	rainbow: boolean?, -- the colour cycles
	particle: { texture: string, rate: number, speed: number, size: number, rise: number }?,
}

export type Strength = { blend: number, rate: number, size: number }

local SPARKLE = "rbxasset://textures/particles/sparkles_main.dds"

return {
	Tag = "MutatedCreature", -- CollectionService, on the creature model
	Attribute = "Mutation",
	GlowAttribute = "MutationGlow", -- empowered: its food was first eaten in its weather
	Glow = { OutlineTransparency = 0.1, FillTransparency = 0.75 },
	Announce = { -- to the whole server
		Mecha = true,
		Voidtouched = true,
		Cosmic = true,
		Prismatic = true,
		Celestial = true,
	} :: { [string]: boolean },

	-- How strong a look is: 1 an egg, then Config.Stages.mutationStrength. Each
	-- multiplies that number of the look below.
	Strengths = {
		{ blend = 0.8, rate = 0.4, size = 0.7 },
		{ blend = 0.7, rate = 0.5, size = 0.7 },
		{ blend = 0.85, rate = 1, size = 1 },
		{ blend = 1, rate = 1.8, size = 1.4 },
	} :: { Strength },

	-- Eggs also get an outline in the mutation's colour, seen through the
	-- incubator, and bigger sparkles drawn in front of the shell.
	Egg = {
		OutlineTransparency = 0,
		ParticleSize = 3, -- times the size above
		ParticleRate = 2, -- times the rate above
	},

	-- Particles and labels use the brighter Config.Collection.MutationColors.

	Looks = {
		Overgrown = {
			color = Color3.fromRGB(85, 150, 55),
			blend = 0.75,
			material = Enum.Material.LeafyGrass,
			reflectance = 0,
			particle = { texture = SPARKLE, rate = 6, speed = 1, size = 0.4, rise = -1 },
		},
		Gilded = {
			color = Color3.fromRGB(255, 196, 40),
			blend = 0.8,
			material = Enum.Material.Metal,
			reflectance = 0.25,
			particle = { texture = SPARKLE, rate = 5, speed = 1, size = 0.5, rise = 0 },
		},
		Toxic = {
			color = Color3.fromRGB(150, 230, 30),
			blend = 0.8,
			material = Enum.Material.SmoothPlastic,
			reflectance = 0.15,
			particle = { texture = SPARKLE, rate = 12, speed = 1, size = 0.5, rise = 3 },
		},
		Frozen = {
			color = Color3.fromRGB(130, 215, 255),
			blend = 0.75,
			material = Enum.Material.Ice,
			reflectance = 0.1,
			particle = { texture = SPARKLE, rate = 12, speed = 1, size = 0.35, rise = -3 },
		},
		Ancient = {
			color = Color3.fromRGB(170, 150, 115),
			blend = 0.8,
			material = Enum.Material.Slate,
			reflectance = 0,
			particle = { texture = SPARKLE, rate = 6, speed = 0.5, size = 0.4, rise = 1 },
		},
		Mecha = {
			color = Color3.fromRGB(150, 160, 172),
			blend = 0.85,
			material = Enum.Material.DiamondPlate,
			reflectance = 0.2,
			particle = { texture = SPARKLE, rate = 6, speed = 3, size = 0.3, rise = -6 },
		},
		Voidtouched = {
			color = Color3.fromRGB(48, 22, 88),
			blend = 0.85,
			material = Enum.Material.SmoothPlastic,
			reflectance = 0.05,
			particle = { texture = SPARKLE, rate = 14, speed = 1, size = 0.6, rise = 2 },
		},
		Cosmic = {
			color = Color3.fromRGB(45, 45, 140),
			blend = 0.85,
			material = Enum.Material.Foil,
			reflectance = 0.1,
			particle = { texture = SPARKLE, rate = 16, speed = 1, size = 0.45, rise = 0 },
		},
		Prismatic = {
			color = Color3.fromRGB(255, 120, 230),
			blend = 0.65,
			material = Enum.Material.Foil,
			reflectance = 0.1,
			rainbow = true,
			particle = { texture = SPARKLE, rate = 14, speed = 2, size = 0.6, rise = 1 },
		},
		Celestial = {
			color = Color3.fromRGB(255, 246, 225),
			blend = 0.8,
			material = Enum.Material.SmoothPlastic,
			reflectance = 0.1,
			particle = { texture = SPARKLE, rate = 18, speed = 1, size = 0.6, rise = 2 },
		},
		Genesis = {
			color = Color3.fromRGB(80, 225, 170),
			blend = 0.85,
			material = Enum.Material.SmoothPlastic,
			reflectance = 0.15,
			particle = { texture = SPARKLE, rate = 14, speed = 1, size = 0.55, rise = 3 },
		},
		Supernova = {
			color = Color3.fromRGB(255, 130, 60),
			blend = 0.85,
			material = Enum.Material.Neon,
			reflectance = 0,
			particle = { texture = SPARKLE, rate = 18, speed = 3, size = 0.5, rise = 1 },
		},
		Eclipse = {
			color = Color3.fromRGB(35, 30, 55),
			blend = 0.85,
			material = Enum.Material.Metal,
			reflectance = 0.15,
			particle = { texture = SPARKLE, rate = 10, speed = 0.6, size = 0.6, rise = 0 },
		},
		Nebula = {
			color = Color3.fromRGB(150, 90, 210),
			blend = 0.85,
			material = Enum.Material.Foil,
			reflectance = 0.1,
			particle = { texture = SPARKLE, rate = 16, speed = 1, size = 0.7, rise = 1 },
		},
		Singularity = {
			color = Color3.fromRGB(18, 12, 28),
			blend = 0.85,
			material = Enum.Material.SmoothPlastic,
			reflectance = 0.05,
			particle = { texture = SPARKLE, rate = 20, speed = 0.5, size = 0.45, rise = -2 },
		},
	} :: { [string]: Look },

	-- Faces keep their own colours: parts whose name starts with one of these.
	KeepPrefixes = { "Eye", "Pupil", "Shine", "Mouth", "Teeth" },
	-- Parts with a baked texture ignore their colour, so models that have any
	-- get a tinted Highlight as well.
	HighlightTransparency = 0.6,
	RainbowSeconds = 4, -- one full colour cycle
	RainbowStep = 1 / 10, -- seconds between colour updates
	Range = 250, -- studs from the camera; further rainbows hold their colour
	Lifetime = NumberRange.new(0.8, 1.5),
	-- The full-screen moment for the owner (4.6d).
	Reveal = {
		FxKind = "Mutation",
		Seconds = 2.6,
		FadeSeconds = 0.25,
		DimTransparency = 0.4,
		DisplayOrder = 30, -- over open panels
		CameraFov = 30, -- degrees
		CameraDirection = Vector3.new(0.2, 0.2, -1), -- creatures face -Z
		SpinDegreesPerSecond = 140,
		ImageTint = 0.25, -- 0..1 toward the mutation's colour
		SubtitleText = "%s now earns %sx",
	},
	ChangeBurst = 40, -- extra particles when a creature mutates in view
}
