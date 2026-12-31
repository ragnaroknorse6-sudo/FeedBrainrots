--!strict
-- Player plots (steps W4, W5, 2.5c). Every socket has a copy of
-- ServerStorage.BaseTemplate from server start. A joining player claims a free
-- one (PlotAllocator: one arena fills first), gets their name on the sign and
-- spawns at its SpawnPoint. Their saved creatures appear once the profile
-- loads. When they leave, the profile is saved and the plot is emptied.
-- With no free socket the player is kicked with Config.World.ServerFullMessage.
--
-- Template (step 2.5a, saved in the place and in assets/bases/
-- BaseTemplate.rbxm): a PrimaryPart, a SpawnPoint and a NameSign with
-- TextLabels. Also CollectPad, FoodStandSpot, LaserWall and LockButton, used by
-- later steps. Config.Plot.Scale sets the plot's size. Any slot pads (parts
-- with a SlotIndex attribute) are removed: creatures roam the plot instead
-- (shared/CreatureRoam; each client walks them).
--
-- Slots: Config.Upgrades.Slots, the number of creatures a base can hold. A
-- record's slot is its number, not a place. Creatures are cloned from
-- ServerStorage.Creatures[modelName] (synced from assets/creatures). A creature
-- with no model there yet is a block in its rarity colour; the full creature
-- behaviour comes with CreatureService.

local HttpService = game:GetService("HttpService")
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureRoam = require(ReplicatedStorage.Shared.CreatureRoam)
local Collection = require(ReplicatedStorage.Shared.Math.Collection)
local CreatureVisuals = require(ReplicatedStorage.Shared.CreatureVisuals)
local FriendGift = require(ReplicatedStorage.Shared.Math.FriendGift)
local Income = require(ReplicatedStorage.Shared.Math.Income)
local MutationMath = require(ReplicatedStorage.Shared.Math.Mutation)
local Net = require(ReplicatedStorage.Shared.Net)
local PlotAllocator = require(ReplicatedStorage.Shared.Math.PlotAllocator)
local Rebirth = require(ReplicatedStorage.Shared.Math.Rebirth)
local RoamPath = require(ReplicatedStorage.Shared.Math.RoamPath)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Stage = require(ReplicatedStorage.Shared.Math.Stage)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local GemService = require(ServerScriptService.Server.Services.GemService)
local MapService = require(ServerScriptService.Server.Services.MapService)
local Moments = require(ServerScriptService.Server.Services.Moments)
local SpeedService = require(ServerScriptService.Server.Services.SpeedService)
local StateService = require(ServerScriptService.Server.Services.StateService)

type CreatureRecord = Types.CreatureRecord
type PlayerData = Types.PlayerData

local WORLD = Config.World
local PLOT = Config.Plot
local ROAM = PLOT.Roam
local INCOME = Config.Income
local COLLECTION = Config.Collection
local STAGE = Config.StageFx
local SLOTS = Config.Upgrades.Slots
local WORTH_TABLES: Income.Tables = { -- to compare a player's own creatures
	creatures = Config.Creatures,
	growth = Config.Growth,
	mutations = Config.Mutations,
	foods = Config.Foods :: any,
	foodCap = Config.Feed.FoodMutationCap,
	rebirths = Config.Rebirths,
	passMult = 1,
}

local CREATURE_MODELS_FOLDER = "Creatures" -- in ServerStorage
local CREATURE_BODY_HEIGHT = 2 -- studs above the ground point, for distance checks
local PLACEHOLDER_CREATURE_SIZE = Vector3.new(3, 3, 3)

type PlotState = {
	model: Model,
	socket: number, -- index into MapService.getSockets()
	creatureFolder: Folder,
	creatureModels: { [string]: Model }, -- uid -> model
	connections: { RBXScriptConnection },
	skinned: { [BasePart]: Enum.Material }, -- original materials under a base skin
}

local PlotService = {}

-- Fires when a player's plot is built, with its model.
PlotService.PlotAdded = Signal.new() :: Signal.Signal<Player, Model>

local plots: { [Player]: PlotState } = {}
local dummies: { PlotState } = {} -- Studio fill commands, owned by nobody
local vacant: { [number]: PlotState } = {} -- socket index -> unowned plot
local taken: { [number]: boolean } = {} -- socket index -> has an owner
local locked: { [string]: true } = {} -- creature uid -> being stolen (X1)
local rng = Random.new()
local template: Model
local plotsFolder: Folder

-- Slots -----------------------------------------------------------------------

local function slotCountFor(data: PlayerData): number
	return math.min(
		SLOTS.maxSlots,
		SLOTS.startSlots
			+ SLOTS.slotsPerLevel * data.upgrades.slots
			+ Rebirth.slotBonus(data.rebirths, Config.Rebirths)
			+ if data.passes.ExtraSlots then Config.Passes.Passes.ExtraSlots.slots or 0 else 0
	)
