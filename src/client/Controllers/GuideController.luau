--!strict
-- Leads the player to a place on the map: the pointer (UI/Pointer) and a
-- small sign under the minimap. If the place is on
-- another island it leads to the nearest launch pad you may use first.
--
--   GuideController.go("Waterpark")        -- a Config.Map place, "Home" or "Bubbles"
--   GuideController.goTo("Pin", position)  -- X and Z, in studs

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local LaunchPads = require(ReplicatedStorage.Shared.Util.LaunchPads)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local Icon = require(script.Parent.Parent.UI.Icon)
local Kit = require(script.Parent.Parent.UI.Kit)
local Pointer = require(script.Parent.Parent.UI.Pointer)

local MAP = Config.Map
local LOOK = MAP.Guide
local MINI = MAP.Mini
local HUD = Config.Hud
local COLORS = HUD.Colors

local GuideController = {}

-- Fires when a guide starts or ends.
GuideController.Changed = Signal.new() :: Signal.Signal<>

local player = Players.LocalPlayer
local homeSeen: Vector2? = nil
local target: Vector2? = nil
local nextStop: Vector2? = nil
local run = 0 -- of the current guide
local passed: { Instance } = {} -- what the ground search has looked through
local groundRay = RaycastParams.new()
groundRay.FilterType = Enum.RaycastFilterType.Exclude

local sign: Frame
local nameLabel: TextLabel
local noteLabel: TextLabel

local function rootOf(): BasePart?
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	return if root and root:IsA("BasePart") then root else nil
end

local function flat(position: Vector3): Vector2
	return Vector2.new(position.X, position.Z)
end

local function islandAt(point: Vector2): number?
	for index, island in MAP.Islands do
		if (point - island.position).Magnitude <= island.radius then
			return index
		end
	end
	return nil
end

-- The ground at a point. Looks down through trees and roofs for the surface
-- nearest the island's own height; far off, where nothing has streamed in, that
-- height is the answer.
local function groundAt(point: Vector2): number
	local index = islandAt(point)
	local expected = if index then MAP.Islands[index].height else LOOK.SeaHeight
	local from = Vector3.new(point.X, expected + LOOK.GroundSearch, point.Y)
	local down = Vector3.new(0, -2 * LOOK.GroundSearch, 0)
	local best: number? = nil
	table.clear(passed)
	for _, other in Players:GetPlayers() do
		if other.Character then
			table.insert(passed, other.Character)
		end
	end
	for _ = 1, LOOK.GroundLayers do
		groundRay.FilterDescendantsInstances = passed
		local hit = Workspace:Raycast(from, down, groundRay)
		if hit == nil then
			break
		end
		local height = hit.Position.Y
		if best == nil or math.abs(height - expected) < math.abs(best - expected) then
			best = height
		end
		if hit.Instance == Workspace.Terrain then
			break
		end
		table.insert(passed, hit.Instance)
	end
	return best or expected
end

-- Your base. Remembered, because it may stream out while you are away.
function GuideController.home(): Vector2?
	local plots = Workspace:FindFirstChild("Plots")
	for _, plot in if plots then plots:GetChildren() else {} do
		if plot:IsA("Model") and plot:GetAttribute("OwnerUserId") == player.UserId then
			local at = plot:GetPivot().Position
			if at.Magnitude > 1 then
				homeSeen = flat(at)
			end
			break
		end
	end
	return homeSeen
end

-- Where to walk now, for the maps. Nil when no guide is running.
function GuideController.stop(): Vector2?
	return nextStop
end

function GuideController.target(): Vector2?
	return target
end

local function nearestPad(root: BasePart): Vector3?
	local best: Vector3? = nil
	local bestDistance: number = LOOK.PadRange
	for _, pad in CollectionService:GetTagged(Config.Drop.Launch.PadTag) do
		if not pad:IsA("Model") or not LaunchPads.canUse(pad, player) then
			continue
		end
		local at = pad:GetPivot().Position
		local distance = (flat(at) - flat(root.Position)).Magnitude
		if distance < bestDistance and math.abs(at.Y - root.Position.Y) < LOOK.PadHeight then
			best, bestDistance = at, distance
		end
	end
	return best
