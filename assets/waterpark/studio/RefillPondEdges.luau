--!strict
-- Puts water back into the cells of the arena and hub ponds that hold both ground and water (the banks and the
-- bed), as WorldDress lays it. Only needed after something wrote that terrain with WriteVoxels, which drops it.
-- Run in Studio (Edit); safe to run again.
local CELL, AROUND, DOWN, UP = 4, 24, 80, 8
local RINGS = 2 -- cells of bank round the surface
local terrain = workspace.Terrain :: any
local count = 0
for _, entry in (game.ReplicatedStorage :: any).PondData:GetChildren() do
	if entry:GetAttribute("Open") then
		continue
	end
	local c: Vector3, r: number =
		entry:GetAttribute("Centre"), entry:GetAttribute("Radius") + AROUND
	local low = Vector3.new(c.X - r, c.Y - DOWN, c.Z - r) // CELL * CELL
	local high = (Vector3.new(c.X + r, c.Y + UP, c.Z + r) // CELL + Vector3.one) * CELL
	local region = Region3.new(low, high)
	local cells = terrain:ReadVoxelChannels(
		region,
		CELL,
		{ "SolidMaterial", "SolidOccupancy", "LiquidOccupancy" }
	)
	local solid, liquid = cells.SolidOccupancy, cells.LiquidOccupancy
	local n = (high - low) / CELL
	local function level(j: number): number
		return math.clamp((c.Y - (low.Y + (j - 0.5) * CELL)) / CELL + 0.5, 0, 1)
	end
	for _ = 1, RINGS do
		local wet = {}
		for i = 2, n.X - 1 do
			for j = 1, n.Y do
				local full = level(j)
				if full == 0 or full == 1 then
					continue -- not the layer with the surface in it
				end
				for k = 2, n.Z - 1 do
					if solid[i][j][k] > 0 and liquid[i][j][k] == 0 then
						local layer = liquid[i][j]
						if
							layer[k - 1] > 0
							or layer[k + 1] > 0
							or liquid[i - 1][j][k] > 0
							or liquid[i + 1][j][k] > 0
						then
							table.insert(wet, { i, j, k })
						end
					end
				end
			end
		end
		for _, at in wet do
			liquid[at[1]][at[2]][at[3]] = level(at[2])
			count += 1
		end
	end
	for i = 1, n.X do
		for k = 1, n.Z do
			for j = n.Y - 1, 1, -1 do
				if liquid[i][j + 1][k] > 0 and liquid[i][j][k] == 0 then
					local s = solid[i][j][k]
					if s > 0 and s < 1 then
						liquid[i][j][k] = level(j)
						count += 1
					end
				end
			end
		end
	end
	terrain:WriteVoxelChannels(
		region,
		CELL,
		{ SolidMaterial = cells.SolidMaterial, SolidOccupancy = solid, LiquidOccupancy = liquid }
	)
	task.wait()
end
return `{count} cells refilled`
