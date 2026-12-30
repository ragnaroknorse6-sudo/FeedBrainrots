--!strict
-- Unit tests for Teams. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local Teams = require(script.Parent.Teams)

return function(t: any)
	local expect = t.expect
	local fire = Config.Teams.Teams[1]

	local function base(ids: { string }): any
		local list = {}
		for _, id in ids do
			table.insert(list, { id = id, level = 1, xp = 0, slot = 1, uid = id })
		end
		return list
	end

	t.test("every creature is in exactly one team", function()
		local found: { [string]: number } = {}
		for _, team in Config.Teams.Teams do
			for _, id in team.members do
				expect.truthy(Config.Creatures[id])
				found[id] = (found[id] or 0) + 1
			end
		end
		for id, def in Config.Creatures :: any do
			expect.equal(found[id], if def.adminOnly then nil else 1)
		end
	end)

	t.test("copies count once", function()
		local first = fire.members[1]
		expect.equal(Teams.counts(base({ first, first, first }))[fire.id], 1)
		expect.equal(Teams.mult(base({ first, first, first })), 1)
	end)

	t.test("more members give a bigger bonus, and teams add up", function()
		expect.near(Teams.mult(base({ fire.members[1], fire.members[2] })), 1.04)
		expect.near(Teams.mult(base(fire.members)), 1.1)
		local two = table.clone(fire.members)
		table.move(Config.Teams.Teams[2].members, 1, 3, 4, two)
		expect.near(Teams.mult(base(two)), 1.2)
		expect.equal(Teams.mult({}), 1)
	end)
end
