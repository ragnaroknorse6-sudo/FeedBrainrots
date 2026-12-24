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

-- Flat pictures lying in the X-Z plane and pointing along -Z. Darker copies
-- underneath give the arrow its thickness.
local function buildArrow()
	arrow = Instance.new("Model")
	arrow.Name = "PointerArrow"
	local function layer(id: number, at: Vector3): ImageLabel
		local plate = ghost(arrow, Vector3.new(ARROW.Size, 0.05, ARROW.Size))
		plate.CFrame = CFrame.new(at) * PICTURE_TURN
		local surface = Instance.new("SurfaceGui")
		surface.Face = Enum.NormalId.Top
		surface.LightInfluence = 0
		surface.ClipsDescendants = true
		surface.CanvasSize = Vector2.one * ARROW.Pixels
		surface.Parent = plate
		return picture(surface, id)
	end
	for index = 1, ARROW.SideLayers do
		local depth = ARROW.Thickness * index / ARROW.SideLayers
		layer(IMAGES.Side, Vector3.new(0, -depth, 0))
	end
	layer(IMAGES.Arrow, Vector3.zero)
	streaks = layer(IMAGES.Streaks, Vector3.new(0, -ARROW.Thickness, ARROW.Size * ARROW.StreakBack))
	arrow.WorldPivot = CFrame.identity
end

local function buildPin()
	anchor = ghost(Workspace, Vector3.one)
	anchor.Name = "PointerPin"
	pin = Instance.new("BillboardGui")
	pin.Size = PIN.Size
	pin.SizeOffset = Vector2.new(0, 0.5) -- stands on the target
	pin.StudsOffsetWorldSpace = Vector3.yAxis * PIN.Height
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

local function animateArrow(at: Vector3, across: Vector3, camera: Camera)
	local now = os.clock()
	local ahead = across.Unit
	-- Lunges the way it points, then eases back.
	local lunge = (1 - now * ARROW.LungesPerSecond % 1) ^ 3 * ARROW.LungeStuds
	-- Its face turns to the camera but never under the arrow, so from behind
	-- you the tip points up the screen.
	local toCamera = camera.CFrame.Position - at
	local back = Vector3.new(toCamera.X, 0, toCamera.Z)
	local up = Vector3.new(0, 1, 0)
	if back.Magnitude > 0.1 then
		up = up:Lerp(back.Unit, ARROW.Lean)
	end
	up = up.Unit
	local along = (ahead - up * ahead:Dot(up)).Unit
	arrow:PivotTo(CFrame.lookAlong(at + along * lunge, along, up))
	local flow = now * ARROW.StreaksPerSecond % 1
	streaks.Position = UDim2.fromScale(0, flow * ARROW.StreakTravel)
	streaks.ImageTransparency = flow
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
	local near = across.Magnitude < LOOK.HideStuds
	local first = (camera.CFrame.Position - camera.Focus.Position).Magnitude < FIRST_PERSON
	show(not first and not near, first and not near, true)
	if near then
		return
	elseif first then
		needle.Rotation = MapView.turnTo(camera.CFrame.RightVector, across)
	else
		animateArrow(root.Position + Vector3.yAxis * ARROW.Height, across, camera)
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
