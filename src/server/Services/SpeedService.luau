--!strict
-- Speed (steps S1, S2).
--
-- Treadmills (S1): once a second, every player standing on a hub treadmill
-- earns Speed Points: the full rate when they covered ground (the server
-- measures their travel itself), a share of it when standing still. A treadmill
-- needs a minimum speed tier; a player below it earns nothing and is told.
--
-- Speed tiers (S2): Speed Points + Cash buy the next tier (BuySpeedTier);
-- Robux buys any tier through the catalog (Speed Tier items) and jumps there.
-- The server alone sets WalkSpeed: tier plus active boosts, capped, then
-- faster while sprinting (Config.Sprint) and slowed while carrying. A speed
-- check pulls back anyone covering more ground
-- than their speed allows. Flights, dashes and knockbacks get a higher limit;
-- only a fresh spawn and the server's own teleports are not checked.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local EventModifiers = require(ReplicatedStorage.Shared.Math.EventModifiers)
local Inventory = require(ReplicatedStorage.Shared.Math.Inventory)
local SpeedTiers = require(ReplicatedStorage.Shared.Math.SpeedTiers)
local Treadmill = require(ReplicatedStorage.Shared.Math.Treadmill)
local DataService = require(ServerScriptService.Server.Services.DataService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)

local SPEED = Config.Speed
local LADDER = SPEED.Ladder
local CHECK = SPEED.Check
local CARRY = Config.Carry
local SPRINT = Config.Sprint
local STAMINA = SPRINT.Stamina
local FLYING = Config.Drop.FlyingAttribute

local SpeedService = {}

-- Fires when a player was put back for covering too much ground.
SpeedService.MovedTooFar = Signal.new() :: Signal.Signal<Player>

type Def = { name: string, label: string, pointsPerSecond: number, minTier: number }
type Watch = {
	last: Vector3,
	good: Vector3, -- where they last kept to their limit
	excess: number, -- studs covered beyond it, worked off over time
	at: number,
}

local defsByName: { [string]: Def } = {}
local probeParams = RaycastParams.new()
probeParams.FilterType = Enum.RaycastFilterType.Include
local lastPosition: { [Player]: Vector3 } = {}
local lastRefusal: { [Player]: number } = {}
local watches: { [Player]: Watch } = {}
local unwatchedUntil: { [Player]: number } = {} -- after a spawn or a server teleport
local burstUntil: { [Player]: number } = {}
local restedAt: { [Player]: number } = {} -- stamina refills from this time
-- The faster speed a player had just before slowing: their client hears of the
-- change late, so the speed check still allows it for a moment.
local slowing: { [Player]: { speed: number, ends: number } } = {}
local flightUntil: { [Player]: number } = {}

-- Treadmills -------------------------------------------------------------------

-- Collects the treadmill props once. They are part of the place, so this
-- runs after the world exists.
local function findTreadmills()
	local found: { Instance } = {}
	for _, instance in Workspace:GetDescendants() do
		if defsByName[instance.Name] and (instance:IsA("Model") or instance:IsA("BasePart")) then
			table.insert(found, instance)
		end
	end
	probeParams.FilterDescendantsInstances = found
	if #found == 0 then
		warn("[SpeedService] no Treadmill_* props found in Workspace")
	end
end

-- The treadmill definition of the surface under `root`, or nil.
local function treadmillUnder(root: BasePart): Def?
	local hit = Workspace:Raycast(root.Position, Vector3.new(0, -SPEED.FloorProbe, 0), probeParams)
	local node: Instance? = if hit then hit.Instance else nil
	while node and node ~= Workspace do
		local def = defsByName[node.Name]
		if def then
			return def
		end
		node = node.Parent
	end
	return nil
end

local function humanoidOf(player: Player): (Humanoid?, BasePart?)
	local character = player.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if humanoid and humanoid.Health > 0 and root and root:IsA("BasePart") then
		return humanoid, root
	end
	return nil, nil
end

local function refuse(player: Player, def: Def)
	local now = os.clock()
	if now - (lastRefusal[player] or -math.huge) < SPEED.RefuseCooldown then
		return
	end
	lastRefusal[player] = now
	Net.fire(player, "Toast", { text = `{def.label} treadmill needs speed tier {def.minTier}.` })
end

