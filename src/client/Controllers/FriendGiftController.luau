--!strict
-- The gift window (Config.FriendGifts): pick a friend who is here, then give
-- them a creature, capsule, food or item (tap twice). Opened from the Friends
-- window. The server checks and moves everything (FriendGiftService).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Config = require(ReplicatedStorage.Shared.Config)
local FriendGift = require(ReplicatedStorage.Shared.Math.FriendGift)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local Button = require(script.Parent.Parent.UI.Components.Button)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local CreaturePicture = require(script.Parent.Parent.UI.CreaturePicture)
local EggPicture = require(script.Parent.Parent.UI.EggPicture)
local Icon = require(script.Parent.Parent.UI.Icon)
local Kit = require(script.Parent.Parent.UI.Kit)
local Skin = require(script.Parent.Parent.UI.Skin)

local GIFTS = Config.FriendGifts
local LOOK = GIFTS.Panel
local COLORS = Config.Hud.Colors
local THEME = Config.UiTheme
local ANYONE = GIFTS.AnyoneInStudio and RunService:IsStudio()
local player = Players.LocalPlayer

type Row = {
	key: string,
	name: string,
	info: string,
	draw: (parent: Frame) -> (),
	kind: "Creature" | "Capsule" | "Food" | "Item",
	id: string,
}

local FriendGiftController = {}

local panel: Panel.Panel
local toButton: Button.Button
local amountButton: Button.Button
local list: ScrollingFrame
local empty: TextLabel
local rowButtons: { Button.Button } = {}

local friends: { Player } = {}
local chosen: Player? = nil
local looking = 0 -- friend checks still waiting for an answer
local lookId = 0 -- the newest check; older answers are dropped
local amountIndex = 1
local confirming: string? = nil -- the row tapped once
local queued = false

local creatures: { Types.CreatureRecord } = {}
local stash: { Types.CreatureRecord } = {}
local capsules: { Types.CapsuleView } = {}
local foods: { [string]: number } = {}
local owned: { [string]: boolean } = {}

local queueRefresh: () -> ()

-- What can be given ------------------------------------------------------------

local function icon(name: string): (Frame) -> ()
	return function(parent: Frame)
		local image = Icon.new(name, UDim2.fromScale(LOOK.IconScale, LOOK.IconScale), parent)
		image.AnchorPoint = Vector2.new(0.5, 0.5)
		image.Position = UDim2.fromScale(0.5, 0.5)
	end
end

local function addCreatures(rows: { Row }, records: { Types.CreatureRecord }, info: string)
	for _, record in records do
		local def = Config.Creatures[record.id]
		if def then
			table.insert(rows, {
				key = record.uid,
				kind = "Creature",
				id = record.uid,
				name = if record.mutation
					then `{record.mutation} {def.displayName}`
					else def.displayName,
				info = string.format(info, record.level),
				draw = function(parent: Frame)
					CreaturePicture.new(parent):Set(record.id, record.level)
				end,
			})
		end
	end
end

local function collectRows(): { Row }
	local rows: { Row } = {}
	addCreatures(rows, creatures, LOOK.CreatureInfo)
	addCreatures(rows, stash, LOOK.StashInfo)
	for _, view in capsules do
		table.insert(rows, {
			key = view.uid,
			kind = "Capsule",
			id = view.uid,
			name = LOOK.CapsuleName,
			info = LOOK.CapsuleInfo,
			draw = function(parent: Frame)
				local kinds = Config.Hatch.Bag.Kinds
				local kind = kinds[1]
				for _, each in kinds do
					if each.aura == view.aura then
						kind = each
					end
				end
				EggPicture.new(parent, LOOK.EggSize, kind.color, kind.second).Position =
					UDim2.fromScale(0.5, 0.5)
			end,
		})
	end

	local foodIds: { string } = {}
	for id in Config.Foods do
		if (foods[id] or 0) > 0 then
			table.insert(foodIds, id)
		end
	end
	table.sort(foodIds)
	for _, id in foodIds do
		table.insert(rows, {
			key = id,
			kind = "Food",
			id = id,
			name = Config.Foods[id :: Types.FoodId].displayName,
			info = string.format(LOOK.FoodInfo, foods[id]),
			draw = icon(Icon.forItem(id, "Food")),
		})
	end

	local itemIds: { string } = {}
	for id in owned do
		if FriendGift.canGiveItem(Config.Catalog[id]) then
			table.insert(itemIds, id)
		end
	end
	table.sort(itemIds)
	for _, id in itemIds do
		local item = Config.Catalog[id]
		table.insert(rows, {
			key = id,
			kind = "Item",
			id = id,
			name = item.name,
			info = item.category,
			draw = icon(Icon.forItem(id, item.category)),
		})
	end
	return rows
