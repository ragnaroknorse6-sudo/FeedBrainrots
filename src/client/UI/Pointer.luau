--!strict
-- Shows which way to go: an anime arrow above your head in third person, a small
-- one on the right side of the minimap in first person, and a red map pin over
-- the target in both. One target at a time: the first of
-- Config.Map.Pointer.Priority that has one.
--
--   Pointer.set("Guide", position)  -- nil hides it

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local MapView = require(ReplicatedStorage.Shared.Math.MapView)
local HudScale = require(script.Parent.HudScale)
local Kit = require(script.Parent.Kit)
local Skin = require(script.Parent.Skin)

local LOOK = Config.Map.Pointer
local IMAGES = LOOK.Images
local ARROW = LOOK.Arrow
local PIN = LOOK.Pin
local CUE = LOOK.Cue
local FIRST_PERSON = Config.Weapons.Aim.FirstPersonDistance

-- The top face draws a picture with its top towards -X; the arrow points along -Z.
local PICTURE_TURN = CFrame.Angles(0, -math.pi / 2, 0)
-- The imported meshes point along +Z.
local MESH_TURN = CFrame.Angles(0, math.pi, 0)

local Pointer = {}

local player = Players.LocalPlayer
local targets: { [string]: Vector3 } = {}
local target: Vector3? = nil
local connection: RBXScriptConnection? = nil

local arrow: Model
local streaks: ImageLabel
local anchor: Part -- stands on the target
local pin: BillboardGui
local pinImage: ImageLabel
local ring: ImageLabel
local gui: ScreenGui
local needle: ImageLabel
local heightLabel: TextLabel
local heightShown = 0

local function ghost(parent: Instance, size: Vector3): Part
	local made = Instance.new("Part")
	made.Anchored = true
	made.CanCollide, made.CanTouch, made.CanQuery = false, false, false
	made.CastShadow = false
	made.Transparency = 1
	made.Size = size
	made.Parent = parent
	return made
end

local function picture(parent: Instance, id: number): ImageLabel
	local made = Instance.new("ImageLabel")
	made.BackgroundTransparency = 1
	made.Size = UDim2.fromScale(1, 1)
	made.Image = `rbxassetid://{id}`
	made.Parent = parent
	return made
end

-- A solid arrow pointing along -Z: the painted body, and a dark shell round it
-- whose faces look inwards, so only its rim shows. The streaks lie behind it.
local function buildArrow()
	arrow = Instance.new("Model")
	arrow.Name = "PointerArrow"
	local function solid(meshId: number, textureId: number?, tint: Vector3)
		local part = ghost(arrow, Vector3.one)
		part.Transparency = 0
		part.CFrame = MESH_TURN
		local mesh = Instance.new("SpecialMesh")
		mesh.MeshType = Enum.MeshType.FileMesh
		mesh.MeshId = `rbxassetid://{meshId}`
		if textureId then
			mesh.TextureId = `rbxassetid://{textureId}`
		end
		mesh.VertexColor = tint
		mesh.Scale = ARROW.Scale
		mesh.Parent = part
		return part
	end
	solid(ARROW.BodyMesh, ARROW.BodyTexture, ARROW.BodyTint)
	solid(ARROW.InkMesh, nil, Vector3.one).Color = ARROW.InkColor
	local plate = ghost(arrow, Vector3.new(ARROW.Size, 0.05, ARROW.Size))
	plate.CFrame = CFrame.new(0, 0, ARROW.Size * ARROW.StreakBack) * PICTURE_TURN
	local surface = Instance.new("SurfaceGui")
	surface.Face = Enum.NormalId.Top
	surface.LightInfluence = 0
	surface.ClipsDescendants = true
	surface.CanvasSize = Vector2.one * ARROW.Pixels
	surface.Parent = plate
	streaks = picture(surface, IMAGES.Streaks)
	arrow.WorldPivot = CFrame.identity
end

local function buildPin()
	anchor = ghost(Workspace, Vector3.one)
	anchor.Name = "PointerPin"
	pin = Instance.new("BillboardGui")
	pin.Size = PIN.Size
	pin.SizeOffset = Vector2.new(0, PIN.Ground - 0.5) -- its tip touches the target
	pin.AlwaysOnTop = true
	pin.LightInfluence = 0
	pin.Adornee = anchor
	pin.Enabled = false
	ring = picture(pin, IMAGES.Ring)
	ring.AnchorPoint = Vector2.new(0.5, 0.5)
	ring.Position = UDim2.fromScale(0.5, PIN.Ground)
	pinImage = picture(pin, IMAGES.Pin)
	pinImage.AnchorPoint = Vector2.new(0.5, 1)
	pinImage.Size = UDim2.fromScale(PIN.Share, PIN.Share)
	pinImage.ScaleType = Enum.ScaleType.Fit
	pin.Parent = anchor
end

