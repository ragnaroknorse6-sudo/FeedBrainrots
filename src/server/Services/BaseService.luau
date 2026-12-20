--!strict
-- Player bases (steps 2.5b, 2.5c). Every plot socket holds a base from server
-- start. When a player's data loads they claim one (PlotAllocator: emptiest
-- arena first); when they leave it is free. Characters spawn at the hub's
-- SpawnLocation, loaded by Roblox.
--
-- Template: ServerStorage.BaseTemplate (step 2.5a, saved in the place and in
-- assets/bases/BaseTemplate.rbxm). It needs slot pads with a SlotIndex
-- attribute 1..10 laid out in 2 rows of 5; pads for slots 11+ are cloned
-- from pads 1..10, two rows further on per 10. Pads may be any shape or
-- rotation (the template uses round cylinder parts): creatures stand on the
-- pad's top along the base's up axis.
-- Other parts: NameSign (its TextLabels show the owner), CollectPad,
-- FoodStandSpot, LaserWall, LockButton, SpawnPoint (used by later steps).
--
-- Plots: MapService's sockets; the base's front faces the socket's front.
--
-- Slots: Config.Upgrades.Slots. Saved creatures are placed on their slot
-- pads, cloned from ServerStorage.Creatures[modelName] (synced from
-- assets/creatures). A creature with no model there yet is a block in its
-- rarity colour; the full creature behaviour comes with CreatureService.

local HttpService = game:GetService("HttpService")
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureVisuals = require(ReplicatedStorage.Shared.CreatureVisuals)
local PlotAllocator = require(ReplicatedStorage.Shared.Math.PlotAllocator)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local MapService = require(ServerScriptService.Server.Services.MapService)

type CreatureRecord = Types.CreatureRecord
type PlayerData = Types.PlayerData

local WORLD = Config.World
local SLOTS = Config.Upgrades.Slots

local CREATURE_MODELS_FOLDER = "Creatures" -- in ServerStorage
local PLACEHOLDER_CREATURE_SIZE = Vector3.new(3, 3, 3)

type BaseState = {
	model: Model,
	plot: number, -- index into MapService.getSockets()
	pads: { [number]: BasePart },
	padTransparency: { [BasePart]: number }, -- template look, restored on unlock
	creatureFolder: Folder,
	creatureModels: { [string]: Model }, -- uid -> model
}

local BaseService = {}

local bases: { [Player]: BaseState } = {}
local plots: { [number]: BaseState } = {} -- every socket's base, owned or free
local claimed: { [number]: boolean } = {} -- socket index -> owned
local rng = Random.new()
local template: Model
local basesFolder: Folder

-- Slots -----------------------------------------------------------------------

local function slotCountFor(data: PlayerData): number
	return math.min(SLOTS.maxSlots, SLOTS.startSlots + SLOTS.slotsPerLevel * data.upgrades.slots)
end

