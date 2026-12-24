--!strict
-- Unit tests for EventModifiers.withLuck. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local EventModifiers = require(script.Parent.EventModifiers)

return function(t: any)
	local expect = t.expect

	t.test("Server Luck raises only the rarer weights and leaves the list alone", function()
		local rare = Config.Events.RareMinOrder
		local list = { { order = rare - 1, weight = 10 }, { order = rare, weight = 4 } }
		local lucky = EventModifiers.withLuck(list, 2)
		expect.equal(lucky[1].weight, 10)
		expect.equal(lucky[2].weight, 8)
		expect.equal(list[2].weight, 4)
		-- Another luck on the same list isn't mixed up with the first.
		expect.equal(EventModifiers.withLuck(list, 3)[2].weight, 12)
		expect.equal(EventModifiers.withLuck(list, 2)[2].weight, 8)
	end)
end
