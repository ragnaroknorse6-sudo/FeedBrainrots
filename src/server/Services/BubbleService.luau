--!strict
-- Bubble Catch, part 1 (server). One fixed generator per arena, each running
-- its own timed waves:
--
-- 1. Roll a wait (Config.Bubbles WaveIntervalMin..Max) and a burst size
--    (BurstMin..BurstMax), both scaled by the current event's multipliers.
-- 2. Tell every client at once with WaveIncoming { generatorId, fireAt,
--    count, spacing }, so the HUD can count down and the generator can wind
--    up on time. Nothing spawns while waiting. If MaxLive bubbles are out
--    (all generators together) when the windup would start, the generator
--    skips the wave and plans the next.
-- 3. At fireAt, fire `count` bubbles BurstSpacing apart. Each bubble gets a
--    rarity (Config.Rarities spawnWeight; DebugService ForceRarity wins) and
--    then one of that rarity's creatures. Clients get BubbleSpawned with the
--    creature id, a seed, the spawn time and the nozzle CFrame, never the
--    rarity. A bubble that would pass MaxLive is skipped.
-- 4. Plan the next wave.
--
-- The server holds no bubble instances: a bubble is its spawn data, and
-- BubblePath gives its position at any time, so every client draws it in
-- the same place. Bubbles expire after BubblePath.lifetime. Catching is
-- part 2.
--
-- Generators: Workspace Models tagged Config.Bubbles.Generator.Tag (see the
-- model contract there). Found by tag only. With none, a placeholder is
-- built. Each gets a GeneratorId attribute clients use to find it.
--
-- Creature models: ServerStorage.Creatures is copied to ReplicatedStorage
-- (Config.Bubbles.CreatureModelsFolder) without scripts or attributes, so
-- clients can put the creature inside its bubble.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local BubblePath = require(ReplicatedStorage.Shared.Math.BubblePath)
local BubbleWaves = require(ReplicatedStorage.Shared.Math.BubbleWaves)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DebugService = require(ServerScriptService.Server.Services.DebugService)
local PlaceholderGenerator = require(ServerScriptService.Server.World.PlaceholderGenerator)

type RarityId = Types.RarityId
type WaveIncomingPayload = Types.WaveIncomingPayload
type BubbleSpawnedPayload = Types.BubbleSpawnedPayload

type Generator = {
	id: number,
	model: Model,
	nozzle: Attachment,
}

type LiveBubble = {
	payload: BubbleSpawnedPayload,
	expiresAt: number,
}

type Wave = {
	generator: Generator,
	payload: WaveIncomingPayload,
	fired: number, -- bubbles of this wave handled so far (spawned or skipped)
	committed: boolean, -- there was room at the windup, so this wave fires
}

type RarityEntry = {
	id: RarityId,
	weight: number,
	creatures: { string }, -- creature ids, sorted
}

local BUBBLES = Config.Bubbles
local CONTRACT = BUBBLES.Generator
local LIFETIME = BubblePath.lifetime(BUBBLES.Path)
local MAX_SEED = 2 ^ 31 - 1

local BubbleService = {}

local rng = Random.new()
local rarities: { RarityEntry } = {}
local rarityById: { [RarityId]: RarityEntry } = {}
local totalWeight = 0

local generators: { Generator } = {}
local generatorByModel: { [Model]: Generator } = {}
local nextGeneratorId = 0

local live: { LiveBubble } = {}
local waves: { [Generator]: Wave } = {} -- each generator's coming or firing wave
local nextBubbleId = 0

-- Setup ------------------------------------------------------------------------

local function buildRarityTable()
	local byRarity: { [RarityId]: { string } } = {}
	for creatureId, def in Config.Creatures do
		local list = byRarity[def.rarity]
		if list == nil then
			list = {}
			byRarity[def.rarity] = list
		end
		table.insert(list, creatureId)
	end

	for id, def in Config.Rarities do
		local rarityId = id :: RarityId
		local creatures = byRarity[rarityId]
		-- A rarity with no creatures can't fill a bubble, so it never rolls.
		if creatures and def.spawnWeight > 0 then
			table.sort(creatures)
			local entry: RarityEntry =
				{ id = rarityId, weight = def.spawnWeight, creatures = creatures }
			table.insert(rarities, entry)
			rarityById[rarityId] = entry
			totalWeight += def.spawnWeight
		end
	end
	table.sort(rarities, function(a, b)
		return Config.Rarities[a.id].order < Config.Rarities[b.id].order
	end)
	assert(
		totalWeight > 0,
		"[BubbleService] no rarity can spawn: check Config.Rarities and Creatures"
	)
end

-- Copies creature models where clients can clone them into bubbles.
local function shareCreatureModels()
	local folder = Instance.new("Folder")
	folder.Name = BUBBLES.CreatureModelsFolder
	local source = ServerStorage:FindFirstChild("Creatures")
	if source then
		for _, child in source:GetChildren() do
			if child:IsA("Model") then
				local copy = child:Clone()
				for _, item in copy:GetDescendants() do
					if item:IsA("LuaSourceContainer") then
						item:Destroy()
					end
				end
				for name in copy:GetAttributes() do
					copy:SetAttribute(name, nil)
				end
				copy.Parent = folder
			end
		end
	end
	folder.Parent = ReplicatedStorage
end

