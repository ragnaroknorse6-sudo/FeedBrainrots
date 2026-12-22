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
end
