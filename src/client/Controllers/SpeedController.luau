--!strict
-- The Speed window (step S1): your tier, the upgrade, the Speed Potion and the
-- fastest players. Also a floating "+N SP" over the player's head each time
-- points arrive. Reads player attributes;
-- the server sends nothing extra.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local SpeedTiers = require(ReplicatedStorage.Shared.Math.SpeedTiers)

local Button = require(script.Parent.Parent.UI.Components.Button)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Kit = require(script.Parent.Parent.UI.Kit)
local Skin = require(script.Parent.Parent.UI.Skin)
local Menu = require(script.Parent.Parent.UI.Menu)

local SPEED = Config.Speed
local HUD = SPEED.Hud
local LADDER = SPEED.Ladder
local WINDOW = Config.Hud.Window
local COLORS = Config.Hud.Colors
local CORNER = Config.UiTheme.SmallCorner

local SpeedController = {}

local panel: Panel.Panel
local tierLabel: TextLabel
local pointsLabel: TextLabel
local costLabel: TextLabel
local buyButton: Button.Button
local rows: { TextLabel } = {}
local last: number? = nil

local function pointsOf(): number
	local value = Players.LocalPlayer:GetAttribute(SPEED.PointsAttribute)
	return if typeof(value) == "number" then value else 0
end

local function popup(amount: number)
	local character = Players.LocalPlayer.Character
	local head = if character then character:FindFirstChild("Head") else nil
	if head == nil or not head:IsA("BasePart") then
		return
	end
	local gui = Instance.new("BillboardGui")
	gui.Size = HUD.PopupSize
	gui.StudsOffsetWorldSpace = Vector3.yAxis * HUD.PopupHeight
	gui.AlwaysOnTop = true
	gui.Adornee = head
	local text = Instance.new("TextLabel")
	text.Size = UDim2.fromScale(1, 1)
	text.BackgroundTransparency = 1
	text.Font = Enum.Font.FredokaOne
	text.TextColor3 = HUD.GainColor
	text.TextStrokeTransparency = 0.4
	text.TextScaled = true
	text.Text = `+{Format.abbreviate(amount)} {HUD.Label}`
	text.Parent = gui
	gui.Parent = head
	TweenService:Create(gui, TweenInfo.new(HUD.PopupSeconds), {
		StudsOffsetWorldSpace = Vector3.yAxis * (HUD.PopupHeight + HUD.PopupRise),
	}):Play()
	TweenService:Create(text, TweenInfo.new(HUD.PopupSeconds), { TextTransparency = 1 }):Play()
	task.delay(HUD.PopupSeconds, gui.Destroy, gui)
end

local function number(player: Player, attribute: string): number
	local value = player:GetAttribute(attribute)
	return if typeof(value) == "number" then value else 0
end

-- The next tier's speed and price, and whether the buy button can be pressed.
local function refreshPanel()
	local player = Players.LocalPlayer
	local tier = number(player, SPEED.TierAttribute)
	tierLabel.Text = string.format(HUD.TierText, tier, SpeedTiers.baseSpeed(tier, LADDER))
	pointsLabel.Text = string.format(
		HUD.PointsText,
		Format.abbreviate(math.floor(number(player, SPEED.PointsAttribute)))
	)
	local points, cash = SpeedTiers.cost(tier + 1, LADDER)
	buyButton.Instance.Visible = points ~= nil and cash ~= nil
	if points == nil or cash == nil then
		costLabel.Text = HUD.MaxedText
		return
	end
	costLabel.Text = string.format(
		HUD.NextText,
		SpeedTiers.baseSpeed(tier + 1, LADDER),
		Format.abbreviate(points),
		Format.abbreviate(cash)
	)
	buyButton:SetEnabled(
		number(player, SPEED.PointsAttribute) >= points and number(player, "Cash") >= cash
	)
end

