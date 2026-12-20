--!strict
-- Chooses which plot socket a joining player gets (step W3): a random free
-- socket on the ridge with the fewest players. Ridges tied for fewest are
-- chosen between at random. A full ridge is never chosen.
--
-- Pure: the caller owns the socket list and which entries are taken. claim()
-- picks and marks in one call with no yield, so two players joining in the same
-- frame can never get the same socket.

export type Socket = { read ridgeId: number }

local PlotAllocator = {}

-- Returns the index into `sockets` of the chosen socket, or nil if every
-- socket is taken. `taken` maps a socket index to true.
function PlotAllocator.pick(sockets: { Socket }, taken: { [number]: boolean }, rng: Random): number?
	local players: { [number]: number } = {}
	local free: { [number]: { number } } = {}
	local ridges: { number } = {} -- ridges with a free socket, in socket order
	for index, socket in sockets do
		local ridge = socket.ridgeId
		if taken[index] then
			players[ridge] = (players[ridge] or 0) + 1
		else
			if free[ridge] == nil then
				free[ridge] = {}
				table.insert(ridges, ridge)
			end
			table.insert(free[ridge], index)
		end
	end

	local fewest = math.huge
	local emptiest: { number } = {}
	for _, ridge in ridges do
		local count = players[ridge] or 0
		if count < fewest then
			fewest = count
			table.clear(emptiest)
		end
		if count == fewest then
			table.insert(emptiest, ridge)
		end
	end
	if #emptiest == 0 then
		return nil
	end

	local choices = free[emptiest[rng:NextInteger(1, #emptiest)]]
	return choices[rng:NextInteger(1, #choices)]
end

-- pick(), then marks the socket taken. Free it with taken[index] = nil.
function PlotAllocator.claim(
	sockets: { Socket },
	taken: { [number]: boolean },
	rng: Random
): number?
	local index = PlotAllocator.pick(sockets, taken, rng)
	if index ~= nil then
		taken[index] = true
	end
	return index
end

return PlotAllocator
