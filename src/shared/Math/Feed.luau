--!strict
-- Feeding maths (step 2.6d). Pure, unit-tested without a server.

local Types = require(script.Parent.Parent.Types)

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

-- The held food that gives the most XP, or nil if none is held.
function Feed.best(
	held: { [string]: number },
	foods: { [string]: Types.FoodDef },
	favourite: string,
	favouriteMult: number
): string?
	local best: string? = nil
	local bestXp = 0
	for id, food in foods do
		local xp = Feed.xpFor(food.xp, 1, id == favourite, favouriteMult)
		if (held[id] or 0) >= 1 and (xp > bestXp or (xp == bestXp and best and id < best)) then
			best, bestXp = id, xp
		end
	end
	return best
end

-- Where a thrown food is `t` seconds after leaving `origin` at `velocity`.
function Feed.position(origin: Vector3, velocity: Vector3, gravity: number, t: number): Vector3
	return origin + velocity * t - Vector3.new(0, 0.5 * gravity * t * t, 0)
end

-- The launch direction (unit) that lands a food thrown at `speed` on `target`
-- from `origin` under `gravity`, using the flatter of the two arcs. When the
-- target is out of range it throws at 45 degrees, the farthest reach.
function Feed.launchDirection(
	origin: Vector3,
	target: Vector3,
	speed: number,
	gravity: number
): Vector3
	local delta = target - origin
	local flat = Vector3.new(delta.X, 0, delta.Z)
	local distance = flat.Magnitude
	if distance < 1e-3 then
		return if delta.Y >= 0 then Vector3.yAxis else -Vector3.yAxis
	end
	local speed2 = speed * speed
	local root = speed2 * speed2 - gravity * (gravity * distance * distance + 2 * delta.Y * speed2)
	local angle = if root >= 0
		then math.atan2(speed2 - math.sqrt(root), gravity * distance)
		else math.pi / 4
	return flat.Unit * math.cos(angle) + Vector3.yAxis * math.sin(angle)
end

-- True if the segment a->b passes within `radius` of `centre`.
function Feed.segmentHits(a: Vector3, b: Vector3, centre: Vector3, radius: number): boolean
	local ab = b - a
	local len2 = ab:Dot(ab)
	local t = if len2 > 0 then math.clamp((centre - a):Dot(ab) / len2, 0, 1) else 0
	return (a + ab * t - centre).Magnitude <= radius
end

return Feed