local function treadmillTick(dt: number)
	for _, player in Players:GetPlayers() do
		local data = DataService.getData(player)
		local _, root = humanoidOf(player)
		if data == nil or root == nil then
			lastPosition[player] = nil
			continue
		end
		local flat = Vector3.new(root.Position.X, 0, root.Position.Z)
		local before = lastPosition[player]
		lastPosition[player] = flat
		local def = treadmillUnder(root)
		if def == nil then
			continue
		end
		if not Treadmill.allowed(data.speedTier, def.minTier) then
			refuse(player, def)
			continue
		end
		local moved = if before then (flat - before).Magnitude else 0
		local points =
			Treadmill.points(def.pointsPerSecond, moved, dt, SPEED.MinRunSpeed, SPEED.IdleFraction)
		DataService.addSpeedPoints(player, points)
		QuestEvents.report(player, "SpeedPoints", points)
	end
end

-- WalkSpeed ---------------------------------------------------------------------

-- The speed this player should have right now: tier and boosts, slowed while
-- carrying. The carry slowdown is CarryService's, applied on top of ours.
local function targetSpeed(player: Player, humanoid: Humanoid): number
	local data = DataService.getData(player)
	if data == nil then
		return humanoid.WalkSpeed
	end
	local speed = SpeedTiers.walkSpeed(data.speedTier, data.boosts, os.time(), SPEED.Boosts, LADDER)
	local character = humanoid.Parent
	-- Server events (3.4b): a Snowstorm slows everyone.
	speed *= EventModifiers.get(EventModifiers.current()).walkSpeed
	-- Revenge Mark (X2): DefenceService sets this while the victim is near the thief.
	local revenge = if character
		then character:GetAttribute(Config.Defence.Revenge.BoostAttribute)
		else nil
	if typeof(revenge) == "number" and revenge > 0 then
		speed *= revenge
	end
	local carrying = character ~= nil and character:GetAttribute(CARRY.Attribute) ~= nil
	if
		player:GetAttribute(SPRINT.Attribute) == true
		and (SPRINT.AllowWhileCarrying or not carrying)
	then
		speed *= SPRINT.Factor
	end
	if character and carrying then
		if character:GetAttribute(CARRY.Attribute) == Config.Steal.CarryKind then
			-- The stolen creature's meal can slow the thief further (StealService).
			local slow = character:GetAttribute(Config.Steal.SlowAttribute)
			local track = Config.Upgrades.CarrySpeed
			local carryTier = Inventory.trackTier(
				track.itemPrefix,
				#track.factors,
				function(id: string): boolean
					return DataService.owns(player, id)
				end
			)
			speed *= track.factors[carryTier] * (1 - if typeof(slow) == "number" then slow else 0)
		else
			speed *= CARRY.SpeedFactor
		end
	end
	return speed
end

local function applySpeed(player: Player)
	local humanoid = humanoidOf(player)
	if humanoid == nil then
		return
	end
	local speed = targetSpeed(player, humanoid)
	if math.abs(humanoid.WalkSpeed - speed) > 0.01 then
		if speed < humanoid.WalkSpeed then
			local before = slowing[player]
			local ends = os.clock() + CHECK.SlowGraceSeconds
			local faster = humanoid.WalkSpeed
			if before and os.clock() < before.ends then
				faster = math.max(faster, before.speed)
			end
			slowing[player] = { speed = faster, ends = ends }
		end
		humanoid.WalkSpeed = speed
	end
	player:SetAttribute(SPEED.SpeedAttribute, speed)

	-- The latest running boost's end, for the HUD meter (nil when none).
	local data = DataService.getData(player)
	local endsAt: number? = nil
	if data then
		local now = os.time()
		for key, expiry in data.boosts do
			if SPEED.Boosts[key] and expiry > now then
				endsAt = math.max(endsAt or 0, expiry)
			end
		end
	end
	if player:GetAttribute(SPEED.BoostAttribute) ~= endsAt then
		player:SetAttribute(SPEED.BoostAttribute, endsAt)
	end
end

-- Re-applies a player's speed now (after something changed it).
function SpeedService.refresh(player: Player)
	applySpeed(player)
end

-- Buying tiers ------------------------------------------------------------------

-- Speed Points and Cash buy the next tier. Both are taken or neither.
function SpeedService.buyNextTier(player: Player): boolean
	local data = DataService.getData(player)
	if data == nil then
		return false
	end
	local tier = data.speedTier + 1
	local points, cash = SpeedTiers.cost(tier, LADDER)
	if points == nil or cash == nil then
		Net.fire(player, "Toast", { text = "You already have the top speed tier." })
		return false
	end
	if data.speedPoints < points or data.cash < cash then
		Net.fire(player, "Toast", { text = "Not enough Speed Points or Cash for the next tier." })
		return false
	end
	if not DataService.trySpendSpeedPoints(player, points) then
		return false
	end
	if not DataService.trySpend(player, cash) then
		DataService.addSpeedPoints(player, points) -- give the points back
		return false
	end
	DataService.raiseSpeedTier(player, tier)
	applySpeed(player)
	Net.fire(player, "Toast", { text = `Speed tier {tier}!` })
	return true
