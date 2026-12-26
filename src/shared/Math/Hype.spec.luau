--!strict
-- Unit tests for Hype. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Hype = require(script.Parent.Hype)

return function(t: any)
	local expect = t.expect
	local HYPE = Config.Hype
	local GOD = HYPE.God

	t.test("events give points, unknown ones none", function()
		expect.equal(Hype.gain("Pop", 0), HYPE.Gains.Pop.points)
		expect.equal(Hype.gain("Visit", math.huge), 0)
	end)

	t.test("the same thing waits before it counts again", function()
		local collect = HYPE.Gains.Collect
		expect.equal(Hype.gain("Collect", collect.every - 1), 0)
		expect.equal(Hype.gain("Collect", collect.every), collect.points)
	end)

	t.test("the bar stops at its most", function()
		expect.equal(Hype.add(HYPE.Max - 1, 50), HYPE.Max)
	end)

	t.test("the bar holds, then drains to nothing", function()
		expect.equal(Hype.drain(50, HYPE.HoldSeconds - 1, 1), 50)
		expect.equal(Hype.drain(50, HYPE.HoldSeconds, 1), 50 - HYPE.DrainPerSecond)
		expect.equal(Hype.drain(1, HYPE.HoldSeconds, 100), 0)
	end)

	t.test("collecting alone never fills the bar", function()
		local hype, idle = 0, 0
		for second = 1, 3600 do
			if second % HYPE.Gains.Collect.every == 0 then
				hype, idle = Hype.add(hype, HYPE.Gains.Collect.points), 0
			end
			hype = Hype.drain(hype, idle, 1)
			idle += 1
		end
		expect.truthy(hype < HYPE.Max / 4)
	end)

	t.test("a saved up pile gains no more than the budget", function()
		local budget = Hype.budget(1000)
		expect.equal(budget, 1000 * GOD.BonusSeconds)
		expect.equal(Hype.bonus(1e9, budget), budget)
		expect.equal(Hype.bonus(100, budget), 100 * (GOD.CollectMult - 1))
		expect.equal(Hype.bonus(100, 0), 0)
		expect.equal(Hype.budget(0), GOD.MinBonus)
	end)
end
