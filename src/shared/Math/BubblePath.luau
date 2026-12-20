--!strict
-- Where a bubble is (Bubble Catch). Pure: no instances, no clock, no shared
-- state. The same inputs always give the same position, so the server and
-- every client work out where a bubble is from what was known when it
-- spawned (origin, spawn time, seed) instead of streaming positions.
--
--   position(origin, spawnTime, seed, now, tuning) -> Vector3
--
-- origin is the generator's Nozzle CFrame at launch. t = now - spawnTime,
-- clamped to 0 (before spawning the bubble sits at the nozzle).
--
-- Rise (0 <= t < RiseTime): leaves the nozzle horizontally, along its
-- LookVector turned by up to +/-SpreadDegrees, and climbs to RiseHeight above
-- the launch point, swaying side to side. It travels about Distance out,
-- slowing to a stop. A nozzle pointing straight up has no forward direction,
-- so any direction inside the spread around world -Z is used (SpreadDegrees
-- 180 = all round).
--
-- Hover (HoverTime): stays at the top, bobbing and swaying.
--
-- Fade (FadeTime): still hovering while the client fades it out (fadeAlpha).
--
-- Expiry: at RiseTime + HoverTime + FadeTime (lifetime()).
--
-- The seed picks everything that varies per bubble, always in the same
-- order. Nothing here knows what is inside the bubble: every creature and
-- rarity flies from the same distribution. For per-frame use, call launch()
-- once per bubble and positionAt() each frame; position() does both.

export type Tuning = {
	RiseTime: number,
	RiseHeight: number,
	HoverTime: number,
	FadeTime: number,
	Distance: number,
	DistanceJitter: number,
	SpreadDegrees: number,
	BobAmplitude: number,
	BobPeriod: number,
	WobbleAmplitude: number,
	WobblePeriod: number,
}

-- Everything about one bubble's path that doesn't change with time.
export type Launch = {
	origin: Vector3, -- nozzle position
	direction: Vector3, -- unit, horizontal: where it heads
	side: Vector3, -- unit, horizontal, at right angles to direction
	distance: number, -- studs travelled out by the top of the rise
	bobPhase: number, -- radians
	wobblePhase: number, -- radians
}

local TAU = 2 * math.pi
local FALLBACK_AIM = Vector3.new(0, 0, -1) -- for a nozzle aimed straight up or down

local BubblePath = {}

-- Errors if a tuning value would break the maths (divide by zero, a
-- negative range). Call once when the tuning is loaded.
function BubblePath.validate(tuning: Tuning)
	assert(tuning.RiseTime > 0, "BubblePath: RiseTime must be > 0")
	assert(tuning.RiseHeight >= 0, "BubblePath: RiseHeight must be >= 0")
	assert(tuning.HoverTime >= 0, "BubblePath: HoverTime must be >= 0")
	assert(tuning.FadeTime > 0, "BubblePath: FadeTime must be > 0")
	assert(tuning.Distance >= 0, "BubblePath: Distance must be >= 0")
	assert(tuning.BobPeriod > 0, "BubblePath: BobPeriod must be > 0")
	assert(tuning.WobblePeriod > 0, "BubblePath: WobblePeriod must be > 0")
end

-- Seconds from spawn until the bubble is gone.
function BubblePath.lifetime(tuning: Tuning): number
	return tuning.RiseTime + tuning.HoverTime + tuning.FadeTime
end

function BubblePath.isExpired(spawnTime: number, now: number, tuning: Tuning): boolean
	return now - spawnTime >= BubblePath.lifetime(tuning)
end

-- 0 while solid, rising to 1 over the last FadeTime seconds.
function BubblePath.fadeAlpha(tuning: Tuning, t: number): number
	return math.clamp((t - tuning.RiseTime - tuning.HoverTime) / tuning.FadeTime, 0, 1)
end

function BubblePath.launch(origin: CFrame, seed: number, tuning: Tuning): Launch
	local rng = Random.new(seed)

	local look = origin.LookVector
	local aim = Vector3.new(look.X, 0, look.Z)
	aim = if aim.Magnitude > 1e-6 then aim.Unit else FALLBACK_AIM
	local turn = math.rad(tuning.SpreadDegrees) * rng:NextNumber(-1, 1)
	local cosT, sinT = math.cos(turn), math.sin(turn)
	-- Turn `aim` about +Y by `turn` (right-handed, same as CFrame.Angles).
	local direction = Vector3.new(aim.X * cosT + aim.Z * sinT, 0, -aim.X * sinT + aim.Z * cosT)

	local distance = tuning.Distance * (1 + tuning.DistanceJitter * rng:NextNumber(-1, 1))
	local bobPhase = rng:NextNumber(0, TAU)
	local wobblePhase = rng:NextNumber(0, TAU)

	return {
		origin = origin.Position,
		direction = direction,
		side = Vector3.new(-direction.Z, 0, direction.X),
		distance = distance,
		bobPhase = bobPhase,
		wobblePhase = wobblePhase,
	}
end

-- Position `t` seconds after spawning. Allocates nothing (Vector3 is a value).
function BubblePath.positionAt(launch: Launch, tuning: Tuning, t: number): Vector3
	t = math.max(t, 0)
	local s = math.min(t / tuning.RiseTime, 1)
	-- Zero slope at both ends: no upward speed at the nozzle or at the top.
	local ease = s * s * (3 - 2 * s)
	-- Fast out of the nozzle, stopping at the top.
	local out = launch.distance * (1 - (1 - s) * (1 - s))
	local bob = tuning.BobAmplitude * math.sin(TAU * t / tuning.BobPeriod + launch.bobPhase)
	local wobble = tuning.WobbleAmplitude
		* math.sin(TAU * t / tuning.WobblePeriod + launch.wobblePhase)
	return launch.origin
		+ launch.direction * out
		+ launch.side * (wobble * ease)
		+ Vector3.new(0, tuning.RiseHeight * ease + bob * ease, 0)
end

function BubblePath.position(
	origin: CFrame,
	spawnTime: number,
	seed: number,
	now: number,
	tuning: Tuning
): Vector3
	return BubblePath.positionAt(BubblePath.launch(origin, seed, tuning), tuning, now - spawnTime)
end

return BubblePath
