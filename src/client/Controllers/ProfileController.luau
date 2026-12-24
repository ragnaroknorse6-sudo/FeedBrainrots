--!strict
-- Top left: health, progress to the next rebirth and, when switched on in the
-- menu, walking speed. Reads attributes and the state the server sends.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local Burst = require(script.Parent.Parent.UI.Burst)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local HudSwitch = require(script.Parent.Parent.UI.HudSwitch)
local Icon = require(script.Parent.Parent.UI.Icon)
local Kit = require(script.Parent.Parent.UI.Kit)
local Motion = require(script.Parent.Parent.UI.Motion)
local Menu = require(script.Parent.Parent.UI.Menu)
local Net = require(ReplicatedStorage.Shared.Net)
local RebirthJobs = require(ReplicatedStorage.Shared.Math.RebirthJobs)
local Skin = require(script.Parent.Parent.UI.Skin)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)
local UiSound = require(script.Parent.Parent.UI.UiSound)

local LOOK = Config.HudPanels.Profile
local HUD = Config.Hud
local COLORS = HUD.Colors
local WHITE = Color3.new(1, 1, 1)

type Box = { X: number, Y: number, Width: number, Height: number }

local ProfileController = {}

local player = Players.LocalPlayer
local body = Trove.new() -- this character's connections
local jobs: { [string]: number } = {}
local levelLabel: TextLabel
local xpLabel: TextLabel
local xpFill: Frame
local healthFill: Frame
local healthLabel: TextLabel
local speedLabel: TextLabel
local starIcon: ImageLabel
local heartBeat: Tween
local hitFlash: Frame
local lastDone: number? = nil
local lastHealth: number? = nil

local function numberOf(attribute: string): number
	local value = player:GetAttribute(attribute)
	return if typeof(value) == "number" then value else 0
end

local function opens(button: TextButton, id: string)
	button.Activated:Connect(function()
		UiSound.play(Config.UiTheme.Sounds.Click)
		Menu.open(id)
	end)
end

local function boxed(parent: Instance, box: Box, color: Color3, radius: UDim?): TextButton
	local made = Kit.button(parent, UDim2.fromOffset(box.Width, box.Height), color, radius)
	made.Position = UDim2.fromOffset(box.X, box.Y)
	return made
end

-- White text with a dark edge, over a bar.
local function barText(parent: Instance, size: number): TextLabel
	local made = Kit.label(
		parent,
		UDim2.new(0, 24, 0.5, 0),
		UDim2.new(1, -32, 0, size + 3),
		size,
		WHITE,
		HUD.TitleFont
	)
	made.AnchorPoint = Vector2.new(0, 0.5)
	made.TextXAlignment = Enum.TextXAlignment.Center
	made.ZIndex = 3
	local edge = Instance.new("UIStroke")
	edge.Color = COLORS.Dark
	edge.Thickness = 1.5
	edge.Parent = made
	return made
end

local function bar(
	parent: Instance,
	box: Box,
	color: Color3,
	track: Color3
): (TextButton, Frame, TextLabel)
	local back = boxed(parent, box, track, LOOK.Corner)
	Skin.border(back, COLORS.Dark, LOOK.Thickness)
	Skin.depth(back)
	local fill = Kit.frame(back, UDim2.fromScale(0, 1), color, LOOK.Corner)
	Skin.shade(fill)
	local gloss = Kit.frame(back, UDim2.new(1, -LOOK.Gloss.Inset * 2, LOOK.Gloss.Height, 0), WHITE)
	gloss.Position = UDim2.fromOffset(LOOK.Gloss.Inset, LOOK.Gloss.Top)
	gloss.BackgroundTransparency = LOOK.Gloss.Transparency
	gloss.ZIndex = 2
	return back, fill, barText(back, LOOK.TextSize)
end

-- Over the left end of a bar.
local function emblem(piece: GuiObject)
	piece.AnchorPoint = Vector2.new(0.5, 0.5)
	piece.Position = UDim2.fromScale(0, 0.5)
	piece.ZIndex = 4
end

local function setFill(fill: Frame, share: number)
	TweenService:Create(
		fill,
		TweenInfo.new(HUD.Tween.Fast),
		{ Size = UDim2.fromScale(math.clamp(share, 0, 1), 1) }
	):Play()
end

local function refreshLevel()
	local rebirths = numberOf("Rebirths")
	levelLabel.Text = tostring(rebirths + 1)
	local chapters = Config.RebirthJobs[rebirths + 1]
	if chapters == nil then
		xpLabel.Text = LOOK.XpFullText
		setFill(xpFill, 1)
		return
	end
	local done, total = RebirthJobs.count(chapters, jobs)
	xpLabel.Text = string.format(LOOK.XpText, done, total)
	if lastDone and done > lastDone then
		Burst.over(starIcon)
	end
	lastDone = done
	setFill(xpFill, if total > 0 then done / total else 1)
end

