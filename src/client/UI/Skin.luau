--!strict
-- The surface of the UI: coloured borders, soft shading and the dotted paper
-- texture (Config.UiTheme.Skin).

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local SKIN = Config.UiTheme.Skin

local BEVEL = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
	ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
	ColorSequenceKeypoint.new(0.51, Color3.new()),
	ColorSequenceKeypoint.new(1, Color3.new()),
})
local BEVEL_FADE = NumberSequence.new({
	NumberSequenceKeypoint.new(0, SKIN.InnerGlint),
	NumberSequenceKeypoint.new(0.5, SKIN.InnerMiddle),
	NumberSequenceKeypoint.new(1, SKIN.InnerShadow),
})

local Skin = {}

function Skin.border(parent: GuiObject, color: Color3?, thickness: number?): UIStroke
	local made = Instance.new("UIStroke")
	made.Name = "Border"
	made.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	made.Color = (color or SKIN.Border):Lerp(Color3.new(1, 1, 1), SKIN.Lift)
	made.Thickness = thickness or SKIN.Thickness
	made.Parent = parent
	local light = Instance.new("UIGradient")
	light.Rotation = 90
	light.Color = ColorSequence.new(Color3.new(1, 1, 1), SKIN.BevelDark)
	light.Parent = made
	if made.Thickness >= SKIN.ButtonThickness then
		local inner = Instance.new("UIStroke")
		inner.Name = "Edge"
		inner.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		inner.BorderStrokePosition = Enum.BorderStrokePosition.Inner
		inner.Color = Color3.new(1, 1, 1)
		inner.Thickness = SKIN.InnerThickness
		local bevel = Instance.new("UIGradient")
		bevel.Rotation = 90
		bevel.Color = BEVEL
		bevel.Transparency = BEVEL_FADE
		bevel.Parent = inner
		inner.Parent = parent
	end
	return made
end

-- The solid side under a piece that is not a raised button (ButtonFx.raise).
-- Call it after border.
function Skin.depth(parent: GuiObject, depth: number?)
	local border = parent:FindFirstChildWhichIsA("UIStroke")
	local edge = if border then border.Thickness else 0
	local color = if border then border.Color else SKIN.Border
	local side = Instance.new("UIShadow")
	side.Name = "Side"
	side.BlurRadius = UDim.new()
	side.Spread = UDim2.fromOffset(edge, edge)
	side.Offset = UDim2.fromOffset(0, depth or SKIN.Depth)
	side.Transparency = 0
	side.Color = color:Lerp(Color3.new(), SKIN.DepthShade)
	side.Parent = parent
end

-- The radius for a piece `gap` px inside a rounded corner, so both curves
-- share one centre.
function Skin.inside(corner: UDim, gap: number): UDim
	return UDim.new(corner.Scale, math.max(corner.Offset - gap, SKIN.InnerThickness))
end

-- The border of a coloured piece: its own colour, darker.
function Skin.edge(fill: Color3): Color3
	return fill:Lerp(SKIN.EdgeColor, SKIN.EdgeShare)
end

-- Lighter at the top, a little darker at the bottom.
function Skin.shade(parent: GuiObject)
	local made = Instance.new("UIGradient")
	made.Rotation = 90
	made.Color = ColorSequence.new(Color3.new(1, 1, 1), SKIN.Shade)
	made.Parent = parent
end

-- Dots behind everything in `parent`, which must not have a layout.
function Skin.texture(parent: GuiObject, radius: UDim, color: Color3?)
	local made = Instance.new("ImageLabel")
	made.Name = "Texture"
	made.BackgroundTransparency = 1
	made.Size = UDim2.fromScale(1, 1)
	made.Image = `rbxassetid://{SKIN.Texture}`
	made.ImageColor3 = color or SKIN.Border
	made.ImageTransparency = SKIN.TextureTransparency
	made.ScaleType = Enum.ScaleType.Tile
	made.TileSize = UDim2.fromOffset(SKIN.TextureTile, SKIN.TextureTile)
	made.ZIndex = 0
	local corner = Instance.new("UICorner")
	corner.CornerRadius = radius
	corner.Parent = made
	made.Parent = parent
end

return Skin
