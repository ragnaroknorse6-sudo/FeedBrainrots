--!strict
-- Bubble Catch, part 1 (server). Cannons in the plaza take turns firing a
-- bubble every Config.Bubbles.SpawnInterval seconds. Each bubble holds a
-- creature: a rarity rolled with Config.Rarities spawnWeight, then one of
-- that rarity's creatures. A bubble arcs out, drifts and bobs, and is
-- removed when its lifetime ends. At most Config.Bubbles.MaxLive are out at
-- once; a shot is skipped while the cap is reached. Catching comes later.
--
-- Path: BubblePath (pure). A bubble is fully described by its spawn time,
-- seed and cannon; the server keeps those and moves the anchored spheres
-- along the path every Heartbeat with one BulkMoveTo call. Times are
-- Workspace:GetServerTimeNow(), the clock clients can read too. Each bubble
-- model carries SpawnTime, Seed and Cannon attributes, plus BubbleId,
-- CreatureId and Rarity.
--
-- Cannons: Workspace parts tagged Config.Bubbles.CannonTag (muzzle = part
-- position, aim = LookVector). With none, placeholder cannons are built in
-- a ring around the plaza centre.
--
-- Look: a plain sphere with a rarity-coloured block inside (placeholders).
-- DebugService's ForceRarity sets the next bubble's rarity.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local BubblePath = require(ReplicatedStorage.Shared.Math.BubblePath)
local Config = require(ReplicatedStorage.Shared.Config)
local Types = require(ReplicatedStorage.Shared.Types)
local DebugService = require(ServerScriptService.Server.Services.DebugService)

type RarityId = Types.RarityId
type Launch = BubblePath.Launch

type Bubble = {
	model: Model,
	root: BasePart,
	launch: Launch,
	spawnTime: number,
	expiresAt: number,
}

type RarityEntry = {
	id: RarityId,
	weight: number,
	creatures: { string }, -- creature ids, sorted
}

local BUBBLES = Config.Bubbles
local PATH = BUBBLES.Path
local MAX_SEED = 2 ^ 31 - 1

local BubbleService = {}

local rng = Random.new()
local cannons: { CFrame } = {}
local nextCannon = 1
local rarities: { RarityEntry } = {}
local rarityById: { [RarityId]: RarityEntry } = {}
local totalWeight = 0

local live: { Bubble } = {}
local nextBubbleId = 0
local nextSpawnAt = 0
local bubblesFolder: Folder

-- Reused every frame for BulkMoveTo, so the step allocates no tables.
local moveParts: { BasePart } = {}
local moveCFrames: { CFrame } = {}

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

local function findCannons()
	for _, instance in CollectionService:GetTagged(BUBBLES.CannonTag) do
		if instance:IsA("BasePart") and instance:IsDescendantOf(Workspace) then
			table.insert(cannons, instance.CFrame)
		end
	end
	if #cannons > 0 then
		return
	end

	-- Placeholder cannons: a ring around the plaza centre, aiming outward.
	local folder = Instance.new("Folder")
	folder.Name = "BubbleCannons"
	local center = BUBBLES.CannonRingCenter
	for index = 1, BUBBLES.CannonCount do
		local angle = math.rad(BUBBLES.CannonAngleOffsetDegrees)
			+ (index - 1) / BUBBLES.CannonCount * 2 * math.pi
		local outward = Vector3.new(math.cos(angle), 0, math.sin(angle))
		local muzzle = center + outward * BUBBLES.CannonRingRadius
		local cframe = CFrame.lookAt(muzzle, muzzle + outward)

		local part = Instance.new("Part")
		part.Name = `Cannon{index}`
		part.Size = BUBBLES.CannonSize
		part.CFrame = cframe
		part.Color = BUBBLES.CannonColor
		part.Material = Enum.Material.SmoothPlastic
		part.Anchored = true
		part.CanCollide = false
		part.CanTouch = false
		part.Parent = folder
		table.insert(cannons, cframe)
	end
	folder.Parent = Workspace
end

-- Spawning ---------------------------------------------------------------------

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

