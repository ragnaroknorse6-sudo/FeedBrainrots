--!strict
-- Mystery capsules (step C4). A popped bubble's contents are rolled at the pop
-- and kept here; clients get only the capsule's fall and its aura style. The
-- popper (or whoever dropped it) has first claim; then anyone can pick it up
-- by touching it. Carrying is CarryService's job. Delivered to the carrier's
-- own collect pad, the creature goes to their base or stash and only then are
-- they told what it is. A player with a cart (Config.Cart) keeps picking up
-- until it is full; the whole load is one carried item.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Capsule = require(ReplicatedStorage.Shared.Math.Capsule)
local Cart = require(ReplicatedStorage.Shared.Math.Cart)
local Config = require(ReplicatedStorage.Shared.Config)
local Inventory = require(ReplicatedStorage.Shared.Math.Inventory)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local CarryService = require(ServerScriptService.Server.Services.CarryService)
local DataService = require(ServerScriptService.Server.Services.DataService)
local HatchService = require(ServerScriptService.Server.Services.HatchService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)

local CAPSULE = Config.Capsule
local CART = Config.Cart
local TRACK = Config.Upgrades.Cart
local KNOCK = Config.Defence.Knock
local CAPSULE_KIND = "Capsule" -- Config.Carry.Attribute value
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
	loser: Player?, -- it was knocked from; must wait until loserUntil
	loserUntil: number,
}

type Held = { contents: Contents, aura: string? }

-- What a player pushes in their cart. The tier is fixed when the load starts.
type Load = {
	character: Model,
	root: BasePart,
	tier: number,
	held: { Held },
}

local CapsuleService = {}

local live: { [number]: Live } = {}
local loads: { [Player]: Load } = {}
local nextId = 0
local elapsed = 0
local knocking: Player? = nil -- whose capsules are being knocked loose right now
local warnedAt: { [Player]: number } = {}

-- Tells a player their base and stash are full, but not too often.
function CapsuleService.warnFull(player: Player)
	local now = os.clock()
	if now - (warnedAt[player] or -math.huge) >= Config.Collection.FullWarningSeconds then
		warnedAt[player] = now
		Net.fire(player, "Toast", { text = "Capsule bag full! Open some at an incubator." })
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
		claimUntil = if knocking then now else now + CAPSULE.ClaimSeconds,
		expiresAt = now + CAPSULE.DespawnSeconds,
		aura = (Config.Pop.AuraStyles :: { [string]: string })[contents.rarity],
	}
	live[nextId] = {
		payload = payload,
		contents = contents,
		ground = ground,
		loser = knocking,
		loserUntil = now + KNOCK.VictimWaitSeconds,
	}
	Net.fireAll("CapsuleSpawned", payload)
end

-- Delivered capsules are not opened: they go in the player's bag at the base
-- (HatchService), and are opened and hatched there.
local function deliver(player: Player, contents: Contents): boolean
	local added = HatchService.addCapsule(player, contents)
	if added then
		QuestEvents.report(player, "Deliver", 1)
	end
	return added
end

