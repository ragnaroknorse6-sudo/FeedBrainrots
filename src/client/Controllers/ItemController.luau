--!strict
-- The egg bag and the egg timers. One button beside the item bar says how many
-- capsules (closed eggs) are in the bag and opens a window with them, stacked by
-- glow. Hold takes one out; the server draws it in your hand.
-- Use an incubator (hold the prompt) to open it. Eggs in incubators get a
-- rarity and countdown label. Server: HatchService.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Button = require(script.Parent.Parent.UI.Components.Button)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Accent = require(script.Parent.Parent.UI.Accent)
local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local EggPicture = require(script.Parent.Parent.UI.EggPicture)
local Hotbar = require(script.Parent.Parent.UI.Hotbar)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local Kit = require(script.Parent.Parent.UI.Kit)
local Skin = require(script.Parent.Parent.UI.Skin)
local Types = require(ReplicatedStorage.Shared.Types)

local HATCH = Config.Hatch
local BAG = HATCH.Bag
local THEME = Config.UiTheme

type EggLabel = {
	model: Model,
	text: TextLabel,
	name: string,
}

type Stack = {
	frame: Frame,
	count: TextLabel,
	button: Button.Button,
	uids: { string },
}

local ItemController = {}

local opener: TextButton
local openerBorder: UIStroke
local badge: TextLabel
local panel: Panel.Panel
local empty: TextLabel
local stacks: { Stack } = {}
local capsules: { Types.CapsuleView } = {}
local selected: string? = nil
local eggs: { [Model]: EggLabel } = {}
local sinceRefresh = 0

local function heldNow(): boolean
	local character = Players.LocalPlayer.Character
	return character ~= nil and character:GetAttribute(HATCH.HeldAttribute) == true
end

local function holds(stack: Stack): boolean
	return selected ~= nil and heldNow() and table.find(stack.uids, selected) ~= nil
end

