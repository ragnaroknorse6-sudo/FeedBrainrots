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
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureVisuals = require(ReplicatedStorage.Shared.CreatureVisuals)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Inventory = require(ReplicatedStorage.Shared.Math.Inventory)
local Mastery = require(ReplicatedStorage.Shared.Math.Mastery)
local Net = require(ReplicatedStorage.Shared.Net)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)
local CarryService = require(ServerScriptService.Server.Services.CarryService)
local DataService = require(ServerScriptService.Server.Services.DataService)
local Moments = require(ServerScriptService.Server.Services.Moments)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local PurchaseService = require(ServerScriptService.Server.Services.PurchaseService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)
local StateService = require(ServerScriptService.Server.Services.StateService)

local HATCH = Config.Hatch
local TUTORIAL = Config.Tutorial
local TRACK = Config.Upgrades.Incubators

export type Contents = {
	creatureId: string,
	rarity: string,
	mutation: string?,
}

type Stand = {
	base: BasePart, -- invisible use zone holding the prompt
	eggAt: CFrame, -- the egg's bottom, on the capsule's glass floor
	eggScale: number,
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
		Moments.report(player, "PlotFull")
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
-- `quiet`: no message when it goes in (part of a cart load).
function HatchService.addCapsule(player: Player, contents: Contents, quiet: boolean?): boolean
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
	if not quiet then
		toast(player, "Capsule added to your base! Equip it and take it to an incubator.")
	end
	return true
end

-- Moves an unopened capsule to another player's bag. False, changing nothing, if
-- it isn't theirs or the other bag is full.
function HatchService.giveCapsule(from: Player, to: Player, uid: string): boolean
	local record = DataService.findCapsule(from, uid)
	if record == nil or from == to or not DataService.addCapsule(to, record) then
		return false
	end
	DataService.removeCapsule(from, uid)
	if equipped[from] == uid then
		HatchService.unequip(from)
	end
	StateService.markDirty(from, "capsules")
	StateService.markDirty(to, "capsules")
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
	CreatureVisuals.setMutation(model, egg.mutation) -- the egg already shows it
	CollectionService:AddTag(model, HATCH.EggTag)
	return model
end

local function showEgg(setup: Setup, index: number, egg: Types.EggRecord)
	local stand = setup.stands[index]
	if stand == nil or stand.egg then
		return
	end
	local model = eggModel(egg)
	model:ScaleTo(stand.eggScale)
	local lift = HATCH.EggLift + HATCH.EggSize.Y * stand.eggScale / 2
	model:PivotTo(stand.eggAt * CFrame.new(0, lift, 0))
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

local function nearZone(player: Player, base: BasePart): boolean
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if root == nil or not root:IsA("BasePart") then
		return false
	end
	local reach = HATCH.UseRadius * Config.Plot.Scale
	return (root.Position - base.Position).Magnitude <= reach
end

-- The equipped capsule opens and its egg is set in incubator `index`.
local function openInto(player: Player, setup: Setup, index: number)
	local uid = equipped[player]
	local data = DataService.getData(player)
	local capsule = if uid and data then DataService.removeCapsule(player, uid) else nil
	if data == nil or capsule == nil then
		return
	end
	local seconds = (HATCH.HatchSeconds :: { [string]: number })[capsule.rarity]
		* (1 - Mastery.bonus(data.mastery, "Hatch"))
	-- A new player's first egg is quick, so they see one hatch right away.
	local step = TUTORIAL.Steps[data.flags.tutorialStep + 1]
	if step and step.event == "Incubate" then
		seconds = math.min(seconds, TUTORIAL.FirstEggSeconds)
	end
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
	QuestEvents.report(player, "Incubate", 1)
	toast(
		player,
		`The capsule opened! A {capsule.rarity} egg is hatching ({clock(seconds)}). Pop bubbles to speed it up!`
	)
end

local function hatch(player: Player, setup: Setup, index: number, egg: Types.EggRecord)
	local sold = PlotService.autoSell(player, egg.creatureId, egg.mutation)
	if sold then
		DataService.clearEgg(player, index)
		hideEgg(setup, index)
		QuestEvents.report(player, "Hatch", 1)
		local name = Config.Creatures[egg.creatureId].displayName
		toast(player, string.format(Config.Collection.AutoSoldText, name, Format.abbreviate(sold)))
		return
	end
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
	QuestEvents.report(player, "Hatch", 1)
	Net.fire(player, "PopReveal", {
		uid = record.uid,
		creatureId = egg.creatureId,
		rarity = egg.rarity,
		mutation = egg.mutation,
		stashed = stashed,
		stashCount = #data.stash,
	})
	local mutation = egg.mutation
	if
		Config.Collection.AnnounceRarities[egg.rarity]
		or (mutation ~= nil and Config.MutationFx.Announce[mutation])
	then
		Net.fireAll("Announcement", {
			playerName = player.DisplayName,
			userId = player.UserId,
			creatureId = egg.creatureId,
			mutation = mutation,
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
	if setup == nil or stand == nil or not nearZone(user, stand.base) then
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

-- How many incubators the player has, and the catalog id of the next one to
-- buy (nil = they have them all).
local function incubatorsOf(player: Player): (number, string?)
	local tier = Inventory.trackTier(TRACK.itemPrefix, #TRACK.counts, function(id: string): boolean
		return DataService.owns(player, id)
	end)
	return TRACK.counts[tier], if tier < #TRACK.counts then `{TRACK.itemPrefix}{tier + 1}` else nil
end

-- One flat tile under a row's incubators, so it reads as its own area. Returns
-- the height of its top.
local function buildTile(
	folder: Folder,
	origin: CFrame,
	floorY: number,
	row: { first: Vector3, step: Vector3, count: number },
	count: number
): number
	local scale = Config.Plot.Scale
	local span = HATCH.IncubatorSize + row.step:Abs() * (count - 1)
	local middle = row.first + row.step * ((count - 1) / 2)
	local size = Vector3.new(
		span.X + HATCH.PlatformMargin * 2,
		HATCH.PlatformHeight,
		span.Z + HATCH.PlatformMargin * 2
	) * scale
	local position = (origin * CFrame.new(middle * scale)).Position
	local tile = Instance.new("Part")
	tile.Name = "IncubatorTile"
	tile.Size = size
	tile.Color = HATCH.PlatformColor
	tile.Material = Enum.Material.SmoothPlastic
	tile.Anchored = true
	tile.CanCollide = false
	tile.CanQuery = false
	tile.CanTouch = false
	tile.CFrame = CFrame.new(position.X, floorY + size.Y / 2, position.Z) * origin.Rotation
	tile.Parent = folder
	return floorY + size.Y
end

-- The invisible use zone of one incubator, with its prompt.
local function buildZone(capsule: Model, seat: CFrame, index: number): (BasePart, ProximityPrompt)
	local size = HATCH.IncubatorSize * Config.Plot.Scale
	local base = Instance.new("Part")
	base.Name = "UseZone"
	base.Size = size
	base.Transparency = 1
	base.Anchored = true
	base.CanCollide = false
	base.CanQuery = false
	base.CanTouch = false
	base.CFrame = seat * CFrame.new(0, size.Y / 2, 0)
	base:SetAttribute("IncubatorIndex", index)
	base.Parent = capsule

	local prompt = Instance.new("ProximityPrompt")
	prompt.ActionText = "Use"
	prompt.ObjectText = "Incubator"
	prompt.HoldDuration = HATCH.PromptHold
	prompt.MaxActivationDistance = HATCH.PromptDistance * Config.Plot.Scale
	prompt.RequiresLineOfSight = false
	prompt.Parent = base
	return base, prompt
end

local function buildStand(
	player: Player,
	setup: Setup,
	capsule: Model,
	seat: CFrame,
	index: number
): Stand
	-- The egg rests on the glass floor, inside the see-through walls.
	local glass = capsule:FindFirstChild(HATCH.CapsuleGlassName, true)
	local glassFloor = if glass and glass:IsA("BasePart")
		then glass.Position.Y - glass.Size.Y / 2
		else seat.Position.Y
	local base, prompt = buildZone(capsule, seat, index)
	setup.trove:Connect(prompt.Triggered, function(user: Player)
		onUse(user, player, index)
	end)
	return {
		base = base,
		eggAt = CFrame.new(seat.Position.X, glassFloor, seat.Position.Z) * seat.Rotation,
		eggScale = capsule:GetScale(),
		egg = nil,
	}
end

-- The next incubator to buy: see-through, with its price. Buying it rebuilds
-- the incubators (see ItemGranted in init).
local function buildForSale(
	player: Player,
	setup: Setup,
	capsule: Model,
	seat: CFrame,
	index: number,
	itemId: string
)
	for _, part in capsule:GetDescendants() do
		if part:IsA("BasePart") then
			part.Transparency = math.max(part.Transparency, HATCH.SaleTransparency)
			part.CanCollide = false
			part.CastShadow = false
		end
	end
	local quote = PurchaseService.quote(itemId)
	local price = if quote and quote.cash then Format.abbreviate(quote.cash) else "?"
	local base, prompt = buildZone(capsule, seat, index)
	prompt.ActionText = `Buy for ${price}`
	prompt.HoldDuration = HATCH.SalePromptHold
	setup.trove:Connect(prompt.Triggered, function(user: Player)
		if user ~= player then
			toast(user, "That's not your incubator.")
		elseif nearZone(user, base) then
			PurchaseService.tryBuy(user, itemId, "Cash")
		end
	end)

	local sign = Instance.new("BillboardGui")
	sign.Name = "Price"
	sign.Size = HATCH.SaleLabelSize
	sign.StudsOffsetWorldSpace = Vector3.yAxis * HATCH.SaleLabelHeight * Config.Plot.Scale
	sign.MaxDistance = HATCH.SaleLabelDistance
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Font = Config.UiTheme.Fonts.Title
	label.Text = string.format(HATCH.SaleText, index, price)
	label.TextColor3 = HATCH.SaleColor
	label.TextStrokeTransparency = 0
	label.TextScaled = true
	label.Parent = sign
	sign.Parent = base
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
	-- The plot floor under the incubator corner. The collect pad sits higher
	-- than the floor tiles, so its top left the incubators in the air.
	-- (A raycast would hit the hollow decor meshes over the plot instead.)
	local tilesTop: number? = nil
	for _, part in plot:GetDescendants() do
		if part:IsA("BasePart") and string.match(part.Name, HATCH.FloorPattern) then
			local top = part.Position.Y + part.Size.Y / 2
			tilesTop = math.max(tilesTop or -math.huge, top)
		end
	end
	local floorY = tilesTop or frame.Position.Y + size.Y / 2

	local folder = Instance.new("Folder")
	folder.Name = "Incubators"
	local trove = Trove.new()
	local setup: Setup = { folder = folder, stands = {}, trove = trove }

	local template = ServerStorage:FindFirstChild(HATCH.CapsuleModelName)
	if template == nil or not template:IsA("Model") then
		warn(`[HatchService] no ServerStorage.{HATCH.CapsuleModelName}: no incubators`)
		trove:Destroy()
		folder:Destroy()
		return nil
	end

	local owned, nextId = incubatorsOf(player)
	local shown = if nextId then owned + 1 else owned
	local index = 0
	for _, row in HATCH.IncubatorRows do
		local count = math.min(row.count, shown - index)
		if count <= 0 then
			break
		end
		local standFloor = buildTile(folder, origin, floorY, row, count)
		for place = 0, count - 1 do
			index += 1
			local position = (origin * CFrame.new((row.first + row.step * place) * scale)).Position
			local seat = CFrame.new(position.X, standFloor, position.Z) * origin.Rotation
			local capsule = template:Clone()
			capsule.Name = "Incubator"
			capsule:ScaleTo(HATCH.CapsuleScale * scale)
			capsule:PivotTo(seat)
			capsule.Parent = folder
			if index <= owned then
				setup.stands[index] = buildStand(player, setup, capsule, seat, index)
			elseif nextId then
				buildForSale(player, setup, capsule, seat, index, nextId)
			end
		end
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
	for index in setup.stands do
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

-- A pop brings all of the popper's eggs closer to hatching.
local function onPop(player: Player)
	local eggs = DataService.hurryEggs(player, HATCH.PopHurrySeconds, Workspace:GetServerTimeNow())
	local setup = setups[player]
	if setup == nil then
		return
	end
	for index, egg in eggs do
		local stand = setup.stands[index]
		if stand and stand.egg then
			stand.egg:SetAttribute("HatchAt", egg.hatchAt)
		end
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
	DataService.ItemGranted:Connect(function(player: Player, id: string)
		if setups[player] and string.match(id, `^{TRACK.itemPrefix}%d+$`) then
			teardown(player)
			ensureSetup(player)
		end
	end)
	QuestEvents.Happened:Connect(function(player: Player, kind: Types.QuestType)
		if kind == "Pop" then
			onPop(player)
		end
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
