--!strict
-- Raid defences (step X2, client). Shows the Tear Token balance and two
-- buttons that ask the server to place a Goo Trap or a Decoy at your feet (the
-- server checks the plot, the count and the tokens). Applies Foam Hammer
-- knockback to your own character when the server says you were hit.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)

local DEF = Config.Defence
local UI = DEF.Ui
local MAX_KNOCKBACK = 500 -- ignore anything absurd

local DefenceController = {}

local player = Players.LocalPlayer
local tokensLabel: TextLabel

local function updateTokens()
	local tokens = player:GetAttribute(DEF.TokensAttribute)
	tokensLabel.Text = `Tear Tokens: {if typeof(tokens) == "number" then tokens else 0}`
end

local function makeButton(parent: Instance, order: number, text: string): TextButton
	local button = Instance.new("TextButton")
	button.Size = UI.Size
	button.Position = UDim2.fromOffset(0, order * (UI.Size.Y.Offset + UI.Gap))
	button.BackgroundColor3 = UI.Color
	button.TextColor3 = UI.TextColor
	button.Font = Enum.Font.FredokaOne
	button.TextScaled = true
	button.Text = text
	button.AutoButtonColor = true
	local corner = Instance.new("UICorner")
	corner.Parent = button
	button.Parent = parent
	return button
end

local function onKnockback(payload: any)
	if typeof(payload) ~= "table" or typeof(payload.velocity) ~= "Vector3" then
		return
	end
	local velocity: Vector3 = payload.velocity
	if velocity.Magnitude > MAX_KNOCKBACK or velocity.Magnitude ~= velocity.Magnitude then
		return
	end
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	if root and root:IsA("BasePart") and not root.Anchored then
		if humanoid then
			humanoid:ChangeState(Enum.HumanoidStateType.Freefall)
		end
		root.AssemblyLinearVelocity = velocity
	end
end

function DefenceController.start()
	local gui = Instance.new("ScreenGui")
	gui.Name = "Defences"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = UI.DisplayOrder

	local holder = Instance.new("Frame")
	holder.BackgroundTransparency = 1
	holder.Position = UI.Position
	holder.Size = UDim2.fromOffset(UI.Size.X.Offset, 3 * (UI.Size.Y.Offset + UI.Gap))
	holder.Parent = gui

	tokensLabel = Instance.new("TextLabel")
	tokensLabel.Size = UI.Size
	tokensLabel.BackgroundTransparency = 1
	tokensLabel.TextColor3 = UI.TextColor
	tokensLabel.TextStrokeTransparency = 0.3
	tokensLabel.Font = Enum.Font.FredokaOne
	tokensLabel.TextScaled = true
	tokensLabel.Parent = holder

	local trap = makeButton(holder, 1, `Goo Trap ({DEF.Trap.Cost})`)
	local decoy = makeButton(holder, 2, `Decoy ({DEF.Decoy.Cost})`)
	trap.Activated:Connect(function()
		Net.send("DefenceAction", { action = "trap" })
	end)
	decoy.Activated:Connect(function()
		Net.send("DefenceAction", { action = "decoy" })
	end)

	updateTokens()
	player:GetAttributeChangedSignal(DEF.TokensAttribute):Connect(updateTokens)
	Net.listen("Knockback", onKnockback)
	gui.Parent = player:WaitForChild("PlayerGui")
end

return DefenceController
