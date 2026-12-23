--!strict
-- Unit tests for Combo. Run with src/server/Tests/RunTests.

local Combo = require(script.Parent.Combo)

local RECIPES = { { foods = { "A", "B", "C" }, creatureId = "X", rarity = "Mythic" } }

local function fed(foods: { string }, gap: number): { Combo.Bite }
	local history: { Combo.Bite } = {}
	for index, food in foods do
		Combo.push(history, food, (index - 1) * gap, 4)
	end
	return history
end

return function(t: any)
	local expect = t.expect

	t.test("matches the last foods in order, whatever came before", function()
		expect.equal(Combo.match(fed({ "A", "B", "C" }, 1), RECIPES, 2, 30, "Mythic"), RECIPES[1])
		expect.equal(
			Combo.match(fed({ "C", "A", "B", "C" }, 1), RECIPES, 3, 30, "Mythic"),
			RECIPES[1]
		)
	end)

	t.test("refuses a wrong order, an interruption and a short history", function()
		expect.equal(Combo.match(fed({ "B", "A", "C" }, 1), RECIPES, 2, 30, "Mythic"), nil)
		expect.equal(Combo.match(fed({ "A", "B", "B", "C" }, 1), RECIPES, 3, 30, "Mythic"), nil)
		expect.equal(Combo.match(fed({ "B", "C" }, 1), RECIPES, 1, 30, "Mythic"), nil)
		expect.equal(Combo.match({}, RECIPES, 0, 30, "Mythic"), nil)
	end)

	t.test("the whole recipe must fit in the window", function()
		expect.equal(Combo.match(fed({ "A", "B", "C" }, 15), RECIPES, 30, 30, "Mythic"), RECIPES[1])
		expect.equal(Combo.match(fed({ "A", "B", "C" }, 16), RECIPES, 32, 30, "Mythic"), nil)
	end)

	t.test("push keeps only the newest bites", function()
		local history = fed({ "A", "B", "C", "D", "E" }, 1)
		expect.equal(#history, 4)
		expect.equal(history[1].food, "B")
	end)

	t.test("only a creature of the recipe's rarity matches", function()
		expect.equal(Combo.match(fed({ "A", "B", "C" }, 1), RECIPES, 2, 30, "Legendary"), nil)
	end)
end
