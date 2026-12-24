--!strict
-- The rules of the waterpark games (Config.ParkGames). Pure, so it can be tested.

local Types = require(script.Parent.Parent.Types)

export type Tuning = { Below: number, Above: number, DryHeight: number }

local ParkGames = {}

-- Studs between two points, looked at from above.
function ParkGames.flat(a: Vector3, b: Vector3): number
	return Vector2.new(a.X - b.X, a.Z - b.Z).Magnitude
end

-- Is someone whose root is at `at` on this spot? Both from the island's origin.
function ParkGames.on(at: Vector3, zone: Types.ParkZone, tuning: Tuning): boolean
	if zone.dry and at.Y < tuning.DryHeight then
		return false
	end
	for _, spot in zone.spots do
		local up = at.Y - spot.Y
		if
			ParkGames.flat(at, spot) <= zone.radius
			and up >= -tuning.Below
			and up <= tuning.Above
		then
			return true
		end
	end
	return false
end

-- 1 gold, 2 silver, 3 bronze, nil nothing. A finished race is never nothing.
function ParkGames.medal(kind: string, value: number, limits: { number }): number?
	for place, limit in limits do
		if value <= limit then
			return place
		end
	end
	return if kind == "Race" then #limits else nil
end

return ParkGames
