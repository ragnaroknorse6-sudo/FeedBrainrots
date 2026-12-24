--!strict
-- Unit tests for Merchant. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Merchant = require(script.Parent.Merchant)

return function(t: any)
	local expect = t.expect
	local MERCHANT = Config.Merchant

	t.test("he is here for Stay seconds of every Interval", function()
		local start = 7 * MERCHANT.Interval
		local visit, leavesAt = Merchant.visit(start)
		expect.equal(visit, 7)
		expect.equal(leavesAt, start + MERCHANT.Stay)
		expect.equal((Merchant.visit(start + MERCHANT.Stay)), nil)
		expect.equal((Merchant.visit(start + MERCHANT.Interval)), 8)
	end)

	t.test("a visit always has the same offers, all different", function()
		for visit = 1, 50 do
			local first, again = Merchant.offers(visit), Merchant.offers(visit)
			expect.equal(#first, MERCHANT.OfferCount)
			local seen: { [string]: boolean } = {}
			for index, offer in first do
				expect.equal(offer.id, again[index].id)
				expect.falsy(seen[offer.id])
				seen[offer.id] = true
			end
		end
	end)

	t.test("every food offer is cheaper than the shop", function()
		for _, offer in MERCHANT.Offers do
			if offer.foodId then
				local cost = Config.Foods[offer.foodId].cost
				expect.truthy(cost > 0 and offer.price < cost * (offer.count or 1))
			end
		end
	end)
end
