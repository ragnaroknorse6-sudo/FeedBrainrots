--!strict
-- Unit tests for Stage. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Stage = require(script.Parent.Stage)

return function(t: any)
	local expect = t.expect

	t.test("levels 1-4, 5-8 and 9-10 are stages 1, 2 and 3", function()
		local wanted = { 1, 1, 1, 1, 2, 2, 2, 2, 3, 3 }
		expect.equal(#wanted, #Config.Growth)
		for level, stage in wanted do
			expect.equal(Stage.of(level), stage)
		end
	end)

	t.test("crossed lists each new stage once", function()
		expect.equal(#Stage.crossed(1, 4), 0)
		expect.equal(#Stage.crossed(5, 8), 0)
		expect.equal(Stage.crossed(4, 5)[1], 2)
		expect.equal(Stage.crossed(8, 9)[1], 3)
		local both = Stage.crossed(2, 10)
		expect.equal(#both, 2)
		expect.equal(both[1], 2)
		expect.equal(both[2], 3)
	end)

	t.test("every stage has a mutation strength, stronger than the last", function()
		local last = 1 -- the egg's
		for _, def in Config.Stages do
			expect.truthy(Config.MutationFx.Strengths[def.mutationStrength])
			expect.truthy(def.mutationStrength > last)
			last = def.mutationStrength
		end
	end)
end
