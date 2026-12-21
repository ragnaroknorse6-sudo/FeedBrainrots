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
local HATCH = Config.Hatch
local TAU = math.pi * 2

type Visual = {
	model: Model,
	body: BasePart,
	light: PointLight?,
	style: any, -- Config.Bubbles.Auras entry, or nil
	solids: { BasePart }, -- the shell: solid once landed
}

type Falling = {
	visual: Visual,
	payload: Types.CapsuleSpawnedPayload,
	label: TextLabel,
	landed: boolean,
}

local CapsuleController = {}

local falling: { [number]: Falling } = {}
local carried: { [Model]: Visual } = {}
local held: { [Model]: Visual } = {} -- equipped from the bag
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
	local solids: { BasePart } = {}
	local function solid(part: Part): Part
		table.insert(solids, part)
		return part
	end

	-- Egg shell: turquoise upper, yellow lower, pink trim, gold band.
	local body = solid(
		ball(
			piece(model, Vector3.new(size * 0.8, size, size * 0.8), CAPSULE.Color, CFrame.identity)
		)
	)
	solid(
		ball(
			piece(
				model,
				Vector3.new(size * 0.78, size * 0.5, size * 0.78),
				CAPSULE.LowerColor,
				CFrame.new(0, -size * 0.28, 0)
			)
		)
	)
	solid(
		ball(
			piece(
				model,
				Vector3.new(size * 0.84, size * 0.14, size * 0.84),
				CAPSULE.BandColor,
				CFrame.new(0, -size * 0.1, 0)
			)
		)
	)
	solid(
		ball(
			piece(
				model,
				Vector3.new(size * 0.85, size * 0.05, size * 0.85),
				CAPSULE.GoldColor,
				CFrame.new(0, -size * 0.19, 0)
			)
		)
	)
	model.PrimaryPart = body

	-- Gold star emblem with its question mark, and the hanging tag.
	local emblem = ball(
		piece(
			model,
			Vector3.new(size * 0.42, size * 0.42, size * 0.1),
			CAPSULE.GoldColor,
			CFrame.new(0, size * 0.12, -size * 0.4)
		)
	)
	local face = Instance.new("SurfaceGui")
	face.Face = Enum.NormalId.Front
	face.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	face.PixelsPerStud = 50
	face.Parent = emblem
	local mark = Instance.new("TextLabel")
	mark.Size = UDim2.fromScale(1, 1)
	mark.BackgroundTransparency = 1
	mark.Text = "?"
	mark.TextColor3 = CAPSULE.BandColor
	mark.Font = Enum.Font.FredokaOne
	mark.TextScaled = true
	mark.Parent = face
	piece(
		model,
		Vector3.new(size * 0.14, size * 0.2, size * 0.04),
		CAPSULE.TagColor,
		CFrame.new(size * 0.4, -size * 0.34, 0) * CFrame.Angles(0, 0, math.rad(-12))
	)

	if canopy then
		local panels = CAPSULE.CanopyPanels
		local reach = CAPSULE.CanopySize.X / 2
		local rise = CAPSULE.CanopySize.Y
		local slope = math.atan2(rise, reach)
		local length = math.sqrt(reach * reach + rise * rise)
		local width = 2 * math.pi * (reach / 2) / panels * 1.15
		local base = CFrame.new(0, CAPSULE.CanopyHeight, 0)
		for index = 1, panels do
			local turn = base * CFrame.Angles(0, TAU * (index - 1) / panels, 0)
			local colors = CAPSULE.CanopyColors
			piece(
				model,
				Vector3.new(width, CAPSULE.CanopyThickness, length),
				colors[(index - 1) % #colors + 1],
				turn * CFrame.new(0, rise / 2, -reach / 2) * CFrame.Angles(-slope, 0, 0)
			)
			-- A line from the rim of each panel down to the capsule's top.
			local from = Vector3.new(0, size * 0.45, 0)
			local to = (turn * CFrame.new(0, 0, -reach)).Position
			piece(
				model,
				Vector3.new(CAPSULE.CordThickness, CAPSULE.CordThickness, (to - from).Magnitude),
				CAPSULE.CordColor,
				CFrame.lookAt((from + to) / 2, to)
			)
		end
		piece(model, Vector3.one * (size * 0.3), CAPSULE.MetalColor, CFrame.new(0, size * 0.5, 0))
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
	return { model = model, body = body, light = light, style = style, solids = solids }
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
	falling[payload.id] = {
		visual = visual,
		payload = payload,
		label = makeLabel(visual.body),
		landed = false,
	}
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
		-- Solid once it is down: players bump into it instead of walking through.
		if not entry.landed and position == payload.landing then
			entry.landed = true
			for _, part in entry.visual.solids do
				part.CanCollide = true
			end
		end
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

	for character, visual in held do
		local root = character:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") then
			visual.model:PivotTo(root.CFrame * HATCH.HeldOffset)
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
	local equipped = held[character]
	if equipped then
		held[character] = nil
		equipped.model:Destroy()
	end
end

-- The capsule a player has equipped from their bag, drawn at their side.
local function refreshHeld(character: Model)
	local old = held[character]
	if old then
		held[character] = nil
		old.model:Destroy()
	end
	if character:GetAttribute(HATCH.HeldAttribute) == true then
		local aura = character:GetAttribute(HATCH.HeldAuraAttribute)
		held[character] =
			build(if typeof(aura) == "string" then aura else nil, HATCH.HeldScale, false)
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
	for _, name in { HATCH.HeldAttribute, HATCH.HeldAuraAttribute } do
		character:GetAttributeChangedSignal(name):Connect(function()
			refreshHeld(character)
		end)
	end
	character.AncestryChanged:Connect(function()
		if not character:IsDescendantOf(Workspace) then
			dropCarried(character)
		end
	end)
	refreshCarried(character)
	refreshHeld(character)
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