end

local function finish()
	run += 1
	target, nextStop = nil, nil
	Pointer.set("Guide", nil)
	sign.Visible = false
	GuideController.Changed:Fire()
end

GuideController.cancel = finish

local function step()
	local root = rootOf()
	local goal = target
	if root == nil or goal == nil then
		Pointer.set("Guide", nil)
		return
	end
	local here = flat(root.Position)
	local distance = (goal - here).Magnitude
	local onto = islandAt(goal)
	local ground = groundAt(goal)
	if distance <= LOOK.ArriveStuds and math.abs(root.Position.Y - ground) <= LOOK.ArriveHeight then
		run += 1
		local mine = run
		Pointer.set("Guide", nil)
		target, nextStop = nil, nil
		noteLabel.Text = LOOK.DoneText
		GuideController.Changed:Fire()
		task.delay(LOOK.DoneSeconds, function()
			if run == mine then
				sign.Visible = false
			end
		end)
		return
	end

	local character = player.Character
	local flying = character ~= nil and character:GetAttribute(Config.Drop.FlyingAttribute) ~= nil
	local pad = if not flying and (onto == nil or onto ~= islandAt(here))
		then nearestPad(root)
		else nil
	local stop = if pad then pad else Vector3.new(goal.X, ground, goal.Y)
	nextStop = flat(stop)
	noteLabel.Text = if pad
		then LOOK.PadText
		else string.format(LOOK.StudsText, math.round(distance))

	Pointer.set("Guide", stop)
end

function GuideController.goTo(name: string, position: Vector2)
	run += 1
	local mine = run
	target = position
	nameLabel.Text = name
	sign.Visible = true
	GuideController.Changed:Fire()
	task.spawn(function()
		while run == mine do
			step()
			task.wait(LOOK.RefreshSeconds)
		end
	end)
end

function GuideController.go(id: string)
	if id == "Home" then
		local home = GuideController.home()
		if home then
			GuideController.goTo(MAP.HomeName, home)
		end
		return
	end
	local root = rootOf()
	local here = if root then flat(root.Position) else Vector2.zero
	local best = nil
	local bestDistance = math.huge
	for _, place in MAP.Places do
		local fits = place.id == id or (id == "Bubbles" and place.ridge ~= nil)
		local distance = (place.position - here).Magnitude
		if fits and distance < bestDistance then
			best, bestDistance = place, distance
		end
	end
	if best then
		GuideController.goTo(best.name, best.position)
	end
end

local function build()
	local gui = Kit.gui("Guide", MINI.Order)
	sign = Kit.frame(gui, UDim2.fromOffset(178, 44), COLORS.Card)
	sign.Name = "Sign"
	sign.AnchorPoint = Vector2.new(1, 0)
	sign.Visible = false
	HudScale.attach(sign)
	nameLabel = Kit.label(sign, UDim2.fromOffset(16, 4), UDim2.new(1, -58, 0, 19), 16)
	noteLabel =
		Kit.label(sign, UDim2.fromOffset(16, 22), UDim2.new(1, -58, 0, 17), 14, COLORS.Muted)
	local close = Kit.button(sign, UDim2.fromOffset(30, 30), COLORS.Soft)
	close.AnchorPoint = Vector2.new(1, 0.5)
	close.Position = UDim2.new(1, -7, 0.5, 0)
	local cross = Icon.new("close", UDim2.fromScale(0.7, 0.7), close)
	cross.AnchorPoint = Vector2.new(0.5, 0.5)
	cross.Position = UDim2.fromScale(0.5, 0.5)
	close.Activated:Connect(finish)
	HudScale.observe(function(compact: boolean, scale: number)
		-- Under the minimap; on big screens under its caption too.
		local below = if compact
			then MINI.PhoneSize + MINI.PhoneOffset.Y + MINI.SignGap
			else MINI.Size + MINI.Offset.Y + MINI.CaptionGap + MINI.CaptionSize * 2.2 + MINI.SignGap
		sign.Position = UDim2.new(1, -HUD.Margin, 0, below * scale)
	end)

	gui.Parent = player:WaitForChild("PlayerGui")
end

function GuideController.start()
	build()
end

return GuideController
