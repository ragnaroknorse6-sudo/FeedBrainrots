--!strict
-- The pick screen of an arena match: every creature you own on the left, the
-- chosen one's stats and powers with their numbers on the right, your three in
-- fighting order below. It can be hidden to look around the podium.
--
--   ArenaPick.build(function(uids) ... end)
--   ArenaPick.show(payload) -- a DuelState of the Pick stage
--   ArenaPick.step(now); ArenaPick.hide()

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Arena = require(ReplicatedStorage.Shared.Math.Arena)
local Config = require(ReplicatedStorage.Shared.Config)
local Duel = require(ReplicatedStorage.Shared.Math.Duel)
local Types = require(ReplicatedStorage.Shared.Types)
local ArenaArt = require(script.Parent.ArenaArt)
local Button = require(script.Parent.Components.Button)
local HudScale = require(script.Parent.HudScale)
local Kit = require(script.Parent.Kit)
local PowerText = require(script.Parent.PowerText)
local Skin = require(script.Parent.Skin)

local UI = Config.ArenaUi
local LOOK = UI.Pick
local COLORS = UI.Colors
local TEXT = UI.Text
local TEAM = Config.Arena.Match.TeamSize
local CORNER = UDim.new(0, 12)

local ArenaPick = {}

local gui: ScreenGui
local window: Frame
local openButton: Button.Button
local timer: TextLabel
local note: TextLabel
local grid: ScrollingFrame
local details: Frame
local slots: { Frame } = {}
local ready: Button.Button
local tiles: { [string]: { root: TextButton, number: TextLabel, ring: UIStroke } } = {}

local options: { Types.DuelOption } = {}
local chosen: { string } = {}
local viewed: string? = nil
local endsAt = 0
local sent = false

local function optionOf(uid: string?): Types.DuelOption?
	for _, option in options do
		if option.uid == uid then
			return option
		end
	end
	return nil
end

local function centred(label: TextLabel): TextLabel
	label.TextXAlignment = Enum.TextXAlignment.Center
	return label
end

local function chip(parent: Instance, x: number, width: number, text: string, color: Color3)
	local made = Kit.frame(parent, UDim2.new(width, -4, 0, 22), color, UDim.new(0, 7))
	made.Position = UDim2.new(x, 0, 1, -28)
	centred(Kit.label(made, UDim2.fromScale(0.04, 0.08), UDim2.fromScale(0.92, 0.84), 14)).Text =
		text
end

-- Name, stats and a row for each power, with all its numbers.
local function drawDetails()
	for _, child in details:GetChildren() do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end
	local option = optionOf(viewed)
	if option == nil then
		return
	end
	local def = Config.Creatures[option.id]
	local rarity = Config.Rarities[def.rarity]
	local name = Kit.label(details, UDim2.fromOffset(14, 8), UDim2.new(1, -28, 0, 28), 24)
	name.Text = def.displayName
	local under =
		Kit.label(details, UDim2.fromOffset(14, 38), UDim2.new(1, -28, 0, 20), 16, rarity.color)
	under.Text = `{def.rarity}  ·  {def.element}  ·  Level {option.level}`
	for i, stat in
		{
			{ "HP", option.maxHp, COLORS.Hp },
			{ "ATK", option.atk, COLORS.Red },
			{ "DEF", option.def, COLORS.Blue },
		} :: { { any } }
	do
		local box = Kit.frame(details, UDim2.new(1 / 3, -14, 0, 44), COLORS.Dark, CORNER)
		box.Position = UDim2.new((i - 1) / 3, 10, 0, 64)
		centred(
			Kit.label(box, UDim2.fromOffset(4, 2), UDim2.new(1, -8, 0, 14), 13, stat[3] :: Color3)
		).Text =
			stat[1]
		centred(Kit.label(box, UDim2.fromOffset(4, 17), UDim2.new(1, -8, 0, 24), 22)).Text =
			tostring(math.round(stat[2]))
	end
	for i, id in option.powers do
		local power = Config.Powers[id]
		local locked = Arena.lockedAt(i, option.level, id)
		local element = Duel.elementOf(power, def.element)
		local tint = if element then Config.Duel.ElementColors[element] else COLORS.CardOff
		local row = Kit.frame(
			details,
			UDim2.new(1, -20, 0, LOOK.Row - 6),
			if locked then COLORS.CardOff else tint:Lerp(COLORS.Dark, 0.45),
			CORNER
		)
		row.Position = UDim2.fromOffset(10, 116 + (i - 1) * LOOK.Row)
		local title = Kit.label(row, UDim2.fromOffset(10, 3), UDim2.new(1, -20, 0, 20), 17)
		local effect = PowerText.effect(power)
		title.Text = if locked
			then `{power.name}  ({locked})`
			elseif effect ~= "" then `{power.name}  ·  {effect}`
			else power.name
		local rest = Arena.cooldown(power)
		chip(
			row,
			0.02,
			0.32,
			if power.power > 0 then `{power.power} damage` else "No hit",
			COLORS.Red
		)
		chip(row, 0.35, 0.32, `{Arena.cost(power)} energy`, COLORS.Blue)
		chip(row, 0.68, 0.3, if rest > 0 then `{rest}s rest` else "No rest", COLORS.Dark)
	end
