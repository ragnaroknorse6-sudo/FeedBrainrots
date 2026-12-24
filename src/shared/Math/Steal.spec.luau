--!strict
-- Unit tests for Steal. Run with src/server/Tests/RunTests.

local Steal = require(script.Parent.Steal)

local function facts(change: any): Steal.Facts
	local base: any = {
		thiefIsOwner = false,
		thiefCarrying = false,
		now = 1000,
		thiefReadyAt = 0,
		victimReadyAt = 0,
		protectedUntil = 0,
		serverNow = 5000,
		locked = false,
		isSecret = false,
		creatureAge = 9999,
		secretProtectSeconds = 300,
		creatureTaken = false,
		isLastSafe = false,
	}
	for key, value in change do
		base[key] = value
	end
	return base
end

return function(t: any)
	local expect = t.expect

	t.test("an ordinary raid is allowed", function()
		expect.equal(Steal.refusal(facts({})), nil)
	end)

	t.test("each safeguard refuses", function()
		expect.truthy(Steal.refusal(facts({ thiefIsOwner = true })))
		expect.truthy(Steal.refusal(facts({ thiefCarrying = true })))
		expect.truthy(Steal.refusal(facts({ creatureTaken = true })))
		expect.truthy(Steal.refusal(facts({ locked = true })))
		expect.truthy(Steal.refusal(facts({ isLastSafe = true })))
		expect.truthy(Steal.refusal(facts({ protectedUntil = 6000 })))
		expect.truthy(Steal.refusal(facts({ thiefReadyAt = 1100 })))
		expect.truthy(Steal.refusal(facts({ victimReadyAt = 1100 })))
	end)

	t.test("protection ends on time", function()
		expect.equal(Steal.refusal(facts({ protectedUntil = 5000 })), nil)
	end)

	t.test("only young Secret creatures are safe", function()
		expect.truthy(Steal.refusal(facts({ isSecret = true, creatureAge = 100 })))
		expect.equal(Steal.refusal(facts({ isSecret = true, creatureAge = 400 })), nil)
		expect.equal(Steal.refusal(facts({ isSecret = false, creatureAge = 100 })), nil)
	end)

	t.test("range and hold checks", function()
		expect.truthy(Steal.inRange(Vector3.new(0, 0, 0), Vector3.new(15, 0, 0), 12, 8))
		expect.falsy(Steal.inRange(Vector3.new(0, 0, 0), Vector3.new(25, 0, 0), 12, 8))
		expect.truthy(Steal.heldLongEnough(1.3, 1.5, 0.3))
		expect.falsy(Steal.heldLongEnough(1, 1.5, 0.3))
	end)

	t.test("carry time grows with the way home, within limits", function()
		expect.equal(Steal.carrySeconds(100, 0.15, 25, 120), 25)
		expect.equal(Steal.carrySeconds(440, 0.15, 25, 120), 66)
		expect.equal(Steal.carrySeconds(3000, 0.15, 25, 120), 120)
	end)
end
