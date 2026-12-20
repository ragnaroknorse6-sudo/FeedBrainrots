--!strict
-- Player plots (steps W4, W5, 2.5c). A joining player claims a free socket
-- (PlotAllocator: emptiest arena first) and gets a copy of
-- ServerStorage.BaseTemplate on it, with their name on the sign; they spawn at
-- its SpawnPoint. Their saved creatures appear once the profile loads. When
-- they leave, the profile is saved, the plot dissolves and the socket is free.
-- With no free socket the player is kicked with Config.World.ServerFullMessage.
--
-- Template (step 2.5a, saved in the place and in assets/bases/
-- BaseTemplate.rbxm): a PrimaryPart, slot pads with a SlotIndex attribute, a
-- SpawnPoint and a NameSign with TextLabels. Also CollectPad, FoodStandSpot,
-- LaserWall and LockButton, used by later steps. Pads may be any shape or
-- rotation (the template uses round cylinder parts): creatures stand on the
-- pad's top along the plot's up axis. The pads are laid out from Config.Plot,
-- which also scales the template to fit the 60x60 socket.
--
-- Slots: Config.Upgrades.Slots. Creatures are cloned from
-- ServerStorage.Creatures[modelName] (synced from assets/creatures). A creature
-- with no model there yet is a block in its rarity colour; the full creature
-- behaviour comes with CreatureService.

local HttpService = game:GetService("HttpService")
local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local ServerStorage = game:GetService("ServerStorage")
local TweenService = game:GetService("TweenService")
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
local PLOT = Config.Plot
local SLOTS = Config.Upgrades.Slots

local CREATURE_MODELS_FOLDER = "Creatures" -- in ServerStorage
local PLACEHOLDER_CREATURE_SIZE = Vector3.new(3, 3, 3)

type PlotState = {
	model: Model,
	socket: number, -- index into MapService.getSockets()
	pads: { [number]: BasePart },
	padTransparency: { [BasePart]: number }, -- template look, restored on unlock
	creatureFolder: Folder,
	creatureModels: { [string]: Model }, -- uid -> model
	connections: { RBXScriptConnection },
}

local PlotService = {}

local plots: { [Player]: PlotState } = {}
local dummies: { PlotState } = {} -- Studio fill commands, owned by nobody
local dissolving: { [number]: Model } = {} -- socket index -> plot fading out
local taken: { [number]: boolean } = {} -- socket index -> has a plot
local rng = Random.new()
local template: Model
local plotsFolder: Folder

-- Slots -----------------------------------------------------------------------

local function slotCountFor(data: PlayerData): number
	return math.min(SLOTS.maxSlots, SLOTS.startSlots + SLOTS.slotsPerLevel * data.upgrades.slots)
end

-- Shows pads 1..count and hides the rest.
local function setSlotCount(state: PlotState, count: number)
	for index, pad in state.pads do
		local unlocked = index <= count
		pad.Transparency = if unlocked then state.padTransparency[pad] else 1
		pad.CanCollide = unlocked
		pad.CanQuery = unlocked
		pad:SetAttribute("Unlocked", unlocked)
	end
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
	model:SetAttribute("OwnerUserId", ownerId)
	return model
end

-- The centre of the pad's top face, turned like the plot. A rotated pad
-- (a cylinder part lies along its X axis) has its height on another axis,
-- so measure the pad along the plot's up axis instead of using its Y.
local function padTopCFrame(state: PlotState, pad: BasePart): CFrame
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

local function placeCreature(state: PlotState, ownerId: number, record: CreatureRecord)
	local pad = state.pads[record.slot]
	if pad == nil or pad:GetAttribute("Unlocked") ~= true then
		warn(
			`[PlotService] creature {record.uid} is on slot {record.slot}, which {ownerId} doesn't have`
		)
		return
	end
	local model = buildCreatureModel(record, ownerId)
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

-- Template ----------------------------------------------------------------------

