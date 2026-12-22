--!strict
-- Throwing food (step 2.6c). Hold a Food tool (the server puts one in your
-- Backpack for each food you carry) and click, or tap on mobile, where you
-- want it to go. This sends only the aim to the server (ThrowFood); the server
-- flies the food and decides hits. The little ball you see fly is cosmetic and
-- follows the same arc. Server: FeedService.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local UiSound = require(script.Parent.Parent.UI.UiSound)
local Config = require(ReplicatedStorage.Shared.Config)
local FeedMath = require(ReplicatedStorage.Shared.Math.Feed)
local FoodModels = require(ReplicatedStorage.Shared.FoodModels)
local Net = require(ReplicatedStorage.Shared.Net)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)

local FEED = Config.Feed
local HUD = FEED.Hud
local BUTTON = FEED.ThrowButton
local SPLAT = FEED.Splat
local player = Players.LocalPlayer

type Ball = { foodId: string, part: BasePart, trail: Trail }

type Flight = {
	ball: Ball,
	origin: Vector3,
	velocity: Vector3,
	age: number,
	last: Vector3,
}

local splatFade = TweenInfo.new(SPLAT.Seconds, Enum.EasingStyle.Quart, Enum.EasingDirection.In)

local FoodController = {}

local label: TextLabel
local characterTrove = Trove.new()
local flights: { Flight } = {}
local spare: { [string]: { Ball } } = {} -- by food, those not in the air
local splats: { Part } = {}
local nextSplat = 0
local throwButton: TextButton
local lastThrow = -math.huge
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude

-- The Food tool in the character's hands, if any.
local function equippedTool(): Tool?
	local character = player.Character
	if character == nil then
		return nil
	end
	for _, child in character:GetChildren() do
		if child:IsA("Tool") and child:GetAttribute(FEED.ToolFoodAttribute) ~= nil then
			return child
		end
	end
	return nil
end

local function refreshHud()
	local tool = equippedTool()
	throwButton.Visible = tool ~= nil
		and UserInputService.PreferredInput == Enum.PreferredInput.Touch
	if tool == nil then
		label.Visible = false
		return
	end
	local count = tool:GetAttribute(FEED.ToolCountAttribute)
	local food = Config.Foods[tool:GetAttribute(FEED.ToolFoodAttribute) :: any]
	label.Text = `{if food then food.displayName else tool.Name}  x{if typeof(count)
			== "number"
		then count
		else 0}`
	label.Visible = true
end

-- Flight visuals --------------------------------------------------------------

local function ghost(): Part
	local part = Instance.new("Part")
	part.Material = Enum.Material.SmoothPlastic
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.CastShadow = false
	return part
end

local function makeBall(foodId: string): Ball
	local part = FoodModels.make(foodId)
	part.Anchored = true
	part.CastShadow = false
	local top, bottom = Instance.new("Attachment"), Instance.new("Attachment")
	top.Position = Vector3.yAxis * (FEED.HandleSize.Y / 2)
	bottom.Position = -top.Position
	top.Parent, bottom.Parent = part, part
	local trail = Instance.new("Trail")
	trail.Attachment0, trail.Attachment1 = top, bottom
	trail.Lifetime = FEED.Trail.Seconds
	trail.Transparency = NumberSequence.new(FEED.Trail.Transparency, 1)
	trail.LightInfluence = 0
	trail.Parent = part
	trail.Color = ColorSequence.new(FEED.HandleColors[foodId] or FEED.DefaultHandleColor)
	return { foodId = foodId, part = part, trail = trail }
end

-- Whether food that hit this was eaten rather than spilled: a creature or the boss.
local function isTarget(instance: Instance): boolean
	local at: Instance? = instance
	while at and at ~= Workspace do
		if
			CollectionService:HasTag(at, Config.Plot.Roam.Tag)
			or at.Name == Config.Boss.ModelName
		then
			return true
		end
		at = at.Parent
	end
	return false
end

-- A flat blob of the food's colour, reused in turn.
local function splat(hit: RaycastResult, color: Color3)
	nextSplat = nextSplat % SPLAT.Pool + 1
	local part = splats[nextSplat]
	if part == nil then
		part = ghost()
		part.Shape = Enum.PartType.Cylinder
		part.Size = Vector3.new(SPLAT.Thickness, SPLAT.Size, SPLAT.Size)
		splats[nextSplat] = part
	end
	part.Color = color
	part.Transparency = 0
	-- A cylinder's flat faces look along X.
	part.CFrame = CFrame.lookAlong(hit.Position, hit.Normal) * CFrame.Angles(0, math.pi / 2, 0)
	part.Parent = Workspace
	TweenService:Create(part, splatFade, { Transparency = 1 }):Play()
	UiSound.play("Splat")
end

