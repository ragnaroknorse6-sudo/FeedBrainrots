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
-- 3. At fireAt, fire `count` bubbles BurstSpacing apart. Each gets a random
--    skin and seed; the server also decides here whether it is an aura bubble
--    (Legendary or Mythic, BubbleRoll.spawn). Clients get BubbleSpawned with
--    the skin, aura style, seed, spawn time and nozzle CFrame, never the
--    contents. A bubble that would pass MaxLive is skipped.
-- 4. Plan the next wave.
--
-- A pop (pop, popNearest) rolls rarity, creature and mutation then, with the
-- player's pity count, and tells every client with BubblePopped. The contents
-- drop as a mystery capsule (CapsuleService). With no room in the popper's
-- base or stash, the bubble doesn't pop.
--
-- The server holds no bubble instances: a bubble is its spawn data, and
-- BubblePath gives its position at any time, so every client draws it in
-- the same place. Bubbles expire after BubblePath.lifetime. Catching is
-- part 2.
--
-- Generators: Workspace Models tagged Config.Bubbles.Generator.Tag (see the
-- model contract there). Each is bound to the arena whose GeneratorSpawnPoint
-- (MapService) is nearest, one generator per arena. An arena with a point but
-- no generator gets a placeholder on the point. Each generator gets a
-- GeneratorId attribute clients use to find it, and the arena's RidgeId.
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

local Availability = require(ReplicatedStorage.Shared.Math.Availability)
local BubblePath = require(ReplicatedStorage.Shared.Math.BubblePath)
local BubbleRoll = require(ReplicatedStorage.Shared.Math.BubbleRoll)
local BubbleSpec = require(ReplicatedStorage.Shared.Math.BubbleSpec)
local BubbleWaves = require(ReplicatedStorage.Shared.Math.BubbleWaves)
local Config = require(ReplicatedStorage.Shared.Config)
local HitScan = require(ReplicatedStorage.Shared.Math.HitScan)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local CapsuleService = require(ServerScriptService.Server.Services.CapsuleService)
local DataService = require(ServerScriptService.Server.Services.DataService)
local EventModifiers = require(ReplicatedStorage.Shared.Math.EventModifiers)
local DebugService = require(ServerScriptService.Server.Services.DebugService)
local LuckService = require(ServerScriptService.Server.Services.LuckService)
local MapService = require(ServerScriptService.Server.Services.MapService)
local Moments = require(ServerScriptService.Server.Services.Moments)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)
local PlaceholderGenerator = require(ServerScriptService.Server.World.PlaceholderGenerator)

type WaveIncomingPayload = Types.WaveIncomingPayload
type BubbleSpawnedPayload = Types.BubbleSpawnedPayload

type Generator = {
	id: number,
	ridgeId: number, -- the arena it serves; one generator per arena
	model: Model,
	nozzle: Attachment,
}

type LiveBubble = {
	payload: BubbleSpawnedPayload,
	expiresAt: number,
	launch: BubblePath.Launch,
	radius: number,
	rarity: string?, -- decided at spawn (aura or debug); never sent
}

type Wave = {
	generator: Generator,
	payload: WaveIncomingPayload,
	fired: number, -- bubbles of this wave handled so far (spawned or skipped)
	committed: boolean, -- there was room at the windup, so this wave fires
}

local BUBBLES = Config.Bubbles
local LUCK = Config.Boosts
local CONTRACT = BUBBLES.Generator
local WORLD = Config.World
local LIFETIME = BubblePath.lifetime(BUBBLES.Path)

local BubbleService = {}

local rng = Random.new()
local entries: { BubbleRoll.Entry } = {} -- rarities that have creatures out now
local skinIds: { string } = {}

local generators: { Generator } = {}
local generatorByModel: { [Model]: Generator } = {}
local generatorByRidge: { [number]: Generator } = {}
local nextGeneratorId = 0

local live: { LiveBubble } = {}
local waves: { [Generator]: Wave } = {} -- each generator's coming or firing wave
local nextBubbleId = 0

-- Setup ------------------------------------------------------------------------

