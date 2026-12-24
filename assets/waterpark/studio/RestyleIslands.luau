--!strict
-- Gives islands the waterpark island's rock, clean turf edge and full grass. Run in Studio (Edit); safe to run
-- again. Old parts are hidden, not deleted, and keep their collision.
-- To undo: destroy each island's "WaterparkLook" model, set Transparency back to 0 on the parts with the
-- attribute "HiddenByLook", put "OldTexture" back on the pools' rocks, and turn the terrain's Grass under the arenas' top cell back into Rock.
local NAME, HIDDEN = "WaterparkLook", "HiddenByLook"
local ROCK = "rbxassetid://107049090237571"
local TURF = Color3.fromRGB(96, 158, 52)
local THIN = 0.9 -- a top cell of grass less full than this shows the rock under it
local CELL = 4
local UNDER = 1.2 -- studs: the top cell is the one this far under the ground
local DEEP = 4 -- cells of rock under it made grass: distant terrain is drawn from bigger blocks
local ONLY = nil :: { [string]: boolean }? -- nil = every island

local function hide(part: BasePart)
	part.Transparency = 1
	part:SetAttribute(HIDDEN, true)
end

local function copy(part: MeshPart, look: Instance): MeshPart
	local new = part:Clone()
	new:ClearAllChildren()
	new.Transparency = 0
	new:SetAttribute(HIDDEN, nil)
	new.CanCollide, new.CanTouch, new.CanQuery = false, false, false
	new.Parent = look
	hide(part)
	return new
end

local function restyle(island: Instance)
	local old = island:FindFirstChild(NAME)
	if old then
		old:Destroy()
	end
	local look = Instance.new("Model")
	look.Name = NAME
	for _, part in island:GetChildren() do
		if not part:IsA("MeshPart") then
			continue
		end
		local kind = part.Name:match("Island_[AB]?_?(.+)$") or ""
		if
			kind:find("^Cliff")
			or kind:find("^FloatRock%d+$")
			or kind == "Spikes"
			or kind == "Stones"
			or kind == "Soil"
		then
			copy(part, look).TextureID = ROCK
		elseif kind == "Lip" then
			local lip = copy(part, look)
			lip.Material, lip.Color = Enum.Material.Grass, TURF
		elseif kind == "Fringe" or kind == "Vines" or kind:find("^Moss") then
			hide(part)
		end
	end
	look.Parent = island
end

-- The rocks round the pools on an island
local function restyleBanks(island: Instance)
	local ground: BasePart?
	for _, part in island:GetChildren() do
		if part:IsA("BasePart") and part.Name:find("_Grass$") then
			ground = part
		end
	end
	if not ground then
		return
	end
	for _, pool in (workspace :: any).Scenery.Pools:GetChildren() do
		local off = ground.CFrame:PointToObjectSpace(pool.Ripples.Position)
		local half = ground.Size / 2
		if
			math.abs(off.X) > half.X
			or math.abs(off.Z) > half.Z
			or math.abs(off.Y) > half.Y + 20
		then
			continue
		end
		for _, rock in pool:GetDescendants() do
			if
				rock:IsA("MeshPart")
				and rock.Name:find("_FloatRock%d+$")
				and rock.TextureID ~= ROCK
			then
				rock:SetAttribute("OldTexture", rock.TextureID)
				rock.TextureID = ROCK
			end
		end
	end
end

-- The top of the rock right under a thin skin of grass becomes grass
local function thicken(top: BasePart): number
	local terrain = workspace.Terrain
	local base = (top.Position.Y - UNDER) // CELL * CELL
	local changed = 0
	local half = top.Size / 2
	for x = top.Position.X - half.X, top.Position.X + half.X, 256 do
		for z = top.Position.Z - half.Z, top.Position.Z + half.Z, 256 do
			local from = Vector3.new(x // CELL * CELL, base - CELL * DEEP, z // CELL * CELL)
			local area = Region3.new(from, from + Vector3.new(256, CELL * (DEEP + 1), 256))
			-- by channel: WriteVoxels would drop the water from cells that also hold ground
			local cells = (terrain :: any):ReadVoxelChannels(
				area,
				CELL,
				{ "SolidMaterial", "SolidOccupancy", "LiquidOccupancy" }
			)
			local mats, full = cells.SolidMaterial, cells.SolidOccupancy
			for i = 1, #mats do
				for k = 1, #mats[i][1] do
					local above = mats[i][DEEP + 1][k]
					local green = above == Enum.Material.Grass or above == Enum.Material.LeafyGrass
					if green and full[i][DEEP + 1][k] < THIN then
						for j = 1, DEEP do
							if mats[i][j][k] == Enum.Material.Rock then
								mats[i][j][k] = above
								changed += 1
							end
						end
					end
				end
			end
			(terrain :: any):WriteVoxelChannels(
				area,
				CELL,
				{
					SolidMaterial = mats,
					SolidOccupancy = full,
					LiquidOccupancy = cells.LiquidOccupancy,
				}
			)
			task.wait()
		end
	end
	return changed
end

local done, cells = 0, 0
for _, set in { (workspace :: any).World, (workspace :: any).Scenery.Islands } do
	for _, item in set:GetChildren() do
		local island = item:FindFirstChild("Island") or item
		if (ONLY == nil or ONLY[item.Name]) and island:FindFirstChild("WaterparkTrees") then
			restyle(island)
			restyleBanks(island)
			done += 1
			local top = island:FindFirstChild("Main_World_Base_Island_Grass")
			if top and top:IsA("BasePart") then
				cells += thicken(top)
			end
		end
	end
end
return `{done} islands, {cells} cells of rock made grass`
