--!strict
-- Checks on a FireShot intent. Pure. The client never says what it hit, only
-- which weapon, where it aimed and when.

export type Payload = {
	weapon: string,
	direction: Vector3, -- unit
	time: number, -- Workspace:GetServerTimeNow() when fired
}

local UNIT_TOLERANCE = 0.01

local ShotCheck = {}

local function finite(n: number): boolean
	return n == n and n > -math.huge and n < math.huge
end

-- True only for exactly { weapon = string, direction = unit, time = number }.
function ShotCheck.isPayload(value: unknown): boolean
	if typeof(value) ~= "table" then
		return false
	end
	local p = value :: { [any]: any }
	for key in p do
		if key ~= "weapon" and key ~= "direction" and key ~= "time" then
			return false
		end
	end
	local direction, time = p.direction, p.time
	if typeof(p.weapon) ~= "string" or typeof(direction) ~= "Vector3" then
		return false
	end
	-- NaN fails every comparison, so test each part before the length.
	if not (finite(direction.X) and finite(direction.Y) and finite(direction.Z)) then
		return false
	end
	if math.abs(direction.Magnitude - 1) > UNIT_TOLERANCE then
		return false
	end
	return typeof(time) == "number" and finite(time)
end

-- A shot must be recent: at most maxAge old, at most slack ahead.
function ShotCheck.timeOk(now: number, time: number, maxAge: number, slack: number): boolean
	return time >= now - maxAge and time <= now + slack
end

-- Whether `position` is inside the hub's no-shooting circle (height ignored).
function ShotCheck.inSafeZone(position: Vector3, radius: number): boolean
	return position.X * position.X + position.Z * position.Z < radius * radius
end

return ShotCheck
