--!strict
-- Window with a title header, close X and a Content frame, opened and closed
-- with the ButtonFx panel tween. Lives in its own ScreenGui.
--
--   local p = Panel.new({ Name = "Shop", Title = "SHOP" })
--   item.Parent = p.Content; p:Open(); p:Close(); p.Closed:Connect(fn)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local ButtonFx = require(script.Parent.Parent.ButtonFx)
local Hotbar = require(script.Parent.Parent.Hotbar)
local UiSound = require(script.Parent.Parent.UiSound)
local Button = require(script.Parent.Button)
local Style = require(script.Parent.Style)

local THEME = Config.UiTheme

export type Props = {
	Name: string,
	Title: string?,
	Size: UDim2?,
	DisplayOrder: number?,
}

export type Panel = {
	Gui: ScreenGui,
	Frame: Frame,
	Content: Frame,
	Title: TextLabel,
	Opened: Signal.Signal<>,
	Closed: Signal.Signal<>,
	IsOpen: (self: Panel) -> boolean,
	Open: (self: Panel) -> (),
	Close: (self: Panel) -> (),
	Toggle: (self: Panel) -> (),
	Destroy: (self: Panel) -> (),
}

local openPanels: { [any]: boolean } = {}

local Panel = {}
Panel.__index = Panel

function Panel.new(props: Props): Panel
	local sizes = THEME.Sizes
	local gui = Instance.new("ScreenGui")
	gui.Name = props.Name .. "Panel"
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.DisplayOrder = props.DisplayOrder or THEME.Panel.DisplayOrder
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	local frame = Instance.new("Frame")
	frame.Name = "Window"
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Position = UDim2.fromScale(0.5, 0.5)
	frame.Size = props.Size or sizes.Panel
	frame.BackgroundColor3 = THEME.Colors.Panel
	frame.Active = true -- clicks don't reach a window behind it, or the weapon
	frame.Visible = false
	Style.corner(frame)
	Style.outline(frame)
	local limit = Instance.new("UISizeConstraint")
	limit.MinSize = sizes.PanelMin
	limit.MaxSize = sizes.PanelMax
	limit.Parent = frame
	frame.Parent = gui
	Hotbar.coveredBy(frame)

	local header = Instance.new("Frame")
	header.Name = "Header"
	header.BackgroundColor3 = THEME.Colors.PanelHeader
	header.Size = UDim2.new(1, 0, 0, sizes.Header)
	Style.corner(header)
	header.Parent = frame

	local title = Instance.new("TextLabel")
	title.Name = "Title"
	title.BackgroundTransparency = 1
	title.Text = props.Title or props.Name
	title.AnchorPoint = Vector2.new(0.5, 0.5)
	title.Position = UDim2.fromScale(0.5, 0.5)
	title.Size = UDim2.fromScale(0.7, 0.75)
	Style.text(title, THEME.Fonts.Title, THEME.Colors.Text)
	title.Parent = header

	local content = Instance.new("Frame")
	content.Name = "Content"
	content.BackgroundTransparency = 1
	content.Position = UDim2.fromOffset(0, sizes.Header)
	content.Size = UDim2.new(1, 0, 1, -sizes.Header)
	Style.padding(content)
	content.Parent = frame

	local self = setmetatable({
		Gui = gui,
		Frame = frame,
		Content = content,
		Title = title,
		Opened = Signal.new(),
		Closed = Signal.new(),
		_open = false,
		_close = (nil :: any) :: Button.Button,
	}, Panel)

	local half = sizes.CloseButton / 2
	self._close = Button.new({
		Text = "X",
		Color = "Red",
		Kit = "Close",
		Size = UDim2.fromOffset(sizes.CloseButton, sizes.CloseButton),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(1, -half, 0, half - half / 2),
		Sound = THEME.Sounds.Close,
		OnClick = function()
			(self :: any):Close()
		end,
		Parent = frame,
	})

	local player = Players.LocalPlayer
	gui.Parent = player:WaitForChild("PlayerGui")
	return (self :: any) :: Panel
end

function Panel.IsOpen(self: any): boolean
	return self._open
end

function Panel.Open(self: any)
	if self._open then
		return
	end
	self._open = true
	openPanels[self] = true
	UiSound.play(THEME.Sounds.Open)
	ButtonFx.openPanel(self.Frame)
	self.Opened:Fire()
end

function Panel.Close(self: any)
	if not self._open then
		return
	end
	self._open = false
	openPanels[self] = nil
	ButtonFx.closePanel(self.Frame)
	self.Closed:Fire()
end

-- For windows not built with Panel (the Shop): closes the others and counts
-- `window` as open until release, so another panel can close it.
function Panel.claim(window: { Close: (any) -> () })
	for other in table.clone(openPanels) do
		if other ~= window then
			other:Close()
		end
	end
	openPanels[window] = true
end

function Panel.release(window: { Close: (any) -> () })
	openPanels[window] = nil
end

-- For HUD buttons: opening this way closes the other windows. Open() does not,
-- so windows that come up by themselves never close each other.
function Panel.Toggle(self: any)
	if self._open then
		self:Close()
	else
		for other in table.clone(openPanels) do
			other:Close()
		end
		self:Open()
	end
end

function Panel.Destroy(self: any)
	openPanels[self] = nil
	self._close:Destroy()
	self.Opened:Destroy()
	self.Closed:Destroy()
	self.Gui:Destroy()
end

return Panel
