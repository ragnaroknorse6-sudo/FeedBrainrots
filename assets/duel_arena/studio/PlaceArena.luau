--!strict
-- Puts the duel arena together in Studio from the imported kit (workspace.DuelKitImport). Edit mode only.
-- make_place_data.py joins this file and manifest.json into one module; require it and call build(origin).
-- Blender (x, y, z) arrives in Roblox as (-x, z, y).
local DATA = require(script.Data) :: any

-- 04_Textures/SCREEN_LOGO.png, uploaded 2026-12-24.
local SCREEN_IMAGE = "rbxassetid://96384014818633"
local WATER = { Water = 0.2, Fall = 0.14 }
local NEON = { Light = true }
-- One-face-thick sheets: seen from both sides.
local SHEETS = {
	"BUNTING",
	"PENNANT",
	"PODIUM_FLAG",
	"BANNER",
	"WATER",
	"SPLASH_RING",
	"UMBRELLA",
	"STALL",
	"SLIDE_",
}
local PRECISE = {
	SLIDE_OPEN_BLUE_COL = true,
	SLIDE_OPEN_RED_COL = true,
	SLIDE_TUBE_BLUE_COL = true,
	SLIDE_TUBE_RED_COL = true,
	BRIDGE_COL = true,
	MOUNTAIN_COL = true,
	UNDERSIDE_COL = true,
}
-- Small dressing that throws no shadow.
local NO_SHADOW = {
	"GRASS_TUFT",
	"FLOWERS",
	"FOAM",
	"BUNTING",
	"WATER",
	"SPLASH",
	"PAD_",
	"PATH",
	"LIFE_RING",
	"POOL",
	"BACK_POOL",
}
local GROUPS = {
	Rocks = { "ROCK_", "LOBE_CORE", "UNDERSIDE_ROCK", "MOUNTAIN", "STONE_ARCH" },
	Plants = { "GRASS_", "FLOWERS", "PINE", "BUSH", "TREE" },
	Water = { "FOAM", "WATER", "SPLASH", "POOL_WATER", "BACK_POOL" },
	Dressing = {
		"FENCE",
		"BUNTING",
		"PATH_PATCH",
		"LIFE_RING",
		"UMBRELLA",
		"STALL",
		"PICNIC",
		"LAMP_GRID",
		"LIGHT_MAST",
		"ROPE_RAIL",
		"BANNER",
		"PENNANT",
	},
}

