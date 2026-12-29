--!strict
-- The creature info card (steps 4.5a, 4.5b). Tapping one of your own roaming
-- creatures opens its level, XP, mutation, income and favourite food, with a
-- food picker and Feed and Sell buttons. Only with empty hands: with an item out the tap is the item's.
-- Everything shown is read from the model's attributes, which only the server
-- writes; the buttons send intents (CreatureActionService).

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Button = require(script.Parent.Parent.UI.Components.Button)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local TouchTap = require(script.Parent.Parent.UI.TouchTap)
local PowerScreen = require(script.Parent.Parent.UI.PowerScreen)
local ServingWarning = require(script.Parent.Parent.UI.ServingWarning)
local Popup = require(script.Parent.Parent.UI.Components.Popup)
local Style = require(script.Parent.Parent.UI.Components.Style)
local Aim = require(ReplicatedStorage.Shared.Math.Aim)
local Collection = require(ReplicatedStorage.Shared.Math.Collection)
local Config = require(ReplicatedStorage.Shared.Config)
local Stage = require(ReplicatedStorage.Shared.Math.Stage)
local FeedMath = require(ReplicatedStorage.Shared.Math.Feed)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local GrowthMath = require(ReplicatedStorage.Shared.Math.Growth)
local Meal = require(ReplicatedStorage.Shared.Math.Meal)
local Net = require(ReplicatedStorage.Shared.Net)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)
local CreatureInfo = require(script.Parent.Parent.Creatures.CreatureInfo)

local CARD = Config.CreatureCard
local THEME = Config.UiTheme
local TAG = Config.Plot.Roam.Tag
local player = Players.LocalPlayer

local isMine, recordOf = CreatureInfo.isMine, CreatureInfo.recordOf

local CreatureCardController = {}

local panel: Panel.Panel
local rarityLabel: TextLabel
local levelLabel: TextLabel
local barFill: Frame
local barLabel: TextLabel
local mutationLabel: TextLabel
local incomeLabel: TextLabel
local favouriteLabel: TextLabel
local mealLabel: TextLabel
local pickLabel: TextLabel
local prevButton: Button.Button
local nextButton: Button.Button
local feedButton: Button.Button
local sellButton: Button.Button

local shown: Model? = nil
local watching = Trove.new() -- the shown model's connections
local dismissSell: (() -> ())? = nil
local foods: { [string]: number } = {}
local chosen: string? = nil -- the food the player picked; nil = the best held

-- The picker's order: weakest first.
local foodOrder: { string } = {}
for id in Config.Foods do
	table.insert(foodOrder, id)
end
table.sort(foodOrder, function(a: string, b: string): boolean
	local xpA, xpB = Config.Foods[a :: Types.FoodId].xp, Config.Foods[b :: Types.FoodId].xp
	return if xpA ~= xpB then xpA < xpB else a < b
end)

-- Reading ------------------------------------------------------------------------

local function sellValue(id: string): number?
	return Collection.sellValue(Config.Creatures[id].price, Config.Collection.SellRatio)
end

-- Whether this serving would teach the creature the food's power.
local function isFirst(record: Types.CreatureRecord, id: string): boolean
	local food = Config.Foods[id :: Types.FoodId]
	local known = PowerScreen.recordOf(record.uid)
	local rarity = Config.Creatures[record.id].rarity
	return known ~= nil
		and FeedMath.isFirst(food.power, id, known.eaten)
		and FeedMath.allowed(food.tier, rarity, Config.Feed.LegendaryRarities)
end

-- Whether the player holds the food and it would do the creature any good.
local function usable(record: Types.CreatureRecord, id: string): boolean
	return (foods[id] or 0) >= 1 and (isFirst(record, id) or Meal.helps(record, id))
end

-- The food the Feed button gives. A picked food that runs out stays picked, so
-- tapping on never feeds a dearer one by surprise.
local function pickedFood(record: Types.CreatureRecord): string?
	return chosen
		or FeedMath.best(
			foods,
			Config.Foods,
			Config.Creatures[record.id].favouriteFood,
			Config.Feed.FavouriteMult,
			function(id: string): boolean
				return usable(record, id)
			end
		)
