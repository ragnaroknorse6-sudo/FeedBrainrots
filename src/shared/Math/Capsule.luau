--!strict
-- Capsule rules and its fall. Pure, so both sides draw it in the same place.

local Capsule = {}

-- Only the claimer may take it until claimUntil; then anyone.
function Capsule.canPickUp(
	now: number,
	claimerId: number,
	claimUntil: number,
	userId: number
): boolean
	return userId == claimerId or now >= claimUntil
end

function Capsule.expired(now: number, expiresAt: number): boolean
	return now >= expiresAt
end

-- Where it is `elapsed` seconds into falling from `origin` to `landing`.
function Capsule.positionAt(
	origin: Vector3,
	landing: Vector3,
	elapsed: number,
	fallSpeed: number
): Vector3
	local distance = (landing - origin).Magnitude
	if distance <= 0 then
		return landing
	end
	return origin:Lerp(landing, math.clamp(elapsed * fallSpeed / distance, 0, 1))
end

return Capsule
