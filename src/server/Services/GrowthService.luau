--!strict
-- Growth (step 2.7b). Feeding adds XP to a creature's saved record
-- (FeedService); this turns that total into a level. On a level-up the server
-- saves the new level (income reads it), tweens the model to the new size with
-- Model:ScaleTo, and tells the owner (an Fx the client draws). Only the
-- server decides XP and levels; no remote can set either.
--
-- Clients walk creatures from their roam attributes, so while a model grows
-- its saved ground offset is scaled with it to keep the feet on the floor.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ServerScriptService = game:GetService("ServerScriptService")
local TweenService = game:GetService("TweenService")

local Config = require(ReplicatedStorage.Shared.Config)
local GrowthMath = require(ReplicatedStorage.Shared.Math.Growth)
local Net = require(ReplicatedStorage.Shared.Net)
local Signal = require(ReplicatedStorage.Shared.Util.Signal)
local Types = require(ReplicatedStorage.Shared.Types)
local DataService = require(ServerScriptService.Server.Services.DataService)
local StateService = require(ServerScriptService.Server.Services.StateService)

local LEVELS = Config.Growth
local FX = Config.LevelUp
local ROAM = Config.Plot.Roam
local EASING_STYLE: Enum.EasingStyle = (Enum.EasingStyle :: any)[FX.EasingStyle]
local EASING_DIRECTION: Enum.EasingDirection = (Enum.EasingDirection :: any)[FX.EasingDirection]

type Grow = {
	model: Model,
	fromScale: number,
	toScale: number,
	fromOffset: CFrame, -- the ground offset at fromScale
	age: number,
}

local GrowthService = {}

-- Fires (owner, record, oldLevel, newLevel) after a level-up is saved.
GrowthService.LeveledUp =
	Signal.new() :: Signal.Signal<Player, Types.CreatureRecord, number, number>

local growing: { Grow } = {}
local accumulator = 0

-- Mutation roll hook. Step 2.11a rolls a mutation here on every level-up.
-- Left empty on purpose: this step must not change what a creature is.
local function rollMutation(_owner: Player, _record: Types.CreatureRecord, _model: Model) end

-- Size tween ------------------------------------------------------------------

local function startGrow(model: Model, toScale: number)
	local offset = model:GetAttribute(ROAM.OffsetAttribute)
	for _, grow in growing do
		if grow.model == model then
			-- Another level before the last tween finished: carry on from here.
			grow.fromScale = model:GetScale()
			grow.fromOffset = if typeof(offset) == "CFrame" then offset else grow.fromOffset
			grow.toScale = toScale
			grow.age = 0
			return
		end
	end
	table.insert(growing, {
		model = model,
		fromScale = model:GetScale(),
		toScale = toScale,
		fromOffset = if typeof(offset) == "CFrame" then offset else CFrame.identity,
		age = 0,
	})
end

local function apply(grow: Grow, alpha: number)
	local scale = grow.fromScale + (grow.toScale - grow.fromScale) * alpha
	grow.model:ScaleTo(scale)
	local ratio = scale / grow.fromScale
	grow.model:SetAttribute(
		ROAM.OffsetAttribute,
		CFrame.new(grow.fromOffset.Position * ratio) * grow.fromOffset.Rotation
	)
end

local function step(dt: number)
	for index = #growing, 1, -1 do
		local grow = growing[index]
		grow.age += dt
		if grow.model.Parent == nil then
			growing[index] = growing[#growing]
			growing[#growing] = nil
			continue
		end
		local time = math.min(grow.age / FX.TweenSeconds, 1)
		apply(grow, TweenService:GetValue(time, EASING_STYLE, EASING_DIRECTION))
		if time >= 1 then
			apply(grow, 1) -- the Back easing ends exactly on 1; land the final size anyway
			growing[index] = growing[#growing]
			growing[#growing] = nil
		end
	end
end

-- Levelling --------------------------------------------------------------------

-- Call after adding XP to `record`. Raises its level if the XP total has
-- passed a threshold (several levels at once are fine). `model` is its model.
function GrowthService.check(owner: Player, record: Types.CreatureRecord, model: Model)
	local oldLevel = record.level
	local newLevel = GrowthMath.levelFor(record.xp, LEVELS)
	if newLevel <= oldLevel or not DataService.setCreatureLevel(owner, record.uid, newLevel) then
		return
	end
	model:SetAttribute(FX.Attribute, newLevel)
	StateService.markDirty(owner, "creatures")
	startGrow(model, LEVELS[newLevel].scale)
	rollMutation(owner, record, model)
	Net.fire(owner, "Fx", {
		kind = FX.FxKind,
		uid = record.uid,
		level = newLevel,
		max = newLevel >= #LEVELS,
	})
	GrowthService.LeveledUp:Fire(owner, record, oldLevel, newLevel)
end

function GrowthService.start()
	RunService.Heartbeat:Connect(function(dt: number)
		if #growing == 0 then
			accumulator = 0
			return
		end
		accumulator += dt
		if accumulator >= FX.TweenStepSeconds then
			step(accumulator)
			accumulator = 0
		end
	end)
end

function GrowthService.init()
	-- A creature that leaves mid-growth is dropped in step(); a leaving owner's
	-- models go with their plot.
	Players.PlayerRemoving:Connect(function(player: Player)
		for index = #growing, 1, -1 do
			if growing[index].model:GetAttribute("OwnerUserId") == player.UserId then
				growing[index] = growing[#growing]
				growing[#growing] = nil
			end
		end
	end)
end

return GrowthService
