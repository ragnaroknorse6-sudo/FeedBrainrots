--!strict
-- Speed Points counter under the cash counter, and a floating "+N SP" over the
-- player's head each time points arrive (step S1). Reads the SpeedPoints
-- attribute; the server sends nothing extra.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local SpeedTiers = require(ReplicatedStorage.Shared.Math.SpeedTiers)

local Hotbar = require(script.Parent.Parent.UI.Hotbar)

local SPEED = Config.Speed
local HUD = SPEED.Hud
local LADDER = SPEED.Ladder

local SpeedController = {}

local counter: TextLabel
local meter: TextLabel
local panel: Frame
local tierLabel: TextLabel
local costLabel: TextLabel
local buyButton: TextButton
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

local function label(parent: Instance, position: UDim2, size: UDim2, color: Color3): TextLabel
	local made = Instance.new("TextLabel")
	made.BackgroundTransparency = 1
	made.Position = position
	made.Size = size
	made.Font = Enum.Font.FredokaOne
	made.TextColor3 = color
	made.TextScaled = true
	made.Parent = parent
	return made
end

local function refreshMeter()
	local player = Players.LocalPlayer
	local speed = number(player, SPEED.SpeedAttribute)
	local text =
		`{HUD.MeterLabel} {math.floor(speed + 0.5)} (T{number(player, SPEED.TierAttribute)})`
	-- A running boost (Taco, Speed Potion) shows its time left.
	local left = number(player, SPEED.BoostAttribute) - os.time()
	if left > 0 then
		text ..= string.format(HUD.BoostText, left)
	end
	meter.Text = text
end

-- The next tier's speed and price, and whether the buy button can be pressed.
local function refreshPanel()
	local player = Players.LocalPlayer
	local tier = number(player, SPEED.TierAttribute)
	tierLabel.Text = `Tier {tier}: speed {SpeedTiers.baseSpeed(tier, LADDER)}`
	local points, cash = SpeedTiers.cost(tier + 1, LADDER)
	if points == nil or cash == nil then
		costLabel.Text = HUD.MaxedText
		buyButton.Visible = false
		return
	end
	buyButton.Visible = true
	costLabel.Text = `Next: {SpeedTiers.baseSpeed(tier + 1, LADDER)} speed\n{Format.abbreviate(
		points
	)} SP + ${Format.abbreviate(cash)}`
	local affordable = number(player, SPEED.PointsAttribute) >= points
		and number(player, "Cash") >= cash
	buyButton.BackgroundColor3 = if affordable then HUD.BuyColor else HUD.DisabledColor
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
			then `{index}. {player.DisplayName}  T{number(player, SPEED.TierAttribute)}`
			else ""
	end
end

local function onPoints()
	local points = pointsOf()
	counter.Text = `{Format.abbreviate(math.floor(points))} {HUD.Label}`
	if panel.Visible then
		refreshPanel()
	end
	local before = last
	last = points
	if before and points - before >= 0.5 then
		popup(points - before)
	end
end

