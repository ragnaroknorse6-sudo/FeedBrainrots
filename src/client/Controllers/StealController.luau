--!strict
-- Sky raids (steps X1, 2.9a, 2.9d, client). Every creature on someone else's
-- plot gets a local "hold E" prompt (1.5 s); holding it sends the server a
-- begin and a complete, and the server checks the time, the distance and every
-- safeguard itself. When someone steals from you, the screen flashes red, a
-- message names the thief, and an arrow points at them.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)

local STEAL = Config.Steal
local ALERT = STEAL.Alert
local PROMPT = STEAL.Prompt
local ROAM = Config.Plot.Roam
local CARRY = Config.Carry
local REVENGE = Config.Defence.Revenge
local DECOY_TAG = Config.Defence.Decoy.Tag
local REFRESH_SECONDS = 1

type Tracked = { prompt: ProximityPrompt, model: Model }

local StealController = {}

local tracked: { [Model]: Tracked } = {}
local flash: Frame
local message: TextLabel
local arrow: TextLabel
local arrowTarget: Player? = nil
local arrowUntil = 0
local arrowConnection: RBXScriptConnection? = nil

-- Prompts -----------------------------------------------------------------------

local function plotOf(model: Model): Instance?
	local folder = model.Parent
	return if folder then folder.Parent else nil
end

-- Can the local player try to steal this creature right now? Only a hint to
-- hide the prompt: the server decides.
local function stealable(model: Model): boolean
	local me = Players.LocalPlayer
	local owner = model:GetAttribute("OwnerUserId")
	if owner == nil or owner == me.UserId then
		return false
	end
	local character = me.Character
	if character and character:GetAttribute(CARRY.Attribute) ~= nil then
		return false
	end
	local plot = plotOf(model)
	if plot == nil then
		return false
	end
	-- Revenge Mark (X2): a free steal-back ignores lock and protection.
	local revengeUntil = me:GetAttribute(`{REVENGE.RightPrefix}{owner}`)
	if typeof(revengeUntil) == "number" and Workspace:GetServerTimeNow() < revengeUntil then
		return true
	end
	local protectedUntil = plot:GetAttribute(STEAL.ProtectedAttribute)
	if typeof(protectedUntil) == "number" and Workspace:GetServerTimeNow() < protectedUntil then
		return false
	end
	return plot:GetAttribute(STEAL.LockedAttribute) ~= true
end

local function untrack(model: Instance)
	if not model:IsA("Model") then
		return
	end
	local entry = tracked[model]
	tracked[model] = nil
	if entry then
		entry.prompt:Destroy()
	end
end

local function track(instance: Instance)
	if not instance:IsA("Model") or tracked[instance] then
		return
	end
	local model = instance
	local uid = model:GetAttribute("Uid")
	local owner = model:GetAttribute("OwnerUserId")
	local part = model.PrimaryPart or model:FindFirstChildWhichIsA("BasePart", true)
	if typeof(uid) ~= "string" or typeof(owner) ~= "number" or part == nil then
		return
	end
	if owner == Players.LocalPlayer.UserId then
		return
	end

	local prompt = Instance.new("ProximityPrompt")
	prompt.Name = PROMPT.RootName
	prompt.ActionText = PROMPT.ActionText
	prompt.ObjectText = model.Name
	prompt.HoldDuration = STEAL.HoldSeconds
	prompt.MaxActivationDistance = STEAL.Range
	prompt.KeyboardKeyCode = PROMPT.KeyboardKeyCode
	prompt.GamepadKeyCode = PROMPT.GamepadKeyCode
	prompt.RequiresLineOfSight = false
	prompt.Enabled = stealable(model)
	prompt.Parent = part
	tracked[model] = { prompt = prompt, model = model }

	prompt.PromptButtonHoldBegan:Connect(function()
		Net.send("StealIntent", { action = "begin", uid = uid, victimId = owner })
	end)
	prompt.Triggered:Connect(function()
		Net.send("StealIntent", { action = "complete", uid = uid, victimId = owner })
	end)
end

-- The alert --------------------------------------------------------------------

local function stopArrow()
	arrowTarget = nil
	arrow.Visible = false
	if arrowConnection then
		arrowConnection:Disconnect()
		arrowConnection = nil
	end
end

