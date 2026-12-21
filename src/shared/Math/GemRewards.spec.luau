--!strict
-- Unit tests for GemRewards. Run with src/server/Tests/RunTests.

local GemRewards = require(script.Parent.GemRewards)

local CURVE: GemRewards.Curve = {
	HookHours = 24,
	HookMult = 3,
	FadeHours = 72,
	MidMult = 1,
	FloorHours = 336,
	FloorMult = 0.25,
	SurpriseChance = 0.1,
	SurpriseMin = 2,
	SurpriseMax = 5,
}

return function(t: any)
	local expect = t.expect

	t.test("hook phase pays the hook multiplier", function()
		expect.equal(GemRewards.multiplier(0, CURVE), 3)
		expect.equal(GemRewards.multiplier(24, CURVE), 3)
	end)

	t.test("the multiplier fades, then floors", function()
		expect.near(GemRewards.multiplier(48, CURVE), 2)
		expect.equal(GemRewards.multiplier(72, CURVE), 1)
		expect.near(GemRewards.multiplier(204, CURVE), 0.625)
		expect.equal(GemRewards.multiplier(1000, CURVE), 0.25)
	end)

	t.test("amount rounds and pays at least 1", function()
		local gems = GemRewards.amount(10, 1, 0.9, 0, CURVE)
		expect.equal(gems, 30)
		expect.equal((GemRewards.amount(1, 1000, 0.9, 0, CURVE)), 1)
		expect.equal((GemRewards.amount(0, 1, 0.9, 0, CURVE)), 0)
	end)

	t.test("the cap shrinks with the curve", function()
		expect.equal(GemRewards.capFor(60, 1, CURVE), 60)
		expect.equal(GemRewards.capFor(60, 72, CURVE), 20)
		expect.equal(GemRewards.capFor(60, 1000, CURVE), 5)
	end)

	t.test("surprise only in the hook phase", function()
		local gems, surprise = GemRewards.amount(10, 1, 0.05, 1, CURVE)
		expect.equal(surprise, 5)
		expect.equal(gems, 150)
		local _, later = GemRewards.amount(10, 30, 0.05, 1, CURVE)
		expect.equal(later, 1)
	end)
end
