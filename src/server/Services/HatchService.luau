--!strict
-- Capsule bag, equipping and egg hatching. A delivered capsule is not opened:
-- addCapsule puts it in the player's bag (saved). The player equips one (it
-- shows in their hand), walks to an empty incubator on their base and uses it:
-- the capsule opens and an egg of the creature's rarity sits inside for
-- Config.Hatch.HatchSeconds[rarity]. When the timer is up, using the incubator
-- hatches the creature onto the base or into the stash. Clients only learn a
-- capsule's aura; an egg shows its rarity colour, never the creature.

local CollectionService = game:GetService("CollectionService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)
local CarryService = require(ServerScriptService.Server.Services.CarryService)
local DataService = require(ServerScriptService.Server.Services.DataService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local HATCH = Config.Hatch

export type Contents = {
	creatureId: string,
	rarity: string,
	mutation: string?,
}

type Stand = {
	base: BasePart,
	egg: Model?,
}

type Setup = {
	folder: Folder,
	stands: { Stand },
	trove: Trove.Trove,
}

local HatchService = {}

local equipped: { [Player]: string } = {} -- capsule uid
local setups: { [Player]: Setup } = {}
local warnedAt: { [Player]: number } = {}

local ACTIONS: { [string]: boolean } = { Equip = true, Unequip = true }

-- Helpers ----------------------------------------------------------------------

local function toast(player: Player, text: string)
	Net.fire(player, "Toast", { text = text })
end

local function clock(seconds: number): string
	local whole = math.max(0, math.ceil(seconds))
	return string.format("%d:%02d", whole // 60, whole % 60)
end

local function warnFull(player: Player)
	local now = os.clock()
	if now - (warnedAt[player] or -math.huge) >= Config.Collection.FullWarningSeconds then
		warnedAt[player] = now
		toast(player, "Base and stash full! Sell a creature.")
	end
end

-- Equipping -------------------------------------------------------------------

local function applyHeld(player: Player)
	local character = player.Character
	if character == nil then
		return
	end
	local uid = equipped[player]
	local record = if uid then DataService.findCapsule(player, uid) else nil
	if record then
		character:SetAttribute(HATCH.HeldAttribute, true)
		character:SetAttribute(
			HATCH.HeldAuraAttribute,
			(Config.Pop.AuraStyles :: { [string]: string })[record.rarity]
		)
	else
		equipped[player] = nil
		character:SetAttribute(HATCH.HeldAttribute, nil)
		character:SetAttribute(HATCH.HeldAuraAttribute, nil)
	end
end

function HatchService.unequip(player: Player)
	equipped[player] = nil
	applyHeld(player)
end

local function equip(player: Player, uid: string)
	if CarryService.isCarrying(player) or DataService.findCapsule(player, uid) == nil then
		return
	end
	equipped[player] = uid
	applyHeld(player)
end

-- Bag -------------------------------------------------------------------------

-- Puts a delivered capsule in the player's bag. False if the bag is full.
function HatchService.addCapsule(player: Player, contents: Contents): boolean
	local record: Types.CapsuleRecord = {
		uid = HttpService:GenerateGUID(false),
		creatureId = contents.creatureId,
		rarity = contents.rarity,
		mutation = contents.mutation,
	}
	if not DataService.addCapsule(player, record) then
		toast(player, "Your capsule bag is full! Open some at an incubator.")
		return false
	end
	StateService.markDirty(player, "capsules")
	toast(player, "Capsule added to your base! Equip it and take it to an incubator.")
	return true
end

-- Eggs ------------------------------------------------------------------------

local function eggModel(egg: Types.EggRecord): Model
	local model = Instance.new("Model")
	model.Name = "Egg"
	local rarity = Config.Rarities[egg.rarity :: Types.RarityId]
	local color = if rarity then rarity.color else HATCH.EggSpotColor

	local body = Instance.new("Part")
	body.Name = "Body"
	body.Size = HATCH.EggSize
	body.Color = color
	body.Material = Enum.Material.SmoothPlastic
	body.Anchored = true
	body.CanCollide = true -- a solid egg
	body.CastShadow = false
	local mesh = Instance.new("SpecialMesh")
	mesh.MeshType = Enum.MeshType.Sphere
	mesh.Parent = body
	body.Parent = model
	model.PrimaryPart = body

	for _, offset in
		{
			Vector3.new(0.5, 0.5, -0.9),
			Vector3.new(-0.6, -0.3, -0.95),
			Vector3.new(0.1, -0.9, -0.8),
		}
	do
		local spot = Instance.new("Part")
		spot.Name = "Spot"
		spot.Shape = Enum.PartType.Ball
		spot.Size = Vector3.one * (HATCH.EggSize.X * 0.22)
		spot.Color = HATCH.EggSpotColor
		spot.Material = Enum.Material.SmoothPlastic
		spot.Anchored = true
		spot.CanCollide = false
		spot.CanQuery = false
		spot.CanTouch = false
		spot.CastShadow = false
		spot.CFrame = body.CFrame * CFrame.new(offset * HATCH.EggSize.X * 0.5)
		spot.Parent = model
	end

	model:SetAttribute("HatchAt", egg.hatchAt)
	model:SetAttribute("Rarity", egg.rarity)
	CollectionService:AddTag(model, HATCH.EggTag)
	return model
end

local function showEgg(setup: Setup, index: number, egg: Types.EggRecord)
	local stand = setup.stands[index]
	if stand == nil or stand.egg then
		return
	end
	local model = eggModel(egg)
	local top = stand.base.Position.Y + stand.base.Size.Y / 2
	model:PivotTo(
		CFrame.new(
			stand.base.Position.X,
			top + HATCH.EggLift + HATCH.EggSize.Y / 2,
			stand.base.Position.Z
		)
	)
	model.Parent = setup.folder
	stand.egg = model
end

local function hideEgg(setup: Setup, index: number)
	local stand = setup.stands[index]
	if stand and stand.egg then
		stand.egg:Destroy()
		stand.egg = nil
	end
end

local function nearStand(player: Player, stand: Stand): boolean
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if root == nil or not root:IsA("BasePart") then
		return false
	end
	local reach = HATCH.UseRadius * Config.Plot.Scale
	return (root.Position - stand.base.Position).Magnitude <= reach
end

-- The equipped capsule opens and its egg is set in incubator `index`.
local function openInto(player: Player, setup: Setup, index: number)
	local uid = equipped[player]
	local capsule = if uid then DataService.removeCapsule(player, uid) else nil
	if capsule == nil then
		return
	end
	local seconds = (HATCH.HatchSeconds :: { [string]: number })[capsule.rarity]
	local egg: Types.EggRecord = {
		uid = capsule.uid,
		creatureId = capsule.creatureId,
		rarity = capsule.rarity,
		mutation = capsule.mutation,
		hatchAt = Workspace:GetServerTimeNow() + seconds,
	}
	if not DataService.setEgg(player, index, egg) then
		DataService.addCapsule(player, capsule)
		return
	end
	HatchService.unequip(player)
	StateService.markDirty(player, "capsules")
	showEgg(setup, index, egg)
	toast(player, `The capsule opened! A {capsule.rarity} egg is hatching ({clock(seconds)}).`)
end

local function hatch(player: Player, setup: Setup, index: number, egg: Types.EggRecord)
	if not PlotService.hasRoom(player) then
		warnFull(player)
		return
	end
	if DataService.clearEgg(player, index) == nil then
		return
	end
	local record, stashed = PlotService.receiveCreature(player, egg.creatureId, egg.mutation)
	local data = DataService.getData(player)
	if record == nil or data == nil then
		DataService.setEgg(player, index, egg) -- put it back, nothing lost
		return
	end
	hideEgg(setup, index)
	Net.fire(player, "PopReveal", {
		creatureId = egg.creatureId,
		rarity = egg.rarity,
		mutation = egg.mutation,
		stashed = stashed,
		stashCount = #data.stash,
	})
	if Config.Collection.AnnounceRarities[egg.rarity] then
		Net.fireAll("Announcement", {
			playerName = player.DisplayName,
			userId = player.UserId,
			creatureId = egg.creatureId,
		})
	end
end

local function onUse(user: Player, owner: Player, index: number)
	local setup = setups[owner]
	local stand = if setup then setup.stands[index] else nil
	if user ~= owner then
		toast(user, "That's not your incubator.")
		return
	end
	if setup == nil or stand == nil or not nearStand(user, stand) then
		return
	end
	local egg = DataService.getEgg(owner, index)
	if egg then
		local left = egg.hatchAt - Workspace:GetServerTimeNow()
		if left <= 0 then
			hatch(owner, setup, index, egg)
		else
			toast(owner, `Hatching in {clock(left)}`)
		end
	elseif equipped[owner] then
		openInto(owner, setup, index)
	else
		toast(owner, "Equip a capsule first, then use an incubator.")
	end
end

-- Incubators -------------------------------------------------------------------

local function padFrame(plot: Model): (CFrame?, Vector3?)
	local pad = plot:FindFirstChild(Config.Income.PadName, true)
	if pad and pad:IsA("Model") then
		return pad:GetBoundingBox()
	elseif pad and pad:IsA("BasePart") then
		return pad.CFrame, pad.Size
	end
	return nil, nil
end

local function buildStands(player: Player, plot: Model): Setup?
	local frame, size = padFrame(plot)
	if frame == nil or size == nil then
		warn(`[HatchService] {plot.Name} has no {Config.Income.PadName}: no incubators`)
		return nil
	end
	local scale = Config.Plot.Scale
	-- Offsets are from the plot's pivot (the template's centre), so the corner
	-- holds whichever way the pad faces.
	local pivot = plot:GetPivot()
	local origin = CFrame.new(pivot.Position) * pivot.Rotation
	local floorY = frame.Position.Y + size.Y / 2

	local folder = Instance.new("Folder")
	folder.Name = "Incubators"
	local trove = Trove.new()
	local setup: Setup = { folder = folder, stands = {}, trove = trove }

	local baseSize = HATCH.IncubatorSize * scale
	-- One flat tile under the whole corner, so it reads as its own area.
	local count = HATCH.IncubatorCount
	local span = HATCH.IncubatorSize + HATCH.IncubatorStep * (count - 1)
	local mid = HATCH.IncubatorFirst + HATCH.IncubatorStep * ((count - 1) / 2)
	local platformSize = Vector3.new(
		math.max(span.X, HATCH.IncubatorSize.X) + HATCH.PlatformMargin * 2,
		HATCH.PlatformHeight,
		math.max(span.Z, HATCH.IncubatorSize.Z) + HATCH.PlatformMargin * 2
	) * scale
	local platformPos = (origin * CFrame.new(mid * scale)).Position
	local platform = Instance.new("Part")
	platform.Name = "IncubatorTile"
	platform.Size = platformSize
	platform.Color = HATCH.PlatformColor
	platform.Material = Enum.Material.SmoothPlastic
	platform.Anchored = true
	platform.CanCollide = false
	platform.CanQuery = false
	platform.CanTouch = false
	platform.CFrame = CFrame.new(platformPos.X, floorY + platformSize.Y / 2, platformPos.Z)
		* origin.Rotation
	platform.Parent = folder
	local standFloor = floorY + platformSize.Y

	local palette = HATCH.IncubatorColors
	for index = 1, count do
		local offset = HATCH.IncubatorFirst + HATCH.IncubatorStep * (index - 1)
		local position = (origin * CFrame.new(offset * scale)).Position
		local base = Instance.new("Part")
		base.Name = "Incubator"
		base.Size = baseSize
		base.Color = palette[(index - 1) % #palette + 1]
		base.Material = Enum.Material.SmoothPlastic
		base.Anchored = true
		base.CanCollide = true
		base.CFrame = CFrame.new(position.X, standFloor + baseSize.Y / 2, position.Z)
			* origin.Rotation
		base:SetAttribute("IncubatorIndex", index)
		base.Parent = folder

		local ring = Instance.new("Part")
		ring.Name = "Ring"
		ring.Size = Vector3.new(baseSize.X + 0.4, 0.3, baseSize.Z + 0.4)
		ring.Color = HATCH.IncubatorRingColor
		ring.Material = Enum.Material.SmoothPlastic
		ring.Anchored = true
		ring.CanCollide = false
		ring.CanQuery = false
		ring.CanTouch = false
		ring.CFrame = base.CFrame * CFrame.new(0, baseSize.Y / 2 - 0.1, 0)
		ring.Parent = folder

		local prompt = Instance.new("ProximityPrompt")
		prompt.ActionText = "Use"
		prompt.ObjectText = "Incubator"
		prompt.HoldDuration = HATCH.PromptHold
		prompt.MaxActivationDistance = HATCH.PromptDistance * scale
		prompt.RequiresLineOfSight = false
		prompt.Parent = base
		trove:Connect(prompt.Triggered, function(user: Player)
			onUse(user, player, index)
		end)

		setup.stands[index] = { base = base, egg = nil }
	end
	folder.Parent = plot
	return setup
end

-- Builds the player's incubators once both their base and profile exist, and
-- shows the eggs they already have.
local function ensureSetup(player: Player)
	if setups[player] or not DataService.isLoaded(player) then
		return
	end
	local plot = PlotService.getPlot(player)
	if plot == nil then
		return
	end
	local setup = buildStands(player, plot)
	if setup == nil then
		return
	end
	setups[player] = setup
	for index = 1, HATCH.IncubatorCount do
		local egg = DataService.getEgg(player, index)
		if egg then
			showEgg(setup, index, egg)
		end
	end
end

local function teardown(player: Player)
	local setup = setups[player]
	if setup then
		setups[player] = nil
		setup.trove:Destroy()
		setup.folder:Destroy()
	end
end

-- Lifecycle -------------------------------------------------------------------

local function isItemAction(value: unknown): boolean
	if typeof(value) ~= "table" then
		return false
	end
	local payload = value :: { [any]: any }
	if typeof(payload.action) ~= "string" or not ACTIONS[payload.action] then
		return false
	end
	return payload.uid == nil or (typeof(payload.uid) == "string" and #payload.uid <= 64)
end

function HatchService.init()
	DataService.ProfileLoaded:Connect(function(player: Player)
		ensureSetup(player)
		applyHeld(player)
	end)
	PlotService.PlotAdded:Connect(function(player: Player)
		ensureSetup(player)
	end)
	Players.PlayerRemoving:Connect(function(player: Player)
		equipped[player] = nil
		warnedAt[player] = nil
		teardown(player)
	end)

	Net.on("ItemAction", {
		rate = HATCH.ActionRate,
		burst = HATCH.ActionBurst,
		validate = isItemAction,
	}, function(player: Player, payload: Types.ItemActionPayload)
		if payload.action == "Equip" and payload.uid then
			equip(player, payload.uid)
		else
			HatchService.unequip(player)
		end
	end)
end

function HatchService.start()
	local function watch(player: Player)
		-- A new character starts empty-handed.
		player.CharacterAdded:Connect(function()
			equipped[player] = nil
		end)
		ensureSetup(player)
	end
	Players.PlayerAdded:Connect(watch)
	for _, player in Players:GetPlayers() do
		watch(player)
	end
end

return HatchService
