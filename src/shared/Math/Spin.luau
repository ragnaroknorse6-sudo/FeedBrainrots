--!strict
-- The spin wheel's maths (step 6.3). Pure: the caller passes the random number.

local Spin = {}

type Weighted = { weight: number }

local FULL_TURN = 360

function Spin.total(slices: { Weighted }): number
	local sum = 0
	for _, slice in slices do
		sum += slice.weight
	end
	return sum
end

-- The chance of slice `index`, 0 to 1.
function Spin.chance(slices: { any }, index: number): number
	return slices[index].weight / Spin.total(slices)
end

-- The slice for a random `roll` in [0, 1).
function Spin.pick(slices: { any }, roll: number): number
	local left = roll * Spin.total(slices)
	for index, slice in slices do
		left -= slice.weight
		if left < 0 then
			return index
		end
	end
	return #slices
end

-- Adds play time to the bank. Returns the free spins earned and the new bank.
function Spin.bank(bank: number, seconds: number, perSpin: number): (number, number)
	local total = bank + seconds
	return total // perSpin, total % perSpin
end

-- The wheel rotation (degrees, clockwise) that puts slice `index` under the
-- pointer at the top, at least `turns` full turns on from `current`. `offset`
-- (-0.5 to 0.5) moves the stop within the slice.
function Spin.landing(
	current: number,
	index: number,
	count: number,
	turns: number,
	offset: number
): number
	local slice = FULL_TURN / count
	local target = (-(index - 1) * slice + offset * slice) % FULL_TURN
	return current + turns * FULL_TURN + (target - current) % FULL_TURN
end

-- The slice under the pointer at `rotation`.
function Spin.under(rotation: number, count: number): number
	local slice = FULL_TURN / count
	return math.floor((-rotation % FULL_TURN) / slice + 0.5) % count + 1
end

return Spin
