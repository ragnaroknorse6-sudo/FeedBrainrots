--!strict
-- What a pop looks and sounds like (step C4): a burst for every popped bubble;
-- for a capsule you registered, the full-screen reveal, a money popup and a
-- camera punch on Rare or better. Also the rare-pop banner and short messages.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local TextService = game:GetService("TextService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureVisuals = require(ReplicatedStorage.Shared.CreatureVisuals)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Availability = require(ReplicatedStorage.Shared.Math.Availability)
local Luck = require(ReplicatedStorage.Shared.Math.Luck)
local Net = require(ReplicatedStorage.Shared.Net)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local Kit = require(script.Parent.Parent.UI.Kit)
local Types = require(ReplicatedStorage.Shared.Types)
local BubbleController = require(script.Parent.BubbleController)
local PhotoCardController = require(script.Parent.PhotoCardController)
local SettingsController = require(script.Parent.SettingsController)

local FX = Config.Collection

local MESSAGES = FX.Messages

local PopController = {}

local burstParts: { BasePart } = {}
local nextBurst = 0
local rng = Random.new()
local players: { [string]: AudioPlayer } = {}

local reveal: Frame
local viewport: ViewportFrame
local viewCamera: Camera
local title: TextLabel
local subtitle: TextLabel
local note: TextLabel
local banner: TextLabel
local BANNER_SHOWN = UDim2.fromScale(0.5, FX.Messages.BannerY)
local BANNER_HIDDEN = UDim2.fromScale(0.5, -0.1)
local bannerSlide = TweenInfo.new(FX.BannerSlideSeconds, Enum.EasingStyle.Quad)
local toast: TextLabel
local revealUse, bannerUse, toastUse = 0, 0, 0
local baseFov: number? = nil

local function play(name: string)
	local player = players[name]
	if player then
		player.TimePosition = 0
		player:Play()
	end
end

-- A 2D player per sound that has a real asset id.
local function loadSound(name: string)
	local id = Config.Sounds[name]
	if id == nil or id == "rbxassetid://0" then
		return
	end
	local output = SoundService:FindFirstChildOfClass("AudioDeviceOutput")
	if output == nil then
		output = Instance.new("AudioDeviceOutput")
		output.Parent = SoundService
	end
	local player = Instance.new("AudioPlayer")
	player.AssetId = id
	player.Volume = Config.SoundVolumes[name] or Config.SoundVolumes.Default
	player.Parent = SoundService
	local wire = Instance.new("Wire")
	wire.SourceInstance = player
	wire.TargetInstance = output
	wire.Parent = player
	players[name] = player
end

local function label(parent: Instance, name: string, position: number, height: number): TextLabel
	local made = Instance.new("TextLabel")
	made.Name = name
	made.AnchorPoint = Vector2.new(0.5, 0)
	made.Position = UDim2.fromScale(0.5, position)
	made.Size = UDim2.fromScale(0.8, height)
	made.BackgroundTransparency = 1
	made.TextColor3 = Color3.new(1, 1, 1)
	made.TextStrokeTransparency = 0.3
	made.Font = Enum.Font.FredokaOne
	made.TextScaled = true
	made.Parent = parent
	return made
end

-- A cream pill that is as wide as its text.
local function message(parent: Instance, name: string, position: number): TextLabel
	local made = Kit.label(
		parent,
		UDim2.fromScale(0.5, position),
		UDim2.new(),
		MESSAGES.TextSize,
		Config.Hud.Colors.Ink,
		Config.Hud.TitleFont
	)
	made.Name = name
	made.AnchorPoint = Vector2.new(0.5, 0)
	made.TextXAlignment = Enum.TextXAlignment.Center
	made.BackgroundTransparency = 0
	made.BackgroundColor3 = Config.Hud.Colors.Card
	Kit.corner(made)
	local ring = Instance.new("UIStroke")
	ring.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	ring.Color = Config.Hud.Colors.Track
	ring.Thickness = MESSAGES.Ring
	ring.Parent = made
	local padding = Instance.new("UIPadding")
	padding.PaddingTop, padding.PaddingBottom = UDim.new(0.18, 0), UDim.new(0.18, 0)
	padding.PaddingLeft, padding.PaddingRight = UDim.new(0, 18), UDim.new(0, 18)
	padding.Parent = made
	HudScale.attach(made)
	return made
end

local function fitMessage(made: TextLabel)
	local width =
		TextService:GetTextSize(made.Text, MESSAGES.TextSize, made.Font, Vector2.new(10_000, 100)).X
	made.Size = UDim2.fromOffset(math.min(width + 44, MESSAGES.MaxWidth), MESSAGES.Height)
end

local function screen(name: string, order: number): ScreenGui
	local gui = Instance.new("ScreenGui")
	gui.Name = name
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = order
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	return gui
end

-- Nothing here takes input: frames and labels let taps and clicks through.
local function buildUi()
	local revealGui = screen("PopReveal", 5)
	reveal = Instance.new("Frame")
	reveal.Name = "Glow"
	reveal.Size = UDim2.fromScale(1, 1)
	reveal.BorderSizePixel = 0
	reveal.Visible = false
	reveal.Parent = revealGui
	-- The rarity colour glows in from the top and bottom, clear in the middle.
	local gradient = Instance.new("UIGradient")
	gradient.Rotation = 90
	gradient.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.25),
		NumberSequenceKeypoint.new(0.5, 0.92),
		NumberSequenceKeypoint.new(1, 0.25),
	})
	gradient.Parent = reveal

	viewport = Instance.new("ViewportFrame")
	viewport.AnchorPoint = Vector2.new(0.5, 0.5)
	viewport.Position = UDim2.fromScale(0.5, 0.42)
	viewport.Size = UDim2.fromScale(0.45, 0.45)
	viewport.SizeConstraint = Enum.SizeConstraint.RelativeYY
	viewport.BackgroundTransparency = 1
	viewport.Parent = revealGui
	viewport.Visible = false
	viewCamera = Instance.new("Camera")
	viewCamera.FieldOfView = 30
	viewCamera.Parent = viewport
	viewport.CurrentCamera = viewCamera

	title = label(revealGui, "Title", 0.66, 0.08)
	subtitle = label(revealGui, "Subtitle", 0.74, 0.05)
	note = label(revealGui, "Note", 0.8, 0.04)
	title.Visible, subtitle.Visible, note.Visible = false, false, false

	local messageGui = screen("PopMessages", Config.Shop.Order + 1) -- over the windows
	banner = message(messageGui, "Banner", MESSAGES.BannerY)
	toast = message(messageGui, "Toast", MESSAGES.ToastY)
	banner.Visible, toast.Visible = false, false
