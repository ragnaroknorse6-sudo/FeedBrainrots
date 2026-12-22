--!nocheck
-- Makes the preview copy cheap to draw and to stream. Edit mode, after ApplyLook:
-- require(game.ServerStorage.Optimise:Clone())
-- Path bricks are fused, about 100 to a solid (kept in the place file, nothing is
-- uploaded). Nothing is removed from view.

assert(game.PlaceId == 0, "This is for a local copy only, not the real place")

local GeometryService = game:GetService("GeometryService")

local TUNING = {
	ChunkBricks = 110, -- at most, in one solid
	Smooth = 50, -- degrees; softens the bevels
	Mould = Vector3.new(5.2, 1.4, 5.2),
	Corner = 0.8, -- studs, how round a brick's corners are
	Bevel = 0.4, -- studs, the brick's softened top edge
	Drop = 0.3, -- how far that edge falls
	FloorTop = 1.2, -- where feet stand on the bricks, over the ground
}

-- One brick with rounded corners and a soft top edge, like the kit's. It is
-- stretched to each brick's size, as the kit's is. (Fusing the kit's own mesh looks
-- the same but does not survive saving.)
local function mould()
	local size, cut, drop = TUNING.Mould, TUNING.Bevel, TUNING.Drop
	local parts = {}
	local function solid(class, extent, at)
		local part = Instance.new(class)
		part.Size, part.CFrame = extent, at
		table.insert(parts, part)
	end
	local up, side = size.Y / 2 - drop / 2, size.X / 2 - cut / 2
	local inner = size.X - 2 * cut
	solid("Part", Vector3.new(size.X, size.Y - drop, size.Z), CFrame.new(0, -drop / 2, 0))
	solid("Part", Vector3.new(inner, drop, inner), CFrame.new(0, up, 0))
	local cutters = {}
	for quarter = 0, 3 do
		local turn = CFrame.Angles(0, quarter * math.pi / 2, 0)
		local away = turn.LookVector
		solid(
			"WedgePart",
			Vector3.new(inner, drop, cut),
			CFrame.new(away.X * side, up, away.Z * side) * turn
		)
		-- A corner wedge is highest at +X, -Z: that corner faces the middle.
		local high = turn:VectorToWorldSpace(Vector3.new(1, 0, -1))
		solid(
			"CornerWedgePart",
			Vector3.new(cut, drop, cut),
			CFrame.new(-high.X * side, up, -high.Z * side) * turn
		)
		-- Three flats round off the corner.
		local corner = -high * (size.X / 2 - TUNING.Corner)
		for _, degrees in { -30, 0, 30 } do
			local out = CFrame.Angles(0, math.rad(degrees), 0):VectorToWorldSpace(-high.Unit)
			local cutter = Instance.new("Part")
			cutter.Size = Vector3.one * 4
			cutter.CFrame = CFrame.lookAlong(corner + out * (TUNING.Corner + 2), out)
			table.insert(cutters, cutter)
		end
	end
	local body =
		GeometryService:UnionAsync(table.remove(parts, 1), parts, { SplitApart = false })[1]
	local brick = GeometryService:SubtractAsync(body, cutters, { SplitApart = false })[1]
	brick.UsePartColor = true
	return brick
end

-- Neighbouring bricks in lots of at most ChunkBricks.
local function split(bricks, out)
	local lots = math.ceil(#bricks / TUNING.ChunkBricks)
	if lots <= 1 then
		table.insert(out, bricks)
		return
	end
	local low, high = Vector3.one * math.huge, -Vector3.one * math.huge
	for _, brick in bricks do
		low, high = low:Min(brick.Position), high:Max(brick.Position)
	end
	local alongX = high.X - low.X > high.Z - low.Z
	table.sort(bricks, function(a, b)
		return if alongX then a.Position.X < b.Position.X else a.Position.Z < b.Position.Z
	end)
	local cut = math.floor(#bricks * math.floor(lots / 2) / lots)
	split(table.move(bricks, 1, cut, 1, {}), out)
	split(table.move(bricks, cut + 1, #bricks, 1, {}), out)
end

local function bake(bricks, name, parent, shape)
	local pieces = {}
	for _, brick in bricks do
		local piece = shape:Clone()
		piece.Size, piece.CFrame = brick.Size, brick.CFrame
		piece.Color, piece.Material = brick.Color, brick.Material
		table.insert(pieces, piece)
	end
	local first = table.remove(pieces, 1)
	local fine, made = pcall(function()
		return GeometryService:UnionAsync(first, pieces, {
			CollisionFidelity = Enum.CollisionFidelity.Box,
			SplitApart = false,
		})
	end)
	if not fine then
		-- Some touching shapes defeat the solver; a smaller lot gets past it, and a
		-- brick that never does stays as it is.
		local half = #bricks // 2
		if half > 0 then
			bake(table.move(bricks, 1, half, 1, {}), name .. "a", parent, shape)
			bake(table.move(bricks, half + 1, #bricks, 1, {}), name .. "b", parent, shape)
		end
		return
	end
	local union = made[1]
	union.Name = name
	union.UsePartColor = false
	union.SmoothingAngle = TUNING.Smooth
	union.Anchored = true
	union.CanCollide, union.CanTouch, union.CanQuery, union.CastShadow = false, false, false, false
	union.Parent = parent
	for _, brick in bricks do
		brick:Destroy()
	end
end

local Optimise = {}

-- Fuses up to `limit` lots; run again to carry on.
function Optimise.bakePaths(limit)
	local made, left = 0, 0
	local shape = mould()
	for _, arena in workspace.World:GetChildren() do
		local paths = arena:FindFirstChild("Paths")
		if not paths then
			continue
		end
		local bricks, lots = {}, {}
		for _, part in paths:GetDescendants() do
			if part.Name == "Brick" then
				table.insert(bricks, part)
			end
		end
		if #bricks > 0 then
			split(bricks, lots)
		end
		for i, lot in lots do
			if made < limit then
				made += 1
				bake(lot, `PathBricks_{arena.Name}_{i}_{#lot}`, paths, shape)
				task.wait()
			else
				left += 1
			end
		end
	end
	return made, left
end

-- Feet stood on the bricks themselves; now on a floor at their height.
function Optimise.floors()
	for _, arena in workspace.World:GetChildren() do
		for _, group in if arena:FindFirstChild("Paths") then arena.Paths:GetChildren() else {} do
			for _, slab in group:GetChildren() do
				if slab.Name == "Part" and slab:IsA("Part") then
					if string.sub(group.Name, 1, 4) == "Pond" then
						continue
					end
					local floor = slab:Clone()
					floor.Name = "PathFloor"
					floor.Transparency = 1
					floor.Position += Vector3.yAxis * (TUNING.FloorTop - 0.15)
					floor.Parent = group
				end
			end
		end
	end
end

-- The floating islands: full detail near, less far off, where it cannot be told apart.
function Optimise.floaters()
	-- What has loaded stays loaded, so going back over ground does not hitch.
	workspace.StreamOutBehavior = Enum.StreamOutBehavior.LowMemory
	for _, part in workspace.Scenery:GetDescendants() do
		if part:IsA("MeshPart") and not string.find(part.Name, "_Cliff%d*$") then
			part.RenderFidelity = Enum.RenderFidelity.Automatic
		end
	end
end

return Optimise
