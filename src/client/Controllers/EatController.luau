--!strict
-- Eating (Config.Eat): the key, gamepad button and touch button that ask for
-- it, and the arm, nod, crumbs and chomp for everyone who is eating. The arm
-- is posed over the Animator in PreSimulation, so no animation asset is needed.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local UiSound = require(script.Parent.Parent.UI.UiSound)
local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)

local EAT = Config.Eat
local HUD = EAT.Hud
local POSE = EAT.Pose
local FEED = Config.Feed

type Eater = {
	character: Model,
	shoulder: Instance?,
	elbow: Instance?,
	neck: Instance?,
	crumbs: ParticleEmitter?,
	from: number, -- server time
	bites: number,
}

local player = Players.LocalPlayer

local EatController = {}

local eaters: { [Model]: Eater } = {}
local connection: RBXScriptConnection? = nil
local button: TextButton
local hint: TextLabel

local function heldFood(): string?
	local character = player.Character
	local tool = if character then character:FindFirstChildOfClass("Tool") else nil
	local foodId = if tool then tool:GetAttribute(FEED.ToolFoodAttribute) else nil
	return if typeof(foodId) == "string" and EAT.Foods[foodId] then foodId else nil
end

local function jointIn(character: Model, part: string, joint: string): Instance?
	local limb = character:FindFirstChild(part)
	return if limb then limb:FindFirstChild(joint) else nil
end

-- Motor6D and AnimationConstraint both have Transform (avatar joint upgrade).
local function bend(joint: Instance?, x: number, z: number?)
	if joint then
		local posed = joint :: any
		posed.Transform = posed.Transform * CFrame.Angles(x, 0, 0) * CFrame.Angles(0, 0, z or 0)
	end
end

local function makeCrumbs(character: Model): ParticleEmitter?
	local head = character:FindFirstChild("Head")
	if head == nil then
		return nil
	end
	local emitter = Instance.new("ParticleEmitter")
	emitter.Color = ColorSequence.new(EAT.Crumbs.Color)
	emitter.Size = NumberSequence.new(EAT.Crumbs.Size)
	emitter.Lifetime = NumberRange.new(0.4, 0.7)
	emitter.Speed = NumberRange.new(2, 4)
	emitter.SpreadAngle = Vector2.new(50, 50)
	emitter.Acceleration = Vector3.new(0, -20, 0)
	emitter.EmissionDirection = Enum.NormalId.Front
	emitter.Rate = 0
	emitter.Parent = head
	return emitter
end

local function stop(eater: Eater)
	eaters[eater.character] = nil
	if eater.crumbs then
		-- Let the last crumbs fall.
		task.delay(1, eater.crumbs.Destroy, eater.crumbs)
	end
	if next(eaters) == nil and connection then
		connection:Disconnect()
		connection = nil
	end
end

local function step()
	local now = Workspace:GetServerTimeNow()
	for _, eater in eaters do
		local age = now - eater.from
		if age >= EAT.Seconds or eater.character.Parent == nil then
			stop(eater)
			continue
		end
		local raise = math.clamp(math.min(age, EAT.Seconds - age) / POSE.RaiseSeconds, 0, 1)
		local chewing =
			math.clamp((age - POSE.RaiseSeconds) / (EAT.Seconds - 2 * POSE.RaiseSeconds), 0, 1)
		local nod = math.abs(math.sin(chewing * math.pi * POSE.Bites))
		bend(eater.shoulder, POSE.Shoulder * raise, POSE.ShoulderInward * raise)
		bend(eater.elbow, POSE.Elbow * raise)
		bend(eater.neck, -POSE.BiteNod * nod)
		local bites = math.floor(chewing * POSE.Bites + 0.5)
		if bites > eater.bites then
			eater.bites = bites
			if eater.crumbs then
				eater.crumbs:Emit(EAT.Crumbs.PerBite)
			end
			if eater.character == player.Character then
				UiSound.play("Chomp")
			end
		end
	end
