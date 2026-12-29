--!strict
-- Unit tests for Rank. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Rank = require(script.Parent.Rank)

local QUEUE = Config.Arena.Queue

return function(t: any)
	local expect = t.expect

	t.test("a rating has one tier", function()
		expect.equal(Rank.tier(0), 1)
		for i, tier in Config.Arena.Tiers do
			expect.equal(Rank.tier(tier.from), i)
			expect.equal(Rank.tier(tier.from - 1), math.max(i - 1, 1))
		end
	end)

	t.test("elo: even players trade the same points, an upset pays more", function()
		expect.equal(Rank.elo(1000, 1000, 1, 0), 1020)
		expect.equal(Rank.elo(1000, 1000, 0, 0), 980)
		expect.equal(Rank.elo(1000, 1000, 0.5, 50), 1000)
		expect.truthy(Rank.elo(1000, 1400, 1, 50) > Rank.elo(1000, 1000, 1, 50))
		expect.equal(Rank.elo(5, 5, 0, 0), 0)
	end)

	t.test("ranked needs enough creatures, some at the top level", function()
		local list: { any } = {}
		for i = 1, Config.Arena.Ranked.NeedOwned do
			list[i] = { level = 1 }
		end
		expect.truthy(Rank.locked(list))
		for i = 1, Config.Arena.Ranked.NeedMaxLevel do
			list[i].level = #Config.Growth
		end
		expect.equal(Rank.locked(list), nil)
	end)

	t.test("the search widens with the wait, up to a limit", function()
		expect.truthy(Rank.canMeet(1000, 0, 1000 + QUEUE.Range, 0))
		expect.falsy(Rank.canMeet(1000, 0, 1001 + QUEUE.Range, 0))
		expect.falsy(Rank.canMeet(1000, 0, 1001 + QUEUE.Range, 999))
		expect.truthy(Rank.canMeet(1000, 999, 1000 + QUEUE.RangeMax, 999))
		expect.falsy(Rank.canMeet(1000, 999, 1001 + QUEUE.RangeMax, 999))
	end)
end
