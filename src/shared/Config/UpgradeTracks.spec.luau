--!strict
-- Config checks for the carry speed, bow pierce, cart and incubator tiers. Run with RunTests.

local Config = require(script.Parent)

return function(t: any)
	local expect = t.expect
	local carry = Config.Upgrades.CarrySpeed
	local pierce = Config.Upgrades.BowPierce

	local function sold(track: any, values: { number }, first: string?)
		expect.equal(#track.prices, #values)
		expect.equal(#track.rarities, #values)
		expect.equal(Config.Catalog[`{track.itemPrefix}1`], nil) -- tier 1 is free
		for tier = 2, #values do
			local item = Config.Catalog[`{track.itemPrefix}{tier}`]
			expect.truthy(item)
			expect.truthy(values[tier] > values[tier - 1])
			expect.truthy(track.prices[tier] > track.prices[tier - 1])
			expect.equal(item.currency, "Cash")
			expect.equal(item.requires, if tier > 2 then `{track.itemPrefix}{tier - 1}` else first)
		end
	end

	t.test("carry speed goes from 60% to 80%", function()
		sold(carry, carry.factors, nil)
		expect.near(carry.factors[1], 0.6)
		expect.near(carry.factors[#carry.factors], 0.8)
	end)

	t.test("carts are sold in order", function()
		sold(Config.Upgrades.Cart, Config.Upgrades.Cart.counts, nil)
	end)

	t.test("every incubator sold has a spot on the base", function()
		local track = Config.Upgrades.Incubators
		sold(track, track.counts, nil)
		local spots = 0
		for _, row in Config.Hatch.IncubatorRows do
			spots += row.count
		end
		expect.equal(spots, track.counts[#track.counts])
	end)

	t.test("bow pierce goes from the bow's own to its maximum and needs the bow", function()
		sold(pierce, pierce.pierces, "SkyBow")
		expect.equal(pierce.pierces[1], Config.Weapons.Bow.Pierce)
		expect.equal(pierce.pierces[#pierce.pierces], Config.Weapons.Bow.MaxPierce)
	end)
end
