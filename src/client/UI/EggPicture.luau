--!strict
-- A closed egg with a "?" on it, for the egg bag. `size` is its height in px.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Kit = require(script.Parent.Kit)
local Skin = require(script.Parent.Skin)
local Config = require(ReplicatedStorage.Shared.Config)

local LOOK = Config.Hatch.Bag

local EggPicture = {}

function EggPicture.new(parent: Instance, size: number, color: Color3, second: Color3?): Frame
	local egg = Kit.frame(parent, UDim2.fromOffset(size * LOOK.EggWidth, size), Color3.new(1, 1, 1))
	egg.Name = "Egg"
	egg.AnchorPoint = Vector2.new(0.5, 0.5)
	Skin.border(egg, LOOK.EggEdge, 2)
	local shade = Instance.new("UIGradient")
	shade.Rotation = 70
	shade.Color = ColorSequence.new(color, second or color:Lerp(LOOK.EggEdge, LOOK.EggShade))
	shade.Parent = egg
	for _, spot in LOOK.Spots do
		local made =
			Kit.frame(egg, UDim2.fromOffset(size * spot.size, size * spot.size), LOOK.SpotColor)
		made.AnchorPoint = Vector2.new(0.5, 0.5)
		made.Position = UDim2.fromScale(spot.x, spot.y)
		made.BackgroundTransparency = LOOK.SpotTransparency
	end
	local mark = Kit.label(egg, UDim2.new(), UDim2.fromScale(1, 1), size * LOOK.MarkSize)
	mark.TextXAlignment = Enum.TextXAlignment.Center
	mark.Text = "?"
	mark.ZIndex = 2
	return egg
end

return EggPicture
