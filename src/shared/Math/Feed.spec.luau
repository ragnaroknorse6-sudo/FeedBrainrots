--!strict
-- Unit tests for Feed. Run with src/server/Tests/RunTests.

local Feed = require(script.Parent.Feed)

return function(t: any)
	local expect = t.expect

	t.test("xp scales with rarity and favourite food", function()
		expect.equal(Feed.xpFor(10, 1, false, 2), 10)
		expect.equal(Feed.xpFor(10, 2.5, true, 2), 50)
	end)

	t.test("the best food is the held one with the most XP, favourites counted", function()
		local foods: any = { Crumb = { xp = 1 }, Taco = { xp = 10 }, Ice = { xp = 15 } }
		expect.equal(Feed.best({ Crumb = 5, Taco = 1, Ice = 1 }, foods, "Crumb", 2), "Ice")
		expect.equal(Feed.best({ Taco = 1, Ice = 1 }, foods, "Taco", 2), "Taco")
		expect.equal(Feed.best({ Crumb = 1, Ice = 0 }, foods, "Ice", 2), "Crumb")
		expect.equal(Feed.best({ Old = 3 }, foods, "Taco", 2), nil)
		local function notIce(id: string): boolean
			return id ~= "Ice"
		end
		expect.equal(Feed.best({ Taco = 1, Ice = 1 }, foods, "Ice", 2, notIce), "Taco")
	end)

	t.test("the picker goes round the usable foods", function()
		local order = { "Crumb", "Taco", "Ice" }
		local function notTaco(id: string): boolean
			return id ~= "Taco"
		end
		expect.equal(Feed.nextFood(order, "Crumb", 1, notTaco), "Ice")
		expect.equal(Feed.nextFood(order, "Crumb", -1, notTaco), "Ice")
		expect.equal(Feed.nextFood(order, "Ice", 1, notTaco), "Crumb")
		expect.equal(
			Feed.nextFood(order, "Ice", 1, function(id: string): boolean
				return id == "Ice"
			end),
			nil
		)
	end)

	t.test("only listed packs have a price", function()
		local packs = { { count = 1, mult = 1 }, { count = 5, mult = 0.9 } }
		expect.equal(Feed.packPrice(500, 1, packs), 500)
		expect.equal(Feed.packPrice(500, 5, packs), 2250)
		expect.equal(Feed.packPrice(500, 2, packs), nil)
		expect.equal(Feed.packPrice(500, -1, packs), nil)
	end)

	t.test("the arc falls under gravity", function()
		expect.equal(Feed.position(Vector3.zero, Vector3.new(10, 0, 0), 100, 0), Vector3.zero)
		expect.equal(Feed.position(Vector3.zero, Vector3.new(10, 0, 0), 100, 1).Y, -50)
	end)

	t.test("launch direction lands on a reachable target", function()
		local origin, target = Vector3.new(0, 1.5, 0), Vector3.new(18, 0, 24) -- 30 studs away; the reach is about 41
		local speed, gravity = 70, 120
		local dir = Feed.launchDirection(origin, target, speed, gravity)
		expect.truthy(math.abs(dir.Magnitude - 1) < 1e-6)
		-- flight time to the target's horizontal distance, then compare height
		local flat = Vector3.new(dir.X, 0, dir.Z).Magnitude * speed
		local time = 30 / flat
		local landed = Feed.position(origin, dir * speed, gravity, time)
		expect.truthy((landed - target).Magnitude < 0.01)
	end)

	t.test("launch direction falls back to 45 degrees out of range", function()
		local dir = Feed.launchDirection(Vector3.zero, Vector3.new(0, 0, 5000), 70, 120)
		expect.truthy(math.abs(dir.Y - math.sin(math.pi / 4)) < 1e-6)
		expect.truthy(Feed.launchDirection(Vector3.zero, Vector3.new(0, 9, 0), 70, 120).Y > 0.99)
	end)

	t.test("segment hit test", function()
		local a, b = Vector3.zero, Vector3.new(10, 0, 0)
		expect.truthy(Feed.segmentHits(a, b, Vector3.new(5, 3, 0), 4))
		expect.falsy(Feed.segmentHits(a, b, Vector3.new(5, 6, 0), 4))
	end)
end