local function carryItem(contents: Contents, aura: string?): CarryService.Item
	return {
		kind = CAPSULE_KIND,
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

-- Shows clients how full the cart is, and each capsule's aura.
local function publish(load: Load)
	local auras: { string } = {}
	for _, held in load.held do
		table.insert(auras, held.aura or "")
	end
	load.character:SetAttribute(CART.LoadAttribute, Cart.encode(load.tier, auras))
end

local function endLoad(player: Player)
	local load = loads[player]
	if load then
		loads[player] = nil
		load.character:SetAttribute(CART.LoadAttribute, nil)
	end
end

-- Puts as much of the load as fits in the bag. True once the cart is empty.
local function deliverLoad(player: Player, load: Load): boolean
	local count = 0
	while load.held[1] and HatchService.addCapsule(player, load.held[1].contents, true) do
		table.remove(load.held, 1)
		count += 1
	end
	if count > 0 then
		QuestEvents.report(player, "Deliver", count)
		Net.fire(player, "Toast", { text = string.format(CART.DeliveredText, count) })
	end
	if #load.held == 0 then
		endLoad(player)
		return true
	end
	if count > 0 then
		publish(load)
	end
	return false
end

-- Every capsule back on the ground around `ground`, each with a fresh claim.
local function spill(player: Player, list: { Held }, ground: Vector3)
	for index, held in list do
		local offset = Cart.spill(index, CART.SpillPerRing, CART.SpillFirst, CART.SpillStep)
		local above = ground + offset + Vector3.yAxis * CART.SpillProbeUp
		local spot = CarryService.groundUnder(above, CART.SpillProbeDown) or ground
		local landing = spot + Vector3.yAxis * CAPSULE.HoverHeight
		add(held.contents, player.UserId, landing, landing, spot)
	end
end

local function spillLoad(player: Player, load: Load, ground: Vector3)
	endLoad(player)
	spill(player, load.held, ground)
end

-- Knocks the player's capsule out of their arms, or some out of their cart,
-- for anyone to take. False if they carry none.
function CapsuleService.knock(player: Player): boolean
	local character = player.Character
	local kind = if character then character:GetAttribute(Config.Carry.Attribute) else nil
	local load = loads[player]
	if kind ~= CAPSULE_KIND and load == nil then
		return false
	end
	knocking = player
	local fallen = if load then Cart.knocked(#load.held, KNOCK.CartSpillShare) else 0
	local ground = if load
		then CarryService.groundUnder(load.root.Position, KNOCK.SpillProbe)
		else nil
	if load and ground and fallen < #load.held then
		local list: { Held } = {}
		for _ = 1, fallen do
			table.insert(list, table.remove(load.held) :: Held)
		end
		publish(load)
		spill(player, list, ground)
	else
		CarryService.forceDrop(player)
	end
	knocking = nil
	return true
end

local function cartItem(player: Player, load: Load): CarryService.Item
	return {
		kind = CART.CarryKind,
		aura = nil,
		deliver = function(carrier: Player)
			return deliverLoad(carrier, load)
		end,
		drop = function(carrier: Player, ground: Vector3)
			spillLoad(carrier, load, ground)
		end,
		lost = function()
			loads[player] = nil
		end,
	}
end

-- The player takes a capsule: into their cart, or in their arms without one.
local function take(player: Player, root: BasePart, capsule: Live): boolean
	local held = { contents = capsule.contents, aura = capsule.payload.aura }
	local load = loads[player]
	if load then
		table.insert(load.held, held)
		publish(load)
		if #load.held >= TRACK.counts[load.tier] then
			Net.fire(player, "Toast", { text = CART.FullText })
		end
		return true
	end

	local tier = Inventory.trackTier(TRACK.itemPrefix, #TRACK.counts, function(id: string): boolean
		return DataService.owns(player, id)
	end)
	HatchService.unequip(player) -- hands are needed to carry
	if tier == 1 then
		if not CarryService.give(player, carryItem(held.contents, held.aura), capsule.ground) then
			return false
		end
		Net.fire(player, "Toast", { text = "Take the capsule to your collect pad!" })
		return true
	end
	local started: Load = {
		character = player.Character :: Model,
		root = root,
		tier = tier,
		held = { held },
	}
	if not CarryService.give(player, cartItem(player, started), capsule.ground) then
		return false
	end
	loads[player] = started
	publish(started)
	Net.fire(player, "Toast", { text = CART.LoadedText })
	return true
end

-- The root and reach of a player who has room for a capsule, or nil.
local function picker(player: Player): (BasePart?, number)
	local load = loads[player]
	if load == nil then
		return CarryService.freeRoot(player), CAPSULE.PickupRadius
	end
	if #load.held < TRACK.counts[load.tier] then
		return load.root, CART.PickupRadius
	end
	return nil, 0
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
		if capsule.loser == player and now < capsule.loserUntil then
			continue
		end
		local root, reach = picker(player)
		if root == nil or (root.Position - position).Magnitude > reach then
			continue
		end
		-- Nobody without a base to take it to.
		if PlotService.getPlot(player) == nil or DataService.getData(player) == nil then
			continue
		end
		if take(player, root, capsule) then
			live[id] = nil
			Net.fireAll("CapsuleRemoved", { id = id })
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
