--!strict
-- Draws every live bubble (Bubble Catch part 1). The server only sends each
-- bubble's spawn data (BubbleSpawned, via WaveFeed); this controller builds
-- its visual (BubbleVisual) and moves it each frame along BubblePath using
-- the server clock, so every client shows the same bubble in the same place.
-- A bubble fades out at the end of its life, then is removed. Never sees
-- rarity.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local BubblePath = require(ReplicatedStorage.Shared.Math.BubblePath)
local Config = require(ReplicatedStorage.Shared.Config)
local Types = require(ReplicatedStorage.Shared.Types)
local BubbleVisual = require(script.Parent.Parent.Bubbles.BubbleVisual)
local WaveFeed = require(script.Parent.Parent.Bubbles.WaveFeed)

type BubbleSpawnedPayload = Types.BubbleSpawnedPayload

type Entry = {
	id: number,
	launch: BubblePath.Launch,
	spawnTime: number,
	expiresAt: number,
	visual: BubbleVisual.Visual,
}

local PATH = Config.Bubbles.Path
local LIFETIME = BubblePath.lifetime(PATH)

local BubbleController = {}

local entries: { Entry } = {}
local byId: { [number]: Entry } = {}
local folder: Folder
local creatureModels: Instance? = nil

-- Reused every frame for BulkMoveTo, so the step allocates no tables.
local moveParts: { BasePart } = {}
local moveCFrames: { CFrame } = {}

local function templateFor(creatureId: string): Model?
	local def = Config.Creatures[creatureId]
	local source = creatureModels
	if def == nil or source == nil then
		return nil
	end
	local found = source:FindFirstChild(def.modelName)
	return if found and found:IsA("Model") then found else nil
end

local function onBubbleSpawned(payload: BubbleSpawnedPayload)
	if byId[payload.id] or Config.Creatures[payload.creatureId] == nil then
		return
	end
	local now = Workspace:GetServerTimeNow()
	local expiresAt = payload.spawnTime + LIFETIME
	if now >= expiresAt then
		return
	end
	local entry: Entry = {
		id = payload.id,
		launch = BubblePath.launch(payload.origin, payload.seed, PATH),
		spawnTime = payload.spawnTime,
		expiresAt = expiresAt,
		visual = BubbleVisual.new(
			payload.creatureId,
			payload.seed,
			templateFor(payload.creatureId),
			folder
		),
	}
	entry.visual.model.Name = `Bubble_{payload.id}`
	table.insert(entries, entry)
	byId[payload.id] = entry
end

local function step()
	local now = Workspace:GetServerTimeNow()

	local index = 1
	while index <= #entries do
		local entry = entries[index]
		if now >= entry.expiresAt then
			BubbleVisual.destroy(entry.visual)
			byId[entry.id] = nil
			entries[index] = entries[#entries]
			entries[#entries] = nil
		else
			index += 1
		end
	end

	table.clear(moveParts)
	table.clear(moveCFrames)
	local n = 0
	for _, entry in entries do
		local age = now - entry.spawnTime
		local center = BubblePath.positionAt(entry.launch, PATH, age)
		n = BubbleVisual.write(entry.visual, center, age, moveParts, moveCFrames, n)
		local alpha = BubblePath.fadeAlpha(PATH, age)
		if alpha > 0 then
			BubbleVisual.fade(entry.visual, alpha)
		end
	end
	if n > 0 then
		Workspace:BulkMoveTo(moveParts, moveCFrames, Enum.BulkMoveMode.FireCFrameChanged)
	end
end

-- How many bubbles this client is drawing (for tests).
function BubbleController.getLiveCount(): number
	return #entries
end

function BubbleController.init()
	folder = Instance.new("Folder")
	folder.Name = "Bubbles"
	folder.Parent = Workspace
	-- Usually already here (the server makes it before anyone joins).
	creatureModels = ReplicatedStorage:FindFirstChild(Config.Bubbles.CreatureModelsFolder)
	WaveFeed.BubbleSpawned:Connect(onBubbleSpawned)
end

function BubbleController.start()
	if creatureModels == nil then
		creatureModels = ReplicatedStorage:WaitForChild(Config.Bubbles.CreatureModelsFolder)
	end
	RunService.PreRender:Connect(step)
end

return BubbleController
