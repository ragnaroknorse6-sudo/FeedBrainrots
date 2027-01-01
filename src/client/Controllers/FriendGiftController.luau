--!strict
-- The gift window (Config.FriendGifts): pick a friend who is here, then give
-- them Cash, a creature, capsule, food or item (tap twice). Opened from the Friends
-- window. The server checks and moves everything (FriendGiftService).

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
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
	look: string, -- drawn anew when this changes
	draw: (parent: Frame) -> (),
	kind: "Creature" | "Capsule" | "Food" | "Item" | "Cash",
	id: string,
}

-- A row on screen. It stays while its thing does, so the list never jumps and a
-- tap is never lost to a redraw.
type Drawn = {
	frame: Frame,
	look: string,
	info: TextLabel,
	button: Button.Button,
	share: Button.Button?, -- Cash only: how much of it
}

local FriendGiftController = {}

local panel: Panel.Panel
local toButton: Button.Button
local amountButton: Button.Button
local list: ScrollingFrame
local empty: TextLabel
local drawn: { [string]: Drawn } = {}

local friends: { Player } = {}
local chosen: Player? = nil
local looking = 0 -- friend checks still waiting for an answer
local lookId = 0 -- the newest check; older answers are dropped
local amountIndex = 1
local confirming: string? = nil -- the row tapped once
local confirmed = 0 -- how much of it: what the first tap showed
local shareIndex = 1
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

local function cash(): number
	local value = player:GetAttribute("Cash")
	return if typeof(value) == "number" then value else 0
end

-- How much of a row's thing one gift holds; nil for single things.
local function countOf(row: Row): number?
	if row.kind == "Food" then
		return FriendGift.foodCount(foods[row.id] or 0, LOOK.Amounts[amountIndex])
	elseif row.kind == "Cash" then
		return FriendGift.cashCount(cash(), LOOK.CashShares[shareIndex])
	end
	return nil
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
				look = `{record.level}{record.mutation}`,
				draw = function(parent: Frame)
					CreaturePicture.new(parent):Set(record.id, record.level)
				end,
			})
		end
	end
end

local function collectRows(): { Row }
	local rows: { Row } = {}
	local have = cash()
	if have >= 1 then
		local amount = if confirming == "Cash"
			then confirmed
			else FriendGift.cashCount(have, LOOK.CashShares[shareIndex])
		table.insert(rows, {
			key = "Cash",
			kind = "Cash",
			id = "Cash",
			name = LOOK.CashName,
			info = string.format(LOOK.CashInfo, Format.abbreviate(amount), Format.abbreviate(have)),
			look = "",
			draw = icon(LOOK.CashIcon),
		})
	end
	addCreatures(rows, creatures, LOOK.CreatureInfo)
	addCreatures(rows, stash, LOOK.StashInfo)
	for _, view in capsules do
		table.insert(rows, {
			key = view.uid,
			kind = "Capsule",
			id = view.uid,
			name = LOOK.CapsuleName,
			info = LOOK.CapsuleInfo,
			look = "",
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
			look = "",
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
			look = "",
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
		local count = countOf(row)
		if count == nil or count >= 1 then
			confirming = row.key
			confirmed = count or 1
		end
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
			count = if row.kind == "Food" or row.kind == "Cash" then confirmed else nil,
		} :: Types.SendGiftPayload
	)
	queueRefresh()
end

local function rowButton(frame: Frame, fromRight: number, color: string, onClick: () -> ())
	return Button.new({
		Color = color,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(1, -fromRight - LOOK.ButtonWidth / 2, 0.5, 0),
		Size = UDim2.fromOffset(LOOK.ButtonWidth, LOOK.RowHeight - LOOK.ButtonInset),
		OnClick = onClick,
		Parent = frame,
	})
end

local function drawRow(row: Row): Drawn
	local frame =
		Kit.frame(nil, UDim2.new(1, -10, 0, LOOK.RowHeight), COLORS.Soft, THEME.SmallCorner)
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
	local taken = LOOK.ButtonWidth + 18
	local share: Button.Button? = nil
	if row.kind == "Cash" then
		share = rowButton(frame, 8 + LOOK.ButtonWidth + LOOK.ButtonGap, "Yellow", function()
			shareIndex = shareIndex % #LOOK.CashShares + 1
			confirming = nil
			queueRefresh()
		end)
		taken += LOOK.ButtonWidth + LOOK.ButtonGap
	end
	local width = UDim2.new(1, -left - taken, 0.4, 0)
	Kit.label(frame, UDim2.new(0, left, 0.1, 0), width, LOOK.NameSize, nil, Config.Hud.TitleFont).Text =
		row.name
	local made: Drawn = {
		frame = frame,
		look = row.look,
		info = Kit.label(frame, UDim2.new(0, left, 0.52, 0), width, LOOK.InfoSize, COLORS.Muted),
		button = rowButton(frame, 8, "Green", function()
			give(row)
		end),
		share = share,
	}
	frame.Parent = list
	return made
end

local function removeRow(key: string)
	local old = drawn[key]
	if old then
		drawn[key] = nil
		old.button:Destroy()
		if old.share then
			old.share:Destroy()
		end
		old.frame:Destroy()
	end
end

local function showRow(row: Row, order: number)
	local shown = drawn[row.key]
	if shown == nil or shown.look ~= row.look then
		removeRow(row.key)
		shown = drawRow(row)
		drawn[row.key] = shown
	end
	local sure = confirming == row.key
	shown.frame.LayoutOrder = order
	shown.info.Text = row.info
	shown.button:SetText(if sure then LOOK.ConfirmText else LOOK.GiveText)
	shown.button:SetColor(if sure then "Orange" else "Green")
	if shown.share then
		shown.share:SetText(string.format(LOOK.CashShareText, LOOK.CashShares[shareIndex] * 100))
	end
end

local function refresh()
	queued = false
	if not panel:IsOpen() then
		return
	end
	local friend = chosen
	local rows = if friend then collectRows() else {}
	local kept: { [string]: boolean } = {}
	for _, row in rows do
		kept[row.key] = true
	end
	for key in table.clone(drawn) do
		if not kept[key] then
			removeRow(key)
		end
	end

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
	for order, row in rows do
		showRow(row, order)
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
	player:GetAttributeChangedSignal("Cash"):Connect(function()
		queueRefresh()
	end)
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
