--!strict
-- Unit tests for DropPath. Run with src/server/Tests/RunTests.

local DropPath = require(script.Parent.DropPath)

local FROM = Vector3.new(0, 300, 0)
local TO = Vector3.new(600, 4, -400)
local OPEN_AT, FREE_FALL = 0.2, 80

local function at(t: number): Vector3
	return DropPath.position(FROM, TO, t, OPEN_AT, FREE_FALL)
end

return function(t: any)
	local expect = t.expect

	t.test("starts at the start and ends on the target", function()
		expect.near((at(0) - FROM).Magnitude, 0, 1e-3)
		expect.near((at(1) - TO).Magnitude, 0, 1e-3)
	end)

	t.test("times outside the flight are clamped", function()
		expect.equal(at(-1), at(0))
		expect.equal(at(2), at(1))
	end)

	t.test("has fallen the free fall height when the chute opens", function()
		expect.near(at(OPEN_AT).Y, FROM.Y - FREE_FALL, 1e-3)
	end)

	t.test("only ever goes down", function()
		local last = at(0).Y
		for i = 1, 100 do
			local y = at(i / 100).Y
			expect.truthy(y <= last + 1e-6)
			last = y
		end
	end)

	t.test("never dips below a target close under the start", function()
		local low = DropPath.position(FROM, Vector3.new(0, 290, 0), OPEN_AT, OPEN_AT, FREE_FALL)
		expect.truthy(low.Y >= 290 - 1e-3)
	end)
end
