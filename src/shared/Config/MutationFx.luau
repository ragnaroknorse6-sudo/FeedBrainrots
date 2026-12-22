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

local SPARKLE = "rbxasset://textures/particles/sparkles_main.dds"
local FIRE = "rbxasset://textures/particles/fire_main.dds"

return {
	Tag = "MutatedCreature", -- CollectionService, on the creature model
	Attribute = "Mutation",
	Announce = { Blazing = true, Rainbow = true } :: { [string]: boolean }, -- to the whole server

	Looks = {
		Golden = {
			color = Color3.fromRGB(255, 196, 40),
			blend = 0.8,
			material = Enum.Material.Metal,
			reflectance = 0.25,
			particle = { texture = SPARKLE, rate = 5, speed = 1, size = 0.5, rise = 0 },
		},
		Frozen = {
			color = Color3.fromRGB(130, 215, 255),
			blend = 0.7,
			material = Enum.Material.Ice,
			reflectance = 0.1,
			particle = { texture = SPARKLE, rate = 12, speed = 1, size = 0.35, rise = -3 },
		},
		Blazing = {
			color = Color3.fromRGB(255, 95, 20),
			blend = 0.7,
			reflectance = 0,
			particle = { texture = FIRE, rate = 16, speed = 2, size = 1.4, rise = 6 },
		},
		Rainbow = {
			color = Color3.fromRGB(255, 120, 230),
			blend = 0.65,
			reflectance = 0.05,
			rainbow = true,
			particle = { texture = SPARKLE, rate = 14, speed = 2, size = 0.6, rise = 1 },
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
	ChangeBurst = 40, -- extra particles when a creature mutates in view
}
