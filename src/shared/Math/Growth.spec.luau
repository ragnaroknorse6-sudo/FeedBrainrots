--!strict
-- Unit tests for Growth. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Growth = require(script.Parent.Growth)

local LEVELS = Config.Growth

return function(t: any)
	local expect = t.expect

	t.test("Config.Growth has 10 levels with XP rising about 1.6x", function()
		expect.equal(#LEVELS, 10)
		expect.equal(LEVELS[1].xpNeeded, 10)
		expect.equal(LEVELS[10].xpNeeded, 0) -- the last level needs none
		for level = 2, 8 do
			local ratio = LEVELS[level].xpNeeded / LEVELS[level - 1].xpNeeded
			expect.near(ratio, 1.6, 0.06) -- whole-number rounding
		end
	end)

	t.test("Config.Growth keeps the design table's anchors", function()
		expect.equal(LEVELS[1].scale, 1)
		expect.equal(LEVELS[3].scale, 1.3)
		expect.equal(LEVELS[5].scale, 1.7)
		expect.equal(LEVELS[7].scale, 2.2)
		expect.equal(LEVELS[10].scale, 3)
		expect.equal(LEVELS[1].incomeMult, 1)
		expect.equal(LEVELS[3].incomeMult, 2)
		expect.equal(LEVELS[5].incomeMult, 4)
		expect.equal(LEVELS[7].incomeMult, 8)
		expect.equal(LEVELS[10].incomeMult, 20)
	end)

	t.test("Config.Growth scale and income only ever rise", function()
		for level = 2, #LEVELS do
			expect.truthy(LEVELS[level].scale > LEVELS[level - 1].scale)
			expect.truthy(LEVELS[level].incomeMult > LEVELS[level - 1].incomeMult)
		end
	end)

	t.test("levelFor steps up at each threshold", function()
		expect.equal(Growth.levelFor(0, LEVELS), 1)
		expect.equal(Growth.levelFor(LEVELS[1].xpNeeded - 1, LEVELS), 1)
		expect.equal(Growth.levelFor(LEVELS[1].xpNeeded, LEVELS), 2)
		expect.equal(Growth.levelFor(LEVELS[1].xpNeeded + LEVELS[2].xpNeeded, LEVELS), 3)
	end)

	t.test("levelFor stops at the last level", function()
		expect.equal(Growth.levelFor(1e12, LEVELS), 10)
	end)

	t.test("progress shows XP into the level", function()
		local p = Growth.progress(LEVELS[1].xpNeeded + 5, LEVELS)
		expect.equal(p.level, 2)
		expect.equal(p.into, 5)
		expect.equal(p.needed, LEVELS[2].xpNeeded)
	end)

	t.test("progress at the last level has no bar to fill", function()
		local p = Growth.progress(1e12, LEVELS)
		expect.equal(p.level, 10)
		expect.equal(p.needed, 0)
	end)
end
