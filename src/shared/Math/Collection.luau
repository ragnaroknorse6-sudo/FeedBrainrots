--!strict
-- Slots and the stash. Pure: works on the record lists it is given.

local Types = require(script.Parent.Parent.Types)

type CreatureRecord = Types.CreatureRecord

local Collection = {}

-- The lowest slot with no creature, or nil if all are taken.
function Collection.freeSlot(creatures: { CreatureRecord }, slotCount: number): number?
	local used: { [number]: boolean } = {}
	for _, record in creatures do
		used[record.slot] = true
	end
	for slot = 1, slotCount do
		if not used[slot] then
			return slot
		end
	end
	return nil
end

-- Moves stashed creatures, oldest first, into free slots. Returns those moved.
function Collection.refill(
	creatures: { CreatureRecord },
	stash: { CreatureRecord },
	slotCount: number
): { CreatureRecord }
	local moved: { CreatureRecord } = {}
	while #stash > 0 do
		local slot = Collection.freeSlot(creatures, slotCount)
		if slot == nil then
			break
		end
		local record = table.remove(stash, 1) :: CreatureRecord
		record.slot = slot
		table.insert(creatures, record)
		table.insert(moved, record)
	end
	return moved
end

function Collection.find(list: { CreatureRecord }, uid: string): number?
	for index, record in list do
		if record.uid == uid then
			return index
		end
	end
	return nil
end

-- Cash for selling a creature of this price, or nil if it can't be sold.
function Collection.sellValue(price: number?, ratio: number): number?
	return if price then math.floor(price * ratio) else nil
end

return Collection
