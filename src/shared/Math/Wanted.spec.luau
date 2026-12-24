--!strict
-- Unit tests for Wanted. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Wanted = require(script.Parent.Wanted)

return function(t: any)
	local expect = t.expect
	local WANTED = Config.Wanted

	t.test("stars stop at the most", function()
		expect.equal(Wanted.add(0), 1)
		expect.equal(Wanted.add(WANTED.MaxStars), WANTED.MaxStars)
	end)

	t.test("one star goes per quiet spell, never below none", function()
		expect.equal(Wanted.decayed(3, WANTED.DecaySeconds - 1), 3)
		expect.equal(Wanted.decayed(3, WANTED.DecaySeconds), 2)
		expect.equal(Wanted.decayed(3, WANTED.DecaySeconds * 9), 0)
		expect.equal(Wanted.decayed(3, -5), 3)
	end)

	t.test("pay grows with stars and income, with a floor", function()
		expect.equal(Wanted.loot(2, 0), 2 * WANTED.MinCash)
		expect.equal(Wanted.bounty(3, 1000), 3 * 1000 * WANTED.BountySeconds)
		expect.truthy(Wanted.bounty(1, 1000) > Wanted.loot(1, 1000))
	end)
end
