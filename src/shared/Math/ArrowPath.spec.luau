--!strict
-- Unit tests for ArrowPath. Run with src/server/Tests/RunTests.

local ArrowPath = require(script.Parent.ArrowPath)
local Config = require(script.Parent.Parent.Config)

return function(t: any)
	local expect = t.expect

	t.test("speed runs from the minimum draw to full", function()
		expect.near(ArrowPath.speed(0.25, 0.25, 90, 220), 90)
		expect.near(ArrowPath.speed(1, 0.25, 90, 220), 220)
		expect.near(ArrowPath.speed(2, 0.25, 90, 220), 220)
		expect.near(ArrowPath.speed(0.625, 0.25, 90, 220), 155)
	end)

	t.test("the arrow drops under gravity", function()
		local at = ArrowPath.position(Vector3.zero, Vector3.new(100, 0, 0), 40, 1)
		expect.near(at.X, 100)
		expect.near(at.Y, -20)
	end)

	t.test("Config: full draw reaches the range, and pierce is in bounds", function()
		local bow = Config.Weapons.Bow
		expect.truthy(bow.MaxSpeed * bow.MaxFlight >= bow.Range)
		expect.truthy(bow.MinDraw > 0 and bow.MinDraw < 1)
		expect.truthy(bow.Pierce >= 1 and bow.Pierce <= bow.MaxPierce)
	end)

	t.test("Config: no weapon reaches a bubble from a base", function()
		local bubbles, weapons = Config.Bubbles, Config.Weapons
		local out = bubbles.Path.Distance * (1 + bubbles.Path.DistanceJitter)
			+ bubbles.Path.WobbleAmplitude
			+ bubbles.Look.Diameter * (1 + bubbles.Look.DiameterJitter) / 2
		local gap = Config.World.PlotRadius - Config.World.SocketSize.X / 2 - out
		expect.truthy(weapons.Blaster.Range + weapons.Blaster.HitPadding < gap)
		expect.truthy(weapons.Bow.Range + weapons.Bow.HitPadding < gap)
	end)

	t.test("aim sends the arrow through the target, up, level or down", function()
		for _, target in { Vector3.new(80, 0, 0), Vector3.new(60, 40, 0), Vector3.new(50, -30, 0) } do
			local direction = ArrowPath.aim(Vector3.zero, target, 150, 40, 250)
			local time = target.X / (direction.X * 150)
			local at = ArrowPath.position(Vector3.zero, direction * 150, 40, time)
			t.expect.truthy((at - target).Magnitude < 0.01)
		end
	end)

	t.test("aim at the far sky stays near the line of sight", function()
		local sight = Vector3.new(1, 1, 0).Unit
		local direction = ArrowPath.aim(Vector3.zero, sight * 5000, 220, 40, 250)
		t.expect.truthy(direction:Dot(sight) > math.cos(math.rad(10)))
	end)
end
