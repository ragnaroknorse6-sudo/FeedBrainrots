--!strict
-- What one bubble looks like, from its creature id and seed. Pure: reads
-- only Config (frozen data), so every client builds the same bubble.
--
--   forBubble(creatureId, seed) -> { skin, flight }
--
-- skin comes from the creature's bubbleSkin (Config.BubbleSkins).
-- flight holds every size, timing and strength number, rolled from the
-- seed alone. The creature id is taken in so the fairness test can prove
-- that flight never changes with what is inside: it must not be used for
-- flight, and rarity must never be read here.

local BubblePath = require(script.Parent.BubblePath)
local Config = require(script.Parent.Parent.Config)
local Types = require(script.Parent.Parent.Types)

type BubbleSkin = Types.BubbleSkin

export type Flight = {
	diameter: number, -- shell, studs
	lifetime: number, -- seconds from spawn to expiry
	glowBrightness: number,
	glowRange: number,
	creatureYaw: number, -- radians, which way the creature faces at spawn
	creatureBobPhase: number, -- radians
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

function BubbleSpec.skin(creatureId: string): BubbleSkin
	local def = Config.Creatures[creatureId]
	assert(def, `BubbleSpec: unknown creature {creatureId}`)
	local skin = Config.BubbleSkins[def.bubbleSkin]
	assert(skin, `BubbleSpec: {creatureId} has unknown bubbleSkin {def.bubbleSkin}`)
	return skin
end

function BubbleSpec.flight(seed: number): Flight
	local rng = Random.new(seed + FLIGHT_STREAM)
	return {
		diameter = LOOK.Diameter * (1 + LOOK.DiameterJitter * rng:NextNumber(-1, 1)),
		lifetime = BubblePath.lifetime(PATH),
		glowBrightness = LOOK.GlowBrightness,
		glowRange = LOOK.GlowRange,
		creatureYaw = rng:NextNumber(0, TAU),
		creatureBobPhase = rng:NextNumber(0, TAU),
		wobblePhase = rng:NextNumber(0, TAU),
	}
end

function BubbleSpec.forBubble(creatureId: string, seed: number): Spec
	return {
		skin = BubbleSpec.skin(creatureId),
		flight = BubbleSpec.flight(seed),
	}
end

return BubbleSpec
