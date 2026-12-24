--!strict
-- Shows the luck built by popping (Config.Luck): a pill with the streak, its
-- timer, the next lucky pop and the party meter, and the words that jump out
-- of each popped bubble. Server: LuckService.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Luck = require(ReplicatedStorage.Shared.Math.Luck)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local HudSwitch = require(script.Parent.Parent.UI.HudSwitch)
local Icon = require(script.Parent.Parent.UI.Icon)
local Kit = require(script.Parent.Parent.UI.Kit)
local Skin = require(script.Parent.Parent.UI.Skin)
local UiSound = require(script.Parent.Parent.UI.UiSound)

local LUCK = Config.Luck
local FEVER = LUCK.Fever
local LOOK = LUCK.Hud
local POPUP = LUCK.Popup
local SOUNDS = LUCK.Sounds
local HUD = Config.Hud
local COLORS = HUD.Colors
local TEXT_LEFT = 46

local LuckController = {}

local pill: Frame
local title: TextLabel
local sub: TextLabel
local fill: Frame
local state: Types.LuckStatePayload? = nil
local lastPop = -math.huge
local shown = false
local timer: Tween? = nil

local function shared(name: string): number
	local value = ReplicatedStorage:GetAttribute(name)
	return if typeof(value) == "number" then value else 0
end

local function multText(mult: number): string
	return (string.format("%.2f", mult):gsub("%.?0+$", ""))
end

local function refresh()
	local now = Workspace:GetServerTimeNow()
	local feverLeft = shared(FEVER.UntilAttribute) - now
	local show = feverLeft > 0 or os.clock() - lastPop < LOOK.HideSeconds
	if show ~= shown then
		shown = show
		if show then
			ButtonFx.pop(pill)
		else
			ButtonFx.unpop(pill)
		end
	end
	if not show then
		return
	end
	local current = state
	local running = current ~= nil and now < current.endsAt
	if current and running then
		title.Text = string.format(LOOK.StreakText, current.streak, multText(current.mult))
	else
		title.Text = LOOK.IdleText
	end
	pill.BackgroundColor3 = if feverLeft > 0 then LOOK.FeverColor else COLORS.Card
	local count, goal = shared(FEVER.CountAttribute), shared(FEVER.GoalAttribute)
	if feverLeft > 0 then
		sub.Text = string.format(LOOK.FeverText, math.ceil(feverLeft))
	elseif goal > 0 and count >= goal then
		sub.Text = LOOK.WaitText
	elseif current and current.untilLucky == 1 then
		sub.Text = string.format(LOOK.NextLuckyText, count, goal)
	else
		local left = if current then current.untilLucky else LUCK.LuckyEvery
		sub.Text = string.format(LOOK.SubText, left, count, goal)
	end
end

local function runTimer(endsAt: number)
	if timer then
		timer:Cancel()
	end
	local left = math.max(endsAt - Workspace:GetServerTimeNow(), 0)
	fill.Size = UDim2.fromScale(math.min(left / LUCK.Streak.WindowSeconds, 1), 1)
	local made = TweenService:Create(
		fill,
		TweenInfo.new(left, Enum.EasingStyle.Linear),
		{ Size = UDim2.fromScale(0, 1) }
	)
	timer = made
	made:Play()
end

local function popup(position: Vector3, text: string, color: Color3)
	local anchor = Instance.new("Part")
	anchor.Name = "LuckPopup"
	anchor.Anchored = true
	anchor.CanCollide, anchor.CanQuery, anchor.CanTouch = false, false, false
	anchor.Transparency = 1
	anchor.Size = Vector3.one
	anchor.Position = position
	local gui = Instance.new("BillboardGui")
	gui.Size = POPUP.Size
	gui.AlwaysOnTop = true
	gui.MaxDistance = POPUP.MaxDistance
	gui.Parent = anchor
	local label = Kit.label(gui, UDim2.new(), UDim2.fromScale(1, 1), 40, color, HUD.TitleFont)
	label.TextXAlignment = Enum.TextXAlignment.Center
	label.Text = text
	local edge = Instance.new("UIStroke")
	edge.Color = COLORS.Dark
	edge.Thickness = 3
	edge.Parent = label
	anchor.Parent = Workspace
	TweenService
		:Create(
			anchor,
			TweenInfo.new(POPUP.Seconds, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
			{
				Position = position + Vector3.yAxis * POPUP.Rise,
			}
		)
		:Play()
	task.delay(POPUP.Seconds, anchor.Destroy, anchor)
end

local function onState(payload: Types.LuckStatePayload)
	state = payload
	lastPop = os.clock()
	refresh()
	runTimer(payload.endsAt)
	ButtonFx.pop(pill)

	local before = Luck.streakMult(payload.streak - 1, LUCK.Streak.Tiers)
	if payload.lucky then
		popup(payload.position, POPUP.LuckyText, POPUP.LuckyColor)
		UiSound.play(SOUNDS.Lucky)
	elseif payload.mult > before then
		popup(
			payload.position,
			string.format(POPUP.TierText, multText(payload.mult)),
			POPUP.TierColor
		)
	elseif payload.streak > 1 then
		popup(payload.position, string.format(POPUP.StreakText, payload.streak), POPUP.StreakColor)
	end
	UiSound.play(
		SOUNDS.Streak,
		math.min(1 + (payload.streak - 1) * SOUNDS.PitchPerPop, SOUNDS.MaxPitch)
	)
end

local function build()
	local gui = Kit.gui("LuckHud", LOOK.Order)
	local holder = Kit.frame(gui, LOOK.Size)
	HudScale.place(holder, Vector2.zero, LOOK.Offset, LOOK.PhoneScale, LOOK.PhoneOffset)
	pill = Kit.frame(holder, UDim2.fromScale(1, 1), COLORS.Card, LOOK.Corner)
	pill.Name = "Luck"
	pill.Visible = false
	Skin.border(pill)
	Skin.shade(pill)
	local icon = Icon.new("star", UDim2.fromOffset(32, 32), pill)
	icon.AnchorPoint = Vector2.new(0, 0.5)
	icon.Position = UDim2.new(0, 8, 0.5, 0)
	local width = UDim.new(1, -TEXT_LEFT - 10)
	title = Kit.label(
		pill,
		UDim2.fromOffset(TEXT_LEFT, 5),
		UDim2.new(width, UDim.new(0, 21)),
		LOOK.TitleSize,
		COLORS.Ink,
		HUD.TitleFont
	)
	local track = Kit.frame(pill, UDim2.new(width, UDim.new(0, LOOK.BarHeight)), COLORS.Track)
	track.Position = UDim2.fromOffset(TEXT_LEFT, 29)
	fill = Kit.frame(track, UDim2.fromScale(0, 1), COLORS.MintDeep)
	sub = Kit.label(
		pill,
		UDim2.fromOffset(TEXT_LEFT, 36),
		UDim2.new(width, UDim.new(0, 17)),
		LOOK.SubSize,
		COLORS.Muted
	)
	HudSwitch.observe("hudLuck", function(on: boolean)
		gui.Enabled = on
	end)
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

function LuckController.start()
	build()
	Net.listen("LuckState", onState)
	ReplicatedStorage:GetAttributeChangedSignal(FEVER.UntilAttribute):Connect(function()
		refresh()
		ButtonFx.pop(pill)
		UiSound.play(SOUNDS.Fever)
	end)
	while true do
		refresh()
		task.wait(LOOK.RefreshSeconds)
	end
end

return LuckController
