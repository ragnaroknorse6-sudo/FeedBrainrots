--!strict
-- The travelling merchant (Config.Merchant). Puts him on the map for each
-- visit and sells his offers: the server checks the visit, the distance, that
-- the player has not bought the offer yet, and the price.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Merchant = require(ReplicatedStorage.Shared.Math.Merchant)
local MerchantConfig = require(ReplicatedStorage.Shared.Config.Merchant)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local FeedService = require(ServerScriptService.Server.Services.FeedService)

local MERCHANT = Config.Merchant
local TICK_SECONDS = 1

local MerchantService = {}

local stand: BasePart? = nil
local current: number? = nil
local leavesAt = 0
local forcedUntil = 0 -- a debug visit

local function toast(player: Player, text: string)
	Net.fire(player, "Toast", { text = text })
end

-- Stands his model on the ground at the part's feet, inside the part, which
-- stays as the unseen prompt holder. False with no model.
local function addModel(part: BasePart, ground: Vector3): boolean
	local source = ServerStorage:FindFirstChild(MERCHANT.ModelAsset)
	if source == nil or not source:IsA("Model") then
		return false
	end
	local model = source:Clone()
	for _, child in model:GetDescendants() do
		if child:IsA("BasePart") then
			child.Anchored = true
		end
	end
	local box, size = model:GetBoundingBox()
	local bottom = box.Position - Vector3.yAxis * size.Y / 2
	model:PivotTo(model:GetPivot() + (ground - bottom))
	model.Parent = part
	return true
end

-- A stand-in block until he has a model (docs/ASSETS_NEEDED.md).
local function build(spot: MerchantConfig.Spot): BasePart
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local characters: { Instance } = {}
	for _, player in Players:GetPlayers() do
		if player.Character then
			table.insert(characters, player.Character)
		end
	end
	params.FilterDescendantsInstances = characters
	local hit = Workspace:Raycast(spot.position, Vector3.yAxis * -MERCHANT.DropSearch, params)
	if hit == nil then
		warn(`[MerchantService] no ground under {spot.name}`)
	end
	local ground = if hit then hit.Position else spot.position

	local part = Instance.new("Part")
	part.Name = MERCHANT.ModelName
	part.Size = MERCHANT.Size
	part.Color = MERCHANT.Color
	part.Material = Enum.Material.SmoothPlastic
	part.Anchored = true
	part.Position = ground + Vector3.yAxis * MERCHANT.Size.Y / 2

	if addModel(part, ground) then
		part.Transparency = 1
		part.CanCollide = false
	end

	local prompt = Instance.new("ProximityPrompt")
	prompt.Name = MERCHANT.PromptName
	prompt.ActionText = MERCHANT.ActionText
	prompt.ObjectText = MERCHANT.SignText
	prompt.MaxActivationDistance = MERCHANT.PromptDistance
	prompt.RequiresLineOfSight = false
	prompt.Parent = part

	local sign = Instance.new("BillboardGui")
	sign.Name = "Sign"
	sign.Size = UDim2.fromOffset(180, 36)
	sign.StudsOffsetWorldSpace = Vector3.yAxis * MERCHANT.SignOffset
	sign.MaxDistance = MERCHANT.SignDistance
	sign.AlwaysOnTop = true
	local label = Instance.new("TextLabel")
	label.Size = UDim2.fromScale(1, 1)
	label.BackgroundTransparency = 1
	label.Font = Config.Hud.TitleFont
	label.TextScaled = true
	label.TextColor3 = Config.Hud.Colors.Butter
	label.TextStrokeTransparency = 0
	label.Text = MERCHANT.SignText
	label.Parent = sign
	sign.Parent = part
	part.Parent = Workspace
	return part
end

local function leave()
	if stand then
		stand:Destroy()
		stand = nil
	end
	current = nil
	ReplicatedStorage:SetAttribute(MERCHANT.VisitAttribute, nil)
	ReplicatedStorage:SetAttribute(MERCHANT.LeavesAttribute, nil)
