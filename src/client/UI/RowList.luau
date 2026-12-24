--!strict
-- A scrolling list of rows for a window: an icon or a coloured dot, a name, a
-- line under it and up to a few buttons on the right.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Button = require(script.Parent.Components.Button)
local Icon = require(script.Parent.Icon)
local Kit = require(script.Parent.Kit)
local Skin = require(script.Parent.Skin)
local Config = require(ReplicatedStorage.Shared.Config)

local WINDOW = Config.Hud.Window
local COLORS = Config.Hud.Colors
local THEME = Config.UiTheme
local GAP = 8
local MARK = 30 -- px, the icon

export type Action = { text: string, color: string, enabled: boolean?, onClick: () -> () }
export type Row = {
	name: string,
	note: string,
	icon: string?,
	dot: Color3?,
	actions: { Action },
}
export type RowList = {
	Frame: ScrollingFrame,
	Set: (self: RowList, rows: { Row }) -> { TextLabel }, -- each row's note label
}

local RowList = {}

local function addRow(list: ScrollingFrame, buttons: { Button.Button }, row: Row, order: number)
	local frame =
		Kit.frame(nil, UDim2.new(1, -10, 0, WINDOW.RowHeight), COLORS.Soft, THEME.SmallCorner)
	frame.LayoutOrder = order
	Skin.border(frame, nil, THEME.Skin.ButtonThickness)
	local mark: GuiObject = if row.icon
		then Icon.new(row.icon, UDim2.fromOffset(MARK, MARK), frame)
		else Kit.frame(frame, UDim2.fromOffset(16, 16), row.dot)
	mark.AnchorPoint = Vector2.new(0.5, 0.5)
	mark.Position = UDim2.new(0, 24, 0.5, 0)

	local used = (WINDOW.ButtonWidth + GAP) * #row.actions + 56
	local name = Kit.label(
		frame,
		UDim2.fromOffset(46, 8),
		UDim2.new(1, -used, 0, 24),
		WINDOW.TextSize,
		nil,
		Config.Hud.TitleFont
	)
	name.Text = row.name
	local note = Kit.label(
		frame,
		UDim2.fromOffset(46, 32),
		UDim2.new(1, -used, 0, 18),
		WINDOW.SmallTextSize,
		COLORS.Muted
	)
	note.Text = row.note
	for index, action in row.actions do
		local right = (WINDOW.ButtonWidth + GAP) * (#row.actions - index) + GAP
		local button = Button.new({
			Text = action.text,
			Color = action.color,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(1, -right - WINDOW.ButtonWidth / 2, 0.5, 0),
			Size = UDim2.new(0, WINDOW.ButtonWidth, 1, -16),
			OnClick = action.onClick,
			Parent = frame,
		})
		button:SetEnabled(action.enabled ~= false)
		table.insert(buttons, button)
	end
	frame.Parent = list
	return note
end

function RowList.new(parent: Instance, position: UDim2, size: UDim2): RowList
	local list = Instance.new("ScrollingFrame")
	list.Position = position
	list.Size = size
	list.BackgroundTransparency = 1
	list.BorderSizePixel = 0
	list.ScrollBarThickness = 5
	list.ScrollBarImageColor3 = COLORS.Track
	list.CanvasSize = UDim2.new()
	list.AutomaticCanvasSize = Enum.AutomaticSize.Y
	local edge = Instance.new("UIPadding") -- room for the row borders
	edge.PaddingTop, edge.PaddingBottom = UDim.new(0, 3), UDim.new(0, 3)
	edge.PaddingLeft = UDim.new(0, 3)
	edge.Parent = list
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, WINDOW.RowGap)
	layout.Parent = list
	list.Parent = parent

	local buttons: { Button.Button } = {}
	return {
		Frame = list,
		Set = function(_: RowList, rows: { Row }): { TextLabel }
			for _, button in buttons do
				button:Destroy()
			end
			table.clear(buttons)
			for _, child in list:GetChildren() do
				if child:IsA("Frame") then
					child:Destroy()
				end
			end
			local notes: { TextLabel } = {}
			for index, row in rows do
				notes[index] = addRow(list, buttons, row, index)
			end
			return notes
		end,
	}
end

return RowList
