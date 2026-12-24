--!strict
-- Unit tests for DuelIsland. Run with src/server/Tests/RunTests.

local Config = require(script.Parent.Parent.Config)
local DuelIsland = require(script.Parent.DuelIsland)

local ISLAND = Config.Duel.Island

-- A bare arena holding the given markers.
local function arena(names: { string }): Model
	local model = Instance.new("Model")
	local folder = Instance.new("Model")
	folder.Name = ISLAND.Markers
	folder.Parent = model
	for _, name in names do
		local part = Instance.new("Part")
		part.Name = name
		part.Parent = folder
	end
	return model
end

return function(t: any)
	local expect = t.expect

	t.test("an empty arena reports every marker, a full one reads", function()
		local empty = arena({})
		local none, wanted = DuelIsland.read(empty)
		expect.equal(none, nil)
		local count = ISLAND.Count
		-- 4 single markers, then podium and creature spots and 4 slide ends a side
		local total = 4 + 2 * (2 * count.PerSide + 4)
		expect.equal(#wanted, total + count.Spectators + count.Pads + count.Cannons)

		local full = arena(wanted)
		local island, missing = DuelIsland.read(full)
		expect.equal(#missing, 0)
		assert(island, "should read")
		expect.equal(island.sides.Blue.podium[2].Name, "DUEL_PODIUM_BLUE_2")
		expect.equal(island.sides.Red.creatures[3].Name, "DUEL_PET_RED_3")
		empty:Destroy()
		full:Destroy()
	end)

	t.test("one missing marker fails the read and is named", function()
		local empty = arena({})
		local _, wanted = DuelIsland.read(empty)
		local lost = table.remove(wanted, table.find(wanted, "DUEL_ENTRANCE") :: number)
		local model = arena(wanted)
		local island, missing = DuelIsland.read(model)
		expect.equal(island, nil)
		expect.equal(#missing, 1)
		expect.equal(missing[1], lost)
		empty:Destroy()
		model:Destroy()
	end)

	t.test("a model without markers does not error", function()
		local model = Instance.new("Model")
		local island = DuelIsland.read(model)
		expect.equal(island, nil)
		model:Destroy()
	end)
end
