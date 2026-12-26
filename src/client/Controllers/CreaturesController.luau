--!strict
-- Your creatures (step C4): the list of those on your base and in the stash,
-- each with a Sell button (tap twice to confirm); those in the stash also have
-- a Place button that puts them on the base. With enough of one kind, a Fuse
-- button (tap twice too) turns them into one Gilded one. Opened from the main menu.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Collection = require(ReplicatedStorage.Shared.Math.Collection)
local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Net = require(ReplicatedStorage.Shared.Net)
local Star = require(ReplicatedStorage.Shared.Math.Star)
local Teams = require(ReplicatedStorage.Shared.Math.Teams)
local Types = require(ReplicatedStorage.Shared.Types)

type CreatureRecord = Types.CreatureRecord

local Button = require(script.Parent.Parent.UI.Components.Button)
local CreatureInfo = require(script.Parent.Parent.Creatures.CreatureInfo)
local CreaturePicture = require(script.Parent.Parent.UI.CreaturePicture)
local Icon = require(script.Parent.Parent.UI.Icon)
local Kit = require(script.Parent.Parent.UI.Kit)
local Skin = require(script.Parent.Parent.UI.Skin)
local Menu = require(script.Parent.Parent.UI.Menu)
local Panel = require(script.Parent.Parent.UI.Components.Panel)

local LOOK = Config.Collection
local WINDOW = Config.Hud.Window
local COLORS = Config.Hud.Colors
local STAR = Config.Star
local TEAMS = Config.Teams

local CreaturesController = {}

local creatures: { CreatureRecord } = {}
local stash: { CreatureRecord } = {}
local panel: Panel.Panel
local list: ScrollingFrame
local empty: TextLabel
local buttons: { Button.Button } = {}
local switches: { [string]: Button.Button } = {} -- auto-sell, by rarity
local settings: Types.Settings? = nil
local chips: { [string]: TextLabel } = {} -- the element teams

local function rowButton(
	parent: Instance,
	right: number,
	color: string,
	text: string
): Button.Button
	local made = Button.new({
		Text = text,
		Color = color,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(1, -right - WINDOW.ButtonWidth / 2, 0.5, 0),
		Size = UDim2.fromOffset(WINDOW.ButtonWidth, WINDOW.RowHeight - 16),
		Parent = parent,
	})
	table.insert(buttons, made)
	return made
end

local function mayFuse(record: CreatureRecord): boolean
	local kept = Collection.fusion(creatures, stash, record.id, LOOK.FuseCount, function(): boolean
		return true
	end)
	return record.mutation == nil and kept ~= nil
end

local function addFuseButton(row: Instance, record: CreatureRecord, right: number)
	local fuse = rowButton(row, right, "Yellow", string.format(LOOK.FuseText, LOOK.FuseCount))
	local confirming, sent = false, false
	fuse.Instance.Activated:Connect(function()
		if sent then
			return
		end
		if not confirming then
			confirming = true
			fuse:SetText(LOOK.ConfirmText)
			return
		end
		sent = true
		fuse:SetText("...")
		Net.send("CreatureAction", { action = "Fuse", uid = record.uid })
	end)
end

