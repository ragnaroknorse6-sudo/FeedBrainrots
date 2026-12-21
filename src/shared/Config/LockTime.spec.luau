--!strict
-- Config checks for the base lock tiers (step 2.10c). Run with RunTests.

local Config = require(script.Parent)

return function(t: any)
	local expect = t.expect
	local track = Config.Upgrades.LockTime

	t.test("lock tiers are 60, 75, 90 and 120 seconds", function()
		expect.equal(#track.seconds, 4)
		expect.equal(track.seconds[1], 60)
		expect.equal(track.seconds[2], 75)
		expect.equal(track.seconds[3], 90)
		expect.equal(track.seconds[4], 120)
	end)

	t.test("every paid tier is a cash catalog item needing the one before", function()
		for tier = 2, #track.seconds do
			local item = Config.Catalog[`{track.itemPrefix}{tier}`]
			expect.truthy(item)
			expect.equal(item.category, track.category)
			expect.equal(item.currency, "Cash")
			expect.truthy(item.price > 0)
			local before = if tier > 2 then `{track.itemPrefix}{tier - 1}` else nil
			expect.equal(item.requires, before)
		end
		expect.equal(Config.Catalog[`{track.itemPrefix}1`], nil) -- tier 1 is free, not sold
	end)
end
