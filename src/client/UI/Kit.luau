--!strict
-- Small building blocks of the calm HUD: navy pieces with light text
-- (Config.Hud.Colors).

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local ButtonFx = require(script.Parent.ButtonFx)
local Icon = require(script.Parent.Icon)
local Skin = require(script.Parent.Skin)

local HUD = Config.Hud
local COLORS = HUD.Colors
local ROUND = UDim.new(0.5, 0)

local Kit = {}

function Kit.corner(parent: Instance, radius: UDim?)
	local made = Instance.new("UICorner")
	made.CornerRadius = radius or ROUND
	made.Parent = parent
end

function Kit.gui(name: string, order: number, insets: Enum.ScreenInsets?): ScreenGui
	local gui = Instance.new("ScreenGui")
	gui.Name = name
	gui.ResetOnSpawn = false
	gui.DisplayOrder = order
	gui.ScreenInsets = insets or Enum.ScreenInsets.DeviceSafeInsets
	gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	return gui
end

function Kit.frame(parent: Instance?, size: UDim2, color: Color3?, radius: UDim?): Frame
	local made = Instance.new("Frame")
	made.Size = size
	made.BorderSizePixel = 0
	if color then
		made.BackgroundColor3 = color
		Kit.corner(made, radius)
	else
		made.BackgroundTransparency = 1
	end
	made.Parent = parent
	return made
end

function Kit.button(parent: Instance?, size: UDim2, color: Color3?, radius: UDim?): TextButton
	local made = Instance.new("TextButton")
	made.Size = size
	made.Text = ""
	made.AutoButtonColor = false
	made.BorderSizePixel = 0
	if color then
		made.BackgroundColor3 = color
		Kit.corner(made, radius)
	else
		made.BackgroundTransparency = 1
	end
	made.Parent = parent
	return made
end

-- A fixed-size line that shrinks when it does not fit. Light text gets a dark edge.
function Kit.label(
	parent: Instance?,
	position: UDim2,
	size: UDim2,
	textSize: number,
	color: Color3?,
	font: Enum.Font?
): TextLabel
	local made = Instance.new("TextLabel")
	made.BackgroundTransparency = 1
	made.Position = position
	made.Size = size
	made.Font = font or HUD.Font
	made.TextColor3 = color or COLORS.Ink
	made.TextXAlignment = Enum.TextXAlignment.Left
	made.TextScaled = true
	made.TextWrapped = true
	made.Text = ""
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = textSize
	limit.Parent = made
	local edge = Instance.new("UIStroke")
	edge.Name = "TextEdge"
	edge.Color = COLORS.Dark
	edge.Thickness = HUD.TextEdge
	edge.Parent = made
	local function light()
		local now = made.TextColor3
		edge.Enabled = now.R + now.G + now.B > HUD.TextEdgeFrom
	end
	light()
	made:GetPropertyChangedSignal("TextColor3"):Connect(light)
	made.Parent = parent
	return made
end

-- A small plate with a letter or two, centred on the bottom edge of `parent`.
function Kit.key(parent: Instance, text: string): TextLabel
	local made = Kit.label(parent, UDim2.fromScale(0.5, 1), UDim2.fromOffset(22, 18), 12)
	made.Name = "Key"
	made.AnchorPoint = Vector2.new(0.5, 0.35)
	made.BackgroundTransparency = 0
	made.BackgroundColor3 = COLORS.Key
	made.TextXAlignment = Enum.TextXAlignment.Center
	made.Text = text
	made.ZIndex = 5
	Kit.corner(made, UDim.new(0, 6))
	Skin.border(made, Skin.edge(COLORS.Key), 1.5)
	return made
end

function Kit.badge(parent: Instance): TextLabel
	local made = Kit.label(parent, UDim2.new(1, -4, 0, 4), UDim2.fromOffset(22, 22), 14, COLORS.Ink)
	made.Name = "Badge"
	made.AnchorPoint = Vector2.new(0.5, 0.5)
	made.BackgroundTransparency = 0
	made.BackgroundColor3 = COLORS.Coral
	made.TextXAlignment = Enum.TextXAlignment.Center
	made.ZIndex = 6
	made.Visible = false
	Kit.corner(made)
	local ring = Instance.new("UIStroke")
	ring.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	ring.Color = COLORS.Card
	ring.Thickness = 2
	ring.Parent = made
	return made
end

-- Restyles a touch button: a coloured rounded square, with an icon in place of its text.
function Kit.touch(button: TextButton, icon: string): ImageLabel
	local look = HUD.Touch.Colors[icon]
	button.BackgroundColor3 = if look then look.fill else COLORS.Card
	button.BackgroundTransparency = HUD.Touch.Transparency
	local round = button:FindFirstChildOfClass("UICorner")
	if round then
		round.CornerRadius = HUD.Touch.Corner
	else
		Kit.corner(button, HUD.Touch.Corner)
	end
	Skin.border(button, if look then look.border else nil)
	Skin.shade(button)
	button.TextColor3 = COLORS.Ink
	button.TextTransparency = 1
	ButtonFx.raise(button)
	button.Font = HUD.TitleFont
	local size = HUD.Touch.IconSize
	local image = Icon.new(icon, UDim2.fromScale(size, size), button)
	image.AnchorPoint = Vector2.new(0.5, 0.5)
	image.Position = UDim2.fromScale(0.5, 0.5)
	return image
end

return Kit
