--!strict
-- Unit tests for Index and its config. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Index = require(script.Parent.Index)

local CREATURES: any = {
	Big = { rarity = "Common", baseIncome = 5 },
	Small = { rarity = "Common", baseIncome = 1 },
	Star = { rarity = "Rare", baseIncome = 9 },
}

return function(t: any)
	local expect = t.expect

	t.test("a row lists its rarity only, weakest first", function()
		local ids = Index.idsOf(CREATURES, "Common")
		expect.equal(#ids, 2)
		expect.equal(ids[1], "Small")
		expect.equal(#Index.idsOf(CREATURES, "Epic"), 0)
	end)

	t.test("a find is new once per mutation", function()
		local discovered = {}
		expect.truthy(Index.discover(discovered, "Big", "None"))
		expect.falsy(Index.discover(discovered, "Big", "None"))
		expect.truthy(Index.discover(discovered, "Big", "Golden"))
		expect.equal((Index.progress(CREATURES, discovered, "Common")), 1)
	end)

	t.test("a row pays once, when complete", function()
		local discovered = {}
		Index.discover(discovered, "Big", "Golden")
		expect.falsy(Index.canClaim(CREATURES, discovered, {}, "Common"))
		Index.discover(discovered, "Small", "None")
		expect.truthy(Index.canClaim(CREATURES, discovered, {}, "Common"))
		expect.falsy(Index.canClaim(CREATURES, discovered, { Common = true }, "Common"))
	end)

	t.test("a rarity with no creatures never pays", function()
		expect.falsy(Index.canClaim(CREATURES, {}, {}, "Epic"))
		expect.falsy(Index.canClaim(CREATURES, {}, {}, "Nope"))
	end)

	t.test("every rarity has a row, in order, and a reward", function()
		local rows = Config.Index.Rows
		local rarities = 0
		for _ in Config.Rarities do
			rarities += 1
		end
		expect.equal(#rows, rarities)
		for order, rarity in rows do
			expect.equal(Config.Rarities[rarity].order, order)
			local reward = Config.Index.RowRewards[rarity]
			expect.truthy(reward ~= nil)
			if reward.kind == "Food" then
				expect.truthy(Config.Foods[reward.foodId :: any] ~= nil)
			end
		end
	end)

	t.test("every mutation has a dot", function()
		local count = 0
		for id in Config.Mutations do
			count += 1
			expect.truthy(table.find(Config.Index.MutationOrder, id) ~= nil)
			expect.truthy(Config.MutationFx.Looks[id] ~= nil)
		end
		expect.equal(count, #Config.Index.MutationOrder)
	end)
end