end

local function refresh()
	for uid, tile in tiles do
		local place = table.find(chosen, uid)
		tile.number.Visible = place ~= nil
		tile.number.Text = tostring(place or "")
		tile.ring.Color = if place
			then COLORS.Gold
			elseif uid == viewed then COLORS.Ink
			else Skin.edge(COLORS.Card)
	end
	for i, slot in slots do
		local option = optionOf(chosen[i])
		local label = slot:FindFirstChild("Name_") :: TextLabel
		label.Text = if option then Config.Creatures[option.id].displayName else `{i}. empty`
		slot.BackgroundColor3 = if option then COLORS.Card else COLORS.Dark
	end
	ready:SetText(if sent then "WAITING..." else TEXT.Ready)
	ready:SetEnabled(#chosen == TEAM and not sent)
end

local function tap(uid: string)
	viewed = uid
	drawDetails()
	local option = optionOf(uid)
	local place = table.find(chosen, uid)
	if sent or option == nil then
		return refresh()
	elseif place then
		table.remove(chosen, place)
	elseif option.blocked == nil and #chosen < TEAM then
		table.insert(chosen, uid)
	end
	refresh()
end

local function drawGrid()
	for _, tile in tiles do
		tile.root:Destroy()
	end
	table.clear(tiles)
	for i, option in options do
		local def = Config.Creatures[option.id]
		local off = option.blocked ~= nil
		local root = Kit.button(
			grid,
			UDim2.fromOffset(LOOK.Tile.X, LOOK.Tile.Y),
			if off then COLORS.CardOff else COLORS.Card,
			CORNER
		)
		root.LayoutOrder = i
		local ring = Skin.border(root, Skin.edge(COLORS.Card), 3)
		local art = Kit.frame(
			root,
			UDim2.new(1, -12, 0, 92),
			Config.Duel.ElementColors[def.element]:Lerp(COLORS.Dark, 0.35),
			UDim.new(0, 9)
		)
		art.Position = UDim2.fromOffset(6, 6)
		local picture = ArenaArt.new(art)
		picture:Set(option.id, option.level)
		centred(Kit.label(root, UDim2.fromOffset(6, 101), UDim2.new(1, -12, 0, 20), 16)).Text =
			def.displayName
		centred(Kit.label(root, UDim2.fromOffset(6, 121), UDim2.new(1, -12, 0, 16), 13, COLORS.Dim)).Text =
			`Level {option.level}  ·  {def.element}`
		local last = Kit.label(
			root,
			UDim2.fromOffset(6, 138),
			UDim2.new(1, -12, 0, 18),
			14,
			if off then COLORS.Weak else COLORS.Strong
		)
		centred(last).Text = option.blocked or `{math.round(option.maxHp)} HP`
		local number = Kit.badge(root)
		number.Size = UDim2.fromOffset(30, 30)
		number.Position = UDim2.new(1, -16, 0, 16)
		number.BackgroundColor3 = COLORS.Gold
		root.Activated:Connect(function() -- ends with the tile
			tap(option.uid)
		end)
		tiles[option.uid] = { root = root, number = number, ring = ring }
	end
end

local function setOpen(open: boolean)
	window.Visible = open
	openButton.Instance.Visible = not open
end

function ArenaPick.build(send: (uids: { string }) -> ())
	gui = Kit.gui("ArenaPick", UI.Order)
	gui.Enabled = false
	window =
		Kit.frame(gui, UDim2.fromOffset(LOOK.Size.X, LOOK.Size.Y), COLORS.Back, UDim.new(0, 20))
	window.AnchorPoint = Vector2.new(0.5, 0.5)
	window.Position = UDim2.fromScale(0.5, 0.5)
	window.Active = true
	Skin.border(window, nil, 3)
	HudScale.attach(window, LOOK.PhoneScale)

	local title = Kit.label(window, UDim2.fromOffset(24, 8), UDim2.fromOffset(520, 30), 28)
	title.Text = TEXT.Pick
	note = Kit.label(window, UDim2.fromOffset(24, 38), UDim2.fromOffset(620, 20), 16, COLORS.Dim)
	timer = Kit.label(window, UDim2.new(1, -260, 0, 10), UDim2.fromOffset(90, 44), 38, COLORS.Gold)
	centred(timer)
	local hide = Button.new({
		Text = "LOOK AROUND",
		Color = "TabInactive",
		Size = UDim2.fromOffset(150, 38),
		Position = UDim2.new(1, -164, 0, 13),
		OnClick = function()
			setOpen(false)
		end,
		Parent = window,
	})
	hide.Instance.Modal = true -- frees the mouse in first person
	openButton = Button.new({
		Text = TEXT.Pick,
		Color = "Orange",
		Size = UDim2.fromOffset(280, 54),
		AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, -24),
		OnClick = function()
			setOpen(true)
		end,
		Parent = gui,
	})
	HudScale.attach(openButton.Instance)

	grid = Instance.new("ScrollingFrame")
	grid.BackgroundTransparency = 1
	grid.BorderSizePixel = 0
	grid.Position = UDim2.fromOffset(20, LOOK.Header + 4)
	grid.Size = UDim2.new(1, -LOOK.SideWidth - 50, 1, -LOOK.Header - LOOK.Footer - 8)
	grid.CanvasSize = UDim2.new()
	grid.AutomaticCanvasSize = Enum.AutomaticSize.Y
	grid.ScrollBarThickness = 6
	grid.Parent = window
	local layout = Instance.new("UIGridLayout")
	layout.CellSize = UDim2.fromOffset(LOOK.Tile.X, LOOK.Tile.Y)
	layout.CellPadding = UDim2.fromOffset(LOOK.Gap, LOOK.Gap)
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Parent = grid
	local pad = Instance.new("UIPadding")
	pad.PaddingTop, pad.PaddingLeft = UDim.new(0, 5), UDim.new(0, 5)
	pad.Parent = grid

	details = Kit.frame(
		window,
		UDim2.new(0, LOOK.SideWidth, 1, -LOOK.Header - LOOK.Footer - 8),
		COLORS.Card:Lerp(COLORS.Back, 0.5),
		UDim.new(0, 16)
	)
	details.Position = UDim2.new(1, -LOOK.SideWidth - 20, 0, LOOK.Header + 4)

	local width = (LOOK.Size.X - LOOK.SideWidth - 50) / TEAM
	for i = 1, TEAM do
		local slot = Kit.frame(window, UDim2.fromOffset(width - 10, 62), COLORS.Dark, CORNER)
		slot.Position = UDim2.new(0, 20 + (i - 1) * width, 1, -LOOK.Footer + 16)
		local order =
			Kit.label(slot, UDim2.fromOffset(10, 5), UDim2.new(1, -20, 0, 18), 14, COLORS.Gold)
		order.Text = if i == 1 then "FIRST" elseif i == 2 then "SECOND" else "LAST"
		Kit.label(slot, UDim2.fromOffset(10, 25), UDim2.new(1, -20, 0, 28), 20).Name = "Name_"
		slots[i] = slot
	end
	ready = Button.new({
		Text = TEXT.Ready,
		Color = "Green",
		Size = UDim2.fromOffset(LOOK.SideWidth, 62),
		Position = UDim2.new(1, -LOOK.SideWidth - 20, 1, -LOOK.Footer + 16),
		OnClick = function()
			if #chosen == TEAM and not sent then
				sent = true
				send(table.clone(chosen))
				refresh()
			end
		end,
		Parent = window,
	})
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

function ArenaPick.show(payload: Types.DuelStatePayload)
	endsAt = payload.endsAt or 0
	if not gui.Enabled then
		gui.Enabled = true
		setOpen(true)
		options = payload.options or {}
		table.clear(chosen)
		sent = false
		viewed = if options[1] then options[1].uid else nil
		local event = if payload.weather then Config.Events.Events[payload.weather] else nil
		local sky = if event then `  ·  {event.displayName}` else ""
		note.Text = `Against {payload.foe or "?"}{sky}. {TEXT.PickNote}`
		drawGrid()
		drawDetails()
	end
	sent = payload.picked == true
	refresh()
end

function ArenaPick.step(now: number)
	timer.Text = tostring(math.max(math.ceil(endsAt - now), 0))
end

function ArenaPick.hide()
	if gui.Enabled then
		gui.Enabled = false
		for _, tile in tiles do
			tile.root:Destroy()
		end
		table.clear(tiles)
	end
end

return ArenaPick
