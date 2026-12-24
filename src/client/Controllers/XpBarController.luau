--!strict
-- The level number and XP bar over each of YOUR creatures (step 2.7c).
-- Everything it shows is read from the creature model's replicated
-- attributes (Level, Xp), which only the server writes; the level itself comes
-- from the same Config.Growth table the server uses. Nothing is sent.

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local GrowthMath = require(ReplicatedStorage.Shared.Math.Growth)
local Meal = require(ReplicatedStorage.Shared.Math.Meal)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local CreatureInfo = require(script.Parent.Parent.Creatures.CreatureInfo)
local HudScale = require(script.Parent.Parent.UI.HudScale)

local BAR = Config.XpBar
local ROAM = Config.Plot.Roam
local GROW = Config.LevelUp
local player = Players.LocalPlayer

type Bar = {
	gui: BillboardGui,
	scale: UIScale,
	badge: TextLabel,
	fill: Frame,
	label: TextLabel,
	meal: TextLabel,
	trove: Trove.Trove,
}

local XpBarController = {}

local bars: { [Model]: Bar } = {}
local onPhone = false

-- Taller than the bar by the meal line, and shifted up so the bar stays put.
local EXTRA = BAR.MealHeight + BAR.MealGap
local WIDTH, HEIGHT = BAR.Size.X.Offset, BAR.Size.Y.Offset + EXTRA

local function fitScreen(bar: Bar)
	local scale = if onPhone then BAR.PhoneScale else 1
	bar.gui.Size = UDim2.fromOffset(WIDTH * scale, HEIGHT * scale)
	bar.gui.MaxDistance = if onPhone then BAR.PhoneMaxDistance else BAR.MaxDistance
	bar.scale.Scale = scale
end

local function label(parent: Instance, size: UDim2, position: UDim2): TextLabel
	local text = Instance.new("TextLabel")
	text.Size = size
	text.Position = position
	text.BackgroundTransparency = 1
	text.Font = Enum.Font.FredokaOne
	text.TextScaled = true
	text.TextColor3 = BAR.TextColor
	text.TextStrokeColor3 = BAR.StrokeColor
	text.TextStrokeTransparency = 0.3
	text.Parent = parent
	return text
end

local function rounded(frame: GuiObject)
	local corner = Instance.new("UICorner")
	corner.CornerRadius = BAR.Corner
	corner.Parent = frame
end

-- Sits the bar just over the creature's top, whatever size it has grown to.
local function place(model: Model, bar: Bar)
	local body = model.PrimaryPart
	if body == nil then
		return
	end
	local box, size = model:GetBoundingBox()
	local top = box.Position.Y + size.Y / 2
	bar.gui.StudsOffsetWorldSpace = Vector3.yAxis * (top - body.Position.Y + BAR.MarginStuds)
end

local function refresh(model: Model, bar: Bar, instant: boolean)
	local xp = model:GetAttribute(BAR.XpAttribute)
	local progress = GrowthMath.progress(if typeof(xp) == "number" then xp else 0, Config.Growth)
	local isMax = progress.needed <= 0
	bar.badge.Text = string.format(BAR.LevelText, progress.level)
	bar.label.Text = if isMax
		then BAR.MaxText
		else string.format(BAR.XpText, math.floor(progress.into), progress.needed)
	bar.fill.BackgroundColor3 = if isMax then BAR.MaxFillColor else BAR.FillColor
	local fraction = if isMax then 1 else math.clamp(progress.into / progress.needed, 0, 1)
	if instant then
		bar.fill.Size = UDim2.fromScale(fraction, 1)
	else
		TweenService:Create(bar.fill, TweenInfo.new(BAR.FillSeconds), {
			Size = UDim2.fromScale(fraction, 1),
		}):Play()
	end
end

-- The running meal and its time left, over the bar.
local function refreshMeal(model: Model, bar: Bar)
	local meal = CreatureInfo.mealOf(model)
	bar.meal.Visible = meal ~= nil
	if meal then
		bar.meal.Text = Meal.describe(meal)
		bar.meal.TextColor3 = Config.Feed.HandleColors[meal.foodId] or BAR.TextColor
	end
end

