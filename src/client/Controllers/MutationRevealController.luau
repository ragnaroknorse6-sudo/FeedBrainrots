--!strict
-- The mutation reveal (step 4.6d): when one of your creatures mutates, the
-- screen dims, the creature spins in its new colours and the mutation's name
-- shows. Nothing here takes input: taps and clicks go through.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local Config = require(ReplicatedStorage.Shared.Config)
local CreatureVisuals = require(ReplicatedStorage.Shared.CreatureVisuals)
local Net = require(ReplicatedStorage.Shared.Net)

local FX = Config.MutationFx
local REVEAL = FX.Reveal

local MutationRevealController = {}

local dim: Frame
local viewport: ViewportFrame
local camera: Camera
local title: TextLabel
local subtitle: TextLabel
local model: Model? = nil
local spin: RBXScriptConnection? = nil
local use = 0

local function isFace(name: string): boolean
	for _, prefix in FX.KeepPrefixes do
		if name:sub(1, #prefix) == prefix then
			return true
		end
	end
	return false
end

-- Tints a copy of the creature the way MutationController tints the real one.
-- Highlights and particles don't draw in a ViewportFrame.
local function paint(copy: Model, look: any)
	for _, part in copy:GetDescendants() do
		if part:IsA("BasePart") and not isFace(part.Name) then
			part.Color = part.Color:Lerp(look.color, look.blend)
			part.Reflectance = look.reflectance
			if look.material then
				part.Material = look.material
			end
		end
	end
end

local function hide()
	if spin then
		spin:Disconnect()
		spin = nil
	end
	if model then
		model:Destroy()
		model = nil
	end
	viewport.Visible, title.Visible, subtitle.Visible = false, false, false
	TweenService:Create(dim, TweenInfo.new(REVEAL.FadeSeconds), { BackgroundTransparency = 1 })
		:Play()
end

local function showModel(creatureId: string, look: any)
	local folder = ReplicatedStorage:FindFirstChild(Config.Bubbles.CreatureModelsFolder)
	local source = if folder
		then folder:FindFirstChild(Config.Creatures[creatureId].modelName)
		else nil
	if source == nil or not source:IsA("Model") then
		return
	end
	local copy = source:Clone()
	CreatureVisuals.applyColours(copy, creatureId)
	paint(copy, look)
	copy.Parent = viewport
	model = copy
	local box, size = copy:GetBoundingBox()
	local back = size.Magnitude / 2 / math.tan(math.rad(REVEAL.CameraFov / 2))
	local angle = 0
	spin = RunService.PreRender:Connect(function(dt: number)
		angle += math.rad(REVEAL.SpinDegreesPerSecond) * dt
		local direction = CFrame.Angles(0, angle, 0) * REVEAL.CameraDirection.Unit
		camera.CFrame = CFrame.lookAt(box.Position + direction * back, box.Position)
	end)
end

local function reveal(creatureId: string, mutation: string)
	local look = FX.Looks[mutation]
	local def = Config.Creatures[creatureId]
	if look == nil or def == nil then
		return
	end
	hide()
	use += 1
	local mine = use
	showModel(creatureId, look)
	-- Baked textures ignore part colours, so tint the picture a little too.
	viewport.ImageColor3 = Color3.new(1, 1, 1):Lerp(look.color, REVEAL.ImageTint)
	title.Text = mutation:upper()
	title.TextColor3 = (Config.Collection.MutationColors :: any)[mutation]
	subtitle.Text = string.format(
		REVEAL.SubtitleText,
		def.displayName,
		tostring(Config.Mutations[mutation].incomeMult)
	)
	viewport.Visible, title.Visible, subtitle.Visible = true, true, true
	ButtonFx.pop(title)
	TweenService:Create(dim, TweenInfo.new(REVEAL.FadeSeconds), {
		BackgroundTransparency = REVEAL.DimTransparency,
	}):Play()
	task.delay(REVEAL.Seconds, function()
		if use == mine then
			hide()
		end
	end)
end

local function label(name: string, position: number, height: number): TextLabel
	local made = Instance.new("TextLabel")
	made.Name = name
	made.AnchorPoint = Vector2.new(0.5, 0.5)
	made.Position = UDim2.fromScale(0.5, position)
	made.Size = UDim2.fromScale(0.8, height)
	made.BackgroundTransparency = 1
	made.TextColor3 = Color3.new(1, 1, 1)
	made.TextStrokeTransparency = 0
	made.Font = Enum.Font.FredokaOne
	made.TextScaled = true
	made.Visible = false
	return made
end

function MutationRevealController.start()
	local gui = Instance.new("ScreenGui")
	gui.Name = "MutationReveal"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = REVEAL.DisplayOrder

	dim = Instance.new("Frame")
	dim.Name = "Dim"
	dim.Size = UDim2.fromScale(1, 1)
	dim.BackgroundColor3 = Color3.new()
	dim.BackgroundTransparency = 1
	dim.BorderSizePixel = 0
	dim.Parent = gui

	viewport = Instance.new("ViewportFrame")
	viewport.AnchorPoint = Vector2.new(0.5, 0.5)
	viewport.Position = UDim2.fromScale(0.5, 0.42)
	viewport.Size = UDim2.fromScale(0.5, 0.5)
	viewport.SizeConstraint = Enum.SizeConstraint.RelativeYY
	viewport.BackgroundTransparency = 1
	viewport.Visible = false
	camera = Instance.new("Camera")
	camera.FieldOfView = REVEAL.CameraFov
	camera.Parent = viewport
	viewport.CurrentCamera = camera
	viewport.Parent = gui

	title = label("Title", 0.73, 0.11)
	title.Parent = gui
	subtitle = label("Subtitle", 0.82, 0.05)
	subtitle.Parent = gui
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

	Net.listen("Fx", function(payload: any)
		if
			payload.kind == REVEAL.FxKind
			and typeof(payload.creatureId) == "string"
			and typeof(payload.mutation) == "string"
		then
			reveal(payload.creatureId, payload.mutation)
		end
	end)
end

return MutationRevealController
