--!strict
-- Draws mystery capsules (step C4): falling under a small parachute, then
-- resting on the ground, and in the arms of whoever carries one. An aura style
-- is all that shows about what is inside. Server: CapsuleService.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Capsule = require(ReplicatedStorage.Shared.Math.Capsule)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)

local CAPSULE = Config.Capsule
local CARRY = Config.Carry
local TAU = math.pi * 2

type Visual = {
	model: Model,
	body: BasePart,
	light: PointLight?,
	style: any, -- Config.Bubbles.Auras entry, or nil
}

type Falling = {
	visual: Visual,
	payload: Types.CapsuleSpawnedPayload,
	label: TextLabel,
}

local CapsuleController = {}

local falling: { [number]: Falling } = {}
local carried: { [Model]: Visual } = {}
local folder: Folder

local function piece(model: Model, size: Vector3, color: Color3, offset: CFrame): Part
	local part = Instance.new("Part")
	part.Size = size
	part.Color = color
	part.CFrame = offset
	part.Material = Enum.Material.SmoothPlastic
	part.Anchored = true
	part.CanCollide, part.CanQuery, part.CanTouch = false, false, false
	part.CastShadow = false
	part.Parent = model
	return part
end

local function ball(part: Part): Part
	local mesh = Instance.new("SpecialMesh")
	mesh.MeshType = Enum.MeshType.Sphere
	mesh.Parent = part
	return part
end

-- A capsule around the origin, `scale` times its size, with or without a canopy.
local function build(aura: string?, scale: number, canopy: boolean): Visual
	local model = Instance.new("Model")
	model.Name = "Capsule"
	local size = CAPSULE.Size * scale
	local bodySize = Vector3.new(size * 0.75, size, size * 0.75)
	local body = ball(piece(model, bodySize, CAPSULE.Color, CFrame.identity))
	local bandSize = Vector3.new(size * 0.8, size * 0.22, size * 0.8)
	ball(piece(model, bandSize, CAPSULE.BandColor, CFrame.identity))
	model.PrimaryPart = body

	if canopy then
		local top = CFrame.new(0, CAPSULE.CanopyHeight, 0)
		ball(piece(model, CAPSULE.CanopySize, CAPSULE.CanopyColor, top))
		local reach = CAPSULE.CanopySize.X * 0.35
		for _, x in { -reach, reach } do
			local from, to = Vector3.zero, Vector3.new(x, CAPSULE.CanopyHeight, 0)
			local thick = CAPSULE.CordThickness
			piece(
				model,
				Vector3.new(thick, thick, (to - from).Magnitude),
				CAPSULE.CordColor,
				CFrame.lookAt((from + to) / 2, to)
			)
		end
	end

	local style = if aura then (Config.Bubbles.Auras :: any)[aura] else nil
	local light: PointLight? = nil
	if style then
		body.Material = Enum.Material.Neon
		body.Color = style.color
		local made = Instance.new("PointLight")
		made.Color = style.color
		made.Brightness = style.lightBrightness * CAPSULE.GlowBrightnessScale
		made.Range = style.lightRange * CAPSULE.GlowRangeScale
		made.Shadows = false
		made.Parent = body
		light = made
	end
	model.Parent = folder
	return { model = model, body = body, light = light, style = style }
end

local function animateAura(visual: Visual, now: number)
	local style, light = visual.style, visual.light
	if style == nil or light == nil then
		return
	end
	light.Brightness = style.lightBrightness
		* CAPSULE.GlowBrightnessScale
		* (1 + style.pulse * math.sin(TAU * now / style.pulsePeriod))
	if style.hueCycleSeconds > 0 then
		local color = Color3.fromHSV((now / style.hueCycleSeconds) % 1, 0.75, 1)
		light.Color = color
		visual.body.Color = color
	end
end

