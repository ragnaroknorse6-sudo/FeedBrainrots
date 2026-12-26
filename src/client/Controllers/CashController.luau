--!strict
-- The cash counter with cash per second under it (4.2a), the pending-cash sign
-- over every collect pad (2.8c) and the collect effect (2.8b). Reads the
-- Cash and CashPerSec attributes and each plot's PendingCash.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local HudSwitch = require(script.Parent.Parent.UI.HudSwitch)
local Icon = require(script.Parent.Parent.UI.Icon)
local Kit = require(script.Parent.Parent.UI.Kit)
local Menu = require(script.Parent.Parent.UI.Menu)
local Skin = require(script.Parent.Parent.UI.Skin)
local UiSound = require(script.Parent.Parent.UI.UiSound)

local INCOME = Config.Income
local HUD = Config.Hud
local PILL = HUD.Cash
local COLORS = HUD.Colors
local MONEY = Config.HudPanels.Money
local HYPE = Config.Hype

local CashController = {}

local plotTroves: { [Instance]: Trove.Trove } = {}
local shown: NumberValue
local amountLabel: TextLabel
local rateLabel: TextLabel
local scale: UIScale
local countTween: Tween? = nil
local lastCash: number? = nil
local collectSound: AudioPlayer? = nil

local function label(parent: Instance, position: number, height: number): TextLabel
	local made = Instance.new("TextLabel")
	made.Position = UDim2.fromScale(0, position)
	made.Size = UDim2.fromScale(1, height)
	made.BackgroundTransparency = 1
	made.Font = Enum.Font.FredokaOne
	made.TextColor3 = INCOME.CashColor
	made.TextStrokeTransparency = 0.4
	made.TextScaled = true
	made.Parent = parent
	return made
end

local function corner(parent: Instance)
	local made = Instance.new("UICorner")
	made.CornerRadius = INCOME.Corner
	made.Parent = parent
end

-- The pill beside the map: your cash and what it grows by. Opens the Shop.
local function buildCounter()
	local gui = Kit.gui("CashCounter", PILL.Order)
	local holder = Kit.frame(HudSwitch.besideMap(gui), PILL.Size)
	HudScale.place(
		holder,
		Vector2.new(1, 0),
		Vector2.new(MONEY.Right, MONEY.Top),
		MONEY.PhoneScale,
		Vector2.new(MONEY.PhoneRight, MONEY.PhoneTop)
	)
	local pill = Kit.button(holder, UDim2.fromScale(1, 1), COLORS.CashFill)
	pill.Name = "Cash"
	Skin.border(pill, COLORS.CashBorder)
	Skin.shade(pill)
	ButtonFx.raise(pill, HUD.PillDepth)
	scale = Instance.new("UIScale")
	scale.Parent = pill
	local icon = Icon.new("cash", UDim2.fromOffset(PILL.Icon, PILL.Icon), pill)
	icon.AnchorPoint = Vector2.new(0, 0.5)
	icon.Position = UDim2.new(0, PILL.IconX, 0.5, 0)
	amountLabel = Kit.label(
		pill,
		UDim2.new(0, PILL.TextX, 0.5, 0),
		UDim2.new(1, -PILL.TextX - PILL.RateWidth - 8, 0, PILL.TextSize + 4),
		PILL.TextSize,
		COLORS.CashInk,
		HUD.TitleFont
	)
	amountLabel.AnchorPoint = Vector2.new(0, 0.5)
	rateLabel = Kit.label(
		pill,
		UDim2.new(1, -8, 0.5, 0),
		UDim2.fromOffset(PILL.RateWidth, PILL.RateSize + 4),
		PILL.RateSize,
		COLORS.CashBorder
	)
	rateLabel.AnchorPoint = Vector2.new(1, 0.5)
	rateLabel.TextXAlignment = Enum.TextXAlignment.Right
	-- Until the profile loads and the attributes arrive: never a false $0.
	amountLabel.Text = INCOME.LoadingText
	pill.Activated:Connect(function()
		UiSound.play(Config.UiTheme.Sounds.Click)
		Menu.open("Shop")
	end)

	shown = Instance.new("NumberValue")
	shown.Changed:Connect(function(value: number)
		amountLabel.Text = `${Format.abbreviate(value)}`
	end)
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

