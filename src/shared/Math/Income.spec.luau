--!strict
-- Unit tests for Income and Format. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Format = require(script.Parent.Format)
local Income = require(script.Parent.Income)

local TABLES: Income.Tables = {
	creatures = { a = { baseIncome = 10 } },
	growth = { [3] = { incomeMult = 2 } },
	mutations = { Golden = { incomeMult = 2 } },
	rebirths = { [1] = { incomeMult = 1.5 } },
	passMult = 2,
}

local function record(id: string, level: number, mutation: string?): any
	return { uid = "u", id = id, level = level, xp = 0, slot = 1, mutation = mutation }
end

return function(t: any)
	local expect = t.expect

	t.test("multiplies base by size, mutation, rebirth and pass", function()
		expect.near(Income.creature(record("a", 1, nil), 0, TABLES), 20)
		expect.near(Income.creature(record("a", 3, "Golden"), 1, TABLES), 120)
	end)

	t.test("meals count only when asked for", function()
		local withMeals = table.clone(TABLES)
		withMeals.mealMult = function()
			return 1.25
		end
		expect.near(Income.creature(record("a", 1, nil), 0, withMeals), 25)
	end)

	t.test("sums a base; unknown creatures earn nothing", function()
		local list = { record("a", 1, nil), record("zzz", 1, nil), record("a", 1, "Golden") }
		expect.near(Income.total(list, 0, TABLES), 60)
	end)

	t.test("every Config mutation has a multiplier", function()
		for _, def in Config.Mutations do
			expect.truthy(def.incomeMult > 1)
		end
	end)

	t.test("abbreviates, rounding down", function()
		expect.equal(Format.abbreviate(0), "0")
		expect.equal(Format.abbreviate(999), "999")
		expect.equal(Format.abbreviate(1200), "1.2K")
		expect.equal(Format.abbreviate(999999), "999.9K")
		expect.equal(Format.abbreviate(3400000), "3.4M")
		expect.equal(Format.abbreviate(5600000000), "5.6B")
		expect.equal(Format.abbreviate(2000000), "2M")
	end)
end
