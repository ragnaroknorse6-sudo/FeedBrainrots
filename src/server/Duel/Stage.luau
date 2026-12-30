--!strict
-- Shows a battle's active creatures on the arena floor, one model a side.
-- Without an arena there is nothing to show, and the battle still runs.
--
--   local stage = Stage.new(island)
--   stage:show("Blue", record) -- replaces the one standing there
--   stage:Destroy()

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local CreatureVisuals = require(ReplicatedStorage.Shared.CreatureVisuals)
local GrowthStage = require(ReplicatedStorage.Shared.Math.Stage)
local DuelIsland = require(ReplicatedStorage.Shared.Util.DuelIsland)
local Types = require(ReplicatedStorage.Shared.Types)

local SPOT = 2 -- of the three creature spots, the middle one
local MODELS = "Creatures" -- in ServerStorage
local PLACEHOLDER_SIZE = Vector3.new(3, 3, 3)

local Stage = {}
Stage.__index = Stage

type Data = {
	island: DuelIsland.Island?,
	shown: { [DuelIsland.SideId]: { uid: string, model: Model } },
}
export type Stage = typeof(setmetatable({} :: Data, Stage))

function Stage.new(island: DuelIsland.Island?): Stage
	return setmetatable({ island = island, shown = {} } :: Data, Stage)
end

-- From the middle of the model's underside to its pivot.
local function groundOffset(model: Model): CFrame
	local low, high = Vector3.one * math.huge, Vector3.one * -math.huge
	for _, part in model:GetDescendants() do
		if part:IsA("BasePart") then
			local cf, half = part.CFrame, part.Size / 2
			local reach = cf.RightVector:Abs() * half.X
				+ cf.UpVector:Abs() * half.Y
				+ cf.LookVector:Abs() * half.Z
			low, high = low:Min(cf.Position - reach), high:Max(cf.Position + reach)
		end
	end
	local ground = Vector3.new((low.X + high.X) / 2, low.Y, (low.Z + high.Z) / 2)
	return CFrame.new(ground):ToObjectSpace(model:GetPivot())
end

function Stage.show(self: Stage, side: DuelIsland.SideId, record: Types.CreatureRecord)
	local island = self.island
	local current = self.shown[side]
	if island == nil or (current and current.uid == record.uid) then
		return
	end
	if current then
		current.model:Destroy()
		self.shown[side] = nil
	end
	local folder = ServerStorage:FindFirstChild(MODELS)
	local def = Config.Creatures[record.id]
	local source, staged = CreatureVisuals.findModel(folder, record.id, record.level)
	local model: Model
	local builtAt = 1
	if source then
		model = source:Clone()
		if staged then -- made in its own colours and size
			builtAt = GrowthStage.def(record.level).modelScale
		else
			CreatureVisuals.applyColours(model, record.id)
		end
	else
		-- No model yet: a block in its rarity colour, as on the bases.
		model = Instance.new("Model")
		local body = Instance.new("Part")
		body.Size = PLACEHOLDER_SIZE
		body.Color = Config.Rarities[def.rarity].color
		body.Parent = model
		model.PrimaryPart = body
	end
	for _, part in model:GetDescendants() do
		if part:IsA("BasePart") then
			part.Anchored = true
			part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
		end
	end
	model:ScaleTo(Config.Growth[record.level].scale / builtAt * Config.Arena.Flow.CreatureScale)
	model:PivotTo(island.sides[side].creatures[SPOT].CFrame * groundOffset(model))
	model.Name = `Duel{side}`
	model.ModelStreamingMode = Enum.ModelStreamingMode.Atomic
	model.Parent = island.model
	self.shown[side] = { uid = record.uid, model = model }
end

function Stage.Destroy(self: Stage)
	for _, item in self.shown do
		item.model:Destroy()
	end
	table.clear(self.shown)
end

return Stage
