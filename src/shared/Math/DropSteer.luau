--!strict
-- The steerable part of the parachute flight, across the ground (height comes
-- from DropPath). Hands off, the parachute glides home and arrives on time.
-- Steering flies it where the player points, but never so far that it cannot
-- end within `landRadius` of home.
--
-- Pure apart from changing `state` in place.

export type State = {
	x: number,
	z: number,
	heading: number, -- yaw in radians; 0 faces -Z
}

export type Settings = {
	read TurnDegrees: number,
	read AssistTurnDegrees: number,
	read CruiseSpeed: number,
	read MaxSpeed: number,
	read Boost: number,
	read Brake: number,
	read LandRadius: number,
	read Deadzone: number,
}

local DropSteer = {}

-- Yaw that faces from (x, z) towards (toX, toZ).
function DropSteer.headingTo(x: number, z: number, toX: number, toZ: number): number
	return math.atan2(x - toX, z - toZ)
end

-- `turn` -1 (left) to 1 (right), `throttle` -1 (brake) to 1 (dive),
-- `remaining` seconds of flight left.
function DropSteer.step(
	state: State,
	turn: number,
	throttle: number,
	homeX: number,
	homeZ: number,
	remaining: number,
	dt: number,
	settings: Settings
)
	local dx, dz = homeX - state.x, homeZ - state.z
	local distance = math.sqrt(dx * dx + dz * dz)
	local needed = distance / math.max(remaining, dt, 1e-3)
	local steering = math.abs(turn) > settings.Deadzone or math.abs(throttle) > settings.Deadzone

	if not steering then
		if distance > 1e-3 then
			local want = DropSteer.headingTo(state.x, state.z, homeX, homeZ)
			local off = (want - state.heading + math.pi) % (2 * math.pi) - math.pi
			local most = math.rad(settings.AssistTurnDegrees) * dt
			state.heading += math.clamp(off, -most, most)
			-- Straight at home, so it cannot circle round it.
			local move = math.min(math.min(needed, settings.MaxSpeed) * dt, distance)
			state.x += dx / distance * move
			state.z += dz / distance * move
		end
	else
		state.heading -= turn * math.rad(settings.TurnDegrees) * dt
		local speed = math.clamp(needed, settings.CruiseSpeed, settings.MaxSpeed)
		local change = if throttle > 0 then settings.Boost - 1 else 1 - settings.Brake
		speed *= 1 + throttle * change
		state.x -= math.sin(state.heading) * speed * dt
		state.z -= math.cos(state.heading) * speed * dt
	end

	-- Stay inside what can still be flown back.
	local outX, outZ = state.x - homeX, state.z - homeZ
	local out = math.sqrt(outX * outX + outZ * outZ)
	local reach = settings.LandRadius + settings.MaxSpeed * math.max(remaining - dt, 0)
	if out > reach then
		state.x = homeX + outX / out * reach
		state.z = homeZ + outZ / out * reach
	end
end

return DropSteer
