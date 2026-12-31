--!strict
-- Unit tests for Star. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Star = require(script.Parent.Star)

return function(t: any)
	local expect = t.expect
	local STAR = Config.Star

	t.test("everyone in the pool has one turn a round", function()
		local size = 0
		for _, def in Config.Creatures :: any do
			if STAR.Rarities[def.rarity] and not def.adminOnly then
				size += 1
			end
		end
		local seen: { [string]: boolean } = {}
		for hour = 5 * size, 6 * size - 1 do
			local id = Star.ofHour(hour)
			expect.falsy(seen[id])
			expect.truthy(STAR.Rarities[Config.Creatures[id].rarity])
			seen[id] = true
		end
	end)

	t.test("it holds for the whole hour and only its creature earns more", function()
		local start = 100 * STAR.Seconds
		local id = Star.current(start)
		expect.equal(Star.current(start + STAR.Seconds - 1), id)
		expect.equal(Star.current(start + STAR.Seconds), Star.ofHour(101))
		expect.equal(Star.mult(id, start), STAR.IncomeMult)
		expect.equal(Star.mult("Nope", start), 1)
	end)
end
