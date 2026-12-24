--!strict
-- Unit tests for PlayerSchema. Run with src/server/Tests/RunTests.

local PlayerSchema = require(script.Parent.PlayerSchema)

return function(t: any)
	local expect = t.expect

	t.test("a v10 save (before meals) loads with its creatures", function()
		local old: any = PlayerSchema.newProfile()
		old.version = 10
		old.cash = 123
		old.creatures = { { uid = "u", id = "MuggloSippito", level = 4, xp = 60, slot = 1 } }
		local data = PlayerSchema.migrate(old)
		expect.equal(data.version, PlayerSchema.VERSION)
		expect.equal(data.cash, 123)
		expect.equal(data.creatures[1].level, 4)
		expect.equal(data.creatures[1].meal, nil)
	end)

	t.test("a v14 save (before orders) gets an empty order record", function()
		local old: any = PlayerSchema.newProfile()
		old.version = 14
		old.orders = nil
		old.mastery = { Hatch = 2 }
		local data = PlayerSchema.migrate(old)
		expect.equal(data.version, PlayerSchema.VERSION)
		expect.equal(data.orders.period, 0)
		expect.equal(next(data.orders.done), nil)
		expect.equal(data.mastery.Hatch, 2)
	end)

	t.test("a v15 save (before duels) gets an empty duel record", function()
		local old: any = PlayerSchema.newProfile()
		old.version = 15
		old.duel = nil
		old.creatures = { { uid = "u", id = "MuggloSippito", level = 4, xp = 60, slot = 1 } }
		local data = PlayerSchema.migrate(old)
		expect.equal(data.version, PlayerSchema.VERSION)
		expect.equal(data.duel.xpDay, 0)
		expect.equal(data.duel.xpMatches, 0)
		expect.equal(data.creatures[1].level, 4)
		expect.equal(data.creatures[1].restUntil, nil)
	end)
end
