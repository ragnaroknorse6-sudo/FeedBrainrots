--!strict
-- Raid defences (step X2, client). A window with the Tear Token balance and two
-- buttons that ask the server to place a Goo Trap or a Decoy at your feet (the
-- server checks the plot, the count and the tokens). Applies Foam Hammer
-- knockback to your own character when the server says you were hit.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Button = require(script.Parent.Parent.UI.Components.Button)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Icon = require(script.Parent.Parent.UI.Icon)
local Kit = require(script.Parent.Parent.UI.Kit)
local Skin = require(script.Parent.Parent.UI.Skin)
local Menu = require(script.Parent.Parent.UI.Menu)

local DEF = Config.Defence
local UI = DEF.Ui
local COLORS = Config.Hud.Colors
local MAX_KNOCKBACK = 500 -- ignore anything absurd

local DefenceController = {}

local player = Players.LocalPlayer
local panel: Panel.Panel
local tokensLabel: TextLabel
local costs: { { button: Button.Button, cost: number } } = {}

local function updateTokens()
	local value = player:GetAttribute(DEF.TokensAttribute)
	local tokens = if typeof(value) == "number" then value else 0
	tokensLabel.Text = string.format(UI.TokensText, tokens)
	for _, row in costs do
		row.button:SetEnabled(tokens >= row.cost)
	end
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

-- One row: what it is, what it does and its price in Tear Tokens.
local function buildRow(
	index: number,
	icon: string,
	name: string,
	text: string,
	action: string,
	cost: number
)
	local gap = 0.04
	local height = (0.86 - gap) / 2
	local row = Kit.frame(
		panel.Content,
		UDim2.fromScale(1, height),
		COLORS.Soft,
		Config.UiTheme.SmallCorner
	)
	Skin.border(row, nil, Config.UiTheme.Skin.ButtonThickness)
	row.Position = UDim2.fromScale(0, 0.14 + (index - 1) * (height + gap))
	local image = Icon.new(icon, UDim2.fromScale(0.7, 0.7), row)
	image.SizeConstraint = Enum.SizeConstraint.RelativeYY
	image.AnchorPoint = Vector2.new(0.5, 0.5)
	image.Position = UDim2.fromScale(0.12, 0.5)
	local title = Kit.label(
		row,
		UDim2.fromScale(0.24, 0.12),
		UDim2.fromScale(0.42, 0.28),
		22,
		nil,
		Config.Hud.TitleFont
	)
	title.Text = name
	local body = Kit.label(
		row,
		UDim2.fromScale(0.24, 0.42),
		UDim2.fromScale(0.42, 0.48),
		Config.Hud.Window.SmallTextSize,
		COLORS.Muted
	)
	body.TextYAlignment = Enum.TextYAlignment.Top
	body.Text = text
	local button = Button.new({
		Text = string.format(UI.PlaceText, cost),
		Color = "Green",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.83, 0.5),
		Size = UDim2.fromScale(0.28, 0.5),
		OnClick = function()
			Net.send("DefenceAction", { action = action })
		end,
		Parent = row,
	})
	table.insert(costs, { button = button, cost = cost })
end

function DefenceController.start()
	panel = Panel.new({ Name = "Defend", Title = UI.Title, Size = UI.PanelSize })
	tokensLabel =
		Kit.label(panel.Content, UDim2.fromScale(0, 0), UDim2.fromScale(1, 0.11), 18, COLORS.Muted)
	tokensLabel.TextXAlignment = Enum.TextXAlignment.Center
	buildRow(1, "trap", UI.TrapName, UI.TrapText, "trap", DEF.Trap.Cost)
	buildRow(2, "decoy", UI.DecoyName, UI.DecoyText, "decoy", DEF.Decoy.Cost)
	Menu.button("Defend", function()
		panel:Toggle()
	end)

	updateTokens()
	player:GetAttributeChangedSignal(DEF.TokensAttribute):Connect(updateTokens)
	Net.listen("Knockback", onKnockback)
end

return DefenceController