end

local function setSlotCount(state: PlotState, count: number)
	state.model:SetAttribute("SlotCount", count)
end

-- Creatures -------------------------------------------------------------------

local function buildCreatureModel(record: CreatureRecord, ownerId: number): Model?
	local def = Config.Creatures[record.id]
	if def == nil then
		warn(`[PlotService] unknown creature id "{record.id}" (uid {record.uid})`)
		return nil
	end

	local folder = ServerStorage:FindFirstChild(CREATURE_MODELS_FOLDER)
	local source, staged = CreatureVisuals.findModel(folder, record.id, record.level)

	local model: Model
	if source then
		model = source:Clone()
		if staged then -- made in its own colours and size
			model:SetAttribute(STAGE.ScaleAttribute, Stage.def(record.level).modelScale)
		else
			CreatureVisuals.applyColours(model, record.id)
		end
	else
		model = Instance.new("Model")
		local body = Instance.new("Part")
		body.Name = "Body"
		body.Size = PLACEHOLDER_CREATURE_SIZE
		body.Color = Config.Rarities[def.rarity].color
		body.Parent = model
		model.PrimaryPart = body
	end
	for _, descendant in model:GetDescendants() do
		if descendant:IsA("BasePart") then
			descendant.Anchored = true
			-- They walk through players rather than shoving them.
			descendant.CanCollide = false
			descendant.CanTouch = false
		end
	end

	-- Grown creatures (a saved level, a stolen one) arrive at their size.
	local scale = CreatureVisuals.scaleFor(model, record.level)
	if scale then
		model:ScaleTo(scale)
	end

	model.Name = record.id
	model.ModelStreamingMode = Enum.ModelStreamingMode.Atomic
	model:SetAttribute("Uid", record.uid)
	model:SetAttribute("CreatureId", record.id)
	model:SetAttribute("Level", record.level)
	model:SetAttribute(Config.XpBar.XpAttribute, record.xp)
	CreatureVisuals.setMutation(
		model,
		record.mutation,
		MutationMath.glows(record, Config.Foods :: any)
	)
	CreatureVisuals.setMeal(model, record.meal)
	model:SetAttribute("OwnerUserId", ownerId)
	return model
end

-- The model's pivot relative to the ground point under it, measured along
-- world axes. Imported models can have a tipped PrimaryPart, so
-- GetBoundingBox (which follows that part) would lay them on their belly.
local function groundOffset(model: Model): CFrame
	local low = Vector3.one * math.huge
	local high = -low
	for _, part in model:GetDescendants() do
		if part:IsA("BasePart") then
			local cf, half = part.CFrame, part.Size / 2
			local reach = cf.RightVector:Abs() * half.X
				+ cf.UpVector:Abs() * half.Y
				+ cf.LookVector:Abs() * half.Z
			low = low:Min(cf.Position - reach)
			high = high:Max(cf.Position + reach)
		end
	end
	local ground = Vector3.new((low.X + high.X) / 2, low.Y, (low.Z + high.Z) / 2)
	return CFrame.new(ground):ToObjectSpace(model:GetPivot())
end

-- Puts the creature where its walk is now and gives clients what they need to
-- carry it on. `keepSeed` carries on an earlier walk.
local function setRoaming(state: PlotState, model: Model, keepSeed: number?)
	local floor = state.model:GetPivot() * CFrame.new(0, PLOT.FloorHeight * PLOT.Scale, 0)
	local offset = groundOffset(model)
	local seed = keepSeed or rng:NextInteger(1, 2 ^ 30)

	local x, z, dx, dz = RoamPath.sample(CreatureRoam.params, seed, Workspace:GetServerTimeNow())
	model:PivotTo(
		floor * CFrame.new(x, 0, z) * CFrame.Angles(0, CreatureRoam.yaw(dx, dz), 0) * offset
	)

	model:SetAttribute(ROAM.SeedAttribute, seed)
	model:SetAttribute(ROAM.OriginAttribute, floor)
	model:SetAttribute(ROAM.OffsetAttribute, offset)
	model:SetAttribute(ROAM.ScaleAttribute, model:GetScale())
	CollectionService:AddTag(model, ROAM.Tag)
end

local function placeCreature(
	state: PlotState,
	ownerId: number,
	record: CreatureRecord,
	keepSeed: number?
)
	local slotCount = state.model:GetAttribute("SlotCount") :: number
	if record.slot > slotCount then
		warn(
			`[PlotService] creature {record.uid} is on slot {record.slot}, which {ownerId} doesn't have`
		)
		return
	end
	local model = buildCreatureModel(record, ownerId)
	if model == nil then
		return
	end
	setRoaming(state, model, keepSeed)
	model.Parent = state.creatureFolder
	state.creatureModels[record.uid] = model
