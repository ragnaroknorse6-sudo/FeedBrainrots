--!strict
-- Six arenas in a ring round the hub and the waterpark (2026-12-24). Run ONCE in Studio (Edit) on place
-- version 405 or a copy of it: it moves arenas 1 to 3, copies them to 4 to 6, moves the waterpark next to
-- the hub, the lairs inside the ring and the small islands out of the way, with their terrain.
-- Every move is a whole number of 4-stud terrain cells. To undo: go back to place version 405.
-- MODE "plan" only reports; "apply" does it.
local MODE = "plan"
local DONE = "SpreadArenas" -- attribute on Workspace.World once applied
local FLAT = Vector3.new(1, 0, 1)
local CENTRE = Vector3.new(0, 0, 326) -- of the ring: halfway along the hub and the waterpark
local OUT = 1.5 -- how much further out the far islands go
local GAP = 30 -- studs kept between a small island and anything else

local Config = require((game.ReplicatedStorage :: any).Shared.Config) :: any
local SCENERY = Config.Scenery
local w = workspace :: any
local world, scenery, dress = w.World, w.Scenery, w.WorldDress
local terrain = workspace.Terrain
local data = (game.ReplicatedStorage :: any).PondData
local report: { string } = {}
local function say(text: string)
	table.insert(report, text)
end
assert(not world:GetAttribute(DONE), "already applied")

type Cluster = {
	name: string,
	at: Vector3, -- its middle, on the ground
	radius: number,
	clear: number, -- radius kept free round it
	move: Vector3,
	copy: Vector3?, -- where a second one goes, from the old place
	copyName: string?,
}
local clusters: { Cluster } = {}
local byName: { [string]: Cluster } = {}
local function add(name: string, at: Vector3, radius: number, clear: number, move: Vector3): Cluster
	local c: Cluster = { name = name, at = at, radius = radius, clear = clear, move = move }
	table.insert(clusters, c)
	byName[name] = c
	return c
end
local V = Vector3.new
add("Hub", V(0, 0, 0), 250, 290, Vector3.zero)
add("Waterpark", V(0, 40, 1900), 330, 430, V(0, 0, -1248))
local function arena(id: number, at: Vector3, move: Vector3, copy: Vector3)
	local c = add(`Arena{id}`, at, 760, 830, move)
	c.copy, c.copyName = copy, `Arena{id + 3}`
end
arena(1, V(0, 35, -1200), V(0, 0, -324), V(-1604, -56, 600))
arena(2, V(-1039, -35, 600), V(-564, 0, 652), V(1040, 60, 1576))
arena(3, V(1039, 15, 600), V(564, 0, 652), V(564, 28, -1200))

-- The floating islands, by their number in Config.Scenery.Floaters
local LAIR = { [1] = V(508, 0, 300), [2] = V(540, 0, -200), [3] = V(-508, 0, 300) }
local small: { Cluster } = {}
for _, model in scenery.Islands:GetChildren() do
	local kind, id = string.match(model.Name, "^Island(%a)(%d+)$")
	local n = tonumber(id) :: number
	local entry = SCENERY.Floaters[n]
	local yaw = math.rad(entry.bearing)
	local at = V(-math.sin(yaw) * entry.distance, entry.height, -math.cos(yaw) * entry.distance)
	local _, size = model:GetBoundingBox()
	local layout = SCENERY.Layout[SCENERY.FloaterIslands[kind :: string]]
	local radius = layout.GrassWidth / 2 * 1.08 * entry.scale
	local c = add(`Island{n}`, at, radius, math.max(size.X, size.Z, radius * 2) / 2, LAIR[n] or Vector3.zero)
	if LAIR[n] == nil then
		table.insert(small, c)
	end
end
table.sort(small, function(a, b)
	return a.clear > b.clear
end)

local function cell(v: number): number
	return math.round(v / 4) * 4
end
do -- places for the small islands
	local taken: { { at: Vector3, clear: number } } = {}
	for _, c in clusters do
		if not table.find(small, c) then
			table.insert(taken, { at = (c.at + c.move) * FLAT, clear = c.clear })
			if c.copy then
				table.insert(taken, { at = (c.at + c.copy) * FLAT, clear = c.clear })
			end
		end
	end
	local function free(at: Vector3, clear: number): boolean
		for _, t in taken do
			if (t.at - at).Magnitude < t.clear + clear + GAP then
				return false
			end
		end
		return true
	end
	for _, c in small do
		local from = c.at * FLAT
		local want = if from.Magnitude > 900 then CENTRE + from * OUT else from
		local spot: Vector3? = nil
		for ring = 0, 80 do
			for turn = 0, 31 do
				local a = turn / 32 * math.pi * 2 + ring
				local try = want + V(math.cos(a), 0, math.sin(a)) * ring * 30
				if free(try, c.clear) then
					spot = try
					break
				end
			end
			if spot then
				break
			end
		end
		assert(spot, `no room for {c.name}`)
		c.move = V(cell(spot.X - from.X), 0, cell(spot.Z - from.Z))
		table.insert(taken, { at = from + c.move, clear = c.clear })
		say(`{c.name} r{math.round(c.clear)} {math.round(from.X)},{math.round(from.Z)} -> {math.round(from.X + c.move.X)},{math.round(from.Z + c.move.Z)}`)
	end
