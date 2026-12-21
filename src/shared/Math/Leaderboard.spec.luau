--!strict
-- Unit tests for Leaderboard. Run with src/server/Tests/RunTests.

local Leaderboard = require(script.Parent.Leaderboard)

return function(t: any)
	local expect = t.expect

	t.test("scores are whole, positive and clamped", function()
		expect.equal(Leaderboard.toScore(12.9, 100), 12)
		expect.equal(Leaderboard.toScore(500, 100), 100)
		expect.equal(Leaderboard.toScore(0.4, 100), nil)
		expect.equal(Leaderboard.toScore(-5, 100), nil)
		expect.equal(Leaderboard.toScore(math.huge, 100), nil)
		expect.equal(Leaderboard.toScore(0 / 0, 100), nil)
	end)

	t.test("ranks highest first, ties to the lower id, cut to count", function()
		local list = Leaderboard.rank({
			{ userId = 3, score = 50 },
			{ userId = 1, score = 50 },
			{ userId = 2, score = 90 },
			{ userId = 4, score = 10 },
		}, 3)
		expect.equal(#list, 3)
		expect.equal(list[1].userId, 2)
		expect.equal(list[2].userId, 1)
		expect.equal(list[3].userId, 3)
	end)

	t.test("keeps one row per user, the best score", function()
		local list = Leaderboard.rank({
			{ userId = 1, score = 5 },
			{ userId = 1, score = 9 },
			{ userId = 2, score = 7 },
		}, 5)
		expect.equal(#list, 2)
		expect.equal(list[1].userId, 1)
		expect.equal(list[1].score, 9)
	end)

	t.test("an empty list ranks to an empty list", function()
		expect.equal(#Leaderboard.rank({}, 5), 0)
	end)
end