-- Puts the arrow on the edge of a circle around the screen centre, turned
-- toward the thief (also when the thief is off screen or behind).
local function onArrowFrame()
	local target = arrowTarget
	local character = if target then target.Character else nil
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	local camera = Workspace.CurrentCamera
	if os.clock() > arrowUntil or root == nil or camera == nil or not root:IsA("BasePart") then
		stopArrow()
		return
	end
	local viewport = camera.ViewportSize
	local centre = viewport / 2
	local relative = camera.CFrame:PointToObjectSpace(root.Position)
	-- Screen direction: right is +x, up is -y. Behind the camera still points the right way.
	local direction = Vector2.new(relative.X, -relative.Y)
	if direction.Magnitude < 1e-3 then
		direction = Vector2.new(0, -1)
	end
	direction = direction.Unit
	local radius = viewport.Y * ALERT.ArrowRadius
	arrow.Position =
		UDim2.fromOffset(centre.X + direction.X * radius, centre.Y + direction.Y * radius)
	arrow.Rotation = math.deg(math.atan2(direction.Y, direction.X))
end

local function onAlert(payload: Types.StealAlertPayload)
	flash.BackgroundTransparency = ALERT.FlashTransparency
	TweenService:Create(flash, TweenInfo.new(ALERT.FlashSeconds), { BackgroundTransparency = 1 })
		:Play()

	message.Text = `{payload.thiefName} is stealing your {payload.creatureName}!`
	message.Visible = true
	task.delay(ALERT.ArrowSeconds, function()
		if message.Text:find(payload.thiefName, 1, true) then
			message.Visible = false
		end
	end)

	arrowTarget = Players:GetPlayerByUserId(payload.thiefId)
	arrowUntil = os.clock() + ALERT.ArrowSeconds
	arrow.Visible = arrowTarget ~= nil
	if arrowTarget and arrowConnection == nil then
		arrowConnection = RunService.RenderStepped:Connect(onArrowFrame)
	end
end

local function build()
	local gui = Instance.new("ScreenGui")
	gui.Name = "RaidAlert"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = ALERT.DisplayOrder

	flash = Instance.new("Frame")
	flash.Size = UDim2.fromScale(1, 1)
	flash.BackgroundColor3 = ALERT.FlashColor
	flash.BackgroundTransparency = 1
	flash.BorderSizePixel = 0
	flash.Parent = gui

	message = Instance.new("TextLabel")
	message.AnchorPoint = Vector2.new(0.5, 0)
	message.Position = UDim2.new(0.5, 0, 0, 140)
	message.Size = UDim2.fromOffset(420, 40)
	message.BackgroundTransparency = 1
	message.Font = Enum.Font.FredokaOne
	message.TextColor3 = STEAL.Highlight
	message.TextStrokeTransparency = 0.3
	message.TextScaled = true
	message.Visible = false
	message.Parent = gui

	arrow = Instance.new("TextLabel")
	arrow.AnchorPoint = Vector2.new(0.5, 0.5)
	arrow.Size = ALERT.ArrowSize
	arrow.BackgroundTransparency = 1
	arrow.Font = Enum.Font.FredokaOne
	arrow.Text = ">"
	arrow.TextColor3 = STEAL.Highlight
	arrow.TextStrokeTransparency = 0.3
	arrow.TextScaled = true
	arrow.Visible = false
	arrow.Parent = gui

	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

function StealController.start()
	build()
	Net.listen("StealAlert", onAlert)

	CollectionService:GetInstanceAddedSignal(ROAM.Tag):Connect(track)
	CollectionService:GetInstanceRemovedSignal(ROAM.Tag):Connect(untrack)
	for _, instance in CollectionService:GetTagged(ROAM.Tag) do
		track(instance)
	end
	-- Decoy Creatures (X2) get the same prompt; the server knows they are fake.
	CollectionService:GetInstanceAddedSignal(DECOY_TAG):Connect(track)
	CollectionService:GetInstanceRemovedSignal(DECOY_TAG):Connect(untrack)
	for _, instance in CollectionService:GetTagged(DECOY_TAG) do
		track(instance)
	end

	-- Hide prompts that cannot work (protected, locked, or you are carrying).
	task.spawn(function()
		while true do
			task.wait(REFRESH_SECONDS)
			for model, entry in tracked do
				if model.Parent == nil then
					untrack(model)
				else
					entry.prompt.Enabled = stealable(model)
				end
			end
		end
	end)
end

return StealController