end

-- Which island something stands on
local function gapTo(c: Cluster, p: Vector3): number
	local flat = math.sqrt((p.X - c.at.X) ^ 2 + (p.Z - c.at.Z) ^ 2)
	local up = p.Y - c.at.Y
	local off = if up > 0 then math.max(up - 80, 0) else math.max(-up - 260, 0)
	return math.max(flat - c.radius, 0) + 2 * off + 0.01 * math.abs(up)
end
local function owner(p: Vector3, among: { Cluster }): (Cluster, number)
	local best, least = among[1], math.huge
	for _, c in among do
		local gap = gapTo(c, p)
		if gap < least then
			best, least = c, gap
		end
	end
	return best, least
end

-- Everything that moves on its own, with its island
local items: { { item: Instance, c: Cluster } } = {}
local far = 0
local function give(item: Instance, at: Vector3)
	local c, gap = owner(at, clusters)
	if gap > 45 then
		far += 1
		if far < 40 then
			say(`FAR {item:GetFullName()} {c.name} {math.round(gap)}`)
		end
	end
	table.insert(items, { item = item, c = c })
end
local function place(item: Instance): Vector3
	return if item:IsA("Model") then (item:GetBoundingBox()).Position else (item :: BasePart).Position
end
for id = 1, 3 do
	table.insert(items, { item = world[`Arena{id}`], c = byName[`Arena{id}`] })
end
local function gather(folder: Instance)
	for _, item in folder:GetChildren() do
		if item:IsA("PVInstance") then
			table.insert(items, { item = item, c = byName.Waterpark })
		else
			gather(item)
		end
	end
end
gather(w.Waterpark)
for _, model in scenery.Islands:GetChildren() do
	table.insert(items, { item = model, c = byName[`Island{string.match(model.Name, "%d+$")}`] })
end
for _, folder in { scenery.Lairs, scenery.Pads, scenery.Pools, scenery.Waterfalls, scenery.IslandWater, dress.Ledges } do
	for _, item in folder:GetChildren() do
		give(item, place(item))
	end
end
for _, item in dress:GetChildren() do
	if item:IsA("PVInstance") then
		give(item, place(item))
	end
end
for _, item in data:GetChildren() do
	give(item, item:GetAttribute("Centre") :: Vector3)
end
local tally: { [string]: number } = {}
for _, entry in items do
	tally[entry.c.name] = (tally[entry.c.name] or 0) + 1
end
local line = {}
for name, count in tally do
	table.insert(line, `{name}={count}`)
end
say(`{#items} items, {far} far: ` .. table.concat(line, " "))
if MODE == "plan" then
	return table.concat(report, "\n")
end

------------------------------------------------------------------------------------------------ apply
-- 1. Read all the terrain, cell by cell, into the islands it belongs to.
local TILE, LOW, HIGH = 128, -256, 512
local CHANNELS = { "SolidMaterial", "SolidOccupancy", "LiquidOccupancy" }
type Tile = { c: Cluster, corner: Vector3, rows: { number }, solid: { Enum.Material }, amount: { number }, wet: { number } }
local tiles: { Tile } = {}
local cells = 0
for x = -2944, 2944 - TILE, TILE do
	for z = -2944, 2944 - TILE, TILE do
		local middle = V(x + TILE / 2, 0, z + TILE / 2)
		local near = {}
		for _, c in clusters do
			if ((c.at - middle) * FLAT).Magnitude < c.radius * 1.5 + 400 then
				table.insert(near, c)
			end
		end
		local read = (terrain :: any):ReadVoxelChannels(Region3.new(V(x, LOW, z), V(x + TILE, HIGH, z + TILE)), 4, CHANNELS)
		local M, S, L = read.SolidMaterial, read.SolidOccupancy, read.LiquidOccupancy
		local mine: { [Cluster]: Tile } = {}
		for i = 1, #S do
			for j = 1, #S[1] do
				local s, l = S[i][j], L[i][j]
				for k = 1, #s do
					if s[k] > 0 or l[k] > 0 then
						local p = V(x + i * 4 - 2, LOW + j * 4 - 2, z + k * 4 - 2)
						local c = if #near == 1 then near[1] else (owner(p, if #near > 0 then near else clusters))
						local tile = mine[c]
						if tile == nil then
							tile = { c = c, corner = V(x, LOW, z), rows = {}, solid = {}, amount = {}, wet = {} }
							mine[c] = tile
							table.insert(tiles, tile)
						end
						table.insert(tile.rows, i * 1000000 + j * 1000 + k)
						table.insert(tile.solid, M[i][j][k])
						table.insert(tile.amount, s[k])
						table.insert(tile.wet, l[k])
						cells += 1
					end
				end
			end
		end
	end
	task.wait()
