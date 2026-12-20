--!strict
-- Whether a shot's ray meets a bubble. Pure. A bubble is where BubblePath says
-- it was at the shot's time, or up to `forgiveness` seconds before (lag).

local Aim = require(script.Parent.Aim)
local BubblePath = require(script.Parent.BubblePath)

local SAMPLES = 3 -- positions tried across the forgiveness window

local HitScan = {}

-- Distance along the ray (unit direction) to the bubble, or nil on a miss.
-- `age` is the bubble's age at the shot.
function HitScan.distance(
	origin: Vector3,
	direction: Vector3,
	range: number,
	launch: BubblePath.Launch,
	tuning: BubblePath.Tuning,
	radius: number,
	age: number,
	forgiveness: number
): number?
	local best: number? = nil
	for i = 0, SAMPLES - 1 do
		local t = age - forgiveness * i / (SAMPLES - 1)
		if t >= 0 and t < BubblePath.lifetime(tuning) then
			local center = BubblePath.positionAt(launch, tuning, t)
			local distance = Aim.raySphere(origin, direction, center, radius)
			if distance and distance <= range and (best == nil or distance < best) then
				best = distance
			end
		end
	end
	return best
end

return HitScan