local function makeLabel(on: BasePart): TextLabel
	local gui = Instance.new("BillboardGui")
	gui.Size = CAPSULE.LabelSize
	gui.StudsOffsetWorldSpace = Vector3.yAxis * (CAPSULE.CanopyHeight + CAPSULE.LabelHeight)
	gui.MaxDistance = CAPSULE.LabelDistance
	gui.AlwaysOnTop = true
	gui.Parent = on
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.TextColor3 = Color3.new(1, 1, 1)
	label.TextStrokeTransparency = 0.3
	label.Font = Enum.Font.FredokaOne
	label.TextScaled = true
	label.Parent = gui
	return label
end

local function remove(id: number)
	local entry = falling[id]
	if entry then
		falling[id] = nil
		entry.visual.model:Destroy()
	end
end

local function onSpawned(payload: Types.CapsuleSpawnedPayload)
	remove(payload.id)
	local visual = build(payload.aura, 1, true)
	falling[payload.id] = { visual = visual, payload = payload, label = makeLabel(visual.body) }
end

local function labelText(payload: Types.CapsuleSpawnedPayload, now: number): string
	local left = math.ceil(payload.claimUntil - now)
	if left <= 0 then
		return "Mystery capsule"
	end
	return if payload.claimerId == Players.LocalPlayer.UserId
		then `Yours! {left}s`
		else `Claimed {left}s`
end

local function update()
	local now = Workspace:GetServerTimeNow()
	for _, entry in falling do
		local payload = entry.payload
		local position = Capsule.positionAt(
			payload.origin,
			payload.landing,
			now - payload.spawnTime,
			CAPSULE.FallSpeed
		)
		local turn = if position == payload.landing
			then CFrame.Angles(0, math.rad(CAPSULE.SpinDegreesPerSecond) * now, 0)
			else CFrame.Angles(
				0,
				0,
				math.rad(CAPSULE.SwayDegrees) * math.sin(TAU * now / CAPSULE.SwaySeconds)
			)
		entry.visual.model:PivotTo(CFrame.new(position) * turn)
		local text = labelText(payload, now)
		if entry.label.Text ~= text then
			entry.label.Text = text
		end
		animateAura(entry.visual, now)
	end

	for character, visual in carried do
		local root = character:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") then
			visual.model:PivotTo(root.CFrame * CAPSULE.CarryOffset)
			animateAura(visual, now)
		end
	end
end

local function dropCarried(character: Model)
	local visual = carried[character]
	if visual then
		carried[character] = nil
		visual.model:Destroy()
	end
end

local function refreshCarried(character: Model)
	dropCarried(character)
	if character:GetAttribute(CARRY.Attribute) == "Capsule" then
		local aura = character:GetAttribute(CARRY.AuraAttribute)
		carried[character] =
			build(if typeof(aura) == "string" then aura else nil, CAPSULE.CarryScale, false)
	end
end

-- The connections go with the character when it is destroyed.
local function addCharacter(character: Model)
	for _, name in { CARRY.Attribute, CARRY.AuraAttribute } do
		character:GetAttributeChangedSignal(name):Connect(function()
			refreshCarried(character)
		end)
	end
	character.AncestryChanged:Connect(function()
		if not character:IsDescendantOf(Workspace) then
			dropCarried(character)
		end
	end)
	refreshCarried(character)
end

local function addPlayer(player: Player)
	player.CharacterAdded:Connect(addCharacter)
	if player.Character then
		addCharacter(player.Character)
	end
end

function CapsuleController.init()
	folder = Instance.new("Folder")
	folder.Name = "Capsules"
	folder.Parent = Workspace
end

function CapsuleController.start()
	Net.listen("CapsuleSpawned", onSpawned)
	Net.listen("CapsuleRemoved", function(payload: Types.CapsuleRemovedPayload)
		remove(payload.id)
	end)
	Players.PlayerAdded:Connect(addPlayer)
	for _, player in Players:GetPlayers() do
		addPlayer(player)
	end
	RunService.PreRender:Connect(update)
end

return CapsuleController
