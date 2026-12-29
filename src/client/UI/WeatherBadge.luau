--!strict
-- A small corner badge on a food picture: the weather that empowers it, lit
-- while that weather is on (build spec 7.4).

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Types = require(ReplicatedStorage.Shared.Types)

local LOOK = Config.Events.FoodBadge

local WeatherBadge = {}

-- Adds the badge to `parent`'s top-left corner. Nothing for a food with no
-- weather. It stops listening when destroyed.
function WeatherBadge.make(parent: GuiObject, foodId: string)
	local food = Config.Foods[foodId :: Types.FoodId]
	local weather = if food then food.weather else nil
	if weather == nil then
		return
	end
	local badge = Instance.new("TextLabel")
	badge.Name = "Weather"
	badge.Position = LOOK.Position
	badge.Size = LOOK.Size
	badge.ZIndex = parent.ZIndex + 1
	badge.Font = Enum.Font.GothamBlack
	badge.TextSize = LOOK.TextSize
	badge.Text = LOOK.Text[weather]
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, LOOK.Corner)
	corner.Parent = badge
	local function paint()
		local on = ReplicatedStorage:GetAttribute(Config.Events.IdAttribute) == weather
		badge.BackgroundColor3 = if on then LOOK.LitColor else LOOK.Color
		badge.TextColor3 = if on then LOOK.LitTextColor else LOOK.TextColor
	end
	paint()
	local connection = ReplicatedStorage:GetAttributeChangedSignal(Config.Events.IdAttribute)
		:Connect(paint)
	badge.Destroying:Once(function()
		connection:Disconnect()
	end)
	badge.Parent = parent
end

return WeatherBadge