local function addRow(record: CreatureRecord, stashed: boolean, order: number)
	local def = Config.Creatures[record.id]
	if def == nil then
		return
	end
	local row = Kit.frame(
		nil,
		UDim2.new(1, -10, 0, LOOK.RowHeight),
		COLORS.Soft,
		Config.UiTheme.SmallCorner
	)
	row.LayoutOrder = order
	Skin.border(row, nil, Config.UiTheme.Skin.ButtonThickness)
	local rarity = Config.Rarities[def.rarity].color
	local back = Kit.frame(
		row,
		UDim2.fromOffset(LOOK.PictureSize, LOOK.PictureSize),
		rarity:Lerp(COLORS.Card, LOOK.PictureFade),
		Config.UiTheme.SmallCorner
	)
	back.AnchorPoint = Vector2.new(0, 0.5)
	back.Position = UDim2.new(0, 8, 0.5, 0)
	Skin.border(back, rarity, Config.UiTheme.Skin.ButtonThickness)
	CreaturePicture.new(back):Set(record.id, record.level)
	local left = LOOK.PictureSize + 20

	local canFuse = mayFuse(record)
	local count = (if stashed then 2 else 1) + (if canFuse then 1 else 0)
	local used = (WINDOW.ButtonWidth + 8) * count + left + 10
	local name = Kit.label(
		row,
		UDim2.fromOffset(left, 7),
		UDim2.new(1, -used, 0, 24),
		WINDOW.TextSize,
		nil,
		Config.Hud.TitleFont
	)
	name.Text = if record.mutation then `{record.mutation} {def.displayName}` else def.displayName
	local where = Kit.label(
		row,
		UDim2.fromOffset(left, 53),
		UDim2.new(1, -used, 0, 18),
		WINDOW.SmallTextSize,
		COLORS.Muted
	)
	local gives = Kit.label(
		row,
		UDim2.fromOffset(left, 31),
		UDim2.new(1, -used, 0, 20),
		LOOK.IncomeSize,
		COLORS.MintDeep,
		Config.Hud.TitleFont
	)
	gives.Text = string.format(
		LOOK.IncomeText,
		Format.abbreviate(CreatureInfo.incomeOf(record)),
		record.level
	)
	local spot = if stashed then LOOK.StashedText else LOOK.OnBaseText
	local team = Teams.of(record.id)
	where.Text = if team then string.format(TEAMS.RowText, spot, team) else spot
	if record.id == Star.current(Workspace:GetServerTimeNow()) then
		where.Text = string.format(STAR.RowText, where.Text, STAR.IncomeMult)
		where.TextColor3 = COLORS.Butter
	end

	if canFuse then
		addFuseButton(row, record, (WINDOW.ButtonWidth + 8) * (count - 1) + 8)
	end
	if stashed then
		local place = rowButton(row, WINDOW.ButtonWidth + 16, "Blue", LOOK.PlaceText)
		place.Instance.Activated:Connect(function()
			Net.send("CreatureAction", { action = "Place", uid = record.uid })
		end)
	end

	local value = Collection.sellValue(def.price, LOOK.SellRatio)
	local sell = rowButton(
		row,
		8,
		"Green",
		if value then `Sell ${Format.abbreviate(value)}` else LOOK.NotSoldText
	)
	sell:SetEnabled(value ~= nil)
	local confirming, sent = false, false
	sell.Instance.Activated:Connect(function()
		if value == nil or sent then
			return
		end
		if not confirming then
			confirming = true
			sell:SetText(LOOK.ConfirmText)
			sell:SetColor("Red")
			return
		end
		sent = true
		sell:SetText("...")
		Net.send("CreatureAction", { action = "Sell", uid = record.uid })
	end)
	row.Parent = list
end

