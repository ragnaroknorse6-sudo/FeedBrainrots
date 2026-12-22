--!strict
-- Playtime gifts (step 6.4a): the gift bar, which fills and counts down to the
-- next gift, and a panel with all six. The server keeps the real time and pays
-- (GiftService).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local Button = require(script.Parent.Parent.UI.Components.Button)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Style = require(script.Parent.Parent.UI.Components.Style)
local Config = require(ReplicatedStorage.Shared.Config)
local Gifts = require(ReplicatedStorage.Shared.Math.Gifts)
local Net = require(ReplicatedStorage.Shared.Net)

local GIFTS = Config.Gifts
local LIST = GIFTS.Gifts
local LOOK = GIFTS.Panel
local THEME = Config.UiTheme

type Card = { frame: Frame, button: Button.Button }

local GiftController = {}

local localPlayer = Players.LocalPlayer
local panel: Panel.Panel
local hudButton: Button.Button
local fill: Frame
local cards: { Card } = {}
local wasReady = false

local function text(parent: Instance, position: UDim2, size: UDim2): TextLabel
	local made = Instance.new("TextLabel")
	made.BackgroundTransparency = 1
	made.Position = position
	made.Size = size
	made.Font = THEME.Fonts.Title
	made.TextColor3 = THEME.Colors.TextDark
	made.TextScaled = true
	made.TextWrapped = true
	made.Parent = parent
	-- Shrinks on small screens, never grows past the set size.
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = LOOK.TextSize
	limit.Parent = made
	return made
end

local function clock(seconds: number): string
	local whole = math.ceil(seconds)
	return string.format("%d:%02d", whole // 60, whole % 60)
end

local function refreshHud(claimed: number, played: number)
	local ready = Gifts.anyReady(LIST, claimed, played)
	local nextIndex = Gifts.nextLocked(LIST, played)
	hudButton:SetDot(ready)
	hudButton:SetColor(if ready then LOOK.ReadyColor else LOOK.ButtonColor)
	fill.Visible = nextIndex ~= nil and not ready
	if ready then
		hudButton:SetText(LOOK.HudReadyText)
	elseif nextIndex then
		hudButton:SetText(
			string.format(LOOK.WaitText, clock(Gifts.secondsLeft(LIST, nextIndex, played)))
		)
		fill.Size = UDim2.fromScale(Gifts.progress(LIST, nextIndex, played), 1)
	else
		hudButton:SetText(LOOK.DoneText)
	end
	if ready and not wasReady then
		ButtonFx.pop(hudButton.Instance)
	end
	wasReady = ready
end

local function refreshCards(claimed: number, played: number)
	for index, card in cards do
		local taken = Gifts.isClaimed(claimed, index)
		local ready = Gifts.canClaim(LIST, claimed, index, played)
		card.frame.BackgroundColor3 = if taken
			then LOOK.CardClaimedColor
			elseif ready then LOOK.CardReadyColor
			else LOOK.CardColor
		card.button:SetEnabled(ready)
		card.button:SetText(
			if taken
				then LOOK.ClaimedText
				elseif ready then LOOK.ClaimText
				else clock(Gifts.secondsLeft(LIST, index, played))
		)
	end
end

local function refresh()
	local startedAt = localPlayer:GetAttribute(GIFTS.StartAttribute)
	local claimed = localPlayer:GetAttribute(GIFTS.ClaimedAttribute)
	-- Neither is set until the save has loaded.
	local loaded = typeof(startedAt) == "number" and typeof(claimed) == "number"
	hudButton.Instance.Visible = loaded
	if not loaded then
		return
	end
	local played = math.max(Workspace:GetServerTimeNow() - (startedAt :: number), 0)
	refreshHud(claimed :: number, played)
	if panel:IsOpen() then
		refreshCards(claimed :: number, played)
	end
end

local function buildCards(area: Frame)
	local rows = math.ceil(#LIST / LOOK.Columns)
	local width = (1 - LOOK.Gap * (LOOK.Columns - 1)) / LOOK.Columns
	local height = (1 - LOOK.Gap * 2 * (rows - 1)) / rows
	for index, gift in LIST do
		local column = (index - 1) % LOOK.Columns
		local row = (index - 1) // LOOK.Columns
		local frame = Instance.new("Frame")
		frame.Name = `Gift{index}`
		frame.Position = UDim2.fromScale(column * (width + LOOK.Gap), row * (height + LOOK.Gap * 2))
		frame.Size = UDim2.fromScale(width, height)
		Style.corner(frame)
		Style.outline(frame)

		local heading = text(frame, UDim2.fromScale(0.05, 0.06), UDim2.fromScale(0.9, 0.2))
		heading.Text = string.format(LOOK.HeadingText, gift.minutes)
		local body = text(frame, UDim2.fromScale(0.06, 0.28), UDim2.fromScale(0.88, 0.32))
		body.Text = gift.reward.text
		local button = Button.new({
			Color = LOOK.ReadyColor,
			-- Centred, because a button grows when hovered.
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.79),
			Size = UDim2.fromScale(0.84, 0.28),
			OnClick = function()
				Net.send("ClaimGift", { index = index })
			end,
			Parent = frame,
		})
		frame.Parent = area
		cards[index] = { frame = frame, button = button }
	end
end

local function build()
	panel = Panel.new({ Name = "Gifts", Title = LOOK.Title, Size = LOOK.Size })
	local area = Instance.new("Frame")
	area.Name = "Cards"
	area.BackgroundTransparency = 1
	area.Size = UDim2.fromScale(1, 1)
	area.Parent = panel.Content
	buildCards(area)

	local hud = Instance.new("ScreenGui")
	hud.Name = "GiftHud"
	hud.ResetOnSpawn = false
	hud.DisplayOrder = LOOK.HudOrder
	hudButton = Button.new({
		Color = LOOK.ButtonColor,
		Size = LOOK.ButtonSize,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = LOOK.ButtonPosition,
		OnClick = function()
			panel:Toggle()
		end,
		Parent = hud,
	})
	fill = Instance.new("Frame")
	fill.Name = "Fill"
	fill.BorderSizePixel = 0
	fill.BackgroundColor3 = LOOK.BarColor
	fill.Size = UDim2.fromScale(0, 1)
	Style.corner(fill)
	fill.Parent = hudButton.Instance
	hudButton.Label.ZIndex = fill.ZIndex + 1
	hud.Parent = localPlayer:WaitForChild("PlayerGui")
end

function GiftController.start()
	build()
	refresh()
	panel.Opened:Connect(refresh)
	localPlayer:GetAttributeChangedSignal(GIFTS.StartAttribute):Connect(refresh)
	localPlayer:GetAttributeChangedSignal(GIFTS.ClaimedAttribute):Connect(refresh)
	while true do
		task.wait(LOOK.RefreshSeconds)
		refresh()
	end
end

return GiftController
