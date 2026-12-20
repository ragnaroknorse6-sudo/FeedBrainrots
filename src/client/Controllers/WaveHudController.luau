--!strict
-- Wave countdown HUD (Bubble Catch part 1, placeholder look). Top centre:
-- the nearest generator's "Next wave in Ns" while waiting,
-- Config.Bubbles.Hud.IncomingText during the windup and the burst, and an
-- arrow turned towards it (pointing up = straight ahead of the camera).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Generators = require(script.Parent.Parent.Bubbles.Generators)
local WaveFeed = require(script.Parent.Parent.Bubbles.WaveFeed)

local HUD = Config.Bubbles.Hud
local FX = Config.Bubbles.GeneratorFx

local WaveHudController = {}

local gui: ScreenGui
local frame: Frame
local label: TextLabel
local arrow: TextLabel
local shownSeconds = -1 -- last number shown, so text changes only when it does
local generators: { [Model]: number } = {} -- model -> GeneratorId

local function nearestGenerator(from: Vector3): (Model?, number)
	local best: Model? = nil
	local bestId = -1
	local bestDistance = math.huge
	for model, id in generators do
		if model.Parent ~= nil then
			local distance = (model:GetPivot().Position - from).Magnitude
			if distance < bestDistance then
				best, bestId, bestDistance = model, id, distance
			end
		end
	end
	return best, bestId
end

local function build()
	gui = Instance.new("ScreenGui")
	gui.Name = "WaveHud"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = false

	frame = Instance.new("Frame")
	frame.Name = "Wave"
	frame.AnchorPoint = Vector2.new(0.5, 0)
	frame.Position = UDim2.new(0.5, 0, 0, HUD.TopOffset)
	frame.Size = UDim2.fromOffset(HUD.LabelSize.X, HUD.LabelSize.Y + HUD.ArrowSize)
	frame.BackgroundTransparency = 1
	frame.Visible = false
	frame.Parent = gui

	label = Instance.new("TextLabel")
	label.Name = "Countdown"
	label.Size = UDim2.fromOffset(HUD.LabelSize.X, HUD.LabelSize.Y)
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.FredokaOne
	label.TextSize = HUD.TextSize
	label.TextColor3 = HUD.TextColor
	label.TextStrokeColor3 = HUD.StrokeColor
	label.TextStrokeTransparency = 0
	label.Text = ""
	label.Parent = frame

	arrow = Instance.new("TextLabel")
	arrow.Name = "Arrow"
	arrow.AnchorPoint = Vector2.new(0.5, 0)
	arrow.Position = UDim2.new(0.5, 0, 0, HUD.LabelSize.Y)
	arrow.Size = UDim2.fromOffset(HUD.ArrowSize, HUD.ArrowSize)
	arrow.BackgroundTransparency = 1
	arrow.Font = Enum.Font.GothamBold
	arrow.TextSize = HUD.ArrowSize
	arrow.TextColor3 = HUD.TextColor
	arrow.TextStrokeColor3 = HUD.StrokeColor
	arrow.TextStrokeTransparency = 0
	arrow.Text = "▲"
	arrow.Parent = frame
end

local function step()
	local camera = Workspace.CurrentCamera
	if camera == nil then
		frame.Visible = false
		return
	end
	local view = camera.CFrame
	local target, id = nearestGenerator(view.Position)
	local wave = WaveFeed.get(id)
	if target == nil or wave == nil then
		frame.Visible = false
		return
	end
	frame.Visible = true
	local now = Workspace:GetServerTimeNow()

	-- Text: countdown until the windup starts, then the incoming message.
	local untilFire = wave.fireAt - now
	local seconds = if untilFire > FX.WindupTime then math.ceil(untilFire) else 0
	if seconds ~= shownSeconds then
		shownSeconds = seconds
		label.Text = if seconds > 0 then `Next wave in {seconds}s` else HUD.IncomingText
	end

	-- Arrow towards the generator, in the camera's flat frame.
	local to = target:GetPivot().Position - view.Position
	local forward = Vector3.new(view.LookVector.X, 0, view.LookVector.Z)
	local right = Vector3.new(view.RightVector.X, 0, view.RightVector.Z)
	arrow.Rotation = math.deg(math.atan2(to:Dot(right), to:Dot(forward)))
end

function WaveHudController.init()
	build()
end

function WaveHudController.start()
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	Generators.observe(function(model, id)
		generators[model] = id
	end)
	RunService.PreRender:Connect(step)
end

return WaveHudController