end

local function otherFood(record: Types.CreatureRecord, direction: number): string?
	return FeedMath.nextFood(foodOrder, pickedFood(record), direction, function(id: string): boolean
		return usable(record, id)
	end)
end

local function refresh()
	local record = if shown then recordOf(shown) else nil
	if record == nil then
		return
	end
	local def = Config.Creatures[record.id]
	local rarity = Config.Rarities[def.rarity]
	panel.Title.Text = def.displayName
	rarityLabel.Text = rarity.displayName
	rarityLabel.BackgroundColor3 = rarity.color

	local progress = GrowthMath.progress(record.xp, Config.Growth)
	local isMax = progress.needed <= 0
	levelLabel.Text = string.format(CARD.LevelText, record.level, Stage.def(record.level).name)
	barLabel.Text = if isMax
		then CARD.MaxText
		else string.format(CARD.XpText, math.floor(progress.into), progress.needed)
	barFill.Size = UDim2.fromScale(if isMax then 1 else progress.into / progress.needed, 1)
	barFill.BackgroundColor3 = (THEME.Colors :: any)[if isMax
		then CARD.BarMaxColor
		else CARD.BarColor]

	local mutation = record.mutation
	mutationLabel.Text = if mutation
		then string.format(
			CARD.MutationText,
			mutation,
			tostring(Config.Mutations[mutation].incomeMult)
		)
		else CARD.NoMutationText
	incomeLabel.Text =
		string.format(CARD.IncomeText, Format.abbreviate(CreatureInfo.incomeOf(record)))
	favouriteLabel.Text = string.format(
		CARD.FavouriteText,
		Config.Foods[def.favouriteFood].displayName,
		Config.Feed.FavouriteMult
	)

	local meal = record.meal
	mealLabel.Text = if meal
		then string.format(CARD.MealText, Meal.describe(meal))
		else CARD.NoMealText

	local picked = pickedFood(record)
	local food = if picked then Config.Foods[picked :: Types.FoodId] else nil
	if picked and food then
		local effect = food.meal
		pickLabel.Text = string.format(
			CARD.PickText,
			food.displayName,
			foods[picked] or 0,
			if effect
				then string.format(CARD.PickEffectText, effect.text, effect.seconds // 60)
				else CARD.PickXpOnlyText
		)
		feedButton:SetText(string.format(CARD.FeedText, food.displayName))
	else
		pickLabel.Text = ""
		feedButton:SetText(if isMax then CARD.MaxText else CARD.NoFoodText)
	end
	feedButton:SetEnabled(picked ~= nil and usable(record, picked))
	local canSwitch = otherFood(record, 1) ~= nil
	prevButton:SetEnabled(canSwitch)
	nextButton:SetEnabled(canSwitch)
	local value = sellValue(record.id)
	sellButton:SetEnabled(value ~= nil)
	sellButton:SetText(
		if value then string.format(CARD.SellText, Format.abbreviate(value)) else CARD.NotSoldText
	)
end

-- Opening ------------------------------------------------------------------------

local function clearSell()
	local dismiss = dismissSell
	dismissSell = nil
	if dismiss then
		dismiss()
	end
end

-- Sends the serving, first asking about a first one outside its weather.
local function feed(record: Types.CreatureRecord, id: string)
	local function send()
		Net.send("CreatureAction", { action = "Feed", uid = record.uid, foodId = id })
	end
	local known = PowerScreen.recordOf(record.uid)
	if known == nil or not ServingWarning.needed(known, id) then
		send()
		return
	end
	clearSell()
	dismissSell = ServingWarning.show(id, Config.PowerScreen.Warning.Confirm, send)
end

local function show(model: Model)
	watching:Clean()
	if shown ~= model then
		clearSell()
		-- The pick carries over to the next card, unless it is no use there.
		local record = recordOf(model)
		if chosen and record and not usable(record, chosen) then
			chosen = nil
		end
	end
	shown = model
	watching:Connect(model.AttributeChanged, refresh)
	refresh()
	-- The meal's countdown.
	watching:Add(task.spawn(function()
		while true do
			task.wait(CARD.MealRefreshSeconds)
			if model:GetAttribute(Config.Feed.Meal.FoodAttribute) then
				refresh()
			end
		end
	end))
	panel:Open()
end

-- Sold, stolen or streamed out: close. A food combo swaps the model for a new
-- one with the same uid: follow it.
local function onRemoved(instance: Instance)
	if instance ~= shown then
		return
	end
	local uid = instance:GetAttribute("Uid")
	shown = nil
	watching:Clean()
	clearSell()
	task.defer(function()
		if shown then
			return
		end
		for _, other in CollectionService:GetTagged(TAG) do
			if isMine(other) and other:GetAttribute("Uid") == uid then
				show(other :: Model)
				return
			end
		end
		panel:Close()
	end)
end

-- The player's nearest creature along the ray.
local function pick(ray: Ray): Model?
	local best: Model? = nil
	local bestDistance = CARD.TapRange
	for _, instance in CollectionService:GetTagged(TAG) do
		if not isMine(instance) then
			continue
		end
		local model = instance :: Model
		local box, size = model:GetBoundingBox()
		local radius = math.max(size.X, size.Y, size.Z) * CARD.TapRadiusFactor
		local distance = Aim.raySphere(ray.Origin, ray.Direction, box.Position, radius)
		if distance and distance < bestDistance then
			best, bestDistance = model, distance
		end
	end
	return best
end

local function onTap(ray: Ray)
	local character = player.Character
	local tool = if character then character:FindFirstChildWhichIsA("Tool") else nil
	-- A tap with an item in hand is that item's: food is thrown, weapons shoot.
	if character == nil or tool then
		return
	end
	local model = pick(ray)
	if model and recordOf(model) then
		show(model)
	end
end

-- Building -----------------------------------------------------------------------

local function label(position: number, height: number): TextLabel
	local made = Instance.new("TextLabel")
	made.BackgroundTransparency = 1
	made.Position = UDim2.fromScale(0, position)
	made.Size = UDim2.fromScale(1, height)
	made.Font = THEME.Fonts.Title
	made.TextColor3 = THEME.Colors.TextDark
	made.TextScaled = true
	local limit = Instance.new("UITextSizeConstraint")
	limit.MaxTextSize = CARD.TextSize
	limit.Parent = made
	made.Parent = panel.Content
	return made
end

local function arrow(text: string, x: number, direction: number): Button.Button
	return Button.new({
		Text = text,
		Color = CARD.PickColor,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(x, 0.7),
		Size = UDim2.fromScale(0.15, 0.16),
		OnClick = function()
			local record = if shown then recordOf(shown) else nil
			local other = if record then otherFood(record, direction) else nil
			if other then
				chosen = other
				refresh()
			end
		end,
		Parent = panel.Content,
	})
end

local function build()
	panel = Panel.new({ Name = "CreatureCard", Title = "", Size = CARD.Size })
	rarityLabel = label(0, 0.09)
	rarityLabel.AnchorPoint = Vector2.new(0.5, 0)
	rarityLabel.Position = UDim2.fromScale(0.5, 0)
	rarityLabel.Size = UDim2.fromScale(0.5, 0.09)
	rarityLabel.BackgroundTransparency = 0
	Style.corner(rarityLabel, THEME.SmallCorner)
	levelLabel = label(0.1, 0.08)
	Button.new({
		Text = Config.PowerScreen.OpenText,
		Color = Config.PowerScreen.OpenColor,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.88, 0.045),
		Size = UDim2.fromScale(0.24, 0.09),
		OnClick = function()
			local record = if shown then recordOf(shown) else nil
			if record then
				panel:Close()
				PowerScreen.open(record.uid)
			end
		end,
		Parent = panel.Content,
	})

	local bar = Instance.new("Frame")
	bar.Name = "XpBar"
	bar.Position = UDim2.fromScale(0.05, 0.19)
	bar.Size = UDim2.fromScale(0.9, 0.08)
	bar.BackgroundColor3 = CARD.BarBackColor
	Style.corner(bar, THEME.SmallCorner)
	barFill = Instance.new("Frame")
	barFill.Name = "Fill"
	barFill.BorderSizePixel = 0
	Style.corner(barFill, THEME.SmallCorner)
	barFill.Parent = bar
	barLabel = label(0, 1)
	barLabel.TextColor3 = THEME.Colors.Text
	barLabel.TextStrokeTransparency = 0
	barLabel.TextStrokeColor3 = THEME.Colors.Outline
	barLabel.ZIndex = 2
	local barLimit = barLabel:FindFirstChildOfClass("UITextSizeConstraint")
	if barLimit then
		barLimit.MaxTextSize = CARD.BarTextSize
	end
	barLabel.Parent = bar
	bar.Parent = panel.Content

	incomeLabel = label(0.29, 0.075)
	mutationLabel = label(0.37, 0.075)
	favouriteLabel = label(0.45, 0.075)
	mealLabel = label(0.53, 0.075)

	pickLabel = label(0.62, 0.16)
	pickLabel.Position = UDim2.fromScale(0.18, 0.62)
	pickLabel.Size = UDim2.fromScale(0.64, 0.16)
	pickLabel.TextWrapped = true
	local pickLimit = pickLabel:FindFirstChildOfClass("UITextSizeConstraint")
	if pickLimit then
		pickLimit.MaxTextSize = CARD.PickTextSize
	end
	prevButton = arrow(CARD.PickPrevText, 0.09, -1)
	nextButton = arrow(CARD.PickNextText, 0.91, 1)

	-- Centred, because a button grows when hovered.
	feedButton = Button.new({
		Color = CARD.FeedColor,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.29, 0.9),
		Size = UDim2.fromScale(0.52, 0.16),
		OnClick = function()
			local record = if shown then recordOf(shown) else nil
			local picked = if record then pickedFood(record) else nil
			if record and picked then
				feed(record, picked)
			end
		end,
		Parent = panel.Content,
	})
	sellButton = Button.new({
		Color = CARD.SellColor,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.79, 0.9),
		Size = UDim2.fromScale(0.38, 0.16),
		OnClick = function()
			local record = if shown then recordOf(shown) else nil
			local value = if record then sellValue(record.id) else nil
			if record == nil or value == nil then
				return
			end
			clearSell()
			dismissSell = Popup.show({
				Title = CARD.SellTitle,
				Body = string.format(
					CARD.SellBody,
					Config.Creatures[record.id].displayName,
					Format.abbreviate(value)
				),
				Confirm = CARD.SellConfirm,
				Cancel = CARD.SellCancel,
				OnConfirm = function()
					Net.send("CreatureAction", { action = "Sell", uid = record.uid })
				end,
			})
		end,
		Parent = panel.Content,
	})
end

function CreatureCardController.start()
	build()
	PowerScreen.start()
	panel.Closed:Connect(function()
		shown = nil
		watching:Clean()
		clearSell()
	end)
	CollectionService:GetInstanceRemovedSignal(TAG):Connect(onRemoved)
	UserInputService.InputBegan:Connect(function(input: InputObject, processed: boolean)
		local camera = Workspace.CurrentCamera
		if processed or camera == nil or input.UserInputType ~= Enum.UserInputType.MouseButton1 then
			return
		end
		local at = UserInputService:GetMouseLocation()
		onTap(camera:ViewportPointToRay(at.X, at.Y))
	end)
	TouchTap.connect(function(position: Vector3)
		local camera = Workspace.CurrentCamera
		if camera then
			onTap(camera:ScreenPointToRay(position.X, position.Y))
		end
	end)
	Net.listen("StateDelta", function(delta: Types.StateDelta)
		if delta.foods then
			foods = delta.foods
			refresh()
		end
	end)
end

return CreatureCardController
