--!strict
-- Window with a title, a back arrow to the main menu, a close cross and a
-- Content frame, opened and closed
-- with the ButtonFx panel tween. Lives in its own ScreenGui.
--
--   local p = Panel.new({ Name = "Shop", Title = "SHOP" })
--   item.Parent = p.Content; p:Open(); p:Close(); p.Closed:Connect(fn)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Accent = require(script.Parent.Parent.Accent)
local ButtonFx = require(script.Parent.Parent.ButtonFx)
local HudScale = require(script.Parent.Parent.HudScale)
local Hotbar = require(script.Parent.Parent.Hotbar)
local UiSound = require(script.Parent.Parent.UiSound)
local Icon = require(script.Parent.Parent.Icon)
local Menu = require(script.Parent.Parent.Menu)
local Button = require(script.Parent.Button)
local Skin = require(script.Parent.Parent.Skin)
local TouchControls = require(script.Parent.Parent.TouchControls)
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

-- While any window is open, touches beside it must not walk the player.
local function track(window: any, open: boolean)
	openPanels[window] = if open then true else nil
	TouchControls.hide("Window", next(openPanels) ~= nil)
end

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
	Skin.border(frame, nil, THEME.Skin.WindowThickness)
	Skin.depth(frame, THEME.Skin.WindowDepth)
	Skin.texture(frame, THEME.Corner)
	local limit = Instance.new("UISizeConstraint")
	limit.MinSize = sizes.PanelMin
	limit.MaxSize = sizes.PanelMax
	limit.Parent = frame
	frame.Parent = gui
	Hotbar.coveredBy(frame)

	local header = Instance.new("Frame")
	header.Name = "Header"
	header.BackgroundColor3 = Accent.of(THEME.Windows[props.Name])
	header.Size = UDim2.new(1, 0, 0, sizes.Header)
	Style.corner(header)
	Skin.shade(header)
	header.Parent = frame

	local title = Instance.new("TextLabel")
	title.Name = "Title"
	title.BackgroundTransparency = 1
	title.Text = props.Title or props.Name
	title.AnchorPoint = Vector2.new(0.5, 0.5)
	title.Position = UDim2.fromScale(0.5, 0.5)
	title.Size = UDim2.fromScale(0.7, 0.75)
	Style.text(title, THEME.Fonts.Title, THEME.Colors.Text)
	Style.maxText(title, THEME.TextSizes.Title)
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
		_back = (nil :: any) :: Button.Button,
	}, Panel)

	local function corner(name: string, color: string, onClick: () -> ()): Button.Button
		local made = Button.new({
			Color = color,
			Size = UDim2.fromOffset(sizes.CloseButton, sizes.CloseButton),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Sound = THEME.Sounds.Close,
			OnClick = onClick,
			Parent = frame,
		})
		local icon = Icon.new(name, UDim2.fromScale(0.6, 0.6), made.Instance)
		icon.AnchorPoint = Vector2.new(0.5, 0.5)
		icon.Position = UDim2.fromScale(0.5, 0.5)
		return made
	end
	self._close = corner("close", "Red", function()
		(self :: any):Close()
	end)
	self._close.Instance.Modal = true -- frees the mouse in first person
	self._back = corner("back", "TabInactive", function()
		(self :: any):Close()
		Menu.request()
	end)

	local own = props.Size or sizes.Panel
	HudScale.observe(function(compact: boolean)
		local top = if compact then sizes.PhoneHeader else sizes.Header
		frame.Size = if compact
			then UDim2.fromScale(
				math.max(own.X.Scale * sizes.PhoneWidthFactor, sizes.PhoneMinWidth),
				sizes.PhoneHeight
			)
			else own
		header.Size = UDim2.new(1, 0, 0, top)
		content.Position = UDim2.fromOffset(0, top)
		content.Size = UDim2.new(1, 0, 1, -top)
		-- The same gap to the top and the side, and corners that follow the
		-- window's own.
		local size = if compact then sizes.PhoneCloseButton else sizes.CloseButton
		local gap = (top - size) / 2
		local inset = gap + size / 2
		for _, made in { self._close.Instance, self._back.Instance } do
			made.Size = UDim2.fromOffset(size, size);
			(made:FindFirstChildOfClass("UICorner") :: UICorner).CornerRadius =
				Skin.inside(THEME.Corner, gap)
		end
		self._close.Instance.Position = UDim2.new(1, -inset, 0, inset)
		self._back.Instance.Position = UDim2.fromOffset(inset, inset)
	end)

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
	track(self, true)
	UiSound.play(THEME.Sounds.Open)
	ButtonFx.openPanel(self.Frame)
	self.Opened:Fire()
end

function Panel.Close(self: any)
	if not self._open then
		return
	end
	self._open = false
	track(self, false)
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
	track(window, true)
end

function Panel.release(window: { Close: (any) -> () })
	track(window, false)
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
	track(self, false)
	self._close:Destroy()
	self._back:Destroy()
	self.Opened:Destroy()
	self.Closed:Destroy()
	self.Gui:Destroy()
end

return Panel