end

-- Drawing ------------------------------------------------------------------------

local function give(row: Row)
	local friend = chosen
	if friend == nil then
		return
	end
	if confirming ~= row.key then
		confirming = row.key
		queueRefresh()
		return
	end
	confirming = nil
	Net.send(
		"SendGift",
		{
			to = friend.UserId,
			kind = row.kind,
			id = row.id,
			count = if row.kind == "Food"
				then FriendGift.foodCount(foods[row.id] or 0, LOOK.Amounts[amountIndex])
				else nil,
		} :: Types.SendGiftPayload
	)
	queueRefresh()
end

local function addRow(row: Row, order: number)
	local frame =
		Kit.frame(nil, UDim2.new(1, -10, 0, LOOK.RowHeight), COLORS.Soft, THEME.SmallCorner)
	frame.LayoutOrder = order
	Skin.border(frame, nil, THEME.Skin.ButtonThickness)
	local back = Kit.frame(
		frame,
		UDim2.fromOffset(LOOK.PictureSize, LOOK.PictureSize),
		COLORS.Card,
		THEME.SmallCorner
	)
	back.AnchorPoint = Vector2.new(0, 0.5)
	back.Position = UDim2.new(0, 8, 0.5, 0)
	row.draw(back)

	local left = LOOK.PictureSize + 20
	local width = UDim2.new(1, -left - LOOK.ButtonWidth - 18, 0.4, 0)
	Kit.label(frame, UDim2.new(0, left, 0.1, 0), width, LOOK.NameSize, nil, Config.Hud.TitleFont).Text =
		row.name
	Kit.label(frame, UDim2.new(0, left, 0.52, 0), width, LOOK.InfoSize, COLORS.Muted).Text =
		row.info

	local sure = confirming == row.key
	table.insert(
		rowButtons,
		Button.new({
			Text = if sure then LOOK.ConfirmText else LOOK.GiveText,
			Color = if sure then "Orange" else "Green",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(1, -8 - LOOK.ButtonWidth / 2, 0.5, 0),
			Size = UDim2.fromOffset(LOOK.ButtonWidth, LOOK.RowHeight - LOOK.ButtonInset),
			OnClick = function()
				give(row)
			end,
			Parent = frame,
		})
	)
	frame.Parent = list
end

