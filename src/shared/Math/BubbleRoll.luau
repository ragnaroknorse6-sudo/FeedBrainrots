--!strict
-- What a bubble shows and what it gives (step B3). Pure: the caller passes
-- the Random and the tables, so the server uses it and the tests can prove
-- what a client may learn.
--
--   spawn(...)   at launch: a look, plus an aura for Legendary and Mythic
--   payload(...) the only part of a spawn that goes to clients
--   pop(...)     when hit: rarity, creature and mutation, with pity
--
-- The look (skinId, seed) is rolled before anything else, from the same
-- ranges for every bubble.

local Types = require(script.Parent.Parent.Types)

type BubbleSpawnedPayload = Types.BubbleSpawnedPayload
type MutationDef = Types.MutationDef

-- One rarity that has creatures.
export type Entry = {
	id: string,
	order: number, -- higher is rarer
	weight: number,
	creatures: { string },
}

export type Tuning = {
	AuraStyles: { [string]: string }, -- rarity id -> aura style
	MaxAuraBubbles: number,
	PityPops: number,
	PityRarity: string,
}

export type Spawn = {
	skinId: string,
	seed: number,
	aura: string?,
	rarity: string?, -- already decided (aura or debug); server only
}

export type Pop = {
	rarity: string,
	creatureId: string,
	mutation: string?,
	pity: number, -- the player's new count of pops without PityRarity+
}

local MAX_SEED = 2 ^ 31 - 1

local BubbleRoll = {}

local function find(entries: { Entry }, id: string): Entry?
	for _, entry in entries do
		if entry.id == id then
			return entry
		end
	end
	return nil
end

local function weighted(rng: Random, pool: { Entry }): Entry
	local total = 0
	for _, entry in pool do
		total += entry.weight
	end
	local roll = rng:NextNumber(0, total)
	for _, entry in pool do
		roll -= entry.weight
		if roll < 0 then
			return entry
		end
	end
	return pool[#pool] -- roll == total exactly
end

-- `aurasAlive` counts aura bubbles out now. `forced` is a debug rarity.
function BubbleRoll.spawn(
	rng: Random,
	entries: { Entry },
	tuning: Tuning,
	skinIds: { string },
	aurasAlive: number,
	forced: string?
): Spawn
	local spawn: Spawn = {
		skinId = skinIds[rng:NextInteger(1, #skinIds)],
		seed = rng:NextInteger(1, MAX_SEED),
		aura = nil,
		rarity = nil,
	}
	local rarity = forced or weighted(rng, entries).id
	local style = tuning.AuraStyles[rarity]
	if style == nil then
		spawn.rarity = forced
	elseif aurasAlive < tuning.MaxAuraBubbles then
		spawn.aura = style
		spawn.rarity = rarity
	end
	return spawn
end

function BubbleRoll.payload(
	spawn: Spawn,
	id: number,
	generatorId: number,
	spawnTime: number,
	origin: CFrame
): BubbleSpawnedPayload
	return {
		id = id,
		generatorId = generatorId,
		skinId = spawn.skinId,
		aura = spawn.aura,
		seed = spawn.seed,
		spawnTime = spawnTime,
		origin = origin,
	}
end

-- At most one mutation, each with its own chance.
function BubbleRoll.mutation(rng: Random, mutations: { [string]: MutationDef }): string?
	local ids: { string } = {}
	for id in mutations do
		table.insert(ids, id)
	end
	table.sort(ids)
	local roll = rng:NextNumber()
	for _, id in ids do
		roll -= mutations[id].chance
		if roll < 0 then
			return id
		end
	end
	return nil
end

-- `decided` is the spawn's rarity, `pity` the player's pops in a row without
-- PityRarity or better.
function BubbleRoll.pop(
	rng: Random,
	entries: { Entry },
	tuning: Tuning,
	mutations: { [string]: MutationDef },
	decided: string?,
	pity: number
): Pop
	local floor = assert(find(entries, tuning.PityRarity), "BubbleRoll: PityRarity can't roll")
	local entry = if decided then find(entries, decided) else nil
	if entry == nil then
		local due = pity + 1 >= tuning.PityPops
		local pool: { Entry } = {}
		for _, candidate in entries do
			local ordinary = tuning.AuraStyles[candidate.id] == nil
			if ordinary and (not due or candidate.order >= floor.order) then
				table.insert(pool, candidate)
			end
		end
		entry = weighted(rng, pool)
	end
	local chosen = entry :: Entry
	return {
		rarity = chosen.id,
		creatureId = chosen.creatures[rng:NextInteger(1, #chosen.creatures)],
		mutation = BubbleRoll.mutation(rng, mutations),
		pity = if chosen.order >= floor.order then 0 else pity + 1,
	}
end

return BubbleRoll
