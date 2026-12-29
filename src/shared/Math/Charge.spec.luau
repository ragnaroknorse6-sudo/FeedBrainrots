--!strict
-- Unit tests for Charge. Run with src/server/Tests/RunTests.

local Charge = require(script.Parent.Charge)

local TANK = { MaxCharge = 3, RefillTime = 4 }

return function(t: any)
	local expect = t.expect

	t.test("one shot comes back every RefillTime, not sooner", function()
		local state = Charge.new(TANK)
		Charge.take(state, 100, TANK, 0)
		Charge.update(state, 103.9, TANK)
		expect.equal(state.charge, 2)
		Charge.update(state, 104, TANK)
		expect.equal(state.charge, 3)
		expect.equal(state.refillAt, 0)
	end)

	t.test("firing again does not restart the wait", function()
		local state = Charge.new(TANK)
		Charge.take(state, 0, TANK, 0)
		Charge.take(state, 3, TANK, 0)
		Charge.update(state, 4, TANK)
		expect.equal(state.charge, 2)
		expect.equal(state.refillAt, 8)
	end)

	t.test("an empty tank gets one shot at a time, early only by the slack", function()
		local state = Charge.new(TANK)
		for _ = 1, TANK.MaxCharge do
			expect.truthy(Charge.take(state, 0, TANK, 0))
		end
		expect.falsy(Charge.take(state, 3.8, TANK, 0.1))
		expect.truthy(Charge.take(state, 3.95, TANK, 0.1))
		expect.equal(state.charge, 0)
	end)
end