local function addGenerator(instance: Instance)
	if not instance:IsA("Model") or not instance:IsDescendantOf(Workspace) then
		return
	end
	local model = instance :: Model
	if generatorByModel[model] then
		return
	end
	if model.PrimaryPart == nil then
		local base = model:FindFirstChild(CONTRACT.BaseName)
		if base and base:IsA("BasePart") then
			model.PrimaryPart = base
		end
	end
	local nozzle = model:FindFirstChild(CONTRACT.NozzleName, true)
	if model.PrimaryPart == nil or nozzle == nil or not nozzle:IsA("Attachment") then
		warn(
			`[BubbleService] generator {model:GetFullName()} needs a {CONTRACT.BaseName} PrimaryPart and a {CONTRACT.NozzleName} Attachment`
		)
		return
	end

	nextGeneratorId += 1
	local generator: Generator =
		{ id = nextGeneratorId, model = model, nozzle = nozzle :: Attachment }
	model:SetAttribute(CONTRACT.IdAttribute, generator.id)
	-- Clients need the generator for the HUD arrow and the animation even
	-- when it is far away.
	model.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
	table.insert(generators, generator)
	generatorByModel[model] = generator
end

local function removeGenerator(instance: Instance)
	local generator = generatorByModel[instance :: any]
	if generator == nil then
		return
	end
	generatorByModel[generator.model] = nil
	waves[generator] = nil
	local index = table.find(generators, generator)
	if index then
		table.remove(generators, index)
	end
end

-- Waves --------------------------------------------------------------------------

local function currentEventId(): string?
	local value = ReplicatedStorage:GetAttribute("EventId")
	return if typeof(value) == "string" then value else nil
end

local function planWave(generator: Generator, now: number)
	local interval, count = BubbleWaves.roll(rng, BUBBLES, currentEventId())
	local payload: WaveIncomingPayload = {
		generatorId = generator.id,
		fireAt = now + interval,
		count = count,
		spacing = BUBBLES.BurstSpacing,
	}
	waves[generator] = { generator = generator, payload = payload, fired = 0, committed = false }
	Net.fireAll("WaveIncoming", payload)
end

local function rollRarity(): RarityEntry
	local forced = DebugService.takeForcedRarity()
	if forced then
		local entry = rarityById[forced]
		if entry then
			return entry
		end
		warn(`[BubbleService] forced rarity {forced} has no creatures; rolling normally`)
	end
	local roll = rng:NextNumber(0, totalWeight)
	for _, entry in rarities do
		roll -= entry.weight
		if roll < 0 then
			return entry
		end
	end
	return rarities[#rarities] -- roll == totalWeight exactly
end

local function spawnBubble(generator: Generator, spawnTime: number)
	local rarity = rollRarity()
	nextBubbleId += 1
	local payload: BubbleSpawnedPayload = {
		id = nextBubbleId,
		generatorId = generator.id,
		creatureId = rarity.creatures[rng:NextInteger(1, #rarity.creatures)],
		seed = rng:NextInteger(1, MAX_SEED),
		spawnTime = spawnTime,
		origin = generator.nozzle.WorldCFrame,
	}
	table.insert(live, { payload = payload, expiresAt = spawnTime + LIFETIME })
	Net.fireAll("BubbleSpawned", payload)
end

-- Per frame ----------------------------------------------------------------------

local function step()
	local now = Workspace:GetServerTimeNow()

	-- Expire (swap with the last, so no shifting).
	local index = 1
	while index <= #live do
		if now >= live[index].expiresAt then
			live[index] = live[#live]
			live[#live] = nil
		else
			index += 1
		end
	end

	local waveNow = DebugService.takeWaveNow()
	for _, generator in generators do
		local current = waves[generator]
		if current == nil then
			planWave(generator, now)
			continue
		end

		local payload = current.payload
		if waveNow and current.fired == 0 then
			-- Leave time for the windup so the animation still plays.
			payload.fireAt = math.min(payload.fireAt, now + BUBBLES.GeneratorFx.WindupTime)
			Net.fireAll("WaveIncoming", payload)
		end

		-- Decided once, as the windup starts: clients never wind up for a
		-- wave that was already full.
		if not current.committed and now >= payload.fireAt - BUBBLES.GeneratorFx.WindupTime then
			if not BubbleWaves.hasRoom(#live, BUBBLES.MaxLive) then
				planWave(generator, now)
				continue
			end
			current.committed = true
		end

		while
			current.fired < payload.count
			and now >= payload.fireAt + current.fired * payload.spacing
		do
			local spawnTime = payload.fireAt + current.fired * payload.spacing
			current.fired += 1
			if BubbleWaves.hasRoom(#live, BUBBLES.MaxLive) then
				spawnBubble(generator, spawnTime)
			end
		end
		if current.fired >= payload.count then
			planWave(generator, now)
		end
	end
end

-- A joining player gets the coming wave and every live bubble.
local function sendSnapshot(player: Player)
	for _, current in waves do
		Net.fire(player, "WaveIncoming", current.payload)
	end
	for _, bubble in live do
		Net.fire(player, "BubbleSpawned", bubble.payload)
	end
end

-- API ----------------------------------------------------------------------------

-- How many bubbles are out right now.
function BubbleService.getLiveCount(): number
	return #live
end

-- Lifecycle ----------------------------------------------------------------------

function BubbleService.init()
	BubblePath.validate(BUBBLES.Path)
	buildRarityTable()
	shareCreatureModels()
end

function BubbleService.start()
	CollectionService:GetInstanceAddedSignal(CONTRACT.Tag):Connect(addGenerator)
	CollectionService:GetInstanceRemovedSignal(CONTRACT.Tag):Connect(removeGenerator)
	for _, instance in CollectionService:GetTagged(CONTRACT.Tag) do
		addGenerator(instance)
	end
	if #generators == 0 then
		PlaceholderGenerator.build(Workspace) -- picked up by the added signal
	end

	Players.PlayerAdded:Connect(sendSnapshot)
	RunService.Heartbeat:Connect(step)
end

return BubbleService
