--!strict
-- Unit tests for Collection. Run with src/server/Tests/RunTests.

local Collection = require(script.Parent.Collection)
local Config = require(script.Parent.Parent.Config)

local function record(uid: string, slot: number): any
	return { uid = uid, id = "x", level = 1, xp = 0, slot = slot }
end

return function(t: any)
	local expect = t.expect

	t.test("the lowest free slot, or none", function()
		expect.equal(Collection.freeSlot({ record("a", 1), record("b", 3) }, 3), 2)
		expect.equal(Collection.freeSlot({ record("a", 1) }, 1), nil)
	end)

	t.test("the stash refills free slots, oldest first, and keeps the rest", function()
		local creatures = { record("a", 2) }
		local stash = { record("b", 0), record("c", 0), record("d", 0) }
		local moved = Collection.refill(creatures, stash, 3)
		expect.equal(#moved, 2)
		expect.equal(moved[1].uid, "b")
		expect.equal(moved[1].slot, 1)
		expect.equal(moved[2].slot, 3)
		expect.equal(#stash, 1)
		expect.equal(stash[1].uid, "d")
	end)

	t.test("sells for the ratio; unpriced creatures can't be sold", function()
		expect.equal(Collection.sellValue(201, 0.5), 100)
		expect.equal(Collection.sellValue(nil, 0.5), nil)
		expect.truthy(Config.Collection.SellRatio < 1)
		expect.truthy(Config.Collection.StashSize > 0)
	end)

	t.test("finds by uid", function()
		expect.equal(Collection.find({ record("a", 1), record("b", 2) }, "b"), 2)
		expect.equal(Collection.find({}, "b"), nil)
	end)
end
