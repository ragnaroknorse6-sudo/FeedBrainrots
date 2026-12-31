--!strict
-- Shares a creature's effects with the clients the first time it appears, so
-- nobody downloads effects of creatures that aren't in this server.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureFxName = require(ReplicatedStorage.Shared.CreatureFxName)

local FX = Config.CreatureFx

local CreatureFxService = {}

local shared: Folder

local function share(instance: Instance)
	if not instance:IsDescendantOf(Workspace) then
		return
	end
	local name = CreatureFxName.of(instance)
	local source = ServerStorage:FindFirstChild(FX.Folder)
	local effects = if source and name then source:FindFirstChild(name) else nil
	if effects and not shared:FindFirstChild(effects.Name) then
		effects:Clone().Parent = shared
	end
end

function CreatureFxService.init()
	shared = Instance.new("Folder")
	shared.Name = FX.Folder
	shared.Parent = ReplicatedStorage
end

function CreatureFxService.start()
	local tag = Config.CreatureAnimations.Tag
	CollectionService:GetInstanceAddedSignal(tag):Connect(share)
	for _, instance in CollectionService:GetTagged(tag) do
		share(instance)
	end
end

return CreatureFxService
