--!strict
-- Sky raids (steps X1, 2.9a-e, 7.1d). A thief holds E near another player's
-- creature (the prompt is the client's; this validates the hold and the
-- distance itself), then carries the creature above their head through
-- CarryService. Delivered to the thief's own collect pad with a free slot, it
-- changes owner (PlotService.transferCreature, the only place ownership
-- moves). Falling, dying, leaving, the owner touching the thief, or the timer
-- send it home. The creature stays in its owner's save the whole time, so a
-- crash or a thief who quits can never lose it (7.1d).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureRoam = require(ReplicatedStorage.Shared.CreatureRoam)
local Meal = require(ReplicatedStorage.Shared.Math.Meal)
local Net = require(ReplicatedStorage.Shared.Net)
local RoamPath = require(ReplicatedStorage.Shared.Math.RoamPath)
local Steal = require(ReplicatedStorage.Shared.Math.Steal)
local Types = require(ReplicatedStorage.Shared.Types)
local CarryService = require(ServerScriptService.Server.Services.CarryService)
local DataService = require(ServerScriptService.Server.Services.DataService)
local DefenceService = require(ServerScriptService.Server.Services.DefenceService)
local Moments = require(ServerScriptService.Server.Services.Moments)
local SpeedService = require(ServerScriptService.Server.Services.SpeedService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)

local STEAL = Config.Steal
local ROAM = Config.Plot.Roam
local CARRY = Config.Carry
local BEACON = STEAL.Beacon
local TIME = STEAL.CarryTime
local TOUCH_CHECK_SECONDS = 0.2
local CREATURE_BODY_HEIGHT = 2 -- studs above the ground point, for distance checks
local FULL_WARNING_SECONDS = 5

type Active = {
	victim: Player,
	uid: string,
	model: Model,
	extras: { Instance }, -- welds, highlight, beacon: removed on return
}

local StealService = {}

local begins: { [Player]: { uid: string, victimId: number, at: number } } = {}
local active: { [Player]: Active } = {}
local thiefReadyAt: { [Player]: number } = {}
local victimReadyAt: { [Player]: number } = {}
local warnedFull: { [Player]: number } = {}
local carriedFolder: Folder

-- Rules ------------------------------------------------------------------------

local function rootOf(player: Player): BasePart?
	local character = player.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if humanoid and humanoid.Health > 0 and root and root:IsA("BasePart") then
		return root
	end
	return nil
end

-- Where a base creature is right now, worked out from its roam seed (clients
-- walk it from the same numbers), or nil.
local function creaturePosition(model: Model): Vector3?
	local seed = model:GetAttribute(ROAM.SeedAttribute)
	local origin = model:GetAttribute(ROAM.OriginAttribute)
	if typeof(seed) ~= "number" or typeof(origin) ~= "CFrame" then
		return nil
	end
	local x, z = RoamPath.sample(CreatureRoam.params, seed, Workspace:GetServerTimeNow())
	return (origin * CFrame.new(x, CREATURE_BODY_HEIGHT, z)).Position
end

local function alertVictim(victim: Player, thief: Player, creatureId: string)
	local def = Config.Creatures[creatureId]
	local payload: Types.StealAlertPayload = {
		thiefId = thief.UserId,
		thiefName = thief.DisplayName,
		creatureName = if def then def.displayName else creatureId,
	}
	Net.fire(victim, "StealAlert", payload)
end

-- The carried creature ----------------------------------------------------------

local function makeBeacon(model: Model, primary: BasePart): Part
	local beacon = Instance.new("Part")
	beacon.Name = "RaidBeacon"
	beacon.Size = Vector3.new(BEACON.Width, BEACON.Height, BEACON.Width)
	beacon.Color = BEACON.Color
	beacon.Material = Enum.Material.Neon
	beacon.Transparency = BEACON.Transparency
	beacon.CanCollide, beacon.CanTouch, beacon.CanQuery = false, false, false
	beacon.Massless = true
	beacon.CastShadow = false
	beacon.CFrame = primary.CFrame * CFrame.new(0, BEACON.Height / 2, 0)
	beacon.Parent = model
	return beacon
end

