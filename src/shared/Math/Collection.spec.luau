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

	local function worth(values: { [string]: number }): (any) -> number?
		return function(other: any): number?
			return values[other.uid]
		end
	end

	t.test("a stashed creature takes a free slot", function()
		local creatures, stash = { record("a", 1) }, { record("b", 0), record("c", 0) }
		local placed, replaced = Collection.place(creatures, stash, "c", 2, worth({ a = 1 }))
		expect.equal(placed and placed.uid, "c")
		expect.equal(placed and placed.slot, 2)
		expect.equal(replaced, nil)
		expect.equal(#stash, 1)
		expect.equal(#creatures, 2)
	end)

	t.test("on a full base it swaps with the least worth, skipping any that can't move", function()
		local creatures = { record("a", 1), record("b", 2), record("d", 3) }
		local stash = { record("c", 0) }
		-- "a" has no worth: it is being stolen.
		local placed, replaced = Collection.place(creatures, stash, "c", 3, worth({ b = 9, d = 4 }))
		expect.equal(placed and placed.slot, 3)
		expect.equal(replaced and replaced.uid, "d")
		expect.equal(replaced and replaced.slot, 0)
		expect.equal(creatures[3].uid, "c")
		expect.equal(stash[1].uid, "d")
		expect.equal(#stash, 1)
	end)

	t.test("nothing changes if it isn't stashed or nothing can move", function()
		local creatures, stash = { record("a", 1) }, { record("c", 0) }
		expect.equal(Collection.place(creatures, stash, "a", 1, worth({ a = 1 })), nil)
		expect.equal(Collection.place(creatures, stash, "c", 1, worth({})), nil)
		expect.equal(creatures[1].uid, "a")
		expect.equal(stash[1].slot, 0)
	end)

	local function anyOf(): boolean
		return true
	end

	t.test("fusing keeps the most fed and uses up the least fed", function()
		local fed, some = record("fed", 0), record("some", 2)
		fed.xp, some.xp = 50, 5
		local keep, used = Collection.fusion(
			{ record("a", 1), some },
			{ fed, record("b", 0) },
			"x",
			3,
			anyOf
		)
		expect.equal(keep and keep.uid, "fed")
		expect.equal(#used, 2)
		expect.equal(used[1].uid, "a")
		expect.equal(used[2].uid, "b")
	end)

	t.test("fusing keeps one on the base when none was fed", function()
		local keep = Collection.fusion(
			{ record("a", 1) },
			{ record("b", 0), record("c", 0) },
			"x",
			3,
			anyOf
		)
		expect.equal(keep and keep.uid, "a")
	end)

	t.test("mutated, other and busy creatures don't fuse", function()
		local golden, other = record("g", 1), record("o", 2)
		golden.mutation, other.id = "Golden", "y"
		local base = { golden, other, record("a", 3), record("b", 4), record("c", 5) }
		expect.truthy(Collection.fusion(base, {}, "x", 3, anyOf) ~= nil)
		local keep, used = Collection.fusion(base, {}, "x", 3, function(one: any): boolean
			return one.uid ~= "c"
		end)
		expect.equal(keep, nil)
		expect.equal(#used, 0)
		expect.truthy(Config.Mutations[Config.Collection.FuseMutation] ~= nil)
	end)

	t.test("finds by uid", function()
		expect.equal(Collection.find({ record("a", 1), record("b", 2) }, "b"), 2)
		expect.equal(Collection.find({}, "b"), nil)
	end)
end
