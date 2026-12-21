--!strict
-- Feeding (step 2.6d). The client sends only an aim (ThrowFood); the server
-- owns the food: it checks the player holds that food, flies it along an
-- arc, and tests it against the thrower's OWN creatures only (so "owned by
-- the thrower" holds by construction). A hit adds growth XP to the creature's
-- saved record (2x for its favourite food, scaled by its rarity), stamps the
-- model so every client plays the Eat clip, and destroys the food. Levels,
-- scale and mutations are later steps (2.7, 2.11a): this only adds XP.
-- Food comes from giveFood, called by the stand (2.6e) and the shop.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureRoam = require(ReplicatedStorage.Shared.CreatureRoam)
local FeedMath = require(ReplicatedStorage.Shared.Math.Feed)
local Net = require(ReplicatedStorage.Shared.Net)
local RoamPath = require(ReplicatedStorage.Shared.Math.RoamPath)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)

local FEED = Config.Feed
local ROAM = Config.Plot.Roam
local CREATURE_BODY_HEIGHT = 2 -- studs above the ground point, for hit tests

type Flight = {
	owner: Player,
	foodId: Types.FoodId,
	origin: Vector3,
	velocity: Vector3,
	age: number,
	last: Vector3, -- position at the previous step
}

local FeedService = {}

local held: { [Player]: { [string]: number } } = {}
local flights: { Flight } = {}
local flightCount: { [Player]: number } = {}
local accumulator = 0

-- Food in hand ------------------------------------------------------------------

-- Gives `count` of a food, up to Config.Feed.MaxHeld. Returns how many were
-- actually added. Server-side callers only (the food stand, the shop).
function FeedService.giveFood(player: Player, foodId: Types.FoodId, count: number): number
	local bag = held[player]
	if bag == nil or Config.Foods[foodId] == nil or count ~= count or count < 1 then
		return 0
	end
	local have = bag[foodId] or 0
	local added = math.min(math.floor(count), FEED.MaxHeld - have)
	if added <= 0 then
		return 0
	end
	bag[foodId] = have + added
	return added
end

function FeedService.getHeld(player: Player, foodId: Types.FoodId): number
	local bag = held[player]
	return if bag then bag[foodId] or 0 else 0
end

-- Hitting ----------------------------------------------------------------------

-- Where a base creature is right now, from its roam seed (clients walk it from
-- the same numbers), or nil.
local function creaturePosition(model: Model): Vector3?
	local seed = model:GetAttribute(ROAM.SeedAttribute)
	local origin = model:GetAttribute(ROAM.OriginAttribute)
	if typeof(seed) ~= "number" or typeof(origin) ~= "CFrame" then
		return nil
	end
	local x, z = RoamPath.sample(CreatureRoam.params, seed, Workspace:GetServerTimeNow())
	return (origin * CFrame.new(x, CREATURE_BODY_HEIGHT, z)).Position
end

local function applyFeed(
	owner: Player,
	record: Types.CreatureRecord,
	model: Model,
	foodId: Types.FoodId
)
	local food = Config.Foods[foodId]
	local def = Config.Creatures[record.id]
	local rarity = if def then Config.Rarities[def.rarity] else nil
	if food == nil or def == nil or rarity == nil then
		return
	end
	local xp =
		FeedMath.xpFor(food.xp, rarity.feedXpMult, def.favouriteFood == foodId, FEED.FavouriteMult)
	local total = DataService.addCreatureXp(owner, record.uid, xp)
	if total == nil then
		return
	end
	model:SetAttribute("Xp", total)
	model:SetAttribute(FEED.EatAttribute, Workspace:GetServerTimeNow())
	Net.fire(owner, "Fx", { kind = FEED.EatEffect, uid = record.uid, foodId = foodId, xp = xp })
end

