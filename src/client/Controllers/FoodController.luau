--!strict
-- Throwing food (step 2.6c). Hold a Food tool (the server puts one in your
-- Backpack for each food you carry) and click, or tap on mobile, where you
-- want it to go. This sends only the aim to the server (ThrowFood); the server
-- flies the food and decides hits. The little ball you see fly is cosmetic and
-- follows the same arc. Server: FeedService.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local FeedMath = require(ReplicatedStorage.Shared.Math.Feed)
local Net = require(ReplicatedStorage.Shared.Net)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)

local FEED = Config.Feed
local HUD = FEED.Hud
local player = Players.LocalPlayer

type Flight = {
	part: Part,
	origin: Vector3,
	velocity: Vector3,
	age: number,
	last: Vector3,
}

local FoodController = {}

local label: TextLabel
local characterTrove = Trove.new()
local flights: { Flight } = {}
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
	if tool == nil then
		label.Visible = false
		return
	end
	local count = tool:GetAttribute(FEED.ToolCountAttribute)
	label.Text = `{tool.Name}  x{if typeof(count) == "number" then count else 0}`
	label.Visible = true
end

-- Flight visuals --------------------------------------------------------------

local function removeFlight(index: number)
	flights[index].part:Destroy()
	flights[index] = flights[#flights]
	flights[#flights] = nil
end

local function addFlight(foodId: string, origin: Vector3, velocity: Vector3)
	if #flights >= FEED.MaxInFlight then
		return
	end
	local part = Instance.new("Part")
	part.Shape = Enum.PartType.Ball
	part.Size = FEED.HandleSize
	part.Color = FEED.HandleColors[foodId] or FEED.DefaultHandleColor
	part.Material = Enum.Material.SmoothPlastic
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.Position = origin
	part.Parent = Workspace
	table.insert(flights, {
		part = part,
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
			removeFlight(index)
		else
			flight.part.Position = position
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

	gui.Parent = player:WaitForChild("PlayerGui")
end

function FoodController.start()
	UserInputService.InputBegan:Connect(onInput)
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