-- Makes pads 1..count usable and hides the rest.
local function ensurePads(state: BaseState, count: number)
	local pads = state.pads
	local first, firstOfRow2 = pads[1], pads[SLOTS.startSlots // 2 + 1]
	local rowStep = if first and firstOfRow2
		then firstOfRow2.Position - first.Position
		else Vector3.zero

	for index = 1, count do
		if pads[index] == nil then
			local source = pads[(index - 1) % SLOTS.startSlots + 1]
			if source == nil then
				warn(
					`[BaseService] template has no pad for SlotIndex {(index - 1) % SLOTS.startSlots + 1}`
				)
				continue
			end
			local block = (index - 1) // SLOTS.startSlots
			local pad = source:Clone()
			pad.Name = `Slot{index}`
			pad:SetAttribute("SlotIndex", index)
			pad.CFrame = source.CFrame + rowStep * 2 * block
			pad.Parent = source.Parent
			pads[index] = pad
			state.padTransparency[pad] = state.padTransparency[source]
		end
	end

	for index, pad in pads do
		local unlocked = index <= count
		pad.Transparency = if unlocked then state.padTransparency[pad] else 1
		pad.CanCollide = unlocked
		pad.CanQuery = unlocked
		pad:SetAttribute("Unlocked", unlocked)
	end
	state.model:SetAttribute("SlotCount", count)
end

-- Creatures -------------------------------------------------------------------

local function buildCreatureModel(record: CreatureRecord, owner: Player): Model?
	local def = Config.Creatures[record.id]
	if def == nil then
		warn(`[BaseService] unknown creature id "{record.id}" (uid {record.uid})`)
		return nil
	end

	local folder = ServerStorage:FindFirstChild(CREATURE_MODELS_FOLDER)
	local source = folder and folder:FindFirstChild(def.modelName)

	local model: Model
	if source and source:IsA("Model") then
		model = source:Clone()
		CreatureVisuals.applyColours(model, record.id)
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
		end
	end

	model.Name = record.id
	model:SetAttribute("Uid", record.uid)
	model:SetAttribute("CreatureId", record.id)
	model:SetAttribute("Level", record.level)
	model:SetAttribute("Mutation", record.mutation)
	model:SetAttribute("OwnerUserId", owner.UserId)
	return model
end

-- The centre of the pad's top face, turned like the base. A rotated pad
-- (a cylinder part lies along its X axis) has its height on another axis,
-- so measure the pad along the base's up axis instead of using its Y.
local function padTopCFrame(state: BaseState, pad: BasePart): CFrame
	local rotation = state.model:GetPivot().Rotation
	local up = rotation.UpVector
	local localUp = pad.CFrame:VectorToObjectSpace(up)
	local size = pad.Size
	local halfHeight = (
		math.abs(localUp.X) * size.X
		+ math.abs(localUp.Y) * size.Y
		+ math.abs(localUp.Z) * size.Z
	) / 2
	return rotation + pad.Position + up * halfHeight
end

local function placeCreature(state: BaseState, owner: Player, record: CreatureRecord)
	local pad = state.pads[record.slot]
	if pad == nil or pad:GetAttribute("Unlocked") ~= true then
		warn(
			`[BaseService] creature {record.uid} is on slot {record.slot}, which {owner.UserId} doesn't have`
		)
		return
	end
	local model = buildCreatureModel(record, owner)
	if model == nil then
		return
	end
	-- Put the bounding box's bottom on the pad top. The pivot (PrimaryPart)
	-- need not be the box centre, so carry the pivot's offset from it.
	local boxCFrame, size = model:GetBoundingBox()
	local pivotFromBox = boxCFrame:ToObjectSpace(model:GetPivot())
	model:PivotTo(padTopCFrame(state, pad) * CFrame.new(0, size.Y / 2, 0) * pivotFromBox)
	model.Parent = state.creatureFolder
	state.creatureModels[record.uid] = model
end

-- Base lifecycle ----------------------------------------------------------------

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

-- The launch pad in the middle of a base.
local function addLaunchPad(base: Model)
	local source = ServerStorage:FindFirstChild(WORLD.PadTemplateName)
	if source == nil or not source:IsA("Model") then
		warn(`[BaseService] no ServerStorage.{WORLD.PadTemplateName}: rebuild the world`)
		return
	end
	local pad = source:Clone()
	pad.Name = "LaunchPad"
	pad:ScaleTo(WORLD.BasePadScale)
	pad:PivotTo(base:GetPivot() * CFrame.new(WORLD.BasePadOffset))
	CollectionService:AddTag(pad, Config.Drop.Launch.PadTag)
	pad.Parent = base
end

-- A free base on socket `plot`, with the starting slots showing.
local function buildPlot(plot: number): BaseState
	local socket = MapService.getSockets()[plot]
	local model = template:Clone()
	model.Name = `Plot_{plot}`
	model:SetAttribute("PlotIndex", plot)
	model:SetAttribute(WORLD.RidgeIdAttribute, socket.ridgeId)
	local lift = WORLD.BasePivotHeight - WORLD.PlotHeight
	model:PivotTo(socket.part.CFrame + Vector3.yAxis * lift)
	setSign(model, WORLD.FreePlotText)
	addLaunchPad(model)

	local creatureFolder = Instance.new("Folder")
	creatureFolder.Name = "Creatures"
	creatureFolder.Parent = model

	local state: BaseState = {
		model = model,
		plot = plot,
		pads = {},
		padTransparency = {},
		creatureFolder = creatureFolder,
		creatureModels = {},
	}
	for _, descendant in model:GetDescendants() do
		local index = descendant:GetAttribute("SlotIndex")
		if descendant:IsA("BasePart") and typeof(index) == "number" then
			state.pads[index] = descendant
			state.padTransparency[descendant] = descendant.Transparency
		end
	end
	ensurePads(state, SLOTS.startSlots)
	model.Parent = basesFolder
	plots[plot] = state
	return state
end

-- Base lifecycle ----------------------------------------------------------------

local function createBase(player: Player, data: PlayerData)
	if bases[player] or player.Parent ~= Players then
		return
	end
	local plot = PlotAllocator.pick(MapService.getSockets(), claimed, rng)
	if plot == nil then
		warn(`[BaseService] no free plot for {player.UserId}`)
		player:Kick(WORLD.ServerFullMessage)
		return
	end

	local state = plots[plot] or buildPlot(plot)
	claimed[plot] = true
	bases[player] = state
	state.model.Name = `Base_{player.UserId}`
	state.model:SetAttribute("OwnerUserId", player.UserId)
	setSign(state.model, `{player.DisplayName}'s Base`)
	ensurePads(state, slotCountFor(data))

	for _, record in data.creatures do
		placeCreature(state, player, record)
	end
end

local function clearBase(player: Player)
	local state = bases[player]
	if state == nil then
		return
	end
	bases[player] = nil
	claimed[state.plot] = nil
	state.model:Destroy()
	buildPlot(state.plot)
end

-- API -------------------------------------------------------------------------

function BaseService.getBase(player: Player): Model?
	local state = bases[player]
	return if state then state.model else nil
end

-- 0 if the player isn't loaded.
function BaseService.getSlotCount(player: Player): number
	local data = DataService.getData(player)
	return if data then slotCountFor(data) else 0
end

-- The lowest unlocked slot with no creature, or nil if the base is full.
function BaseService.firstFreeSlot(player: Player): number?
	local data = DataService.getData(player)
	if data == nil then
		return nil
	end
	local taken: { [number]: true } = {}
	for _, record in data.creatures do
		taken[record.slot] = true
	end
	for slot = 1, slotCountFor(data) do
		if not taken[slot] then
			return slot
		end
	end
	return nil
end

-- Gives the player a new level-1 creature on their first free slot and
-- shows it in their base. Returns the record, or nil if the player has no
-- base, no free slot, or the id is unknown. BuyService (2.4b) uses this.
function BaseService.addCreature(player: Player, creatureId: string): CreatureRecord?
	local state = bases[player]
	local slot = BaseService.firstFreeSlot(player)
	if state == nil or slot == nil then
		return nil
	end
	local record: CreatureRecord = {
		uid = HttpService:GenerateGUID(false),
		id = creatureId,
		level = 1,
		xp = 0,
		mutation = nil,
		slot = slot,
	}
	if not DataService.addCreature(player, record) then
		return nil
	end
	placeCreature(state, player, record)
	return record
end

-- Buys the next slot upgrade (+slotsPerLevel slots) at its Config price.
-- Returns false and a reason ("NotLoaded", "Max" or "NoCash") if it can't.
-- Called by the Upgrade Shop (3.3c) and the Studio debug command.
function BaseService.tryUpgradeSlots(player: Player): (boolean, string?)
	local state = bases[player]
	local data = DataService.getData(player)
	if state == nil or data == nil then
		return false, "NotLoaded"
	end
	local price = SLOTS.prices[data.upgrades.slots + 1]
	if price == nil or slotCountFor(data) >= SLOTS.maxSlots then
		return false, "Max"
	end
	if not DataService.trySpend(player, price) then
		return false, "NoCash"
	end
	DataService.addUpgradeLevel(player, "slots")
	ensurePads(state, slotCountFor(data))
	return true, nil
end

-- Lifecycle -------------------------------------------------------------------

function BaseService.init()
	local levels = (SLOTS.maxSlots - SLOTS.startSlots) / SLOTS.slotsPerLevel
	assert(#SLOTS.prices == levels, `[BaseService] Config.Upgrades.Slots needs {levels} prices`)

	local found = ServerStorage:FindFirstChild("BaseTemplate")
	assert(
		found and found:IsA("Model"),
		"[BaseService] ServerStorage.BaseTemplate is missing: insert assets/bases/BaseTemplate.rbxm"
	)
	template = found :: Model

	basesFolder = Instance.new("Folder")
	basesFolder.Name = "Bases"
	basesFolder.Parent = Workspace

	DataService.ProfileLoaded:Connect(createBase)
end

function BaseService.start()
	-- Here, not in init: MapService has read the sockets by now.
	local sockets = MapService.getSockets()
	if #sockets == 0 then
		warn("[BaseService] no plot sockets: build the world with assets/world/studio_setup.luau")
		return
	end
	for plot = 1, #sockets do
		if plots[plot] == nil then
			buildPlot(plot)
		end
	end
	Players.PlayerRemoving:Connect(clearBase)
end

return BaseService
