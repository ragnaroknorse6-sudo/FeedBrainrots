--!strict
-- The creature info card (steps 4.5a, 4.5b). Tapping one of your own roaming
-- creatures opens its level, XP, mutation, income and favourite food, with
-- Feed and Sell buttons. With food in hand the tap throws it instead.
-- Everything shown is read from the model's attributes, which only the server
-- writes; the buttons send intents (CreatureActionService).

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Button = require(script.Parent.Parent.UI.Components.Button)
local Panel = require(script.Parent.Parent.UI.Components.Panel)
local Popup = require(script.Parent.Parent.UI.Components.Popup)
local Style = require(script.Parent.Parent.UI.Components.Style)
local Aim = require(ReplicatedStorage.Shared.Math.Aim)
local Collection = require(ReplicatedStorage.Shared.Math.Collection)
local Config = require(ReplicatedStorage.Shared.Config)
local FeedMath = require(ReplicatedStorage.Shared.Math.Feed)
local Format = require(ReplicatedStorage.Shared.Math.Format)
local GrowthMath = require(ReplicatedStorage.Shared.Math.Growth)
local Income = require(ReplicatedStorage.Shared.Math.Income)
local Net = require(ReplicatedStorage.Shared.Net)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)
local Types = require(ReplicatedStorage.Shared.Types)

local CARD = Config.CreatureCard
local THEME = Config.UiTheme
local TAG = Config.Plot.Roam.Tag
local player = Players.LocalPlayer

local TABLES: Income.Tables = {
	creatures = Config.Creatures :: any,
	growth = Config.Growth :: any,
	mutations = Config.Mutations :: any,
	rebirths = Config.Rebirths :: any,
	passMult = Config.Income.PassMult,
}

local CreatureCardController = {}

local panel: Panel.Panel
local rarityLabel: TextLabel
local levelLabel: TextLabel
local barFill: Frame
local barLabel: TextLabel
local mutationLabel: TextLabel
local incomeLabel: TextLabel
local favouriteLabel: TextLabel
local feedButton: Button.Button
local sellButton: Button.Button

local shown: Model? = nil
local watching = Trove.new() -- the shown model's connections
local dismissSell: (() -> ())? = nil
local foods: { [string]: number } = {}

-- Reading ------------------------------------------------------------------------

local function numberOf(instance: Instance, name: string): number
	local value = instance:GetAttribute(name)
	return if typeof(value) == "number" then value else 0
end

-- The creature as its model describes it, or nil if it isn't one.
local function recordOf(model: Model): Types.CreatureRecord?
	local uid, id = model:GetAttribute("Uid"), model:GetAttribute("CreatureId")
	if typeof(uid) ~= "string" or typeof(id) ~= "string" or Config.Creatures[id] == nil then
		return nil
	end
	local mutation = model:GetAttribute(Config.MutationFx.Attribute)
	return {
		uid = uid,
		id = id,
		level = numberOf(model, Config.LevelUp.Attribute),
		xp = numberOf(model, Config.XpBar.XpAttribute),
		mutation = if typeof(mutation) == "string" and Config.Mutations[mutation]
			then mutation
			else nil,
		slot = 0,
	}
end

local function sellValue(id: string): number?
	return Collection.sellValue(Config.Creatures[id].price, Config.Collection.SellRatio)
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
	levelLabel.Text = string.format(CARD.LevelText, record.level)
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
	incomeLabel.Text = string.format(
		CARD.IncomeText,
		Format.abbreviate(Income.creature(record, numberOf(player, "Rebirths"), TABLES))
	)
	favouriteLabel.Text = string.format(
		CARD.FavouriteText,
		Config.Foods[def.favouriteFood].displayName,
		Config.Feed.FavouriteMult
	)

	local best = FeedMath.best(foods, Config.Foods, def.favouriteFood, Config.Feed.FavouriteMult)
	feedButton:SetEnabled(best ~= nil and not isMax)
	feedButton:SetText(
		if isMax
			then CARD.MaxText
			elseif best then string.format(
				CARD.FeedText,
				Config.Foods[best :: Types.FoodId].displayName,
				foods[best]
			)
			else CARD.NoFoodText
	)
	local value = sellValue(record.id)
	sellButton:SetEnabled(value ~= nil)
	sellButton:SetText(
		if value then string.format(CARD.SellText, Format.abbreviate(value)) else CARD.NotSoldText
	)
end

-- Opening ------------------------------------------------------------------------

local function isMine(instance: Instance): boolean
	return instance:IsA("Model") and instance:GetAttribute("OwnerUserId") == player.UserId
end

local function clearSell()
	local dismiss = dismissSell
	dismissSell = nil
	if dismiss then
		dismiss()
	end
end

local function show(model: Model)
	watching:Clean()
	if shown ~= model then
		clearSell()
	end
	shown = model
	watching:Connect(model.AttributeChanged, refresh)
	refresh()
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
	-- Held food is thrown at the creature instead.
	if character == nil or (tool and tool:GetAttribute(Config.Feed.ToolFoodAttribute)) then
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

local function build()
	panel = Panel.new({ Name = "CreatureCard", Title = "", Size = CARD.Size })
	rarityLabel = label(0, 0.11)
	rarityLabel.AnchorPoint = Vector2.new(0.5, 0)
	rarityLabel.Position = UDim2.fromScale(0.5, 0)
	rarityLabel.Size = UDim2.fromScale(0.5, 0.11)
	rarityLabel.BackgroundTransparency = 0
	Style.corner(rarityLabel, THEME.SmallCorner)
	levelLabel = label(0.14, 0.1)

	local bar = Instance.new("Frame")
	bar.Name = "XpBar"
	bar.Position = UDim2.fromScale(0.05, 0.26)
	bar.Size = UDim2.fromScale(0.9, 0.1)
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

	incomeLabel = label(0.4, 0.1)
	mutationLabel = label(0.52, 0.1)
	favouriteLabel = label(0.64, 0.1)

	-- Centred, because a button grows when hovered.
	feedButton = Button.new({
		Color = CARD.FeedColor,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.29, 0.89),
		Size = UDim2.fromScale(0.52, 0.18),
		OnClick = function()
			local record = if shown then recordOf(shown) else nil
			if record then
				Net.send("CreatureAction", { action = "Feed", uid = record.uid })
			end
		end,
		Parent = panel.Content,
	})
	sellButton = Button.new({
		Color = CARD.SellColor,
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.79, 0.89),
		Size = UDim2.fromScale(0.38, 0.18),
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
	UserInputService.TouchTapInWorld:Connect(function(position: Vector2, processed: boolean)
		local camera = Workspace.CurrentCamera
		if not processed and camera then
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
