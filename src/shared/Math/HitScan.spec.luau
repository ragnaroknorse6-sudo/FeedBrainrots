--!strict
-- Unit tests for HitScan. Run with src/server/Tests/RunTests.

local BubblePath = require(script.Parent.BubblePath)
local Config = require(script.Parent.Parent.Config)
local HitScan = require(script.Parent.HitScan)

local TUNING = Config.Bubbles.Path

return function(t: any)
	local expect = t.expect
	local launch = BubblePath.launch(CFrame.new(), 7, TUNING)

	-- A ray from 50 studs below the bubble's position at `age`, straight up.
	local function shoot(age: number, shotAge: number, range: number, forgiveness: number)
		local at = BubblePath.positionAt(launch, TUNING, age)
		local origin = at - Vector3.yAxis * 50
		return HitScan.distance(
			origin,
			Vector3.yAxis,
			range,
			launch,
			TUNING,
			2,
			shotAge,
			forgiveness
		)
	end

	t.test("hits where the bubble is at the shot's time", function()
		expect.near(shoot(5, 5, 150, 0) :: number, 48, 0.01)
	end)

	t.test("misses beyond range", function()
		expect.equal(shoot(5, 5, 40, 0), nil)
	end)

	t.test("forgives a little lag, not a lot", function()
		expect.truthy(shoot(5, 5.15, 150, 0.15))
		expect.equal(shoot(5, 9, 150, 0.15), nil)
	end)

	t.test("nothing before it spawned or after it is gone", function()
		local life = BubblePath.lifetime(TUNING)
		expect.equal(shoot(0, -1, 150, 0.15), nil)
		expect.equal(shoot(life - 0.01, life + 1, 150, 0.15), nil)
	end)
end
