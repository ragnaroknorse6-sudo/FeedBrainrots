--!strict
-- Unit tests for Codes. Run with src/server/Tests/RunTests.

local ServerScriptService = game:GetService("ServerScriptService")

local Config = require(script.Parent.Parent.Config)
local Codes = require(script.Parent.Codes)

local REWARD = { kind = "Gems" :: "Gems", text = "1 Gem", count = 1 }
local LIST: { [string]: Codes.Code } =
	{ OPEN = { reward = REWARD }, TIMED = { reward = REWARD, expiresAt = 100 } }

return function(t: any)
	local expect = t.expect

	t.test("codes ignore case and spaces", function()
		expect.equal(Codes.normalize("  taco Time\n"), "TACOTIME")
	end)

	t.test("a code works once", function()
		expect.equal(Codes.check(LIST, {}, "OPEN", 0), "Ok")
		expect.equal(Codes.check(LIST, { OPEN = true }, "OPEN", 0), "Used")
		expect.equal(Codes.check(LIST, {}, "NOPE", 0), "Unknown")
		expect.equal(Codes.check(LIST, {}, "", 0), "Unknown")
	end)

	t.test("a code stops at its end time", function()
		expect.equal(Codes.check(LIST, {}, "TIMED", 99), "Ok")
		expect.equal(Codes.check(LIST, {}, "TIMED", 100), "Expired")
	end)

	t.test("every real code can be typed and granted", function()
		local list = (require :: any)(ServerScriptService.Server.Data.CodeList)
		for id, code in list do
			expect.equal(Codes.normalize(id), id)
			expect.truthy(#id <= Config.Codes.MaxLength)
			if code.reward.kind == "Food" then
				expect.truthy(Config.Foods[code.reward.foodId])
			end
		end
	end)
end
