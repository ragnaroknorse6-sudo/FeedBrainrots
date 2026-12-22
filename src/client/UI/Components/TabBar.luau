--!strict
-- Row of tab buttons; exactly one is selected. Selected tabs use the TabActive
-- colour (or kit image), the rest TabInactive.
--
--   local t = TabBar.new({ Tabs = { "Food", "Boosts" }, OnSelect = show, Parent = panel.Content })
--   t:Select("Boosts")

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Button = require(script.Parent.Button)
local Style = require(script.Parent.Style)

local THEME = Config.UiTheme

export type Props = {
	Tabs: { string },
	Selected: string?,
	Size: UDim2?, -- whole bar; default full width, one tab tall
	OnSelect: ((tab: string) -> ())?,
	Parent: Instance?,
}

export type TabBar = {
	Instance: Frame,
	Selected: string?,
	Changed: Signal.Signal<string>,
	Select: (self: TabBar, tab: string) -> (),
	Destroy: (self: TabBar) -> (),
}

local TabBar = {}
TabBar.__index = TabBar

function TabBar.new(props: Props): TabBar
	local bar = Instance.new("Frame")
	bar.Name = "TabBar"
	bar.BackgroundTransparency = 1
	bar.Size = props.Size or UDim2.new(1, 0, 0, THEME.Sizes.Tab.Y.Offset)
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = THEME.Padding
	layout.Parent = bar

	local self = setmetatable({
		Instance = bar,
		Selected = nil :: string?,
		Changed = Signal.new() :: Signal.Signal<string>,
		_buttons = {} :: { [string]: Button.Button },
	}, TabBar)

	for i, name in props.Tabs do
		local b = Button.new({
			Text = name,
			Size = THEME.Sizes.Tab,
			LayoutOrder = i,
			OnClick = function()
				(self :: any):Select(name)
			end,
			Parent = bar,
		})
		Style.corner(b.Instance, THEME.SmallCorner)
		self._buttons[name] = b
	end
	if props.OnSelect then
		self.Changed:Connect(props.OnSelect)
	end

	bar.Parent = props.Parent
	local first = props.Selected or props.Tabs[1]
	if first then
		(self :: any):Select(first)
	end
	return (self :: any) :: TabBar
end

function TabBar.Select(self: any, tab: string)
	if self._buttons[tab] == nil or self.Selected == tab then
		return
	end
	self.Selected = tab
	local active = Config.UiAssets.Panels.TabActive
	local inactive = Config.UiAssets.Panels.TabInactive
	for name, b in self._buttons :: { [string]: Button.Button } do
		local on = name == tab
		b.Instance.BackgroundColor3 = if on
			then THEME.Colors.TabActive
			else THEME.Colors.TabInactive
		b.Instance.Image = Style.image(if on then active else inactive)
		b.Instance.BackgroundTransparency = if b.Instance.Image ~= "" then 1 else 0
	end
	self.Changed:Fire(tab)
end

function TabBar.Destroy(self: any)
	for _, b in self._buttons :: { [string]: Button.Button } do
		b:Destroy()
	end
	self.Changed:Destroy()
	self.Instance:Destroy()
end

return TabBar
