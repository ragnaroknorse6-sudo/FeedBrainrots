--!strict
-- The painted creatures' effects outside a fight: happy after a meal, growing
-- into a new stage, and the Apex aura on the nearest few. Arena moves are played
-- by ArenaSceneController.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureAnimator = require(script.Parent.CreatureAnimator)
local CreatureFx = require(script.Parent.Parent.Creatures.CreatureFx)
local CreatureFxName = require(ReplicatedStorage.Shared.CreatureFxName)
local FxPlayer = require(script.Parent.Parent.Creatures.FxPlayer)

local FX = Config.CreatureFx
local STAGE = Config.StageFx
local TAG = Config.CreatureAnimations.Tag

type Watch = { connections: { RBXScriptConnection }, aura: FxPlayer.Playing? }

local CreatureFxController = {}

local watches: { [Model]: Watch } = {}
local close: { { model: Model, distance: number } } = {} -- reused

local function fed(model: Model)
	-- Not again for every bite of a quick meal.
	CreatureAnimator.perform(model, { "Eat", "Happy" }, false, function(name: string)
		if name == "Happy" then
			CreatureFx.happy(model)
		end
	end)
end

local function grown(model: Model)
	local at = model:GetAttribute(STAGE.TimeAttribute)
	if typeof(at) == "number" and Workspace:GetServerTimeNow() - at < STAGE.GlowSeconds then
		CreatureFx.newStage(model)
	end
end

local function add(instance: Instance)
	if
		not instance:IsA("Model")
		or not instance:IsDescendantOf(Workspace)
		or watches[instance]
		or CreatureFxName.of(instance) == nil
	then
		return
	end
	watches[instance] = {
		connections = {
			instance:GetAttributeChangedSignal(Config.Feed.EatAttribute):Connect(function()
				fed(instance)
			end),
			instance:GetAttributeChangedSignal(STAGE.TimeAttribute):Connect(function()
				grown(instance)
			end),
		},
		aura = nil,
	}
	grown(instance)
end

local function remove(instance: Instance)
	local watch = watches[instance :: Model]
	if watch then
		for _, connection in watch.connections do
			connection:Disconnect()
		end
		if watch.aura then
			FxPlayer.stop(watch.aura)
		end
		watches[instance :: Model] = nil
	end
end

local function nearer(a: { distance: number }, b: { distance: number }): boolean
	return a.distance < b.distance
end

local function checkAuras()
	local camera = Workspace.CurrentCamera
	if camera == nil then
		return
	end
	table.clear(close)
	for model, watch in watches do
		local distance = (model:GetPivot().Position - camera.CFrame.Position).Magnitude
		if model:GetAttribute(FX.BuiltAttribute) == FX.ApexScale and distance <= FX.AuraRange then
			table.insert(close, { model = model, distance = distance })
		elseif watch.aura then
			FxPlayer.stop(watch.aura)
			watch.aura = nil
		end
	end
	table.sort(close, nearer)
	for i, item in close do
		local watch = watches[item.model]
		if i <= FX.MaxAuras then
			if watch.aura == nil or watch.aura.stopped then
				watch.aura = CreatureFx.aura(item.model)
			end
		elseif watch.aura then
			FxPlayer.stop(watch.aura)
			watch.aura = nil
		end
	end
end

function CreatureFxController.start()
	CollectionService:GetInstanceAddedSignal(TAG):Connect(add)
	CollectionService:GetInstanceRemovedSignal(TAG):Connect(remove)
	for _, instance in CollectionService:GetTagged(TAG) do
		add(instance)
	end
	local folder = ReplicatedStorage:WaitForChild(FX.Folder)
	folder.ChildAdded:Connect(CreatureFx.preload)
	for _, effects in folder:GetChildren() do
		task.spawn(CreatureFx.preload, effects)
	end
	while true do
		checkAuras()
		task.wait(FX.AuraCheckSeconds)
	end
end

return CreatureFxController
