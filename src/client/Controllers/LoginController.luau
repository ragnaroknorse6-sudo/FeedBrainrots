--!strict
-- The daily calendar panel (step 6.1b): 7 cards, claimed days ticked, today
-- glowing, a Claim button, and a Streak Saver offer after a missed day. Opens
-- by itself when you join with a reward to claim. The server decides the day
-- and pays (LoginService).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Button = require(script.Parent.Parent.UI.Components.Button)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Style = require(script.Parent.Parent.UI.Components.Style)
local OfflineController = require(script.Parent.OfflineController)
local Config = require(ReplicatedStorage.Shared.Config)
local Login = require(ReplicatedStorage.Shared.Math.Login)
local Net = require(ReplicatedStorage.Shared.Net)
local Receipts = require(ReplicatedStorage.Shared.Math.Receipts)
local Types = require(ReplicatedStorage.Shared.Types)

local DAYS = Config.LoginRewards.Days
local LOOK = Config.LoginRewards.Panel
local THEME = Config.UiTheme
local MONEY = Config.Monetization
local SAVER_ID = "StreakSaver"

type Card = { frame: Frame, tick: TextLabel, glow: UIStroke, pulse: Tween }

local LoginController = {}

local panel: Panel.Panel
local claim: Button.Button
local saver: Button.Button
local hudButton: Button.Button
local streakLabel: TextLabel
local cards: { Card } = {}
local state: Types.LoginState? = nil
local autoOpened = false

local function text(parent: Instance, position: UDim2, size: UDim2, color: Color3): TextLabel
	local made = Instance.new("TextLabel")
	made.BackgroundTransparency = 1
	made.Position = position
	made.Size = size
	made.Font = THEME.Fonts.Title
	made.TextColor3 = color
	made.TextScaled = true
	made.TextWrapped = true
	made.Parent = parent
	-- Shrinks on small screens, never grows past the set size.
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = LOOK.TextSize
	limit.Parent = made
	return made
end

