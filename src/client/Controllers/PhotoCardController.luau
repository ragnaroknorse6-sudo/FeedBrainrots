--!strict
-- The photo card of a rare creature you just hatched (Config.PhotoCard), and
-- the cards other players show over their heads. Showing one is only a request:
-- ShowcaseService checks that the creature is yours.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local Kit = require(script.Parent.Parent.UI.Kit)
local PhotoCard = require(script.Parent.Parent.UI.PhotoCard)
local Skin = require(script.Parent.Parent.UI.Skin)
local UiSound = require(script.Parent.Parent.UI.UiSound)

local LOOK = Config.PhotoCard
local FULL = Vector2.new(LOOK.Size.X, LOOK.Size.Y + LOOK.ButtonGap + LOOK.ButtonHeight)

local PhotoCardController = {}

local gui: ScreenGui
local open: Frame? = nil
local overHead: { [Player]: BillboardGui } = {}

local function lineOf(creatureId: string, mutation: string?, odds: string?): string
	local rarity = Config.Rarities[Config.Creatures[creatureId].rarity]
	return (if mutation then `{mutation} {rarity.displayName}` else rarity.displayName)
		.. (if odds then `  -  {odds}` else "")
end

local function incomeText(creatureId: string, mutation: string?): string
	local boost = if mutation then (Config.Mutations :: any)[mutation] else nil
	local income = Config.Creatures[creatureId].baseIncome * (if boost then boost.incomeMult else 1)
	return string.format(LOOK.IncomeText, Format.abbreviate(income))
end

local function close()
	if open then
		open:Destroy()
		open = nil
	end
end

local function button(parent: Instance, right: boolean, color: Color3, text: string, run: () -> ())
	local made = Kit.button(
		parent,
		UDim2.new(if right then 0.36 else 0.6, 0, 0, LOOK.ButtonHeight),
		color,
		UDim.new(0, 14)
	)
	made.Name = if right then "Close" else "Show"
	made.AnchorPoint = Vector2.new(if right then 1 else 0, 1)
	made.Position = UDim2.fromScale(if right then 1 else 0, 1)
	Skin.border(made, Skin.edge(color))
	Skin.shade(made)
	ButtonFx.raise(made)
	local label = Kit.label(made, UDim2.fromOffset(6, 4), UDim2.new(1, -12, 1, -8), 18)
	label.TextXAlignment = Enum.TextXAlignment.Center
	label.Text = text
	made.Activated:Connect(function()
		UiSound.play(Config.UiTheme.Sounds.Click)
		run()
	end)
end

-- `uid` is the hatched creature; `odds` like "1 in 67"; `news` replaces the
-- owner line (a full base).
function PhotoCardController.found(
	uid: string,
	creatureId: string,
	mutation: string?,
	odds: string?,
	news: string?
)
	close()
	local holder = Kit.frame(gui, UDim2.fromOffset(FULL.X, FULL.Y))
	holder.AnchorPoint = Vector2.new(0.5, 0.5)
	holder.Position = UDim2.fromScale(0.5, 0.5)
	local scale = Instance.new("UIScale")
	scale.Scale = math.min(gui.AbsoluteSize.Y * LOOK.Room / FULL.Y, LOOK.MaxScale)
	scale.Parent = holder
	open = holder

	local card = PhotoCard.new(holder, {
		creatureId = creatureId,
		line = lineOf(creatureId, mutation, odds),
		income = incomeText(creatureId, mutation),
		owner = news or string.format(LOOK.OwnerText, Players.LocalPlayer.DisplayName),
	})
	card.Rotation = -LOOK.SwingDegrees
	TweenService:Create(
		card,
		TweenInfo.new(LOOK.SwingSeconds, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
		{ Rotation = 0 }
	):Play()
	ButtonFx.pop(card)
	button(holder, false, LOOK.ShowColor, LOOK.ShowText, function()
		Net.send("CreatureAction", { action = "Show", uid = uid })
		close()
	end)
	button(holder, true, LOOK.CloseColor, LOOK.CloseText, close)
	task.delay(LOOK.StaySeconds, function()
		if open == holder then
			close()
		end
	end)
end

local function takeDown(player: Player)
	local old = overHead[player]
	if old then
		old:Destroy()
		overHead[player] = nil
	end
end

local function onShow(userId: number, creatureId: string, mutation: string?, level: number?)
	local player = Players:GetPlayerByUserId(userId)
	local character = if player then player.Character else nil
	local head = if character then character:FindFirstChild("Head") else nil
	if player == nil or head == nil or not head:IsA("BasePart") then
		return
	end
	takeDown(player)
	local board = Instance.new("BillboardGui")
	board.Name = "ShownCard"
	board.Size =
		UDim2.fromOffset(LOOK.Size.X * LOOK.WorldScale + 12, LOOK.Size.Y * LOOK.WorldScale + 16)
	board.SizeOffset = Vector2.new(0, 0.5)
	board.StudsOffsetWorldSpace = Vector3.yAxis * LOOK.WorldHeight
	board.MaxDistance = LOOK.ShowRange
	board.Adornee = head
	board.ResetOnSpawn = false
	local holder = Kit.frame(board, UDim2.fromOffset(LOOK.Size.X, LOOK.Size.Y))
	holder.Position = UDim2.fromOffset(6, 4)
	local scale = Instance.new("UIScale")
	scale.Scale = LOOK.WorldScale
	scale.Parent = holder
	local card = PhotoCard.new(holder, {
		creatureId = creatureId,
		level = level,
		line = lineOf(creatureId, mutation, nil),
		income = incomeText(creatureId, mutation),
		owner = string.format(LOOK.OwnerText, player.DisplayName),
	})
	board.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	overHead[player] = board
	ButtonFx.pop(card)
	task.delay(LOOK.ShowSeconds, function()
		if overHead[player] == board then
			takeDown(player)
		end
	end)
end

function PhotoCardController.start()
	gui = Kit.gui("PhotoCardHud", LOOK.Order)
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	Players.PlayerRemoving:Connect(takeDown)
	Net.listen("Fx", function(payload: any)
		if
			payload.kind == LOOK.FxKind
			and typeof(payload.userId) == "number"
			and typeof(payload.creatureId) == "string"
			and Config.Creatures[payload.creatureId] ~= nil
		then
			onShow(
				payload.userId,
				payload.creatureId,
				if typeof(payload.mutation) == "string" then payload.mutation else nil,
				if typeof(payload.level) == "number" then payload.level else nil
			)
		end
	end)
end

return PhotoCardController
