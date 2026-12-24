--!strict
-- Tests for the waterpark games' rules. Run with RunTests.

local Config = require(script.Parent.Parent.Config).ParkGames
local ParkGames = require(script.Parent.ParkGames)

local TUNING = { Below = 3, Above = 10, DryHeight = 2 }

return function(t: any)
	local expect = t.expect

	t.test("a spot counts inside its radius and height only", function()
		local zone = { spots = { Vector3.new(10, 1, 0) }, radius = 5 }
		expect.truthy(ParkGames.on(Vector3.new(13, 4, 0), zone, TUNING))
		expect.falsy(ParkGames.on(Vector3.new(16, 4, 0), zone, TUNING))
		expect.falsy(ParkGames.on(Vector3.new(10, 20, 0), zone, TUNING))
	end)

	t.test("a swimmer does not count on a dry spot", function()
		local zone = { spots = { Vector3.new(0, 1, 0) }, radius = 5, dry = true }
		expect.falsy(ParkGames.on(Vector3.new(0, 0.5, 0), zone, TUNING))
		expect.truthy(ParkGames.on(Vector3.new(0, 4, 0), zone, TUNING))
	end)

	t.test("any of a zone's places will do", function()
		local zone = { spots = { Vector3.zero, Vector3.new(50, 0, 0) }, radius = 5 }
		expect.truthy(ParkGames.on(Vector3.new(52, 0, 0), zone, TUNING))
	end)

	t.test("medals go by the limits; a late race is bronze, a wide dive nothing", function()
		expect.equal(ParkGames.medal("Race", 10, { 10, 20, 30 }), 1)
		expect.equal(ParkGames.medal("Race", 99, { 10, 20, 30 }), 3)
		expect.equal(ParkGames.medal("Dive", 4, { 2, 5, 9 }), 2)
		expect.equal(ParkGames.medal("Dive", 10, { 2, 5, 9 }), nil)
	end)

	t.test("every game has a spot, a limit for every medal and its own id", function()
		local seen: { [string]: boolean } = {}
		for _, game in Config.Games do
			expect.truthy(#game.spots > 0)
			expect.equal(#game.limits, #Config.Medals)
			expect.falsy(seen[game.id])
			seen[game.id] = true
		end
	end)
end