-- The thrower's creature this segment hits, if any.
local function findHit(flight: Flight, from: Vector3, to: Vector3): (Types.CreatureRecord?, Model?)
	local data = DataService.getData(flight.owner)
	if data == nil then
		return nil, nil
	end
	for _, record in data.creatures do
		local model = PlotService.getCreatureModel(flight.owner, record.uid)
		local position = if model and not PlotService.isLocked(record.uid)
			then creaturePosition(model)
			else nil
		if model and position and FeedMath.segmentHits(from, to, position, FEED.HitRadius) then
			return record, model
		end
	end
	return nil, nil
end

local function removeFlight(index: number)
	local flight = flights[index]
	flightCount[flight.owner] = math.max(0, (flightCount[flight.owner] or 1) - 1)
	flights[index] = flights[#flights]
	flights[#flights] = nil
end

local function step(dt: number)
	local index = #flights
	while index >= 1 do
		local flight = flights[index]
		flight.age += dt
		local nextPos = FeedMath.position(flight.origin, flight.velocity, FEED.Gravity, flight.age)
		local record, model = findHit(flight, flight.last, nextPos)
		if record and model then
			applyFeed(flight.owner, record, model, flight.foodId)
			removeFlight(index)
		elseif flight.age >= FEED.MaxFlightSeconds or flight.owner.Parent ~= Players then
			removeFlight(index)
		else
			flight.last = nextPos
		end
		index -= 1
	end
end

-- The throw ---------------------------------------------------------------------

local function rootOf(player: Player): BasePart?
	local character = player.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if humanoid and humanoid.Health > 0 and root and root:IsA("BasePart") then
		return root
	end
	return nil
end

local function isFinite(value: number): boolean
	return value == value and math.abs(value) < math.huge
end

local function isIntent(payload: unknown): boolean
	if typeof(payload) ~= "table" then
		return false
	end
	local intent = payload :: { [string]: unknown }
	local direction = intent.direction
	if
		typeof(intent.foodId) ~= "string"
		or Config.Foods[intent.foodId :: any] == nil
		or typeof(direction) ~= "Vector3"
	then
		return false
	end
	local aim = direction :: Vector3
	return isFinite(aim.X) and isFinite(aim.Y) and isFinite(aim.Z) and aim.Magnitude > 0
end

local function onThrow(player: Player, payload: any)
	local foodId: Types.FoodId = payload.foodId
	local bag = held[player]
	local root = rootOf(player)
	if bag == nil or root == nil or (bag[foodId] or 0) < 1 then
		return
	end
	if (flightCount[player] or 0) >= FEED.MaxInFlight then
		return
	end
	bag[foodId] -= 1
	flightCount[player] = (flightCount[player] or 0) + 1
	local origin = root.Position + FEED.HandOffset
	table.insert(flights, {
		owner = player,
		foodId = foodId,
		origin = origin,
		velocity = (payload.direction :: Vector3).Unit * FEED.ThrowSpeed,
		age = 0,
		last = origin,
	})
end

-- Lifecycle --------------------------------------------------------------------

local function onPlayerRemoving(player: Player)
	held[player] = nil
	flightCount[player] = nil
	for index = #flights, 1, -1 do
		if flights[index].owner == player then
			flights[index] = flights[#flights]
			flights[#flights] = nil
		end
	end
end

function FeedService.init()
	Players.PlayerAdded:Connect(function(player: Player)
		held[player] = {}
	end)
	for _, player in Players:GetPlayers() do
		held[player] = {}
	end
	Players.PlayerRemoving:Connect(onPlayerRemoving)
	Net.on("ThrowFood", {
		rate = FEED.Rate,
		burst = FEED.Burst,
		validate = isIntent,
	}, onThrow)
end

function FeedService.start()
	RunService.Heartbeat:Connect(function(dt: number)
		if #flights == 0 then
			accumulator = 0
			return
		end
		accumulator += dt
		while accumulator >= FEED.StepSeconds do
			accumulator -= FEED.StepSeconds
			step(FEED.StepSeconds)
		end
	end)
end

return FeedService