local function onCharacter(character: Model)
	body:Clean()
	local humanoid = character:WaitForChild("Humanoid", 10)
	if humanoid == nil or not humanoid:IsA("Humanoid") or player.Character ~= character then
		return
	end
	local function health()
		local now, most = math.ceil(humanoid.Health), math.ceil(humanoid.MaxHealth)
		healthLabel.Text = string.format(LOOK.HealthText, now, most)
		local share = if most > 0 then now / most else 0
		setFill(healthFill, share)
		if lastHealth and now < lastHealth then
			hitFlash.BackgroundTransparency = 0.2
			TweenService
				:Create(hitFlash, TweenInfo.new(LOOK.HitSeconds), { BackgroundTransparency = 1 })
				:Play()
		end
		lastHealth = now
		if share < LOOK.LowShare and share > 0 and Motion.on() then
			heartBeat:Play()
		else
			heartBeat:Cancel()
		end
		for _, state in LOOK.HealthStates do
			if share >= state.from then
				healthFill.BackgroundColor3 = state.color
				break
			end
		end
	end
	local function speed()
		speedLabel.Text = string.format(LOOK.SpeedText, math.round(humanoid.WalkSpeed))
	end
	body:Connect(humanoid.HealthChanged, health)
	body:Connect(humanoid:GetPropertyChangedSignal("MaxHealth"), health)
	body:Connect(humanoid:GetPropertyChangedSignal("WalkSpeed"), speed)
	health()
	speed()
end

local function build()
	local gui = Kit.gui("ProfileHud", Config.HudPanels.Order)
	local holder = Kit.frame(gui, UDim2.fromOffset(LOOK.Size.X, LOOK.Size.Y))
	holder.Name = "Profile"
	HudScale.place(holder, Vector2.zero, LOOK.Offset, LOOK.PhoneScale, LOOK.PhoneOffset)

	local healthBar
	healthBar, healthFill, healthLabel =
		bar(holder, LOOK.Health, LOOK.HealthStates[1].color, LOOK.HealthTrack)
	healthBar.Name = "Health"
	healthBar.Active = false
	local disc = Kit.frame(healthBar, UDim2.fromOffset(LOOK.Badge, LOOK.Badge), LOOK.BadgeColor)
	emblem(disc)
	Skin.border(disc, COLORS.Dark, LOOK.Thickness)
	Skin.depth(disc)
	Skin.shade(disc)
	local heart = Icon.new("heart", UDim2.fromOffset(LOOK.Heart, LOOK.Heart), disc)
	heart.AnchorPoint = Vector2.new(0.5, 0.5)
	heart.Position = UDim2.fromScale(0.5, 0.52)
	local heartScale = Instance.new("UIScale")
	heartScale.Parent = heart
	heartBeat = TweenService:Create(
		heartScale,
		TweenInfo.new(LOOK.BeatSeconds, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
		{ Scale = LOOK.BeatScale }
	)
	hitFlash = Kit.frame(healthBar, UDim2.fromScale(1, 1), WHITE, LOOK.Corner)
	hitFlash.BackgroundTransparency = 1
	hitFlash.ZIndex = 3
	local xpBar
	xpBar, xpFill, xpLabel = bar(holder, LOOK.Xp, LOOK.XpColor, LOOK.XpTrack)
	xpBar.Name = "Xp"
	local star = Icon.new("star", UDim2.fromOffset(LOOK.Star, LOOK.Star), xpBar)
	emblem(star)
	starIcon = star
	levelLabel = Kit.label(
		star,
		UDim2.fromScale(0.5, 0.53),
		UDim2.fromScale(0.5, 0.4),
		LOOK.StarText,
		WHITE,
		HUD.TitleFont
	)
	levelLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	levelLabel.TextXAlignment = Enum.TextXAlignment.Center
	levelLabel.ZIndex = 5
	opens(xpBar, "Rebirth")

	local speed = boxed(holder, LOOK.Speed, COLORS.Card)
	speed.Name = "Speed"
	Skin.border(speed)
	opens(speed, "Speed")
	local shoe = Icon.new("speed", UDim2.fromOffset(LOOK.Icon, LOOK.Icon), speed)
	shoe.AnchorPoint = Vector2.new(0, 0.5)
	shoe.Position = UDim2.new(0, -LOOK.Icon / 4, 0.5, 0)
	speedLabel = barText(speed, LOOK.TextSize)
	HudSwitch.observe("hudSpeed", function(on: boolean)
		speed.Visible = on
	end)
	gui.Parent = player:WaitForChild("PlayerGui")
end

function ProfileController.start()
	build()
	player:GetAttributeChangedSignal("Rebirths"):Connect(refreshLevel)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.rebirthJobs then
			jobs = delta.rebirthJobs
			refreshLevel()
		end
	end)
	refreshLevel()
	player.CharacterAdded:Connect(onCharacter)
	if player.Character then
		onCharacter(player.Character)
	end
end

return ProfileController
