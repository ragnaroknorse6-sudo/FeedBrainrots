--!strict
-- Unit tests for SpeedTiers. Run with src/server/Tests/RunTests.

local SpeedTiers = require(script.Parent.SpeedTiers)

local LADDER: SpeedTiers.Ladder = {
	Count = 16,
	BaseSpeed = 16,
	PerTier = 2,
	Cap = 48,
	PointsBase = 50,
	PointsGrowth = 1.6,
	CashBase = 2000,
	CashGrowth = 2.5,
	RebirthKeep = 0.5,
}
local DEFS = { Taco = { bonus = 0.2, seconds = 10 }, Potion = { bonus = 0.5, seconds = 300 } }

return function(t: any)
	local expect = t.expect

	t.test("speed climbs 2 per tier and caps at 48", function()
		expect.equal(SpeedTiers.baseSpeed(0, LADDER), 16)
		expect.equal(SpeedTiers.baseSpeed(8, LADDER), 32)
		expect.equal(SpeedTiers.baseSpeed(16, LADDER), 48)
		expect.equal(SpeedTiers.baseSpeed(99, LADDER), 48)
	end)

	t.test("tier costs grow and stop at the top", function()
		local p1, c1 = SpeedTiers.cost(1, LADDER)
		expect.equal(p1, 50)
		expect.equal(c1, 2000)
		local p2, c2 = SpeedTiers.cost(2, LADDER)
		expect.equal(p2, 80)
		expect.equal(c2, 5000)
		expect.equal((SpeedTiers.cost(17, LADDER)), nil)
		expect.equal((SpeedTiers.cost(0, LADDER)), nil)
	end)

	t.test("active boosts add, expired ones don't, the cap holds", function()
		expect.near(SpeedTiers.walkSpeed(0, { Taco = 200 }, 100, DEFS, LADDER), 16 * 1.2)
		expect.equal(SpeedTiers.walkSpeed(0, { Taco = 50 }, 100, DEFS, LADDER), 16)
		expect.equal(SpeedTiers.walkSpeed(0, { Nope = 999 }, 100, DEFS, LADDER), 16)
		expect.equal(SpeedTiers.walkSpeed(16, { Potion = 999, Taco = 999 }, 100, DEFS, LADDER), 48)
	end)

	t.test("rebirth keeps half the tier", function()
		expect.equal(SpeedTiers.afterRebirth(9, LADDER), 4)
		expect.equal(SpeedTiers.afterRebirth(16, LADDER), 8)
	end)

	t.test("allowed distance has a floor and slack", function()
		expect.near(SpeedTiers.allowedDistance(16, 0.5, 1.6, 20), 12.8)
		expect.near(SpeedTiers.allowedDistance(8, 1, 1.6, 20), 20)
	end)

	t.test("a tier item counts as reached at or past its tier", function()
		expect.equal(SpeedTiers.itemTier("SpeedTier12", "SpeedTier"), 12)
		expect.equal(SpeedTiers.itemTier("SkyBow", "SpeedTier"), nil)
		expect.equal(SpeedTiers.reached("SpeedTier3", "SpeedTier", 3), true)
		expect.equal(SpeedTiers.reached("SpeedTier3", "SpeedTier", 2), false)
		expect.equal(SpeedTiers.reached("SkyBow", "SpeedTier", 16), false)
	end)

	t.test("excess builds past the limit and is worked off", function()
		expect.equal(SpeedTiers.excess(0, 10, 25, 0.5), 0)
		expect.equal(SpeedTiers.excess(0, 1000, 20, 0.5), 990)
		expect.equal(SpeedTiers.excess(50, 0, 20, 1), 30)
		expect.equal(SpeedTiers.excess(5, 0, 20, 1), 0)
	end)
end
