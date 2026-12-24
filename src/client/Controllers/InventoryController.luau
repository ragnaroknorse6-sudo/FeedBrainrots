--!strict
-- The Inventory panel: what the player owns, by category. Trails, skins and
-- jetpacks are equipped here (EquipCosmetic; the server checks ownership).
-- Weapons and food are Tools the server put in the Backpack, so holding one is
-- the same as picking it in the hotbar. Passes, boosts and upgrades only show.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Button = require(script.Parent.Parent.UI.Components.Button)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Icon = require(script.Parent.Parent.UI.Icon)
local Menu = require(script.Parent.Parent.UI.Menu)
local Style = require(script.Parent.Parent.UI.Components.Style)
local Config = require(ReplicatedStorage.Shared.Config)
local Inventory = require(ReplicatedStorage.Shared.Math.Inventory)
local Net = require(ReplicatedStorage.Shared.Net)
local Pricing = require(ReplicatedStorage.Shared.Math.Pricing)
local SpeedTiers = require(ReplicatedStorage.Shared.Math.SpeedTiers)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)

local LOOK = Config.Inventory
local THEME = Config.UiTheme
local COSMETICS = Config.Cosmetics
local FOOD_ATTRIBUTE = Config.Feed.ToolFoodAttribute
local WEAPON_ATTRIBUTE = Config.Weapons.IdAttribute
local player = Players.LocalPlayer

type Entry = {
	section: string,
	id: string?, -- picks the picture; nil = the section's own
	order: number,
	name: string,
	color: Color3,
	info: string,
	action: string?, -- button text; nil = nothing to manage
	active: boolean?, -- equipped or in hand
	onClick: (() -> ())?,
}

type Card = {
	frame: Frame,
	info: TextLabel,
	button: Button.Button?,
	onClick: (() -> ())?,
}

local InventoryController = {}

local panel: Panel.Panel
local sections: { [string]: { frame: Frame, grid: Frame } } = {}
local cards: { [string]: Card } = {}
local queued = false
local showsBoost = false

local owned: { [string]: boolean } = {}
local cosmetics: Types.Cosmetics = { trail = COSMETICS.None, skins = {} }
local foods: { [string]: number } = {}
local passes: { [string]: boolean } = {}
local boosts: { [string]: number } = {}

local function owns(id: string): boolean
	local item = Config.Catalog[id]
	return item ~= nil and (Pricing.isFree(item) or owned[id] == true)
end

-- Tools --------------------------------------------------------------------------

local function findTool(place: Instance?, attribute: string, id: string): Tool?
	for _, child in if place then place:GetChildren() else {} do
		if child:IsA("Tool") and child:GetAttribute(attribute) == id then
			return child
		end
	end
	return nil
end

local function isHeld(attribute: string, id: string): boolean
	return findTool(player.Character, attribute, id) ~= nil
end

local function toggleTool(attribute: string, id: string)
	local character = player.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	if humanoid == nil or humanoid.Health <= 0 then
		return
	end
	if isHeld(attribute, id) then
		humanoid:UnequipTools()
		return
	end
	local tool = findTool(player:FindFirstChildOfClass("Backpack"), attribute, id)
	if tool then
		humanoid:EquipTool(tool)
	end
end

-- What is owned --------------------------------------------------------------------

local function toolEntry(entry: Entry, attribute: string, id: string): Entry
	local held = isHeld(attribute, id)
	entry.active = held
	entry.action = if held then LOOK.PutAwayText else LOOK.HoldText
	entry.onClick = function()
		toggleTool(attribute, id)
	end
	return entry
end

local function slotEntry(entry: Entry, slot: string, id: string, equipped: boolean): Entry
	entry.active = equipped
	entry.action = if equipped then LOOK.UnequipText else LOOK.EquipText
	entry.onClick = function()
		Net.send("EquipCosmetic", { slot = slot, id = if equipped then COSMETICS.None else id })
	end
	return entry
end