end

local function setRevealVisible(visible: boolean)
	reveal.Visible = visible
	viewport.Visible = visible
	title.Visible = visible
	subtitle.Visible = visible
	note.Visible = visible
end

local function showModel(creatureId: string)
	for _, child in viewport:GetChildren() do
		if child:IsA("Model") then
			child:Destroy()
		end
	end
	local folder = ReplicatedStorage:FindFirstChild(Config.Bubbles.CreatureModelsFolder)
	local def = Config.Creatures[creatureId]
	local source = if folder and def then folder:FindFirstChild(def.modelName) else nil
	if source == nil or not source:IsA("Model") then
		return
	end
	local model = source:Clone()
	CreatureVisuals.applyColours(model, creatureId)
	model.Parent = viewport
	local box, size = model:GetBoundingBox()
	local back = size.Magnitude / 2 / math.tan(math.rad(viewCamera.FieldOfView / 2))
	-- Creatures face -Z, so look from in front.
	local eye = box.Position + Vector3.new(0.35, 0.25, -1).Unit * back
	viewCamera.CFrame = CFrame.lookAt(eye, box.Position)
end

local function punch()
	local camera = Workspace.CurrentCamera
	if camera == nil or baseFov then
		return
	end
	local fov = camera.FieldOfView
	baseFov = fov
	local info =
		TweenInfo.new(FX.PunchSeconds, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, true)
	local tween = TweenService:Create(camera, info, { FieldOfView = fov - FX.PunchDegrees })
	tween.Completed:Once(function()
		camera.FieldOfView = fov
		baseFov = nil
	end)
	tween:Play()
end

-- "+$3/s" rising from the player.
local function popup(position: Vector3, text: string, color: Color3)
	local anchor = Instance.new("Part")
	anchor.Name = "PopNumber"
	anchor.Anchored = true
	anchor.CanCollide, anchor.CanQuery, anchor.CanTouch = false, false, false
	anchor.Transparency = 1
	anchor.Size = Vector3.one
	anchor.Position = position
	local gui = Instance.new("BillboardGui")
	gui.Size = UDim2.fromOffset(160, 40)
	gui.AlwaysOnTop = true
	gui.Parent = anchor
	local made = label(gui, "Number", 0, 1)
	made.Size = UDim2.fromScale(1, 1)
	made.Text = text
	made.TextColor3 = color
	anchor.Parent = Workspace
	TweenService:Create(anchor, TweenInfo.new(FX.PopupSeconds), {
		Position = position + Vector3.yAxis * FX.PopupRise,
	}):Play()
	task.delay(FX.PopupSeconds, anchor.Destroy, anchor)
end

local function burst(position: Vector3)
	for _ = 1, FX.BurstParts do
		nextBurst = nextBurst % #burstParts + 1
		local part = burstParts[nextBurst]
		part.Position = position
		part.Size = Vector3.one * FX.BurstSize
		part.Transparency = 0.2
		TweenService:Create(part, TweenInfo.new(FX.BurstSeconds, Enum.EasingStyle.Quad), {
			Position = position + rng:NextUnitVector() * Config.Bubbles.Look.Diameter,
			Size = Vector3.zero,
			Transparency = 1,
		}):Play()
	end
end

local function onPopped(_: number, position: Vector3)
	burst(position)
	play("BubblePop")
end

