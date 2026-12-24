--!strict
-- Pill button: soft coloured fill, dark label, optional icon, bounce tween (ButtonFx) and click sound (UiSound).
--
--   local b = Button.new({ Text = "BUY", Color = "Green", OnClick = buy, Parent = frame })
--   b:SetText("SOLD"); b:SetEnabled(false); b:Destroy()

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local ButtonFx = require(script.Parent.Parent.ButtonFx)
local UiSound = require(script.Parent.Parent.UiSound)
local Skin = require(script.Parent.Parent.Skin)
local Style = require(script.Parent.Style)

local THEME = Config.UiTheme

local ROUND = UDim.new(0.5, 0)

export type Props = {
	Text: string?,
	Color: string?, -- key of Config.UiTheme.Colors
	Icon: string?, -- key of Config.UiAssets.Icons
	Kit: string?, -- key of Config.UiAssets.Buttons (image states)
	Size: UDim2?,
	MaxHeight: number?, -- pixels, for a Size in scale
	Position: UDim2?,
	AnchorPoint: Vector2?,
	LayoutOrder: number?,
	Idle: boolean?,
	Sound: string?, -- Config.Sounds name; defaults to UiTheme.Sounds.Click
	OnClick: (() -> ())?,
	Parent: Instance?,
}

export type Button = {
	Instance: ImageButton,
	Label: TextLabel,
	SetText: (self: Button, text: string) -> (),
	SetColor: (self: Button, color: string) -> (),
	SetEnabled: (self: Button, enabled: boolean) -> (),
	SetDot: (self: Button, on: boolean) -> (), -- the red notification dot (4.2b)
	Shake: (self: Button) -> (),
	Destroy: (self: Button) -> (),
}

local Button = {}
Button.__index = Button

local function colorOf(name: string?): Color3
	local c = if name then (THEME.Colors :: any)[name] else nil
	return if typeof(c) == "Color3" then c else THEME.Colors.Green
end

function Button.new(props: Props): Button
	local root = Instance.new("ImageButton")
	root.Name = "Button"
	root.AutoButtonColor = false
	root.BackgroundColor3 = colorOf(props.Color)
	root.Size = props.Size or THEME.Sizes.Button
	root.Position = props.Position or UDim2.new()
	root.AnchorPoint = props.AnchorPoint or Vector2.zero
	root.LayoutOrder = props.LayoutOrder or 0
	root.ScaleType = Enum.ScaleType.Fit
	if props.MaxHeight then
		local limit = Instance.new("UISizeConstraint")
		limit.MaxSize = Vector2.new(math.huge, props.MaxHeight)
		limit.Parent = root
	end

	local kit = if props.Kit then (Config.UiAssets.Buttons :: any)[props.Kit] else nil
	if kit then
		-- The kit image already has its own fill and outline.
		root.BackgroundTransparency = 1
		root.Image = Style.image(kit[1])
		root:SetAttribute("ImageDefault", Style.image(kit[1]))
		root:SetAttribute("ImageHover", Style.image(kit[2]))
		root:SetAttribute("ImagePressed", Style.image(kit[3]))
	else
		root.Image = ""
		Style.corner(root, ROUND)
		Skin.shade(root)
		local border =
			Skin.border(root, Skin.edge(root.BackgroundColor3), THEME.Skin.ButtonThickness)
		root:GetPropertyChangedSignal("BackgroundColor3"):Connect(function()
			border.Color = Skin.edge(root.BackgroundColor3)
		end)
	end

	local hasIcon = props.Icon ~= nil
	if hasIcon then
		local icon = Instance.new("ImageLabel")
		icon.Name = "Icon"
		icon.BackgroundTransparency = 1
		icon.Image = Style.image((Config.UiAssets.Icons :: any)[props.Icon])
		icon.Size = UDim2.fromScale(0.7, 0.7)
		icon.SizeConstraint = Enum.SizeConstraint.RelativeYY
		icon.AnchorPoint = Vector2.new(0, 0.5)
		icon.Position = UDim2.fromScale(0.06, 0.5)
		icon.Parent = root
	end

	local label = Instance.new("TextLabel")
	label.Name = "Label"
	label.BackgroundTransparency = 1
	label.Text = props.Text or ""
	label.AnchorPoint = Vector2.new(1, 0.5)
	label.Position = UDim2.fromScale(0.92, 0.5)
	label.Size = UDim2.fromScale(if hasIcon then 0.6 else 0.84, 0.62)
	Style.text(label, THEME.Fonts.Button, THEME.Colors.ButtonText)
	Style.maxText(label, THEME.TextSizes.Button)
	label.Parent = root

	local self = setmetatable({
		Instance = root,
		Label = label,
		_enabled = true,
		_color = props.Color,
		_unbind = (nil :: any) :: () -> (),
	}, Button)

	local sound = props.Sound or THEME.Sounds.Click
	self._unbind = ButtonFx.bind(root, {
		Idle = props.Idle,
		OnTap = function()
			if not self._enabled then
				ButtonFx.shake(root)
				return
			end
			UiSound.play(sound)
			if props.OnClick then
				props.OnClick()
			end
		end,
	})

	root.Parent = props.Parent
	if not kit then
		ButtonFx.raise(root)
	end
	return (self :: any) :: Button
end

function Button.SetText(self: any, text: string)
	self.Label.Text = text
end

function Button.SetColor(self: any, color: string)
	self._color = color
	if self._enabled then
		self.Instance.BackgroundColor3 = colorOf(color)
	end
end

function Button.SetEnabled(self: any, enabled: boolean)
	self._enabled = enabled
	self.Instance.BackgroundColor3 = if enabled then colorOf(self._color) else THEME.Colors.Grey
end

function Button.SetDot(self: any, on: boolean)
	local dot = self._dot
	if dot == nil then
		if not on then
			return
		end
		dot = Instance.new("Frame")
		dot.Name = "Dot"
		dot.AnchorPoint = Vector2.new(0.5, 0.5)
		dot.Position = UDim2.new(1, -4, 0, 4)
		dot.Size = THEME.Sizes.Dot
		dot.BackgroundColor3 = THEME.Colors.Red
		dot.ZIndex = 5
		Style.corner(dot, UDim.new(1, 0))
		Style.outline(dot)
		dot.Parent = self.Instance
		self._dot = dot
	end
	dot.Visible = on
end

function Button.Shake(self: any)
	ButtonFx.shake(self.Instance)
end

function Button.Destroy(self: any)
	self._unbind()
	self.Instance:Destroy()
end

return Button
