--!strict
-- The two steering handles in a dropping character's hands, each with a control
-- line up to the back of the canopy. Cosmetic: every client makes its own.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

local CHUTE = Config.Drop.Chute
local TOGGLE = Config.Drop.Toggle

type Piece = { part: Part, offset: CFrame }

type Handle = {
	side: number,
	pieces: { Piece },
	line: Attachment, -- the canopy end of the control line
	bone: Bone,
}

export type Toggles = {
	-- `grip` returns where a hand holds; `facing` is the torso's rotation.
	update: (self: Toggles, visible: boolean, grip: (number) -> CFrame, facing: CFrame) -> (),
	destroy: (self: Toggles) -> (),
}

local Toggles = {}

local function piece(
	folder: Instance,
	size: Vector3,
	color: Color3,
	material: Enum.Material,
	shape: Enum.PartType?
): Part
	local part = Instance.new("Part")
	part.Shape = shape or Enum.PartType.Block
	part.Size = size
	part.Color = color
	part.Material = material
	part.Anchored = true
	part.CanCollide, part.CanTouch, part.CanQuery = false, false, false
	part.CastShadow = false
	part.Parent = folder
	return part
end

-- A padded grip through the fist, a webbing loop above it and a metal ring.
local function build(folder: Instance): { Piece }
	local pieces: { Piece } = {}
	local function add(part: Part, offset: CFrame)
		table.insert(pieces, { part = part, offset = offset })
	end
	local length, thick = TOGGLE.GripLength, TOGGLE.GripThickness
	local cylinder = Enum.PartType.Cylinder
	add(
		piece(
			folder,
			Vector3.new(length, thick, thick),
			TOGGLE.GripColor,
			Enum.Material.Fabric,
			cylinder
		),
		CFrame.new()
	)
	for _, tip in { -1, 1 } do
		local cap = Vector3.new(TOGGLE.CapLength, thick * 1.35, thick * 1.35)
		add(
			piece(folder, cap, TOGGLE.MetalColor, Enum.Material.Metal, cylinder),
			CFrame.new(tip * length / 2, 0, 0)
		)
		local low = Vector3.new(tip * length / 2, 0, 0)
		local high = Vector3.new(0, TOGGLE.LoopHeight, 0)
		local web = Vector3.new(TOGGLE.WebWidth, TOGGLE.WebWidth, (high - low).Magnitude)
		add(
			piece(folder, web, TOGGLE.WebColor, Enum.Material.Fabric),
			CFrame.lookAt((low + high) / 2, high)
		)
	end
	local ring = Vector3.one * TOGGLE.RingSize
	add(
		piece(folder, ring, TOGGLE.MetalColor, Enum.Material.Metal, Enum.PartType.Ball),
		CFrame.new(0, TOGGLE.LoopHeight, 0)
	)
	return pieces
end

-- The rim bone at the back of the canopy on `side`.
local function rearBone(root: BasePart, hub: Instance, side: number): Bone?
	local best: Bone? = nil
	local score = -math.huge
	for _, bone in hub:GetChildren() do
		if bone:IsA("Bone") and bone.Name:sub(1, 3) == "Rim" then
			local at = root.CFrame:PointToObjectSpace(bone.WorldPosition)
			local value = at.X * side + at.Z
			if value > score then
				best, score = bone, value
			end
		end
	end
	return best
end

-- Returns nil until the parachute's bones have arrived on this client.
function Toggles.new(model: Model, parent: Instance): Toggles?
	local root = model:FindFirstChild(CHUTE.ReferencePart)
	local hub = root and root:FindFirstChild("Root")
	if root == nil or not root:IsA("BasePart") or hub == nil then
		return nil
	end
	local folder = Instance.new("Folder")
	folder.Name = "Toggles"

	local handles: { Handle } = {}
	for _, side in { -1, 1 } do
		local bone = rearBone(root, hub, side)
		if bone == nil then
			folder:Destroy()
			return nil
		end
		local pieces = build(folder)
		local ring = pieces[#pieces].part
		local near = Instance.new("Attachment")
		near.Parent = ring
		local line = Instance.new("Attachment")
		line.Parent = ring
		local beam = Instance.new("Beam")
		beam.Attachment0 = near
		beam.Attachment1 = line
		beam.Width0, beam.Width1 = TOGGLE.LineWidth, TOGGLE.LineWidth
		beam.Color = ColorSequence.new(TOGGLE.LineColor)
		beam.FaceCamera = true
		beam.LightInfluence = 1
		beam.Segments = 1
		beam.Parent = ring
		table.insert(handles, { side = side, pieces = pieces, line = line, bone = bone })
	end
	folder.Parent = parent

	local shown = true
	return {
		update = function(
			_self: Toggles,
			visible: boolean,
			grip: (number) -> CFrame,
			facing: CFrame
		)
			if visible ~= shown then
				shown = visible
				folder.Parent = if visible then parent else nil
			end
			if not visible then
				return
			end
			for _, handle in handles do
				local at = facing + grip(handle.side).Position
				for _, item in handle.pieces do
					item.part.CFrame = at * item.offset
				end
				handle.line.WorldPosition = handle.bone.TransformedWorldCFrame.Position
			end
		end,
		destroy = function(_self: Toggles)
			folder:Destroy()
		end,
	}
end

return Toggles