end
say(`{cells} cells in {#tiles} pieces`)

-- 2. Parts and models. Copies first, while everything is where it was.
local function shift(item: Instance, by: Vector3)
	if item:IsA("PVInstance") then
		item:PivotTo(item:GetPivot() + by)
	end
	local list = item:GetDescendants()
	table.insert(list, item)
	for _, each in list do
		for name, value in each:GetAttributes() do
			if name == "Hinge" or name == "BridgeAlong" or name == "Outward" then
				continue
			end
			if typeof(value) == "Vector3" or typeof(value) == "CFrame" then
				each:SetAttribute(name, (value :: any) + by)
			end
		end
	end
end
for index, entry in items do
	local c, item = entry.c, entry.item
	if c.copy then
		local copy = item:Clone()
		local id = tonumber(string.match(c.copyName :: string, "%d")) :: number
		shift(copy, c.copy)
		if item.Parent == world then
			copy.Name = c.copyName :: string
			for _, name in { "PlotSockets", "GeneratorPoints" } do
				for _, marker in (copy :: any)[name]:GetChildren() do
					marker:SetAttribute("RidgeId", id)
				end
			end
		end
		copy.Parent = item.Parent
	end
	if c.move ~= Vector3.zero then
		shift(item, c.move)
	end
	if index <= 3 or index % 300 == 0 then
		task.wait()
	end
end

-- 3. The clouds. The whole group had been dragged and turned; put it back where the design has it,
-- then give every island its own mist and spread the sea over the wider map.
local air = scenery.Air
local home = CFrame.new(0, SCENERY.Mist.Height, 0) * air.HubMist.CFrame:Inverse()
local extra = {}
for _, part in air:GetChildren() do
	local id, kind = string.match(part.Name, "^Arena(%d)(%a+)$")
	local n = string.match(part.Name, "^Island(%d+)Mist$")
	local was = home * part.CFrame
	if id then
		local c = byName[`Arena{id}`]
		local copy = part:Clone()
		copy.Name, copy.CFrame = `{c.copyName}{kind}`, was + (c.copy :: Vector3) * FLAT
		table.insert(extra, copy)
		part.CFrame = was + c.move
	elseif n then
		part.CFrame = was + byName[`Island{n}`].move
	elseif part.Name == "CloudSea" then
		part.CFrame = was + CENTRE
		for _, point in part:GetChildren() do
			if point:IsA("Attachment") then
				point.Position = point.Position * V(1.3, 1, 1.3)
			end
		end
	else
		part.CFrame = was
	end
end
for _, copy in extra do
	copy.Parent = air
end
task.wait()

-- 4. Terrain, at its new places.
terrain:Clear()
local function write(tile: Tile, by: Vector3)
	local least, most = 1e9, 0
	for _, key in tile.rows do
		local j = key // 1000 % 1000
		least, most = math.min(least, j), math.max(most, j)
	end
	local low = tile.corner + V(0, (least - 1) * 4, 0) + by
	local region = Region3.new(low, low + V(TILE, (most - least + 1) * 4, TILE))
	local out = (terrain :: any):ReadVoxelChannels(region, 4, CHANNELS)
	local M, S, L = out.SolidMaterial, out.SolidOccupancy, out.LiquidOccupancy
	for index, key in tile.rows do
		local i, j, k = key // 1000000, key // 1000 % 1000 - least + 1, key % 1000
		M[i][j][k], S[i][j][k], L[i][j][k] = tile.solid[index], tile.amount[index], tile.wet[index]
	end
	(terrain :: any):WriteVoxelChannels(region, 4, { SolidMaterial = M, SolidOccupancy = S, LiquidOccupancy = L })
end
for index, tile in tiles do
	write(tile, tile.c.move)
	if tile.c.copy then
		write(tile, tile.c.copy)
	end
	if index % 12 == 0 then
		task.wait()
	end
end
world:SetAttribute(DONE, true)
return table.concat(report, "\n")
