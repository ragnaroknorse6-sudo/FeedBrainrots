--!strict
-- Draws every live bubble (Bubble Catch part 1). The server only sends each
-- bubble's spawn data (BubbleSpawned, via WaveFeed); this controller builds
-- its visual (BubbleVisual) and moves it each frame along BubblePath using
-- the server clock, so every client shows the same bubble in the same place.
-- A bubble is removed when popped (BubblePopped), or fades out at the end of
-- its life. Never sees what is inside.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local BubblePath = require(ReplicatedStorage.Shared.Math.BubblePath)
local Config = require(ReplicatedStorage.Shared.Config)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Types = require(ReplicatedStorage.Shared.Types)
local BubbleVisual = require(script.Parent.Parent.Bubbles.BubbleVisual)
local WaveFeed = require(script.Parent.Parent.Bubbles.WaveFeed)

type BubbleSpawnedPayload = Types.BubbleSpawnedPayload
type BubblePoppedPayload = Types.BubblePoppedPayload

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

-- Fires as a bubble is popped: its id and where it was.
BubbleController.Popped = Signal.new() :: Signal.Signal<number, Vector3>

local entries: { Entry } = {}
local byId: { [number]: Entry } = {}
local folder: Folder

-- Reused every frame for BulkMoveTo, so the step allocates no tables.
local moveParts: { BasePart } = {}
local moveCFrames: { CFrame } = {}

local function onBubbleSpawned(payload: BubbleSpawnedPayload)
	if byId[payload.id] or Config.BubbleSkins[payload.skinId] == nil then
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
		visual = BubbleVisual.new(payload.skinId, payload.seed, payload.aura, folder),
	}
	entry.visual.model.Name = `Bubble_{payload.id}`
	table.insert(entries, entry)
	byId[payload.id] = entry
end

-- Gone at once; PopController draws the pop.
local function onBubblePopped(payload: BubblePoppedPayload)
	local entry = byId[payload.id]
	if entry == nil then
		return
	end
	local age = Workspace:GetServerTimeNow() - entry.spawnTime
	BubbleController.Popped:Fire(entry.id, BubblePath.positionAt(entry.launch, PATH, age))
	BubbleVisual.destroy(entry.visual)
	byId[payload.id] = nil
	local index = table.find(entries, entry)
	if index then
		entries[index] = entries[#entries]
		entries[#entries] = nil
	end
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

-- Appends every live bubble's centre and radius (for aiming).
function BubbleController.collect(centers: { Vector3 }, radii: { number })
	local now = Workspace:GetServerTimeNow()
	for _, entry in entries do
		table.insert(centers, BubblePath.positionAt(entry.launch, PATH, now - entry.spawnTime))
		table.insert(radii, entry.visual.diameter / 2)
	end
end

function BubbleController.init()
	folder = Instance.new("Folder")
	folder.Name = "Bubbles"
	folder.Parent = Workspace
	WaveFeed.BubbleSpawned:Connect(onBubbleSpawned)
	WaveFeed.BubblePopped:Connect(onBubblePopped)
end

function BubbleController.start()
	RunService.PreRender:Connect(step)
end

return BubbleController