-- "1 in 67": how rare the creature is at the normal odds.
local function oddsText(def: Types.CreatureDef, mutationChance: number?): string?
	local total, count, now = 0, 0, os.time()
	for _, row in Config.Rarities do
		total += row.spawnWeight
	end
	for _, other in Config.Creatures do
		if other.rarity == def.rarity and Availability.isOpen(other, now) then
			count += 1
		end
	end
	local weight = Config.Rarities[def.rarity].spawnWeight
	local oneIn = Luck.oneIn(weight, total, count, mutationChance)
	return if oneIn then `1 in {Format.abbreviate(oneIn)}` else nil
end

local function onReveal(payload: Types.PopRevealPayload)
	local def = Config.Creatures[payload.creatureId]
	local rarity = Config.Rarities[payload.rarity :: Types.RarityId]
	if def == nil or rarity == nil then
		return
	end
	local mutation = payload.mutation
	local boost = if mutation then (Config.Mutations :: any)[mutation] else nil
	local income =
		`+${Format.abbreviate(def.baseIncome * (if boost then boost.incomeMult else 1))}/s`
	reveal.BackgroundColor3 = rarity.color
	title.Text = def.displayName
	title.TextColor3 = rarity.color
	local odds = oddsText(def, if boost then boost.chance else nil)
	subtitle.Text = (if mutation then `{rarity.displayName} - {mutation}` else rarity.displayName)
		.. (if odds then ` - {odds}` else "")
	local mutationColor = if mutation then (FX.MutationColors :: any)[mutation] else nil
	subtitle.TextColor3 = mutationColor or Color3.new(1, 1, 1)
	note.Text = if payload.stashed
		then `Base full! Sent to stash ({payload.stashCount}/{FX.StashSize})`
		else income
	-- The good ones get a photo card instead of the plain reveal.
	local card = Config.PhotoCard.Rarities[payload.rarity] == true
	if card then
		PhotoCardController.found(
			payload.uid,
			payload.creatureId,
			mutation,
			odds,
			if payload.stashed then note.Text else nil
		)
	else
		showModel(payload.creatureId)
	end
	setRevealVisible(not card)
	reveal.Visible = true

	revealUse += 1
	local use = revealUse
	task.delay(FX.RevealSeconds, function()
		if use == revealUse then
			setRevealVisible(false)
		end
	end)

	local character = Players.LocalPlayer.Character
	if character then
		popup(character:GetPivot().Position, income, rarity.color)
	end
	if FX.PunchRarities[payload.rarity] then
		punch()
		play("RarePop")
	end
end

local function onAnnouncement(payload: Types.AnnouncementPayload)
	if payload.userId ~= Players.LocalPlayer.UserId and SettingsController.hidesAnnouncements() then
		return
	end
	local def = Config.Creatures[payload.creatureId]
	if def == nil then
		return
	end
	local rarity = Config.Rarities[def.rarity]
	local mutation = payload.mutation
	local color = if mutation then (FX.MutationColors :: any)[mutation] else nil
	if payload.how == "Mutated" then
		banner.Text = `{payload.playerName}'s {def.displayName} turned {mutation or "?"}!`
	elseif payload.how == "Combo" then
		banner.Text = `{payload.playerName} found a secret recipe: {def.displayName}!`
	else
		local prefix = if mutation then `{mutation} ` else ""
		banner.Text =
			`{payload.playerName} caught a {prefix}{rarity.displayName} {def.displayName}!`
	end
	fitMessage(banner)
	local ring = banner:FindFirstChildOfClass("UIStroke")
	if ring then
		ring.Color = color or rarity.color
	end
	-- Slides in, holds, slides out (4.2e).
	banner.Position = BANNER_HIDDEN
	banner.Visible = true
	TweenService:Create(banner, bannerSlide, { Position = BANNER_SHOWN }):Play()
	bannerUse += 1
	local use = bannerUse
	task.delay(FX.BannerSeconds, function()
		if use == bannerUse then
			TweenService:Create(banner, bannerSlide, { Position = BANNER_HIDDEN }):Play()
		end
	end)
end

local function onToast(payload: Types.ToastPayload)
	toast.Text = payload.text
	fitMessage(toast)
	toast.Visible = true
	toastUse += 1
	local use = toastUse
	task.delay(FX.BannerSeconds, function()
		if use == toastUse then
			toast.Visible = false
		end
	end)
end

function PopController.init()
	local folder = Instance.new("Folder")
	folder.Name = "PopBursts"
	for i = 1, FX.BurstPool do
		local part = Instance.new("Part")
		part.Shape = Enum.PartType.Ball
		part.Anchored = true
		part.CanCollide, part.CanQuery, part.CanTouch = false, false, false
		part.CastShadow = false
		part.Material = Enum.Material.Neon
		part.Color = FX.BurstColor
		part.Transparency = 1
		part.Parent = folder
		burstParts[i] = part
	end
	folder.Parent = Workspace
	BubbleController.Popped:Connect(onPopped)
end

function PopController.start()
	buildUi()
	loadSound("BubblePop")
	loadSound("RarePop")
	Net.listen("PopReveal", onReveal)
	Net.listen("Announcement", onAnnouncement)
	Net.listen("Toast", onToast)
end

return PopController
