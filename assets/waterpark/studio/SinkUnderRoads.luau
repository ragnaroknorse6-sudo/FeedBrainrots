--!strict
-- Lowers the arenas' terrain a little under the coloured roads, so the grass never covers the tiles.
-- Run in Studio (Edit) after RestyleIslands; safe to run again. To undo: fill those top cells back to the first number in TOPS.
local CELL, UNDER = 4, 1.2 -- the top cell is the one this far under the tiles
local TOPS = { { 0.28, 0.1 }, { 0.77, 0.59 } } -- how full the arenas' top cells are, and are made
local ONLY = nil :: { [string]: boolean }? -- nil = every arena
local terrain = workspace.Terrain :: any
local count = 0
for _, arena in (workspace :: any).World:GetChildren() do
	local paths = arena:FindFirstChild("Paths")
	if not paths or (ONLY and not ONLY[arena.Name]) then
		continue
	end
	local seen: { [Vector3]: boolean } = {}
	for _, tile in paths:GetDescendants() do
		if tile:IsA("BasePart") and tile.Name == "Brick" then
			for x = -1, 1 do
				for z = -1, 1 do
					local at = tile.CFrame
						* Vector3.new(x * tile.Size.X / 2, 0, z * tile.Size.Z / 2)
					local cell = Vector3.new(at.X, tile.Position.Y - UNDER, at.Z) // CELL * CELL
					seen[cell] = true
				end
			end
		end
	end
	for cell in seen do
		local area = Region3.new(cell, cell + Vector3.one * CELL)
		-- by channel: WriteVoxels would drop the water from cells that also hold ground
		local cells = terrain:ReadVoxelChannels(
			area,
			CELL,
			{ "SolidMaterial", "SolidOccupancy", "LiquidOccupancy" }
		)
		local mats, full = cells.SolidMaterial, cells.SolidOccupancy
		local low
		for _, top in TOPS do
			if math.abs(full[1][1][1] - top[1]) < 0.05 then
				low = top[2]
			end
		end
		if low and mats[1][1][1].Name:find("Grass") then
			full[1][1][1] = low
			terrain:WriteVoxelChannels(
				area,
				CELL,
				{
					SolidMaterial = mats,
					SolidOccupancy = full,
					LiquidOccupancy = cells.LiquidOccupancy,
				}
			)
			count += 1
			if count % 1000 == 0 then
				task.wait()
			end
		end
	end
end
return `{count} cells under roads lowered`
