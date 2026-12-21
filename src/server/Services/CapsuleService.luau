--!strict
-- Mystery capsules (step C4). A popped bubble's contents are rolled at the pop
-- and kept here; clients get only the capsule's fall and its aura style. The
-- popper (or whoever dropped it) has first claim; then anyone can pick it up
-- by touching it. Carrying is CarryService's job. Delivered to the carrier's
-- own collect pad, the creature goes to their base or stash and only then are
-- they told what it is.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Capsule = require(ReplicatedStorage.Shared.Math.Capsule)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local CarryService = require(ServerScriptService.Server.Services.CarryService)
local DataService = require(ServerScriptService.Server.Services.DataService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)

local CAPSULE = Config.Capsule
local scatterRng = Random.new()

export type Contents = {
	creatureId: string,
	rarity: string,
	mutation: string?,
}

type Live = {
	payload: Types.CapsuleSpawnedPayload, -- everything clients may know
	contents: Contents,
	ground: Vector3, -- under the landing
}

local CapsuleService = {}

local live: { [number]: Live } = {}
local nextId = 0
local elapsed = 0
local warnedAt: { [Player]: number } = {}

-- Tells a player their base and stash are full, but not too often.
function CapsuleService.warnFull(player: Player)
	local now = os.clock()
	if now - (warnedAt[player] or -math.huge) >= Config.Collection.FullWarningSeconds then
		warnedAt[player] = now
		Net.fire(player, "Toast", { text = "Base and stash full! Sell a creature." })
	end
end

local function add(
	contents: Contents,
	claimerId: number,
	origin: Vector3,
	landing: Vector3,
	ground: Vector3
)
	local now = Workspace:GetServerTimeNow()
	nextId += 1
	local payload: Types.CapsuleSpawnedPayload = {
		id = nextId,
		origin = origin,
		landing = landing,
		spawnTime = now,
		claimerId = claimerId,
		claimUntil = now + CAPSULE.ClaimSeconds,
		expiresAt = now + CAPSULE.DespawnSeconds,
		aura = (Config.Pop.AuraStyles :: { [string]: string })[contents.rarity],
	}
	live[nextId] = { payload = payload, contents = contents, ground = ground }
	Net.fireAll("CapsuleSpawned", payload)
end

local function deliver(player: Player, contents: Contents): boolean
	if not PlotService.hasRoom(player) then
		CapsuleService.warnFull(player)
		return false
	end
	local record, stashed =
		PlotService.receiveCreature(player, contents.creatureId, contents.mutation)
	local data = DataService.getData(player)
	if record == nil or data == nil then
		return false
	end
	Net.fire(player, "PopReveal", {
		creatureId = contents.creatureId,
		rarity = contents.rarity,
		mutation = contents.mutation,
		stashed = stashed,
		stashCount = #data.stash,
	})
	if Config.Collection.AnnounceRarities[contents.rarity] then
		Net.fireAll("Announcement", {
			playerName = player.DisplayName,
			userId = player.UserId,
			creatureId = contents.creatureId,
		})
	end
	return true
end

local function carryItem(contents: Contents, aura: string?): CarryService.Item
	return {
		kind = "Capsule",
		aura = aura,
		deliver = function(player: Player)
			return deliver(player, contents)
		end,
		-- Back on the ground, with a fresh claim for whoever had it.
		drop = function(player: Player, ground: Vector3)
			local landing = ground + Vector3.yAxis * CAPSULE.HoverHeight
			add(contents, player.UserId, landing, landing, ground)
		end,
		lost = function() end,
	}
end

local function onGenerator(part: BasePart): boolean
	local parent: Instance? = part
	while parent do
		if CollectionService:HasTag(parent, Config.Bubbles.Generator.Tag) then
			return true
		end
		parent = parent.Parent
	end
	return false
end

-- Ground under `above` that isn't the top of a generator, or nil.
local function openGround(above: Vector3): (Vector3?, boolean)
	local ground, part = CarryService.groundUnder(above, above.Y - Config.World.CloudSeaHeight)
	if ground and part and onGenerator(part) then
		return nil, true
	end
	return ground, false
end

-- The ground for a capsule popped at `from`: straight down, or drifted towards
-- `anchor` (its generator) over the void, or out from it if it would land on
-- top of the machine.
local function findGround(from: Vector3, anchor: Vector3): Vector3
	local towards = Vector3.new(anchor.X, from.Y, anchor.Z)
	local out = from - towards
	out = if out.Magnitude > 1 then out.Unit else Vector3.xAxis
	for index = 0, CAPSULE.DriftSteps do
		local ground, blocked = openGround(from:Lerp(towards, index / CAPSULE.DriftSteps))
		if blocked then
			for step = 1, CAPSULE.DriftSteps do
				local clear = openGround(towards + out * (step * CAPSULE.ClearStepStuds))
				if clear then
					return clear
				end
			end
		end
		if ground then
			return ground
		end
	end
	return anchor
end

-- Drops a new capsule from a popped bubble at `from`.
function CapsuleService.spawn(popper: Player, contents: Contents, from: Vector3, anchor: Vector3)
	local ground: Vector3? = nil
	for _ = 1, CAPSULE.ScatterTries do
		local angle = scatterRng:NextNumber(0, 2 * math.pi)
		local reach = scatterRng:NextNumber(CAPSULE.ScatterMin, CAPSULE.ScatterMax)
		local found = openGround(from + Vector3.new(math.cos(angle), 0, math.sin(angle)) * reach)
		if found then
			ground = found
			break
		end
	end
	local landed = ground or findGround(from, anchor)
	add(contents, popper.UserId, from, landed + Vector3.yAxis * CAPSULE.HoverHeight, landed)
end

local function tryPickUp(id: number, capsule: Live, now: number)
	local payload = capsule.payload
	local position = Capsule.positionAt(
		payload.origin,
		payload.landing,
		now - payload.spawnTime,
		CAPSULE.FallSpeed
	)
	for _, player in Players:GetPlayers() do
		if not Capsule.canPickUp(now, payload.claimerId, payload.claimUntil, player.UserId) then
			continue
		end
		local root = CarryService.freeRoot(player)
		if root == nil or (root.Position - position).Magnitude > CAPSULE.PickupRadius then
			continue
		end
		-- Nobody without a base to take it to.
		if PlotService.getPlot(player) == nil or DataService.getData(player) == nil then
			continue
		end
		local item = carryItem(capsule.contents, payload.aura)
		if CarryService.give(player, item, capsule.ground) then
			live[id] = nil
			Net.fireAll("CapsuleRemoved", { id = id })
			Net.fire(player, "Toast", { text = "Take the capsule to your collect pad!" })
			return
		end
	end
end

local function step(dt: number)
	elapsed += dt
	if elapsed < CAPSULE.CheckSeconds then
		return
	end
	elapsed = 0
	local now = Workspace:GetServerTimeNow()
	for id, capsule in live do
		if Capsule.expired(now, capsule.payload.expiresAt) then
			live[id] = nil
			Net.fireAll("CapsuleRemoved", { id = id })
		else
			tryPickUp(id, capsule, now)
		end
	end
end

function CapsuleService.init()
	Players.PlayerRemoving:Connect(function(player: Player)
		warnedAt[player] = nil
	end)
end

function CapsuleService.start()
	-- A joining player sees every capsule already out.
	Players.PlayerAdded:Connect(function(player: Player)
		for _, capsule in live do
			Net.fire(player, "CapsuleSpawned", capsule.payload)
		end
	end)
	RunService.Heartbeat:Connect(step)
end

return CapsuleService
