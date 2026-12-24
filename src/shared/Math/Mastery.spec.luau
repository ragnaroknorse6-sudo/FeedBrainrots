--!strict
-- Unit tests for Mastery. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Mastery = require(script.Parent.Mastery)

return function(t: any)
	local expect = t.expect
	local per = Config.Mastery.TokensPerRebirth

	t.test("tokens are what rebirths gave less the levels bought", function()
		expect.equal(Mastery.tokens(0, {}), 0)
		expect.equal(Mastery.tokens(3, { Hatch = 1, Luck = 2 }), 3 * per - 3)
		expect.equal(Mastery.tokens(0, { Hatch = 1 }), 0)
	end)

	t.test("a skill needs a token, a real name and room to grow", function()
		expect.truthy(Mastery.canBuy(1, {}, "Hatch"))
		expect.falsy(Mastery.canBuy(0, {}, "Hatch"))
		expect.falsy(Mastery.canBuy(9, {}, "Nope"))
		expect.falsy(Mastery.canBuy(9, { Hatch = Config.Mastery.MaxLevel }, "Hatch"))
	end)

	t.test("bonuses grow by level, and eggs never hatch for free", function()
		expect.equal(Mastery.bonus({}, "Luck"), 0)
		expect.near(Mastery.bonus({ Luck = 2 }, "Luck"), 0.1)
		expect.truthy(Mastery.bonus({ Hatch = Config.Mastery.MaxLevel }, "Hatch") < 1)
	end)
end