end

-- A Robux (catalog) purchase of "SpeedTier<n>" jumps to tier n.
local function onItemGranted(player: Player, id: string)
	local tier = SpeedTiers.itemTier(id, LADDER.ItemPrefix)
	if tier and tier >= 1 and tier <= LADDER.Count then
		DataService.raiseSpeedTier(player, tier)
		applySpeed(player)
	end
end

-- Starts a boost from Config.Speed.Boosts (a Taco pickup, a potion).
function SpeedService.giveBoost(player: Player, key: string): boolean
	local def = SPEED.Boosts[key]
	if def == nil or not DataService.addBoost(player, key, def.seconds) then
		return false
	end
	applySpeed(player)
	return true
end

-- Buys a boost that has a Gems price (the Speed Potion). Refused while that
-- boost is still running, so Gems are never wasted on time that doesn't add.
function SpeedService.buyBoost(player: Player, key: string): boolean
	local def = SPEED.Boosts[key]
	local data = DataService.getData(player)
	local price = if def then def.gems else nil
	if def == nil or price == nil or data == nil then
		return false
	end
	local name = def.label or key
	if (data.boosts[key] or 0) > os.time() then
		Net.fire(player, "Toast", { text = `{name} is still running.` })
		return false
	end
	if not DataService.trySpendGems(player, price) then
		Net.fire(player, "Toast", { text = `{name} needs {price} Gems.` })
		return false
	end
	if not SpeedService.giveBoost(player, key) then
		DataService.addGems(player, price)
		return false
	end
	Net.fire(player, "Toast", { text = `{name}! +{math.floor(def.bonus * 100 + 0.5)}% speed` })
	return true
end

-- Speed check ------------------------------------------------------------------

-- Allows a burst (a dash, a knockback) for a while. It is still capped.
function SpeedService.exempt(player: Player, seconds: number)
	burstUntil[player] = math.max(burstUntil[player] or 0, os.clock() + seconds)
end

-- Call right after the server itself moves a player: the only jump allowed.
function SpeedService.teleported(player: Player)
	watches[player] = nil
	unwatchedUntil[player] = os.clock() + CHECK.SettleSeconds
end

-- The most ground this player may cover per second right now.
local function speedLimit(player: Player, character: Model, humanoid: Humanoid, now: number): number
	if character:GetAttribute(FLYING) ~= nil then
		flightUntil[player] = now + CHECK.FlightGrace
	end
	local speed = humanoid.WalkSpeed
	local before = slowing[player]
	if before and now < before.ends then
		speed = math.max(speed, before.speed)
	end
	local limit = SpeedTiers.allowedDistance(speed, 1, CHECK.Slack, CHECK.MinAllowed)
	if now < (burstUntil[player] or 0) then
		limit = math.max(limit, CHECK.BurstSpeed)
	end
	if now < (flightUntil[player] or 0) then
		limit = math.max(limit, CHECK.FlightSpeed)
	end
	return limit
end

-- Checks the ground covered since the last look. Someone too far ahead of
-- their limit is put back where they last kept to it, and MovedTooFar fires.
-- False if that happened.
function SpeedService.verify(player: Player): boolean
	local now = os.clock()
	local humanoid, root = humanoidOf(player)
	local character = player.Character
	if humanoid == nil or root == nil or character == nil then
		watches[player] = nil
		return true
	end
	if now < (unwatchedUntil[player] or 0) then
		watches[player] = nil
		return true
	end
	local flat = Vector3.new(root.Position.X, 0, root.Position.Z)
	local watch = watches[player]
	if watch == nil then
		watches[player] = { last = flat, good = root.Position, excess = 0, at = now }
		return true
	end
	local limit = speedLimit(player, character, humanoid, now)
	watch.excess =
		SpeedTiers.excess(watch.excess, (flat - watch.last).Magnitude, limit, now - watch.at)
	watch.last = flat
	watch.at = now
	if watch.excess <= 0 then
		watch.good = root.Position
		return true
	end
	if watch.excess <= math.max(limit * CHECK.ExcessSeconds, CHECK.MinExcess) then
		return true
	end
	root.CFrame = CFrame.new(watch.good) * root.CFrame.Rotation
	root.AssemblyLinearVelocity = Vector3.zero
	watch.excess = 0
	watch.last = Vector3.new(watch.good.X, 0, watch.good.Z)
	SpeedService.MovedTooFar:Fire(player)
	return false
