--!strict
-- Shop decorations and the jetpack badge, from one sheet (Config.Hud.Art).

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local SHEET = require(ReplicatedStorage.Shared.Config).Hud.Art

local Art = {}

function Art.new(name: string, size: UDim2, parent: Instance?): ImageLabel
	local cell = SHEET.Cells[name]
	local made = Instance.new("ImageLabel")
	made.Name = name
	made.BackgroundTransparency = 1
	made.Size = size
	made.Image = `rbxassetid://{SHEET.Image}`
	made.ImageRectOffset = cell.Min
	made.ImageRectSize = Vector2.new(cell.Width, cell.Height)
	made.Parent = parent
	return made
end

return Art
