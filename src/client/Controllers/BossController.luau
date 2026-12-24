--!strict
-- Boss Brainrot HUD (step 3.5d). While a boss is out, a hunger bar sits at
-- the top of the screen with the top feeders under it; both come only from
-- the server's BossState messages.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local Types = require(ReplicatedStorage.Shared.Types)

local BOSS = Config.Boss
local HUD = BOSS.Hud

local BossController = {}

local holder: Frame
local fill: Frame
local title: TextLabel
local rows: { TextLabel } = {}
local tweenInfo = TweenInfo.new(HUD.TweenSeconds)

local function text(parent: Instance, position: UDim2, size: UDim2): TextLabel
	local label = Instance.new("TextLabel")
	label.Position = position
	label.Size = size
	label.BackgroundTransparency = 1
	label.TextColor3 = HUD.TextColor
	label.TextStrokeTransparency = 0.3
	label.Font = Enum.Font.FredokaOne
	label.TextScaled = true
	label.Parent = parent
	return label
end

local function onState(state: Types.BossStatePayload)
	holder.Visible = state.active
	if not state.active then
		return
	end
	local share = if state.max > 0 then math.clamp(state.hunger / state.max, 0, 1) else 0
	TweenService:Create(fill, tweenInfo, { Size = UDim2.fromScale(share, 1) }):Play()
	title.Text =
		string.format(HUD.Title, Format.abbreviate(state.hunger), Format.abbreviate(state.max))
	for index, row in rows do
		local entry = state.top[index]
		row.Text = if entry then `{index}. {entry.name}  {Format.abbreviate(entry.amount)}` else ""
	end
end

function BossController.start()
	local gui = Instance.new("ScreenGui")
	gui.Name = "Boss"
	gui.ResetOnSpawn = false
	gui.DisplayOrder = HUD.DisplayOrder

	holder = Instance.new("Frame")
	holder.AnchorPoint = Vector2.new(0.5, 0)
	HudScale.attach(holder, HUD.PhoneScale)
	HudScale.observe(function(_compact: boolean, scale: number)
		holder.Position = UDim2.new(0.5, 0, 0, HUD.Top * scale)
	end)
	holder.Size = HUD.Size
	holder.BackgroundColor3 = HUD.BackColor
	holder.Visible = false
	local corner = Instance.new("UICorner")
	corner.Parent = holder
	holder.Parent = gui

	fill = Instance.new("Frame")
	fill.Size = UDim2.fromScale(0, 1)
	fill.BackgroundColor3 = HUD.FillColor
	local fillCorner = Instance.new("UICorner")
	fillCorner.Parent = fill
	fill.Parent = holder

	title = text(holder, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1))
	title.ZIndex = 2
	title.TextColor3 = HUD.TitleColor
	title.TextStrokeTransparency = 1

	for index = 1, BOSS.TopCount do
		local row = text(
			holder,
			UDim2.new(0.5, -HUD.ListWidth / 2, 1, 4 + (index - 1) * HUD.ListRowHeight),
			UDim2.fromOffset(HUD.ListWidth, HUD.ListRowHeight - 2)
		)
		row.TextXAlignment = Enum.TextXAlignment.Left
		rows[index] = row
	end

	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	Net.listen("BossState", onState)
end

return BossController