end

local function begin(character: Model)
	local from = character:GetAttribute(EAT.Attribute)
	local old = eaters[character]
	if old then
		stop(old)
	end
	if typeof(from) ~= "number" then
		return
	end
	eaters[character] = {
		character = character,
		shoulder = jointIn(character, "RightUpperArm", "RightShoulder"),
		elbow = jointIn(character, "RightLowerArm", "RightElbow"),
		neck = jointIn(character, "Head", "Neck"),
		crumbs = makeCrumbs(character),
		from = from,
		bites = 0,
	}
	if connection == nil then
		connection = RunService.PreSimulation:Connect(step)
	end
end

local function watch(owner: Player)
	local function onCharacter(character: Model)
		-- The connection goes with the character.
		character:GetAttributeChangedSignal(EAT.Attribute):Connect(function()
			begin(character)
		end)
	end
	owner.CharacterAdded:Connect(onCharacter)
	if owner.Character then
		onCharacter(owner.Character)
	end
end

local function eat()
	local foodId = heldFood()
	if foodId then
		Net.send("EatFood", { foodId = foodId })
	end
end

local function refresh()
	local held = heldFood() ~= nil
	local touch = UserInputService.PreferredInput == Enum.PreferredInput.Touch
	button.Visible = held and touch
	hint.Visible = held and not touch
end

function EatController.start()
	local context = Instance.new("InputContext")
	context.Name = "Eat"
	context.Priority = 1
	context.Sink = false
	local action = Instance.new("InputAction")
	action.Name = "Eat"
	action.Type = Enum.InputActionType.Bool
	action.Parent = context
	for _, key in { EAT.Input.KeyCode, EAT.Input.GamepadKeyCode } do
		local binding = Instance.new("InputBinding")
		binding.KeyCode = key
		binding.Parent = action
	end

	local gui = Instance.new("ScreenGui")
	gui.Name = "Eat"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = HUD.DisplayOrder
	button = Instance.new("TextButton")
	button.AnchorPoint = Vector2.new(0.5, 0.5)
	button.Position = HUD.ButtonPosition
	button.Size = UDim2.fromScale(HUD.ButtonScale, HUD.ButtonScale)
	button.SizeConstraint = Enum.SizeConstraint.RelativeYY
	button.BackgroundColor3 = HUD.ButtonColor
	button.TextColor3 = Color3.new(1, 1, 1)
	button.Font = Enum.Font.FredokaOne
	button.Text = HUD.ButtonText
	button.TextScaled = true
	button.Visible = false
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0.5, 0)
	corner.Parent = button
	button.Parent = gui
	local touch = Instance.new("InputBinding")
	touch.UIButton = button
	touch.Parent = action

	hint = Instance.new("TextLabel")
	hint.AnchorPoint = Vector2.new(0.5, 1)
	hint.Position = UDim2.new(0.5, 0, 1, -(FEED.Hud.Bottom + FEED.Hud.Size.Y.Offset))
	hint.Size = FEED.Hud.Size
	hint.BackgroundTransparency = 1
	hint.Font = Enum.Font.FredokaOne
	hint.TextSize = FEED.Hud.TextSize
	hint.TextColor3 = FEED.Hud.TextColor
	hint.TextStrokeTransparency = 0
	hint.Text = HUD.Hint
	hint.Visible = false
	hint.Parent = gui

	context.Parent = ReplicatedStorage
	gui.Parent = player:WaitForChild("PlayerGui")
	action.Pressed:Connect(eat)

	local function onCharacter(character: Model)
		character.ChildAdded:Connect(refresh)
		character.ChildRemoved:Connect(refresh)
		refresh()
	end
	player.CharacterAdded:Connect(onCharacter)
	if player.Character then
		onCharacter(player.Character)
	end
	UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(refresh)

	Players.PlayerAdded:Connect(watch)
	for _, owner in Players:GetPlayers() do
		watch(owner)
	end
end

return EatController