local function buildModel(
	id: number,
	creatureId: string,
	rarityId: RarityId,
	cframe: CFrame
): (Model, BasePart)
	local model = Instance.new("Model")
	model.Name = `Bubble_{id}`

	local sphere = Instance.new("Part")
	sphere.Name = "Bubble"
	sphere.Shape = Enum.PartType.Ball
	sphere.Size = Vector3.one * BUBBLES.BubbleDiameter
	sphere.CFrame = cframe
	sphere.Color = BUBBLES.BubbleColor
	sphere.Transparency = BUBBLES.BubbleTransparency
	sphere.Material = Enum.Material.SmoothPlastic
	sphere.Anchored = true
	sphere.CanCollide = false
	sphere.CanTouch = false
	sphere.CastShadow = false
	sphere.Parent = model

	local creature = Instance.new("Part")
	creature.Name = "Creature"
	creature.Size = BUBBLES.PlaceholderCreatureSize
	creature.CFrame = cframe
	creature.Color = Config.Rarities[rarityId].color
	creature.Material = Enum.Material.SmoothPlastic
	creature.Anchored = false
	creature.Massless = true
	creature.CanCollide = false
	creature.CanTouch = false
	creature.CanQuery = false
	creature.Parent = model

	local weld = Instance.new("WeldConstraint")
	weld.Part0 = sphere
	weld.Part1 = creature
	weld.Parent = sphere

	model.PrimaryPart = sphere
	model:SetAttribute("BubbleId", id)
	model:SetAttribute("CreatureId", creatureId)
	model:SetAttribute("Rarity", rarityId)
	return model, sphere
end

local function spawnBubble(now: number)
	local cannonIndex = nextCannon
	nextCannon = nextCannon % #cannons + 1
	local cannon = cannons[cannonIndex]

	local rarity = rollRarity()
	local creatureId = rarity.creatures[rng:NextInteger(1, #rarity.creatures)]
	local seed = rng:NextInteger(1, MAX_SEED)
	local launch = BubblePath.launch(seed, cannon, PATH)

	nextBubbleId += 1
	local model, root = buildModel(nextBubbleId, creatureId, rarity.id, CFrame.new(launch.origin))
	model:SetAttribute("SpawnTime", now)
	model:SetAttribute("Seed", seed)
	model:SetAttribute("Cannon", cannonIndex)
	model.Parent = bubblesFolder

	table.insert(live, {
		model = model,
		root = root,
		launch = launch,
		spawnTime = now,
		expiresAt = now + BubblePath.lifetime(PATH),
	})
end

-- Per frame ----------------------------------------------------------------------

local function step()
	local now = Workspace:GetServerTimeNow()

	-- Remove expired bubbles (swap with the last, so no shifting).
	local index = 1
	while index <= #live do
		local bubble = live[index]
		if now >= bubble.expiresAt then
			bubble.model:Destroy()
			live[index] = live[#live]
			live[#live] = nil
		else
			index += 1
		end
	end

	if now >= nextSpawnAt then
		-- Schedule from now, not from the missed time, so a stall never
		-- fires a burst of shots to catch up.
		nextSpawnAt = now + BUBBLES.SpawnInterval
		if #live < BUBBLES.MaxLive then
			spawnBubble(now)
		end
	end

	table.clear(moveParts)
	table.clear(moveCFrames)
	for i, bubble in live do
		moveParts[i] = bubble.root
		moveCFrames[i] =
			CFrame.new(BubblePath.positionAt(bubble.launch, PATH, now - bubble.spawnTime))
	end
	if #moveParts > 0 then
		Workspace:BulkMoveTo(moveParts, moveCFrames, Enum.BulkMoveMode.FireCFrameChanged)
	end
end

-- API ------------------------------------------------------------------------------

-- How many bubbles are out right now.
function BubbleService.getLiveCount(): number
	return #live
end

-- Lifecycle -----------------------------------------------------------------------

function BubbleService.init()
	BubblePath.validate(PATH)
	assert(BUBBLES.SpawnInterval > 0, "[BubbleService] SpawnInterval must be > 0")
	buildRarityTable()

	bubblesFolder = Instance.new("Folder")
	bubblesFolder.Name = "Bubbles"
	bubblesFolder.Parent = Workspace
end

function BubbleService.start()
	findCannons()
	assert(#cannons > 0, "[BubbleService] no cannons")
	RunService.Heartbeat:Connect(step)
end

return BubbleService
