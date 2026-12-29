--!strict
-- Colours and shapes of the creature effects. Recipes say what happens;
-- this file says what it is made of.
--
-- Motif, Bit, Print and Sigil are the shapes a recipe asks for by role:
--   Motif  the line's own shape      Bit    a small one to scatter
--   Print  left behind by a step     Sigil  drawn on the ground
-- A mutation replaces the colours, Motif and Bit of every effect, so each effect
-- is built once and works for all of them.

export type Look = {
	primary: Color3,
	secondary: Color3,
	accent: Color3,
	motif: string,
	bit: string,
}
export type Line = Look & { print: string, sigil: string, name: string, words: string }

local hex = Color3.fromHex

local Lines: { [string]: Line } = {
	LunarDrakino = {
		name = "Lunar Drakino",
		words = "stars",
		primary = hex("#4A6BFF"),
		secondary = hex("#BFE6FF"),
		accent = hex("#FFD45A"),
		motif = "Star5",
		bit = "Star4",
		print = "Paw",
		sigil = "StarSigil",
	},
	NebulaBloom = {
		name = "Nebula Bloom",
		words = "petals",
		primary = hex("#2E9BFF"),
		secondary = hex("#A8ECFF"),
		accent = hex("#FF8AD0"),
		motif = "Petal",
		bit = "Bubble",
		print = "RingThin",
		sigil = "FlowerSigil",
	},
	Cometclaw = {
		name = "Cometclaw",
		words = "snowflakes",
		primary = hex("#4FC8FF"),
		secondary = hex("#B4ECFF"),
		accent = hex("#FFB02E"),
		motif = "Snowflake",
		bit = "IceSpike",
		print = "ClawPrint",
		sigil = "SnowSigil",
	},
}

local function look(primary: string, secondary: string, accent: string, motif: string, bit: string)
	return {
		primary = hex(primary),
		secondary = hex(secondary),
		accent = hex(accent),
		motif = motif,
		bit = bit,
	}
end

local Mutations: { [string]: Look } = {
	Overgrown = look("#6FBF3A", "#C8FF4A", "#FF7FB6", "Leaf", "Petal"),
	Gilded = look("#FFC428", "#FFF3B0", "#D4123C", "Coin", "Star4"),
	Toxic = look("#A6FF1F", "#F4FF3A", "#8A3FD1", "Slime", "Bubble"),
	Ancient = look("#2FE0D0", "#E9E2D0", "#C99A5A", "Rune", "Ember"),
	Frozen = look("#5BB8FF", "#F4FCFF", "#8CFFD6", "IceSpike", "Snowflake"),
	Mecha = look("#2FE6FF", "#EEF3F8", "#FF7A1A", "Gear", "Bolt"),
	Voidtouched = look("#8A2BE2", "#FF2BD6", "#FF2BD6", "Eye", "Crack"),
	Cosmic = look("#6A3CFF", "#35F2E0", "#FF6FAE", "Planet", "Star4"),
	Prismatic = look("#FF5AD8", "#FFFFFF", "#5AE4FF", "Prism", "Star4"),
	Celestial = look("#FFD87A", "#FFF8EA", "#FFB3A0", "Feather", "Star4"),
	Genesis = look("#50E1AA", "#FFF0A0", "#FF8C70", "Cell", "Leaf"),
	Supernova = look("#FF7A1F", "#FFFBE8", "#D9230F", "Ember", "Flame"),
	Eclipse = look("#DCE4F2", "#FFFDF0", "#E8B84A", "Crescent", "Star4"),
	Nebula = look("#A55AF0", "#FFC4EC", "#FF6EC7", "Silk", "Star4"),
	Singularity = look("#FF9A3C", "#FFF1D6", "#5B7BFF", "Vortex", "Spark"),
}

return { Lines = Lines, Mutations = Mutations }
