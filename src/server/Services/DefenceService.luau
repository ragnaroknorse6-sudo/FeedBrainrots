--!strict
-- Raid defences (step X2).
--   Foam Hammer: a free Tool. The server handles Tool.Activated itself (no
--     remote), picks targets from its own positions, and knocks them back
--     through the Knockback remote (the target's client owns its body). A hit
--     on a thief carrying a creature sends the creature home. In the bubble
--     race it knocks rivals and their capsules (Config.Defence.Knock).
--   Goo Trap and Decoy Creature: bought with Tear Tokens (DefenceAction intent)
--     and placed at the owner's feet inside their own plot.
--   Tear Tokens: earned when a thief gets away with your creature.
--   Revenge Mark: the thief is marked; the victim is faster near them and has
--     one free steal-back. StealService asks this module; this module never
--     requires StealService.
-- Every number is in Config.Defence.

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Steal = require(ReplicatedStorage.Shared.Math.Steal)
local CapsuleService = require(ServerScriptService.Server.Services.CapsuleService)
local CarryService = require(ServerScriptService.Server.Services.CarryService)
local DataService = require(ServerScriptService.Server.Services.DataService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)
local SpeedService = require(ServerScriptService.Server.Services.SpeedService)
local WantedService = require(ServerScriptService.Server.Services.WantedService)

local DEF = Config.Defence
local HAMMER = DEF.Hammer
local KNOCK = DEF.Knock
local TRAP = DEF.Trap
local DECOY = DEF.Decoy
local REVENGE = DEF.Revenge
local STEAL = Config.Steal
local CARRY = Config.Carry
local PLOT_HEIGHT_MARGIN = 20 -- studs above the plot's box that still count as inside
local GROUND_PROBE = 30

type Placed = { owner: Player, part: BasePart, model: Instance, expiresAt: number }
type Decoy = { owner: Player, model: Model, expiresAt: number }
type Mark = { untilTime: number, gui: BillboardGui? }

local DefenceService = {}

local folder: Folder
local traps: { Placed } = {}
local decoys: { [string]: Decoy } = {} -- uid -> decoy
local swingReadyAt: { [Player]: number } = {}
local immuneUntil: { [Player]: number } = {} -- after a knock
local marks: { [Player]: Mark } = {} -- thief -> mark
local rights: { [Player]: { [number]: number } } = {} -- victim -> thief UserId -> until (server time)
local boosted: { [Player]: boolean } = {}

-- Helpers ----------------------------------------------------------------------

local function rootOf(player: Player): BasePart?
	local character = player.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if humanoid and humanoid.Health > 0 and root and root:IsA("BasePart") then
		return root
	end
	return nil
end

local function toast(player: Player, text: string)
	Net.fire(player, "Toast", { text = text })
end

local function insidePlot(plot: Model, position: Vector3): boolean
	local cf, size = plot:GetBoundingBox()
	local p = cf:PointToObjectSpace(position)
	return math.abs(p.X) <= size.X / 2
		and math.abs(p.Z) <= size.Z / 2
		and p.Y <= size.Y / 2 + PLOT_HEIGHT_MARGIN
		and p.Y >= -size.Y / 2 - PLOT_HEIGHT_MARGIN
end

local function inOwnPlot(player: Player, position: Vector3): boolean
	local plot = PlotService.getPlot(player)
	return plot ~= nil and insidePlot(plot, position)
end

local function carriesCreature(player: Player): boolean
	local character = player.Character
	return character ~= nil and character:GetAttribute(CARRY.Attribute) == STEAL.CarryKind
end

-- Goo ---------------------------------------------------------------------------

-- Freezes the player in place for `seconds`. Anchoring the root on the server
-- holds them even though their client owns the body.
local function stick(player: Player, seconds: number)
	local root = rootOf(player)
	local character = player.Character
	if root == nil or character == nil then
		return
	end
	local untilTime = Workspace:GetServerTimeNow() + seconds
	character:SetAttribute(TRAP.StuckAttribute, untilTime)
	root.Anchored = true
	SpeedService.exempt(player, seconds)
	task.delay(seconds, function()
		if character:GetAttribute(TRAP.StuckAttribute) == untilTime then
			character:SetAttribute(TRAP.StuckAttribute, nil)
			if root.Parent then
				root.Anchored = false
			end
		end
	end)
end

-- Foam Hammer -------------------------------------------------------------------

local function isNew(player: Player): boolean
	local plot = PlotService.getPlot(player)
	local untilTime = if plot then plot:GetAttribute(STEAL.ProtectedAttribute) else nil
	return typeof(untilTime) == "number" and Workspace:GetServerTimeNow() < untilTime
end

local function nearMachine(position: Vector3): boolean
	local flat = Vector2.new(position.X, position.Z)
	for _, place in Config.Map.Places do
		if place.ridge and (place.position - flat).Magnitude <= KNOCK.MachineRadius then
			return true
		end
	end
	return false
end

-- Hits a rival in the bubble race. False if this one may not be knocked.
local function knockRival(player: Player, target: Player, position: Vector3): boolean
	local now = os.clock()
	local character = target.Character
	local carrying = character ~= nil and character:GetAttribute(CARRY.Attribute) ~= nil
	if now < (immuneUntil[target] or 0) or inOwnPlot(target, position) then
		return false
	end
	if not carrying and not nearMachine(position) then
		return false
	end
	if isNew(player) then
		toast(player, KNOCK.NewText)
		return false
	elseif isNew(target) then
		toast(player, string.format(KNOCK.SafeText, target.DisplayName))
		return false
	end
	immuneUntil[target] = now + KNOCK.ImmuneSeconds
	if CapsuleService.knock(target) then
		toast(player, string.format(KNOCK.HitText, target.DisplayName))
		toast(target, string.format(KNOCK.LostText, player.DisplayName))
	end
	return true
end

local function swing(player: Player)
	local now = os.clock()
	if now < (swingReadyAt[player] or 0) then
		return
	end
	swingReadyAt[player] = now + HAMMER.Cooldown
	local root = rootOf(player)
	if root == nil then
		return
	end
	local look = root.CFrame.LookVector
	for _, target in Players:GetPlayers() do
		if target == player then
			continue
		end
		local targetRoot = rootOf(target)
		if targetRoot == nil then
			continue
		end
		local offset = targetRoot.Position - root.Position
		local distance = offset.Magnitude
		if distance > HAMMER.Range or distance < 1e-3 then
			continue
		end
		local direction = offset / distance
		if direction:Dot(look) < HAMMER.ConeDot then
			continue
		end
		local carrying = carriesCreature(target)
		if
			not carrying
			and not inOwnPlot(player, targetRoot.Position)
			and not knockRival(player, target, targetRoot.Position)
		then
			continue -- only thieves, intruders on your own plot, and rivals
		end
		if carrying then
			CarryService.forceDrop(target) -- StealService sends it home
			QuestEvents.report(player, "Defend", 1)
			WantedService.caught(player, target)
			toast(target, `{player.DisplayName} bonked you! The creature went home.`)
		end
		local flat = Vector3.new(direction.X, 0, direction.Z)
		flat = if flat.Magnitude > 1e-3 then flat.Unit else look
		local velocity = flat * HAMMER.KnockbackSpeed + Vector3.new(0, HAMMER.KnockbackUp, 0)
		SpeedService.exempt(target, HAMMER.SpeedExemptSeconds)
		Net.fire(target, "Knockback", { velocity = velocity })
	end
end

local function buildHammer(): Tool
	local tool = Instance.new("Tool")
	tool.Name = HAMMER.ToolName
	tool.CanBeDropped = false
	tool.RequiresHandle = true
	tool:SetAttribute(HAMMER.ToolAttribute, true)
	-- ModelId 0: placeholder foam block until the hammer model exists.
	local handle = Instance.new("Part")
	handle.Name = "Handle"
	handle.Size = HAMMER.HandleSize
	handle.Color = HAMMER.HandleColor
	handle.Material = Enum.Material.SmoothPlastic
	handle.CanCollide = false
	handle.Parent = tool
	return tool
end

local function giveHammer(player: Player)
	-- On a slow join the character can come before the Backpack.
	local backpack = player:WaitForChild("Backpack", HAMMER.BackpackSeconds)
	if backpack == nil then
		return
	end
	for _, child in backpack:GetChildren() do
		if child:IsA("Tool") and child:GetAttribute(HAMMER.ToolAttribute) then
			return
		end
	end
	local tool = buildHammer()
	-- Activated fires on the server for the holder; the tool (and this
	-- connection) is destroyed with the character.
	tool.Activated:Connect(function()
		if tool.Parent == player.Character then
			swing(player)
		end
	end)
	tool.Parent = backpack
end

-- Traps and decoys ----------------------------------------------------------------

local function countFor(owner: Player, list: { [any]: any }): number
	local n = 0
	for _, placed in list do
		if placed.owner == owner then
			n += 1
		end
	end
	return n
end

local function groundAt(root: BasePart): Vector3
	return CarryService.groundUnder(root.Position, GROUND_PROBE)
		or (root.Position - Vector3.new(0, 3, 0))
end

-- ModelId 0: placeholder green disc.
local function placeTrap(owner: Player, ground: Vector3)
	local part = Instance.new("Part")
	part.Name = "GooTrap"
	part.Shape = Enum.PartType.Cylinder
	part.Size = Vector3.new(TRAP.Size.Y, TRAP.Size.X, TRAP.Size.Z)
	part.CFrame = CFrame.new(ground + Vector3.new(0, TRAP.Size.Y / 2, 0))
		* CFrame.Angles(0, 0, math.rad(90))
	part.Color = TRAP.Color
	part.Material = Enum.Material.Neon
	part.Transparency = TRAP.Transparency
	part.Anchored = true
	part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
	part:SetAttribute("OwnerUserId", owner.UserId)
	part.Parent = folder
	table.insert(traps, {
		owner = owner,
		part = part,
		model = part,
		expiresAt = os.clock() + TRAP.LifeSeconds,
	})
end

-- False, placing nothing, with no creature to copy.
local function placeDecoy(owner: Player): boolean
	local uid = HttpService:GenerateGUID(false) -- like a real creature's
	local model = PlotService.addDecoy(owner, uid)
	if model == nil then
		return false
	end
	decoys[uid] = { owner = owner, model = model, expiresAt = os.clock() + DECOY.LifeSeconds }
	return true
end

local ACTIONS: { [string]: boolean } = { trap = true, decoy = true }

local function isAction(payload: unknown): boolean
	return typeof(payload) == "table"
		and typeof((payload :: any).action) == "string"
		and ACTIONS[(payload :: any).action] == true
end

local function onAction(player: Player, payload: any)
	local root = rootOf(player)
	if root == nil or not DataService.isLoaded(player) then
		return
	end
	if not inOwnPlot(player, root.Position) then
		toast(player, "Stand in your own plot to place that.")
		return
	end
	local isTrap = payload.action == "trap"
	local cost = if isTrap then TRAP.Cost else DECOY.Cost
	local max = if isTrap then TRAP.MaxPerPlot else DECOY.MaxPerPlot
	local count = if isTrap then countFor(player, traps) else countFor(player, decoys)
	if count >= max then
		toast(player, `You already have {max} placed.`)
		return
	end
	local data = DataService.getData(player)
	if not isTrap and (data == nil or #data.creatures == 0) then
		toast(player, "You need a creature for the decoy to copy.")
		return
	end
	if not DataService.trySpendTearTokens(player, cost) then
		toast(player, `Needs {cost} Tear Tokens. You earn them when you are robbed.`)
		return
	end
	if isTrap then
		placeTrap(player, groundAt(root))
	elseif placeDecoy(player) then
		toast(player, DECOY.PlacedText)
	else
		DataService.addTearTokens(player, cost)
	end
end

-- Called by StealService for every steal. Returns true if `uid` was a decoy
-- (the steal is used up on it: nothing real is taken).
function DefenceService.tryDecoy(thief: Player, victimId: number, uid: string): boolean
	local decoy = decoys[uid]
	if decoy == nil then
		return false
	end
	local root = rootOf(thief)
	if decoy.owner.UserId ~= victimId or decoy.owner == thief or root == nil then
		return true
	end
	local position = PlotService.creaturePosition(decoy.model)
	if
		position == nil
		or not Steal.inRange(root.Position, position, STEAL.Range, STEAL.ServerMargin)
	then
		return true
	end
	decoys[uid] = nil
	decoy.model:Destroy()
	stick(thief, TRAP.StickSeconds)
	toast(thief, "It was a decoy! You're stuck in goo.")
	toast(decoy.owner, `Your decoy caught {thief.DisplayName}!`)
	return true
end

-- Revenge ---------------------------------------------------------------------------

local function makeBillboard(character: Model): BillboardGui?
	local head = character:FindFirstChild("Head")
	if head == nil or not head:IsA("BasePart") then
		return nil
	end
	local gui = Instance.new("BillboardGui")
	gui.Name = "RevengeMark"
	gui.Size = REVENGE.BillboardSize
	gui.StudsOffset = REVENGE.BillboardOffset
	gui.AlwaysOnTop = true
	gui.Adornee = head
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Text = REVENGE.BillboardText
	label.TextColor3 = REVENGE.BillboardColor
	label.TextStrokeTransparency = 0
	label.TextScaled = true
	label.Font = Enum.Font.FredokaOne
	label.Parent = gui
	gui.Parent = head
	return gui
end

local function showMark(thief: Player)
	local mark = marks[thief]
	local character = thief.Character
	if mark == nil or character == nil then
		return
	end
	if mark.gui then
		mark.gui:Destroy()
	end
	character:SetAttribute(REVENGE.MarkAttribute, mark.untilTime)
	mark.gui = makeBillboard(character)
end

local function clearMark(thief: Player)
	local mark = marks[thief]
	marks[thief] = nil
	if mark and mark.gui then
		mark.gui:Destroy()
	end
	local character = thief.Character
	if character then
		character:SetAttribute(REVENGE.MarkAttribute, nil)
	end
end

-- Called by StealService when a thief delivers a stolen creature.
function DefenceService.onRobbed(victim: Player, thief: Player)
	DataService.addTearTokens(victim, DEF.TokensPerRobbed)
	local untilTime = Workspace:GetServerTimeNow() + REVENGE.MarkSeconds
	marks[thief] = marks[thief] or { untilTime = untilTime, gui = nil }
	marks[thief].untilTime = untilTime
	showMark(thief)
	rights[victim] = rights[victim] or {}
	rights[victim][thief.UserId] = untilTime
	victim:SetAttribute(`{REVENGE.RightPrefix}{thief.UserId}`, untilTime)
	toast(
		victim,
		`+{DEF.TokensPerRobbed} Tear Tokens. {thief.DisplayName} is marked: steal one back for free!`
	)
end

-- True if `stealer` may take one creature back from `owner` for free.
function DefenceService.hasRevenge(stealer: Player, owner: Player): boolean
	local list = rights[stealer]
	local untilTime = if list then list[owner.UserId] else nil
	return untilTime ~= nil and Workspace:GetServerTimeNow() < untilTime
end

function DefenceService.useRevenge(stealer: Player, owner: Player)
	local list = rights[stealer]
	if list then
		list[owner.UserId] = nil
	end
	stealer:SetAttribute(`{REVENGE.RightPrefix}{owner.UserId}`, nil)
end

local function setBoost(victim: Player, on: boolean)
	if (boosted[victim] == true) == on then
		return
	end
	boosted[victim] = if on then true else nil
	local character = victim.Character
	if character then
		character:SetAttribute(REVENGE.BoostAttribute, if on then REVENGE.SpeedBoost else nil)
	end
	SpeedService.refresh(victim)
end

-- Ticks ---------------------------------------------------------------------------

local function checkTraps(now: number)
	for i = #traps, 1, -1 do
		local trap = traps[i]
		if now >= trap.expiresAt or trap.part.Parent == nil then
			trap.part:Destroy()
			table.remove(traps, i)
			continue
		end
		local centre = trap.part.Position
		for _, player in Players:GetPlayers() do
			if player == trap.owner then
				continue
			end
			local root = rootOf(player)
			if root == nil then
				continue
			end
			local offset = root.Position - centre
			local flat = Vector3.new(offset.X, 0, offset.Z).Magnitude
			if flat <= TRAP.TouchRadius and math.abs(offset.Y) <= TRAP.TouchHeight then
				stick(player, TRAP.StickSeconds)
				toast(player, "Goo trap! You're stuck.")
				toast(trap.owner, `Your goo trap caught {player.DisplayName}!`)
				trap.part:Destroy()
				table.remove(traps, i)
				break
			end
		end
	end
	for uid, decoy in decoys do
		if now >= decoy.expiresAt or decoy.model.Parent == nil then
			decoy.model:Destroy()
			decoys[uid] = nil
		end
	end
end

local function checkRevenge()
	local serverNow = Workspace:GetServerTimeNow()
	for thief, mark in marks do
		if serverNow >= mark.untilTime then
			clearMark(thief)
		end
	end
	for victim, list in rights do
		local near = false
		local root = rootOf(victim)
		for thiefId, untilTime in list do
			if serverNow >= untilTime then
				list[thiefId] = nil
				victim:SetAttribute(`{REVENGE.RightPrefix}{thiefId}`, nil)
				continue
			end
			local thief = Players:GetPlayerByUserId(thiefId)
			local thiefRoot = if thief then rootOf(thief) else nil
			if
				root
				and thiefRoot
				and (root.Position - thiefRoot.Position).Magnitude <= REVENGE.BoostRange
			then
				near = true
			end
		end
		setBoost(victim, near)
		if next(list) == nil then
			rights[victim] = nil
			setBoost(victim, false)
		end
	end
end

-- Lifecycle -----------------------------------------------------------------------

local function removeOwned(owner: Player)
	for i = #traps, 1, -1 do
		if traps[i].owner == owner then
			traps[i].part:Destroy()
			table.remove(traps, i)
		end
	end
	for uid, decoy in decoys do
		if decoy.owner == owner then
			decoy.model:Destroy()
			decoys[uid] = nil
		end
	end
end

local function onPlayer(player: Player)
	player.CharacterAdded:Connect(function()
		task.defer(function()
			giveHammer(player)
			if marks[player] then
				showMark(player)
			end
			boosted[player] = nil -- the new character has no boost attribute
		end)
	end)
	if player.Character then
		task.defer(giveHammer, player)
	end
end

function DefenceService.init()
	folder = Instance.new("Folder")
	folder.Name = "Defences"
	folder.Parent = Workspace
	Net.on("DefenceAction", { rate = DEF.Rate, burst = DEF.Burst, validate = isAction }, onAction)
	Players.PlayerAdded:Connect(onPlayer)
	for _, player in Players:GetPlayers() do
		onPlayer(player)
	end
	Players.PlayerRemoving:Connect(function(player: Player)
		removeOwned(player)
		clearMark(player)
		rights[player] = nil
		boosted[player] = nil
		swingReadyAt[player] = nil
		immuneUntil[player] = nil
	end)
end

function DefenceService.start()
	while true do
		task.wait(DEF.CheckSeconds)
		checkTraps(os.clock())
		checkRevenge()
	end
end

return DefenceService
