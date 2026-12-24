--!strict
-- Pictures of the aiming and fuel meters, from one sheet (Config.Hud.Meters).

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local SHEET = Config.Hud.Meters

local Meters = {}

function Meters.set(image: ImageLabel, name: string)
	local cell = SHEET.Cells[name]
	image.ImageRectOffset = Vector2.new(cell.Min.X, cell.Min.Y)
	image.ImageRectSize = Vector2.new(cell.Width, cell.Height)
end

-- Centred on its position.
function Meters.new(name: string, size: UDim2, parent: Instance?): ImageLabel
	local made = Instance.new("ImageLabel")
	made.Name = name
	made.BackgroundTransparency = 1
	made.AnchorPoint = Vector2.new(0.5, 0.5)
	made.Position = UDim2.fromScale(0.5, 0.5)
	made.Size = size
	made.Image = `rbxassetid://{SHEET.Image}`
	Meters.set(made, name)
	made.Parent = parent
	return made
end

-- White text with a dark edge, readable over the world.
function Meters.label(parent: Instance, size: UDim2, textSize: number): TextLabel
	local made = Instance.new("TextLabel")
	made.BackgroundTransparency = 1
	made.Size = size
	made.Font = Config.Hud.TitleFont
	made.TextSize = textSize
	made.TextColor3 = SHEET.TextColor
	made.Text = ""
	local edge = Instance.new("UIStroke")
	edge.Color = SHEET.TextEdge
	edge.Thickness = SHEET.TextEdgeThickness
	edge.Parent = made
	made.Parent = parent
	return made
end

return Meters
