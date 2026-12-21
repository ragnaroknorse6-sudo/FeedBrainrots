--!strict
-- Unit tests for Receipts. Run with src/server/Tests/RunTests.

local Receipts = require(script.Parent.Receipts)

return function(t: any)
	local expect = t.expect

	t.test("a replayed receipt is refused", function()
		local list: { string } = {}
		expect.truthy(Receipts.record(list, "a", 3))
		expect.falsy(Receipts.record(list, "a", 3))
		expect.equal(#list, 1)
	end)

	t.test("only the newest receipts are kept", function()
		local list: { string } = {}
		for _, id in { "a", "b", "c", "d" } do
			Receipts.record(list, id, 3)
		end
		expect.equal(#list, 3)
		expect.equal(list[1], "b")
		expect.truthy(Receipts.record(list, "a", 3))
	end)

	t.test("finds the product for a Robux price", function()
		local tiers = { { robux = 25, productId = 7 }, { robux = 49, productId = 0 } }
		expect.equal(Receipts.productFor(tiers, 25), 7)
		expect.equal(Receipts.productFor(tiers, 49), nil)
		expect.equal(Receipts.productFor(tiers, 99), nil)
	end)

	t.test("a saved choice must match and be fresh", function()
		expect.truthy(Receipts.intentValid("a", 7, 100, 200, 7, 900))
		expect.falsy(Receipts.intentValid("", 7, 100, 200, 7, 900))
		expect.falsy(Receipts.intentValid("a", 8, 100, 200, 7, 900))
		expect.falsy(Receipts.intentValid("a", 7, 100, 2000, 7, 900))
		expect.falsy(Receipts.intentValid("a", 7, 300, 200, 7, 900))
	end)

	t.test("fallback Gems follow the rate", function()
		expect.equal(Receipts.fallbackGems(25, 10, 1), 250)
		expect.equal(Receipts.fallbackGems(0, 10, 1), 0)
		expect.equal(Receipts.fallbackGems(25, 10, 0.5), 125)
	end)
end
