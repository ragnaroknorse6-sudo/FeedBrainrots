--!strict
-- Unit tests for Feed. Run with src/server/Tests/RunTests.

local Feed = require(script.Parent.Feed)

return function(t: any)
	local expect = t.expect

	t.test("xp scales with rarity and favourite food", function()
		expect.equal(Feed.xpFor(10, 1, false, 2), 10)
		expect.equal(Feed.xpFor(10, 2.5, true, 2), 50)
	end)

	t.test("the arc falls under gravity", function()
		expect.equal(Feed.position(Vector3.zero, Vector3.new(10, 0, 0), 100, 0), Vector3.zero)
		expect.equal(Feed.position(Vector3.zero, Vector3.new(10, 0, 0), 100, 1).Y, -50)
	end)

	t.test("segment hit test", function()
		local a, b = Vector3.zero, Vector3.new(10, 0, 0)
		expect.truthy(Feed.segmentHits(a, b, Vector3.new(5, 3, 0), 4))
		expect.falsy(Feed.segmentHits(a, b, Vector3.new(5, 6, 0), 4))
	end)
end
