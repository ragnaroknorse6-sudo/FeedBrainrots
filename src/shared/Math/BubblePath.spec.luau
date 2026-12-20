--!strict
-- Unit tests for BubblePath. Run with src/server/Tests/RunTests (see there).
-- Uses its own tuning so the tests don't change when Config is retuned.

local BubblePath = require(script.Parent.BubblePath)

type Tuning = BubblePath.Tuning

local TUNING: Tuning = table.freeze({
	ArcTime = 2,
	ArcDistance = 40,
	ArcDistanceJitter = 0.1,
	ArcHeight = 20,
	ArcHeightJitter = 0.2,
	SpreadDegrees = 30,
	DriftHeight = 6,
	DriftTime = 20,
	DriftSpeedMin = 0.5,
	DriftSpeedMax = 1.5,
	GlideDecay = 2,
	SettleDecay = 5,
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

	-- The arc lands exactly at DriftHeight when it ends.
	t.test("arc ends at drift height", function()
		for seed = 1, SEEDS do
			local p = BubblePath.position(NOZZLE, SPAWN, seed, SPAWN + TUNING.ArcTime, TUNING)
			expect.near(p.Y, TUNING.DriftHeight, 1e-6)
		end
	end)

	-- The arc ends ArcDistance (+/- jitter) from the nozzle, within the spread.
	t.test("arc ends at the right distance and within the spread", function()
		local aim = flat(NOZZLE.LookVector).Unit
		local minD = TUNING.ArcDistance * (1 - TUNING.ArcDistanceJitter) - 1e-6
		local maxD = TUNING.ArcDistance * (1 + TUNING.ArcDistanceJitter) + 1e-6
		local maxAngle = math.rad(TUNING.SpreadDegrees) + 1e-6
		for seed = 1, SEEDS do
			local p = BubblePath.position(NOZZLE, SPAWN, seed, SPAWN + TUNING.ArcTime, TUNING)
			local out = flat(p - NOZZLE.Position)
			expect.truthy(out.Magnitude >= minD and out.Magnitude <= maxD)
			local angle = math.acos(math.clamp(out.Unit:Dot(aim), -1, 1))
			expect.truthy(angle <= maxAngle)
		end
	end)

	-- Mid-arc the bubble is higher than both the nozzle and the drift height.
	t.test("arc rises above both of its ends", function()
		for seed = 1, SEEDS do
			local p = BubblePath.position(NOZZLE, SPAWN, seed, SPAWN + TUNING.ArcTime / 2, TUNING)
			expect.truthy(p.Y > NOZZLE.Position.Y and p.Y > TUNING.DriftHeight)
		end
	end)

	-- No jump where the arc hands over to the drift.
	t.test("position is continuous where the arc meets the drift", function()
		local eps = 1e-4
		for seed = 1, SEEDS do
			local before =
				BubblePath.position(NOZZLE, SPAWN, seed, SPAWN + TUNING.ArcTime - eps, TUNING)
			local after =
				BubblePath.position(NOZZLE, SPAWN, seed, SPAWN + TUNING.ArcTime + eps, TUNING)
			expect.truthy((after - before).Magnitude < 0.05)
		end
	end)

	-- Once the dip has settled, the bubble stays within one bob of DriftHeight.
	t.test("drift stays within the bob of drift height", function()
		local limit = TUNING.BobAmplitude + 0.01
		for seed = 1, SEEDS do
			for step = 6, TUNING.DriftTime, 0.5 do
				local p =
					BubblePath.position(NOZZLE, SPAWN, seed, SPAWN + TUNING.ArcTime + step, TUNING)
				expect.truthy(math.abs(p.Y - TUNING.DriftHeight) <= limit)
			end
		end
	end)

	-- Late in the drift (wobble off) it wanders at DriftSpeedMin..Max.
	t.test("drift wanders at the configured speed", function()
		local calm = withTuning({ WobbleAmplitude = 0 })
		for seed = 1, SEEDS do
			local a = BubblePath.position(NOZZLE, SPAWN, seed, SPAWN + calm.ArcTime + 12, calm)
			local b = BubblePath.position(NOZZLE, SPAWN, seed, SPAWN + calm.ArcTime + 13, calm)
			local speed = flat(b - a).Magnitude
			expect.truthy(
				speed >= TUNING.DriftSpeedMin - 0.01 and speed <= TUNING.DriftSpeedMax + 0.01
			)
		end
	end)

	-- With no spread, jitter or drift, the arc goes straight along the aim.
	t.test("follows the nozzle's aim exactly with no randomness", function()
		local exact = withTuning({
			SpreadDegrees = 0,
			ArcDistanceJitter = 0,
			ArcHeightJitter = 0,
			DriftSpeedMin = 0,
			DriftSpeedMax = 0,
		})
		local p = BubblePath.position(NOZZLE, SPAWN, 3, SPAWN + exact.ArcTime, exact)
		expect.near(p.X, NOZZLE.Position.X + exact.ArcDistance, 1e-6)
		expect.near(p.Z, NOZZLE.Position.Z, 1e-6)
	end)

	-- A nozzle aimed straight up still fires a sensible, finite arc.
	t.test("a nozzle aimed straight up still gives a finite path", function()
		local up = CFrame.lookAt(Vector3.new(0, 4, 0), Vector3.new(0, 10, 0))
		local p = BubblePath.position(up, SPAWN, 5, SPAWN + TUNING.ArcTime + 1, TUNING)
		expect.truthy(p.X == p.X and p.Y == p.Y and p.Z == p.Z) -- not NaN
		expect.truthy(flat(p - up.Position).Magnitude > TUNING.ArcDistance * 0.5)
	end)

	-- The side-to-side wobble never pushes the bubble further than its amplitude.
	t.test("wobble stays within its amplitude", function()
		local still = withTuning({ DriftSpeedMin = 0, DriftSpeedMax = 0 })
		for seed = 1, SEEDS do
			local launch = BubblePath.launch(NOZZLE, seed, still)
			local settled = launch.origin + launch.direction * launch.distance
			for step = 6, still.DriftTime, 0.5 do
				local p = BubblePath.positionAt(launch, still, still.ArcTime + step)
				local sideways = math.abs((p - settled):Dot(launch.side))
				expect.truthy(sideways <= still.WobbleAmplitude + 0.01)
			end
		end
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

	-- Lifetime is the arc plus the drift; expiry starts exactly then.
	t.test("expires exactly at ArcTime + DriftTime", function()
		local life = BubblePath.lifetime(TUNING)
		expect.equal(life, TUNING.ArcTime + TUNING.DriftTime)
		expect.falsy(BubblePath.isExpired(SPAWN, SPAWN + life - 0.001, TUNING))
		expect.truthy(BubblePath.isExpired(SPAWN, SPAWN + life, TUNING))
	end)

	-- Tuning that would divide by zero is rejected.
	t.test("validate rejects a zero ArcTime", function()
		expect.throws(function()
			BubblePath.validate(withTuning({ ArcTime = 0 }))
		end)
	end)

	-- The real Config tuning is valid.
	t.test("Config.Bubbles.Path is valid", function()
		local Config = require(script.Parent.Parent.Config)
		BubblePath.validate(Config.Bubbles.Path)
	end)
end
