--!strict
-- Unit tests for Skins. Run with src/server/Tests/RunTests.

local Skins = require(script.Parent.Skins)

return function(t: any)
	local expect = t.expect
	local black, white = Color3.new(0, 0, 0), Color3.new(1, 1, 1)

	t.test("strength 0 keeps the part, 1 takes the skin", function()
		expect.equal(Skins.tint(black, white, 0), black)
		expect.equal(Skins.tint(black, white, 1), white)
	end)

	t.test("in between mixes; strength is clamped", function()
		expect.near(Skins.tint(black, white, 0.5).R, 0.5)
		expect.equal(Skins.tint(black, white, 5), white)
		expect.equal(Skins.tint(black, white, -1), black)
	end)
end
