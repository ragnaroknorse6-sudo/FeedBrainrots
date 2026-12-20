--!strict
-- Unit tests for ShotCheck. Run with src/server/Tests/RunTests.

local ShotCheck = require(script.Parent.ShotCheck)

local function shot(changes: { [string]: any }?): any
	local payload: any = { weapon = "SkyBow", direction = Vector3.new(0, 0, -1), time = 100 }
	for key, value in changes or {} do
		payload[key] = value
	end
	return payload
end

return function(t: any)
	local expect = t.expect

	t.test("accepts a plain intent", function()
		expect.truthy(ShotCheck.isPayload(shot()))
	end)

	t.test("refuses anything that claims a result", function()
		expect.falsy(ShotCheck.isPayload(shot({ hit = 4 })))
		expect.falsy(ShotCheck.isPayload(shot({ origin = Vector3.zero })))
	end)

	t.test("refuses bad values", function()
		expect.falsy(ShotCheck.isPayload(nil))
		expect.falsy(ShotCheck.isPayload(shot({ weapon = 1 })))
		expect.falsy(ShotCheck.isPayload(shot({ direction = Vector3.new(0, 0, -5) })))
		expect.falsy(ShotCheck.isPayload(shot({ direction = Vector3.zero })))
		expect.falsy(ShotCheck.isPayload(shot({ direction = Vector3.new(0 / 0, 0, 1) })))
		expect.falsy(ShotCheck.isPayload(shot({ time = 0 / 0 })))
		expect.falsy(ShotCheck.isPayload(shot({ time = math.huge })))
	end)

	t.test("the time must be recent", function()
		expect.truthy(ShotCheck.timeOk(100, 99.5, 1, 0.25))
		expect.truthy(ShotCheck.timeOk(100, 100.2, 1, 0.25))
		expect.falsy(ShotCheck.timeOk(100, 98.9, 1, 0.25))
		expect.falsy(ShotCheck.timeOk(100, 100.3, 1, 0.25))
	end)

	t.test("the safe zone is a circle round the hub at any height", function()
		expect.truthy(ShotCheck.inSafeZone(Vector3.new(100, 500, 100), 220))
		expect.falsy(ShotCheck.inSafeZone(Vector3.new(200, 0, 200), 220))
	end)

	t.test("Config: free default weapon, a look for every weapon", function()
		local Config = require(script.Parent.Parent.Config)
		expect.equal(Config.Catalog[Config.Weapons.Default].price, 0)
		for id, item in Config.Catalog do
			expect.equal(item.id, id)
			if item.category == "Weapon" then
				expect.truthy((Config.Weapons.Looks :: any)[id])
			end
		end
	end)
end