-- The height of the model's lowest point.
local function bottomOf(model: Model): number
	local bottom = math.huge
	for _, part in model:GetDescendants() do
		if part:IsA("BasePart") then
			local cf, half = part.CFrame, part.Size / 2
			local reach = math.abs(cf.RightVector.Y) * half.X
				+ math.abs(cf.UpVector.Y) * half.Y
				+ math.abs(cf.LookVector.Y) * half.Z
			bottom = math.min(bottom, cf.Position.Y - reach)
		end
	end
	return bottom
end

-- Hangs the creature above the thief's head with a red glow and a beacon.
local function carryVisuals(thief: Player, model: Model): { Instance }?
	local character = thief.Character
	local head = if character then character:FindFirstChild("Head") else nil
	local primary = model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart", true)
	if character == nil or head == nil or not head:IsA("BasePart") or primary == nil then
		return nil
	end
	local extras: { Instance } = {}
	for _, part in model:GetDescendants() do
		if part:IsA("BasePart") then
			part.Anchored = false
			part.CanCollide = false
			part.Massless = true
		end
	end
	model.PrimaryPart = primary
	model:ScaleTo(math.min(model:GetScale(), STEAL.MaxCarryScale))
	model:PivotTo(head.CFrame)
	local lift = head.Position.Y + head.Size.Y / 2 + STEAL.HeadGap - bottomOf(model)
	model:PivotTo(model:GetPivot() + Vector3.yAxis * lift)
	model.Parent = carriedFolder -- not the character: it must outlive a thief who leaves

	local weld = Instance.new("WeldConstraint")
	weld.Part0 = head
	weld.Part1 = primary
	weld.Parent = primary
	table.insert(extras, weld)

	-- Every other part follows the primary.
	for _, part in model:GetDescendants() do
		if part:IsA("BasePart") and part ~= primary then
			local follow = Instance.new("WeldConstraint")
			follow.Part0 = primary
			follow.Part1 = part
			follow.Parent = part
			table.insert(extras, follow)
		end
	end

	local glow = Instance.new("Highlight")
	glow.FillColor = STEAL.Highlight
	glow.OutlineColor = STEAL.Highlight
	glow.Adornee = model
	glow.Parent = model
	table.insert(extras, glow)

	local beacon = makeBeacon(model, primary)
	local beaconWeld = Instance.new("WeldConstraint")
	beaconWeld.Part0 = primary
	beaconWeld.Part1 = beacon
	beaconWeld.Parent = beacon
	table.insert(extras, beacon)
	table.insert(extras, beaconWeld)
	return extras
end

-- Sending it home ---------------------------------------------------------------

-- Ends a raid with the creature going back to its owner. Safe to call twice.
local function returnHome(thief: Player)
	local raid = active[thief]
	if raid == nil then
		return
	end
	active[thief] = nil
	for _, extra in raid.extras do
		extra:Destroy()
	end
	PlotService.lockCreature(raid.uid, false)
	local character = thief.Character
	if character then
		character:SetAttribute(STEAL.CreatureAttribute, nil)
	end
	if raid.victim.Parent == Players and raid.model.Parent then
		PlotService.reattachCreature(raid.victim, raid.uid)
		Net.fire(raid.victim, "Toast", { text = "Your creature is back home!" })
	end
	-- The owner left, so there is no base to stand it on. It is safe in their save.
	if raid.model.Parent == carriedFolder then
		raid.model:Destroy()
		Net.fire(thief, "Toast", { text = "The owner left, so the creature went home." })
	end
end

local function warnSlotFull(thief: Player)
	local now = os.clock()
	if now - (warnedFull[thief] or -math.huge) >= FULL_WARNING_SECONDS then
		warnedFull[thief] = now
		Net.fire(thief, "Toast", { text = "Free a slot at your base to keep it!" })
	end
end

