--!strict
-- Unit tests for Pricing. Run with src/server/Tests/RunTests.

local Pricing = require(script.Parent.Pricing)

local RATES: Pricing.Rates = {
	CashPerRobux = 5_000,
	TierMultiplier = 3,
	GemsPerRobux = 10,
	GemsFactor = 1,
	SigFigs = 3,
}

local function item(fields: any): any
	local base = {
		id = "x",
		category = "Weapon",
		name = "X",
		rarity = "Common",
		currency = "Cash",
		price = 0,
		limited = false,
	}
	for key, value in fields do
		base[key] = value
	end
	return base
end

return function(t: any)
	local expect = t.expect

	t.test("rounds to significant figures", function()
		expect.equal(Pricing.roundSig(123456, 3), 123000)
		expect.equal(Pricing.roundSig(0.5, 3), 0.5)
		expect.equal(Pricing.roundSig(0, 3), 0)
	end)

	t.test("cash price scales by tier", function()
		expect.equal(Pricing.cashFor(100, 1, RATES), 500_000)
		expect.equal(Pricing.cashFor(100, 2, RATES), 1_500_000)
		expect.equal(Pricing.cashFor(100, 6, RATES), 122_000_000) -- 121.5M rounded to 3 figures
	end)

	t.test("gems price follows the rate", function()
		expect.equal(Pricing.gemsFor(25, RATES), 250)
	end)

	t.test("a standard item gets all three prices", function()
		local q = Pricing.quote(item({ robux = 49, rarity = "Rare" }), 3, RATES)
		expect.equal(q.free, false)
		expect.equal(q.robux, 49)
		expect.equal(q.cash, Pricing.cashFor(49, 3, RATES))
		expect.equal(q.gems, 490)
	end)

	t.test("an explicit cash price wins over the formula", function()
		local q = Pricing.quote(item({ price = 25_000, robux = 49 }), 2, RATES)
		expect.equal(q.cash, 25_000)
		expect.equal(q.gems, 490)
	end)

	t.test("free and robux-only items", function()
		expect.truthy(Pricing.quote(item({}), 1, RATES).free)
		expect.truthy(Pricing.quote(item({ access = "Free", robux = 5 }), 1, RATES).free)
		local q = Pricing.quote(item({ access = "RobuxOnly", robux = 199 }), 1, RATES)
		expect.equal(q.robux, 199)
		expect.equal(q.cash, nil)
		expect.equal(q.gems, nil)
	end)

	t.test("a cash-only legacy item has no robux or gems price", function()
		local q = Pricing.quote(item({ price = 25_000 }), 2, RATES)
		expect.equal(q.cash, 25_000)
		expect.equal(q.gems, nil)
		expect.equal(q.robux, nil)
	end)
end
