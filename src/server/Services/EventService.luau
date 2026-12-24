--!strict
-- Server events (steps 3.4a, 3.4b, 3.4e). Every Config.Events.Interval seconds
-- one event is picked by weight and runs for Duration. The running event and
-- the times are ReplicatedStorage attributes (EventId, EventEndsAt,
-- NextEventAt) that every client reads. Effects are only multipliers, read
-- through Shared.Math.EventModifiers by Bubble and Speed code; Taco Rain's
-- falling tacos are made here. The game owner (and Config admins) can force or
-- end an event live with AdminCommand; Studio's debug panel calls force().

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local FoodModels = require(ReplicatedStorage.Shared.FoodModels)
local Net = require(ReplicatedStorage.Shared.Net)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Types = require(ReplicatedStorage.Shared.Types)
local FeedService = require(ServerScriptService.Server.Services.FeedService)

local EVENTS = Config.Events
local RAIN = EVENTS.TacoRain

type Taco = { part: BasePart, expiresAt: number }

local EventService = {}

-- Fire with the event id when an event starts and ends (BossService, 3.5).
EventService.Started = Signal.new() :: Signal.Signal<string>
EventService.Ended = Signal.new() :: Signal.Signal<string>

local rng = Random.new()
local currentId: string? = nil
local endsAt = 0 -- server time
local nextAt = 0 -- server time
local tacos: { Taco } = {}
local nextDrop: { [Player]: number } = {}
local tacoFolder: Folder

local function now(): number
	return Workspace:GetServerTimeNow()
end

local function publish()
	ReplicatedStorage:SetAttribute(EVENTS.IdAttribute, currentId)
	ReplicatedStorage:SetAttribute(EVENTS.EndsAtAttribute, if currentId then endsAt else nil)
	ReplicatedStorage:SetAttribute(EVENTS.NextAtAttribute, nextAt)
end

local function pick(): string?
	local total = 0
	for _, def in EVENTS.Events do
		total += def.weight
	end
	if total <= 0 then
		return nil
	end
	local roll = rng:NextNumber() * total
	-- Sorted ids so the same roll always picks the same event.
	local ids = {}
	for id in EVENTS.Events do
		table.insert(ids, id)
	end
	table.sort(ids)
	for _, id in ids do
		roll -= EVENTS.Events[id].weight
		if roll <= 0 and EVENTS.Events[id].weight > 0 then
			return id
		end
	end
	return ids[#ids]
end

local function clearTacos()
	for _, taco in tacos do
		taco.part:Destroy()
	end
	table.clear(tacos)
	table.clear(nextDrop)
end

function EventService.stop()
	local id = currentId
	if id == nil then
		return
	end
	currentId = nil
	clearTacos()
	publish()
	EventService.Ended:Fire(id)
end

-- Starts `id` now (ending any running event). The next scheduled event is
-- counted from this start, unless this one is an extra.
function EventService.force(id: string): boolean
	local def = EVENTS.Events[id]
	if def == nil then
		return false
	end
	EventService.stop()
	local t = now()
	currentId = id
	endsAt = t + (def.duration or EVENTS.Duration)
	nextAt = if def.extra then math.max(nextAt, endsAt) else t + EVENTS.Interval
	publish()
	if not def.extra then -- whoever starts an extra says so
		Net.fireAll("Toast", { text = `{def.displayName} has started!` })
	end
	EventService.Started:Fire(id)
	return true
end

function EventService.current(): string?
	return currentId
end

-- Taco Rain ------------------------------------------------------------------------

local function rootOf(player: Player): BasePart?
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	return if root and root:IsA("BasePart") then root else nil
end

local function dropTaco(near: Vector3)
	local angle = rng:NextNumber() * math.pi * 2
	local distance = math.sqrt(rng:NextNumber()) * RAIN.Radius
	local part = FoodModels.make(RAIN.FoodId, RAIN.Scale)
	part.Name = "RainTaco"
	part.CanCollide = true -- lands; picked up by the server's distance check
	part.Position = near
		+ Vector3.new(math.cos(angle) * distance, RAIN.DropHeight, math.sin(angle) * distance)
	part.Parent = tacoFolder
	table.insert(tacos, { part = part, expiresAt = os.clock() + RAIN.LifeSeconds })
end

local function rainTick()
	local clock = os.clock()
	for _, player in Players:GetPlayers() do
		local root = rootOf(player)
		if root and #tacos < RAIN.MaxLive and clock >= (nextDrop[player] or 0) then
			nextDrop[player] = clock + RAIN.PerPlayerEvery
			dropTaco(root.Position)
		end
	end
	for index = #tacos, 1, -1 do
		local taco = tacos[index]
		local taken = false
		if taco.part.Parent ~= nil and clock < taco.expiresAt then
			for _, player in Players:GetPlayers() do
				local root = rootOf(player)
				if root and (root.Position - taco.part.Position).Magnitude <= RAIN.PickupRange then
					FeedService.giveFood(player, RAIN.FoodId :: Types.FoodId, 1)
					taken = true
					break
				end
			end
		else
			taken = true
		end
		if taken then
			taco.part:Destroy()
			tacos[index] = tacos[#tacos]
			tacos[#tacos] = nil
		end
	end
end

-- Lifecycle ------------------------------------------------------------------------

function EventService.init()
	tacoFolder = Instance.new("Folder")
	tacoFolder.Name = "TacoRain"
	tacoFolder.Parent = Workspace
	Players.PlayerRemoving:Connect(function(player: Player)
		nextDrop[player] = nil
	end)
end

function EventService.start()
	nextAt = now() + EVENTS.FirstDelay
	publish()
	while true do
		task.wait(RAIN.CheckSeconds)
		local t = now()
		if currentId and t >= endsAt then
			EventService.stop()
		end
		if currentId == nil and t >= nextAt then
			local id = pick()
			if id then
				EventService.force(id)
			else
				nextAt = t + EVENTS.Interval
				publish()
			end
		end
		local def = if currentId then EVENTS.Events[currentId] else nil
		if def and def.tacoRain then
			rainTick()
		end
	end
end

return EventService
