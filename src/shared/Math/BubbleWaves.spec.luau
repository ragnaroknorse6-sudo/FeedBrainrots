--!strict
-- Unit tests for BubbleWaves. Run with src/server/Tests/RunTests.

local BubbleWaves = require(script.Parent.BubbleWaves)

local TUNING: BubbleWaves.Tuning = table.freeze({
	WaveIntervalMin = 20,
	WaveIntervalMax = 35,
	BurstMin = 3,
	BurstMax = 6,
	EventMultipliers = table.freeze({
		Storm = table.freeze({ interval = 0.5, burst = 2 }),
	}),
})

local ROLLS = 500

return function(t: any)
	local expect = t.expect

	-- With no event, every roll is inside the configured ranges.
	t.test("normal waves stay inside the ranges", function()
		local rng = Random.new(1)
		for _ = 1, ROLLS do
			local interval, count = BubbleWaves.roll(rng, TUNING, nil)
			expect.truthy(interval >= 20 and interval <= 35)
			expect.truthy(count >= 3 and count <= 6 and count % 1 == 0)
		end
	end)

	-- An event scales the interval and the burst by its multipliers.
	t.test("an event shortens the wait and grows the burst", function()
		local rng = Random.new(2)
		for _ = 1, ROLLS do
			local interval, count = BubbleWaves.roll(rng, TUNING, "Storm")
			expect.truthy(interval >= 10 and interval <= 17.5)
			expect.truthy(count >= 6 and count <= 12)
		end
	end)

	-- An event with no multipliers changes nothing.
	t.test("an unknown event changes nothing", function()
		local a1, a2 = BubbleWaves.roll(Random.new(3), TUNING, nil)
		local b1, b2 = BubbleWaves.roll(Random.new(3), TUNING, "SomethingElse")
		expect.equal(a1, b1)
		expect.equal(a2, b2)
	end)

	-- A wave always has at least one bubble.
	t.test("a wave has at least one bubble", function()
		local tiny = table.clone(TUNING) :: any
		tiny.EventMultipliers = { Calm = { interval = 1, burst = 0 } }
		local _, count = BubbleWaves.roll(Random.new(4), tiny, "Calm")
		expect.equal(count, 1)
	end)

	t.test("no more bubbles at the cap", function()
		expect.truthy(BubbleWaves.hasRoom(0, 20))
		expect.truthy(BubbleWaves.hasRoom(19, 20))
		expect.falsy(BubbleWaves.hasRoom(20, 20))
		expect.falsy(BubbleWaves.hasRoom(21, 20))
	end)

	-- The real Config passes the same checks.
	t.test("Config.Bubbles wave tuning is sane", function()
		local Config = require(script.Parent.Parent.Config)
		local b = Config.Bubbles
		expect.truthy(b.WaveIntervalMin > 0 and b.WaveIntervalMax >= b.WaveIntervalMin)
		expect.truthy(b.BurstMin >= 1 and b.BurstMax >= b.BurstMin)
		expect.truthy(b.BurstSpacing > 0 and b.MaxLive >= 1)
		for id, m in b.EventMultipliers do
			if not (m.interval > 0 and m.burst > 0) then
				error(`EventMultipliers.{id} must be > 0`)
			end
		end
	end)
end
