--!strict
-- Sky Bow arrows in flight (step C3). Each is moved in fixed steps from the
-- shot's own time; every step's segment is tested against the bubbles as they
-- were then, so the first arrow (or bullet) to reach a bubble pops it.
--
-- Players nearby get ArrowShot when one is loosed; ShotResult follows for
-- every bubble it pops and once when it ends.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")
local Workspace = game:GetService("Workspace")

local ArrowPath = require(ReplicatedStorage.Shared.Math.ArrowPath)
local Config = require(ReplicatedStorage.Shared.Config)
local Inventory = require(ReplicatedStorage.Shared.Math.Inventory)
local Net = require(ReplicatedStorage.Shared.Net)
local Types = require(ReplicatedStorage.Shared.Types)
local BubbleService = require(ServerScriptService.Server.Services.BubbleService)
local DataService = require(ServerScriptService.Server.Services.DataService)

local BOW = Config.Weapons.Bow
local PIERCE = Config.Upgrades.BowPierce

type Arrow = {
	owner: Player,
	time: number, -- the shot's time, echoed to clients
	start: number, -- simulation start, server clock
	origin: Vector3,
	velocity: Vector3,
	position: Vector3,
	elapsed: number,
	travelled: number,
	pierce: number, -- bubbles it can still pop
}

local Arrows = {}

local flying: { Arrow } = {}

local function nearby(origin: Vector3, owner: Player, send: (Player) -> ())
	for _, player in Players:GetPlayers() do
		local character = player.Character
		local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
		if player == owner then
			send(player)
		elseif root and root:IsA("BasePart") then
			if (root.Position - origin).Magnitude <= BOW.ResultRadius then
				send(player)
			end
		end
	end
end

local function report(arrow: Arrow, hitPoint: Vector3, bubbleId: number?, done: boolean)
	local result: Types.ShotResultPayload = {
		shooterId = arrow.owner.UserId,
		weapon = "SkyBow",
		time = arrow.time,
		origin = arrow.origin,
		hitPoint = hitPoint,
		bubbleId = bubbleId,
		done = done,
	}
	nearby(arrow.origin, arrow.owner, function(player: Player)
		Net.fire(player, "ShotResult", result)
	end)
end

function Arrows.fire(
	owner: Player,
	origin: Vector3,
	direction: Vector3,
	time: number,
	power: number
)
	local now = Workspace:GetServerTimeNow()
	local speed = ArrowPath.speed(power, BOW.MinDraw, BOW.MinSpeed, BOW.MaxSpeed)
	local arrow: Arrow = {
		owner = owner,
		time = time,
		start = math.clamp(time, now - Config.Weapons.MaxShotAge, now),
		origin = origin,
		velocity = direction * speed,
		position = origin,
		elapsed = 0,
		travelled = 0,
		pierce = PIERCE.pierces[Inventory.trackTier(
			PIERCE.itemPrefix,
			#PIERCE.pierces,
			function(id: string): boolean
				return DataService.owns(owner, id)
			end
		)],
	}
	table.insert(flying, arrow)

	local shot: Types.ArrowShotPayload = {
		shooterId = owner.UserId,
		time = time,
		origin = origin,
		velocity = arrow.velocity,
	}
	nearby(origin, owner, function(player: Player)
		if player ~= owner then
			Net.fire(player, "ArrowShot", shot)
		end
	end)
end

-- Moves one arrow a step. True once it has ended.
local function advance(arrow: Arrow): boolean
	local from = arrow.position
	arrow.elapsed += BOW.Step
	local to = ArrowPath.position(arrow.origin, arrow.velocity, BOW.Gravity, arrow.elapsed)
	local segment = to - from
	local length = segment.Magnitude
	if length < 1e-6 then
		return arrow.elapsed >= BOW.MaxFlight
	end
	local direction = segment / length
	length = math.min(length, BOW.Range - arrow.travelled)

	-- A popped bubble leaves the list, so asking again finds the next one.
	while arrow.pierce > 0 do
		local bubbleId, distance = BubbleService.raycast(
			from,
			direction,
			length,
			arrow.start + arrow.elapsed,
			BOW.Forgiveness,
			BOW.HitPadding
		)
		local pop = if bubbleId then BubbleService.pop(arrow.owner, bubbleId) else nil
		if pop == nil then
			break
		end
		arrow.pierce -= 1
		report(arrow, from + direction * (distance :: number), bubbleId, arrow.pierce == 0)
		if RunService:IsStudio() and Config.Weapons.LogShotsInStudio then
			local mutation = pop.mutation or "none"
			print(
				`[Arrows] {arrow.owner.Name} popped: {pop.rarity} {pop.creatureId}, mutation {mutation}`
			)
		end
	end
	if arrow.pierce == 0 then
		return true
	end

	arrow.position = from + direction * length
	arrow.travelled += length
	if arrow.travelled >= BOW.Range or arrow.elapsed >= BOW.MaxFlight then
		report(arrow, arrow.position, nil, true)
		return true
	end
	return false
end

function Arrows.step()
	if #flying == 0 then
		return
	end
	local now = Workspace:GetServerTimeNow()
	local index = 1
	while index <= #flying do
		local arrow = flying[index]
		local done = arrow.owner.Parent == nil
		while not done and arrow.elapsed + BOW.Step <= now - arrow.start do
			done = advance(arrow)
		end
		if done then
			flying[index] = flying[#flying]
			flying[#flying] = nil
		else
			index += 1
		end
	end
end

return Arrows
