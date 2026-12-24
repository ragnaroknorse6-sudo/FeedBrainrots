--!strict
-- Unit tests for Orders. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Orders = require(script.Parent.Orders)

return function(t: any)
	local expect = t.expect

	local function creature(id: string, level: number, uid: string, mutation: string?): any
		return { id = id, level = level, uid = uid, xp = 0, slot = 0, mutation = mutation }
	end
	local common = Config.Orders.Orders[1]

	t.test("a period has different orders and lasts Seconds", function()
		local period, endsAt = Orders.period(4 * Config.Orders.Seconds + 5)
		expect.equal(period, 4)
		expect.equal(endsAt, 5 * Config.Orders.Seconds)
		for index = 1, 40 do
			local seen: { [string]: boolean } = {}
			local set = Orders.set(index)
			expect.equal(#set, Config.Orders.Count)
			for _, order in set do
				expect.falsy(seen[order.id])
				seen[order.id] = true
			end
		end
	end)

	t.test("every order names a real rarity or element that can fill it", function()
		for _, order in Config.Orders.Orders do
			local fits = false
			for id in Config.Creatures :: any do
				fits = fits or Orders.fits(order, creature(id, 1, "a"))
			end
			expect.truthy(fits)
		end
	end)

	t.test("mutated creatures are kept and the lowest level goes first", function()
		local stash = {
			creature("SneakeroToastini", 5, "a"),
			creature("SneakeroToastini", 1, "b", "Golden"),
			creature("SneakeroToastini", 1, "c"),
			creature("SneakeroToastini", 2, "d"),
			creature("SneakeroToastini", 3, "e"),
		}
		expect.truthy(Orders.take(common, stash))
		expect.equal(#stash, 2)
		expect.equal(stash[1].uid, "a")
		expect.equal(stash[2].uid, "b")
	end)

	t.test("an element order never takes a Legendary", function()
		for _, order in Config.Orders.Orders do
			if order.team == "Fire" then
				expect.truthy(Orders.fits(order, creature("LampadinoFlickero", 1, "a")))
				expect.falsy(Orders.fits(order, creature("VolcanitoBubbolo", 1, "b")))
			end
		end
	end)

	t.test("too few changes nothing", function()
		local stash = { creature("SneakeroToastini", 1, "a"), creature("SneakeroToastini", 1, "b") }
		expect.falsy(Orders.take(common, stash))
		expect.equal(#stash, 2)
	end)
end
