--!strict
-- Unit tests for Charge. Run with src/server/Tests/RunTests.

local Charge = require(script.Parent.Charge)

local TANK = { MaxCharge = 3, ReloadWindow = 10, RechargeTime = 4 }

return function(t: any)
	local expect = t.expect

	local function empty(state: Charge.State, now: number)
		for _ = 1, TANK.MaxCharge do
			expect.truthy(Charge.take(state, now, TANK, 0))
		end
	end

	t.test("an emptied tank gives nothing until it has recharged", function()
		local state = Charge.new(TANK)
		empty(state, 100)
		expect.falsy(Charge.take(state, 103.9, TANK, 0))
		expect.truthy(Charge.take(state, 104, TANK, 0))
		expect.equal(state.charge, 2)
	end)

	t.test("a tank not emptied within the window fills again", function()
		local state = Charge.new(TANK)
		Charge.take(state, 0, TANK, 0)
		Charge.take(state, 5, TANK, 0)
		Charge.update(state, 9.9, TANK)
		expect.equal(state.charge, 1)
		Charge.update(state, 10, TANK)
		expect.equal(state.charge, 3)
	end)

	t.test("slack takes a slightly early shot", function()
		local state = Charge.new(TANK)
		empty(state, 0)
		expect.falsy(Charge.take(state, 3.8, TANK, 0.1))
		expect.truthy(Charge.take(state, 3.95, TANK, 0.1))
		expect.equal(state.charge, 2)
	end)
end
