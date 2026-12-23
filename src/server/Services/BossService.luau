--!strict
-- Boss Brainrot (steps 3.5b, 3.5c). When the BossBrainrot event starts, a
-- giant placeholder burger lands on the hub with a hunger bar of
-- HungerPerPlayer x players. FeedService reports every food that hits it (the
-- server's own flight check, never a client claim); each hit adds the food's
-- XP to the bar and to the thrower's contribution. A full bar defeats it:
-- cash and a food pack by share, and a small chance of the exclusive Boss
-- creature for the top feeders. If the event ends first the boss leaves and
-- nobody is rewarded. BossState goes to every client a few times a second
-- while anything changed.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local FeedMath = require(ReplicatedStorage.Shared.Math.Feed)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local EventService = require(ServerScriptService.Server.Services.EventService)
local FeedService = require(ServerScriptService.Server.Services.FeedService)
local PlotService = require(ServerScriptService.Server.Services.PlotService)
local QuestEvents = require(ServerScriptService.Server.Services.QuestEvents)
local RewardService = require(ServerScriptService.Server.Services.RewardService)

local BOSS = Config.Boss

type Boss = {
	model: Model,
	centre: Vector3,
	hunger: number,
	max: number,
	contribution: { [Player]: number },
	removeTarget: () -> (),
}

local BossService = {}

local boss: Boss? = nil
local dirty = false
local rng = Random.new()

-- Placement ---------------------------------------------------------------------

-- Half of a part's height in the world, whichever way it is turned (the hub's
-- disc is a cylinder on its side).
local function halfHeight(part: BasePart): number
	local frame, size = part.CFrame, part.Size
	return (
		math.abs(frame.RightVector.Y) * size.X
		+ math.abs(frame.UpVector.Y) * size.Y
		+ math.abs(frame.LookVector.Y) * size.Z
	) / 2
end

local function hubTop(): CFrame
	local node: Instance? = Workspace
	for _, name in BOSS.HubPath do
		node = if node then node:FindFirstChild(name) else nil
	end
	if node and node:IsA("BasePart") then
		local top = node.Position + Vector3.new(0, halfHeight(node), 0)
		return CFrame.new(top + BOSS.SpawnOffset)
	end
	warn(`[BossService] no hub part at {table.concat(BOSS.HubPath, ".")}; boss at the origin`)
	return CFrame.new(BOSS.SpawnOffset)
end

local function layer(model: Model, name: string, height: number, y: number, color: Color3)
	local part = Instance.new("Part")
	part.Name = name
	part.Shape = Enum.PartType.Cylinder
	part.Size = Vector3.new(height, BOSS.Size, BOSS.Size)
	part.CFrame = CFrame.new(0, y, 0) * CFrame.Angles(0, 0, math.rad(90))
	part.Color = color
	part.Material = Enum.Material.SmoothPlastic
	part.Anchored = true
	part.CanCollide = true
	part.Parent = model
end

-- ModelId 0: a stacked-burger placeholder until the 3.5a model exists.
local function buildModel(at: CFrame): Model
	local model = Instance.new("Model")
	model.Name = BOSS.ModelName
	local s = BOSS.Size
	layer(model, "BottomBun", s * 0.2, s * 0.1, BOSS.BunColor)
	layer(model, "Patty", s * 0.15, s * 0.27, BOSS.PattyColor)
	layer(model, "Lettuce", s * 0.05, s * 0.37, BOSS.LettuceColor)
	layer(model, "TopBun", s * 0.3, s * 0.55, BOSS.BunColor)
	-- Placed by its base, not by a layer: those are cylinders on their side.
	model.WorldPivot = CFrame.new()
	model:PivotTo(at)
	model.Parent = Workspace
	return model
end

-- State --------------------------------------------------------------------------