end

local function arrive(visit: number, untilTime: number)
	leave()
	local spot = Merchant.spot(visit)
	current = visit
	leavesAt = untilTime
	stand = build(spot)
	ReplicatedStorage:SetAttribute(MERCHANT.LeavesAttribute, untilTime)
	ReplicatedStorage:SetAttribute(MERCHANT.VisitAttribute, visit)
	Net.fireAll("Toast", { text = string.format(MERCHANT.ArriveText, spot.name) })
end

local function tick()
	local now = Workspace:GetServerTimeNow()
	if now < forcedUntil then
		return
	end
	local visit, untilTime = Merchant.visit(now)
	if visit == current then
		return
	end
	if visit then
		arrive(visit, untilTime)
	else
		leave()
		Net.fireAll("Toast", { text = MERCHANT.LeaveText })
	end
end

local function isNear(player: Player): boolean
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	return stand ~= nil
		and root ~= nil
		and root:IsA("BasePart")
		and (root.Position - stand.Position).Magnitude <= MERCHANT.UseRadius
end

-- Why the player can't take the offer, or nil. Asked before paying.
local function blocked(player: Player, data: Types.PlayerData, offer: MerchantConfig.Offer): string?
	if offer.foodId then
		local held = FeedService.getHeld(player, offer.foodId)
		return if held + (offer.count or 1) > Config.Feed.MaxHeld then MERCHANT.FullText else nil
	end
	local boostUntil = if offer.boost then data.boosts[offer.boost] or 0 else 0
	return if boostUntil >= os.time() + (offer.seconds or 0) then MERCHANT.BoostText else nil
end

local function buy(player: Player, visit: number, slot: number)
	local data = DataService.getData(player)
	if data == nil or visit ~= current or not isNear(player) then
		return
	end
	if Workspace:GetServerTimeNow() >= leavesAt then
		return
	end
	local offer = Merchant.offers(visit)[slot]
	local boughtKey = MERCHANT.BoughtPrefix .. slot
	if offer == nil or player:GetAttribute(boughtKey) == visit then
		return
	end
	local reason = blocked(player, data, offer)
	if reason then
		toast(player, reason)
		return
	end
	local paid = if offer.currency == "Gems"
		then DataService.trySpendGems(player, offer.price, "Merchant")
		else DataService.trySpend(player, offer.price, "Merchant")
	if not paid then
		toast(player, MERCHANT.PoorText[offer.currency])
		return
	end
	player:SetAttribute(boughtKey, visit)
	if offer.foodId then
		FeedService.giveFood(player, offer.foodId, offer.count or 1)
	elseif offer.boost then
		DataService.addBoost(player, offer.boost, offer.seconds or 0)
	end
	toast(player, string.format(MERCHANT.BoughtText, offer.name))
end

-- Studio: a visit right now, at the spot and with the offers of `visit`.
function MerchantService.debugVisit(visit: number)
	forcedUntil = Workspace:GetServerTimeNow() + MERCHANT.Stay
	arrive(visit, forcedUntil)
end

function MerchantService.init()
	Net.on("BuyMerchant", {
		rate = MERCHANT.Rate,
		burst = MERCHANT.Burst,
		validate = function(payload: unknown): boolean
			if typeof(payload) ~= "table" then
				return false
			end
			local p = payload :: { [any]: any }
			return typeof(p.visit) == "number"
				and typeof(p.slot) == "number"
				and p.slot % 1 == 0
				and p.slot >= 1
				and p.slot <= MERCHANT.OfferCount
		end,
	}, function(player: Player, payload: { visit: number, slot: number })
		buy(player, payload.visit, payload.slot)
	end)
end

function MerchantService.start()
	while true do
		tick()
		task.wait(TICK_SECONDS)
	end
end

return MerchantService
