--!strict
-- Unit tests for Meal. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Meal = require(script.Parent.Meal)

local FOODS = Config.Foods
local MEAL = Config.Feed.Meal

local function record(level: number, foodId: string?, secondsLeft: number?): any
	return {
		uid = "u",
		id = "MuggloSippito", -- favourite: Taco
		level = level,
		xp = 0,
		slot = 1,
		meal = if foodId then { foodId = foodId, secondsLeft = secondsLeft or 1 } else nil,
	}
end

return function(t: any)
	local expect = t.expect
	local taco: any = FOODS.Taco.meal
	local burger: any = FOODS.GoldenBurger.meal

	t.test("no meal gives nothing; a favourite food is stronger", function()
		expect.equal(Meal.bonus(record(1), "income"), 0)
		expect.near(Meal.bonus(record(1, "GoldenBurger"), "income"), burger.income)
		expect.near(Meal.incomeMult(record(1, "Taco")), 1 + taco.income * MEAL.FavouriteMult)
		expect.equal(Meal.bonus(record(1, "Taco"), "steal"), 0)
		expect.equal(Meal.bonus(record(1, "OldFood"), "income"), 0)
	end)

	t.test("the Golden Burger does all four", function()
		for _, kind in { "income", "steal", "xp", "luck" } do
			expect.truthy(Meal.bonus(record(1, "GoldenBurger"), kind :: any) > 0)
		end
	end)

	t.test("the same food adds time to the cap, another replaces it", function()
		local meal: any = Meal.eat(nil, "Taco")
		expect.equal(meal.secondsLeft, taco.seconds)
		meal = Meal.eat(meal, "Taco")
		expect.equal(meal.secondsLeft, taco.seconds * 2)
		for _ = 1, MEAL.MaxStacks do
			meal = Meal.eat(meal, "Taco")
		end
		expect.equal(meal.secondsLeft, taco.seconds * MEAL.MaxStacks)
		expect.equal((Meal.eat(meal, "BreadCrumb") :: any).foodId, "Taco")
		meal = Meal.eat(meal, "GoldenBurger")
		expect.equal(meal.foodId, "GoldenBurger")
		expect.equal(meal.secondsLeft, burger.seconds)
	end)

	t.test("a fully grown creature only eats what helps it", function()
		local max = #Config.Growth
		expect.truthy(Meal.helps(record(1), "BreadCrumb"))
		expect.falsy(Meal.helps(record(max), "BreadCrumb"))
		expect.falsy(Meal.helps(record(max), "HotSauce"))
		expect.truthy(Meal.helps(record(max), "Taco"))
		expect.truthy(Meal.helps(record(max, "IceCream", 1), "Taco"))
		expect.falsy(Meal.helps(record(max, "Taco", taco.seconds * MEAL.MaxStacks), "Taco"))
	end)

	t.test("time runs out", function()
		local fed = record(1, "Taco", 2)
		expect.falsy(Meal.tick(fed, 1.5))
		expect.near(fed.meal.secondsLeft, 0.5)
		expect.truthy(Meal.tick(fed, 1))
		expect.equal(fed.meal, nil)
		expect.falsy(Meal.tick(fed, 1))
	end)

	t.test("describes the time left", function()
		expect.equal(Meal.describe({ foodId = "Taco", secondsLeft = 64.2 }), "Hustle 1:05")
	end)
end
