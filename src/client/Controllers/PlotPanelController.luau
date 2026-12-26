--!strict
-- The My Plot card under the map: your best creatures with their level and
-- whether they are hungry. Off until switched on in the menu. A click opens the
-- Creatures window.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local CreaturePicture = require(script.Parent.Parent.UI.CreaturePicture)
local HudScale = require(script.Parent.Parent.UI.HudScale)
local HudSwitch = require(script.Parent.Parent.UI.HudSwitch)
local Kit = require(script.Parent.Parent.UI.Kit)
local Menu = require(script.Parent.Parent.UI.Menu)
local Net = require(ReplicatedStorage.Shared.Net)
local Skin = require(script.Parent.Parent.UI.Skin)
local Types = require(ReplicatedStorage.Shared.Types)
local UiSound = require(script.Parent.Parent.UI.UiSound)

local LOOK = Config.HudPanels.Plot
local COLORS = Config.Hud.Colors
local CORNER = Config.Hud.Hotbar.TrayCorner

type Card = {
	frame: Frame,
	back: Frame,
	border: UIStroke,
	picture: CreaturePicture.CreaturePicture,
	name: TextLabel,
	level: TextLabel,
	state: TextLabel,
}

local PlotPanelController = {}

local player = Players.LocalPlayer
local title: TextLabel
local empty: TextLabel
local cards: { Card } = {}
local creatures: { Types.CreatureRecord } = {}
local receivedAt = 0 -- os.clock() of the last list, so meals count down

local function centred(parent: Instance, y: number, height: number, size: number): TextLabel
	local made = Kit.label(parent, UDim2.fromOffset(-2, y), UDim2.new(1, 4, 0, height), size)
	made.TextXAlignment = Enum.TextXAlignment.Center
	return made
end

local function makeCard(parent: Instance, index: number): Card
	local frame = Kit.frame(parent, UDim2.fromOffset(LOOK.Card.X, LOOK.Card.Y))
	frame.Position = UDim2.fromOffset(12 + (index - 1) * (LOOK.Card.X + LOOK.Gap), LOOK.Header + 10)
	local back = Kit.frame(
		frame,
		UDim2.fromOffset(LOOK.Picture, LOOK.Picture),
		COLORS.Soft,
		Config.Hud.Hotbar.Corner
	)
	back.AnchorPoint = Vector2.new(0.5, 0)
	back.Position = UDim2.fromScale(0.5, 0)
	return {
		frame = frame,
		back = back,
		border = Skin.border(back, COLORS.SlotBorder),
		picture = CreaturePicture.new(back),
		name = centred(frame, LOOK.Picture + 5, 16, 13),
		level = centred(frame, LOOK.Picture + 21, 15, 13),
		state = centred(frame, LOOK.Picture + 36, 15, 13),
	}
end

local function slotCount(): number
	local plots = Workspace:FindFirstChild("Plots")
	for _, plot in if plots then plots:GetChildren() else {} do
		if plot:GetAttribute("OwnerUserId") == player.UserId then
			local count = plot:GetAttribute("SlotCount")
			if typeof(count) == "number" then
				return count
			end
		end
	end
	return Config.Upgrades.Slots.startSlots
end

local function refreshMeals()
	title.Text = string.format(LOOK.Title, #creatures, slotCount())
	local passed = os.clock() - receivedAt
	for index, card in cards do
		local record = creatures[index]
		local meal = if record then record.meal else nil
		local left = if meal then math.ceil(meal.secondsLeft - passed) else 0
		card.state.Text = if left > 0
			then string.format(LOOK.FullText, string.format("%d:%02d", left // 60, left % 60))
			else LOOK.HungryText
		card.state.TextColor3 = if left > 0 then LOOK.FullColor else LOOK.HungryColor
	end
end

local function refresh()
	for index, card in cards do
		local record = creatures[index]
		card.frame.Visible = record ~= nil
		if record == nil then
			continue
		end
		local def = Config.Creatures[record.id]
		local color = Config.Rarities[def.rarity].color
		card.back.BackgroundColor3 = color:Lerp(COLORS.Card, LOOK.BackBlend)
		card.border.Color = color
		card.picture:Set(record.id, record.level)
		card.name.Text = def.displayName
		card.level.Text = string.format(LOOK.LevelText, record.level)
	end
	empty.Visible = #creatures == 0
	refreshMeals()
end

local function build(gui: ScreenGui)
	local width = 24 + LOOK.Cards * LOOK.Card.X + (LOOK.Cards - 1) * LOOK.Gap
	local panel = Kit.button(
		gui,
		UDim2.fromOffset(width, LOOK.Header + LOOK.Card.Y + 10),
		COLORS.Card,
		CORNER
	)
	panel.Name = "MyPlot"
	Skin.border(panel)
	HudScale.place(panel, Vector2.new(1, 0), LOOK.Offset, LOOK.PhoneScale, LOOK.PhoneOffset)
	panel.Activated:Connect(function()
		UiSound.play(Config.UiTheme.Sounds.Click)
		Menu.open("Creatures")
	end)
	local header = Kit.frame(panel, UDim2.new(1, 0, 0, LOOK.Header))
	title = Kit.label(
		header,
		UDim2.fromOffset(16, 7),
		UDim2.new(1, -28, 0, 19),
		16,
		nil,
		Config.Hud.TitleFont
	)
	for index = 1, LOOK.Cards do
		cards[index] = makeCard(panel, index)
	end
	empty = Kit.label(
		panel,
		UDim2.fromOffset(24, LOOK.Header + 30),
		UDim2.new(1, -48, 0, 50),
		17,
		COLORS.Muted
	)
	empty.TextXAlignment = Enum.TextXAlignment.Center
	empty.Text = LOOK.EmptyText
end

function PlotPanelController.start()
	local gui = Kit.gui("PlotHud", Config.HudPanels.Order)
	build(gui)
	HudSwitch.observe("hudPlot", function(on: boolean)
		gui.Enabled = on
	end)
	gui.Parent = player:WaitForChild("PlayerGui")
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.creatures == nil then
			return
		end
		creatures = {}
		for _, record: Types.CreatureRecord in delta.creatures do
			if Config.Creatures[record.id] then
				table.insert(creatures, record)
			end
		end
		table.sort(creatures, function(a: Types.CreatureRecord, b: Types.CreatureRecord)
			if a.level ~= b.level then
				return a.level > b.level
			end
			return a.uid < b.uid
		end)
		receivedAt = os.clock()
		refresh()
	end)
	refresh()
	while true do
		task.wait(LOOK.RefreshSeconds)
		if gui.Enabled then
			refreshMeals()
		end
	end
end

return PlotPanelController