-- Where slot `index` goes, relative to the template's pivot: row by row from
-- the back, in mirrored pairs from the middle aisle outwards.
local function slotPosition(index: number): Vector3
	local columns = PLOT.SlotColumnsX
	local zeroBased = index - 1
	local row = zeroBased // (#columns * 2)
	local inRow = zeroBased % (#columns * 2)
	local side = if inRow % 2 == 0 then -1 else 1
	return Vector3.new(side * columns[inRow // 2 + 1], PLOT.SlotHeight, PLOT.SlotRowsZ[row + 1])
end

-- A copy of the saved template with every slot pad in place, at plot scale.
local function prepareTemplate(source: Model): Model
	local model = source:Clone()
	local pivot = model:GetPivot()
	local pads: { [number]: BasePart } = {}
	for _, descendant in model:GetDescendants() do
		if descendant:IsA("BasePart") then
			descendant.Anchored = true
			local index = descendant:GetAttribute("SlotIndex")
			if typeof(index) == "number" then
				pads[index] = descendant
			end
		end
	end
	local first = pads[1]
	assert(first, "[PlotService] the template needs a pad with SlotIndex 1")

	for index = 1, SLOTS.maxSlots do
		local pad = pads[index]
		if pad == nil then
			pad = first:Clone()
			pad.Name = `Slot{index}`
			pad:SetAttribute("SlotIndex", index)
			pad.Parent = first.Parent
		end
		local rotation = pivot:ToObjectSpace(pad.CFrame).Rotation
		pad.CFrame = pivot * CFrame.new(slotPosition(index)) * rotation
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

-- The launch pad in the middle of a plot.
local function addLaunchPad(plot: Model)
	local source = ServerStorage:FindFirstChild(WORLD.PadTemplateName)
	if source == nil or not source:IsA("Model") then
		warn(`[PlotService] no ServerStorage.{WORLD.PadTemplateName}: rebuild the world`)
		return
	end
	local pad = source:Clone()
	pad.Name = "LaunchPad"
	pad:ScaleTo(WORLD.BasePadScale)
	pad:PivotTo(plot:GetPivot() * CFrame.new(WORLD.BasePadOffset))
	CollectionService:AddTag(pad, Config.Drop.Launch.PadTag)
	pad.Parent = plot
end

-- Claims a socket and builds a plot on it, or nil if every socket has one.
local function createPlot(name: string, ownerId: number, signText: string): PlotState?
	local sockets = MapService.getSockets()
	local index = PlotAllocator.claim(sockets, taken, rng)
	if index == nil then
		-- A plot still fading out gives up its socket at once.
		local freed, fading = next(dissolving)
		if freed == nil or fading == nil then
			return nil
		end
		fading:Destroy()
		dissolving[freed] = nil
		taken[freed] = nil
		index = PlotAllocator.claim(sockets, taken, rng)
	end
	if index == nil then
		return nil
	end

	local socket = sockets[index]
	local model = template:Clone()
	model.Name = name
	model:SetAttribute("PlotIndex", index)
	model:SetAttribute("OwnerUserId", ownerId)
	model:SetAttribute(WORLD.RidgeIdAttribute, socket.ridgeId)
	local lift = WORLD.BasePivotHeight - WORLD.PlotHeight
	model:PivotTo(socket.part.CFrame + Vector3.yAxis * lift)
	setSign(model, signText)
	addLaunchPad(model)

	local creatureFolder = Instance.new("Folder")
	creatureFolder.Name = "Creatures"
	creatureFolder.Parent = model

	local state: PlotState = {
		model = model,
		socket = index,
		pads = {},
		padTransparency = {},
		creatureFolder = creatureFolder,
		creatureModels = {},
		connections = {},
	}
	for _, descendant in model:GetDescendants() do
		local slot = descendant:GetAttribute("SlotIndex")
		if descendant:IsA("BasePart") and typeof(slot) == "number" then
			state.pads[slot] = descendant
			state.padTransparency[descendant] = descendant.Transparency
		end
	end
	setSlotCount(state, SLOTS.startSlots)
	model.Parent = plotsFolder
	return state
end

-- Fades the plot out, then destroys it and frees its socket.
local function dissolve(state: PlotState)
	local model, socket = state.model, state.socket
	dissolving[socket] = model
	local info = TweenInfo.new(PLOT.DissolveSeconds, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
	for _, descendant in model:GetDescendants() do
		if descendant:IsA("BasePart") then
			descendant.CanQuery = false
			TweenService:Create(descendant, info, { Transparency = 1 }):Play()
		elseif descendant:IsA("SurfaceGui") or descendant:IsA("BillboardGui") then
			descendant.Enabled = false
		elseif descendant:IsA("Model") then
			-- No launching from a plot that is going away.
			CollectionService:RemoveTag(descendant, Config.Drop.Launch.PadTag)
		end
	end
	task.delay(PLOT.DissolveSeconds, function()
		-- createPlot may have taken the socket early.
		if dissolving[socket] == model then
			dissolving[socket] = nil
			taken[socket] = nil
			model:Destroy()
		end
	end)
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
	end
end

local function loadProfile(player: Player, data: PlayerData)
	local state = plots[player]
	if state == nil then
		return
	end
	setSlotCount(state, slotCountFor(data))
	for _, record in data.creatures do
		if state.creatureModels[record.uid] == nil then
			placeCreature(state, player.UserId, record)
		end
	end
end

local function addPlayer(player: Player)
	if plots[player] or player.Parent ~= Players then
		return
	end
	-- No yield up to plots[player]: same-frame joins get different sockets.
	local state = createPlot(`Plot_{player.UserId}`, player.UserId, `{player.DisplayName}'s Base`)
	if state == nil then
		warn(`[PlotService] no free plot for {player.UserId}`)
		player:Kick(WORLD.ServerFullMessage)
		return
	end
	plots[player] = state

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
	dissolve(state)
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
	if data == nil then
		return nil
	end
	local used: { [number]: true } = {}
	for _, record in data.creatures do
		used[record.slot] = true
	end
	for slot = 1, slotCountFor(data) do
		if not used[slot] then
			return slot
		end
	end
	return nil
end

-- Gives the player a new level-1 creature on their first free slot and
-- shows it on their plot. Returns the record, or nil if the player has no
-- base, no free slot, or the id is unknown. BuyService (2.4b) uses this.
function PlotService.addCreature(player: Player, creatureId: string): CreatureRecord?
	local state = plots[player]
	local slot = PlotService.firstFreeSlot(player)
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
	placeCreature(state, player.UserId, record)
	return record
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
	if not DataService.trySpend(player, price) then
		return false, "NoCash"
	end
	DataService.addUpgradeLevel(player, "slots")
	setSlotCount(state, slotCountFor(data))
	return true, nil
end

-- Studio fill commands (DebugService) -------------------------------------------

-- The arena of the player's plot.
function PlotService.getRidge(player: Player): number?
	local state = plots[player]
	return if state then MapService.getSockets()[state.socket].ridgeId else nil
end

-- Fills the free sockets of one arena (nil: every arena) with full-size
-- ownerless plots, so a full ridge or server can be tested alone. Returns how
-- many were built.
function PlotService.fillWithDummies(ridgeId: number?): number
	-- Mark the other arenas taken while filling, so createPlot skips them.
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
		local state = createPlot(`Dummy_{number}`, 0, `{PLOT.DebugDummyName} {number}`)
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

-- Dissolves every dummy plot. Returns how many there were.
function PlotService.clearDummies(): number
	local count = #dummies
	for _, state in dummies do
		dissolve(state)
	end
	table.clear(dummies)
	return count
end

-- Lifecycle -------------------------------------------------------------------

function PlotService.init()
	local levels = (SLOTS.maxSlots - SLOTS.startSlots) / SLOTS.slotsPerLevel
	assert(#SLOTS.prices == levels, `[PlotService] Config.Upgrades.Slots needs {levels} prices`)
	local capacity = #PLOT.SlotRowsZ * #PLOT.SlotColumnsX * 2
	assert(capacity >= SLOTS.maxSlots, `[PlotService] Config.Plot lays out only {capacity} slots`)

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
	Players.PlayerAdded:Connect(addPlayer)
	Players.PlayerRemoving:Connect(removePlayer)
	-- Players who joined before start() ran (common in Studio).
	for _, player in Players:GetPlayers() do
		addPlayer(player)
	end
end

return PlotService