end

-- Stamina ------------------------------------------------------------------------

local function staminaOf(player: Player): number
	local value = player:GetAttribute(STAMINA.Attribute)
	return if typeof(value) == "number" then value else 1
end

local function staminaTick(dt: number)
	local now = os.clock()
	for _, player in Players:GetPlayers() do
		local _, root = humanoidOf(player)
		local stamina = staminaOf(player)
		local moving = root ~= nil
			and (root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude
				> STAMINA.MovingSpeed
		if player:GetAttribute(SPRINT.Attribute) == true and moving then
			restedAt[player] = now + STAMINA.RegenDelay
			local left = math.max(stamina - dt / STAMINA.DrainSeconds, 0)
			player:SetAttribute(STAMINA.Attribute, left)
			if left == 0 then
				player:SetAttribute(SPRINT.Attribute, false)
				applySpeed(player)
			end
		elseif stamina < 1 and now >= (restedAt[player] or 0) then
			player:SetAttribute(STAMINA.Attribute, math.min(stamina + dt / STAMINA.RegenSeconds, 1))
		end
	end
end

-- Lifecycle ---------------------------------------------------------------------

local function onCharacter(player: Player, character: Model)
	unwatchedUntil[player] = os.clock() + CHECK.Grace
	watches[player] = nil
	lastPosition[player] = nil
	slowing[player] = nil
	player:SetAttribute(STAMINA.Attribute, 1)
	task.defer(applySpeed, player)
	-- Picking something up ends a sprint at once, not at the next tick. The
	-- connection goes with the character.
	character:GetAttributeChangedSignal(CARRY.Attribute):Connect(function()
		applySpeed(player)
	end)
end

function SpeedService.init()
	for _, def in SPEED.Treadmills do
		defsByName[def.name] = def
	end
	DataService.ProfileLoaded:Connect(function(player: Player)
		player.CharacterAdded:Connect(function(character: Model)
			onCharacter(player, character)
		end)
		if player.Character then
			onCharacter(player, player.Character)
		end
	end)
	DataService.ItemGranted:Connect(onItemGranted)
	Players.PlayerRemoving:Connect(function(player: Player)
		lastPosition[player] = nil
		lastRefusal[player] = nil
		watches[player] = nil
		unwatchedUntil[player] = nil
		burstUntil[player] = nil
		restedAt[player] = nil
		slowing[player] = nil
		flightUntil[player] = nil
	end)
	Net.on("BuySpeedTier", {
		rate = SPEED.BuyRate,
		burst = SPEED.BuyBurst,
		validate = function(payload: unknown): boolean
			return typeof(payload) == "table"
		end,
	}, function(player: Player)
		SpeedService.buyNextTier(player)
	end)
	Net.on("Sprint", {
		rate = SPRINT.Rate,
		burst = SPRINT.Burst,
		validate = function(payload: unknown): boolean
			return typeof(payload) == "table"
				and typeof((payload :: { [string]: unknown }).on) == "boolean"
		end,
	}, function(player: Player, payload: any)
		local on = payload.on and staminaOf(player) >= STAMINA.MinToStart
		player:SetAttribute(SPRINT.Attribute, on)
		applySpeed(player)
	end)
	Net.on("BuyBoost", {
		rate = SPEED.BoostBuyRate,
		burst = SPEED.BoostBuyBurst,
		validate = function(payload: unknown): boolean
			if typeof(payload) ~= "table" then
				return false
			end
			local key = (payload :: { [string]: unknown }).key
			return typeof(key) == "string" and SPEED.Boosts[key :: string] ~= nil
		end,
	}, function(player: Player, payload: any)
		SpeedService.buyBoost(player, payload.key)
	end)
end

function SpeedService.start()
	findTreadmills()
	task.spawn(function()
		while true do
			staminaTick(task.wait(STAMINA.TickSeconds))
		end
	end)
	task.spawn(function()
		while true do
			task.wait(CHECK.TickSeconds)
			for _, player in Players:GetPlayers() do
				SpeedService.verify(player)
			end
		end
	end)
	while true do
		task.wait(SPEED.TickSeconds)
		treadmillTick(SPEED.TickSeconds)
		for _, player in Players:GetPlayers() do
			applySpeed(player)
		end
	end
end

return SpeedService
