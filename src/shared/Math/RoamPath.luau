--!strict
-- Where a roaming creature is at a given server time. A pure function of its
-- seed and the time, so every client shows the same walk and the server can
-- work out a position without anything being sent.
--
-- Time is cut into legs. In each one the creature walks from one stop to the
-- next, then rests. Stops are scattered around a point that drifts slowly
-- over the whole area, so a creature covers the plot without ever crossing it
-- in one dash. Returns only numbers: it runs every frame.

export type Params = {
	read minX: number,
	read maxX: number,
	read minZ: number,
	read maxZ: number,
	read legSeconds: number,
	read walkFraction: number,
	read jitter: number,
	read driftSecondsX: number,
	read driftSecondsZ: number,
}

local HASH_MODULUS = 2 ^ 32
local HASH_MULTIPLIER = 65599
local LEG_WRAP = 1_000_000 -- keeps the hash input small

local RoamPath = {}

-- 0 to 1, the same on every machine.
local function hash(seed: number, leg: number, salt: number): number
	local x = (seed * 31 + (leg % LEG_WRAP) * 7919 + salt * 104729) % HASH_MODULUS
	for _ = 1, 3 do
		x = bit32.bxor(x, bit32.rshift(x, 13))
		x = (x * HASH_MULTIPLIER + salt) % HASH_MODULUS
	end
	return bit32.bxor(x, bit32.rshift(x, 16)) / HASH_MODULUS
end

-- One axis of stop number `leg`.
local function stop(
	params: Params,
	seed: number,
	leg: number,
	min: number,
	max: number,
	driftSeconds: number,
	salt: number
): number
	local half = (max - min) / 2
	local reach = math.max(half - params.jitter, 0)
	local phase = hash(seed, 0, salt)
	local turns = (leg * params.legSeconds / driftSeconds + phase) % 1
	local centre = min + half + reach * math.sin(turns * 2 * math.pi)
	local stray = (hash(seed, leg, salt + 1) * 2 - 1) * params.jitter
	return math.clamp(centre + stray, min, max)
end

-- Position (x, z), the direction of the current leg (dx, dz) and whether the
-- creature is walking.
function RoamPath.sample(
	params: Params,
	seed: number,
	now: number
): (number, number, number, number, boolean)
	-- Offset each creature so they don't all set off together.
	local legs = now / params.legSeconds + hash(seed, 0, 5)
	local leg = math.floor(legs)
	local progress = (legs - leg) / params.walkFraction

	local ax = stop(params, seed, leg, params.minX, params.maxX, params.driftSecondsX, 1)
	local az = stop(params, seed, leg, params.minZ, params.maxZ, params.driftSecondsZ, 3)
	local bx = stop(params, seed, leg + 1, params.minX, params.maxX, params.driftSecondsX, 1)
	local bz = stop(params, seed, leg + 1, params.minZ, params.maxZ, params.driftSecondsZ, 3)

	local walking = progress < 1
	local t = math.min(progress, 1)
	local eased = t * t * (3 - 2 * t)
	return ax + (bx - ax) * eased, az + (bz - az) * eased, bx - ax, bz - az, walking
end

return RoamPath
