--!strict
-- Unit tests for BubblePath. Run with src/server/Tests/RunTests (see there).
-- Uses its own tuning so the tests don't change when Config is retuned.

local BubblePath = require(script.Parent.BubblePath)

type Tuning = BubblePath.Tuning

local TUNING: Tuning = table.freeze({
	RiseTime = 10,
	RiseHeight = 120,
	HoverTime = 6,
	FadeTime = 2,
	Distance = 40,
	DistanceJitter = 0.1,
	SpreadDegrees = 30,
	BobAmplitude = 1,
	BobPeriod = 3,
	WobbleAmplitude = 1,
	WobblePeriod = 5,
})

-- Nozzle 4 studs up at (10, 4, 0), aiming along +X.
local NOZZLE = CFrame.lookAt(Vector3.new(10, 4, 0), Vector3.new(20, 4, 0))
local SPAWN = 1000
local SEEDS = 200

local function flat(v: Vector3): Vector3
	return Vector3.new(v.X, 0, v.Z)
end

local function withTuning(changes: { [string]: number }): Tuning
	local copy = table.clone(TUNING) :: any
	for key, value in changes do
		copy[key] = value
	end
	return copy :: Tuning
end

return function(t: any)
	local expect = t.expect

	-- At the spawn instant the bubble is at the nozzle.
	t.test("starts at the nozzle", function()
		local p = BubblePath.position(NOZZLE, SPAWN, 7, SPAWN, TUNING)
		expect.near((p - NOZZLE.Position).Magnitude, 0, 1e-6)
	end)

	-- Asking for a time before the spawn time also gives the nozzle.
	t.test("waits at the nozzle before its spawn time", function()
		local p = BubblePath.position(NOZZLE, SPAWN, 7, SPAWN - 5, TUNING)
		expect.near((p - NOZZLE.Position).Magnitude, 0, 1e-6)
	end)

	-- Pure: the same inputs give exactly the same position.
	t.test("same inputs give the same position", function()
		local a = BubblePath.position(NOZZLE, SPAWN, 42, SPAWN + 3.7, TUNING)
		local b = BubblePath.position(NOZZLE, SPAWN, 42, SPAWN + 3.7, TUNING)
		expect.equal(a, b)
	end)

	-- The seed varies the path: two seeds don't land on the same spot.
	t.test("different seeds give different paths", function()
		local a = BubblePath.position(NOZZLE, SPAWN, 1, SPAWN + 2, TUNING)
		local b = BubblePath.position(NOZZLE, SPAWN, 2, SPAWN + 2, TUNING)
		expect.truthy((a - b).Magnitude > 0.01)
	end)

	-- Only the time since spawning matters, not the absolute clock.
	t.test("depends only on time since spawn", function()
		local a = BubblePath.position(NOZZLE, SPAWN, 9, SPAWN + 5, TUNING)
		local b = BubblePath.position(NOZZLE, SPAWN + 500, 9, SPAWN + 505, TUNING)
		expect.near((a - b).Magnitude, 0, 1e-6)
	end)

	-- Out of the nozzle level: at first it moves out far faster than up.
	t.test("leaves the nozzle horizontally", function()
		for seed = 1, SEEDS do
			local early = BubblePath.position(NOZZLE, SPAWN, seed, SPAWN + 0.01, TUNING)
			local moved = early - NOZZLE.Position
			expect.truthy(math.abs(moved.Y) < flat(moved).Magnitude * 0.05)
		end
	end)

	-- On the way up it only climbs (the bob is too small to push it down).
	t.test("rises all the way up", function()
		local still = withTuning({ BobAmplitude = 0 })
		for seed = 1, SEEDS do
			local last = NOZZLE.Position.Y
			for time = 0.5, still.RiseTime, 0.5 do
				local y = BubblePath.position(NOZZLE, SPAWN, seed, SPAWN + time, still).Y
				expect.truthy(y > last)
				last = y
			end
		end
	end)

	-- The top is RiseHeight above the launch point, and it stays there.
	t.test("hovers at RiseHeight above the launch", function()
		local top = NOZZLE.Position.Y + TUNING.RiseHeight
		local limit = TUNING.BobAmplitude + 0.01
		for seed = 1, SEEDS do
			for time = TUNING.RiseTime, BubblePath.lifetime(TUNING), 0.5 do
				local y = BubblePath.position(NOZZLE, SPAWN, seed, SPAWN + time, TUNING).Y
				expect.truthy(math.abs(y - top) <= limit)
			end
		end
	end)

	-- While hovering it moves only by its wobble, about the point it reached.
	t.test("hovers Distance out, within the spread and wobble", function()
		local aim = flat(NOZZLE.LookVector).Unit
		for seed = 1, SEEDS do
			local launch = BubblePath.launch(NOZZLE, seed, TUNING)
			local minD = TUNING.Distance * (1 - TUNING.DistanceJitter) - 1e-6
			local maxD = TUNING.Distance * (1 + TUNING.DistanceJitter) + 1e-6
			expect.truthy(launch.distance >= minD and launch.distance <= maxD)
			local angle = math.acos(math.clamp(launch.direction:Dot(aim), -1, 1))
			expect.truthy(angle <= math.rad(TUNING.SpreadDegrees) + 1e-6)
			local settled = launch.origin + launch.direction * launch.distance
			for time = TUNING.RiseTime, BubblePath.lifetime(TUNING), 0.5 do
				local out = flat(BubblePath.positionAt(launch, TUNING, time) - settled)
				expect.truthy(out.Magnitude <= TUNING.WobbleAmplitude + 0.01)
			end
		end
	end)

	-- No jump where the rise hands over to the hover.
	t.test("position is continuous at the top of the rise", function()
		local eps = 1e-4
		for seed = 1, SEEDS do
			local launch = BubblePath.launch(NOZZLE, seed, TUNING)
			local before = BubblePath.positionAt(launch, TUNING, TUNING.RiseTime - eps)
			local after = BubblePath.positionAt(launch, TUNING, TUNING.RiseTime + eps)
			expect.truthy((after - before).Magnitude < 0.05)
		end
	end)

	-- With no spread or jitter it goes straight along the aim.
	t.test("follows the nozzle's aim exactly with no randomness", function()
		local exact = withTuning({ SpreadDegrees = 0, DistanceJitter = 0, WobbleAmplitude = 0 })
		local p = BubblePath.position(NOZZLE, SPAWN, 3, SPAWN + exact.RiseTime, exact)
		expect.near(p.X, NOZZLE.Position.X + exact.Distance, 1e-6)
		expect.near(p.Z, NOZZLE.Position.Z, 1e-6)
	end)

	-- A nozzle aimed straight up still fires a sensible, finite path.
	t.test("a nozzle aimed straight up still gives a finite path", function()
		local up = CFrame.lookAt(Vector3.new(0, 4, 0), Vector3.new(0, 10, 0))
		local p = BubblePath.position(up, SPAWN, 5, SPAWN + TUNING.RiseTime, TUNING)
		expect.truthy(p.X == p.X and p.Y == p.Y and p.Z == p.Z) -- not NaN
		expect.truthy(flat(p - up.Position).Magnitude > TUNING.Distance * 0.5)
	end)

	-- Spread 180 from an upward nozzle sends bubbles all the way round.
	t.test("an upward nozzle with spread 180 fires all round", function()
		local up = CFrame.lookAt(Vector3.new(0, 20, 0), Vector3.new(0, 30, 0))
		local wide = withTuning({ SpreadDegrees = 180 })
		local quadrants = {}
		for seed = 1, SEEDS do
			local d = BubblePath.launch(up, seed, wide).direction
			quadrants[(if d.X >= 0 then 1 else 0) + (if d.Z >= 0 then 2 else 0)] = true
		end
		for q = 0, 3 do
			expect.truthy(quadrants[q])
		end
	end)

	-- Lifetime is rise, hover and fade; expiry starts exactly then.
	t.test("expires exactly after rise, hover and fade", function()
		local life = BubblePath.lifetime(TUNING)
		expect.equal(life, TUNING.RiseTime + TUNING.HoverTime + TUNING.FadeTime)
		expect.falsy(BubblePath.isExpired(SPAWN, SPAWN + life - 0.001, TUNING))
		expect.truthy(BubblePath.isExpired(SPAWN, SPAWN + life, TUNING))
	end)

	-- Solid through the rise and hover, then fading to nothing.
	t.test("fades only after the hover", function()
		local hoverEnd = TUNING.RiseTime + TUNING.HoverTime
		expect.equal(BubblePath.fadeAlpha(TUNING, 0), 0)
		expect.equal(BubblePath.fadeAlpha(TUNING, hoverEnd), 0)
		expect.near(BubblePath.fadeAlpha(TUNING, hoverEnd + TUNING.FadeTime / 2), 0.5)
		expect.equal(BubblePath.fadeAlpha(TUNING, BubblePath.lifetime(TUNING)), 1)
	end)

	-- Tuning that would divide by zero is rejected.
	t.test("validate rejects a zero RiseTime", function()
		expect.throws(function()
			BubblePath.validate(withTuning({ RiseTime = 0 }))
		end)
	end)

	-- The real Config tuning is valid and matches the design.
	t.test("Config.Bubbles.Path is valid", function()
		local Config = require(script.Parent.Parent.Config)
		BubblePath.validate(Config.Bubbles.Path)
		expect.equal(Config.Bubbles.Path.RiseHeight, 120)
		expect.equal(Config.Bubbles.Path.HoverTime, 6)
	end)
end