local function paint()
	local held = selected ~= nil and heldNow()
	opener.Visible = #capsules > 0
	badge.Visible = true
	badge.Text = tostring(#capsules)
	openerBorder.Color = if held then BAG.HeldColor else BAG.BorderColor
	panel.Title.Text = string.format(BAG.Title, #capsules, HATCH.MaxCapsules)
	empty.Visible = #capsules == 0
	for _, stack in stacks do
		local out = holds(stack)
		stack.frame.Visible = #stack.uids > 0
		stack.count.Text = string.format(BAG.CountText, #stack.uids)
		stack.button:SetText(if out then BAG.PutAwayText else BAG.HoldText)
		stack.button:SetColor(if out then "Orange" else "Green")
	end
end

local function use(stack: Stack)
	if holds(stack) then
		selected = nil
		Net.send("ItemAction", { action = "Unequip" })
		paint()
	elseif stack.uids[1] then
		selected = stack.uids[1]
		Net.send("ItemAction", { action = "Equip", uid = selected })
		paint()
		panel:Close() -- on to an incubator
	end
end

local function onState(delta: Types.StateDelta)
	if delta.capsules == nil then
		return
	end
	capsules = delta.capsules
	for _, stack in stacks do
		table.clear(stack.uids)
	end
	local stillThere = false
	for _, view in capsules do
		stillThere = stillThere or view.uid == selected
		local index = 1 -- the plain stack also takes a glow nobody listed
		for at, kind in BAG.Kinds do
			if kind.aura == view.aura then
				index = at
			end
		end
		table.insert(stacks[index].uids, view.uid)
	end
	if not stillThere then
		selected = nil
	end
	paint()
end

local function buildStack(parent: Instance, index: number)
	local kind = BAG.Kinds[index]
	local card = Kit.frame(parent, UDim2.new(), Accent.of(kind.accent), THEME.SmallCorner)
	card.Name = kind.name
	card.LayoutOrder = index
	Skin.border(card)
	Skin.shade(card)
	local egg = EggPicture.new(card, BAG.EggSize, kind.color, kind.second)
	egg.Position = UDim2.new(0.5, 0, 0, BAG.EggY)
	local count = Kit.label(
		card,
		UDim2.new(1, -78, 0, 8),
		UDim2.fromOffset(68, 28),
		BAG.CountSize,
		nil,
		Config.Hud.TitleFont
	)
	count.TextXAlignment = Enum.TextXAlignment.Right
	local name = Kit.label(
		card,
		UDim2.fromOffset(6, BAG.NameY),
		UDim2.new(1, -12, 0, 24),
		BAG.NameSize,
		nil,
		Config.Hud.TitleFont
	)
	name.TextXAlignment = Enum.TextXAlignment.Center
	name.Text = kind.name
	local stack: Stack
	local button = Button.new({
		-- Centred, because a button grows when hovered.
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 1, -BAG.ButtonHeight / 2 - 10),
		Size = UDim2.new(1, -20, 0, BAG.ButtonHeight),
		OnClick = function()
			use(stack)
		end,
		Parent = card,
	})
	stack = { frame = card, count = count, button = button, uids = {} }
	stacks[index] = stack
end

local function buildBag()
	local gui = Kit.gui("CapsuleBag", BAG.DisplayOrder)
	opener =
		Kit.button(gui, UDim2.fromOffset(BAG.ButtonSize, BAG.ButtonSize), BAG.Color, HATCH.Corner)
	opener.Name = "Eggs"
	opener.Visible = false
	openerBorder = Skin.border(opener, BAG.BorderColor)
	Skin.shade(opener)
	EggPicture.new(opener, BAG.ButtonEgg, BAG.Kinds[1].color).Position = UDim2.fromScale(0.5, 0.5)
	badge = Kit.badge(opener)
	ButtonFx.raise(opener, Config.Hud.PillDepth)
	HudScale.attach(opener)
	opener.Activated:Connect(function()
		panel:Toggle()
	end)
	Hotbar.Changed:Connect(function(covered: boolean)
		gui.Enabled = not covered
	end)

	panel = Panel.new({ Name = "Eggs", Size = BAG.Size })
	local list = Instance.new("ScrollingFrame")
	list.BackgroundTransparency = 1
	list.BorderSizePixel = 0
	list.Size = UDim2.fromScale(1, 1)
	list.CanvasSize = UDim2.new()
	list.AutomaticCanvasSize = Enum.AutomaticSize.Y
	list.ScrollingDirection = Enum.ScrollingDirection.Y
	list.ScrollBarThickness = Config.Inventory.ScrollBar
	local edge = Instance.new("UIPadding") -- room for the borders
	edge.PaddingTop, edge.PaddingBottom = UDim.new(0, 4), UDim.new(0, 8)
	edge.Parent = list
	local grid = Instance.new("UIGridLayout")
	grid.CellSize = BAG.CardSize
	grid.CellPadding = UDim2.fromOffset(BAG.CardGap, BAG.CardGap)
	grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
	grid.SortOrder = Enum.SortOrder.LayoutOrder
	grid.Parent = list
	list.Parent = panel.Content
	for index in BAG.Kinds do
		buildStack(list, index)
	end
	empty = Kit.label(panel.Content, UDim2.new(), UDim2.fromScale(1, 1), BAG.NameSize)
	empty.TextXAlignment = Enum.TextXAlignment.Center
	empty.Text = BAG.EmptyText
	paint()

	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
	Hotbar.beside(opener, BAG.Gap)
end

-- Eggs --------------------------------------------------------------------------

local function timeText(left: number): string
	if left <= 0 then
		return HATCH.ReadyText
	end
	local whole = math.ceil(left)
	return string.format("%d:%02d", whole // 60, whole % 60)
end

local function refreshEggs()
	local now = Workspace:GetServerTimeNow()
	for model, egg in eggs do
		local hatchAt = model:GetAttribute("HatchAt")
		if typeof(hatchAt) == "number" then
			local text = `{egg.name} Egg  {timeText(hatchAt - now)}`
			if egg.text.Text ~= text then
				egg.text.Text = text
			end
		end
	end
end

local function addEgg(model: Instance)
	if not model:IsA("Model") or eggs[model] then
		return
	end
	local body = model.PrimaryPart or model:WaitForChild("Body", 5)
	if body == nil or not body:IsA("BasePart") then
		return
	end
	local rarity = model:GetAttribute("Rarity")
	local def = if typeof(rarity) == "string" then (Config.Rarities :: any)[rarity] else nil

	local gui = Instance.new("BillboardGui")
	gui.Size = HATCH.LabelSize
	gui.StudsOffsetWorldSpace = Vector3.yAxis * (HATCH.EggSize.Y / 2 + HATCH.LabelHeight / 2)
	gui.MaxDistance = HATCH.LabelDistance
	gui.AlwaysOnTop = true
	gui.Parent = body
	local text = Instance.new("TextLabel")
	text.Size = UDim2.fromScale(1, 1)
	text.BackgroundTransparency = 1
	text.TextColor3 = if def then def.color else Color3.new(1, 1, 1)
	text.TextStrokeTransparency = 0.3
	text.Font = Enum.Font.FredokaOne
	text.TextScaled = true
	text.Parent = gui

	eggs[model] = { model = model, text = text, name = if def then def.displayName else "" }
	refreshEggs()
end

local function removeEgg(model: Instance)
	if model:IsA("Model") then
		eggs[model] = nil -- the label goes with the model
	end
end

-- Lifecycle ---------------------------------------------------------------------

function ItemController.init()
	buildBag()
end

function ItemController.start()
	Net.listen("StateDelta", onState)

	local function watch(player: Player)
		local function onCharacter(character: Model)
			character:GetAttributeChangedSignal(HATCH.HeldAttribute):Connect(paint)
			paint()
		end
		player.CharacterAdded:Connect(onCharacter)
		if player.Character then
			onCharacter(player.Character)
		end
	end
	watch(Players.LocalPlayer)

	CollectionService:GetInstanceAddedSignal(HATCH.EggTag):Connect(addEgg)
	CollectionService:GetInstanceRemovedSignal(HATCH.EggTag):Connect(removeEgg)
	for _, existing in CollectionService:GetTagged(HATCH.EggTag) do
		task.spawn(addEgg, existing)
	end

	RunService.Heartbeat:Connect(function(dt: number)
		sinceRefresh += dt
		if sinceRefresh >= HATCH.LabelRefreshSeconds then
			sinceRefresh = 0
			refreshEggs()
		end
	end)
end

return ItemController
