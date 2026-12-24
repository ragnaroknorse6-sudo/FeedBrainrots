--!strict
-- Unit tests for Luck. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Luck = require(script.Parent.Luck)

return function(t: any)
	local expect = t.expect
	local tiers = Config.Luck.Streak.Tiers

	t.test("a longer streak is never less lucky", function()
		expect.equal(Luck.streakMult(0, tiers), 1)
		local last = 1
		for streak = 1, 60 do
			local mult = Luck.streakMult(streak, tiers)
			expect.truthy(mult >= last)
			last = mult
		end
		expect.equal(last, tiers[#tiers].mult)
	end)

	t.test("a tier starts on its own pop", function()
		expect.equal(Luck.streakMult(tiers[1].pops - 1, tiers), 1)
		expect.equal(Luck.streakMult(tiers[1].pops, tiers), tiers[1].mult)
	end)

	t.test("exactly one pop in every ten is lucky", function()
		local lucky = 0
		for pops = 0, 99 do
			if Luck.untilLucky(pops, 10) == 1 then
				lucky += 1
			end
		end
		expect.equal(lucky, 10)
		expect.equal(Luck.untilLucky(0, 10), 10)
		expect.equal(Luck.untilLucky(9, 10), 1)
	end)

	t.test("the meter grows with the server, inside its limits", function()
		expect.equal(Luck.meterGoal(1, 15, 25, 200), 25)
		expect.equal(Luck.meterGoal(4, 15, 25, 200), 60)
		expect.equal(Luck.meterGoal(24, 15, 25, 200), 200)
	end)

	t.test("odds are per creature and per mutation", function()
		expect.equal(Luck.oneIn(10, 100, 1), 10)
		expect.equal(Luck.oneIn(10, 100, 2), 20)
		expect.equal(Luck.oneIn(10, 100, 2, 0.1), 200)
		expect.equal(Luck.oneIn(0, 100, 2), nil)
	end)

	t.test("the top poppers, best first, without those who popped too little", function()
		local top = Luck.top({ a = 12, b = 40, c = 9, d = 20, e = 11 }, 3, 10)
		expect.equal(table.concat(top, ","), "b,d,a")
		expect.equal(#Luck.top({ a = 3 }, 3, 10), 0)
	end)
end
