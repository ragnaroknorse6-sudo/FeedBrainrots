--!strict
-- Unit tests for Capsule. Run with src/server/Tests/RunTests.

local Capsule = require(script.Parent.Capsule)
local Config = require(script.Parent.Parent.Config)

return function(t: any)
	local expect = t.expect

	t.test("the claimer alone may pick it up until the claim ends", function()
		expect.truthy(Capsule.canPickUp(0, 1, 5, 1))
		expect.falsy(Capsule.canPickUp(4.9, 1, 5, 2))
		expect.truthy(Capsule.canPickUp(5, 1, 5, 2))
	end)

	t.test("despawns at its expiry", function()
		expect.falsy(Capsule.expired(44.9, 45))
		expect.truthy(Capsule.expired(45, 45))
		expect.truthy(Config.Capsule.DespawnSeconds > Config.Capsule.ClaimSeconds)
	end)

	t.test("falls at its speed and stops on the landing", function()
		local from, to = Vector3.new(0, 100, 0), Vector3.new(0, 0, 0)
		expect.near(Capsule.positionAt(from, to, 2, 10).Y, 80, 1e-3)
		expect.equal(Capsule.positionAt(from, to, 99, 10), to)
		expect.equal(Capsule.positionAt(to, to, 1, 10), to)
	end)

	t.test("only Legendary and Mythic have an aura", function()
		local auras = Config.Pop.AuraStyles :: { [string]: string }
		expect.truthy(auras.Legendary)
		expect.truthy(auras.Mythic)
		expect.equal(auras.Rare, nil)
		expect.equal(auras.Secret, nil)
	end)
end