local function add(instance: Instance)
	if
		not instance:IsA("Model")
		or bars[instance]
		or instance:GetAttribute("OwnerUserId") ~= player.UserId
	then
		return
	end
	local model = instance
	local body = model.PrimaryPart or model:WaitForChild("Body", 5)
	if body == nil or not body:IsA("BasePart") or bars[model] then
		return
	end

	local gui = Instance.new("BillboardGui")
	gui.Name = "XpBar"
	gui.SizeOffset = Vector2.new(0, EXTRA / 2 / HEIGHT)
	gui.AlwaysOnTop = false
	gui.Adornee = body
	gui.Parent = body

	local root = Instance.new("Frame")
	root.BackgroundTransparency = 1
	root.Size = UDim2.fromOffset(WIDTH, HEIGHT)
	root.Parent = gui
	local scale = Instance.new("UIScale")
	scale.Parent = root

	local mealText = label(root, UDim2.new(1, 0, 0, BAR.MealHeight), UDim2.new())
	local row = Instance.new("Frame")
	row.BackgroundTransparency = 1
	row.Position = UDim2.fromOffset(0, EXTRA)
	row.Size = BAR.Size
	row.Parent = root

	local badge = Instance.new("TextLabel")
	badge.Size = UDim2.new(0, BAR.LevelWidth, 1, 0)
	badge.BackgroundColor3 = BAR.BadgeColor
	badge.Font = Enum.Font.FredokaOne
	badge.TextScaled = true
	badge.TextColor3 = BAR.TextColor
	badge.Parent = row
	rounded(badge)

	local track = Instance.new("Frame")
	track.AnchorPoint = Vector2.new(0, 0.5)
	track.Position = UDim2.new(0, BAR.LevelWidth + 4, 0.5, 0)
	track.Size = UDim2.new(1, -(BAR.LevelWidth + 4), 0, BAR.BarHeight)
	track.BackgroundColor3 = BAR.BackColor
	track.Parent = row
	rounded(track)

	local fill = Instance.new("Frame")
	fill.Size = UDim2.fromScale(0, 1)
	fill.BorderSizePixel = 0
	fill.Parent = track
	rounded(fill)

	local text = label(track, UDim2.fromScale(1, 1), UDim2.new())
	text.ZIndex = 2

	local bar: Bar = {
		gui = gui,
		scale = scale,
		badge = badge,
		fill = fill,
		label = text,
		meal = mealText,
		trove = Trove.new(),
	}
	bars[model] = bar
	fitScreen(bar)
	bar.trove:Add(gui)
	bar.trove:Connect(model:GetAttributeChangedSignal(BAR.XpAttribute), function()
		refresh(model, bar, false)
	end)
	bar.trove:Connect(model:GetAttributeChangedSignal(GROW.Attribute), function()
		refresh(model, bar, false)
		-- The model is still growing; place the bar once it has finished.
		bar.trove:Add(task.delay(GROW.TweenSeconds + BAR.RefreshAfterGrowSeconds, function()
			if bars[model] == bar then
				place(model, bar)
			end
		end))
	end)
	-- Set after the end time, so it changes last when a new food is eaten; more
	-- of the same food shows at the next countdown step.
	bar.trove:Connect(model:GetAttributeChangedSignal(Config.Feed.Meal.FoodAttribute), function()
		refreshMeal(model, bar)
	end)
	refresh(model, bar, true)
	refreshMeal(model, bar)
	place(model, bar)
end

local function remove(instance: Instance)
	local bar = bars[instance :: Model]
	if bar then
		bars[instance :: Model] = nil
		bar.trove:Destroy()
	end
end

function XpBarController.start()
	HudScale.observe(function(compact: boolean)
		onPhone = compact
		for _, bar in bars do
			fitScreen(bar)
		end
	end)
	CollectionService:GetInstanceAddedSignal(ROAM.Tag):Connect(function(instance: Instance)
		task.spawn(add, instance)
	end)
	CollectionService:GetInstanceRemovedSignal(ROAM.Tag):Connect(remove)
	for _, instance in CollectionService:GetTagged(ROAM.Tag) do
		task.spawn(add, instance)
	end
	task.spawn(function()
		while true do
			task.wait(BAR.MealRefreshSeconds)
			for model, bar in bars do
				if model:GetAttribute(Config.Feed.Meal.FoodAttribute) then
					refreshMeal(model, bar)
				end
			end
		end
	end)
end

return XpBarController
