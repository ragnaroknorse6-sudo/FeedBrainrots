--!strict
-- Unit tests for Quests and its pools. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Quests = require(script.Parent.Quests)

local QUESTS = Config.Quests
local DAY = 86400

local POOL: { any } = {
	{ id = "Pop5", type = "Pop", target = 5 },
	{ id = "PopRare", type = "Pop", target = 1, tag = "Rare" },
	{ id = "Grow", type = "Level", target = 5 },
}

return function(t: any)
	local expect = t.expect

	t.test("weeks start on Monday", function()
		local monday = 20444 -- 2025-12-22
		expect.equal(os.date("!*t", monday * DAY).wday, 2)
		expect.equal(Quests.weekOf(monday - 1) + 1, Quests.weekOf(monday))
		expect.equal(Quests.weekOf(monday + 6), Quests.weekOf(monday))
		expect.equal(Quests.untilWeek(monday * DAY), 7 * DAY)
		expect.equal(Quests.untilWeek((monday + 7) * DAY - 1), 1)
		expect.equal(Quests.untilDay(monday * DAY + 60), DAY - 60)
	end)

	t.test("a roll never repeats a type", function()
		local random = Random.new(1)
		local function nextNumber()
			return random:NextNumber()
		end
		for _, set in
			{ { QUESTS.Daily, QUESTS.DailyCount }, { QUESTS.Weekly, QUESTS.WeeklyCount } } :: { any }
		do
			for _ = 1, 200 do
				local list = Quests.roll(set[1], set[2], nextNumber)
				expect.equal(#list, set[2])
				expect.truthy(Quests.isValid(set[1], list))
				local seen = {}
				for _, entry in list do
					local def = Quests.find(set[1], entry.id) :: any
					expect.falsy(seen[def.type])
					seen[def.type] = true
				end
			end
		end
	end)

	t.test("events count only for their own type and tag, up to the target", function()
		local list: { any } = {
			{ id = "Pop5", progress = 0, claimed = false },
			{ id = "PopRare", progress = 0, claimed = false },
		}
		Quests.apply(POOL, list, "Pop", 1, "Common")
		expect.equal(list[1].progress, 1)
		expect.equal(list[2].progress, 0)
		expect.falsy((Quests.apply(POOL, list, "Feed", 1, "Rare")))
		local _, finished = Quests.apply(POOL, list, "Pop", 99, "Rare")
		expect.equal(#finished, 2)
		expect.equal(list[1].progress, 5)
		local changed, again = Quests.apply(POOL, list, "Pop", 1, "Rare")
		expect.falsy(changed)
		expect.equal(#again, 0)
	end)

	t.test("a level quest keeps the best level, not a sum", function()
		local list: { any } = { { id = "Grow", progress = 0, claimed = false } }
		Quests.apply(POOL, list, "Level", 3)
		Quests.apply(POOL, list, "Level", 2)
		expect.equal(list[1].progress, 3)
		expect.falsy(Quests.canClaim(POOL, list[1]))
		Quests.apply(POOL, list, "Level", 7)
		expect.truthy(Quests.canClaim(POOL, list[1]))
		list[1].claimed = true
		expect.falsy(Quests.canClaim(POOL, list[1]))
	end)

	t.test("an empty list or a removed quest is not valid", function()
		expect.falsy(Quests.isValid(POOL, {}))
		expect.falsy(Quests.isValid(POOL, { { id = "Gone", progress = 0, claimed = false } }))
	end)

	t.test("the pools are complete and every reward can be granted", function()
		expect.equal(#QUESTS.Daily, 20)
		expect.equal(#QUESTS.Weekly, 10)
		local ids = {}
		for _, pool in { QUESTS.Daily, QUESTS.Weekly } do
			for _, def in pool do
				expect.falsy(ids[def.id])
				ids[def.id] = true
				expect.truthy(def.target > 0)
				if def.type == "Pop" and def.tag then
					expect.truthy(Config.Rarities[def.tag :: any] ~= nil)
				elseif def.type == "Feed" and def.tag then
					expect.truthy(Config.Foods[def.tag :: any] ~= nil)
				elseif def.type == "Level" then
					expect.truthy(Config.Growth[def.target] ~= nil)
				end
				if def.reward.kind == "Food" then
					expect.truthy(Config.Foods[def.reward.foodId :: any] ~= nil)
				end
			end
		end
	end)
end
