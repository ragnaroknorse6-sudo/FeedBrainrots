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
	BobAmplitude = 1,
	BobPeriod = 3,
})

-- Muzzle 4 studs up at (10, 4, 0), aiming along +X.
local CANNON = CFrame.lookAt(Vector3.new(10, 4, 0), Vector3.new(20, 4, 0))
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

	-- At the spawn instant the bubble is at the cannon muzzle.
	t.test("starts at the cannon muzzle", function()
		local p = BubblePath.position(SPAWN, 7, SPAWN, CANNON, TUNING)
		expect.near((p - CANNON.Position).Magnitude, 0, 1e-6)
	end)

	-- Asking for a time before the spawn time also gives the muzzle.
	t.test("waits at the muzzle before its spawn time", function()
		local p = BubblePath.position(SPAWN, 7, SPAWN - 5, CANNON, TUNING)
		expect.near((p - CANNON.Position).Magnitude, 0, 1e-6)
	end)

	-- Pure: the same inputs give exactly the same position.
	t.test("same inputs give the same position", function()
		local a = BubblePath.position(SPAWN, 42, SPAWN + 3.7, CANNON, TUNING)
		local b = BubblePath.position(SPAWN, 42, SPAWN + 3.7, CANNON, TUNING)
		expect.equal(a, b)
	end)

	-- The seed varies the path: two seeds don't land on the same spot.
	t.test("different seeds give different paths", function()
		local a = BubblePath.position(SPAWN, 1, SPAWN + 2, CANNON, TUNING)
		local b = BubblePath.position(SPAWN, 2, SPAWN + 2, CANNON, TUNING)
		expect.truthy((a - b).Magnitude > 0.01)
	end)

	-- Only the time since spawning matters, not the absolute clock.
	t.test("depends only on time since spawn", function()
		local a = BubblePath.position(SPAWN, 9, SPAWN + 5, CANNON, TUNING)
		local b = BubblePath.position(SPAWN + 500, 9, SPAWN + 505, CANNON, TUNING)
		expect.near((a - b).Magnitude, 0, 1e-6)
	end)

	-- The arc lands exactly at DriftHeight when it ends.
	t.test("arc ends at drift height", function()
		for seed = 1, SEEDS do
			local p = BubblePath.position(SPAWN, seed, SPAWN + TUNING.ArcTime, CANNON, TUNING)
			expect.near(p.Y, TUNING.DriftHeight, 1e-6)
		end
	end)

	-- The arc ends ArcDistance (+/- jitter) from the muzzle, within the spread.
	t.test("arc ends at the right distance and within the spread", function()
		local aim = flat(CANNON.LookVector).Unit
		local minD = TUNING.ArcDistance * (1 - TUNING.ArcDistanceJitter) - 1e-6
		local maxD = TUNING.ArcDistance * (1 + TUNING.ArcDistanceJitter) + 1e-6
		local maxAngle = math.rad(TUNING.SpreadDegrees) + 1e-6
		for seed = 1, SEEDS do
			local p = BubblePath.position(SPAWN, seed, SPAWN + TUNING.ArcTime, CANNON, TUNING)
			local out = flat(p - CANNON.Position)
			expect.truthy(out.Magnitude >= minD and out.Magnitude <= maxD)
			local angle = math.acos(math.clamp(out.Unit:Dot(aim), -1, 1))
			expect.truthy(angle <= maxAngle)
		end
	end)

	-- Mid-arc the bubble is higher than both the muzzle and the drift height.
	t.test("arc rises above both of its ends", function()
		for seed = 1, SEEDS do
			local p = BubblePath.position(SPAWN, seed, SPAWN + TUNING.ArcTime / 2, CANNON, TUNING)
			expect.truthy(p.Y > CANNON.Position.Y and p.Y > TUNING.DriftHeight)
		end
	end)

	-- No jump where the arc hands over to the drift.
	t.test("position is continuous where the arc meets the drift", function()
		local eps = 1e-4
		for seed = 1, SEEDS do
			local before =
				BubblePath.position(SPAWN, seed, SPAWN + TUNING.ArcTime - eps, CANNON, TUNING)
			local after =
				BubblePath.position(SPAWN, seed, SPAWN + TUNING.ArcTime + eps, CANNON, TUNING)
			expect.truthy((after - before).Magnitude < 0.05)
		end
	end)

	-- Once the dip has settled, the bubble stays within one bob of DriftHeight.
	t.test("drift stays within the bob of drift height", function()
		local limit = TUNING.BobAmplitude + 0.01
		for seed = 1, SEEDS do
			for step = 6, TUNING.DriftTime, 0.5 do
				local p =
					BubblePath.position(SPAWN, seed, SPAWN + TUNING.ArcTime + step, CANNON, TUNING)
				expect.truthy(math.abs(p.Y - TUNING.DriftHeight) <= limit)
			end
		end
	end)

	-- Late in the drift it wanders at a speed between DriftSpeedMin and Max.
	t.test("drift wanders at the configured speed", function()
		for seed = 1, SEEDS do
			local a = BubblePath.position(SPAWN, seed, SPAWN + TUNING.ArcTime + 12, CANNON, TUNING)
			local b = BubblePath.position(SPAWN, seed, SPAWN + TUNING.ArcTime + 13, CANNON, TUNING)
			local speed = flat(b - a).Magnitude
			expect.truthy(
				speed >= TUNING.DriftSpeedMin - 0.01 and speed <= TUNING.DriftSpeedMax + 0.01
			)
		end
	end)

	-- With no spread, jitter or drift, the arc goes straight along the aim.
	t.test("follows the cannon's aim exactly with no randomness", function()
		local exact = withTuning({
			SpreadDegrees = 0,
			ArcDistanceJitter = 0,
			ArcHeightJitter = 0,
			DriftSpeedMin = 0,
			DriftSpeedMax = 0,
		})
		local p = BubblePath.position(SPAWN, 3, SPAWN + exact.ArcTime, CANNON, exact)
		expect.near(p.X, CANNON.Position.X + exact.ArcDistance, 1e-6)
		expect.near(p.Z, CANNON.Position.Z, 1e-6)
	end)

	-- A cannon aimed straight up still fires a sensible, finite arc.
	t.test("a cannon aimed straight up still gives a finite path", function()
		local up = CFrame.lookAt(Vector3.new(0, 4, 0), Vector3.new(0, 10, 0))
		local p = BubblePath.position(SPAWN, 5, SPAWN + TUNING.ArcTime + 1, up, TUNING)
		expect.truthy(p.X == p.X and p.Y == p.Y and p.Z == p.Z) -- not NaN
		expect.truthy(flat(p - up.Position).Magnitude > TUNING.ArcDistance * 0.5)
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