local function carryItem(thief: Player): CarryService.Item
	return {
		kind = STEAL.CarryKind,
		aura = nil,
		deliver = function(player: Player): boolean
			local raid = active[player]
			if raid == nil then
				return true
			end
			if raid.victim.Parent ~= Players then
				returnHome(player)
				return true
			end
			if PlotService.firstFreeSlot(player) == nil then
				warnSlotFull(player)
				return false
			end
			if not PlotService.transferCreature(raid.victim, player, raid.uid) then
				return false
			end
			active[player] = nil
			PlotService.lockCreature(raid.uid, false)
			local character = player.Character
			if character then
				character:SetAttribute(STEAL.CreatureAttribute, nil)
			end
			QuestEvents.report(player, "Steal", 1)
			Net.fire(player, "Toast", { text = "Stolen! It is yours now." })
			Moments.report(raid.victim, "Robbed")
			DefenceService.onRobbed(raid.victim, player) -- Tear Tokens, Revenge Mark (X2)
			Net.fire(
				raid.victim,
				"Toast",
				{ text = `{player.DisplayName} got away with your creature!` }
			)
			return true
		end,
		drop = function(player: Player, _ground: Vector3)
			returnHome(player)
		end,
		lost = function()
			returnHome(thief)
		end,
	}
end

-- Starting a raid ----------------------------------------------------------------

local function refuse(thief: Player, reason: string)
	Net.fire(thief, "Toast", { text = reason })
end

local function trySteal(thief: Player, victimId: number, uid: string)
	if DefenceService.tryDecoy(thief, victimId, uid) then
		return -- a decoy (X2): nothing real is taken
	end
	local victim = Players:GetPlayerByUserId(victimId)
	local root = rootOf(thief)
	local victimData = if victim then DataService.getData(victim) else nil
	local plot = if victim then PlotService.getPlot(victim) else nil
	local model = if victim then PlotService.getCreatureModel(victim, uid) else nil
	if victim == nil or root == nil or victimData == nil or plot == nil or model == nil then
		return
	end
	local record: Types.CreatureRecord? = nil
	for _, candidate in victimData.creatures do
		if candidate.uid == uid then
			record = candidate
		end
	end
	local position = creaturePosition(model)
	if record == nil or position == nil then
		return
	end
	if not Steal.inRange(root.Position, position, STEAL.Range, STEAL.ServerMargin) then
		return
	end

	local def = Config.Creatures[record.id]
	local protectedUntil = plot:GetAttribute(STEAL.ProtectedAttribute)
	-- Revenge Mark (X2): one free steal-back ignores cooldowns, lock and protection.
	local revenge = DefenceService.hasRevenge(thief, victim)
	local reason = Steal.refusal({
		thiefIsOwner = victim == thief,
		thiefCarrying = CarryService.isCarrying(thief),
		now = os.clock(),
		thiefReadyAt = if revenge then 0 else thiefReadyAt[thief] or 0,
		victimReadyAt = if revenge then 0 else victimReadyAt[victim] or 0,
		protectedUntil = if revenge or typeof(protectedUntil) ~= "number"
			then 0
			else protectedUntil,
		serverNow = Workspace:GetServerTimeNow(),
		locked = not revenge and plot:GetAttribute(STEAL.LockedAttribute) == true,
		isSecret = def ~= nil and def.rarity == "Secret",
		creatureAge = os.time() - (record.acquiredAt or 0),
		secretProtectSeconds = STEAL.SecretProtectSeconds,
		creatureTaken = PlotService.isLocked(uid),
	})
	if reason then
		refuse(thief, reason)
		return
	end

	local ground = CarryService.groundUnder(root.Position, CARRY.SafeProbeStuds)
		or (root.Position - Vector3.new(0, CARRY.SafeProbeStuds / 2, 0))
	if not CarryService.give(thief, carryItem(thief), ground) then
		return
	end
	local stolen = PlotService.detachCreature(victim, uid)
	local extras = if stolen then carryVisuals(thief, stolen) else nil
	if stolen == nil or extras == nil then
		-- Could not hang it on the thief: undo, nothing was taken.
		if stolen then
			PlotService.reattachCreature(victim, uid)
		end
		CarryService.forceDrop(thief)
		return
	end

	if revenge then
		DefenceService.useRevenge(thief, victim)
	end
	local raid: Active = { victim = victim, uid = uid, model = stolen, extras = extras }
	active[thief] = raid
	local character = thief.Character
	if character then
		character:SetAttribute(STEAL.SlowAttribute, Meal.bonus(record, "steal"))
	end
	SpeedService.refresh(thief) -- the 60% carry speed, at once
	PlotService.lockCreature(uid, true)
	thiefReadyAt[thief] = os.clock() + STEAL.ThiefCooldown
	victimReadyAt[victim] = os.clock() + STEAL.VictimCooldown
	if character then
		character:SetAttribute(STEAL.CreatureAttribute, record.id)
	end
	alertVictim(victim, thief, record.id)

	local thiefPlot = PlotService.getPlot(thief)
	local home = if thiefPlot then thiefPlot:FindFirstChild(Config.Income.PadName, true) else nil
	local distance = if home and home:IsA("PVInstance")
		then (home:GetPivot().Position - root.Position).Magnitude
		else 0
	local seconds = Steal.carrySeconds(distance, TIME.SecondsPerStud, TIME.Min, TIME.Max)
	Net.fire(thief, "Toast", { text = string.format(TIME.Text, seconds) })
	task.delay(seconds, function()
		if active[thief] == raid then
			CarryService.forceDrop(thief)
		end
	end)
