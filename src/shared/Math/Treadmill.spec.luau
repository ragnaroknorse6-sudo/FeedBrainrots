--!strict
-- Unit tests for Treadmill. Run with src/server/Tests/RunTests.

local Treadmill = require(script.Parent.Treadmill)

return function(t: any)
	local expect = t.expect

	t.test("running pays the full rate", function()
		expect.equal(Treadmill.points(4, 16, 1, 8, 0.25), 4)
		expect.near(Treadmill.points(4, 8, 0.5, 8, 0.25), 2)
	end)

	t.test("standing still pays the idle share", function()
		expect.equal(Treadmill.points(4, 0, 1, 8, 0.25), 1)
		expect.equal(Treadmill.points(4, 7, 1, 8, 0.25), 1)
	end)

	t.test("no time passed pays nothing", function()
		expect.equal(Treadmill.points(4, 10, 0, 8, 0.25), 0)
	end)

	t.test("a low tier is refused", function()
		expect.falsy(Treadmill.allowed(2, 3))
		expect.truthy(Treadmill.allowed(3, 3))
		expect.truthy(Treadmill.allowed(0, 0))
	end)
end
