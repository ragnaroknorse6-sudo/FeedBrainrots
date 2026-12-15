--!strict
-- Where a bubble is (Bubble Catch). Pure: no instances, no clock, no shared
-- state. The same inputs always give the same position, so the server and,
-- later, clients can each work out where a bubble is from what was known
-- when it spawned (spawn time, seed, cannon) instead of streaming positions.
--
--   position(spawnTime, seed, now, cannon, tuning) -> Vector3
--
-- t = now - spawnTime (clamped to 0: before spawning it sits at the muzzle).
--
-- Arc (0 <= t < ArcTime): from the cannon muzzle out along the cannon's aim,
-- turned by up to +/-SpreadDegrees, landing at DriftHeight about ArcDistance
-- away. The height is a straight line from muzzle to DriftHeight plus a
-- bulge of ArcHeight at the middle.
--
-- Drift (t >= ArcTime): the speed the arc ended with fades out (GlideDecay),
-- the downward dip eases back up to DriftHeight, the bubble wanders slowly
-- in a seeded direction and bobs. Position carries over exactly from the
-- arc, and speed nearly (only the slow drift and bob start up).
--
-- The seed picks everything that varies per bubble (spread, distance,
-- height, drift direction and speed, bob phase), always in the same order.
-- For per-frame use, call launch() once per bubble and positionAt() each
-- frame; position() does both.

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
	BobAmplitude: number,
	BobPeriod: number,
}

-- Everything about one bubble's path that doesn't change with time.
export type Launch = {
	origin: Vector3, -- cannon muzzle
	direction: Vector3, -- unit, horizontal: where the arc goes
	distance: number, -- studs travelled out during the arc
	height: number, -- arc bulge
	driftVelocity: Vector3, -- horizontal studs/s while drifting
	bobPhase: number, -- radians
}

local TAU = 2 * math.pi
local FALLBACK_AIM = Vector3.new(0, 0, -1) -- for a cannon aimed straight up or down

local BubblePath = {}

-- Errors if a tuning value would break the maths (divide by zero, a
-- negative range). Call once when the tuning is loaded.
function BubblePath.validate(tuning: Tuning)
	assert(tuning.ArcTime > 0, "BubblePath: ArcTime must be > 0")
	assert(tuning.DriftTime >= 0, "BubblePath: DriftTime must be >= 0")
	assert(tuning.GlideDecay > 0, "BubblePath: GlideDecay must be > 0")
	assert(tuning.BobPeriod > 0, "BubblePath: BobPeriod must be > 0")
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

function BubblePath.launch(seed: number, cannon: CFrame, tuning: Tuning): Launch
	local rng = Random.new(seed)

	local look = cannon.LookVector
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

	return {
		origin = cannon.Position,
		direction = direction,
		distance = distance,
		height = height,
		driftVelocity = Vector3.new(math.cos(driftAngle), 0, math.sin(driftAngle)) * driftSpeed,
		bobPhase = bobPhase,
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
	local k = tuning.GlideDecay
	local fade = math.exp(-k * tau)
	local exitSpeed = launch.distance / arcTime -- horizontal speed at the end of the arc
	local exitVy = (rise - 4 * launch.height) / arcTime -- vertical speed there (downward)
	local glide = exitSpeed * (1 - fade) / k
	local bob = tuning.BobAmplitude
		* math.sin(TAU * tau / tuning.BobPeriod + launch.bobPhase)
		* (1 - fade)
	local y = rise + exitVy * tau * fade + bob
	return origin
		+ launch.direction * (launch.distance + glide)
		+ launch.driftVelocity * tau
		+ Vector3.new(0, y, 0)
end

function BubblePath.position(
	spawnTime: number,
	seed: number,
	now: number,
	cannon: CFrame,
	tuning: Tuning
): Vector3
	return BubblePath.positionAt(BubblePath.launch(seed, cannon, tuning), tuning, now - spawnTime)
end

return BubblePath
