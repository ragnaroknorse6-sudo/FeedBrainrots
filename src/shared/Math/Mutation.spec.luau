--!strict
-- Unit tests for Mutation. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Mutation = require(script.Parent.Mutation)

return function(t: any)
	local expect = t.expect

	t.test("a food raises only its own mutation and leaves Config alone", function()
		local before = Config.Mutations.Frozen.chance
		local boosted = Mutation.withFood(Config.Mutations, Config.Foods.IceCream)
		expect.near(boosted.Frozen.chance, before + Config.Foods.IceCream.mutationChance)
		expect.equal(boosted.Frozen.incomeMult, Config.Mutations.Frozen.incomeMult)
		expect.equal(boosted.Gilded.chance, Config.Mutations.Gilded.chance)
		expect.equal(Config.Mutations.Frozen.chance, before)
	end)

	t.test("plain food and no food change nothing", function()
		expect.equal(Mutation.withFood(Config.Mutations, Config.Foods.Taco), Config.Mutations)
		expect.equal(Mutation.withFood(Config.Mutations, nil), Config.Mutations)
	end)

	t.test("a Lucky Taco multiplies every chance", function()
		local lucky = Mutation.withFood(Config.Mutations, Config.Foods.LuckyTaco)
		for id, def in Config.Mutations do
			expect.near(lucky[id].chance, def.chance * (Config.Foods.LuckyTaco.mutationMult or 1))
			local fed = Mutation.withFood(Config.Mutations, Config.Foods.LuckyTaco, 4)
			expect.near(fed[id].chance, def.chance * 4) -- the higher one, not both
			expect.equal(lucky[id].incomeMult, def.incomeMult)
		end
	end)

	t.test("only a better mutation replaces one", function()
		expect.truthy(Mutation.isBetter(nil, "Gilded", Config.Mutations))
		expect.truthy(Mutation.isBetter("Gilded", "Prismatic", Config.Mutations))
		expect.falsy(Mutation.isBetter("Prismatic", "Gilded", Config.Mutations))
		expect.falsy(Mutation.isBetter("Gilded", "Gilded", Config.Mutations))
		expect.falsy(Mutation.isBetter(nil, "Nope", Config.Mutations))
	end)

	t.test("every mutation has a look and a label colour", function()
		for id in Config.Mutations do
			expect.truthy(Config.MutationFx.Looks[id])
			expect.truthy((Config.Collection.MutationColors :: any)[id])
		end
		expect.equal(#Config.Index.MutationOrder, 10)
		for _, id in Config.Index.MutationOrder do
			expect.truthy(Config.Mutations[id])
		end
	end)
end
