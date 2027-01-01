--!strict
-- Feeding (step 2.6d). The client sends only an aim (ThrowFood); the server
-- owns the food: it checks the player holds that food, flies it along an
-- arc, and tests it against the thrower's OWN creatures only (so "owned by
-- the thrower" holds by construction). A hit adds growth XP to the creature's
-- saved record (2x for its favourite food, scaled by its rarity), stamps the
-- model so every client plays the Eat clip, and destroys the food. It also
-- starts the food's timed passive (Math/Meal), which runs down here. Then
-- ComboService checks for a food combo and GrowthService for a level-up.
-- Food is saved (PlayerData.foods). It comes from giveFood, called by the stand
-- (2.6e), events and the boss, and from the shop's Food tab (BuyFood, Cash).
-- The creature card's Feed button (4.5b) skips the throw: feedByHand checks the
-- creature, the distance and the food itself.
-- The Food tool (2.6c): each food held shows as a Tool in the Backpack whose
-- Count attribute mirrors the held amount; a throw needs that tool equipped.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureRoam = require(ReplicatedStorage.Shared.CreatureRoam)
local CreatureVisuals = require(ReplicatedStorage.Shared.CreatureVisuals)
local EventModifiers = require(ReplicatedStorage.Shared.Math.EventModifiers)
local Collection = require(ReplicatedStorage.Shared.Math.Collection)
local FeedMath = require(ReplicatedStorage.Shared.Math.Feed)
local FoodModels = require(ReplicatedStorage.Shared.FoodModels)
local GrowthMath = require(ReplicatedStorage.Shared.Math.Growth)
local Mastery = require(ReplicatedStorage.Shared.Math.Mastery)
local Meal = require(ReplicatedStorage.Shared.Math.Meal)
local MutationMath = require(ReplicatedStorage.Shared.Math.Mutation)
local Net = require(ReplicatedStorage.Shared.Net)
local RoamPath = require(ReplicatedStorage.Shared.Math.RoamPath)
local Types = require(ReplicatedStorage.Shared.Types)
local ComboService = require(ServerScriptService.Server.Services.ComboService)
local DataService = require(ServerScriptService.Server.Services.DataService)
local GrowthService = require(ServerScriptService.Server.Services.GrowthService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)
local SpeedService = require(ServerScriptService.Server.Services.SpeedService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local FEED = Config.Feed
local CARD = Config.CreatureCard
local ROAM = Config.Plot.Roam

type Flight = {
	owner: Player,
	foodId: Types.FoodId,
	origin: Vector3,
	velocity: Vector3,
	age: number,
	last: Vector3, -- position at the previous step
}

local FeedService = {}

local flights: { Flight } = {}
local flightCount: { [Player]: number } = {}
local accumulator = 0

-- Food tools ---------------------------------------------------------------------

-- The food Tool for `foodId` in the player's Backpack or hands, if any.
local function findTool(player: Player, foodId: Types.FoodId): Tool?
	local places: { Instance? } = { player:FindFirstChildOfClass("Backpack"), player.Character }
	for _, place in places do
		if place == nil then
			continue
		end
		for _, child in place:GetChildren() do
			if child:IsA("Tool") and child:GetAttribute(FEED.ToolFoodAttribute) == foodId then
				return child
			end
		end
	end
	return nil
end

local function buildTool(foodId: Types.FoodId): Tool
	local tool = Instance.new("Tool")
	tool.Name = Config.Foods[foodId].displayName
	tool.CanBeDropped = false
	tool.RequiresHandle = true
	tool:SetAttribute(FEED.ToolFoodAttribute, foodId)
	local handle = FoodModels.make(foodId)
	handle.Name = "Handle"
	handle.Parent = tool
	return tool
end

-- Makes the tool match what the player holds: made when they have some,
-- removed when they have none.
local function syncTool(player: Player, foodId: Types.FoodId)
	local count = FeedService.getHeld(player, foodId)
	local tool = findTool(player, foodId)
	if count <= 0 then
		if tool then
			tool:Destroy()
		end
		return
	end
	if tool == nil then
		local backpack = player:FindFirstChildOfClass("Backpack")
		if backpack == nil then
			return -- onCharacter gives it when the new Backpack is there
		end
		tool = buildTool(foodId)
		tool.Parent = backpack
	end
	if tool then
		tool:SetAttribute(FEED.ToolCountAttribute, count)
		tool.Name = `{Config.Foods[foodId].displayName} x{count}` -- the hotbar shows it (4.2c)
	end
end

local function syncAllTools(player: Player)
	for foodId in Config.Foods do
		syncTool(player, foodId)
	end
end

-- True if the player's character holds the food's Tool.
local function holdsTool(player: Player, foodId: Types.FoodId): boolean
	local character = player.Character
	if character == nil then
		return false
	end
	for _, child in character:GetChildren() do
		if child:IsA("Tool") and child:GetAttribute(FEED.ToolFoodAttribute) == foodId then
			return true
		end
	end
	return false
end

-- Food in hand ------------------------------------------------------------------

-- Gives `count` of a food, up to Config.Feed.MaxHeld. Returns how many were
-- actually added. `overCap` gives them all (paid for or won). Server-side
-- callers only.
function FeedService.giveFood(
	player: Player,
	foodId: Types.FoodId,
	count: number,
	overCap: boolean?
): number
	local added = DataService.addFood(player, foodId, count, overCap)
	if added > 0 then
		syncTool(player, foodId)
		StateService.markDirty(player, "foods")
	end
	return added
end

function FeedService.getHeld(player: Player, foodId: Types.FoodId): number
	local data = DataService.getData(player)
	return if data then data.foods[foodId] or 0 else 0
end

-- Moves up to `count` of a food from one player to another: as much as the other
-- can hold. Returns how many; 0, changing nothing, if the giver has too few or the
-- other is full.
function FeedService.moveFood(from: Player, to: Player, foodId: Types.FoodId, count: number): number
	local moved = math.min(count, FEED.MaxHeld - FeedService.getHeld(to, foodId))
	if
		from == to
		or moved <= 0
		or not DataService.isLoaded(to)
		or FeedService.getHeld(from, foodId) < count
		or not DataService.takeFood(from, foodId, moved)
	then
		return 0
	end
	syncTool(from, foodId)
	StateService.markDirty(from, "foods")
	return FeedService.giveFood(to, foodId, moved)
end

-- Buys food for Cash. Takes the full price or nothing.
local function onBuy(player: Player, payload: Types.BuyFoodPayload)
	local foodId = payload.foodId :: Types.FoodId
	local count = payload.count
	local food = Config.Foods[foodId]
	if not DataService.isLoaded(player) then
		return
	end
	local price = FeedMath.packPrice(food.cost, count, FEED.Shop.Packs)
	if price == nil then
		return
	end
	if FeedService.getHeld(player, foodId) + count > FEED.MaxHeld then
		Net.fire(player, "Toast", { text = `You can only hold {FEED.MaxHeld} {food.displayName}.` })
		return
	end
	if not DataService.trySpend(player, price, "Food") then
		Net.fire(player, "Toast", { text = "Not enough Cash." })
		return
	end
	FeedService.giveFood(player, foodId, count)
end

local function isBuyIntent(payload: unknown): boolean
	if typeof(payload) ~= "table" then
		return false
	end
	local intent = payload :: { [string]: unknown }
	local food = if typeof(intent.foodId) == "string"
		then Config.Foods[intent.foodId :: any]
		else nil
	return food ~= nil
		and food.cost > 0 -- 0 = never sold for Cash
		and typeof(intent.count) == "number"
		and FeedMath.packPrice(food.cost, intent.count :: number, FEED.Shop.Packs) ~= nil
end

-- Hitting ----------------------------------------------------------------------

-- Where a base creature is right now, from its roam seed (clients walk it from
-- the same numbers), or nil. `scale` is its size: a grown one is hit higher up.
local function creaturePosition(model: Model, scale: number): Vector3?
	local seed = model:GetAttribute(ROAM.SeedAttribute)
	local origin = model:GetAttribute(ROAM.OriginAttribute)
	if typeof(seed) ~= "number" or typeof(origin) ~= "CFrame" then
		return nil
	end
	local x, z = RoamPath.sample(CreatureRoam.params, seed, Workspace:GetServerTimeNow())
	return (origin * CFrame.new(x, FEED.BodyHeight * scale, z)).Position
end

-- Serving (build spec section 2) ------------------------------------------------

-- XP one serving gives: rarity, favourite, a running XP meal and Feed mastery.
local function feedXp(
	owner: Player,
	record: Types.CreatureRecord,
	def: Types.CreatureDef,
	foodId: Types.FoodId
): number
	local favourite = def.favouriteFood == foodId
	local rarityMult = Config.Rarities[def.rarity].feedXpMult
	local xp = FeedMath.xpFor(Config.Foods[foodId].xp, rarityMult, favourite, FEED.FavouriteMult)
	local data = DataService.getData(owner)
	local skill = if data then Mastery.bonus(data.mastery, "Feed") else 0
	return xp * (1 + Meal.bonus(record, "xp")) * (1 + skill)
end

local function allowed(def: Types.CreatureDef, foodId: string): boolean
	local tier = Config.Foods[foodId :: Types.FoodId].tier
	return FeedMath.allowed(tier, def.rarity, FEED.LegendaryRarities)
end

local function isFirst(record: Types.CreatureRecord, foodId: string): boolean
	return FeedMath.isFirst(Config.Foods[foodId :: Types.FoodId].power, foodId, record.eaten)
end

-- Why this creature can't take this food, or nil if it can.
local function refusalFor(
	record: Types.CreatureRecord,
	def: Types.CreatureDef,
	foodId: string
): string?
	if not allowed(def, foodId) then
		return FEED.LegendaryToast
	elseif not isFirst(record, foodId) and not Meal.helps(record, foodId) then
		return FEED.Meal.UselessToast
	end
	return nil
end

-- A first serving: the food's power and mutation for certain, empowered if its
-- weather is on, then any combo it completes. Later servings do nothing here.
local function learn(
	owner: Player,
	record: Types.CreatureRecord,
	model: Model,
	foodId: Types.FoodId,
	position: Vector3
)
	local food = Config.Foods[foodId]
	local glow = EventModifiers.current() == food.weather
	if not DataService.learnFood(owner, record.uid, foodId, glow) then
		return
	end
	local glows = MutationMath.glows(record, Config.Foods :: any)
	CreatureVisuals.setMutation(model, record.mutation, glows)
	StateService.markDirty(owner, "creatures")
	local text = string.format(
		if glow then FEED.GlowToast else FEED.LearnToast,
		Config.Creatures[record.id].displayName,
		Config.Powers[food.power :: string].name,
		food.mutation or ""
	)
	Net.fire(owner, "Toast", { text = text })
	ComboService.check(owner, record, position)
end

-- The food has left the player's hands. A creature it can't help hands it back.
local function applyFeed(
	owner: Player,
	record: Types.CreatureRecord,
	model: Model,
	foodId: Types.FoodId,
	position: Vector3
)
	local def = Config.Creatures[record.id]
	if def == nil then
		return
	end
	local refusal = refusalFor(record, def, foodId)
	if refusal then
		FeedService.giveFood(owner, foodId, 1)
		Net.fire(owner, "Toast", { text = refusal })
		return
	end
	local xp = feedXp(owner, record, def, foodId)
	local total = DataService.addCreatureXp(owner, record.uid, xp)
	if total == nil then
		return
	end
	CreatureVisuals.setMeal(model, DataService.feedMeal(owner, record.uid, foodId))
	QuestEvents.report(owner, "Feed", 1, foodId)
	model:SetAttribute(Config.XpBar.XpAttribute, total)
	model:SetAttribute(FEED.EatAttribute, Workspace:GetServerTimeNow())
	Net.fire(owner, "Fx", { kind = FEED.EatEffect, uid = record.uid, foodId = foodId, xp = xp })
	learn(owner, record, model, foodId, position)
	GrowthService.check(owner, record, model, foodId)
end

-- The thrower's creature this segment hits, if any.
local function findHit(flight: Flight, from: Vector3, to: Vector3): (Types.CreatureRecord?, Model?)
	local data = DataService.getData(flight.owner)
	if data == nil then
		return nil, nil
	end
	for _, record in data.creatures do
		local model = PlotService.getCreatureModel(flight.owner, record.uid)
		local growth = Config.Growth[record.level]
		local scale = if growth then growth.scale else 1
		local position = if model and not PlotService.isLocked(record.uid)
			then creaturePosition(model, scale)
			else nil
		if
			model
			and position
			and FeedMath.segmentHits(from, to, position, FEED.HitRadius * scale)
		then
			return record, model
		end
	end
	return nil, nil
end

local function removeFlight(index: number)
	local flight = flights[index]
	flightCount[flight.owner] = math.max(0, (flightCount[flight.owner] or 1) - 1)
	flights[index] = flights[#flights]
	flights[#flights] = nil
end

-- Other things food can hit (the boss, 3.5b). `hits` tests one flight
-- segment; `onHit` gets the thrower and the food. Checked before creatures.
export type Target = {
	hits: (from: Vector3, to: Vector3) -> boolean,
	onHit: (player: Player, foodId: Types.FoodId) -> (),
}
local targets: { Target } = {}

function FeedService.addTarget(target: Target): () -> ()
	table.insert(targets, target)
	return function()
		local at = table.find(targets, target)
		if at then
			table.remove(targets, at)
		end
	end
end

local function hitTarget(flight: Flight, from: Vector3, to: Vector3): boolean
	for _, target in targets do
		if target.hits(from, to) then
			target.onHit(flight.owner, flight.foodId)
			return true
		end
	end
	return false
end

local function step(dt: number)
	local index = #flights
	while index >= 1 do
		local flight = flights[index]
		flight.age += dt
		local nextPos = FeedMath.position(flight.origin, flight.velocity, FEED.Gravity, flight.age)
		local record, model = findHit(flight, flight.last, nextPos)
		local done = hitTarget(flight, flight.last, nextPos)
		if not done and record and model then
			applyFeed(flight.owner, record, model, flight.foodId, nextPos)
			done = true
		end
		if done or flight.age >= FEED.MaxFlightSeconds or flight.owner.Parent ~= Players then
			removeFlight(index)
		else
			flight.last = nextPos
		end
		index -= 1
	end
end

-- The throw ---------------------------------------------------------------------

local function rootOf(player: Player): BasePart?
	local character = player.Character
	local humanoid = if character then character:FindFirstChildOfClass("Humanoid") else nil
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if humanoid and humanoid.Health > 0 and root and root:IsA("BasePart") then
		return root
	end
	return nil
end

local function isFinite(value: number): boolean
	return value == value and math.abs(value) < math.huge
end

local function isIntent(payload: unknown): boolean
	if typeof(payload) ~= "table" then
		return false
	end
	local intent = payload :: { [string]: unknown }
	local direction = intent.direction
	if
		typeof(intent.foodId) ~= "string"
		or Config.Foods[intent.foodId :: any] == nil
		or typeof(direction) ~= "Vector3"
	then
		return false
	end
	local aim = direction :: Vector3
	return isFinite(aim.X) and isFinite(aim.Y) and isFinite(aim.Z) and aim.Magnitude > 0
end

-- Takes one food from the player. False if they have none.
local function useFood(player: Player, foodId: Types.FoodId, noBoost: boolean?): boolean
	if not DataService.takeFood(player, foodId) then
		return false
	end
	syncTool(player, foodId)
	StateService.markDirty(player, "foods")
	-- A food with a speed boost (the Taco, S2) speeds up whoever uses it.
	if not noBoost and Config.Speed.Boosts[foodId] then
		SpeedService.giveBoost(player, foodId)
	end
	return true
end

-- For EatService: whether the player is alive with that food in hand.
function FeedService.canUse(player: Player, foodId: Types.FoodId): boolean
	return rootOf(player) ~= nil and holdsTool(player, foodId)
end

-- Uses one up as the player's own meal (the speed boost comes with any use).
function FeedService.eat(player: Player, foodId: Types.FoodId): boolean
	return FeedService.canUse(player, foodId) and useFood(player, foodId, true)
end

-- Feeds one of the player's base creatures by hand (the card's Feed button):
-- the food they picked, or the best they hold.
function FeedService.feedByHand(player: Player, uid: string, picked: string?): boolean
	local data = DataService.getData(player)
	local index = if data then Collection.find(data.creatures, uid) else nil
	local root = rootOf(player)
	local model = PlotService.getCreatureModel(player, uid)
	if data == nil or index == nil or root == nil or model == nil or PlotService.isLocked(uid) then
		return false
	end
	local record = data.creatures[index]
	local def = Config.Creatures[record.id]
	if def == nil then
		return false
	end
	local growth = Config.Growth[record.level]
	local position = creaturePosition(model, if growth then growth.scale else 1)
	if position == nil then
		return false
	end
	if (position - root.Position).Magnitude > CARD.FeedRange then
		Net.fire(player, "Toast", { text = CARD.TooFarText })
		return false
	end
	local function usable(id: string): boolean
		return (data.foods[id] or 0) >= 1 -- never waste food
			and refusalFor(record, def, id) == nil
	end
	local food = picked
		or FeedMath.best(data.foods, Config.Foods, def.favouriteFood, FEED.FavouriteMult, usable)
	if food == nil or not usable(food) then
		local text = if picked == nil
			then CARD.NoFoodToast
			elseif not allowed(def, picked) then FEED.LegendaryToast
			else CARD.CantFeedToast
		Net.fire(player, "Toast", { text = text })
		return false
	end
	local foodId = food :: Types.FoodId
	if not useFood(player, foodId) then
		return false
	end
	applyFeed(player, record, model, foodId, position)
	return true
end

-- The Auto Feeder pass: `feeds` free `foodId` for every creature on the base.
-- XP only: no first-serving unlock, meal, combo, quest progress or message.
function FeedService.autoFeed(player: Player, foodId: Types.FoodId, feeds: number)
	local data = DataService.getData(player)
	if data == nil or feeds <= 0 then
		return
	end
	local now = Workspace:GetServerTimeNow()
	for _, record in data.creatures do
		local model = PlotService.getCreatureModel(player, record.uid)
		local def = Config.Creatures[record.id]
		if model == nil or def == nil or PlotService.isLocked(record.uid) then
			continue
		end
		if record.level >= #Config.Growth then
			continue
		end
		local total = DataService.addCreatureXp(
			player,
			record.uid,
			feedXp(player, record, def, foodId) * feeds
		)
		if total then
			model:SetAttribute(Config.XpBar.XpAttribute, total)
			model:SetAttribute(FEED.EatAttribute, now)
			GrowthService.check(player, record, model, foodId)
		end
	end
end

-- Studio only (DebugService): enough XP for one level on every creature.
function FeedService.debugLevelAll(player: Player)
	local data = DataService.getData(player)
	for _, record in if data then data.creatures else {} do
		local model = PlotService.getCreatureModel(player, record.uid)
		local progress = GrowthMath.progress(record.xp, Config.Growth)
		if model and record.level < #Config.Growth then
			DataService.addCreatureXp(player, record.uid, progress.needed - progress.into)
			model:SetAttribute(Config.XpBar.XpAttribute, record.xp)
			GrowthService.check(player, record, model)
		end
	end
end

local function onThrow(player: Player, payload: any)
	local foodId: Types.FoodId = payload.foodId
	local root = rootOf(player)
	if root == nil or not holdsTool(player, foodId) then
		return
	end
	if (flightCount[player] or 0) >= FEED.MaxInFlight then
		return
	end
	if not useFood(player, foodId) then
		return
	end
	flightCount[player] = (flightCount[player] or 0) + 1
	local origin = root.Position + FEED.HandOffset
	table.insert(flights, {
		owner = player,
		foodId = foodId,
		origin = origin,
		velocity = (payload.direction :: Vector3).Unit * FEED.ThrowSpeed,
		age = 0,
		last = origin,
	})
end

-- Lifecycle --------------------------------------------------------------------

local function onPlayerRemoving(player: Player)
	flightCount[player] = nil
	for index = #flights, 1, -1 do
		if flights[index].owner == player then
			flights[index] = flights[#flights]
			flights[#flights] = nil
		end
	end
end

function FeedService.init()
	local function watch(player: Player)
		-- A respawn brings a new, empty Backpack; the new one exists by the next resume.
		player.CharacterAdded:Connect(function()
			task.defer(syncAllTools, player)
		end)
	end
	Players.PlayerAdded:Connect(watch)
	for _, player in Players:GetPlayers() do
		watch(player)
	end
	Players.PlayerRemoving:Connect(onPlayerRemoving)
	DataService.ProfileLoaded:Connect(syncAllTools)
	Net.on("BuyFood", {
		rate = FEED.Shop.Rate,
		burst = FEED.Shop.Burst,
		validate = isBuyIntent,
	}, onBuy)
	Net.on("ThrowFood", {
		rate = FEED.Rate,
		burst = FEED.Burst,
		validate = isIntent,
	}, onThrow)
end

-- Runs meals down while their owners play.
local function runMeals()
	local last = os.clock()
	while true do
		task.wait(FEED.Meal.TickSeconds)
		local now = os.clock()
		for _, player in Players:GetPlayers() do
			DataService.tickMeals(player, now - last, function(uid: string)
				local model = PlotService.getCreatureModel(player, uid)
				if model then
					CreatureVisuals.setMeal(model, nil)
				end
			end)
		end
		last = now
	end
end

function FeedService.start()
	task.spawn(runMeals)
	RunService.Heartbeat:Connect(function(dt: number)
		if #flights == 0 then
			accumulator = 0
			return
		end
		accumulator += dt
		while accumulator >= FEED.StepSeconds do
			accumulator -= FEED.StepSeconds
			step(FEED.StepSeconds)
		end
	end)
end

return FeedService
