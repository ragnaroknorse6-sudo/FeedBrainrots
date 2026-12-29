--!strict
-- The item bar at the bottom: your weapons and hammer, then one Food button
-- (UI/FoodDock). It replaces Roblox's own bar. Tap a slot, press its number, or use L1 and R1.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local ButtonFx = require(script.Parent.Parent.UI.ButtonFx)
local FoodDock = require(script.Parent.Parent.UI.FoodDock)
local Hotbar = require(script.Parent.Parent.UI.Hotbar)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local Icon = require(script.Parent.Parent.UI.Icon)
local Keys = require(script.Parent.Parent.UI.Keys)
local Kit = require(script.Parent.Parent.UI.Kit)
local Skin = require(script.Parent.Parent.UI.Skin)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)

local HUD = Config.Hud
local LOOK = HUD.Hotbar
local COLORS = HUD.Colors
local FEED = Config.Feed
local NUMBER_KEYS = {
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

type Slot = {
	button: TextButton,
	icon: ImageLabel,
	count: TextLabel,
	ring: UIStroke,
	scale: UIScale,
	held: boolean?,
	color: Color3,
}

local FOOD_ORDER = 100 -- after every other slot

local HotbarController = {}

local player = Players.LocalPlayer
local gui: ScreenGui
local bar: Frame
local slots: { Slot } = {}
local tools: { Tool } = {}
local compact = false
local queued = false
local watched = Trove.new() -- this character's bag and hands
local counts = Trove.new() -- the shown tools' attributes

local function idOf(tool: Tool): string
	local weapon = tool:GetAttribute(Config.Weapons.IdAttribute)
	if typeof(weapon) == "string" then
		return weapon
	end
	local hammer = Config.Defence.Hammer.ToolAttribute
	return if tool:GetAttribute(hammer) ~= nil then hammer else tool.Name
end

-- Weapons first, then other tools.
local function rank(tool: Tool): number
	if tool:GetAttribute(Config.Weapons.IdAttribute) ~= nil then
		return 0
	end
	return 1
end

local function humanoidOf(): Humanoid?
	local character = player.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	return if humanoid and humanoid.Health > 0 then humanoid else nil
end

local function toggle(tool: Tool?)
	local humanoid = humanoidOf()
	if tool == nil or humanoid == nil then
		return
	end
	if tool.Parent == player.Character then
		humanoid:UnequipTools()
	else
		humanoid:EquipTool(tool)
	end
end

local function paint(slot: Slot, held: boolean)
	if slot.held == held then
		return
	end
	slot.held = held
	slot.ring.Color = if held then COLORS.SlotHeldBorder else COLORS.SlotBorder
	slot.button.BackgroundColor3 = slot.color
	slot.button.ZIndex = if held then 2 else 1
	local info = TweenInfo.new(HUD.Tween.Fast, Enum.EasingStyle.Back)
	TweenService:Create(slot.scale, info, { Scale = if held then LOOK.SelectedScale else 1 }):Play()
	TweenService:Create(slot.icon, info, {
		Position = UDim2.new(0.5, 0, 0.5, if held then -2 else 0),
	}):Play()
end

local function makeSlot(index: number): Slot
	local holder = Kit.frame(bar, UDim2.fromOffset(LOOK.Slot, LOOK.Slot))
	holder.LayoutOrder = index
	local button = Kit.button(holder, UDim2.fromScale(1, 1), COLORS.Card, LOOK.Corner)
	button.Name = `Slot{index}`
	button.AnchorPoint = Vector2.new(0.5, 1)
	button.Position = UDim2.fromScale(0.5, 1)
	local scale = Instance.new("UIScale")
	scale.Parent = button
	local ring = Skin.border(button, COLORS.SlotBorder)
	Skin.shade(button)
	ButtonFx.raise(button, HUD.PillDepth)
	local icon = Icon.new("star", UDim2.fromScale(0.68, 0.68), button)
	icon.AnchorPoint = Vector2.new(0.5, 0.5)
	icon.Position = UDim2.fromScale(0.5, 0.5)
	local count = Kit.label(button, UDim2.fromScale(0.3, 0.58), UDim2.fromScale(0.64, 0.4), 20)
	count.TextXAlignment = Enum.TextXAlignment.Right
	button.Activated:Connect(function()
		toggle(tools[index])
	end)
	return {
		button = button,
		icon = icon,
		count = count,
		ring = ring,
		scale = scale,
		color = COLORS.Card,
	}
end

local function refreshCounts()
	for index, slot in slots do
		local tool = tools[index]
		local count = if tool then tool:GetAttribute(FEED.ToolCountAttribute) else nil
		slot.count.Text = if typeof(count) == "number" then `x{Format.abbreviate(count)}` else ""
	end
end

local function refresh()
	queued = false
	local found: { Tool } = {}
	local foods: { [string]: Tool } = {}
	counts:Clean()
	for _, place in { player:FindFirstChildOfClass("Backpack"), player.Character } :: { any } do
		for _, child in place:GetChildren() do
			if not child:IsA("Tool") then
				continue
			end
			local food = child:GetAttribute(FEED.ToolFoodAttribute)
			if typeof(food) == "string" then
				foods[food] = child
				counts:Connect(
					child:GetAttributeChangedSignal(FEED.ToolCountAttribute),
					FoodDock.refresh
				)
			else
				table.insert(found, child)
			end
		end
	end
	table.sort(found, function(a: Tool, b: Tool)
		local ra, rb = rank(a), rank(b)
		if ra ~= rb then
			return ra < rb
		end
		return a.Name < b.Name
	end)
	tools = found
	local most = if compact then LOOK.PhoneMaxSlots else LOOK.MaxSlots
	for index = 1, math.min(#found, most) do
		local slot = slots[index]
		if slot == nil then
			slot = makeSlot(index)
			slots[index] = slot
		end
		local tool = found[index]
		Icon.set(slot.icon, Icon.forItem(idOf(tool)))
		local kind = rank(tool)
		slot.color = if kind == 0 then LOOK.WeaponColor else LOOK.ToolColor
		slot.button.BackgroundColor3 = slot.color
		paint(slot, tool.Parent == player.Character)
		counts:Connect(tool:GetAttributeChangedSignal(FEED.ToolCountAttribute), refreshCounts)
	end
	for index, slot in slots do
		(slot.button.Parent :: Frame).Visible = index <= math.min(#found, most)
	end
	FoodDock.set(foods)
	bar.Visible = true
	refreshCounts()
end

-- An equip moves the Tool twice; one redraw is enough.
local function queue()
	if not queued then
		queued = true
		task.defer(refresh)
	end
end

local function cycle(by: number)
	local shown = math.min(#tools, if compact then LOOK.PhoneMaxSlots else LOOK.MaxSlots)
	if shown == 0 then
		return
	end
	local at = 0
	for index = 1, shown do
		if tools[index].Parent == player.Character then
			at = index
		end
	end
	local nextIndex = if at == 0 then (if by > 0 then 1 else shown) else (at - 1 + by) % shown + 1
	if nextIndex ~= at then
		toggle(tools[nextIndex])
	end
end

local function bindKeys()
	local context = Keys.context("Hotbar")
	for index, key in NUMBER_KEYS do
		Keys.bind(context, `Slot{index}`, { key }, function()
			local shown = slots[index]
			if shown and (shown.button.Parent :: Frame).Visible then
				toggle(tools[index])
			end
		end)
	end
	Keys.bind(context, "Food", { Enum.KeyCode.G }, FoodDock.toggle)
	Keys.bind(context, "Previous", { Enum.KeyCode.ButtonL1 }, function()
		cycle(-1)
	end)
	Keys.bind(context, "Next", { Enum.KeyCode.ButtonR1 }, function()
		cycle(1)
	end)
end

local function onCharacter(character: Model)
	watched:Clean()
	watched:Connect(character.ChildAdded, queue)
	watched:Connect(character.ChildRemoved, queue)
	local backpack = player:WaitForChild("Backpack")
	if player.Character ~= character then
		return
	end
	watched:Connect(backpack.ChildAdded, queue)
	watched:Connect(backpack.ChildRemoved, queue)
	queue()
end

function HotbarController.start()
	StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
	gui = Kit.gui("HotbarHud", LOOK.Order)
	local pad = UDim.new(0, LOOK.TrayPadding)
	bar = Kit.frame(
		gui,
		UDim2.fromOffset(0, LOOK.Slot + LOOK.TrayPadding * 2),
		COLORS.Tray,
		LOOK.TrayCorner
	)
	Skin.border(bar, COLORS.SlotBorder)
	Skin.depth(bar)
	bar.AnchorPoint = Vector2.new(0.5, 1)
	local room = Instance.new("UIPadding")
	room.PaddingTop, room.PaddingBottom = pad, pad
	room.PaddingLeft, room.PaddingRight = pad, pad
	room.Parent = bar
	bar.Name = "Bar"
	bar.AutomaticSize = Enum.AutomaticSize.X
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, LOOK.Gap)
	layout.Parent = bar
	HudScale.attach(bar, LOOK.PhoneSlot / LOOK.Slot)
	HudScale.observe(function(nowCompact: boolean)
		compact = nowCompact
		bar.Position = UDim2.new(0.5, 0, 1, if nowCompact then -LOOK.PhoneBottom else -LOOK.Bottom)
		queue()
	end)
	Hotbar.Changed:Connect(function(covered: boolean)
		gui.Enabled = not covered
	end)
	gui.Parent = player:WaitForChild("PlayerGui")
	FoodDock.build(bar, FOOD_ORDER)
	Hotbar.setBar(bar)
	bindKeys()
	player.CharacterAdded:Connect(onCharacter)
	if player.Character then
		onCharacter(player.Character)
	end
end

return HotbarController