end

local function creaturesChanged(player: Player)
	StateService.markDirty(player, "creatures")
	StateService.markDirty(player, "stash")
end

-- Template ----------------------------------------------------------------------

-- A copy of the saved template without its slot pads, at plot scale.
local function prepareTemplate(source: Model): Model
	local model = source:Clone()
	for _, descendant in model:GetDescendants() do
		if descendant:IsA("BasePart") then
			if descendant:GetAttribute("SlotIndex") ~= nil then
				descendant:Destroy()
			else
				descendant.Anchored = true
			end
		end
	end

	model:ScaleTo(PLOT.Scale)
	model.ModelStreamingMode = Enum.ModelStreamingMode.Atomic
	return model
end

-- Plot lifecycle ----------------------------------------------------------------

local function setSign(model: Model, text: string)
	local sign = model:FindFirstChild("NameSign", true)
	if sign then
		for _, descendant in sign:GetDescendants() do
			if descendant:IsA("TextLabel") then
				descendant.Text = text
			end
		end
	end
end

-- Dresses the base in a Config.RebirthFx skin; nil puts it back as built.
local function setBaseSkin(state: PlotState, skinId: string?)
	for part, material in state.skinned do
		part.Material = material
	end
	table.clear(state.skinned)
	local skin = if skinId then Config.RebirthFx.BaseSkins[skinId] else nil
	if skin == nil then
		return
	end
	for _, part in state.model:GetDescendants() do
		if not part:IsA("BasePart") then
			continue
		end
		for _, prefix in skin.prefixes do
			if part.Name:sub(1, #prefix) == prefix then
				state.skinned[part] = part.Material
				part.Material = skin.material
				break
			end
		end
	end
end

-- The slots, skin and sign title a player's rebirths have earned.
local function applyRebirths(state: PlotState, player: Player, data: PlayerData)
	setSlotCount(state, slotCountFor(data))
	setBaseSkin(state, Rebirth.baseSkin(data.rebirths, Config.Rebirths))
	local title = Rebirth.title(data.rebirths, Config.Rebirths)
	local name = `{player.DisplayName}'s Base`
	setSign(state.model, if title then `{name}\n{title}` else name)
end

-- The launch pad at the side of a plot, out of the way of the walk to the gate.
local function addLaunchPad(plot: Model)
	local source = ServerStorage:FindFirstChild(WORLD.PadTemplateName)
	if source == nil or not source:IsA("Model") then
		warn(`[PlotService] no ServerStorage.{WORLD.PadTemplateName}: rebuild the world`)
		return
	end
	local pad = source:Clone()
	pad.Name = "LaunchPad"
	pad:ScaleTo(WORLD.BasePadScale)
	local grow = PLOT.Scale / WORLD.BasePadReferenceScale
	local offset = WORLD.BasePadOffset
	pad:PivotTo(plot:GetPivot() * CFrame.new(offset.X * grow, offset.Y, offset.Z * grow))
	CollectionService:AddTag(pad, Config.Drop.Launch.PadTag)
	pad.Parent = plot
end

-- An empty base on a socket. Every socket has one from server start and keeps
-- it: a player moves in (claimPlot) and out (vacate).
local function buildPlot(index: number): PlotState
	local socket = MapService.getSockets()[index]
	local model = template:Clone()
	model:SetAttribute("PlotIndex", index)
	model:SetAttribute(WORLD.RidgeIdAttribute, socket.ridgeId)
	local lift = WORLD.BasePivotHeight - WORLD.PlotHeight
	model:PivotTo(socket.part.CFrame + Vector3.yAxis * lift)
	addLaunchPad(model)

	local creatureFolder = Instance.new("Folder")
	creatureFolder.Name = "Creatures"
	creatureFolder.Parent = model

	return {
		model = model,
		socket = index,
		creatureFolder = creatureFolder,
		creatureModels = {},
		connections = {},
		skinned = {},
	}
end

local function setOwner(state: PlotState, name: string, ownerId: number, signText: string)
	state.model.Name = name
	state.model:SetAttribute("OwnerUserId", ownerId)
	setSign(state.model, signText)
	setSlotCount(state, SLOTS.startSlots)
end

-- Claims a free socket's plot, or nil if every one has an owner.
local function claimPlot(name: string, ownerId: number, signText: string): PlotState?
	local index = PlotAllocator.claim(MapService.getSockets(), taken, rng)
	if index == nil then
		return nil
	end
	local state = vacant[index]
	vacant[index] = nil
	setOwner(state, name, ownerId, signText)
	return state
end

-- Clears the owner's things off the plot and frees it for the next player.
local function vacate(state: PlotState)
	state.creatureFolder:ClearAllChildren()
	table.clear(state.creatureModels)
	state.model:SetAttribute(INCOME.PendingAttribute, 0)
	setBaseSkin(state, nil)
	setOwner(state, `Plot_Empty_{state.socket}`, 0, PLOT.VacantSignText)
	vacant[state.socket] = state
	taken[state.socket] = nil
end

local function spawnAtPlot(player: Player, state: PlotState, character: Model)
	-- Roblox places a new character at the hub's SpawnLocation as it parents
	-- it, so move it only after that.
	while not character:IsDescendantOf(Workspace) do
		character.AncestryChanged:Wait()
	end
	local root = character:WaitForChild("HumanoidRootPart", PLOT.StreamTimeoutSeconds)
	local spawnPoint = state.model:FindFirstChild("SpawnPoint", true)
	if root == nil or spawnPoint == nil or not spawnPoint:IsA("BasePart") then
		return
	end
	pcall(function()
		player:RequestStreamAroundAsync(spawnPoint.Position, PLOT.StreamTimeoutSeconds)
	end)
	task.wait()
	if player.Character == character and plots[player] == state then
		character:PivotTo(spawnPoint.CFrame + Vector3.yAxis * PLOT.SpawnHeight)
		SpeedService.teleported(player)
	end
end

-- Moves stashed creatures into any free slots and shows them.
local function refill(player: Player)
	local state = plots[player]
	local data = DataService.getData(player)
	if state == nil or data == nil then
		return
	end
	local moved = DataService.refillFromStash(player, slotCountFor(data))
	for _, record in moved do
		placeCreature(state, player.UserId, record)
	end
	if #moved > 0 then
		creaturesChanged(player)
	end
end

local function loadProfile(player: Player, data: PlayerData)
	local state = plots[player]
	if state == nil then
		return
	end
	applyRebirths(state, player, data)
	for _, record in data.creatures do
		if state.creatureModels[record.uid] == nil then
			placeCreature(state, player.UserId, record)
		end
	end
	refill(player)
end

local function addPlayer(player: Player)
	if plots[player] or player.Parent ~= Players then
		return
	end
	-- No yield up to plots[player]: same-frame joins get different sockets.
	local state = claimPlot(`Plot_{player.UserId}`, player.UserId, `{player.DisplayName}'s Base`)
	if state == nil then
		warn(`[PlotService] no free plot for {player.UserId}`)
		player:Kick(WORLD.ServerFullMessage)
		return
	end
	plots[player] = state
	PlotService.PlotAdded:Fire(player, state.model)

	table.insert(
		state.connections,
		player.CharacterAdded:Connect(function(character)
			spawnAtPlot(player, state, character)
		end)
	)
	if player.Character then
		task.spawn(spawnAtPlot, player, state, player.Character)
	end

	local data = DataService.getData(player)
	if data then
		loadProfile(player, data)
	end
end

local function removePlayer(player: Player)
	-- Save before anything of theirs is taken down.
	DataService.release(player)
	local state = plots[player]
	if state == nil then
		return
	end
	plots[player] = nil
	for _, connection in state.connections do
		connection:Disconnect()
	end
	table.clear(state.connections)
	vacate(state)
end

-- API -------------------------------------------------------------------------

function PlotService.getPlot(player: Player): Model?
	local state = plots[player]
	return if state then state.model else nil
end

-- 0 if the player isn't loaded.
function PlotService.getSlotCount(player: Player): number
	local data = DataService.getData(player)
	return if data then slotCountFor(data) else 0
end

-- The lowest unlocked slot with no creature, or nil if the base is full.
function PlotService.firstFreeSlot(player: Player): number?
	local data = DataService.getData(player)
	return if data then Collection.freeSlot(data.creatures, slotCountFor(data)) else nil
end

local function newRecord(creatureId: string, slot: number, mutation: string?): CreatureRecord
	return {
		uid = HttpService:GenerateGUID(false),
		id = creatureId,
		level = 1,
		xp = 0,
		mutation = mutation,
		slot = slot,
		acquiredAt = os.time(),
	}
end

-- Gives the player a new level-1 creature on their first free slot and
-- shows it on their plot. Returns the record, or nil if the player has no
-- base, no free slot, or the id is unknown. BuyService (2.4b) uses this.
function PlotService.addCreature(
	player: Player,
	creatureId: string,
	mutation: string?
): CreatureRecord?
	local state = plots[player]
	local slot = PlotService.firstFreeSlot(player)
	if state == nil or slot == nil then
		return nil
	end
	local record = newRecord(creatureId, slot, mutation)
	if not DataService.addCreature(player, record) then
		return nil
	end
	placeCreature(state, player.UserId, record)
	creaturesChanged(player)
	return record
end

-- Whether a popped creature has somewhere to go.
function PlotService.hasRoom(player: Player): boolean
	local data = DataService.getData(player)
	if data == nil or plots[player] == nil then
		return false
	end
	return PlotService.firstFreeSlot(player) ~= nil or #data.stash < Config.Collection.StashSize
end

-- A popped creature: onto a free slot, else into the stash. Returns the record
-- (nil if there was no room) and whether it was stashed.
function PlotService.receiveCreature(
	player: Player,
	creatureId: string,
	mutation: string?
): (CreatureRecord?, boolean)
	local placed = PlotService.addCreature(player, creatureId, mutation)
	if placed then
		return placed, false
	end
	local record = newRecord(creatureId, 0, mutation)
	if not DataService.addToStash(player, record) then
		return nil, false
	end
	creaturesChanged(player)
	Moments.report(player, "PlotFull")
	return record, true
end

-- Rebuilds a creature's model where it stands, from its saved record.
local function rebuildCreature(state: PlotState, ownerId: number, record: CreatureRecord)
	local old = state.creatureModels[record.uid]
	local seed = if old then old:GetAttribute(ROAM.SeedAttribute) else nil
	state.creatureModels[record.uid] = nil
	if old then
		old:Destroy()
	end
	placeCreature(state, ownerId, record, if typeof(seed) == "number" then seed else nil)
end

-- A creature reached a new growth stage: swaps in that stage's model if the
-- place has one, and stamps it for the clients' glow (StageController).
function PlotService.showNewStage(player: Player, record: CreatureRecord, oldLevel: number)
	local state = plots[player]
	if state == nil then
		return
	end
	local folder = ServerStorage:FindFirstChild(CREATURE_MODELS_FOLDER)
	local before = CreatureVisuals.findModel(folder, record.id, oldLevel)
	local after = CreatureVisuals.findModel(folder, record.id, record.level)
	if before ~= after and not locked[record.uid] then
		rebuildCreature(state, player.UserId, record)
	end
	local model = state.creatureModels[record.uid]
	if model then
		model:SetAttribute(STAGE.TimeAttribute, Workspace:GetServerTimeNow())
	end
end

-- Whether one of the player's creatures is being carried off right now.
function PlotService.hasLockedCreature(player: Player): boolean
	local data = DataService.getData(player)
	if data then
		for _, record in data.creatures do
			if locked[record.uid] then
				return true
			end
		end
	end
	return false
end

-- Clears the base after a rebirth (the saved data is already reset) and shows
-- what the new rebirth count has earned.
function PlotService.resetForRebirth(player: Player)
	local state = plots[player]
	local data = DataService.getData(player)
	if state == nil or data == nil then
		return
	end
	state.creatureFolder:ClearAllChildren()
	table.clear(state.creatureModels)
	state.model:SetAttribute(INCOME.PendingAttribute, 0)
	applyRebirths(state, player, data)
	creaturesChanged(player)
end

-- Raids (step X1) ----------------------------------------------------------------

-- Marks a creature as being stolen: it cannot be sold or moved until unlocked.
function PlotService.lockCreature(uid: string, on: boolean)
	locked[uid] = if on then true else nil
end

function PlotService.isLocked(uid: string): boolean
	return locked[uid] == true
end

-- Where a base creature is right now, worked out from its roam seed (clients
-- walk it from the same numbers), or nil.
function PlotService.creaturePosition(model: Model): Vector3?
	local seed = model:GetAttribute(ROAM.SeedAttribute)
	local origin = model:GetAttribute(ROAM.OriginAttribute)
	if typeof(seed) ~= "number" or typeof(origin) ~= "CFrame" then
		return nil
	end
	local x, z = RoamPath.sample(CreatureRoam.params, seed, Workspace:GetServerTimeNow())
	return (origin * CFrame.new(x, CREATURE_BODY_HEIGHT, z)).Position
end

-- Adds a decoy (X2): a copy of the player's rarest creature that walks their
-- base like a real one, but is in nobody's save. Only the server knows `uid` is
-- fake. nil if they have no creature to copy.
function PlotService.addDecoy(player: Player, uid: string): Model?
	local state, data = plots[player], DataService.getData(player)
	if state == nil or data == nil then
		return nil
	end
	local best: CreatureRecord? = nil
	local bestOrder = -1
	for _, record in data.creatures do
		local def = Config.Creatures[record.id]
		local order = if def then Config.Rarities[def.rarity].order else -1
		if order > bestOrder then
			best, bestOrder = record, order
		end
	end
	if best == nil then
		return nil
	end
	local copy = table.clone(best)
	copy.uid = uid
	local model = buildCreatureModel(copy, player.UserId)
	if model then
		setRoaming(state, model)
		model.Parent = state.creatureFolder
	end
	return model
end

-- The model of one of the player's base creatures, or nil.
function PlotService.getCreatureModel(player: Player, uid: string): Model?
	local state = plots[player]
	return if state then state.creatureModels[uid] else nil
end

local function growToLevel(model: Model)
	local scale = CreatureVisuals.scaleFor(model, model:GetAttribute("Level") :: number)
	if scale then
		model:ScaleTo(scale)
	end
end

-- Stops the creature roaming so a thief can carry it. It stays the owner's.
function PlotService.detachCreature(owner: Player, uid: string): Model?
	local model = PlotService.getCreatureModel(owner, uid)
	if model then
		CollectionService:RemoveTag(model, ROAM.Tag)
		-- Only clients had grown it until now (GrowthService).
		growToLevel(model)
	end
	return model
end

-- Puts a detached creature back on its owner's plot, roaming again.
function PlotService.reattachCreature(owner: Player, uid: string)
	local state = plots[owner]
	local model = if state then state.creatureModels[uid] else nil
	if state == nil or model == nil then
		return
	end
	for _, part in model:GetDescendants() do
		if part:IsA("BasePart") then
			part.Anchored = true
			part.Massless = false
		end
	end
	growToLevel(model) -- it may have been shrunk to carry
	setRoaming(state, model)
	model.Parent = state.creatureFolder
end

-- Whether one of `from`'s creatures may go to `to` (FriendGift.mayOwn).
function PlotService.mayReceive(from: Player, to: Player, uid: string): boolean
	local fromData, toData = DataService.getData(from), DataService.getData(to)
	if fromData == nil or toData == nil then
		return false
	end
	for _, list in { fromData.creatures, fromData.stash } do
		local index = Collection.find(list, uid)
		if index then
			return FriendGift.mayOwn(list[index], to.UserId, toData.rebirths)
		end
	end
	return false
end

-- Moves a creature from one player to another, keeping its level, growth and
-- mutation. It lands on the new owner's first free slot; false, changing
-- nothing, if they have none or either side is not ready. Ownership changes
-- only here, on the server.
function PlotService.transferCreature(from: Player, to: Player, uid: string): boolean
	local fromState, toState = plots[from], plots[to]
	local fromData, toData = DataService.getData(from), DataService.getData(to)
	if fromState == nil or toState == nil or fromData == nil or toData == nil or from == to then
		return false
	end
	local slot = PlotService.firstFreeSlot(to)
	if slot == nil or not PlotService.mayReceive(from, to, uid) then
		return false
	end
	if Collection.find(fromData.creatures, uid) == nil then
		return false
	end
	local record = DataService.removeCreature(from, uid)
	if record == nil then
		return false
	end
	local original = record.slot
	record.slot = slot
	record.acquiredAt = os.time()
	if not DataService.addCreature(to, record) then
		record.slot = original
		DataService.addCreature(from, record)
		return false
	end
	FriendGift.markLeft(record, from.UserId, fromData.rebirths)
	record.meal = nil -- a stolen creature loses its meal
	local old = fromState.creatureModels[uid]
	fromState.creatureModels[uid] = nil
	if old then
		old:Destroy()
	end
	placeCreature(toState, to.UserId, record)
	creaturesChanged(from)
	creaturesChanged(to)
	refill(from)
	return true
end

-- Whether the player has this creature, on the base or in the stash.
function PlotService.ownsCreature(player: Player, uid: string): boolean
	local data = DataService.getData(player)
	return data ~= nil
		and (Collection.find(data.creatures, uid) or Collection.find(data.stash, uid)) ~= nil
end

-- Gives a creature away, from the base or the stash, just as it is: onto the
-- other's first free slot, else into their stash. It keeps `acquiredAt`, so
-- passing a new Secret around can't keep it safe from thieves. Returns it, or
-- nil, changing nothing, if it is busy, not theirs or there is no room.
function PlotService.giveCreature(from: Player, to: Player, uid: string): CreatureRecord?
	local fromState, toState = plots[from], plots[to]
	local fromData = DataService.getData(from)
	if
		fromState == nil
		or toState == nil
		or fromData == nil
		or from == to
		or locked[uid]
		or not PlotService.mayReceive(from, to, uid)
		or not PlotService.hasRoom(to)
	then
		return nil
	end
	local record = DataService.removeCreature(from, uid)
	if record == nil then
		return nil
	end
	local original = record.slot
	local slot = PlotService.firstFreeSlot(to)
	record.slot = slot or 0
	local moved = if slot
		then DataService.addCreature(to, record)
		else DataService.addToStash(to, record)
	if not moved then
		record.slot = original
		if original > 0 then
			DataService.addCreature(from, record)
		else
			DataService.addToStash(from, record)
		end
		return nil
	end
	FriendGift.markLeft(record, from.UserId, fromData.rebirths)
	if slot then
		placeCreature(toState, to.UserId, record)
	end
	local old = fromState.creatureModels[uid]
	if old then
		fromState.creatureModels[uid] = nil
		old:Destroy()
	end
	creaturesChanged(from)
	creaturesChanged(to)
	refill(from)
	return record
end

-- A creature came to or left the stash some other way (ExpeditionService).
function PlotService.stashChanged(player: Player)
	creaturesChanged(player)
	refill(player)
end

local function paySale(player: Player, def: Types.CreatureDef, value: number)
	DataService.addCash(player, value, "Sell")
	local order = Config.Rarities[def.rarity].order
	GemService.grant(player, order * Config.Gems.SellPerTier, "selling", true)
end

-- Sells a creature that just hatched, if the player asked for that: a full base,
-- its rarity switched on, no mutation, and one they have had before. Returns
-- the cash, or nil if it is to be kept.
function PlotService.autoSell(player: Player, creatureId: string, mutation: string?): number?
	local data = DataService.getData(player)
	local def = Config.Creatures[creatureId]
	if data == nil or def == nil or mutation ~= nil then
		return nil
	end
	local key = COLLECTION.AutoSell[def.rarity]
	local value = Collection.sellValue(def.price, COLLECTION.SellRatio)
	if
		key == nil
		or value == nil
		or (data.settings :: any)[key] ~= true
		or data.discovered[creatureId] == nil
		or PlotService.firstFreeSlot(player) ~= nil
	then
		return nil
	end
	paySale(player, def, value)
	return value
end

-- Sells an owned creature for part of its price, then refills from the stash.
function PlotService.sellCreature(player: Player, uid: string): boolean
	local data = DataService.getData(player)
	local state = plots[player]
	if data == nil or state == nil or locked[uid] then
		return false
	end
	local record: CreatureRecord? = nil
	for _, list in { data.creatures, data.stash } do
		local index = Collection.find(list, uid)
		if index then
			record = list[index]
		end
	end
	local def = if record then Config.Creatures[record.id] else nil
	local value = if def then Collection.sellValue(def.price, Config.Collection.SellRatio) else nil
	if def == nil or value == nil or DataService.removeCreature(player, uid) == nil then
		return false
	end
	paySale(player, def, value)
	local model = state.creatureModels[uid]
	if model then
		state.creatureModels[uid] = nil
		model:Destroy()
	end
	creaturesChanged(player)
	refill(player)
	return true
end

-- Puts a stashed creature on the base (4.5b). On a full base it swaps with the
-- lowest earner, never one the player picks: that would hide a good creature
-- from a thief. One being stolen stays.
function PlotService.placeFromStash(player: Player, uid: string): boolean
	local state = plots[player]
	local data = DataService.getData(player)
	if state == nil or data == nil then
		return false
	end
	local placed, replaced = DataService.placeFromStash(
		player,
		uid,
		slotCountFor(data),
		function(record: CreatureRecord): number?
			return if locked[record.uid]
				then nil
				else Income.creature(record, data.rebirths, WORTH_TABLES)
		end
	)
	if placed == nil then
		return false
	end
	local text = string.format(COLLECTION.PlacedText, Config.Creatures[placed.id].displayName)
	if replaced then
		local model = state.creatureModels[replaced.uid]
		if model then
			state.creatureModels[replaced.uid] = nil
			model:Destroy()
		end
		text = string.format(
			COLLECTION.SwappedText,
			Config.Creatures[placed.id].displayName,
			Config.Creatures[replaced.id].displayName
		)
	end
	placeCreature(state, player.UserId, placed)
	creaturesChanged(player)
	Net.fire(player, "Toast", { text = text })
	return true
end

-- Fuses the creature with others of its kind (Config.Collection.FuseCount in
-- all) into one Gilded one. Any being stolen are left out.
function PlotService.fuseCreatures(player: Player, uid: string): boolean
	local state = plots[player]
	local data = DataService.getData(player)
	if state == nil or data == nil or locked[uid] then
		return false
	end
	local picked: CreatureRecord? = nil
	for _, list in { data.creatures, data.stash } do
		local index = Collection.find(list, uid)
		if index then
			picked = list[index]
		end
	end
	if picked == nil or picked.mutation ~= nil then
		return false
	end
	local kept, used = DataService.fuseCreatures(
		player,
		picked.id,
		function(record: CreatureRecord): boolean
			return not locked[record.uid]
		end
	)
	if kept == nil then
		return false
	end
	for _, record in used do
		local model = state.creatureModels[record.uid]
		if model then
			state.creatureModels[record.uid] = nil
			model:Destroy()
		end
	end
	local mutation = COLLECTION.FuseMutation
	local model = state.creatureModels[kept.uid]
	if model then
		CreatureVisuals.setMutation(model, mutation)
	end
	creaturesChanged(player)
	refill(player)
	Net.fire(player, "Toast", {
		text = string.format(
			COLLECTION.FusedText,
			COLLECTION.FuseCount,
			Config.Creatures[kept.id].displayName,
			mutation,
			tostring(Config.Mutations[mutation].incomeMult)
		),
	})
	Net.fire(player, "Fx", {
		kind = Config.MutationFx.Reveal.FxKind,
		creatureId = kept.id,
		level = kept.level,
		mutation = mutation,
	})
	return true
end

-- After a pass changed the slot count (5.3e).
function PlotService.refreshSlots(player: Player)
	local state = plots[player]
	local data = DataService.getData(player)
	if state and data then
		setSlotCount(state, slotCountFor(data))
		refill(player)
	end
end

-- Buys the next slot upgrade (+slotsPerLevel slots) at its Config price.
-- Returns false and a reason ("NotLoaded", "Max" or "NoCash") if it can't.
-- Called by the Upgrade Shop (3.3c) and the Studio debug command.
function PlotService.tryUpgradeSlots(player: Player): (boolean, string?)
	local state = plots[player]
	local data = DataService.getData(player)
	if state == nil or data == nil then
		return false, "NotLoaded"
	end
	local price = SLOTS.prices[data.upgrades.slots + 1]
	if price == nil or slotCountFor(data) >= SLOTS.maxSlots then
		return false, "Max"
	end
	if not DataService.trySpend(player, price, "Slots") then
		return false, "NoCash"
	end
	DataService.addUpgradeLevel(player, "slots")
	setSlotCount(state, slotCountFor(data))
	refill(player)
	return true, nil
end

-- Studio fill commands (DebugService) -------------------------------------------

-- The arena of the player's plot.
function PlotService.getRidge(player: Player): number?
	local state = plots[player]
	return if state then MapService.getSockets()[state.socket].ridgeId else nil
end

-- Gives the free plots of one arena (nil: every arena) full-size dummy
-- owners, so a full ridge or server can be tested alone. Returns how
-- many were built.
function PlotService.fillWithDummies(ridgeId: number?): number
	-- Mark the other arenas taken while filling, so claimPlot skips them.
	local hidden: { number } = {}
	for index, socket in MapService.getSockets() do
		if ridgeId ~= nil and socket.ridgeId ~= ridgeId and not taken[index] then
			taken[index] = true
			table.insert(hidden, index)
		end
	end

	local built = 0
	while true do
		local number = #dummies + 1
		local state = claimPlot(`Dummy_{number}`, 0, `{PLOT.DebugDummyName} {number}`)
		if state == nil then
			break
		end
		setSlotCount(state, SLOTS.maxSlots)
		table.insert(dummies, state)
		built += 1
	end

	for _, index in hidden do
		taken[index] = nil
	end
	return built
end

-- Empties every dummy plot. Returns how many there were.
function PlotService.clearDummies(): number
	local count = #dummies
	for _, state in dummies do
		vacate(state)
	end
	table.clear(dummies)
	return count
end

-- Lifecycle -------------------------------------------------------------------

function PlotService.init()
	local levels = (SLOTS.maxSlots - SLOTS.startSlots) / SLOTS.slotsPerLevel
	assert(#SLOTS.prices == levels, `[PlotService] Config.Upgrades.Slots needs {levels} prices`)

	local found = ServerStorage:FindFirstChild(PLOT.TemplateName)
	assert(
		found and found:IsA("Model") and found.PrimaryPart,
		`[PlotService] ServerStorage.{PLOT.TemplateName} needs to be a Model with a PrimaryPart:`
			.. " insert assets/bases/BaseTemplate.rbxm"
	)
	template = prepareTemplate(found :: Model)

	plotsFolder = Instance.new("Folder")
	plotsFolder.Name = "Plots"
	plotsFolder.Parent = Workspace

	DataService.ProfileLoaded:Connect(loadProfile)
end

function PlotService.start()
	-- Here, not in init: MapService has read the sockets by now.
	if #MapService.getSockets() == 0 then
		warn("[PlotService] no plot sockets: build the world with assets/world/studio_setup.luau")
		return
	end
	for index in MapService.getSockets() do
		local state = buildPlot(index)
		vacate(state)
		state.model.Parent = plotsFolder
	end
	Players.PlayerAdded:Connect(addPlayer)
	Players.PlayerRemoving:Connect(removePlayer)
	-- Players who joined before start() ran (common in Studio).
	for _, player in Players:GetPlayers() do
		addPlayer(player)
	end
end

return PlotService
