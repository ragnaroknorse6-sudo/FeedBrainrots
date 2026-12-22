--!strict
-- Unit tests for Gifts and its config. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Gifts = require(script.Parent.Gifts)

local LIST = Config.Gifts.Gifts
local SAMPLE = { { minutes = 5 }, { minutes = 10 }, { minutes = 20 } }

return function(t: any)
	local expect = t.expect

	t.test("a gift unlocks exactly at its time", function()
		expect.falsy(Gifts.canClaim(SAMPLE, 0, 1, 299.9))
		expect.truthy(Gifts.canClaim(SAMPLE, 0, 1, 300))
		expect.falsy(Gifts.canClaim(SAMPLE, 0, 2, 300))
	end)

	t.test("each gift is claimed once, in any order", function()
		local claimed = Gifts.withClaimed(0, 2)
		expect.falsy(Gifts.canClaim(SAMPLE, claimed, 2, 9999))
		expect.truthy(Gifts.canClaim(SAMPLE, claimed, 1, 9999))
		claimed = Gifts.withClaimed(Gifts.withClaimed(claimed, 1), 3)
		expect.falsy(Gifts.anyReady(SAMPLE, claimed, 9999))
	end)

	t.test("a gift that does not exist can't be claimed", function()
		expect.falsy(Gifts.canClaim(SAMPLE, 0, 0, 9999))
		expect.falsy(Gifts.canClaim(SAMPLE, 0, 4, 9999))
	end)

	t.test("the bar runs from one gift to the next", function()
		expect.equal(Gifts.nextLocked(SAMPLE, 0), 1)
		expect.equal(Gifts.nextLocked(SAMPLE, 300), 2)
		expect.equal(Gifts.nextLocked(SAMPLE, 1200), nil)
		expect.near(Gifts.progress(SAMPLE, 2, 450), 0.5)
		expect.near(Gifts.progress(SAMPLE, 3, 600), 0)
	end)

	t.test("the configured gifts are in order and can be granted", function()
		local last = 0
		for _, gift in LIST do
			expect.truthy(gift.minutes > last)
			last = gift.minutes
			local reward = gift.reward
			if reward.kind == "Food" then
				expect.truthy(Config.Foods[reward.foodId :: any] ~= nil)
			elseif reward.kind == "Creature" then
				local found = false
				for _, def in Config.Creatures do
					found = found or def.rarity == reward.rarity
				end
				expect.truthy(found)
			end
		end
	end)
end
