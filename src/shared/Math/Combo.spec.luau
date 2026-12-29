--!strict
-- Unit tests for Combo. Run with src/server/Tests/RunTests.

local Combo = require(script.Parent.Combo)

local RECIPES: { Combo.Recipe } = {
	{ id = "Pair", foods = { "Taco", "Noodles" } },
	{ id = "Trio", foods = { "BreadCrumb", "Taco", "Banana" } },
}

return function(t: any)
	local expect = t.expect

	t.test("unlocks once every food was eaten, in any order", function()
		local found = Combo.unlocked({ Noodles = false, Taco = true }, RECIPES, {})
		expect.equal(#found, 1)
		expect.equal(found[1].id, "Pair")
		expect.falsy(found[1].empowered)
	end)

	t.test("needs every food and never repeats a combo", function()
		expect.equal(#Combo.unlocked({ Taco = false, Banana = false }, RECIPES, {}), 0)
		local eaten = { Taco = false, Noodles = false }
		expect.equal(#Combo.unlocked(eaten, RECIPES, { Pair = true }), 0)
		expect.equal(#Combo.unlocked(eaten, RECIPES, { Pair = false }), 0)
	end)

	t.test("empowered only if every food was eaten in its weather", function()
		local eaten = { Taco = true, Noodles = true }
		expect.truthy(Combo.unlocked(eaten, RECIPES, {})[1].empowered)
	end)
end
