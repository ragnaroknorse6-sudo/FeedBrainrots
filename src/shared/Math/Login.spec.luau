--!strict
-- Unit tests for Login and its rewards. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Login = require(script.Parent.Login)

local function state(lastDay: number, streak: number, claimedDay: number, lostStreak: number?)
	return {
		lastDay = lastDay,
		streak = streak,
		claimedDay = claimedDay,
		lostStreak = lostStreak or 0,
	}
end

return function(t: any)
	local expect = t.expect

	t.test("a first login starts at day 1 with nothing to save", function()
		local s = assert(Login.advance(state(0, 0, 0), 100, 2))
		expect.equal(s.streak, 1)
		expect.equal(s.lostStreak, 0)
		expect.truthy(Login.canClaim(s))
	end)

	t.test("the same day, or an earlier one, changes nothing", function()
		expect.equal(Login.advance(state(100, 3, 100), 100, 2), nil)
		expect.equal(Login.advance(state(100, 3, 100), 99, 2), nil)
	end)

	t.test("the next day raises a claimed streak and keeps an unclaimed one", function()
		local claimed = assert(Login.advance(state(100, 3, 100), 101, 2))
		expect.equal(claimed.streak, 4)
		expect.truthy(Login.canClaim(claimed))
		expect.equal(assert(Login.advance(state(100, 3, 99), 101, 2)).streak, 3)
	end)

	t.test("a missed day resets, and a saver brings the streak back", function()
		local s = assert(Login.advance(state(100, 5, 100), 102, 2))
		expect.equal(s.streak, 1)
		expect.equal(s.lostStreak, 6)
		s.claimedDay = s.lastDay
		local saved = assert(Login.restore(s))
		expect.equal(saved.streak, 6)
		expect.truthy(Login.canClaim(saved))
		expect.equal(Login.restore(saved), nil)
	end)

	t.test("short streaks offer no saver, and the offer ends the next day", function()
		expect.equal(assert(Login.advance(state(100, 1, 0), 105, 2)).lostStreak, 0)
		expect.equal(assert(Login.advance(state(100, 1, 100, 6), 101, 2)).lostStreak, 0)
	end)

	t.test("the week repeats after day 7", function()
		expect.equal(Login.rewardDay(1, 7), 1)
		expect.equal(Login.rewardDay(7, 7), 7)
		expect.equal(Login.rewardDay(8, 7), 1)
	end)

	t.test("every Config.LoginRewards row can be granted", function()
		local days = Config.LoginRewards.Days
		expect.equal(#days, 7)
		for _, row in days do
			if row.kind == "Income" then
				expect.truthy(row.minutes and row.minCash)
			elseif row.kind == "Food" then
				expect.truthy(row.count and Config.Foods[row.foodId :: any])
			elseif row.kind == "Boost" then
				expect.truthy(row.minutes)
				expect.equal(row.boost, Config.Income.BoostKey)
			else
				local found = false
				for _, def in Config.Creatures do
					found = found or def.rarity == row.rarity
				end
				expect.truthy(found)
			end
		end
	end)
end
