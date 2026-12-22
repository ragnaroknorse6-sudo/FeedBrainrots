--!strict
-- Quest rules (step 6.5b). Pure: the caller passes the pools, the UTC day and
-- the random numbers.

local Types = require(script.Parent.Parent.Types)

type QuestDef = Types.QuestDef
type QuestProgress = Types.QuestProgress

local DAYS_PER_WEEK = 7
local SECONDS_PER_DAY = 86400
local EPOCH_TO_MONDAY = 3 -- UTC day 0 was a Thursday, 3 days after a Monday

local Quests = {}

-- The week a UTC day is in. Weeks start on Monday.
function Quests.weekOf(day: number): number
	return (day + EPOCH_TO_MONDAY) // DAYS_PER_WEEK
end

-- Seconds from `unixSeconds` to the next UTC midnight.
function Quests.untilDay(unixSeconds: number): number
	return SECONDS_PER_DAY - unixSeconds % SECONDS_PER_DAY
end

-- Seconds from `unixSeconds` to the next Monday, 00:00 UTC.
function Quests.untilWeek(unixSeconds: number): number
	local week = Quests.weekOf(unixSeconds // SECONDS_PER_DAY)
	return ((week + 1) * DAYS_PER_WEEK - EPOCH_TO_MONDAY) * SECONDS_PER_DAY - unixSeconds
end

function Quests.find(pool: { QuestDef }, id: string): QuestDef?
	for _, def in pool do
		if def.id == id then
			return def
		end
	end
	return nil
end

-- Picks `count` quests of different types. `random` returns [0, 1).
function Quests.roll(pool: { QuestDef }, count: number, random: () -> number): { QuestProgress }
	local left = table.clone(pool)
	local list: { QuestProgress } = {}
	while #list < count and #left > 0 do
		local def = left[math.floor(random() * #left) + 1]
		table.insert(list, { id = def.id, progress = 0, claimed = false })
		for index = #left, 1, -1 do
			if left[index].type == def.type then
				table.remove(left, index)
			end
		end
	end
	return list
end

-- False if the list was never rolled or holds a quest that no longer exists.
function Quests.isValid(pool: { QuestDef }, list: { QuestProgress }): boolean
	for _, entry in list do
		if Quests.find(pool, entry.id) == nil then
			return false
		end
	end
	return #list > 0
end

function Quests.isDone(pool: { QuestDef }, entry: QuestProgress): boolean
	local def = Quests.find(pool, entry.id)
	return def ~= nil and entry.progress >= def.target
end

function Quests.canClaim(pool: { QuestDef }, entry: QuestProgress): boolean
	return not entry.claimed and Quests.isDone(pool, entry)
end

-- Counts an event in `list`. Returns whether anything changed, and the quests
-- it finished.
function Quests.apply(
	pool: { QuestDef },
	list: { QuestProgress },
	kind: Types.QuestType,
	amount: number,
	tag: string?
): (boolean, { QuestDef })
	local changed = false
	local finished: { QuestDef } = {}
	for _, entry in list do
		local def = Quests.find(pool, entry.id)
		if
			def == nil
			or def.type ~= kind
			or (def.tag ~= nil and def.tag ~= tag)
			or entry.progress >= def.target
		then
			continue
		end
		local total = if kind == "Level"
			then math.max(entry.progress, amount)
			else entry.progress + amount
		total = math.min(total, def.target)
		if total > entry.progress then
			entry.progress = total
			changed = true
			if total >= def.target then
				table.insert(finished, def)
			end
		end
	end
	return changed, finished
end

return Quests
