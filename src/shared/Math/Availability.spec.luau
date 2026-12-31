--!strict
-- Unit tests for Availability. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Availability = require(script.Parent.Availability)

return function(t: any)
	local expect = t.expect
	local march = DateTime.fromUniversalTime(2027, 3, 1).UnixTimestamp
	local april = DateTime.fromUniversalTime(2027, 4, 1).UnixTimestamp
	local spring = { availableFrom = "2027-03-01", availableTo = "2027-04-01" }

	t.test("a creature without dates is always out", function()
		expect.truthy(Availability.isOpen({}, 0))
		expect.falsy(Availability.isLimited({}))
	end)

	t.test("dates open on their first day and close on their last", function()
		expect.truthy(Availability.isLimited(spring))
		expect.falsy(Availability.isOpen(spring, march - 1))
		expect.truthy(Availability.isOpen(spring, march))
		expect.truthy(Availability.isOpen(spring, april - 1))
		expect.falsy(Availability.isOpen(spring, april))
	end)

	t.test("an admin creature is never out", function()
		expect.falsy(Availability.isOpen({ adminOnly = true }, march))
		expect.truthy(Availability.isLimited({ adminOnly = true }))
	end)

	t.test("every date in Config can be read", function()
		for _, def in Config.Creatures do
			Availability.isOpen(def, march)
		end
	end)
end
