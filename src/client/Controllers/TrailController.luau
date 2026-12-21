--!strict
-- Movement trails (step E3). Each player's equipped trail is the replicated
-- player attribute "Trail"; this builds a static Trail on every character from
-- Config.Cosmetics, so everyone sees everyone's trail. One Trail per
-- character, rebuilt only when the attribute or the character changes.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local Trove = require(ReplicatedStorage.Shared.Util.Trove)

local COSMETICS = Config.Cosmetics
local ATTRIBUTE = "Trail"
local TRAIL_NAME = "EquippedTrail"
local ATTACH_Y = 0.8 -- studs above and below the root, the ribbon's height

local TrailController = {}

local troves: { [Player]: Trove.Trove } = {}

-- Builds the player's trail on their current character, replacing the old
-- one. Everything sits under the root, so it all goes when the character does.
local function apply(player: Player)
	local character = player.Character
	local root = if character then character:FindFirstChild("HumanoidRootPart") else nil
	if character == nil or root == nil or not root:IsA("BasePart") then
		return
	end
	for _, child in root:GetChildren() do
		if child.Name == TRAIL_NAME then
			child:Destroy()
		end
	end
	local id = player:GetAttribute(ATTRIBUTE)
	local def = if typeof(id) == "string" then COSMETICS.Trails[id] else nil
	if def == nil then
		return
	end

	local top = Instance.new("Attachment")
	top.Name = TRAIL_NAME
	top.Position = Vector3.new(0, ATTACH_Y, 0)
	top.Parent = root
	local bottom = Instance.new("Attachment")
	bottom.Name = TRAIL_NAME
	bottom.Position = Vector3.new(0, -ATTACH_Y, 0)
	bottom.Parent = root
	local trail = Instance.new("Trail")
	trail.Name = TRAIL_NAME
	trail.Attachment0 = top
	trail.Attachment1 = bottom
	trail.Color = ColorSequence.new(def.from, def.to)
	trail.Transparency = NumberSequence.new(def.transparency, 1)
	trail.Lifetime = def.lifetime
	trail.WidthScale = NumberSequence.new(def.width)
	trail.LightEmission = 0.4
	trail.FaceCamera = true
	trail.Parent = root
end

local function watch(player: Player)
	local trove = Trove.new()
	troves[player] = trove
	trove:Connect(player:GetAttributeChangedSignal(ATTRIBUTE), function()
		apply(player)
	end)
	trove:Connect(player.CharacterAdded, function()
		task.defer(apply, player)
	end)
	task.defer(apply, player)
end

local function unwatch(player: Player)
	local trove = troves[player]
	troves[player] = nil
	if trove then
		trove:Destroy()
	end
end

function TrailController.start()
	Players.PlayerAdded:Connect(watch)
	Players.PlayerRemoving:Connect(unwatch)
	for _, player in Players:GetPlayers() do
		watch(player)
	end
end

return TrailController
