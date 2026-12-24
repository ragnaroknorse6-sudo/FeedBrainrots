--!strict
-- The goal pill, top centre: the one most useful thing right now (UI/Goal).
-- Green when there is something to collect. Tapping it does or shows it.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextService = game:GetService("TextService")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local BuffRow = require(script.Parent.Parent.UI.BuffRow)
local Goal = require(script.Parent.Parent.UI.Goal)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local HudSwitch = require(script.Parent.Parent.UI.HudSwitch)
local Icon = require(script.Parent.Parent.UI.Icon)
local Kit = require(script.Parent.Parent.UI.Kit)
local Skin = require(script.Parent.Parent.UI.Skin)
local UiSound = require(script.Parent.Parent.UI.UiSound)

local HUD = Config.Hud
local LOOK = HUD.Goal
local COLORS = HUD.Colors
local BUFFS = Config.HudPanels.Buffs
local ONE_LINE = Vector2.new(10_000, 100)

local GoalController = {}

local pill: TextButton
local icon: ImageLabel
local label: TextLabel
local track: Frame
local fill: Frame
local maxWidth = LOOK.MaxWidth
local shownKey: string? = nil
local shownText = ""
local current: Goal.Goal? = nil

local function resize()
	local width = TextService:GetTextSize(shownText, LOOK.TextSize, HUD.Font, ONE_LINE).X
	pill.Size =
		UDim2.fromOffset(math.clamp(width + LOOK.SidePadding, LOOK.MinWidth, maxWidth), LOOK.Height)
end

-- Lines the player has not switched on in the menu stay away.
local function allowed(key: string): boolean
	local switch = LOOK.Switches[key]
	return switch == nil or HudSwitch.on(switch)
end

local function refresh()
	local goal, key = Goal.first(LOOK.Priority, allowed)
	current = goal
	pill.Visible = goal ~= nil
	if goal == nil then
		shownKey = nil
		return
	end
	if goal.text ~= shownText then
		shownText = goal.text
		label.Text = goal.text
		resize()
	end
	local progress = if goal.done then nil else goal.progress
	track.Visible = progress ~= nil
	label.Size =
		UDim2.new(1, -LOOK.SidePadding + 8, 1, if progress then -LOOK.BarHeight - 14 else -8)
	if progress then
		TweenService:Create(
			fill,
			TweenInfo.new(HUD.Tween.Fast),
			{ Size = UDim2.fromScale(math.clamp(progress, 0, 1), 1) }
		):Play()
	end
	if key ~= shownKey then
		shownKey = key
		Icon.set(icon, goal.icon)
		pill.BackgroundColor3 = if goal.done then COLORS.Mint else Config.Hud.GoalColor
		ButtonFx.pop(pill)
	end
end

local function build()
	local gui = Kit.gui("GoalHud", LOOK.Order)
	local holder = Kit.frame(gui, UDim2.fromOffset(0, 0))
	holder.AnchorPoint = Vector2.new(0.5, 0)
	HudScale.attach(holder)

	pill = Kit.button(
		holder,
		UDim2.fromOffset(LOOK.MinWidth, LOOK.Height),
		Config.Hud.GoalColor,
		LOOK.Corner
	)
	pill.Name = "Goal"
	Skin.border(pill)
	Skin.shade(pill)
	pill.AnchorPoint = Vector2.new(0.5, 0)
	pill.Visible = false
	icon = Icon.new("star", UDim2.fromOffset(32, 32), pill)
	icon.AnchorPoint = Vector2.new(0, 0.5)
	icon.Position = UDim2.new(0, 9, 0.5, 0)
	label = Kit.label(pill, UDim2.fromOffset(48, 4), UDim2.new(1, -56, 1, -8), LOOK.TextSize)
	track = Kit.frame(pill, UDim2.new(1, -LOOK.SidePadding, 0, LOOK.BarHeight), COLORS.Track)
	track.Position = UDim2.new(0, 48, 1, -LOOK.BarHeight - 9)
	fill = Kit.frame(track, UDim2.fromScale(0, 1), COLORS.MintDeep)

	local row = BuffRow.new(gui)
	local nowCompact, nowScale = false, 1
	-- Buffs go above the banner; on phones below, clear of the profile.
	local function place()
		local top = if nowCompact then LOOK.PhoneTop else LOOK.Top
		local room = BUFFS.Room * nowScale
		holder.Position = UDim2.new(
			0.5,
			0,
			0,
			top + if row.frame.Visible and row.count > 0 and not nowCompact then room else 0
		)
		row.frame.Position = UDim2.new(0.5, 0, 0, top + if nowCompact then room else 0)
	end
	row.changed = place
	HudSwitch.observe("hudBoosts", function(on: boolean)
		row.frame.Visible = on
		place()
	end)
	HudScale.observe(function(compact: boolean, uiScale: number)
		nowCompact, nowScale = compact, uiScale
		place()
		maxWidth = if compact then LOOK.PhoneMaxWidth else LOOK.MaxWidth
		resize()
	end)
	pill.Activated:Connect(function()
		local goal = current
		if goal and goal.onClick then
			UiSound.play(Config.UiTheme.Sounds.Click)
			goal.onClick()
		end
	end)
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

function GoalController.start()
	build()
	while true do
		refresh()
		task.wait(LOOK.RefreshSeconds)
	end
end

return GoalController
