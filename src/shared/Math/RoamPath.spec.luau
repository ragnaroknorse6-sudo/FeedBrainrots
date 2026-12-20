--!strict
-- Unit tests for RoamPath. Run with src/server/Tests/RunTests.

local RoamPath = require(script.Parent.RoamPath)

local PARAMS: RoamPath.Params = {
	minX = -30,
	maxX = 20,
	minZ = -20,
	maxZ = 40,
	legSeconds = 6,
	walkFraction = 0.7,
	jitter = 6,
	driftSecondsX = 97,
	driftSecondsZ = 71,
}

local START = 1_700_000_000 -- a server time
local STEP = 0.1
local STEPS = 3000
local MAX_STEP_STUDS = 1.2

return function(t: any)
	local expect = t.expect

	t.test("the same seed and time give the same place", function()
		local ax, az = RoamPath.sample(PARAMS, 42, START)
		local bx, bz = RoamPath.sample(PARAMS, 42, START)
		expect.equal(ax, bx)
		expect.equal(az, bz)
	end)

	t.test("never leaves the area and never jumps", function()
		for seed = 1, 10 do
			local lastX, lastZ = RoamPath.sample(PARAMS, seed, START)
			for step = 1, STEPS do
				local x, z = RoamPath.sample(PARAMS, seed, START + step * STEP)
				expect.truthy(x >= PARAMS.minX and x <= PARAMS.maxX)
				expect.truthy(z >= PARAMS.minZ and z <= PARAMS.maxZ)
				expect.truthy(math.abs(x - lastX) <= MAX_STEP_STUDS)
				expect.truthy(math.abs(z - lastZ) <= MAX_STEP_STUDS)
				lastX, lastZ = x, z
			end
		end
	end)

	t.test("covers most of the area over time", function()
		local lowX, highX = math.huge, -math.huge
		for step = 1, STEPS do
			local x = RoamPath.sample(PARAMS, 7, START + step)
			lowX, highX = math.min(lowX, x), math.max(highX, x)
		end
		expect.truthy(highX - lowX > (PARAMS.maxX - PARAMS.minX) * 0.7)
	end)

	t.test("creatures with different seeds are apart", function()
		local ax = RoamPath.sample(PARAMS, 1, START)
		local bx = RoamPath.sample(PARAMS, 2, START)
		expect.truthy(ax ~= bx)
	end)
end
