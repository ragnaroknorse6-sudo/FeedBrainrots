--!strict
-- The one table of event effects (step 3.4b). Bubble, Speed, Feed and Growth
-- code read the running event's multipliers here instead of knowing events.
--
--   current() -> the running event id (ReplicatedStorage attribute), or nil
--   get(eventId) -> full modifiers, every field filled (1 = no change)
--   rarityEntries(entries, eventId) -> entries with rare weights scaled
--   mutations(base, eventId) -> mutation table with chances scaled
-- The scaled tables are built once per event id and cached.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Events = require(script.Parent.Parent.Config.Events)

export type Resolved = {
	bubbleInterval: number,
	bubbleBurst: number,
	rareOdds: number,
	walkSpeed: number,
	mutation: { [string]: number },
}

local EventModifiers = {}

local NONE: Resolved = table.freeze({
	bubbleInterval = 1,
	bubbleBurst = 1,
	rareOdds = 1,
	walkSpeed = 1,
	mutation = table.freeze({}),
})

local resolved: { [string]: Resolved } = {}
local WEAK = { __mode = "k" }
local entryCache: { [any]: { [string]: any } } = setmetatable({}, WEAK) :: any
local luckCache: { [any]: any } = setmetatable({}, WEAK) :: any
local mutationCache: { [any]: { [string]: any } } = {}

function EventModifiers.current(): string?
	local id = ReplicatedStorage:GetAttribute(Events.IdAttribute)
	return if typeof(id) == "string" and id ~= "" then id else nil
end

function EventModifiers.get(eventId: string?): Resolved
	if eventId == nil then
		return NONE
	end
	local cached = resolved[eventId]
	if cached then
		return cached
	end
	local def = Events.Events[eventId]
	if def == nil then
		return NONE
	end
	local m = def.modifiers
	local made: Resolved = table.freeze({
		bubbleInterval = m.bubbleInterval or 1,
		bubbleBurst = m.bubbleBurst or 1,
		rareOdds = m.rareOdds or 1,
		walkSpeed = m.walkSpeed or 1,
		mutation = table.freeze(table.clone(m.mutation or {})),
	})
	resolved[eventId] = made
	return made
end

-- `entries` are rarity entries with `order` and `weight` (BubbleRoll.Entry).
function EventModifiers.rarityEntries<T>(entries: { T }, eventId: string?): { T }
	local mods = EventModifiers.get(eventId)
	if mods.rareOdds == 1 or eventId == nil then
		return entries
	end
	local byEvent = entryCache[entries]
	if byEvent == nil then
		byEvent = {}
		entryCache[entries] = byEvent
	end
	local hit = byEvent[eventId]
	if hit then
		return hit
	end
	local scaled = {}
	for _, entry in entries do
		local copy = table.clone(entry :: any)
		if copy.order >= Events.RareMinOrder then
			copy.weight *= mods.rareOdds
		end
		table.insert(scaled, copy)
	end
	byEvent[eventId] = scaled
	return scaled :: any
end

-- `entries` with the rarer ones' weights x `mult` (Server Luck, 5.2).
function EventModifiers.withLuck<T>(entries: { T }, mult: number): { T }
	if mult == 1 then
		return entries
	end
	local byMult = luckCache[entries]
	if byMult == nil then
		byMult = {}
		luckCache[entries] = byMult
	end
	local hit = byMult[mult]
	if hit == nil then
		hit = {}
		for _, entry in entries do
			local copy = table.clone(entry :: any)
			if copy.order >= Events.RareMinOrder then
				copy.weight *= mult
			end
			table.insert(hit, copy)
		end
		byMult[mult] = hit
	end
	return hit :: any
end

-- `base` is Config.Mutations: id -> { chance, ... }.
function EventModifiers.mutations<T>(base: { [string]: T }, eventId: string?): { [string]: T }
	local mods = EventModifiers.get(eventId)
	if next(mods.mutation) == nil or eventId == nil then
		return base
	end
	local byEvent = mutationCache[base]
	if byEvent == nil then
		byEvent = {}
		mutationCache[base] = byEvent
	end
	local hit = byEvent[eventId]
	if hit then
		return hit
	end
	local scaled = {}
	for id, def in base do
		local copy = table.clone(def :: any)
		copy.chance *= mods.mutation[id] or 1
		scaled[id] = copy
	end
	byEvent[eventId] = scaled
	return scaled :: any
end

return EventModifiers