local function refresh()
	local login = state
	if login == nil then
		return
	end
	local ready = Login.canClaim(login)
	hudButton:SetText(if ready then LOOK.ButtonReadyText else LOOK.ButtonText)
	hudButton:SetDot(ready)
	hudButton:SetColor(if ready then LOOK.ReadyColor else LOOK.ButtonColor)

	local today = Login.rewardDay(login.streak, #DAYS)
	for day, card in cards do
		local claimed = day < today or (day == today and not ready)
		local glowing = day == today and ready
		card.tick.Visible = claimed
		card.frame.BackgroundColor3 = if claimed
			then LOOK.ClaimedColor
			elseif glowing then LOOK.TodayColor
			else LOOK.CardColor
		card.glow.Color = if glowing then LOOK.GlowColor else THEME.Colors.Outline
		if glowing and panel:IsOpen() then
			card.pulse:Play()
		else
			card.pulse:Cancel()
			card.glow.Thickness = THEME.Outline.Thickness
		end
	end
	streakLabel.Text = `Login streak: {login.streak} day{if login.streak == 1 then "" else "s"}`
	claim:SetEnabled(ready)
	claim:SetText(if ready then LOOK.ClaimText else LOOK.ClaimedText)

	local offer = login.lostStreak > 0
	saver.Instance.Visible = offer
	claim.Instance.Position = UDim2.fromScale(if offer then 0.25 else 0.5, 1)
	if offer then
		local price = MONEY.Consumables[SAVER_ID].robux
		local available = Receipts.productFor(MONEY.ItemTiers, price) ~= nil
		saver:SetText(
			`Save {login.lostStreak}-day streak: {if available
				then `R$ {price}`
				else Config.Shop.RobuxSoonText}`
		)
		saver:SetEnabled(available)
	end
end

local function buildCards(area: Frame)
	local rows = math.ceil(#DAYS / LOOK.Columns)
	local width = (1 - LOOK.Gap * (LOOK.Columns - 1)) / LOOK.Columns
	local height = (1 - LOOK.Gap * 2 * (rows - 1)) / rows
	for day, reward in DAYS do
		local column = (day - 1) % LOOK.Columns
		local row = (day - 1) // LOOK.Columns
		local x = column * (width + LOOK.Gap)
		local frame = Instance.new("Frame")
		frame.Name = `Day{day}`
		frame.Position = UDim2.fromScale(x, row * (height + LOOK.Gap * 2))
		frame.Size = UDim2.fromScale(if day == #DAYS then 1 - x else width, height)
		Style.corner(frame)
		local glow = Instance.new("UIStroke")
		glow.Thickness = THEME.Outline.Thickness
		glow.Parent = frame

		local heading = text(
			frame,
			UDim2.fromScale(0.05, 0.06),
			UDim2.fromScale(0.9, 0.24),
			THEME.Colors.TextDark
		)
		heading.Text = `Day {day}`
		local body = text(
			frame,
			UDim2.fromScale(0.06, 0.32),
			UDim2.fromScale(0.88, 0.4),
			THEME.Colors.TextDark
		)
		body.Text = reward.text
		local tick =
			text(frame, UDim2.fromScale(0.05, 0.73), UDim2.fromScale(0.9, 0.24), LOOK.TickColor)
		tick.Text = LOOK.TickText
		frame.Parent = area

		local pulse = TweenService:Create(
			glow,
			TweenInfo.new(
				LOOK.GlowSeconds,
				Enum.EasingStyle.Sine,
				Enum.EasingDirection.InOut,
				-1,
				true
			),
			{ Thickness = LOOK.GlowThickness }
		)
		cards[day] = { frame = frame, tick = tick, glow = glow, pulse = pulse }
	end
end

local function build()
	panel = Panel.new({ Name = "Login", Title = LOOK.Title, Size = LOOK.Size })
	streakLabel = text(
		panel.Content,
		UDim2.new(),
		UDim2.new(1, 0, 0, LOOK.StreakHeight),
		THEME.Colors.TextDark
	)
	local area = Instance.new("Frame")
	area.Name = "Cards"
	area.BackgroundTransparency = 1
	area.Position = UDim2.fromOffset(0, LOOK.StreakHeight + 8)
	area.Size = UDim2.new(1, 0, 1, -(LOOK.StreakHeight + 8 + LOOK.FooterHeight))
	area.Parent = panel.Content
	buildCards(area)

	claim = Button.new({
		Text = LOOK.ClaimText,
		Color = LOOK.ReadyColor,
		Size = UDim2.new(0.46, 0, 0, LOOK.FooterHeight - 14),
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.fromScale(0.5, 1),
		OnClick = function()
			Net.send("ClaimLogin", {})
		end,
		Parent = panel.Content,
	})
	saver = Button.new({
		Color = "Yellow",
		Size = UDim2.new(0.46, 0, 0, LOOK.FooterHeight - 14),
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.fromScale(0.75, 1),
		OnClick = function()
			Net.send("BuyShopItem", { id = SAVER_ID, currency = "Robux" })
		end,
		Parent = panel.Content,
	})
	saver.Instance.Visible = false

	local hud = Instance.new("ScreenGui")
	hud.Name = "LoginHud"
	hud.ResetOnSpawn = false
	hud.DisplayOrder = LOOK.HudOrder
	hudButton = Button.new({
		Text = LOOK.ButtonText,
		Color = LOOK.ButtonColor,
		Size = LOOK.ButtonSize,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = LOOK.ButtonPosition,
		OnClick = function()
			panel:Toggle()
		end,
		Parent = hud,
	})
	hud.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

-- Once per join, after the Welcome Back popup is out of the way.
local function autoOpen()
	if autoOpened then
		return
	end
	autoOpened = true
	task.wait(LOOK.AutoOpenDelay)
	while OfflineController.isOpen() do
		task.wait(0.5)
	end
	if state and Login.canClaim(state) then
		panel:Open()
	end
end

function LoginController.start()
	build()
	panel.Opened:Connect(refresh)
	panel.Closed:Connect(refresh)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.login then
			state = delta.login
			refresh()
			task.spawn(autoOpen)
		end
	end)
end

return LoginController
