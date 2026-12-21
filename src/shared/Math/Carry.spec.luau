--!strict
-- Unit tests for Carry. Run with src/server/Tests/RunTests.

local Carry = require(script.Parent.Carry)
local Config = require(script.Parent.Parent.Config)

return function(t: any)
	local expect = t.expect
	local centre, half = Vector3.new(10, 1, 10), Vector3.new(4, 0.5, 4)

	t.test("on the pad only above it and within its edges", function()
		expect.truthy(Carry.onPad(Vector3.new(10, 4, 10), centre, half, 1, 8))
		expect.truthy(Carry.onPad(Vector3.new(14.9, 4, 10), centre, half, 1, 8))
		expect.falsy(Carry.onPad(Vector3.new(15.1, 4, 10), centre, half, 1, 8))
		expect.falsy(Carry.onPad(Vector3.new(10, 12, 10), centre, half, 1, 8))
		expect.falsy(Carry.onPad(Vector3.new(10, 0, 10), centre, half, 1, 8))
	end)

	t.test("fallen at the cloud sea", function()
		expect.truthy(Carry.fallen(Vector3.new(0, -230, 0), -235, 10))
		expect.falsy(Carry.fallen(Vector3.new(0, -35, 0), -235, 10))
	end)

	t.test("carrying slows movement and speeds the sink", function()
		expect.near(Config.Carry.SpeedFactor, 0.85)
		expect.truthy(Config.Carry.SinkFactor > 1)
	end)
end
