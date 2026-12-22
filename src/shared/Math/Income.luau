--!strict
-- The income formula (design doc 2):
--   cash per sec = base x size mult x mutation mult x rebirth mult x pass mult
-- Pure: the multiplier tables are passed in. A level, mutation or rebirth
-- with no row multiplies by 1.

local Types = require(script.Parent.Parent.Types)

type CreatureRecord = Types.CreatureRecord

export type Tables = {
	creatures: { [string]: any }, -- baseIncome
	growth: { [number]: any }, -- incomeMult by level (2.7a)
	mutations: { [string]: any }, -- incomeMult
	rebirths: { [number]: any }, -- incomeMult by count (2.13a)
	passMult: number,
	mealMult: ((record: CreatureRecord) -> number)?, -- nil = without meals
}

local Income = {}

local function multOf(row: any): number
	return if row and row.incomeMult then row.incomeMult else 1
end

-- One creature's cash per second; 0 for an unknown creature.
function Income.creature(record: CreatureRecord, rebirths: number, tables: Tables): number
	local def = tables.creatures[record.id]
	if def == nil then
		return 0
	end
	local mutation = record.mutation
	return def.baseIncome
		* multOf(tables.growth[record.level])
		* multOf(if mutation then tables.mutations[mutation] else nil)
		* multOf(tables.rebirths[rebirths])
		* tables.passMult
		* if tables.mealMult then tables.mealMult(record) else 1
end

function Income.total(creatures: { CreatureRecord }, rebirths: number, tables: Tables): number
	local sum = 0
	for _, record in creatures do
		sum += Income.creature(record, rebirths, tables)
	end
	return sum
end

return Income