local function removeFlight(index: number)
	local ball = flights[index].ball
	ball.part.Parent = nil
	local pool = spare[ball.foodId]
	if pool == nil then
		pool = {}
		spare[ball.foodId] = pool
	end
	table.insert(pool, ball)
	flights[index] = flights[#flights]
	flights[#flights] = nil
end

local function addFlight(foodId: string, origin: Vector3, velocity: Vector3)
	if #flights >= FEED.MaxInFlight then
		return
	end
	local pool = spare[foodId]
	local ball = (if pool then table.remove(pool) else nil) or makeBall(foodId)
	ball.part.CFrame = CFrame.new(origin)
	ball.trail:Clear() -- no streak from where it last landed
	ball.part.Parent = Workspace
	table.insert(flights, {
		ball = ball,
		origin = origin,
		velocity = velocity,
		age = 0,
		last = origin,
	})
end

local function stepFlights(dt: number)
	for index = #flights, 1, -1 do
		local flight = flights[index]
		flight.age += dt
		local position = FeedMath.position(flight.origin, flight.velocity, FEED.Gravity, flight.age)
		local blocked = Workspace:Raycast(flight.last, position - flight.last, rayParams)
		if blocked or flight.age >= FEED.MaxFlightSeconds then
			if blocked and not isTarget(blocked.Instance) then
				splat(blocked, FEED.HandleColors[flight.ball.foodId] or FEED.DefaultHandleColor)
			end
			removeFlight(index)
		else
			-- Tumbles along the way it was thrown.
			local ahead = Vector3.new(flight.velocity.X, 0, flight.velocity.Z)
			local facing = if ahead.Magnitude > 0
				then CFrame.lookAlong(position, ahead)
				else CFrame.new(position)
			flight.ball.part.CFrame = facing * CFrame.Angles(-FEED.SpinPerSecond * flight.age, 0, 0)
			flight.last = position
		end
	end
end

-- Throwing --------------------------------------------------------------------

-- `screen` is where the player clicked or tapped, in viewport pixels.
local function throwAt(screen: Vector2)
	local now = os.clock()
	local tool = equippedTool()
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	local camera = Workspace.CurrentCamera
	if
		now - lastThrow < FEED.ThrowCooldown
		or tool == nil
		or character == nil
		or root == nil
		or not root:IsA("BasePart")
		or camera == nil
	then
		return
	end
	local foodId = tool:GetAttribute(FEED.ToolFoodAttribute)
	local count = tool:GetAttribute(FEED.ToolCountAttribute)
	if typeof(foodId) ~= "string" or typeof(count) ~= "number" or count < 1 then
		return
	end
	lastThrow = now

	local ray = camera:ViewportPointToRay(screen.X, screen.Y)
	rayParams.FilterDescendantsInstances = { character }
	local hit = Workspace:Raycast(ray.Origin, ray.Direction * FEED.AimRange, rayParams)
	local origin = root.Position + FEED.HandOffset
	local direction = if hit
		then FeedMath.launchDirection(origin, hit.Position, FEED.ThrowSpeed, FEED.Gravity)
		else ray.Direction

	Net.send("ThrowFood", { foodId = foodId, direction = direction })
	UiSound.play("Throw")
	addFlight(foodId, origin, direction.Unit * FEED.ThrowSpeed)
end

local function onInput(input: InputObject, processed: boolean)
	if processed then
		return
	end
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		throwAt(UserInputService:GetMouseLocation())
	elseif input.UserInputType == Enum.UserInputType.Touch then
		throwAt(Vector2.new(input.Position.X, input.Position.Y))
	end
end

-- Lifecycle -------------------------------------------------------------------

local function onCharacter(character: Model)
	characterTrove:Clean()
	characterTrove:Connect(character.ChildAdded, refreshHud)
	characterTrove:Connect(character.ChildRemoved, refreshHud)
	-- The Count attribute changes while a tool is held; watch each tool once.
	local watched: { [Instance]: boolean } = {}
	local function watch(child: Instance)
		if child:IsA("Tool") and not watched[child] then
			watched[child] = true
			characterTrove:Connect(
				child:GetAttributeChangedSignal(FEED.ToolCountAttribute),
				refreshHud
			)
		end
	end
	characterTrove:Connect(character.ChildAdded, watch)
	for _, child in character:GetChildren() do
		watch(child)
	end
	refreshHud()
end

function FoodController.init()
	local gui = Instance.new("ScreenGui")
	gui.Name = "FoodHud"
	gui.ResetOnSpawn = false

	label = Instance.new("TextLabel")
	label.AnchorPoint = Vector2.new(0.5, 1)
	label.Position = UDim2.new(0.5, 0, 1, -HUD.Bottom)
	label.Size = HUD.Size
	label.BackgroundTransparency = 1
	label.Font = Enum.Font.FredokaOne
	label.TextSize = HUD.TextSize
	label.TextColor3 = HUD.TextColor
	label.TextStrokeColor3 = HUD.StrokeColor
	label.TextStrokeTransparency = 0
	label.Visible = false
	label.Parent = gui

	throwButton = Instance.new("TextButton")
	throwButton.Name = "Throw"
	throwButton.AnchorPoint = Vector2.new(0.5, 0.5)
	throwButton.Position = BUTTON.Position
	throwButton.Size = UDim2.fromScale(BUTTON.Scale, BUTTON.Scale)
	throwButton.SizeConstraint = Enum.SizeConstraint.RelativeYY
	throwButton.BackgroundColor3 = BUTTON.Color
	throwButton.BackgroundTransparency = 0.3
	throwButton.Font = Enum.Font.FredokaOne
	throwButton.Text = BUTTON.Text
	throwButton.TextColor3 = HUD.TextColor
	throwButton.TextScaled = true
	throwButton.Visible = false
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0.5, 0)
	corner.Parent = throwButton
	throwButton.Parent = gui
	throwButton.Activated:Connect(function()
		local camera = Workspace.CurrentCamera
		if camera then
			throwAt(camera.ViewportSize / 2)
		end
	end)

	gui.Parent = player:WaitForChild("PlayerGui")
end

function FoodController.start()
	UserInputService.InputBegan:Connect(onInput)
	UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(refreshHud)
	RunService.Heartbeat:Connect(function(dt: number)
		if #flights > 0 then
			stepFlights(dt)
		end
	end)
	player.CharacterAdded:Connect(onCharacter)
	if player.Character then
		onCharacter(player.Character)
	end
end

return FoodController
