--!strict
-- Unit tests for FriendGift. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local FriendGift = require(script.Parent.FriendGift)

return function(t: any)
	local expect = t.expect

	local function food(count: any): any
		return { to = 1, kind = "Food", id = "Taco", count = count }
	end

	t.test("paid items can be given; free ones and upgrades can't", function()
		expect.truthy(FriendGift.canGiveItem(Config.Catalog.SkyBow))
		expect.falsy(FriendGift.canGiveItem(Config.Catalog.BubbleBlaster))
		expect.falsy(FriendGift.canGiveItem(nil))
		for _, item in Config.Catalog do
			if item.access == "RobuxOnly" or item.requires then
				expect.falsy(FriendGift.canGiveItem(item))
			end
		end
	end)

	t.test("every trail, skin and jetpack can be given", function()
		for _, item in Config.Catalog do
			if item.category ~= "Weapon" and Config.FriendGifts.Categories[item.category] then
				expect.truthy(FriendGift.canGiveItem(item))
			end
		end
	end)

	t.test("a food gift needs a whole count in range", function()
		expect.truthy(FriendGift.isPayload(food(1)))
		expect.truthy(FriendGift.isPayload(food(Config.FriendGifts.MaxFood)))
		for _, bad in
			{ 0, -5, 1.5, 0 / 0, math.huge, Config.FriendGifts.MaxFood + 1, "3" } :: { any }
		do
			expect.falsy(FriendGift.isPayload(food(bad)))
		end
		expect.falsy(FriendGift.isPayload(food(nil)))
	end)

	t.test("other messages are checked", function()
		expect.truthy(FriendGift.isPayload({ to = 1, kind = "Creature", id = "uid" }))
		expect.truthy(FriendGift.isPayload({ to = 1, kind = "Item", id = "SkyBow" }))
		expect.falsy(FriendGift.isPayload({ to = 1, kind = "Item", id = "BubbleBlaster" }))
		expect.falsy(FriendGift.isPayload({ to = 1, kind = "Cash", id = "x" }))
		expect.falsy(FriendGift.isPayload({ to = "1", kind = "Creature", id = "uid" }))
		expect.falsy(FriendGift.isPayload({ to = 1, kind = "Creature", id = string.rep("a", 65) }))
		expect.falsy(FriendGift.isPayload(nil))
	end)

	t.test("a creature can't come back to an owner who rebirthed since", function()
		local record: any = { uid = "a" }
		expect.truthy(FriendGift.mayOwn(record, 1, 0))
		FriendGift.markLeft(record, 1, 2)
		expect.truthy(FriendGift.mayOwn(record, 1, 2))
		expect.falsy(FriendGift.mayOwn(record, 1, 3))
		FriendGift.markLeft(record, 2, 0) -- passed on by someone else
		expect.falsy(FriendGift.mayOwn(record, 1, 3))
		expect.truthy(FriendGift.mayOwn(record, 3, 9))
	end)

	t.test("the amount is limited by what they have", function()
		expect.equal(FriendGift.foodCount(3, 5), 3)
		expect.equal(FriendGift.foodCount(30, 5), 5)
		expect.equal(FriendGift.foodCount(30, 0), 30)
		expect.equal(FriendGift.foodCount(9999, 0), Config.FriendGifts.MaxFood)
	end)
end
