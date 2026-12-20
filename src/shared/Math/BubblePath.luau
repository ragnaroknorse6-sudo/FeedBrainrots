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
-- Arc (0 <= t < ArcTime): out of the nozzle along its LookVector, turned by
-- up to +/-SpreadDegrees, landing at DriftHeight about ArcDistance away. A
-- nozzle pointing straight up has no forward direction, so any direction
-- inside the spread around world -Z is used (SpreadDegrees 180 = all round).
-- Height is a straight line from the nozzle to DriftHeight plus a bulge of
-- ArcHeight at the middle.
--
-- Drift (t >= ArcTime): the arc's speed fades out (GlideDecay sideways,
-- SettleDecay up and down), the bubble wanders slowly in a seeded direction,
-- bobs up and down and wobbles side to side on gentle sines.
--
-- Expiry: at ArcTime + DriftTime (lifetime()).
--
-- The seed picks everything that varies per bubble, always in the same
-- order. Nothing here knows what is inside the bubble: every creature and
-- rarity flies from the same distribution. For per-frame use, call launch()
-- once per bubble and positionAt() each frame; position() does both.

export type Tuning = {
	ArcTime: number,
	ArcDistance: number,
	ArcDistanceJitter: number,
	ArcHeight: number,
	ArcHeightJitter: number,
	SpreadDegrees: number,
	DriftHeight: number,
	DriftTime: number,
	DriftSpeedMin: number,
	DriftSpeedMax: number,
	GlideDecay: number,
	SettleDecay: number,
	BobAmplitude: number,
	BobPeriod: number,
	WobbleAmplitude: number,
	WobblePeriod: number,
}

-- Everything about one bubble's path that doesn't change with time.
export type Launch = {
	origin: Vector3, -- nozzle position
	direction: Vector3, -- unit, horizontal: where the arc goes
	side: Vector3, -- unit, horizontal, at right angles to direction
	distance: number, -- studs travelled out during the arc
	height: number, -- arc bulge
	driftVelocity: Vector3, -- horizontal studs/s while drifting
	bobPhase: number, -- radians
	wobblePhase: number, -- radians
}

local TAU = 2 * math.pi
local FALLBACK_AIM = Vector3.new(0, 0, -1) -- for a nozzle aimed straight up or down

local BubblePath = {}

-- Errors if a tuning value would break the maths (divide by zero, a
-- negative range). Call once when the tuning is loaded.
function BubblePath.validate(tuning: Tuning)
	assert(tuning.ArcTime > 0, "BubblePath: ArcTime must be > 0")
	assert(tuning.DriftTime >= 0, "BubblePath: DriftTime must be >= 0")
	assert(tuning.GlideDecay > 0, "BubblePath: GlideDecay must be > 0")
	assert(tuning.SettleDecay > 0, "BubblePath: SettleDecay must be > 0")
	assert(tuning.BobPeriod > 0, "BubblePath: BobPeriod must be > 0")
	assert(tuning.WobblePeriod > 0, "BubblePath: WobblePeriod must be > 0")
	assert(
		tuning.DriftSpeedMin >= 0 and tuning.DriftSpeedMax >= tuning.DriftSpeedMin,
		"BubblePath: need 0 <= DriftSpeedMin <= DriftSpeedMax"
	)
	assert(tuning.ArcDistance >= 0, "BubblePath: ArcDistance must be >= 0")
end

-- Seconds from spawn until the bubble expires.
function BubblePath.lifetime(tuning: Tuning): number
	return tuning.ArcTime + tuning.DriftTime
end

function BubblePath.isExpired(spawnTime: number, now: number, tuning: Tuning): boolean
	return now - spawnTime >= tuning.ArcTime + tuning.DriftTime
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

	local distance = tuning.ArcDistance * (1 + tuning.ArcDistanceJitter * rng:NextNumber(-1, 1))
	local height = tuning.ArcHeight * (1 + tuning.ArcHeightJitter * rng:NextNumber(-1, 1))
	local driftAngle = rng:NextNumber(0, TAU)
	local driftSpeed = rng:NextNumber(tuning.DriftSpeedMin, tuning.DriftSpeedMax)
	local bobPhase = rng:NextNumber(0, TAU)
	local wobblePhase = rng:NextNumber(0, TAU)

	return {
		origin = origin.Position,
		direction = direction,
		side = Vector3.new(-direction.Z, 0, direction.X),
		distance = distance,
		height = height,
		driftVelocity = Vector3.new(math.cos(driftAngle), 0, math.sin(driftAngle)) * driftSpeed,
		bobPhase = bobPhase,
		wobblePhase = wobblePhase,
	}
end

-- Position `t` seconds after spawning. Allocates nothing (Vector3 is a value).
function BubblePath.positionAt(launch: Launch, tuning: Tuning, t: number): Vector3
	if t < 0 then
		t = 0
	end
	local arcTime = tuning.ArcTime
	local origin = launch.origin
	local rise = tuning.DriftHeight - origin.Y

	if t < arcTime then
		local s = t / arcTime
		local y = rise * s + 4 * launch.height * s * (1 - s)
		return origin + launch.direction * (launch.distance * s) + Vector3.new(0, y, 0)
	end

	local tau = t - arcTime
	local glideFade = math.exp(-tuning.GlideDecay * tau)
	local settleFade = math.exp(-tuning.SettleDecay * tau)
	local exitSpeed = launch.distance / arcTime -- horizontal speed at the end of the arc
	local exitVy = (rise - 4 * launch.height) / arcTime -- vertical speed there (downward)
	local glide = exitSpeed * (1 - glideFade) / tuning.GlideDecay
	local easeIn = 1 - glideFade -- bob and wobble start gently
	local bob = tuning.BobAmplitude
		* math.sin(TAU * tau / tuning.BobPeriod + launch.bobPhase)
		* easeIn
	local wobble = tuning.WobbleAmplitude
		* math.sin(TAU * tau / tuning.WobblePeriod + launch.wobblePhase)
		* easeIn
	local y = rise + exitVy * tau * settleFade + bob
	return origin
		+ launch.direction * (launch.distance + glide)
		+ launch.side * wobble
		+ launch.driftVelocity * tau
		+ Vector3.new(0, y, 0)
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
