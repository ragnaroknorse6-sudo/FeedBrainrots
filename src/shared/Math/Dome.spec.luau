--!strict
-- Unit tests for Dome. Run with src/server/Tests/RunTests.

local Dome = require(script.Parent.Dome)

local R, H, DEPTH, SIDE = 80, 60, 10, 0.7

return function(t: any)
	local expect = t.expect

	t.test("inside, outside, above and below", function()
		expect.equal(Dome.contains(Vector3.new(70, 3, 0), R, H, DEPTH), true)
		expect.equal(Dome.contains(Vector3.new(81, 3, 0), R, H, DEPTH), false)
		expect.equal(Dome.contains(Vector3.new(0, 61, 0), R, H, DEPTH), false)
		expect.equal(Dome.contains(Vector3.new(0, -5, 0), R, H, DEPTH), true)
		expect.equal(Dome.contains(Vector3.new(0, -11, 0), R, H, DEPTH), false)
	end)

	t.test("a push ends on the surface", function()
		for _, at in { Vector3.new(60, 20, 10), Vector3.new(1, 55, 0), Vector3.new(0, 0, -79) } do
			local out = Dome.push(at, R, H, SIDE)
			expect.near((out / Vector3.new(R, H, R)).Magnitude, 1, 1e-4)
		end
		expect.near(Dome.push(Vector3.zero, R, H, SIDE).Y, H, 1e-4)
	end)

	t.test("a push on the side does not lift", function()
		local out = Dome.push(Vector3.new(79, 3, 0), R, H, SIDE)
		expect.near(out.Y, 3, 1e-4)
	end)

	t.test("under the floor a push stays level", function()
		expect.near(Dome.push(Vector3.new(70, -5, 0), R, H, SIDE).Y, -5, 1e-4)
	end)

	t.test("the surface faces out at the rim and up at the top", function()
		expect.near(Dome.normal(Vector3.new(R, 0, 0), R, H).X, 1, 1e-4)
		expect.near(Dome.normal(Vector3.new(0, H, 0), R, H).Y, 1, 1e-4)
	end)
end
