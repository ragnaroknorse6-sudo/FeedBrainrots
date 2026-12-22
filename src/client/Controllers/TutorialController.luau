--!strict
-- The tutorial arrow (step 3.1): a line from the player to what the current
-- step is about, a marker over it and one line of text. Which step it is comes
-- from the server. The "Steal this?" hint uses the same arrow.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local CreatureInfo = require(script.Parent.Parent.Creatures.CreatureInfo)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)

local TUTORIAL = Config.Tutorial
local HUD = TUTORIAL.Hud
local ARROW = TUTORIAL.Arrow
local STEPS = TUTORIAL.Steps

local TutorialController = {}

local player = Players.LocalPlayer
local step = #STEPS -- finished steps; no arrow until the server says otherwise
local hintOwner: number? = nil
local hintUntil = 0

local label: TextLabel
local anchor: Part -- stands where the arrow points
local beam: Beam
local marker: BillboardGui
local from: Attachment

local function plotOf(userId: number): Model?
	local plots = Workspace:FindFirstChild("Plots")
	for _, plot in if plots then plots:GetChildren() else {} do
		if plot:IsA("Model") and plot:GetAttribute("OwnerUserId") == userId then
			return plot
		end
	end
	return nil
end

local function positionOf(instance: Instance?): Vector3?
	if instance == nil then
		return nil
	elseif instance:IsA("BasePart") then
		return instance.Position
	elseif instance:IsA("Model") then
		return instance:GetPivot().Position
	end
	return nil
end

local function nearest(tag: string, eye: Vector3, accept: ((Instance) -> boolean)?): Vector3?
	local best: Vector3?, distance = nil, math.huge
	for _, instance in CollectionService:GetTagged(tag) do
		local position = if accept == nil or accept(instance) then positionOf(instance) else nil
		if position and (position - eye).Magnitude < distance then
			best, distance = position, (position - eye).Magnitude
		end
	end
	return best
end

local function targetPosition(kind: string, eye: Vector3): Vector3?
	if kind == "Generator" then
		return nearest(Config.Bubbles.Generator.Tag, eye)
	elseif kind == "Creature" then
		return nearest(Config.Plot.Roam.Tag, eye, CreatureInfo.isMine)
	end
	local plot = plotOf(player.UserId)
	local name = if kind == "Pad" then Config.Income.PadName else Config.Lock.ButtonName
	return if plot then positionOf(plot:FindFirstChild(name, true)) else nil
end

local function refresh()
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	local text: string? = nil
	local target: Vector3? = nil
	if root and root:IsA("BasePart") then
		local current = STEPS[step + 1]
		if hintOwner and os.clock() < hintUntil then
			text = TUTORIAL.StealHint.Text
			target = positionOf(plotOf(hintOwner))
		elseif current then
			text = string.format(TUTORIAL.StepText, step + 1, #STEPS, current.text)
			target = targetPosition(current.target, root.Position)
		end
		if from.Parent ~= root then
			from.Parent = root
		end
	end
	label.Visible = text ~= nil
	if text then
		label.Text = text
	end
	beam.Enabled = target ~= nil
	marker.Enabled = target ~= nil
	if target then
		anchor.Position = target
	end
end

local function build()
	local gui = Instance.new("ScreenGui")
	gui.Name = "Tutorial"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = HUD.DisplayOrder
	label = Instance.new("TextLabel")
	label.AnchorPoint = Vector2.new(0.5, 0)
	label.Position = HUD.Position
	label.Size = HUD.Size
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.FredokaOne
	label.TextColor3 = HUD.Color
	label.TextStrokeTransparency = 0
	label.TextScaled = true
	label.Visible = false
	label.Parent = gui

	anchor = Instance.new("Part")
	anchor.Name = "TutorialTarget"
	anchor.Anchored = true
	anchor.CanCollide, anchor.CanTouch, anchor.CanQuery = false, false, false
	anchor.Transparency = 1
	anchor.Size = Vector3.one
	local to = Instance.new("Attachment")
	to.Parent = anchor
	from = Instance.new("Attachment")
	from.Name = "TutorialFrom"

	beam = Instance.new("Beam")
	beam.Attachment0 = from
	beam.Attachment1 = to
	beam.Color = ColorSequence.new(ARROW.Color)
	beam.Width0 = ARROW.Width
	beam.Width1 = ARROW.Width
	beam.Texture = ARROW.Texture
	beam.TextureSpeed = ARROW.TextureSpeed
	beam.FaceCamera = true
	beam.LightInfluence = 0
	beam.Enabled = false
	beam.Parent = anchor

	marker = Instance.new("BillboardGui")
	marker.Size = ARROW.MarkerSize
	marker.StudsOffsetWorldSpace = Vector3.yAxis * ARROW.MarkerHeight
	marker.AlwaysOnTop = true
	marker.Enabled = false
	marker.Adornee = anchor
	local mark = Instance.new("TextLabel")
	mark.Size = UDim2.fromScale(1, 1)
	mark.BackgroundTransparency = 1
	mark.Text = ARROW.MarkerText
	mark.TextColor3 = ARROW.Color
	mark.TextStrokeTransparency = 0
	mark.TextScaled = true
	mark.Parent = marker
	marker.Parent = anchor

	anchor.Parent = Workspace
	gui.Parent = player:WaitForChild("PlayerGui")
end

function TutorialController.start()
	build()
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.tutorialStep then
			step = delta.tutorialStep
		end
	end)
	Net.listen("TutorialHint", function(payload: any)
		hintOwner = payload.ownerId
		hintUntil = os.clock() + TUTORIAL.StealHint.ShowSeconds
	end)
	-- A respawn destroys the attachment with the old character.
	player.CharacterRemoving:Connect(function()
		from.Parent = nil
	end)
	while true do
		task.wait(HUD.RefreshSeconds)
		if STEPS[step + 1] or hintOwner or label.Visible then
			refresh()
			if hintOwner and os.clock() >= hintUntil then
				hintOwner = nil
				refresh()
			end
		end
	end
end

return TutorialController
