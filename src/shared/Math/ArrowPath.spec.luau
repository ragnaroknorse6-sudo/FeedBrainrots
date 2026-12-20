--!strict
-- Unit tests for ArrowPath. Run with src/server/Tests/RunTests.

local ArrowPath = require(script.Parent.ArrowPath)
local Config = require(script.Parent.Parent.Config)

return function(t: any)
	local expect = t.expect

	t.test("speed runs from the minimum draw to full", function()
		expect.near(ArrowPath.speed(0.25, 0.25, 90, 220), 90)
		expect.near(ArrowPath.speed(1, 0.25, 90, 220), 220)
		expect.near(ArrowPath.speed(2, 0.25, 90, 220), 220)
		expect.near(ArrowPath.speed(0.625, 0.25, 90, 220), 155)
	end)

	t.test("the arrow drops under gravity", function()
		local at = ArrowPath.position(Vector3.zero, Vector3.new(100, 0, 0), 40, 1)
		expect.near(at.X, 100)
		expect.near(at.Y, -20)
	end)

	t.test("Config: full draw reaches the range, and pierce is in bounds", function()
		local bow = Config.Weapons.Bow
		expect.truthy(bow.MaxSpeed * bow.MaxFlight >= bow.Range)
		expect.truthy(bow.MinDraw > 0 and bow.MinDraw < 1)
		expect.truthy(bow.Pierce >= 1 and bow.Pierce <= bow.MaxPierce)
	end)
end
