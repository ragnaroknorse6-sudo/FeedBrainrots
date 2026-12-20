--!strict
-- Bubble skins: a shared pool of looks. Each creature in Config.Creatures
-- picks one by name (bubbleSkin), chosen by theme, never by tier. Every skin
-- that is used must be used by creatures of at least two rarity tiers, so a
-- skin never gives a bubble's rarity away (BubbleSpec.spec checks this).
-- Skins not yet used wait for future creatures.
--
-- tint / accent: the shell colour and the pattern and sparkle colour.
-- pattern: "Plain" | "Stripes" | "Dots" | "Swirl" | "Stars"
-- glow: inner light colour. sparkle: a key of Config.Bubbles.Sparkles.
-- wobble: a key of Config.Bubbles.Wobbles.

local Types = require(script.Parent.Parent.Types)

type BubbleSkin = Types.BubbleSkin

local BubbleSkins: { [string]: BubbleSkin } = {
	Sunset = {
		tint = Color3.fromRGB(255, 170, 110),
		accent = Color3.fromRGB(255, 90, 120),
		pattern = "Stripes",
		glow = Color3.fromRGB(255, 200, 120),
		sparkle = "Glitter",
		wobble = "Rock",
	},
	Cola = {
		tint = Color3.fromRGB(200, 120, 80),
		accent = Color3.fromRGB(255, 240, 220),
		pattern = "Dots",
		glow = Color3.fromRGB(255, 180, 120),
		sparkle = "Fizz",
		wobble = "Bounce",
	},
	Lime = {
		tint = Color3.fromRGB(160, 240, 110),
		accent = Color3.fromRGB(255, 255, 150),
		pattern = "Swirl",
		glow = Color3.fromRGB(200, 255, 150),
		sparkle = "Fizz",
		wobble = "Sway",
	},
	Lemon = {
		tint = Color3.fromRGB(255, 235, 110),
		accent = Color3.fromRGB(255, 150, 60),
		pattern = "Dots",
		glow = Color3.fromRGB(255, 240, 160),
		sparkle = "Twinkle",
		wobble = "Spin",
	},
	Ice = {
		tint = Color3.fromRGB(170, 225, 255),
		accent = Color3.fromRGB(255, 255, 255),
		pattern = "Stars",
		glow = Color3.fromRGB(190, 240, 255),
		sparkle = "Twinkle",
		wobble = "Sway",
	},
	Ocean = {
		tint = Color3.fromRGB(90, 170, 255),
		accent = Color3.fromRGB(140, 255, 230),
		pattern = "Swirl",
		glow = Color3.fromRGB(120, 200, 255),
		sparkle = "Glitter",
		wobble = "Spin",
	},
	Berry = {
		tint = Color3.fromRGB(200, 110, 255),
		accent = Color3.fromRGB(255, 120, 200),
		pattern = "Plain",
		glow = Color3.fromRGB(230, 160, 255),
		sparkle = "Glitter",
		wobble = "Bounce",
	},
	Peach = {
		tint = Color3.fromRGB(255, 200, 170),
		accent = Color3.fromRGB(255, 255, 255),
		pattern = "Plain",
		glow = Color3.fromRGB(255, 220, 200),
		sparkle = "Twinkle",
		wobble = "Rock",
	},
	Mint = {
		tint = Color3.fromRGB(150, 255, 210),
		accent = Color3.fromRGB(80, 200, 160),
		pattern = "Stripes",
		glow = Color3.fromRGB(180, 255, 220),
		sparkle = "Fizz",
		wobble = "Rock",
	},
	Bubblegum = {
		tint = Color3.fromRGB(255, 150, 210),
		accent = Color3.fromRGB(255, 255, 255),
		pattern = "Dots",
		glow = Color3.fromRGB(255, 180, 230),
		sparkle = "Glitter",
		wobble = "Bounce",
	},
	Grape = {
		tint = Color3.fromRGB(140, 100, 230),
		accent = Color3.fromRGB(200, 255, 120),
		pattern = "Stars",
		glow = Color3.fromRGB(170, 140, 255),
		sparkle = "Twinkle",
		wobble = "Spin",
	},
	Sky = {
		tint = Color3.fromRGB(200, 235, 255),
		accent = Color3.fromRGB(255, 230, 120),
		pattern = "Swirl",
		glow = Color3.fromRGB(220, 245, 255),
		sparkle = "Fizz",
		wobble = "Sway",
	},
}

return BubbleSkins
