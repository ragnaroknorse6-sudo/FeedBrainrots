--!strict
-- Builds the closed hands in ReplicatedStorage.Fists: one union per hand and
-- shape in Config.Clench. Run in Studio's edit mode; safe to run again.

local GeometryService = game:GetService("GeometryService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local CLENCH = require(ReplicatedStorage.Shared.Config.Clench)

local function piece(shape: Enum.PartType, size: Vector3, at: CFrame): Part
	local part = Instance.new("Part")
	part.Shape = shape
	part.Size = size
	part.CFrame = at
	part.TopSurface, part.BottomSurface = Enum.SurfaceType.Smooth, Enum.SurfaceType.Smooth
	return part
end

-- A bent tube through `points`, round at every joint.
local function tube(parts: { Part }, points: { Vector3 }, radius: number)
	for index, point in points do
		table.insert(parts, piece(Enum.PartType.Ball, Vector3.one * 2 * radius, CFrame.new(point)))
		local after = points[index + 1]
		if after then
			local length = (after - point).Magnitude
			local along = CFrame.lookAt((point + after) / 2, after)
				* CFrame.Angles(0, math.pi / 2, 0)
			table.insert(
				parts,
				piece(Enum.PartType.Cylinder, Vector3.new(length, 2 * radius, 2 * radius), along)
			)
		end
	end
end

local function build(column: Vector3, mirror: number): PartOperation
	local parts: { Part } = {}
	local halfX, halfZ = column.X / 2, column.Z / 2
	local r = CLENCH.FingerRadius
	local function at(x: number, y: number, z: number): Vector3
		return Vector3.new(x * mirror, y, z)
	end

	for _, y in CLENCH.FingerHeights do
		tube(parts, {
			at(-halfX - r, y, halfZ + r),
			at(-halfX - r, y, -halfZ - r),
			at(halfX + r, y, -halfZ - r),
			at(halfX + r, y, CLENCH.TipBack),
		}, r)
	end

	-- Palm: a slab behind the column with round sides.
	local depth, height = CLENCH.PalmDepth, CLENCH.PalmHeight
	local palmZ = halfZ + depth / 2
	table.insert(
		parts,
		piece(
			Enum.PartType.Block,
			Vector3.new(2 * halfX + 2 * r, height, depth),
			CFrame.new(0, 0, palmZ)
		)
	)
	for _, side in { -1, 1 } do
		local edge = at(side * (halfX + r), 0, palmZ)
		tube(parts, {
			edge + Vector3.yAxis * (height - depth) / 2,
			edge - Vector3.yAxis * (height - depth) / 2,
		}, depth / 2)
	end

	-- Thumb: round the back, then over the fingertips.
	local t = CLENCH.ThumbRadius
	local y = CLENCH.ThumbHeight
	tube(parts, {
		at(halfX + r, y - 0.05, palmZ),
		at(halfX + 2 * r + t * 0.6, y + 0.02, halfZ * 0.4),
		at(halfX + 2 * r + t * 0.4, y - 0.03, -halfZ - r * 0.6),
	}, t)

	-- Wrist.
	table.insert(
		parts,
		piece(
			Enum.PartType.Ball,
			Vector3.one * 2 * CLENCH.WristRadius,
			CFrame.new(0, 0, CLENCH.WristBack)
		)
	)

	local first = table.remove(parts, 1) :: Part
	local made = GeometryService:UnionAsync(first, parts, {
		CollisionFidelity = Enum.CollisionFidelity.Box,
		RenderFidelity = Enum.RenderFidelity.Automatic,
		SplitApart = false,
	})
	local fist = made[1] :: PartOperation
	fist.UsePartColor = true
	fist.SmoothingAngle = CLENCH.SmoothingAngle
	fist.Material = Enum.Material.SmoothPlastic
	fist.CanCollide, fist.CanTouch, fist.CanQuery = false, false, false
	fist.Massless = true
	fist.Anchored = false
	-- Where the held thing goes, for the weld.
	fist.PivotOffset = fist.CFrame:Inverse()
	return fist
end

local folder = Instance.new("Folder")
folder.Name = CLENCH.Folder
for shape, column in CLENCH.Shapes do
	for hand, mirror in { [CLENCH.Left] = 1, [CLENCH.Right] = -1 } do
		local fist = build(column, mirror)
		fist.Name = `{hand}_{shape}`
		fist.Parent = folder
	end
end
local old = ReplicatedStorage:FindFirstChild(CLENCH.Folder)
if old then
	old:Destroy()
end
folder.Parent = ReplicatedStorage
return `built {#folder:GetChildren()} fists in ReplicatedStorage.{CLENCH.Folder}`
