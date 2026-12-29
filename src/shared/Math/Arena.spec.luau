--!strict
-- Unit tests for Arena. Run with src/server/Tests/RunTests.

local Arena = require(script.Parent.Arena)
local Config = require(script.Parent.Parent.Config)

local ARENA = Config.Arena
local POWERS = Config.Powers

return function(t: any)
	local expect = t.expect

	t.test("costs: free basic, support and small hits 25, then 35 and 45", function()
		expect.equal(Arena.cost(POWERS.Basic), 0)
		expect.equal(Arena.cost(POWERS.SteelPlate), 25)
		expect.equal(Arena.cost(POWERS.FlameBurst), 25)
		expect.equal(Arena.cost(POWERS.LavaLob), 35)
		expect.equal(Arena.cost(POWERS.Starfall), 45)
		expect.equal(Arena.cost(POWERS.BigBang), 45) -- no timer, but not free
	end)

	t.test("a different ability rests shorter, a repeated one longer", function()
		local power = POWERS.LavaLob -- 10 s
		expect.near(Arena.cooldown(power), 10)
		expect.near(Arena.cooldown(power, false), 7.5)
		expect.near(Arena.cooldown(power, true), 12.5)
	end)

	t.test("windows only get narrower with rank, and late in the match", function()
		for i = 2, #ARENA.Tiers do
			local dodge, counter = Arena.windows(i, false)
			local widerDodge, widerCounter = Arena.windows(i - 1, false)
			expect.truthy(dodge < widerDodge and counter < widerCounter)
			expect.truthy(Arena.windows(i, true) < dodge)
		end
	end)

	t.test("the ultimate's tick goes there and back", function()
		expect.near(Arena.sweep(0, 2), 0)
		expect.near(Arena.sweep(1, 2), 0.5)
		expect.near(Arena.sweep(2, 2), 1)
		expect.near(Arena.sweep(3, 2), 0.5)
	end)

	t.test("the zones: green, orange, and yellow only below Gold", function()
		expect.equal(Arena.cut(0.5, 1, 1), 1)
		expect.equal(Arena.cut(0.4, 1, 1), 0.75)
		expect.equal(Arena.cut(0.75, 1, 2), 0.5)
		expect.equal(Arena.cut(0.75, 1, 3), 0)
		expect.equal(Arena.cut(0.95, 1, 1), 0)
		expect.equal(Arena.cut(0.6, 1, 3), 0.75)
		expect.equal(Arena.cut(0.6, 4, 3), 0) -- narrower by the fourth round
	end)

	t.test("the clash tick stays on the bar, reaches the end and is the same twice", function()
		for seed = 1, 20 do
			for _, jitter in { ARENA.Clash.Jitter, ARENA.Clash.JitterHurt } do
				local path = Arena.clashPath(seed, jitter, 1, ARENA.Clash.Seconds)
				local top = 0
				for _, position in path do
					expect.truthy(position >= 0 and position <= 1)
					top = math.max(top, position)
				end
				expect.truthy(top > 0.95)
				local again = Arena.clashPath(seed, jitter, 1, ARENA.Clash.Seconds)
				expect.equal(Arena.clashAt(path, 1.234), Arena.clashAt(again, 1.234))
			end
		end
		expect.near(Arena.jitter(1), ARENA.Clash.Jitter)
		expect.near(Arena.jitter(0), ARENA.Clash.JitterHurt)
	end)
end