function SpeedController.start()
	local gui = Instance.new("ScreenGui")
	gui.Name = "SpeedPoints"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = HUD.DisplayOrder

	counter = Instance.new("TextLabel")
	counter.Name = "Counter"
	counter.AnchorPoint = Vector2.new(0.5, 0)
	counter.Position = HUD.Position
	counter.Size = HUD.Size
	counter.BackgroundColor3 = HUD.Color
	counter.BackgroundTransparency = 0.25
	counter.Font = Enum.Font.FredokaOne
	counter.TextColor3 = HUD.TextColor
	counter.TextScaled = true
	local corner = Instance.new("UICorner")
	corner.CornerRadius = HUD.Corner
	corner.Parent = counter
	counter.Parent = gui
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

	meter = label(gui, HUD.MeterPosition, HUD.MeterSize, HUD.TextColor)
	meter.Name = "Meter"
	meter.AnchorPoint = Vector2.new(0.5, 0)

	local openButton = Instance.new("TextButton")
	openButton.Name = "OpenButton"
	openButton.AnchorPoint = Vector2.new(0, 0.5)
	openButton.Position = HUD.PanelPosition
	openButton.Size = HUD.PanelButtonSize
	openButton.Text = HUD.PanelButtonText
	openButton.Font = Enum.Font.FredokaOne
	openButton.TextColor3 = Color3.new(1, 1, 1)
	openButton.TextScaled = true
	openButton.BackgroundColor3 = HUD.Color
	local openCorner = Instance.new("UICorner")
	openCorner.CornerRadius = HUD.Corner
	openCorner.Parent = openButton
	openButton.Parent = gui

	panel = Instance.new("Frame")
	panel.Name = "Panel"
	panel.AnchorPoint = Vector2.new(0, 0)
	panel.Position = UDim2.new(0, 144, HUD.PanelPosition.Y.Scale, HUD.PanelPosition.Y.Offset - 26)
	panel.Size = UDim2.fromOffset(
		HUD.BoardWidth,
		150 + HUD.PotionRowHeight + HUD.BoardRows * HUD.BoardRowHeight
	)
	panel.BackgroundColor3 = HUD.Color
	panel.BackgroundTransparency = 0.1
	panel.Visible = false
	local panelCorner = Instance.new("UICorner")
	panelCorner.CornerRadius = HUD.Corner
	panelCorner.Parent = panel
	panel.Parent = gui
	Hotbar.coveredBy(panel)

	tierLabel = label(panel, UDim2.fromOffset(8, 6), UDim2.new(1, -16, 0, 26), HUD.TextColor)
	costLabel = label(panel, UDim2.fromOffset(8, 34), UDim2.new(1, -16, 0, 46), Color3.new(1, 1, 1))
	buyButton = Instance.new("TextButton")
	buyButton.Position = UDim2.fromOffset(8, 84)
	buyButton.Size = UDim2.new(1, -16, 0, 32)
	buyButton.Text = "Upgrade"
	buyButton.Font = Enum.Font.FredokaOne
	buyButton.TextColor3 = Color3.new(1, 1, 1)
	buyButton.TextScaled = true
	buyButton.BackgroundColor3 = HUD.DisabledColor
	local buyCorner = Instance.new("UICorner")
	buyCorner.CornerRadius = HUD.Corner
	buyCorner.Parent = buyButton
	buyButton.Parent = panel
	buyButton.Activated:Connect(function()
		Net.send("BuySpeedTier", {})
	end)

	-- The Speed Potion (S2), bought with Gems; the server refuses it while it runs.
	local potion = SPEED.Boosts[HUD.PotionKey]
	local potionButton = Instance.new("TextButton")
	potionButton.Position = UDim2.fromOffset(8, 120)
	potionButton.Size = UDim2.new(1, -16, 0, HUD.PotionRowHeight - 4)
	potionButton.Text = if potion
		then `{potion.label or HUD.PotionKey}: {potion.gems or 0} Gems`
		else HUD.PotionKey
	potionButton.Font = Enum.Font.FredokaOne
	potionButton.TextColor3 = Color3.new(1, 1, 1)
	potionButton.TextScaled = true
	potionButton.BackgroundColor3 = HUD.PotionColor
	local potionCorner = Instance.new("UICorner")
	potionCorner.CornerRadius = HUD.Corner
	potionCorner.Parent = potionButton
	potionButton.Parent = panel
	potionButton.Activated:Connect(function()
		Net.send("BuyBoost", { key = HUD.PotionKey })
	end)

	local heading = label(
		panel,
		UDim2.fromOffset(8, 122 + HUD.PotionRowHeight),
		UDim2.new(1, -16, 0, 22),
		HUD.GainColor
	)
	heading.Text = "Fastest players"
	for index = 1, HUD.BoardRows do
		rows[index] = label(
			panel,
			UDim2.fromOffset(8, 146 + HUD.PotionRowHeight + (index - 1) * HUD.BoardRowHeight),
			UDim2.new(1, -16, 0, HUD.BoardRowHeight - 2),
			Color3.new(1, 1, 1)
		)
		rows[index].TextXAlignment = Enum.TextXAlignment.Left
	end

	openButton.Activated:Connect(function()
		panel.Visible = not panel.Visible
		if panel.Visible then
			refreshPanel()
			refreshBoard()
		end
	end)

	local player = Players.LocalPlayer
	player:GetAttributeChangedSignal(SPEED.PointsAttribute):Connect(onPoints)
	for _, attribute in { SPEED.TierAttribute, SPEED.SpeedAttribute } do
		player:GetAttributeChangedSignal(attribute):Connect(refreshMeter)
	end
	player:GetAttributeChangedSignal("Cash"):Connect(function()
		if panel.Visible then
			refreshPanel()
		end
	end)
	-- The board changes slowly: refresh it once a second while it is open.
	task.spawn(function()
		while true do
			task.wait(1)
			refreshMeter() -- boost countdown
			if panel.Visible then
				refreshBoard()
				refreshPanel()
			end
		end
	end)
	refreshMeter()
	onPoints()
end

return SpeedController
