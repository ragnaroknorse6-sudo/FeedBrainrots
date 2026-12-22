--!strict
-- Unit tests for Spin and its slices. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Spin = require(script.Parent.Spin)

local SLICES = Config.Spin.Slices

return function(t: any)
	local expect = t.expect

	t.test("shown chances add up to 1 and match what is rolled", function()
		local counts = table.create(#SLICES, 0)
		local steps = 100_000
		for step = 0, steps - 1 do
			counts[Spin.pick(SLICES, step / steps)] += 1
		end
		local sum = 0
		for index in SLICES do
			local chance = Spin.chance(SLICES, index)
			sum += chance
			expect.near(counts[index] / steps, chance, 1e-3)
		end
		expect.near(sum, 1)
	end)

	t.test("the wheel always stops on the chosen slice, going forward", function()
		for _, current in { 0, 123.4, 2000 } do
			for index = 1, #SLICES do
				for _, offset in { -0.45, 0, 0.45 } do
					local landed = Spin.landing(current, index, #SLICES, 5, offset)
					expect.equal(Spin.under(landed, #SLICES), index)
					expect.truthy(landed >= current + 5 * 360 and landed < current + 6 * 360)
				end
			end
		end
	end)

	t.test("play time banks into free spins and keeps the rest", function()
		local spins, bank = Spin.bank(3595, 10, 3600)
		expect.equal(spins, 1)
		expect.equal(bank, 5)
		expect.equal((Spin.bank(0, 10, 3600)), 0)
		expect.equal((Spin.bank(0, 7300, 3600)), 2)
	end)

	t.test("every slice can be granted", function()
		expect.equal(#SLICES, 8)
		for _, slice in SLICES do
			local reward = slice.reward
			expect.truthy(slice.weight > 0)
			if reward.kind == "Income" then
				expect.truthy(reward.minutes and reward.minCash)
			elseif reward.kind == "Food" then
				expect.truthy(reward.count and Config.Foods[reward.foodId :: any])
			elseif reward.kind == "Boost" then
				expect.truthy(reward.minutes)
				expect.equal(reward.boost, Config.Income.BoostKey)
			elseif reward.kind == "Gems" then
				expect.truthy(reward.count)
			else
				expect.truthy(Config.Rarities[reward.rarity :: any])
			end
		end
	end)
end