-- How full each element team on the base is, and what it adds.
local function refreshTeams()
	local counts = Teams.counts(creatures)
	for _, team in TEAMS.Teams do
		local count = counts[team.id] or 0
		local percent = math.round(Teams.bonus(count) * 100)
		local chip = chips[team.id]
		chip.Text = if percent > 0
			then string.format(TEAMS.ChipBonusText, team.id, count, #team.members, percent)
			else string.format(TEAMS.ChipText, team.id, count, #team.members)
		chip.TextColor3 = if percent > 0 then team.color else COLORS.Muted
	end
end

local function buildTeams()
	local width = 1 / #TEAMS.Teams
	for index, team in TEAMS.Teams do
		local chip = Kit.label(
			panel.Content,
			UDim2.new(width * (index - 1), 0, 0, LOOK.AutoSellHeight),
			UDim2.new(width, 0, 0, TEAMS.StripHeight - 8),
			WINDOW.SmallTextSize,
			COLORS.Muted
		)
		chip.TextXAlignment = Enum.TextXAlignment.Center
		chips[team.id] = chip
	end
end

-- Rows are rebuilt only when the data changes or the panel opens.
local function refresh()
	if not panel:IsOpen() then
		return
	end
	for _, button in buttons do
		button:Destroy()
	end
	table.clear(buttons)
	for _, child in list:GetChildren() do
		if child:IsA("Frame") then
			child:Destroy()
		end
	end
	panel.Title.Text = if #stash > 0
		then string.format(LOOK.StashTitle, #stash, LOOK.StashSize)
		else LOOK.Title
	refreshTeams()
	for index, record in stash do
		addRow(record, true, index)
	end
	for index, record in creatures do
		addRow(record, false, #stash + index)
	end
	empty.Visible = #stash + #creatures == 0
end

local function refreshSwitches()
	for rarity, switch in switches do
		local on = settings ~= nil and (settings :: any)[LOOK.AutoSell[rarity]] == true
		local words = Config.Settings.Panel
		switch:SetText(
			string.format(LOOK.AutoSellText, rarity, if on then words.OnText else words.OffText)
		)
		switch:SetColor(if on then words.OnColor else words.OffColor)
	end
end

-- The auto-sell switches over the list.
local function buildSwitches()
	local width = 1 / (#LOOK.AutoSellRows + 1)
	local title = Kit.label(
		panel.Content,
		UDim2.fromOffset(6, 0),
		UDim2.new(width, -10, 0, LOOK.AutoSellHeight - 8),
		WINDOW.SmallTextSize,
		COLORS.Muted
	)
	title.Text = LOOK.AutoSellTitle
	for index, rarity in LOOK.AutoSellRows do
		switches[rarity] = Button.new({
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(width * (index + 0.5), 0, 0, LOOK.AutoSellHeight / 2 - 2),
			Size = UDim2.new(width, -16, 0, LOOK.AutoSellHeight - 12),
			OnClick = function()
				if settings then
					local key = LOOK.AutoSell[rarity]
					Net.send("SetSetting", { key = key, value = not (settings :: any)[key] })
				end
			end,
			Parent = panel.Content,
		})
	end
	refreshSwitches()
end

local function build()
	panel = Panel.new({ Name = "Creatures", Title = LOOK.Title, Size = LOOK.PanelSize })
	list = Instance.new("ScrollingFrame")
	local top = LOOK.AutoSellHeight + TEAMS.StripHeight
	list.Position = UDim2.fromOffset(0, top)
	list.Size = UDim2.new(1, 0, 1, -top)
	list.BackgroundTransparency = 1
	list.BorderSizePixel = 0
	list.ScrollBarThickness = 5
	list.ScrollBarImageColor3 = COLORS.Track
	list.CanvasSize = UDim2.new()
	list.AutomaticCanvasSize = Enum.AutomaticSize.Y
	list.Parent = panel.Content
	local edge = Instance.new("UIPadding") -- room for the row borders
	edge.PaddingTop, edge.PaddingBottom = UDim.new(0, 3), UDim.new(0, 3)
	edge.PaddingLeft = UDim.new(0, 3)
	edge.Parent = list
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, WINDOW.RowGap)
	layout.Parent = list

	empty = Kit.label(
		panel.Content,
		UDim2.fromScale(0.1, 0.55),
		UDim2.fromScale(0.8, 0.2),
		WINDOW.TextSize,
		COLORS.Muted
	)
	empty.TextXAlignment = Enum.TextXAlignment.Center
	empty.Text = LOOK.EmptyText
	local paw = Icon.new("paw", UDim2.fromScale(1, 1.4), empty)
	paw.AnchorPoint = Vector2.new(0.5, 1)
	paw.Position = UDim2.fromScale(0.5, -0.1)
	buildSwitches()
	buildTeams()
	panel.Opened:Connect(refresh)
end

function CreaturesController.start()
	build()
	Menu.button("Creatures", function()
		panel:Toggle()
	end)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		creatures = delta.creatures or creatures
		stash = delta.stash or stash
		if delta.settings then
			settings = delta.settings
			refreshSwitches()
		end
		if delta.creatures or delta.stash then
			refresh()
		end
	end)
end

return CreaturesController