local function addCatalog(entries: { [string]: Entry })
	local flying =
		Config.Jetpack.Items[Inventory.jetpackTier(Config.Jetpack.Items, owns, cosmetics.jetpack)]
	for id, item in Config.Catalog do
		if not owns(id) then
			continue
		end
		local rarity = Config.Rarities[item.rarity]
		local entry: Entry = {
			section = item.category,
			id = id,
			order = rarity.order,
			name = item.name,
			color = rarity.color,
			info = rarity.displayName,
		}
		if item.category == "Weapon" then
			entries[id] = toolEntry(entry, WEAPON_ATTRIBUTE, id)
		elseif item.category == COSMETICS.TrailCategory then
			entry.color = COSMETICS.Trails[id].from
			entries[id] = slotEntry(entry, COSMETICS.TrailSlot, id, cosmetics.trail == id)
		elseif item.category == COSMETICS.SkinCategory and item.weapon then
			local weapon = item.weapon
			entry.info = string.format(LOOK.SkinInfoText, Config.Catalog[weapon].name)
			entry.color = if item.look then item.look.color else entry.color
			entries[id] = slotEntry(entry, weapon, id, cosmetics.skins[weapon] == id)
		elseif item.category == Config.Jetpack.Category then
			for _, def in Config.Jetpack.Items do
				if def.id == id then
					entry.info = string.format(LOOK.JetpackInfoText, def.fuelSeconds)
				end
			end
			entries[id] =
				slotEntry(entry, Config.Jetpack.EquipSlot, id, flying ~= nil and flying.id == id)
		end
	end
end

local function addFoods(entries: { [string]: Entry })
	for id, food in Config.Foods do
		local count = foods[id] or 0
		if count < 1 then
			continue
		end
		local meal = food.meal
		entries[`Food{id}`] = toolEntry({
			section = "Food",
			id = id,
			order = food.xp,
			name = food.displayName,
			color = Config.Feed.HandleColors[id] or Config.Feed.DefaultHandleColor,
			info = string.format(
				LOOK.FoodInfoText,
				count,
				if meal then meal.text else LOOK.XpOnlyText
			),
		}, FOOD_ATTRIBUTE, id)
	end
end