end

-- Remote -----------------------------------------------------------------------

local ACTIONS: { [string]: boolean } = { begin = true, complete = true }

local function isIntent(payload: unknown): boolean
	if typeof(payload) ~= "table" then
		return false
	end
	local intent = payload :: { [string]: unknown }
	return typeof(intent.action) == "string"
		and ACTIONS[intent.action :: string] == true
		and typeof(intent.uid) == "string"
		and #(intent.uid :: string) <= 64
		and typeof(intent.victimId) == "number"
end

local function onIntent(player: Player, payload: any)
	if payload.action == "begin" then
		begins[player] = { uid = payload.uid, victimId = payload.victimId, at = os.clock() }
		return
	end
	local began = begins[player]
	begins[player] = nil
	if began == nil or began.uid ~= payload.uid or began.victimId ~= payload.victimId then
		return
	end
	-- The Fast Steal pass shortens the hold (5.3c); only the server sets this.
	local hold = player:GetAttribute(Config.Passes.StealHoldAttribute)
	local needed = if typeof(hold) == "number" then hold else STEAL.HoldSeconds
	if not Steal.heldLongEnough(os.clock() - began.at, needed, STEAL.HoldSlack) then
		return
	end
	trySteal(player, payload.victimId, payload.uid)
end

-- New players are protected until they have played a while.
local function protect(player: Player)
	local plot = PlotService.getPlot(player)
	local data = DataService.getData(player)
	if plot == nil or data == nil then
		return
	end
	local left = math.max(0, STEAL.NewPlayerProtectSeconds - data.playtime.totalSeconds)
	plot:SetAttribute(STEAL.ProtectedAttribute, Workspace:GetServerTimeNow() + left)
end

-- The owner running into the thief takes the creature back.
local function touchCheck()
	for thief, raid in active do
		local thiefRoot = rootOf(thief)
		local ownerRoot = rootOf(raid.victim)
		if
			thiefRoot
			and ownerRoot
			and (thiefRoot.Position - ownerRoot.Position).Magnitude <= STEAL.TouchReturnRange
		then
			CarryService.forceDrop(thief)
			QuestEvents.report(raid.victim, "Defend", 1)
		end
	end
end

function StealService.init()
	carriedFolder = Instance.new("Folder")
	carriedFolder.Name = "CarriedCreatures"
	carriedFolder.Parent = Workspace
	PlotService.PlotAdded:Connect(function(player: Player)
		protect(player)
	end)
	DataService.ProfileLoaded:Connect(function(player: Player)
		protect(player)
	end)
	Net.on("StealIntent", {
		rate = STEAL.Rate,
		burst = STEAL.Burst,
		validate = isIntent,
	}, onIntent)
	Players.PlayerRemoving:Connect(function(player: Player)
		begins[player] = nil
		thiefReadyAt[player] = nil
		victimReadyAt[player] = nil
		warnedFull[player] = nil
		-- An owner who leaves ends any raid on them; the thief keeps nothing.
		for thief, raid in active do
			if raid.victim == player then
				CarryService.forceDrop(thief)
			end
		end
	end)
end

function StealService.start()
	while true do
		task.wait(TOUCH_CHECK_SECONDS)
		touchCheck()
	end
end

return StealService