local function starts(name: string, list: { string }): boolean
	for _, prefix in list do
		if name:sub(1, #prefix) == prefix then
			return true
		end
	end
	return false
end

local function swap(x: number, y: number, z: number): Vector3
	return Vector3.new(-x, z, y)
end

-- Blender XYZ Euler angles in degrees, in Roblox axes.
local function turn(rx: number, ry: number, rz: number): CFrame
	return CFrame.fromAxisAngle(Vector3.yAxis, math.rad(rz))
		* CFrame.fromAxisAngle(Vector3.zAxis, math.rad(ry))
		* CFrame.fromAxisAngle(-Vector3.xAxis, math.rad(rx))
end

-- Always loaded, like the game's other islands, so the arena shows from every base.
local PERSISTENT =
	{ "Rocks", "Structures", "Water", "Parts", "Dressing", "Markers", "Collision", "LaunchPads" }

-- Launch pads, one on each side lawn (Blender x, y, z), kept clear of plants.
local PADS = { { -120, -36, 7.2 }, { 120, -36, 7.2 } }
local PAD_RADIUS = 11

local function underPad(module: string, x: number, y: number): boolean
	if module ~= "FLOWERS" and module ~= "GRASS_TUFT" then
		return false
	end
	for _, at in PADS do
		if (Vector2.new(at[1], at[2]) - Vector2.new(x, y)).Magnitude < PAD_RADIUS then
			return true
		end
	end
	return false
end

local M = {}

function M.build(origin: CFrame): Model
	local kit = workspace:FindFirstChild("DuelKitImport")
		or game:GetService("ServerStorage"):FindFirstChild("DuelKitImport")
	assert(kit, "Import DUEL_KIT.glb first")
	local templates: { [string]: MeshPart } = {}
	for _, d in kit:GetDescendants() do
		if d:IsA("MeshPart") then
			local module, material = d.Name:match("^(.-)__(.+)$")
			assert(module and material, d.Name)
			local t = d:Clone()
			t:ClearAllChildren()
			t.Anchored = true
			t.CanTouch = false
			t.Material = if NEON[material] then Enum.Material.Neon else Enum.Material.SmoothPlastic
			t.Color = Color3.fromHex(DATA.palette[material] or "#FFFFFF")
			t.Transparency = WATER[material] or 0
			t.DoubleSided = starts(module, SHEETS)
			t.CastShadow = not starts(module, NO_SHADOW) and t.Transparency == 0
			local solid = module:sub(-4) == "_COL"
			t.CanCollide = solid
			t.CanQuery = solid
			if solid then
				t.Transparency = 1
				t.CastShadow = false
				t:SetAttribute("Precise", PRECISE[module])
			end
			templates[d.Name] = t
		end
	end

	local arena = Instance.new("Model")
	arena.Name = "DuelArena"
	local groups: { [string]: Model } = {}
	local function group(name: string): Model
		local g = groups[name]
		if not g then
			g = Instance.new("Model")
			g.Name = name
			groups[name] = g
		end
		return g
	end

	for i, p in DATA.placements do
		local name, module, team, v = p[1], p[2], p[3], p[4]
		if underPad(module, v[1], v[2]) then
			continue
		end
		local base = origin * CFrame.new(swap(v[1], v[2], v[3])) * turn(v[4], v[5], v[6])
		local parent: Model
		if module:sub(-4) == "_COL" then
			parent = group("Collision")
		elseif name:sub(1, 5) == "DUEL_" then
			-- Things the game will move or restyle keep a model of their own, pivoted on the module's origin.
			parent = Instance.new("Model")
			parent.Name = name
			parent.WorldPivot = base
			parent.Parent = group("Parts")
		else
			local key = "Structures"
			for g, list in GROUPS do
				if starts(module, list) then
					key = g
					break
				end
			end
			parent = group(key)
		end
		for _, partName in DATA.modules[module].names do
			local c = DATA.modules[module].centres[partName]
			local part = templates[partName]:Clone()
			part.Name = partName:match("__(.+)$") :: string
			part.Size = Vector3.new(part.Size.X * v[7], part.Size.Y * v[9], part.Size.Z * v[8])
			part.CFrame = base * CFrame.new(swap(c[1] * v[7], c[2] * v[8], c[3] * v[9]))
			if part.Name == "TEAM" then
				part.Color = Color3.fromHex(DATA.palette[team or "Blue"])
			end
			if part.Name == "ScreenLogo" then
				part.TextureID = SCREEN_IMAGE
			end
			part.Parent = parent
		end
		if i % 200 == 0 then
			task.wait()
		end
	end

	-- Invisible markers. LookVector is the way the marker faces.
	local markers = group("Markers")
	for _, m in DATA.markers do
		local v = m.at
		local part = Instance.new("Part")
		part.Name = m.name
		part.Size = Vector3.one
		part.Anchored = true
		part.CanCollide = false
		part.CanTouch = false
		part.CanQuery = false
		part.CastShadow = false
		part.Transparency = 1
		part.CFrame = origin
			* CFrame.new(swap(v[1], v[2], v[3]))
			* turn(v[4], v[5], v[6])
			* CFrame.Angles(0, math.pi, 0)
		if m.half then
			part.Size = Vector3.new(m.half[1], m.half[3], m.half[2]) * 2
		end
		for key, value in m.attributes do
			part:SetAttribute(key, value)
		end
		for i, q in m.path or {} do
			local point = Instance.new("Attachment")
			point.Name = string.format("Path%02d", i)
			point.Parent = part
			point.WorldPosition = origin * swap(q[1], q[2], q[3])
		end
		part:AddTag("DuelMarker") -- Config.Duel.Island.MarkerTag
		part.Parent = markers
	end

	-- A launch pad on each side lawn, to leave by: copies of the waterpark's.
	local park = workspace:FindFirstChild("Waterpark")
	local spring = park and park:FindFirstChild("LaunchPad")
	if spring and spring:IsA("Model") then
		for i, at in PADS do
			local pad = spring:Clone()
			pad.Name = "LaunchPad" .. i
			pad:PivotTo(origin * CFrame.new(swap(at[1], at[2], at[3])))
			pad.Parent = group("LaunchPads")
		end
	else
		warn("no Workspace.Waterpark.LaunchPad to copy: the arena has no way off")
	end

	arena.WorldPivot = origin
	arena:AddTag("DuelIsland") -- Config.Duel.Island.Tag
	arena.Parent = workspace
	for name, g in groups do
		if table.find(PERSISTENT, name) then
			g.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
		end
		-- Filled first, then moved in one group at a time so Studio does not freeze.
		g.Parent = arena
		task.wait()
	end
	-- Only takes effect on parts that are already in the world.
	for i, part in arena:GetDescendants() do
		if part:IsA("MeshPart") then
			part.CollisionFidelity = if not part.CanCollide
				then Enum.CollisionFidelity.Box
				elseif
					part:GetAttribute("Precise")
				then Enum.CollisionFidelity.PreciseConvexDecomposition
				else Enum.CollisionFidelity.Hull
		end
		if i % 200 == 0 then
			task.wait()
		end
	end
	arena.WorldPivot = origin
	return arena
end

return M
