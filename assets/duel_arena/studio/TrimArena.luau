--!strict
-- Strips workspace.DuelArena to what a fight needs and widens the floor from 60 to 80 studs radius (asked for on
-- 2026-12-24). Run in Studio (Edit) after PlaceArena and before BuildArenaWater; safe to run again.
-- To undo: run PlaceArena, then BuildArenaWater.
local RADIUS, OLD_RADIUS = 80, 60
local PET = Vector3.new(38, 0, 24) -- the creatures' spots: from the middle, and between neighbours

local arena = (workspace :: any).DuelArena
local O: CFrame = arena:GetPivot()
local gone = 0
local function drop(item: Instance)
	item:Destroy()
	gone += 1
end

-- 1. Things with a model of their own
for _, item in arena.Parts:GetChildren() do
	for _, name in
		{
			"SLIDE_",
			"PADMESH_",
			"CANNON",
			"RING_",
			"BUOY_",
			"STALL_",
			"FLAG_BANNER_",
			"JET_PAD_",
			"JET_CANNON_",
		}
	do
		if item.Name:sub(1, 5 + #name) == "DUEL_" .. name then
			drop(item)
			break
		end
	end
end

-- 2. Loose pieces, by place (both sides are mirrored in x) and size of the search
type Spot = { at: Vector3, near: number }
local function clear(group: string, spots: { Spot })
	for _, part in arena[group]:GetChildren() do
		local at = O:PointToObjectSpace(part.Position)
		at = Vector3.new(math.abs(at.X), at.Y, at.Z)
		for _, spot in spots do
			if (at - spot.at).Magnitude < spot.near then
				drop(part)
				break
			end
		end
	end
end
-- the slide towers' stairs and landings
local WAYS: { Spot } = {
	{ at = Vector3.new(124, 38, 96), near = 7 },
	{ at = Vector3.new(140, 19, 66), near = 6 },
	{ at = Vector3.new(152, 19, 40), near = 6 },
	{ at = Vector3.new(144, 24, 51), near = 3 },
	{ at = Vector3.new(149, 24, 55), near = 3 },
}
clear("Structures", WAYS)
clear("Structures", { -- traffic cones
	{ at = Vector3.new(90, 10.5, -30), near = 3 },
	{ at = Vector3.new(34, 3.5, -102), near = 3 },
	{ at = Vector3.new(148, 9.5, 18), near = 3 },
})
clear("Rocks", { -- props under the slides' walkway
	{ at = Vector3.new(145, 16, 55), near = 2 },
	{ at = Vector3.new(152, 16, 55), near = 2 },
})
clear("Dressing", {
	{ at = Vector3.new(155, 10, 10), near = 7 }, -- stall
	{ at = Vector3.new(104, 41, 144), near = 7 }, -- umbrella
	{ at = Vector3.new(101, 32.5, 134), near = 3 }, -- picnic tables
	{ at = Vector3.new(115, 32.5, 140), near = 3 },
	{ at = Vector3.new(97, 10, -56), near = 2 }, -- life rings
	{ at = Vector3.new(162, 9, 6), near = 2 },
	{ at = Vector3.new(160, 13, 46), near = 2 },
	{ at = Vector3.new(29, 3, -109), near = 2 },
})
-- the strings of flags: the only pieces that come in sets of 24
local sets: { [string]: { MeshPart } } = {}
for _, part in arena.Dressing:GetChildren() do
	if part:IsA("MeshPart") then
		sets[part.MeshId] = sets[part.MeshId] or {}
		table.insert(sets[part.MeshId], part)
	end
end
for _, set in sets do
	if #set == 24 then
		for _, part in set do
			drop(part)
		end
	end
end
clear("Collision", WAYS)
for _, part in arena.Collision:GetChildren() do
	local at = O:PointToObjectSpace(part.Position)
	local x = math.abs(at.X)
	local slide = (x > 88 and x < 112 and at.Z > 30 and at.Z < 50 and part.Size.Y > 28)
	local tower = (math.abs(x - 122) < 2 and math.abs(at.Z - 63) < 2 and part.Size.Y < 2)
	if slide or tower then
		drop(part)
	end
end
for _, mark in arena.Markers:GetChildren() do
	if
		mark.Name:find("^DUEL_SLIDE_")
		or mark.Name:find("^DUEL_CANNON_")
		or mark.Name:find("^DUEL_PAD_")
	then
		drop(mark)
	end
end

-- 3. The wider floor
if not arena:GetAttribute("FloorRadius") then
	local grow = RADIUS / OLD_RADIUS
	local function widen(part: BasePart)
		local at = O:ToObjectSpace(part.CFrame)
		-- sizes are along the part's own axes, which PlaceArena keeps in line with the arena here
		part.Size = Vector3.new(part.Size.X * grow, part.Size.Y, part.Size.Z * grow)
		part.CFrame = O * CFrame.new(at.X * grow, at.Y, at.Z * grow) * at.Rotation
	end
	for _, part in arena.Parts.DUEL_BATTLE_FLOOR:GetChildren() do
		if part:IsA("BasePart") and part.Name ~= "PoolBed" then
			widen(part)
		end
	end
	for _, part in arena.Collision:GetChildren() do
		if math.abs(part.Size.X - 2 * OLD_RADIUS) < 1 and part.Size.Y < 5 then
			widen(part)
		end
	end
	arena:SetAttribute("FloorRadius", RADIUS)
end
for _, side in { "BLUE", "RED" } do
	for i = 1, 3 do
		local mark = arena.Markers[`DUEL_PET_{side}_{i}`]
		local x = if side == "BLUE" then PET.X else -PET.X
		mark.CFrame = O
			* CFrame.new(x, 0.1, (i - 2) * PET.Z)
			* O:ToObjectSpace(mark.CFrame).Rotation
	end
end
return `{gone} pieces removed, floor radius {arena:GetAttribute("FloorRadius")}`