local function addReadOnly(entries: { [string]: Entry })
	for id, def in Config.Passes.Passes do
		if passes[id] then
			entries[`Pass{id}`] = {
				section = "Pass",
				order = def.order,
				name = def.name,
				color = LOOK.PassColor,
				info = def.text,
			}
		end
	end

	showsBoost = false
	local now = Workspace:GetServerTimeNow()
	for key, expiry in boosts do
		local left = math.ceil(expiry - now)
		if left > 0 then
			showsBoost = true
			local def = Config.Speed.Boosts[key]
			entries[`Boost{key}`] = {
				section = "Boost",
				order = 0,
				name = LOOK.BoostNames[key] or (if def then def.label else nil) or key,
				color = LOOK.BoostColor,
				info = string.format(LOOK.BoostInfoText, left // 60, left % 60),
			}
		end
	end

	local speed = player:GetAttribute(Config.Speed.TierAttribute)
	if typeof(speed) == "number" and speed > 0 then
		entries[`Speed{speed}`] = {
			section = "Upgrade",
			order = 1,
			name = string.format(LOOK.SpeedName, speed),
			color = LOOK.UpgradeColor,
			info = string.format(
				LOOK.SpeedInfoText,
				SpeedTiers.baseSpeed(speed, Config.Speed.Ladder)
			),
		}
	end
	local track = Config.Upgrades.LockTime
	local lock = Inventory.trackTier(track.itemPrefix, #track.seconds, owns)
	if lock > 1 then
		entries[`Lock{lock}`] = {
			section = "Upgrade",
			order = 2,
			name = string.format(LOOK.LockName, lock),
			color = LOOK.UpgradeColor,
			info = string.format(LOOK.LockInfoText, track.seconds[lock]),
		}
	end
	local carryTrack = Config.Upgrades.CarrySpeed
	local carry = Inventory.trackTier(carryTrack.itemPrefix, #carryTrack.factors, owns)
	if carry > 1 then
		entries[`Carry{carry}`] = {
			section = "Upgrade",
			order = 3,
			name = string.format(LOOK.CarryName, carry),
			color = LOOK.UpgradeColor,
			info = string.format(LOOK.CarryInfoText, math.round(carryTrack.factors[carry] * 100)),
		}
	end
	local pierceTrack = Config.Upgrades.BowPierce
	local pierce = Inventory.trackTier(pierceTrack.itemPrefix, #pierceTrack.pierces, owns)
	if pierce > 1 then
		entries[`Pierce{pierce}`] = {
			section = "Upgrade",
			order = 4,
			name = string.format(LOOK.PierceName, pierce),
			color = LOOK.UpgradeColor,
			info = string.format(LOOK.PierceInfoText, pierceTrack.pierces[pierce]),
		}
	end
	local incubators = Config.Upgrades.Incubators
	local incubatorTier = Inventory.trackTier(incubators.itemPrefix, #incubators.counts, owns)
	if incubatorTier > 1 then
		local count = incubators.counts[incubatorTier]
		entries[`Incubators{count}`] = {
			section = "Upgrade",
			order = 5,
			name = string.format(LOOK.IncubatorName, count),
			color = LOOK.UpgradeColor,
			info = string.format(LOOK.IncubatorInfoText, count),
		}
	end
	local carts = Config.Upgrades.Cart
	local cartTier = Inventory.trackTier(carts.itemPrefix, #carts.counts, owns)
	if cartTier > 1 then
		local count = carts.counts[cartTier]
		entries[`Cart{count}`] = {
			section = "Upgrade",
			order = 6,
			name = string.format(LOOK.CartName, count),
			color = LOOK.UpgradeColor,
			info = string.format(LOOK.CartInfoText, count),
		}
	end
end

-- Drawing ------------------------------------------------------------------------

local function label(parent: Instance, top: number, height: number, maxSize: number): TextLabel
	local made = Instance.new("TextLabel")
	made.BackgroundTransparency = 1
	made.Position = UDim2.fromOffset(LOOK.CardPad, top)
	made.Size = UDim2.new(1, -LOOK.CardPad * 2, 0, height)
	made.Font = THEME.Fonts.Title
	made.TextColor3 = THEME.Colors.TextDark
	made.TextScaled = true
	made.TextWrapped = true
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = maxSize
	limit.Parent = made
	made.Parent = parent
	return made
end

local function newCard(entry: Entry): Card
	local frame = Instance.new("Frame")
	frame.Name = entry.name
	frame.LayoutOrder = entry.order
	frame.BackgroundColor3 = LOOK.CardColor
	Style.corner(frame, THEME.SmallCorner)
	Style.outline(frame)

	-- As in the Shop: the item's picture on a coloured tile.
	local top = LOOK.CardPad
	local tile = label(frame, top, LOOK.TileHeight, LOOK.HeaderTextSize)
	tile.Text = ""
	tile.BackgroundTransparency = 0
	tile.BackgroundColor3 = entry.color
	local image = Icon.new(
		Icon.forItem(entry.id or entry.section, entry.section),
		UDim2.fromScale(LOOK.IconScale, LOOK.IconScale),
		tile
	)
	image.SizeConstraint = Enum.SizeConstraint.RelativeYY
	image.AnchorPoint = Vector2.new(0.5, 0.5)
	image.Position = UDim2.fromScale(0.5, 0.5)
	Style.corner(tile, THEME.SmallCorner)
	top += LOOK.TileHeight
	label(frame, top, LOOK.NameHeight, LOOK.TextSize).Text = entry.name
	top += LOOK.NameHeight

	local card: Card = {
		frame = frame,
		info = label(frame, top, LOOK.InfoHeight, LOOK.InfoTextSize),
	}
	if entry.action then
		card.button = Button.new({
			-- Centred, because a button grows when hovered.
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 1, -LOOK.CardPad - LOOK.ButtonHeight / 2),
			Size = UDim2.new(1, -LOOK.CardPad * 2, 0, LOOK.ButtonHeight),
			OnClick = function()
				if card.onClick then
					card.onClick()
				end
			end,
			Parent = frame,
		})
	end
	frame.Parent = sections[entry.section].grid
	return card
end

-- Matches the cards to what is owned. Cards are kept, so the list stays where
-- it was scrolled to.
local function refresh()
	queued = false
	if not panel:IsOpen() then
		return
	end
	local entries: { [string]: Entry } = {}
	addCatalog(entries)
	addFoods(entries)
	addReadOnly(entries)

	for key, card in cards do
		if entries[key] == nil then
			if card.button then
				card.button:Destroy()
			end
			card.frame:Destroy()
			cards[key] = nil
		end
	end
	local filled: { [string]: boolean } = {}
	for key, entry in entries do
		filled[entry.section] = true
		local card = cards[key]
		if card == nil then
			card = newCard(entry)
			cards[key] = card
		end
		card.info.Text = entry.info
		card.onClick = entry.onClick
		if card.button then
			card.button:SetText(entry.action or "")
			card.button:SetColor(if entry.active then LOOK.UnequipColor else LOOK.EquipColor)
		end
	end
	for id, section in sections do
		section.frame.Visible = filled[id] == true
	end
end

-- Several changes in one frame draw once.
local function queueRefresh()
	if not queued and panel:IsOpen() then
		queued = true
		task.defer(refresh)
	end
end

local function build()
	panel = Panel.new({ Name = "Inventory", Title = LOOK.Title, Size = LOOK.Size })

	local list = Instance.new("ScrollingFrame")
	list.BackgroundTransparency = 1
	list.BorderSizePixel = 0
	list.Size = UDim2.fromScale(1, 1)
	list.CanvasSize = UDim2.new()
	list.AutomaticCanvasSize = Enum.AutomaticSize.Y
	list.ScrollingDirection = Enum.ScrollingDirection.Y
	list.ScrollBarThickness = LOOK.ScrollBar
	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, LOOK.SectionGap)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = list
	Style.padding(list) -- room for the outlines and hovered buttons
	list.Parent = panel.Content

	for index, def in LOOK.Sections do
		local frame = Instance.new("Frame")
		frame.Name = def.id
		frame.LayoutOrder = index
		frame.BackgroundTransparency = 1
		frame.Size = UDim2.fromScale(1, 0)
		frame.AutomaticSize = Enum.AutomaticSize.Y
		frame.Visible = false
		local header = label(frame, 0, LOOK.HeaderHeight, LOOK.HeaderTextSize)
		header.Text = def.text
		header.TextXAlignment = Enum.TextXAlignment.Left

		local grid = Instance.new("Frame")
		grid.Name = "Cards"
		grid.BackgroundTransparency = 1
		grid.Position = UDim2.fromOffset(0, LOOK.HeaderHeight)
		grid.Size = UDim2.fromScale(1, 0)
		grid.AutomaticSize = Enum.AutomaticSize.Y
		local cells = Instance.new("UIGridLayout")
		cells.CellSize = LOOK.CardSize
		cells.CellPadding = UDim2.fromOffset(LOOK.CardGap, LOOK.CardGap)
		cells.SortOrder = Enum.SortOrder.LayoutOrder
		cells.Parent = grid
		grid.Parent = frame
		frame.Parent = list
		sections[def.id] = { frame = frame, grid = grid }
	end

	Menu.button("Inventory", function()
		panel:Toggle()
	end)
end

local function onState(delta: Types.StateDelta)
	owned = delta.owned or owned
	cosmetics = delta.cosmetics or cosmetics
	foods = delta.foods or foods
	passes = delta.passes or passes
	boosts = delta.boosts or boosts
	queueRefresh()
end

function InventoryController.start()
	build()
	Net.listen("StateDelta", onState)
	player:GetAttributeChangedSignal(Config.Speed.TierAttribute):Connect(queueRefresh)

	local opened = Trove.new()
	panel.Opened:Connect(function()
		refresh()
		opened:Add(task.spawn(function()
			while true do
				task.wait(LOOK.RefreshSeconds)
				if showsBoost then
					refresh()
				end
			end
		end))
	end)
	panel.Closed:Connect(function()
		opened:Clean()
	end)

	-- What is in hand.
	local held = Trove.new()
	local function onCharacter(character: Model)
		held:Clean()
		held:Connect(character.ChildAdded, function(child: Instance)
			if child:IsA("Tool") then
				queueRefresh()
			end
		end)
		held:Connect(character.ChildRemoved, function(child: Instance)
			if child:IsA("Tool") then
				queueRefresh()
			end
		end)
		queueRefresh()
	end
	player.CharacterAdded:Connect(onCharacter)
	if player.Character then
		onCharacter(player.Character)
	end
end

return InventoryController
