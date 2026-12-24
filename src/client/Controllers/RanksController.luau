--!strict
-- The Ranks window: everyone in this server, by rebirths and then cash.
-- Also puts Emotes in the menu.

local GuiService = game:GetService("GuiService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local Kit = require(script.Parent.Parent.UI.Kit)
local Menu = require(script.Parent.Parent.UI.Menu)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Skin = require(script.Parent.Parent.UI.Skin)

local LOOK = Config.HudPanels.Ranks
local WINDOW = Config.Hud.Window

type Row = { frame: Frame, name: TextLabel, info: TextLabel }

local RanksController = {}

local panel: Panel.Panel
local list: ScrollingFrame
local rows: { Row } = {}

local function numberOf(player: Player, attribute: string): number
	local value = player:GetAttribute(attribute)
	return if typeof(value) == "number" then value else 0
end

local function makeRow(index: number): Row
	local frame = Kit.frame(
		list,
		UDim2.new(1, -10, 0, WINDOW.RowHeight - 10),
		LOOK.RowColor,
		Config.UiTheme.SmallCorner
	)
	frame.LayoutOrder = index
	Skin.border(frame, nil, Config.UiTheme.Skin.ButtonThickness)
	local name =
		Kit.label(frame, UDim2.fromScale(0.04, 0.2), UDim2.fromScale(0.52, 0.6), WINDOW.TextSize)
	local info = Kit.label(
		frame,
		UDim2.fromScale(0.58, 0.2),
		UDim2.fromScale(0.38, 0.6),
		WINDOW.SmallTextSize,
		Config.Hud.Colors.Muted
	)
	info.TextXAlignment = Enum.TextXAlignment.Right
	return { frame = frame, name = name, info = info }
end

local function refresh()
	local players = Players:GetPlayers()
	table.sort(players, function(a: Player, b: Player)
		local ra, rb = numberOf(a, "Rebirths"), numberOf(b, "Rebirths")
		if ra ~= rb then
			return ra > rb
		end
		local ca, cb = numberOf(a, "Cash"), numberOf(b, "Cash")
		return if ca ~= cb then ca > cb else a.Name < b.Name
	end)
	for index, player in players do
		local row = rows[index]
		if row == nil then
			row = makeRow(index)
			rows[index] = row
		end
		row.name.Text = string.format(LOOK.RowText, index, player.DisplayName)
		row.info.Text = string.format(
			LOOK.InfoText,
			numberOf(player, "Rebirths") + 1,
			Format.abbreviate(numberOf(player, "Cash"))
		)
		row.frame.BackgroundColor3 = if player == Players.LocalPlayer
			then LOOK.MeColor
			else LOOK.RowColor
	end
	for index, row in rows do
		row.frame.Visible = index <= #players
	end
end

function RanksController.start()
	panel = Panel.new({ Name = "Ranks", Title = LOOK.Title, Size = LOOK.Size })
	list = Instance.new("ScrollingFrame")
	list.BackgroundTransparency = 1
	list.BorderSizePixel = 0
	list.Size = UDim2.fromScale(1, 1)
	list.CanvasSize = UDim2.new()
	list.AutomaticCanvasSize = Enum.AutomaticSize.Y
	list.ScrollingDirection = Enum.ScrollingDirection.Y
	list.ScrollBarThickness = 6
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.Padding = UDim.new(0, WINDOW.RowGap)
	layout.Parent = list
	local pad = Instance.new("UIPadding")
	pad.PaddingTop = UDim.new(0, 4)
	pad.Parent = list
	list.Parent = panel.Content
	Menu.button("Ranks", function()
		panel:Toggle()
	end)
	-- Roblox's own emote wheel.
	Menu.button("Emotes", function()
		pcall(GuiService.SetEmotesMenuOpen, GuiService, true)
	end)
	panel.Opened:Connect(function()
		while panel:IsOpen() do
			refresh()
			task.wait(LOOK.RefreshSeconds)
		end
	end)
end

return RanksController
