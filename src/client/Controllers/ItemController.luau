--!strict
-- The capsule bag bar and the egg timers. Click a capsule (or press its number)
-- to equip it, click again to put it away; the server draws it in your hand.
-- Use an incubator (hold the prompt) to open it. Eggs in incubators get a
-- rarity and countdown label. Server: HatchService.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)

local HATCH = Config.Hatch
local NUMBER_KEYS: { Enum.KeyCode } = {
	Enum.KeyCode.One,
	Enum.KeyCode.Two,
	Enum.KeyCode.Three,
	Enum.KeyCode.Four,
	Enum.KeyCode.Five,
	Enum.KeyCode.Six,
	Enum.KeyCode.Seven,
	Enum.KeyCode.Eight,
	Enum.KeyCode.Nine,
}

type EggLabel = {
	model: Model,
	text: TextLabel,
	name: string,
}

local ItemController = {}

local bar: Frame
local capsules: { Types.CapsuleView } = {}
local selected: string? = nil
local slots: { TextButton } = {}
local eggs: { [Model]: EggLabel } = {}
local sinceRefresh = 0

local function heldNow(): boolean
	local character = Players.LocalPlayer.Character
	return character ~= nil and character:GetAttribute(HATCH.HeldAttribute) == true
end

local function paintSlots()
	local on = selected ~= nil and heldNow()
	for index, slot in slots do
		local stroke = slot:FindFirstChildOfClass("UIStroke")
		local view = capsules[index]
		if stroke and view then
			stroke.Color = if on and view.uid == selected
				then HATCH.SlotEquippedColor
				else HATCH.SlotColor
			stroke.Thickness = if on and view.uid == selected then 4 else 2
		end
	end
end

local function toggle(view: Types.CapsuleView)
	if selected == view.uid and heldNow() then
		selected = nil
		Net.send("ItemAction", { action = "Unequip" })
	else
		selected = view.uid
		Net.send("ItemAction", { action = "Equip", uid = view.uid })
	end
	paintSlots()
end

local function rebuildBar()
	for _, slot in slots do
		slot:Destroy()
	end
	table.clear(slots)
	local stillThere = false
	for index, view in capsules do
		stillThere = stillThere or view.uid == selected
		local slot = Instance.new("TextButton")
		slot.Name = `Capsule{index}`
		slot.LayoutOrder = index
		slot.Size = UDim2.fromOffset(HATCH.SlotSize, HATCH.SlotSize)
		slot.BackgroundColor3 = HATCH.SlotColor
		slot.Font = Enum.Font.FredokaOne
		slot.Text = if index <= #NUMBER_KEYS then `{index}\n?` else "?"
		slot.TextSize = 18
		slot.TextColor3 = Config.Capsule.GoldColor
		slot.AutoButtonColor = true
		local corner = Instance.new("UICorner")
		corner.CornerRadius = HATCH.Corner
		corner.Parent = slot
		local stroke = Instance.new("UIStroke")
		stroke.Color = HATCH.SlotColor
		stroke.Parent = slot
		local style = if view.aura then (Config.Bubbles.Auras :: any)[view.aura] else nil
		if style then
			slot.BackgroundColor3 = style.color
		end
		slot.Activated:Connect(function()
			toggle(view)
		end)
		slot.Parent = bar
		table.insert(slots, slot)
	end
	if not stillThere then
		selected = nil
	end
	bar.Visible = #capsules > 0
	paintSlots()
end

local function onState(delta: Types.StateDelta)
	if delta.capsules then
		capsules = delta.capsules
		rebuildBar()
	end
end

local function buildBar()
	local gui = Instance.new("ScreenGui")
	gui.Name = "CapsuleBag"
	gui.ResetOnSpawn = false

	bar = Instance.new("Frame")
	bar.AnchorPoint = Vector2.new(0.5, 1)
	bar.Position = UDim2.new(0.5, 0, 1, -HATCH.BarBottom)
	bar.Size = UDim2.fromOffset(0, HATCH.SlotSize)
	bar.AutomaticSize = Enum.AutomaticSize.X
	bar.BackgroundTransparency = 1
	bar.Visible = false
	bar.Parent = gui

	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.Padding = UDim.new(0, HATCH.SlotGap)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = bar

	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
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
	buildBar()
end

function ItemController.start()
	Net.listen("StateDelta", onState)

	UserInputService.InputBegan:Connect(function(input: InputObject, processed: boolean)
		if processed then
			return
		end
		local index = table.find(NUMBER_KEYS, input.KeyCode)
		local view = if index then capsules[index] else nil
		if view then
			toggle(view)
		end
	end)

	local function watch(player: Player)
		local function onCharacter(character: Model)
			character:GetAttributeChangedSignal(HATCH.HeldAttribute):Connect(paintSlots)
			paintSlots()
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