local function refresh()
	queued = false
	if not panel:IsOpen() then
		return
	end
	for _, button in rowButtons do
		button:Destroy()
	end
	table.clear(rowButtons)
	for _, child in list:GetChildren() do
		if child:IsA("Frame") then
			child:Destroy()
		end
	end

	local friend = chosen
	toButton.Instance.Visible = friend ~= nil
	amountButton.Instance.Visible = friend ~= nil
	if friend == nil then
		empty.Text = if looking > 0 then LOOK.LookingText else LOOK.NoFriendsText
		empty.Visible = true
		return
	end
	toButton:SetText(
		string.format(if #friends > 1 then LOOK.NextText else LOOK.ToText, friend.DisplayName)
	)
	local amount = LOOK.Amounts[amountIndex]
	amountButton:SetText(
		string.format(LOOK.AmountText, if amount > 0 then tostring(amount) else LOOK.AllText)
	)
	local rows = collectRows()
	for order, row in rows do
		addRow(row, order)
	end
	empty.Text = LOOK.NothingText
	empty.Visible = #rows == 0
end

-- Several changes in one frame draw once.
function queueRefresh()
	if not queued and panel:IsOpen() then
		queued = true
		task.defer(refresh)
	end
end

-- Friends ------------------------------------------------------------------------

local function addFriend(other: Player)
	table.insert(friends, other)
	chosen = chosen or other
end

-- Asks which players here are friends; each answer may take a moment.
local function findFriends()
	lookId += 1
	local id = lookId
	table.clear(friends)
	chosen = nil
	looking = 0
	for _, other in Players:GetPlayers() do
		if other == player then
			continue
		elseif ANYONE then
			addFriend(other)
			continue
		end
		looking += 1
		task.spawn(function()
			local ok, isFriend = pcall(player.IsFriendsWithAsync, player, other.UserId)
			if id ~= lookId then
				return
			end
			looking -= 1
			if ok and isFriend and other.Parent == Players then
				addFriend(other)
			end
			queueRefresh()
		end)
	end
end

local function nextFriend()
	if #friends > 1 then
		local index = if chosen then table.find(friends, chosen) or 0 else 0
		chosen = friends[index % #friends + 1]
		confirming = nil
		queueRefresh()
	end
end

local function onLeft(other: Player)
	local index = table.find(friends, other)
	if index then
		table.remove(friends, index)
		if chosen == other then
			chosen = friends[1]
			confirming = nil -- never give to someone they didn't pick
		end
		queueRefresh()
	end
end

local function build()
	panel = Panel.new({ Name = "FriendGift", Title = LOOK.Title, Size = LOOK.Size })
	local function topButton(x: number, color: string, onClick: () -> ()): Button.Button
		return Button.new({
			Color = color,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(x, 0, 0, LOOK.TopHeight / 2),
			Size = UDim2.new(0.5, -LOOK.TopGap * 2, 0, LOOK.TopHeight - LOOK.TopGap),
			OnClick = onClick,
			Parent = panel.Content,
		})
	end
	toButton = topButton(0.25, "Blue", nextFriend)
	amountButton = topButton(0.75, "Yellow", function()
		amountIndex = amountIndex % #LOOK.Amounts + 1
		confirming = nil
		queueRefresh()
	end)

	list = Instance.new("ScrollingFrame")
	list.Position = UDim2.fromOffset(0, LOOK.TopHeight + LOOK.TopGap)
	list.Size = UDim2.new(1, 0, 1, -LOOK.TopHeight - LOOK.TopGap)
	list.BackgroundTransparency = 1
	list.BorderSizePixel = 0
	list.ScrollBarThickness = LOOK.ScrollBar
	list.ScrollBarImageColor3 = COLORS.Track
	list.CanvasSize = UDim2.new()
	list.AutomaticCanvasSize = Enum.AutomaticSize.Y
	list.ScrollingDirection = Enum.ScrollingDirection.Y
	list.Parent = panel.Content
	local edge = Instance.new("UIPadding") -- room for the row borders
	edge.PaddingTop, edge.PaddingBottom = UDim.new(0, 3), UDim.new(0, 3)
	edge.PaddingLeft = UDim.new(0, 3)
	edge.Parent = list
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, LOOK.RowGap)
	layout.Parent = list

	empty = Kit.label(
		panel.Content,
		UDim2.fromScale(0.1, 0.4),
		UDim2.fromScale(0.8, 0.2),
		LOOK.NameSize,
		COLORS.Muted
	)
	empty.TextXAlignment = Enum.TextXAlignment.Center
end

function FriendGiftController.open()
	confirming = nil
	findFriends()
	panel:Open()
	queueRefresh()
end

function FriendGiftController.start()
	build()
	Players.PlayerRemoving:Connect(onLeft)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		creatures = delta.creatures or creatures
		stash = delta.stash or stash
		capsules = delta.capsules or capsules
		foods = delta.foods or foods
		owned = delta.owned or owned
		if delta.creatures or delta.stash or delta.capsules or delta.foods or delta.owned then
			queueRefresh()
		end
	end)
end

return FriendGiftController