-- The rarities a bubble can hold today. Limited-time creatures come and go
-- with their dates (6.7b), so this runs again now and then.
local function buildEntries()
	local now = os.time()
	local built: { BubbleRoll.Entry } = {}
	local byRarity: { [string]: { string } } = {}
	for creatureId, def in Config.Creatures do
		if not Availability.isOpen(def, now) then
			continue
		end
		local list = byRarity[def.rarity]
		if list == nil then
			list = {}
			byRarity[def.rarity] = list
		end
		table.insert(list, creatureId)
	end

	for id, def in Config.Rarities do
		local creatures = byRarity[id]
		-- A rarity with no creatures can't fill a bubble, so it never rolls.
		if creatures and def.spawnWeight > 0 then
			table.sort(creatures)
			table.insert(built, {
				id = id :: string,
				order = def.order,
				weight = def.spawnWeight,
				creatures = creatures,
			})
		end
	end
	table.sort(built, function(a, b)
		return a.order < b.order
	end)
	assert(#built > 0, "[BubbleService] no rarity can spawn: check Config.Rarities and Creatures")
	entries = built
end

-- What this moment's bubbles roll from: the running event, then Server Luck
-- times `luck` (LuckService).
local function currentEntries(luck: number): { BubbleRoll.Entry }
	local list = EventModifiers.rarityEntries(entries, EventModifiers.current())
	local luckUntil = ReplicatedStorage:GetAttribute(LUCK.LuckAttribute)
	if typeof(luckUntil) == "number" and luckUntil > Workspace:GetServerTimeNow() then
		luck *= LUCK.LuckMult
	end
	return EventModifiers.withLuck(list, luck)
end

local function buildSkins()
	for id in Config.BubbleSkins do
		table.insert(skinIds, id)
	end
	table.sort(skinIds)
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

-- The arena whose GeneratorSpawnPoint is nearest `position` (flat distance).
local function nearestRidge(position: Vector3): number?
	local best: number? = nil
	local bestDistance = math.huge
	for ridgeId = 1, #WORLD.ArenaBearingsDegrees do
		local point = MapService.getGeneratorPoint(ridgeId)
		if point then
			local offset = point.Position - position
			local distance = Vector3.new(offset.X, 0, offset.Z).Magnitude
			if distance < bestDistance then
				best, bestDistance = ridgeId, distance
			end
		end
	end
	return best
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

	local ridgeId = nearestRidge(model.PrimaryPart.Position)
	if ridgeId == nil then
		warn(`[BubbleService] generator {model:GetFullName()} has no GeneratorSpawnPoint; skipped`)
		return
	end
	if generatorByRidge[ridgeId] then
		warn(
			`[BubbleService] arena {ridgeId} already has a generator; {model:GetFullName()} skipped`
		)
		return
	end

	nextGeneratorId += 1
	local generator: Generator = {
		id = nextGeneratorId,
		ridgeId = ridgeId,
		model = model,
		nozzle = nozzle :: Attachment,
	}
	generatorByRidge[ridgeId] = generator
	model:SetAttribute(CONTRACT.IdAttribute, generator.id)
	model:SetAttribute(WORLD.RidgeIdAttribute, ridgeId)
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
	generatorByRidge[generator.ridgeId] = nil
	waves[generator] = nil
	local index = table.find(generators, generator)
	if index then
		table.remove(generators, index)
	end
end

-- Waves --------------------------------------------------------------------------

local function currentEventId(): string?
	return EventModifiers.current()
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

local function spawnBubble(generator: Generator, spawnTime: number)
	local aurasAlive = 0
	for _, bubble in live do
		if bubble.payload.aura then
			aurasAlive += 1
		end
	end
	local forced: string? = DebugService.takeForcedRarity()
	local entriesNow = currentEntries(LuckService.serverMult())
	local spawn = BubbleRoll.spawn(rng, entriesNow, Config.Pop, skinIds, aurasAlive, forced)
	nextBubbleId += 1
	local origin = generator.nozzle.WorldCFrame
	local payload = BubbleRoll.payload(spawn, nextBubbleId, generator.id, spawnTime, origin)
	table.insert(live, {
		payload = payload,
		expiresAt = spawnTime + LIFETIME,
		launch = BubblePath.launch(origin, spawn.seed, BUBBLES.Path),
		radius = BubbleSpec.flight(spawn.seed).diameter / 2,
		rarity = spawn.rarity,
	})
	Net.fireAll("BubbleSpawned", payload)
end

-- The id of the live bubble nearest `position`, or nil.
local function nearestBubble(position: Vector3): number?
	local now = Workspace:GetServerTimeNow()
	local best: number? = nil
	local bestDistance = math.huge
	for _, bubble in live do
		local age = now - bubble.payload.spawnTime
		local at = BubblePath.positionAt(bubble.launch, BUBBLES.Path, age)
		local distance = (at - position).Magnitude
		if distance < bestDistance then
			best, bestDistance = bubble.payload.id, distance
		end
	end
	return best
end

-- An aura bubble got away: offer a better weapon to those who watched (5.4a).
local function auraEscaped(from: Vector3)
	for _, player in Players:GetPlayers() do
		local character = player.Character
		if
			character
			and (character:GetPivot().Position - from).Magnitude <= Config.Offers.AuraRange
		then
			Moments.report(player, "AuraEscaped")
		end
	end
end

-- Per frame ----------------------------------------------------------------------

local function step()
	local now = Workspace:GetServerTimeNow()

	-- Expire (swap with the last, so no shifting).
	local index = 1
	while index <= #live do
		if now >= live[index].expiresAt then
			if live[index].payload.aura then
				auraEscaped(live[index].payload.origin.Position)
			end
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

-- The first live bubble a ray meets within `range`, as it was at `time`: its
-- id and the distance, or nil.
function BubbleService.raycast(
	origin: Vector3,
	direction: Vector3,
	range: number,
	time: number,
	forgiveness: number,
	padding: number
): (number?, number?)
	local bestId: number? = nil
	local bestDistance: number? = nil
	for _, bubble in live do
		local distance = HitScan.distance(
			origin,
			direction,
			range,
			bubble.launch,
			BUBBLES.Path,
			bubble.radius + padding,
			time - bubble.payload.spawnTime,
			forgiveness
		)
		if distance and (bestDistance == nil or distance < bestDistance) then
			bestId, bestDistance = bubble.payload.id, distance
		end
	end
	return bestId, bestDistance
end

-- Pops a live bubble for `player`, rolls what was inside and drops it as a
-- capsule. Nil if the bubble is gone, the player's data isn't loaded or their
-- capsule bag is full. Callers check the hit first.
function BubbleService.pop(player: Player, bubbleId: number): BubbleRoll.Pop?
	local data = DataService.getData(player)
	if data == nil then
		return nil
	end
	-- Capsules go in the bag at the base; creatures only need room at hatching.
	if #data.capsules >= Config.Hatch.MaxCapsules then
		CapsuleService.warnFull(player)
		return nil
	end
	for index, bubble in live do
		if bubble.payload.id ~= bubbleId then
			continue
		end
		local lucky = LuckService.isLucky(player)
		local result = BubbleRoll.pop(
			rng,
			currentEntries(LuckService.playerMult(player)),
			Config.Pop,
			EventModifiers.mutations(Config.Mutations, currentEventId()),
			bubble.rarity,
			if lucky then Config.Pop.PityPops - 1 else data.pity
		)
		live[index] = live[#live]
		live[#live] = nil
		DataService.recordPop(player, result.pity)
		QuestEvents.report(player, "Pop", 1, result.rarity)
		Net.fireAll("BubblePopped", { id = bubbleId })
		local age = Workspace:GetServerTimeNow() - bubble.payload.spawnTime
		local position = BubblePath.positionAt(bubble.launch, BUBBLES.Path, age)
		LuckService.popped(player, position, lucky)
		CapsuleService.spawn(player, result, position, bubble.payload.origin.Position)
		return result
	end
	return nil
end

local function popNearest(player: Player)
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if root == nil or not root:IsA("BasePart") then
		return
	end
	local id = nearestBubble(root.Position)
	local result = if id then BubbleService.pop(player, id) else nil
	if result then
		local mutation = result.mutation or "none"
		print(
			`[BubbleService] {player.Name} popped: {result.rarity} {result.creatureId}, mutation {mutation}, pity {result.pity}`
		)
	else
		print(`[BubbleService] {player.Name}: no bubble to pop`)
	end
end

-- Lifecycle ----------------------------------------------------------------------

function BubbleService.init()
	BubblePath.validate(BUBBLES.Path)
	buildEntries()
	buildSkins()
	shareCreatureModels()
end

function BubbleService.start()
	CollectionService:GetInstanceAddedSignal(CONTRACT.Tag):Connect(addGenerator)
	CollectionService:GetInstanceRemovedSignal(CONTRACT.Tag):Connect(removeGenerator)
	for _, instance in CollectionService:GetTagged(CONTRACT.Tag) do
		addGenerator(instance)
	end
	-- An arena with a spawn point but no generator gets a placeholder on it.
	for ridgeId = 1, #WORLD.ArenaBearingsDegrees do
		local point = MapService.getGeneratorPoint(ridgeId)
		if point and generatorByRidge[ridgeId] == nil then
			local ground = point.Position - Vector3.yAxis * WORLD.GeneratorPointHeight
			PlaceholderGenerator.build(Workspace, ground) -- picked up by the added signal
		end
	end
	if #generators == 0 then
		warn("[BubbleService] no generators: check the GeneratorSpawnPoint markers")
	end

	Players.PlayerAdded:Connect(sendSnapshot)
	DebugService.PopRequested:Connect(popNearest)
	RunService.Heartbeat:Connect(step)
	while true do
		task.wait(BUBBLES.PoolRefreshSeconds)
		buildEntries()
	end
end

return BubbleService
