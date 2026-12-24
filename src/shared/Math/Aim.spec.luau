--!strict
-- Unit tests for Aim. Run with src/server/Tests/RunTests.

local Aim = require(script.Parent.Aim)

local FORWARD = Vector3.new(0, 0, -1)
local ASSIST = math.rad(5)

return function(t: any)
	local expect = t.expect

	t.test("a ray hits the near side of a sphere", function()
		local d = Aim.raySphere(Vector3.zero, FORWARD, Vector3.new(0, 0, -50), 3)
		expect.near(d :: number, 47)
	end)

	t.test("misses and spheres behind give nothing", function()
		expect.equal(Aim.raySphere(Vector3.zero, FORWARD, Vector3.new(10, 0, -50), 3), nil)
		expect.equal(Aim.raySphere(Vector3.zero, FORWARD, Vector3.new(0, 0, 50), 3), nil)
	end)

	t.test("picks the nearest bubble on the ray, within reach", function()
		local centers = { Vector3.new(0, 0, -80), Vector3.new(0, 0, -40) }
		local point = Aim.pick(Vector3.zero, FORWARD, centers, { 3, 3 }, 100, 0)
		expect.near((point :: Vector3).Z, -37)
		expect.equal(Aim.pick(Vector3.zero, FORWARD, centers, { 3, 3 }, 20, 0), nil)
	end)

	t.test("assist pulls a near miss to the bubble; without it, nothing", function()
		local centers = { Vector3.new(4, 0, -80) } -- about 2.9 degrees off
		expect.equal(Aim.pick(Vector3.zero, FORWARD, centers, { 3 }, 200, ASSIST), centers[1])
		expect.equal(Aim.pick(Vector3.zero, FORWARD, centers, { 3 }, 200, 0), nil)
	end)

	t.test("looking starts level with the body, never behind the camera", function()
		local at = Aim.start(Vector3.new(2, 1, 12), FORWARD, Vector3.zero)
		expect.near(at.Z, 0)
		expect.near(at.X, 2)
		expect.near(Aim.start(Vector3.zero, FORWARD, Vector3.new(0, 0, 5)).Z, 0)
	end)

	t.test("assist ignores bubbles outside its angle", function()
		local centers = { Vector3.new(30, 0, -80) }
		expect.equal(Aim.pick(Vector3.zero, FORWARD, centers, { 3 }, 200, ASSIST), nil)
	end)
end
