--!strict
-- What one bubble looks like, from its skin and seed. Pure: reads only Config
-- (frozen data), so every client builds the same bubble.
--
--   forBubble(skinId, seed) -> { skin, flight }
--
-- flight holds every size, timing and strength number, rolled from the seed
-- alone. Nothing here knows what is inside the bubble.

local BubblePath = require(script.Parent.BubblePath)
local Config = require(script.Parent.Parent.Config)
local Types = require(script.Parent.Parent.Types)

type BubbleSkin = Types.BubbleSkin

export type Flight = {
	diameter: number, -- shell, studs
	lifetime: number, -- seconds from spawn to expiry
	glowBrightness: number,
	glowRange: number,
	wobblePhase: number, -- radians, for the skin's shell wobble
}

export type Spec = {
	skin: BubbleSkin,
	flight: Flight,
}

local LOOK = Config.Bubbles.Look
local PATH = Config.Bubbles.Path
local TAU = 2 * math.pi
-- The path rolls Random.new(seed); flight uses a different stream so the
-- two sets of numbers are not tied together.
local FLIGHT_STREAM = 0x5EED

local BubbleSpec = {}

function BubbleSpec.skin(skinId: string): BubbleSkin
	local skin = Config.BubbleSkins[skinId]
	assert(skin, `BubbleSpec: unknown skin {skinId}`)
	return skin
end

function BubbleSpec.flight(seed: number): Flight
	local rng = Random.new(seed + FLIGHT_STREAM)
	return {
		diameter = LOOK.Diameter * (1 + LOOK.DiameterJitter * rng:NextNumber(-1, 1)),
		lifetime = BubblePath.lifetime(PATH),
		glowBrightness = LOOK.GlowBrightness,
		glowRange = LOOK.GlowRange,
		wobblePhase = rng:NextNumber(0, TAU),
	}
end

function BubbleSpec.forBubble(skinId: string, seed: number): Spec
	return {
		skin = BubbleSpec.skin(skinId),
		flight = BubbleSpec.flight(seed),
	}
end

return BubbleSpec