local function buildCue()
	gui = Kit.gui("Pointer", Config.Map.Mini.Order + 1)
	gui.Enabled = false
	local badge = Kit.frame(gui, UDim2.fromOffset(CUE.Size, CUE.Size), CUE.Color)
	badge.Name = "Cue"
	Skin.border(badge, CUE.RimColor)
	HudScale.place(badge, Vector2.new(1, 0), CUE.Offset, CUE.PhoneScale, CUE.PhoneOffset)
	needle = picture(badge, IMAGES.Arrow)
	needle.Size = UDim2.fromScale(CUE.Needle, CUE.Needle)
	needle.AnchorPoint = Vector2.new(0.5, 0.5)
	needle.Position = UDim2.fromScale(0.5, 0.5)
	heightLabel = Kit.label(
		badge,
		UDim2.fromScale(0.5, 1),
		UDim2.new(1.4, 0, 0, CUE.HeightText + 4),
		CUE.HeightText,
		CUE.HeightColor
	)
	heightLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	heightLabel.TextXAlignment = Enum.TextXAlignment.Center
	gui.Parent = player:WaitForChild("PlayerGui")
end

local function show(arrowOn: boolean, cueOn: boolean, pinOn: boolean)
	arrow.Parent = if arrowOn then Workspace else nil
	gui.Enabled = cueOn
	pin.Enabled = pinOn
end

-- The pin hops; the ring under it spreads each time it lands.
local function animatePin(goal: Vector3)
	anchor.CFrame = CFrame.new(goal)
	local beat = os.clock() * PIN.HopsPerSecond % 1
	local hop = 4 * beat * (1 - beat)
	pinImage.Position = UDim2.fromScale(0.5, PIN.Ground - hop * PIN.HopShare)
	local wide = PIN.RingFrom + (PIN.RingTo - PIN.RingFrom) * beat
	ring.Size = UDim2.fromScale(wide, wide)
	ring.ImageTransparency = beat
end

-- Points at the target, up and down too. Slopes are drawn steeper than they
-- are, or from behind you would see only the arrow's end.
local function animateArrow(at: Vector3, goal: Vector3, camera: Camera)
	local now = os.clock()
	-- Lunges the way it points, then eases back.
	local lunge = (1 - now * ARROW.LungesPerSecond % 1) ^ 3 * ARROW.LungeStuds
	local up = Vector3.new(0, 1, 0)
	local toCamera = camera.CFrame.Position - at
	local back = Vector3.new(toCamera.X, 0, toCamera.Z)
	local ahead = if back.Magnitude > 0.1 then -back.Unit else Vector3.new(0, 0, -1)
	local along = MapView.steepen(goal - at, ahead, ARROW.SlopeGain, ARROW.MaxSlope)
	if back.Magnitude > 0.1 then
		-- Tips everything to the camera by one angle: seen from behind you
		-- can read its face, and higher and lower targets still look so.
		back = back.Unit
		local tip = CFrame.fromAxisAngle(up:Cross(back), math.rad(ARROW.Lean))
		along = tip:VectorToWorldSpace(along)
		up = tip:VectorToWorldSpace(up + back * ARROW.FaceCamera)
	end
	arrow:PivotTo(CFrame.lookAlong(at + along * lunge, along, up))
	local flow = now * ARROW.StreaksPerSecond % 1
	streaks.Position = UDim2.fromScale(0, flow * ARROW.StreakTravel)
	streaks.ImageTransparency = flow
end

-- The badge is flat, so it says how far up or down in words.
local function showHeight(rise: number)
	local studs = if math.abs(rise) < CUE.HeightFrom
		then 0
		else math.round(rise / CUE.HeightStep) * CUE.HeightStep
	if studs ~= heightShown then
		heightShown = studs
		heightLabel.Text = if studs == 0
			then ""
			else string.format(if studs > 0 then CUE.UpText else CUE.DownText, math.abs(studs))
	end
end

local function step()
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	local camera = Workspace.CurrentCamera
	local goal = target
	if goal == nil or camera == nil or root == nil or not root:IsA("BasePart") then
		show(false, false, false)
		return
	end
	animatePin(goal)
	local across = Vector3.new(goal.X - root.Position.X, 0, goal.Z - root.Position.Z)
	local rise = goal.Y - root.Position.Y
	local near = across.Magnitude < LOOK.HideStuds and math.abs(rise) < LOOK.HideHeight
	local first = (camera.CFrame.Position - camera.Focus.Position).Magnitude < FIRST_PERSON
	show(not first and not near, first and not near, true)
	if near then
		return
	elseif first then
		needle.Rotation = MapView.turnTo(camera.CFrame.RightVector, across)
		showHeight(rise)
	else
		animateArrow(root.Position + Vector3.yAxis * ARROW.Height, goal, camera)
	end
end

function Pointer.set(source: string, position: Vector3?)
	targets[source] = position :: any
	target = nil
	for _, name in LOOK.Priority do
		if targets[name] then
			target = targets[name]
			break
		end
	end
	if target and connection == nil then
		if gui == nil then
			buildArrow()
			buildPin()
			buildCue()
		end
		connection = RunService.RenderStepped:Connect(step)
	elseif target == nil and connection then
		connection:Disconnect()
		connection = nil
		show(false, false, false)
	end
end

return Pointer
