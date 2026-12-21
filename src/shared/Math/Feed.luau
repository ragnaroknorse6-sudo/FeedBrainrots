--!strict
-- Feeding maths (step 2.6d). Pure, unit-tested without a server.

local Feed = {}

-- XP one food gives: base xp x rarity multiplier x favourite bonus.
function Feed.xpFor(
	baseXp: number,
	rarityMult: number,
	isFavourite: boolean,
	favouriteMult: number
): number
	local xp = baseXp * rarityMult
	if isFavourite then
		xp *= favouriteMult
	end
	return xp
end

-- Where a thrown food is `t` seconds after leaving `origin` at `velocity`.
function Feed.position(origin: Vector3, velocity: Vector3, gravity: number, t: number): Vector3
	return origin + velocity * t - Vector3.new(0, 0.5 * gravity * t * t, 0)
end

-- True if the segment a->b passes within `radius` of `centre`.
function Feed.segmentHits(a: Vector3, b: Vector3, centre: Vector3, radius: number): boolean
	local ab = b - a
	local len2 = ab:Dot(ab)
	local t = if len2 > 0 then math.clamp((centre - a):Dot(ab) / len2, 0, 1) else 0
	return (a + ab * t - centre).Magnitude <= radius
end

return Feed
