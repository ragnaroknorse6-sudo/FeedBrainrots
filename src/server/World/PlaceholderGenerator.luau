--!strict
-- Builds the placeholder Bubble Generator from plain parts (about 20 studs
-- tall), following the generator model contract in Config.Bubbles.Generator:
-- PrimaryPart Base, Attachment Nozzle (pointing up out of the Lid), and the
-- optional animated parts Dome, Lid and Gauge. BubbleService builds one only
-- for an arena that has a GeneratorSpawnPoint but no tagged generator; a real
-- model replaces it with no code change.

local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local CONTRACT = Config.Bubbles.Generator
local LOOK = Config.Bubbles.PlaceholderGenerator
local UPRIGHT = CFrame.Angles(0, 0, math.pi / 2) -- turns a cylinder's X axis to world up

local PlaceholderGenerator = {}

local function part(
	model: Model,
	name: string,
	shape: Enum.PartType,
	size: Vector3,
	cframe: CFrame,
	color: Color3
): Part
	local p = Instance.new("Part")
	p.Name = name
	p.Shape = shape
	p.Size = size
	p.CFrame = cframe
	p.Color = color
	p.Material = Enum.Material.SmoothPlastic
	p.Anchored = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Parent = model
	return p
end

-- `ground` is the point on the ground under the generator's centre.
function PlaceholderGenerator.build(parent: Instance, ground: Vector3): Model
	local model = Instance.new("Model")
	model.Name = "BubbleGenerator_Placeholder"

	local baseHeight = LOOK.BaseSize.X
	local base = part(
		model,
		CONTRACT.BaseName,
		Enum.PartType.Cylinder,
		LOOK.BaseSize,
		CFrame.new(ground + Vector3.new(0, baseHeight / 2, 0)) * UPRIGHT,
		LOOK.BaseColor
	)

	local bodyHeight = LOOK.BodySize.X
	local bodyCenterY = baseHeight + bodyHeight / 2
	part(
		model,
		"Body",
		Enum.PartType.Cylinder,
		LOOK.BodySize,
		CFrame.new(ground + Vector3.new(0, bodyCenterY, 0)) * UPRIGHT,
		LOOK.BodyColor
	)

	local domeCenterY = baseHeight + bodyHeight
	local dome = part(
		model,
		CONTRACT.DomeName,
		Enum.PartType.Ball,
		Vector3.one * LOOK.DomeDiameter,
		CFrame.new(ground + Vector3.new(0, domeCenterY, 0)),
		LOOK.DomeColor
	)
	dome.Transparency = LOOK.DomeTransparency
	dome.Material = Enum.Material.Glass

	local lidHeight = LOOK.LidSize.X
	local lidCenterY = domeCenterY + LOOK.DomeDiameter / 2 + lidHeight / 2 - lidHeight / 3
	local lid = part(
		model,
		CONTRACT.LidName,
		Enum.PartType.Cylinder,
		LOOK.LidSize,
		CFrame.new(ground + Vector3.new(0, lidCenterY, 0)) * UPRIGHT,
		LOOK.LidColor
	)

	-- Gauge on the front (+Z) of the body.
	local gauge = part(
		model,
		CONTRACT.GaugeName,
		Enum.PartType.Block,
		LOOK.GaugeSize,
		CFrame.new(ground + Vector3.new(0, bodyCenterY, LOOK.BodySize.Z / 2 + LOOK.GaugeSize.Z / 2)),
		LOOK.GaugeColor
	)
	gauge.Material = Enum.Material.Neon

	-- Nozzle on top of the lid. The lid's X axis is world up, so aim the
	-- attachment along the lid's +X.
	local nozzle = Instance.new("Attachment")
	nozzle.Name = CONTRACT.NozzleName
	local top = Vector3.new(lidHeight / 2, 0, 0)
	nozzle.CFrame = CFrame.lookAt(top, top + Vector3.xAxis)
	nozzle.Parent = lid

	model.PrimaryPart = base
	CollectionService:AddTag(model, CONTRACT.Tag)
	model.Parent = parent
	return model
end

return PlaceholderGenerator
