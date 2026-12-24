--!strict
-- Unit tests for Rush. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Rush = require(script.Parent.Rush)

return function(t: any)
	local expect = t.expect
	local RUSH = Config.Rush

	t.test("trips inside the window add steps, up to the most", function()
		expect.equal(Rush.step(0, 0), 1)
		expect.equal(Rush.step(1, RUSH.WindowSeconds), 2)
		expect.equal(Rush.step(RUSH.MaxSteps, 1), RUSH.MaxSteps)
	end)

	t.test("deliveries close together are one trip", function()
		expect.equal(Rush.sameTrip(RUSH.SameTripSeconds - 1), true)
		expect.equal(Rush.sameTrip(RUSH.SameTripSeconds), false)
	end)

	t.test("a late trip starts again", function()
		expect.equal(Rush.step(4, RUSH.WindowSeconds + 1), 1)
	end)

	t.test("the first trip pays nothing, later ones more and more", function()
		expect.equal(Rush.pay(1, 1000), 0)
		expect.equal(Rush.pay(2, 0), 2 * RUSH.MinCash)
		expect.equal(Rush.pay(3, 1000), 3 * 1000 * RUSH.PaySeconds)
	end)
end
