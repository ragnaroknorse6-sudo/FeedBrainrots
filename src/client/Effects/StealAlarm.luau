--!strict
-- The alarm while someone carries off one of your creatures (step 4.6c): the
-- screen edges pulse red, a siren loops, a message names the thief and a 3D
-- arrow in front of the camera points at them. It ends with the steal (the
-- server clears the thief's CarryCreature attribute).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local UiSound = require(script.Parent.Parent.UI.UiSound)
local Config = require(ReplicatedStorage.Shared.Config)
local Types = require(ReplicatedStorage.Shared.Types)

local STEAL = Config.Steal
local ALARM = STEAL.Alert

local StealAlarm = {}

local gui: ScreenGui
local edges: { Frame } = {}
local message: TextLabel
local arrow: Model
local thief: Player? = nil
local target: Vector3? = nil -- the thief's last known place
local startedAt = 0
local seenCarrying = false
local connection: RBXScriptConnection? = nil

local function stop()
	thief = nil
	target = nil
	gui.Enabled = false
	arrow.Parent = nil
	UiSound.stop(ALARM.Sound)
	if connection then
		connection:Disconnect()
		connection = nil
	end
end

-- The attribute can arrive just after the alert, so its absence only counts
-- once it was seen or the grace time is over.
local function isOver(player: Player, age: number): boolean
	if player.Parent ~= Players or age > ALARM.MaxSeconds then
		return true
	end
	local character = player.Character
	if character and character:GetAttribute(STEAL.CreatureAttribute) ~= nil then
		seenCarrying = true
		return false
	end
	return seenCarrying or age > ALARM.GraceSeconds
end

local function onFrame()
	local player = thief
	local age = os.clock() - startedAt
	if player == nil or isOver(player, age) then
		stop()
		return
	end
	local wave = 0.5 - 0.5 * math.cos(age * 2 * math.pi / ALARM.PulseSeconds)
	for _, edge in edges do
		edge.BackgroundTransparency = 1 - wave * (1 - ALARM.EdgeTransparency)
	end

	-- Far away the thief may be streamed out: keep pointing at the last place.
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if root and root:IsA("BasePart") then
		target = root.Position
	end
	local camera = Workspace.CurrentCamera
	if camera == nil or target == nil then
		arrow.Parent = nil
		return
	end
	local at = camera.CFrame * ALARM.ArrowOffset
	if (target - at).Magnitude > ALARM.ArrowMinDistance then
		arrow:PivotTo(CFrame.lookAt(at, target))
		arrow.Parent = Workspace
	else
		arrow.Parent = nil
	end
end

-- Building -----------------------------------------------------------------------

local function arrowPart(part: BasePart, size: Vector3, cframe: CFrame)
	part.Size = size
	part.CFrame = cframe
	part.Anchored = true
	part.CanCollide, part.CanQuery, part.CanTouch = false, false, false
	part.CastShadow = false
	part.Material = Enum.Material.Neon
	part.Color = STEAL.Highlight
	part.Parent = arrow
end

-- A flat arrow pointing along -Z: a shaft and two wedges as the head.
local function buildArrow()
	local size = ALARM.ArrowSize
	local headLength, shaftLength = size.Z / 2, size.Z / 2
	arrow = Instance.new("Model")
	arrow.Name = "ThiefArrow"
	arrowPart(
		Instance.new("Part"),
		Vector3.new(size.X / 2, size.Y, shaftLength),
		CFrame.new(0, 0, shaftLength / 2)
	)
	local headSize = Vector3.new(size.Y, size.X / 2, headLength)
	for _, side in { 1, -1 } do
		arrowPart(
			Instance.new("WedgePart"),
			headSize,
			CFrame.new(side * size.X / 4, 0, -headLength / 2)
				* CFrame.Angles(0, 0, -side * math.pi / 2)
		)
	end
	arrow.WorldPivot = CFrame.new()
	-- Seen through walls and creatures.
	local glow = Instance.new("Highlight")
	glow.FillColor = STEAL.Highlight
	glow.FillTransparency = 0
	glow.OutlineColor = Color3.new(1, 1, 1)
	glow.Parent = arrow
end

local function buildEdge(anchor: Vector2, size: UDim2, rotation: number)
	local edge = Instance.new("Frame")
	edge.AnchorPoint = anchor
	edge.Position = UDim2.fromScale(anchor.X, anchor.Y)
	edge.Size = size
	edge.BackgroundColor3 = ALARM.FlashColor
	edge.BackgroundTransparency = 1
	edge.BorderSizePixel = 0
	local fade = Instance.new("UIGradient")
	fade.Rotation = rotation
	fade.Transparency = NumberSequence.new(0, 1)
	fade.Parent = edge
	edge.Parent = gui
	table.insert(edges, edge)
end

function StealAlarm.build()
	gui = Instance.new("ScreenGui")
	gui.Name = "RaidAlert"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = ALARM.DisplayOrder
	gui.Enabled = false

	local depth = ALARM.EdgeDepth
	buildEdge(Vector2.new(0, 0), UDim2.fromScale(1, depth), 90)
	buildEdge(Vector2.new(0, 1), UDim2.fromScale(1, depth), -90)
	buildEdge(Vector2.new(0, 0), UDim2.fromScale(depth, 1), 0)
	buildEdge(Vector2.new(1, 0), UDim2.fromScale(depth, 1), 180)

	message = Instance.new("TextLabel")
	message.AnchorPoint = Vector2.new(0.5, 0)
	message.Position = ALARM.MessagePosition
	message.Size = ALARM.MessageSize
	message.BackgroundTransparency = 1
	message.Font = Enum.Font.FredokaOne
	message.TextColor3 = Color3.new(1, 1, 1)
	message.TextStrokeColor3 = ALARM.MessageStroke
	message.TextStrokeTransparency = 0
	message.TextScaled = true
	message.Parent = gui
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	buildArrow()
end

function StealAlarm.start(payload: Types.StealAlertPayload)
	local player = Players:GetPlayerByUserId(payload.thiefId)
	if player == nil then
		return
	end
	thief = player
	target = nil
	startedAt = os.clock()
	seenCarrying = false
	message.Text = `{payload.thiefName} is stealing your {payload.creatureName}!`
	gui.Enabled = true
	UiSound.loop(ALARM.Sound)
	if connection == nil then
		connection = RunService.PreRender:Connect(onFrame)
	end
end

return StealAlarm
