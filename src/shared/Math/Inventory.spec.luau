--!strict
-- Unit tests for Inventory. Run with src/server/Tests/RunTests.

local Inventory = require(script.Parent.Inventory)

local ITEMS = { { id = "A" }, { id = "B" }, { id = "C" } }

local function owner(...: string): (id: string) -> boolean
	local ids = { ... }
	return function(id: string): boolean
		return table.find(ids, id) ~= nil
	end
end

return function(t: any)
	local expect = t.expect

	t.test("the best jetpack flies until one is chosen", function()
		expect.equal(Inventory.jetpackTier(ITEMS, owner(), nil), 0)
		expect.equal(Inventory.jetpackTier(ITEMS, owner("A", "B"), nil), 2)
		expect.equal(Inventory.jetpackTier(ITEMS, owner("A", "B"), "A"), 1)
		expect.equal(Inventory.jetpackTier(ITEMS, owner("A", "B"), ""), 0)
	end)

	t.test("a jetpack that isn't owned never flies", function()
		expect.equal(Inventory.jetpackTier(ITEMS, owner("A"), "C"), 1)
		expect.equal(Inventory.jetpackTier(ITEMS, owner(), "C"), 0)
	end)

	t.test("the highest owned tier of a track", function()
		expect.equal(Inventory.trackTier("Lock", 4, owner()), 1)
		expect.equal(Inventory.trackTier("Lock", 4, owner("Lock2", "Lock3")), 3)
	end)
end
