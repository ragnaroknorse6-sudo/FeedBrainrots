--!strict
-- Unit tests for PlotAllocator. Run with src/server/Tests/RunTests.

local PlotAllocator = require(script.Parent.PlotAllocator)

local ROLLS = 300

-- `ridges` ridges of `perRidge` sockets, ridge 1's first.
local function map(ridges: number, perRidge: number): { PlotAllocator.Socket }
	local sockets: { PlotAllocator.Socket } = {}
	for ridge = 1, ridges do
		for _ = 1, perRidge do
			table.insert(sockets, { ridgeId = ridge })
		end
	end
	return sockets
end

return function(t: any)
	local expect = t.expect

	t.test("no sockets gives nil", function()
		expect.equal(PlotAllocator.pick({}, {}, Random.new(1)), nil)
	end)

	t.test("a full map gives nil", function()
		local taken = { true, true, true, true }
		expect.equal(PlotAllocator.pick(map(2, 2), taken, Random.new(1)), nil)
	end)

	t.test("never picks a taken socket", function()
		local rng = Random.new(2)
		local taken = { [1] = true, [3] = true, [6] = true }
		for _ = 1, ROLLS do
			local index = PlotAllocator.pick(map(2, 4), taken, rng) :: number
			expect.falsy(taken[index])
		end
	end)

	t.test("picks the fullest ridge that has room", function()
		local rng = Random.new(3)
		-- Ridge 1 has 2 players, ridge 2 has 1, ridge 3 has 3.
		local taken = { true, true, false, false, true, false, false, false, true, true, true }
		for _ = 1, ROLLS do
			expect.equal(PlotAllocator.pick(map(3, 4), taken, rng), 12)
		end
	end)

	t.test("a full ridge is skipped", function()
		local rng = Random.new(4)
		local sockets = { { ridgeId = 1 }, { ridgeId = 2 }, { ridgeId = 2 } }
		local index = PlotAllocator.pick(sockets, { true }, rng) :: number
		expect.equal(sockets[index].ridgeId, 2)
	end)

	t.test("every socket of the first ridge can be picked, and no other", function()
		local rng = Random.new(5)
		local seen: { [number]: boolean } = {}
		for _ = 1, ROLLS do
			seen[PlotAllocator.pick(map(3, 4), {}, rng) :: number] = true
		end
		for index = 1, 12 do
			expect.equal(seen[index] == true, index <= 4)
		end
	end)

	t.test("24 joins fill one ridge at a time", function()
		local rng = Random.new(6)
		local sockets = map(3, 8)
		rng:Shuffle(sockets)
		local taken: { [number]: boolean } = {}
		for join = 1, #sockets do
			local index = PlotAllocator.claim(sockets, taken, rng) :: number
			expect.equal(sockets[index].ridgeId, math.ceil(join / 8))
		end
		expect.equal(PlotAllocator.pick(sockets, taken, rng), nil)
	end)

	t.test("the order of the socket list does not matter", function()
		local sockets = { { ridgeId = 2 }, { ridgeId = 1 }, { ridgeId = 2 }, { ridgeId = 1 } }
		local index = PlotAllocator.pick(sockets, {}, Random.new(7)) :: number
		expect.equal(sockets[index].ridgeId, 1)
	end)

	t.test("back-to-back claims never share a socket", function()
		local rng = Random.new(8)
		local taken: { [number]: boolean } = {}
		local first = PlotAllocator.claim(map(1, 2), taken, rng) :: number
		local second = PlotAllocator.claim(map(1, 2), taken, rng) :: number
		expect.truthy(first ~= second)
		expect.truthy(taken[first] and taken[second])
	end)

	t.test("a claim on a full server is refused and changes nothing", function()
		local taken = { true, true }
		expect.equal(PlotAllocator.claim(map(1, 2), taken, Random.new(9)), nil)
		expect.truthy(taken[1] and taken[2])
	end)

	t.test("a freed socket can be claimed by a rejoining player", function()
		local rng = Random.new(10)
		local sockets = map(3, 8)
		local taken: { [number]: boolean } = {}
		for _ = 1, #sockets do
			PlotAllocator.claim(sockets, taken, rng)
		end
		taken[13] = nil
		expect.equal(PlotAllocator.claim(sockets, taken, rng), 13)
		expect.equal(PlotAllocator.claim(sockets, taken, rng), nil)
	end)
end
