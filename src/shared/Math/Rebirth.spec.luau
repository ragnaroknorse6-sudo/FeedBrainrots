--!strict
-- Unit tests for Rebirth. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Rebirth = require(script.Parent.Rebirth)

local ROWS = Config.Rebirths

return function(t: any)
	local expect = t.expect

	t.test("Config.Rebirths keeps the design table and its growth rule", function()
		expect.equal(ROWS[1].cash, 25_000_000)
		expect.equal(ROWS[1].incomeMult, 1.5)
		expect.equal(ROWS[2].incomeMult, 2)
		expect.equal(ROWS[3].incomeMult, 3)
		for index = 2, #ROWS do
			expect.truthy(ROWS[index].cash > ROWS[index - 1].cash)
		end
		for index = 5, #ROWS do
			expect.near(ROWS[index].cash / ROWS[index - 1].cash, 10)
		end
		for index = 4, #ROWS do
			expect.equal(ROWS[index].incomeMult - ROWS[index - 1].incomeMult, 1)
			expect.truthy(ROWS[index].title)
		end
	end)

	t.test("a rebirth takes its cash or its trophies, rising each time", function()
		local row = ROWS[1]
		expect.truthy(Rebirth.canPay(row, "Cash", row.cash, 0))
		expect.falsy(Rebirth.canPay(row, "Cash", row.cash - 1, row.trophies))
		expect.truthy(Rebirth.canPay(row, "Trophies", 0, row.trophies))
		expect.falsy(Rebirth.canPay(row, "Trophies", row.cash, row.trophies - 1))
		expect.equal(row.trophies, Config.Trophies.FirstCost)
		for index = 2, #ROWS do
			expect.truthy(ROWS[index].trophies > ROWS[index - 1].trophies)
		end
	end)

	t.test("slots add up and stay", function()
		expect.equal(Rebirth.slotBonus(0, ROWS), 0)
		expect.equal(Rebirth.slotBonus(1, ROWS), 2)
		expect.equal(Rebirth.slotBonus(#ROWS + 5, ROWS), 2)
	end)

	t.test("titles and skins are the newest earned", function()
		expect.equal(Rebirth.title(3, ROWS), nil)
		expect.equal(Rebirth.title(4, ROWS), ROWS[4].title)
		expect.equal(Rebirth.title(5, ROWS), ROWS[5].title)
		expect.equal(Rebirth.baseSkin(1, ROWS), nil)
		expect.equal(Rebirth.baseSkin(6, ROWS), "Neon")
		expect.truthy(Config.RebirthFx.BaseSkins.Neon)
	end)

	t.test("a rebirth keeps half the speed tier, and all paid tiers", function()
		expect.equal(Rebirth.keptTier(7, 0.5, 0), 3)
		expect.equal(Rebirth.keptTier(1, 0.5, 0), 0)
		expect.equal(Rebirth.keptTier(8, 0.5, 6), 6)
		expect.equal(Rebirth.keptTier(8, 0.5, 8), 8)
	end)
end
