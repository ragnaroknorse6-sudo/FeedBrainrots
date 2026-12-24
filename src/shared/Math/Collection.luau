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

-- Puts a stashed creature on the base: in a free slot, else in the slot of the
-- creature worth least, which takes its place in the stash. `worth` gives nil
-- for one that can't be moved now. Returns the placed creature and the one it
-- replaced; nil, changing nothing, if it isn't stashed or nothing can move.
function Collection.place(
	creatures: { CreatureRecord },
	stash: { CreatureRecord },
	uid: string,
	slotCount: number,
	worth: (record: CreatureRecord) -> number?
): (CreatureRecord?, CreatureRecord?)
	local from = Collection.find(stash, uid)
	if from == nil then
		return nil, nil
	end
	local record = stash[from]
	local slot = Collection.freeSlot(creatures, slotCount)
	if slot then
		table.remove(stash, from)
		record.slot = slot
		table.insert(creatures, record)
		return record, nil
	end
	local weakest: number? = nil
	local least = math.huge
	for index, other in creatures do
		local value = worth(other)
		if value and value < least then
			weakest, least = index, value
		end
	end
	if weakest == nil then
		return nil, nil
	end
	local replaced = creatures[weakest]
	record.slot, replaced.slot = replaced.slot, 0
	creatures[weakest], stash[from] = record, replaced
	return record, replaced
end

function Collection.find(list: { CreatureRecord }, uid: string): number?
	for index, record in list do
		if record.uid == uid then
			return index
		end
	end
	return nil
end

-- Fusing: which of the `id` creatures stays (the most fed; on a tie one on the
-- base) and which count - 1 are used up (the least fed). Only unmutated ones
-- that `canUse` allows count. nil if there are too few.
function Collection.fusion(
	creatures: { CreatureRecord },
	stash: { CreatureRecord },
	id: string,
	count: number,
	canUse: (record: CreatureRecord) -> boolean
): (CreatureRecord?, { CreatureRecord })
	local found: { CreatureRecord } = {}
	local order: { [CreatureRecord]: number } = {}
	for _, list in { creatures, stash } do
		for _, record in list do
			if record.id == id and record.mutation == nil and canUse(record) then
				table.insert(found, record)
				order[record] = #found
			end
		end
	end
	if #found < count then
		return nil, {}
	end
	table.sort(found, function(a: CreatureRecord, b: CreatureRecord): boolean
		return if a.xp ~= b.xp then a.xp > b.xp else order[a] < order[b]
	end)
	return found[1], table.move(found, #found - count + 2, #found, 1, {})
end

-- Cash for selling a creature of this price, or nil if it can't be sold.
function Collection.sellValue(price: number?, ratio: number): number?
	return if price then math.floor(price * ratio) else nil
end

return Collection
