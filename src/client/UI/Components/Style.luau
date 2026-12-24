--!strict
-- Small styling helpers shared by the components (Config.UiTheme).

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local Skin = require(script.Parent.Parent.Skin)

local THEME = Config.UiTheme

local Style = {}

function Style.corner(parent: GuiObject, radius: UDim?)
	local c = Instance.new("UICorner")
	c.CornerRadius = radius or THEME.Corner
	c.Parent = parent
end

function Style.outline(parent: GuiObject)
	Skin.border(parent, THEME.Colors.Outline, THEME.Outline.Thickness)
end

function Style.text(label: TextLabel | TextButton, font: Enum.Font, color: Color3)
	label.Font = font
	label.TextColor3 = color
	label.TextScaled = true
	if THEME.Outline.TextThickness <= 0 then
		return
	end
	local s = Instance.new("UIStroke")
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
	s.Color = THEME.Colors.Outline
	s.Thickness = THEME.Outline.TextThickness
	s.Parent = label
end

-- Scaled text shrinks to fit but never grows past `size`.
function Style.maxText(label: TextLabel | TextButton, size: number)
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = size
	limit.Parent = label
end

function Style.padding(parent: GuiObject)
	local p = Instance.new("UIPadding")
	p.PaddingTop = THEME.Padding
	p.PaddingBottom = THEME.Padding
	p.PaddingLeft = THEME.Padding
	p.PaddingRight = THEME.Padding
	p.Parent = parent
end

-- Config.UiAssets ids are numbers; 0 or nil means "no image yet".
function Style.image(id: number?): string
	if id == nil or id == 0 then
		return ""
	end
	return "rbxassetid://" .. tostring(id)
end

return Style