-- Counts to the new amount; a gain pops and turns green for a moment.
local function onCash()
	local cash = Players.LocalPlayer:GetAttribute("Cash")
	if typeof(cash) ~= "number" then
		return
	end
	local before = lastCash
	lastCash = cash
	if before == nil then
		shown.Value = cash
		amountLabel.Text = `${Format.abbreviate(cash)}`
		return
	end
	if countTween then
		countTween:Cancel()
	end
	local tween = TweenService:Create(shown, TweenInfo.new(INCOME.TweenSeconds), { Value = cash })
	countTween = tween
	tween:Play()
	if cash > before then
		amountLabel.TextColor3 = COLORS.MintDeep
		TweenService:Create(
			amountLabel,
			TweenInfo.new(INCOME.TweenSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
			{ TextColor3 = COLORS.CashInk }
		):Play()
		scale.Scale = 1
		TweenService:Create(
			scale,
			TweenInfo.new(
				INCOME.PopSeconds,
				Enum.EasingStyle.Quad,
				Enum.EasingDirection.Out,
				0,
				true
			),
			{ Scale = INCOME.PopScale }
		):Play()
	end
end

-- God Mode (Config.Hype): the cash number turns rainbow while it runs.
local function watchGodMode()
	local player = Players.LocalPlayer
	local rainbow = Instance.new("UIGradient")
	rainbow.Color = HYPE.Hud.Rainbow
	rainbow.Enabled = false
	rainbow.Parent = amountLabel
	local function update()
		local ends = player:GetAttribute(HYPE.UntilAttribute)
		local left = if typeof(ends) == "number" then ends - Workspace:GetServerTimeNow() else 0
		rainbow.Enabled = left > 0
		if left > 0 then
			task.delay(left, update)
		end
	end
	player:GetAttributeChangedSignal(HYPE.UntilAttribute):Connect(update)
	update()
end

local function onRate()
	local rate = Players.LocalPlayer:GetAttribute("CashPerSec")
	if typeof(rate) == "number" then
		rateLabel.Text = `+{Format.abbreviate(rate)}/s`
	end
end

-- A sign over the plot's collect pad, kept up to date from its attribute.
local function addSign(plot: Instance)
	local trove = Trove.new()
	plotTroves[plot] = trove
	local found = plot:WaitForChild(INCOME.PadName, 10)
	if found == nil or plotTroves[plot] ~= trove then
		return
	end
	local pad = if found:IsA("BasePart")
		then found
		else found:FindFirstChildWhichIsA("BasePart", true)
	if pad == nil then
		return
	end
	local gui = Instance.new("BillboardGui")
	gui.Name = "PendingCash"
	gui.Size = INCOME.SignSize
	gui.StudsOffsetWorldSpace = Vector3.yAxis * INCOME.SignHeight
	gui.MaxDistance = INCOME.SignMaxDistance
	gui.Adornee = pad
	local text = label(gui, 0, 1)
	text.BackgroundColor3 = INCOME.SignColor
	text.BackgroundTransparency = 0.25
	corner(text)
	gui.Parent = pad
	trove:Add(gui)

	local function update()
		local amount = plot:GetAttribute(INCOME.PendingAttribute)
		text.Text = `${Format.abbreviate(if typeof(amount) == "number" then amount else 0)}`
		-- No sign over a base nobody owns.
		local owner = plot:GetAttribute("OwnerUserId")
		gui.Enabled = owner ~= nil and owner ~= 0
	end
	trove:Connect(plot:GetAttributeChangedSignal(INCOME.PendingAttribute), update)
	trove:Connect(plot:GetAttributeChangedSignal("OwnerUserId"), update)
	update()
end

local function removeSign(plot: Instance)
	local trove = plotTroves[plot]
	plotTroves[plot] = nil
	if trove then
		trove:Destroy()
	end
end

local function popup(position: Vector3, text: string)
	local anchor = Instance.new("Part")
	anchor.Name = "CollectNumber"
	anchor.Anchored = true
	anchor.CanCollide, anchor.CanQuery, anchor.CanTouch = false, false, false
	anchor.Transparency = 1
	anchor.Size = Vector3.one
	anchor.Position = position + Vector3.yAxis * 2
	local gui = Instance.new("BillboardGui")
	gui.Size = INCOME.SignSize
	gui.AlwaysOnTop = true
	gui.Parent = anchor
	local made = label(gui, 0, 1)
	made.Text = text
	made.TextColor3 = INCOME.GainColor
	anchor.Parent = Workspace
	TweenService:Create(anchor, TweenInfo.new(INCOME.PopupSeconds), {
		Position = anchor.Position + Vector3.yAxis * INCOME.PopupRise,
	}):Play()
	task.delay(INCOME.PopupSeconds, anchor.Destroy, anchor)
end

local function onFx(payload: any)
	if payload.kind ~= "Collect" then
		return
	end
	popup(payload.position, `+${Format.abbreviate(payload.amount)}`)
	if collectSound then
		collectSound.TimePosition = 0
		collectSound:Play()
	end
end

-- A 2D player, once Config.Sounds.Collect has a real id.
local function loadSound()
	local id = Config.Sounds.Collect
	if id == nil or id == "rbxassetid://0" then
		return
	end
	local output = Instance.new("AudioDeviceOutput")
	output.Parent = SoundService
	local player = Instance.new("AudioPlayer")
	player.AssetId = id
	player.Volume = Config.SoundVolumes.Collect
	player.Parent = SoundService
	local wire = Instance.new("Wire")
	wire.SourceInstance = player
	wire.TargetInstance = output
	wire.Parent = player
	collectSound = player
end

function CashController.start()
	local player = Players.LocalPlayer
	buildCounter()
	loadSound()
	watchGodMode()
	player:GetAttributeChangedSignal("Cash"):Connect(onCash)
	player:GetAttributeChangedSignal("CashPerSec"):Connect(onRate)
	onCash()
	onRate()
	Net.listen("Fx", onFx)

	local plots = Workspace:WaitForChild("Plots")
	plots.ChildAdded:Connect(function(plot: Instance)
		task.spawn(addSign, plot)
	end)
	plots.ChildRemoved:Connect(removeSign)
	for _, plot in plots:GetChildren() do
		task.spawn(addSign, plot)
	end
end

return CashController
