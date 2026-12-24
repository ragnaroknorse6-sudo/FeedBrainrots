--!strict
-- Playtime gifts (step 6.4a): the gift bar, which fills and counts down to the
-- next gift, and a panel with all six. The server keeps the real time and pays
-- (GiftService).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Accent = require(script.Parent.Parent.UI.Accent)
local Button = require(script.Parent.Parent.UI.Components.Button)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Goal = require(script.Parent.Parent.UI.Goal)
local Icon = require(script.Parent.Parent.UI.Icon)
local Menu = require(script.Parent.Parent.UI.Menu)
local Style = require(script.Parent.Parent.UI.Components.Style)
local Config = require(ReplicatedStorage.Shared.Config)
local Gifts = require(ReplicatedStorage.Shared.Math.Gifts)
local Net = require(ReplicatedStorage.Shared.Net)

local GIFTS = Config.Gifts
local LIST = GIFTS.Gifts
local LOOK = GIFTS.Panel
local GOAL = Config.Hud.Goal
local THEME = Config.UiTheme

type Card = { frame: Frame, button: Button.Button }

local GiftController = {}

local localPlayer = Players.LocalPlayer
local panel: Panel.Panel
local hudButton: Menu.Entry
local cards: { Card } = {}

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

local function openPanel()
	panel:Toggle()
end

local readyGoal: Goal.Goal =
	{ icon = "gift", text = GOAL.GiftReadyText, done = true, onClick = openPanel }

local function clock(seconds: number): string
	local whole = math.ceil(seconds)
	return string.format("%d:%02d", whole // 60, whole % 60)
end

local function refreshHud(claimed: number, played: number)
	local ready = Gifts.anyReady(LIST, claimed, played)
	local nextIndex = Gifts.nextLocked(LIST, played)
	hudButton:SetDot(ready)
	Goal.set("GiftReady", if ready then readyGoal else nil)
	Goal.set(
		"GiftNext",
		if nextIndex
			then {
				icon = "gift",
				text = string.format(
					GOAL.GiftNextText,
					clock(Gifts.secondsLeft(LIST, nextIndex, played))
				),
				progress = Gifts.progress(LIST, nextIndex, played),
				onClick = openPanel,
			}
			else nil
	)
end

local function refreshCards(claimed: number, played: number)
	for index, card in cards do
		local taken = Gifts.isClaimed(claimed, index)
		local ready = Gifts.canClaim(LIST, claimed, index, played)
		card.frame.BackgroundColor3 = if taken
			then LOOK.CardClaimedColor
			elseif ready then LOOK.CardReadyColor
			else Accent.card(index)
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
	hudButton:SetVisible(loaded)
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

		local heading = text(frame, UDim2.fromScale(0.05, 0.04), UDim2.fromScale(0.9, 0.15))
		heading.Text = string.format(LOOK.HeadingText, gift.minutes)
		local body = text(frame, UDim2.fromScale(0.06, 0.46), UDim2.fromScale(0.88, 0.16))
		body.Text = gift.reward.text
		Icon.reward(gift.reward, UDim2.fromScale(0.5, 0.2), UDim2.fromScale(0.9, 0.26), frame)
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

	hudButton = Menu.button("Gifts", function()
		panel:Toggle()
	end)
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