local function payload(): Types.BossStatePayload
	local current = boss
	if current == nil then
		return { active = false, hunger = 0, max = 0, top = {} }
	end
	local list = {}
	for player, amount in current.contribution do
		table.insert(list, { name = player.DisplayName, amount = amount })
	end
	table.sort(list, function(a, b)
		return a.amount > b.amount
	end)
	local top = {}
	for index = 1, math.min(BOSS.TopCount, #list) do
		top[index] = list[index]
	end
	return { active = true, hunger = current.hunger, max = current.max, top = top }
end

local function despawn()
	local current = boss
	if current == nil then
		return
	end
	boss = nil
	current.removeTarget()
	current.model:Destroy()
	Net.fireAll("BossState", payload())
end

-- Rewards (3.5c) -------------------------------------------------------------------

local function reward(current: Boss)
	local ranked = {}
	for player, amount in current.contribution do
		if player.Parent == Players then
			table.insert(ranked, { player = player, amount = amount })
		end
	end
	table.sort(ranked, function(a, b)
		return a.amount > b.amount
	end)
	for rank, entry in ranked do
		local player = entry.player
		local share = entry.amount / current.max
		local cash = math.floor(entry.amount * BOSS.CashPerHunger)
		DataService.addCash(player, cash)
		local pack = share >= BOSS.MinShare
		if pack then
			for foodId, count in BOSS.FoodPack do
				FeedService.giveFood(player, foodId :: Types.FoodId, count, true)
			end
		end
		local prize: string? = nil
		if
			rank <= BOSS.ExclusiveTop
			and rng:NextNumber() < BOSS.ExclusiveChance
			and PlotService.hasRoom(player) -- to the stash if the base is full
		then
			local def = Config.Creatures[BOSS.ExclusiveCreatureId]
			prize = RewardService.grant(player, {
				kind = "Creature",
				text = "",
				rarity = BOSS.ExclusiveRarity,
			}, if def then BOSS.ExclusiveCreatureId else nil)
		end
		local text = `Boss defeated! #{rank}: +${cash}`
		if pack then
			text ..= " and a food pack"
		end
		if prize then
			text ..= ` and {prize}!`
		end
		Net.fire(player, "Toast", { text = text })
	end
end

local function addHunger(player: Player, amount: number)
	local current = boss
	if current == nil or amount <= 0 then
		return
	end
	local added = math.min(amount, current.max - current.hunger)
	current.hunger += added
	current.contribution[player] = (current.contribution[player] or 0) + added
	dirty = true
	if current.hunger >= current.max then
		reward(current)
		despawn()
		EventService.stop() -- the event is over once the boss is full
	end
end

-- Spawning (3.5b) ------------------------------------------------------------------

local function spawn()
	despawn()
	local at = hubTop()
	local model = buildModel(at)
	local centre = at.Position + Vector3.new(0, BOSS.Size * 0.35, 0)
	local players = math.max(1, #Players:GetPlayers())
	local made: Boss = {
		model = model,
		centre = centre,
		hunger = 0,
		max = BOSS.HungerPerPlayer * players,
		contribution = {},
		removeTarget = function() end,
	}
	made.removeTarget = FeedService.addTarget({
		hits = function(from: Vector3, to: Vector3): boolean
			return FeedMath.segmentHits(from, to, centre, BOSS.HitRadius)
		end,
		onHit = function(player: Player, foodId: Types.FoodId)
			local food = Config.Foods[foodId]
			if food then
				QuestEvents.report(player, "BossHit", 1)
				addHunger(player, food.xp * BOSS.XpMult)
			end
		end,
	})
	boss = made
	dirty = true
end

-- Studio debug: fills a share of the bar as `player`.
function BossService.debugFeed(player: Player)
	local current = boss
	if current then
		addHunger(player, current.max * BOSS.DebugFillShare)
	end
end

function BossService.init()
	EventService.Started:Connect(function(id: string)
		if id == BOSS.EventId then
			spawn()
		end
	end)
	EventService.Ended:Connect(function(id: string)
		if id == BOSS.EventId and boss then
			Net.fireAll("Toast", { text = "The boss got bored and left." })
			despawn()
		end
	end)
	Players.PlayerRemoving:Connect(function(player: Player)
		local current = boss
		if current and current.contribution[player] then
			current.contribution[player] = nil
			dirty = true
		end
	end)
	-- Late joiners see the bar at once.
	Players.PlayerAdded:Connect(function(player: Player)
		if boss then
			Net.fire(player, "BossState", payload())
		end
	end)
end

function BossService.start()
	while true do
		task.wait(BOSS.StateSeconds)
		if dirty and boss then
			dirty = false
			Net.fireAll("BossState", payload())
		end
	end
end

return BossService
