--!strict
-- Rarity glow on base creatures (step 8.2c): Epic, Legendary, Mythic and a
-- colour-cycling Secret, by Config.Rarities. Lights far from the camera are off.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)

local GLOW = Config.RarityGlow
local TAG = Config.Plot.Roam.Tag

type Entry = { light: PointLight, rainbow: boolean }

local RarityGlowController = {}

local entries: { [Instance]: Entry } = {}

local function add(instance: Instance)
	local id = instance:GetAttribute("CreatureId")
	local def = if typeof(id) == "string" then Config.Creatures[id] else nil
	local rarity = if def then Config.Rarities[def.rarity] else nil
	if entries[instance] or rarity == nil or rarity.glow == "None" or not instance:IsA("Model") then
		return
	end
	local part = instance.PrimaryPart or instance:FindFirstChildWhichIsA("BasePart", true)
	if part == nil then
		return
	end
	local light = Instance.new("PointLight")
	light.Name = "RarityGlow"
	light.Color = rarity.glowColor or rarity.color
	light.Brightness = GLOW.Brightness
	light.Range = GLOW.Range
	light.Shadows = false
	light.Enabled = false
	light.Parent = part
	entries[instance] = { light = light, rainbow = rarity.glow == "Rainbow" }
end

local function remove(instance: Instance)
	local entry = entries[instance]
	entries[instance] = nil
	if entry then
		entry.light:Destroy()
	end
end

function RarityGlowController.start()
	CollectionService:GetInstanceAddedSignal(TAG):Connect(add)
	CollectionService:GetInstanceRemovedSignal(TAG):Connect(remove)
	for _, instance in CollectionService:GetTagged(TAG) do
		add(instance)
	end
	while true do
		task.wait(GLOW.RefreshSeconds)
		local camera = Workspace.CurrentCamera
		if camera == nil then
			continue
		end
		local eye = camera.CFrame.Position
		local rainbow = Color3.fromHSV((os.clock() / GLOW.RainbowSeconds) % 1, 0.7, 1)
		for instance, entry in entries do
			local position = (instance :: Model):GetPivot().Position
			entry.light.Enabled = (position - eye).Magnitude <= GLOW.MaxDistance
			if entry.rainbow then
				entry.light.Color = rainbow
			end
		end
	end
end

return RarityGlowController