-- The fastest players in this server, highest tier first.
local function refreshBoard()
	local list = Players:GetPlayers()
	table.sort(list, function(a: Player, b: Player)
		local ta, tb = number(a, SPEED.TierAttribute), number(b, SPEED.TierAttribute)
		if ta ~= tb then
			return ta > tb
		end
		return a.Name < b.Name
	end)
	for index, row in rows do
		local player = list[index]
		row.Text = if player
			then `{index}.  {player.DisplayName}  -  tier {number(player, SPEED.TierAttribute)}`
			else ""
	end
end

local function onPoints()
	local points = pointsOf()
	if panel:IsOpen() then
		refreshPanel()
	end
	local before = last
	last = points
	if before and points - before >= 0.5 then
		popup(points - before)
	end
end

local function buildPanel()
	panel = Panel.new({ Name = "Speed", Title = HUD.Title, Size = HUD.PanelSize })
	local left = Kit.frame(panel.Content, UDim2.new(0.52, -6, 1, 0), COLORS.Soft, CORNER)
	local right = Kit.frame(panel.Content, UDim2.new(0.48, -6, 1, 0), COLORS.Soft, CORNER)
	for _, half in { left, right } do
		Skin.border(half, nil, Config.UiTheme.Skin.ButtonThickness)
	end
	right.Position = UDim2.new(0.52, 6, 0, 0)

	tierLabel = Kit.label(
		left,
		UDim2.fromScale(0.06, 0.05),
		UDim2.fromScale(0.88, 0.13),
		24,
		nil,
		Config.Hud.TitleFont
	)
	pointsLabel = Kit.label(
		left,
		UDim2.fromScale(0.06, 0.19),
		UDim2.fromScale(0.88, 0.09),
		WINDOW.SmallTextSize,
		COLORS.Muted
	)
	costLabel =
		Kit.label(left, UDim2.fromScale(0.06, 0.31), UDim2.fromScale(0.88, 0.2), WINDOW.TextSize)
	buyButton = Button.new({
		Text = HUD.UpgradeText,
		Color = "Green",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.64),
		Size = UDim2.fromScale(0.88, 0.17),
		OnClick = function()
			Net.send("BuySpeedTier", {})
		end,
		Parent = left,
	})
	-- The Speed Potion (S2), bought with Gems; the server refuses it while it runs.
	local potion = SPEED.Boosts[HUD.PotionKey]
	Button.new({
		Text = if potion
			then `{potion.label or HUD.PotionKey}: {potion.gems or 0} Gems`
			else HUD.PotionKey,
		Color = "Yellow",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.85),
		Size = UDim2.fromScale(0.88, 0.17),
		OnClick = function()
			Net.send("BuyBoost", { key = HUD.PotionKey })
		end,
		Parent = left,
	})

	local heading = Kit.label(
		right,
		UDim2.fromScale(0.06, 0.05),
		UDim2.fromScale(0.88, 0.12),
		WINDOW.TextSize,
		nil,
		Config.Hud.TitleFont
	)
	heading.Text = HUD.BoardTitle
	local height = 0.76 / HUD.BoardRows
	for index = 1, HUD.BoardRows do
		rows[index] = Kit.label(
			right,
			UDim2.fromScale(0.06, 0.2 + (index - 1) * height),
			UDim2.fromScale(0.88, height * 0.7),
			WINDOW.SmallTextSize
		)
	end
end

function SpeedController.start()
	buildPanel()
	Menu.button("Speed", function()
		panel:Toggle()
	end)

	local player = Players.LocalPlayer
	player:GetAttributeChangedSignal(SPEED.PointsAttribute):Connect(onPoints)
	player:GetAttributeChangedSignal("Cash"):Connect(function()
		if panel:IsOpen() then
			refreshPanel()
		end
	end)
	-- The board changes slowly: refresh it once a second while it is open.
	panel.Opened:Connect(function()
		while panel:IsOpen() do
			refreshPanel()
			refreshBoard()
			task.wait(1)
		end
	end)
	onPoints()
end

return SpeedController
