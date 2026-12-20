--!strict
-- Unit tests for DropSteer. Run with src/server/Tests/RunTests.

local DropSteer = require(script.Parent.DropSteer)

local SETTINGS: DropSteer.Settings = {
	TurnDegrees = 90,
	AssistTurnDegrees = 180,
	CruiseSpeed = 40,
	MaxSpeed = 100,
	Boost = 1.5,
	Brake = 0.5,
	LandRadius = 50,
	Deadzone = 0.15,
}

local HOME_X, HOME_Z = 400, -300
local SECONDS, DT = 10, 1 / 60

local function fly(turn: number, throttle: number): (DropSteer.State, number)
	local state: DropSteer.State = { x = 0, z = 0, heading = 0 }
	local time = 0
	while time < SECONDS do
		DropSteer.step(state, turn, throttle, HOME_X, HOME_Z, SECONDS - time, DT, SETTINGS)
		time += DT
	end
	local dx, dz = state.x - HOME_X, state.z - HOME_Z
	return state, math.sqrt(dx * dx + dz * dz)
end

return function(t: any)
	local expect = t.expect

	t.test("hands off lands on home", function()
		local _, distance = fly(0, 0)
		expect.near(distance, 0, 1)
	end)

	t.test("any steering still ends near home", function()
		for _, input in { { 1, 0 }, { -1, 1 }, { 0, 1 }, { 0, -1 } } do
			local _, distance = fly(input[1], input[2])
			expect.truthy(distance <= SETTINGS.LandRadius + 1)
		end
	end)

	t.test("turning right swings towards +X", function()
		local state: DropSteer.State = { x = 0, z = 0, heading = 0 }
		DropSteer.step(state, 1, 0, 0, -100, 5, 0.5, SETTINGS)
		expect.truthy(state.x > 0)
	end)
end
