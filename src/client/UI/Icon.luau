--!strict
-- Icons: a picture of the real model if there is one (Config.Pictures.Items),
-- else from the sheets.
--
--   Icon.new("cash", UDim2.fromOffset(32, 32), parent)
--   Icon.set(image, Icon.forItem("Taco"))

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Types = require(ReplicatedStorage.Shared.Types)

local SHEET = Config.Hud.Icons
local PICTURES = Config.Pictures
local BIG = PICTURES.BigSheet
local ITEMS = Config.Hud.ItemIcons
local REWARDS = Config.Hud.RewardIcons

local Icon = {}

local cells: { [string]: Vector2 } = {}
for index, name in SHEET.Names do
	cells[name] = Vector2.new((index - 1) % SHEET.Columns, (index - 1) // SHEET.Columns)
		* SHEET.Cell
end

local big: { [string]: Vector2 } = {}
for index, name in BIG.Names do
	big[name] = Vector2.new((index - 1) % BIG.Columns, (index - 1) // BIG.Columns) * BIG.Cell
end

function Icon.set(image: ImageLabel | ImageButton, name: string)
	local picture = PICTURES.Items[name]
	if picture then
		image.Image = `rbxassetid://{picture}`
		image.ImageRectSize = Vector2.zero -- the whole picture
		image.ImageRectOffset = Vector2.zero
		return
	elseif big[name] then
		image.Image = `rbxassetid://{BIG.Image}`
		image.ImageRectSize = Vector2.one * BIG.Cell
		image.ImageRectOffset = big[name]
		return
	end
	image.Image = `rbxassetid://{SHEET.Image}`
	image.ImageRectSize = Vector2.one * SHEET.Cell
	image.ImageRectOffset = cells[name] or cells[ITEMS.Default]
end

-- The icon of an item id, else of its category.
function Icon.forItem(id: string, category: string?): string
	if PICTURES.Items[id] then
		return id
	end
	return ITEMS[id] or (if category then ITEMS[category] else nil) or ITEMS.Default
end

-- The icon of a reward, over the middle of its card.
function Icon.reward(reward: Types.Reward, position: UDim2, size: UDim2, parent: Instance)
	local kind = REWARDS[reward.kind]
	local made = Icon.new(kind or Icon.forItem((reward :: any).foodId or ""), size, parent)
	made.AnchorPoint = Vector2.new(0.5, 0)
	made.Position = position
end

function Icon.new(name: string, size: UDim2, parent: Instance?): ImageLabel
	local made = Instance.new("ImageLabel")
	made.Name = "Icon"
	made.BackgroundTransparency = 1
	made.Size = size
	made.ScaleType = Enum.ScaleType.Fit
	Icon.set(made, name)
	made.Parent = parent
	return made
end

return Icon
