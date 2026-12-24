--!strict
-- Turns the big floating islands' painted pools into real water you can swim in. Run in Studio (Edit) after
-- RestyleIslands and before BuildIslandWater; safe to run again. Smaller pools are puddles and stay painted.
-- To undo: destroy each island's "PoolGround" model, make the parts with the attribute "HiddenByPools" visible
-- and solid again, take the tag "PoolGround" off the cliffs, enable the beams under Pool.Water, delete the PondData entries with the attribute "Open",
-- and clear the terrain in each basin.
local AssetService = game:GetService("AssetService")
local NAME, HIDDEN = "PoolGround", "HiddenByPools"
local ONLY = nil :: { [string]: boolean }? -- nil = every island
local LEAST = 30 -- narrower falls belong to puddles
local DEPTH, SHORE, FLOOR = 9, 1.6, 6 -- studs: the middle, the bank under the rocks, the bed's thickness
local LEDGE = 8 -- the bed is rock this near the edge it spills over
local CELL = 4
local FLAT = Vector3.new(1, 0, 1)

local scenery, terrain = (workspace :: any).Scenery, workspace.Terrain
local data = (game.ReplicatedStorage :: any).PondData

type Pool = { centre: Vector3, out: Vector3, lip: number, radius: number, model: Instance }

local function poolsOf(grass: BasePart): { Pool }
	local list = {}
	for _, model in scenery.Pools:GetChildren() do
		local foam, centre = model.Foam, model.Ripples.Position
		local off = grass.CFrame:PointToObjectSpace(centre)
		local inside = math.abs(off.X) < grass.Size.X / 2 and math.abs(off.Z) < grass.Size.Z / 2
		if foam.Size.X < LEAST or not inside or math.abs(off.Y) > grass.Size.Y * 2 then
			continue
		end
		local toLip = (foam.Position - centre) * FLAT
		local wide = 0
		for _, beam in model.Water:GetChildren() do
			if beam:IsA("Beam") then
				wide = math.max(wide, beam.Width0)
			end
		end
		table.insert(list, {
			centre = centre,
			out = toLip.Unit,
			lip = toLip.Magnitude,
			radius = wide / 2,
			model = model,
		})
	end
	return list
end

type Corner = { p: Vector3, n: Vector3, t: Vector2 }
local SIDES = 32 -- of the hole

-- The part of a face on one side of an upright plane
local function clip(face: { Corner }, at: Vector3, normal: Vector3, keep: number): { Corner }
	local out = {}
	for i, a in face do
		local b = face[i % #face + 1]
		local da, db = (a.p - at):Dot(normal) * keep, (b.p - at):Dot(normal) * keep
		if da >= 0 then
			table.insert(out, a)
		end
		if (da > 0 and db < 0) or (da < 0 and db > 0) then
			local t = da / (da - db)
			table.insert(out, { p = a.p:Lerp(b.p, t), n = a.n:Lerp(b.n, t), t = a.t:Lerp(b.t, t) })
		end
	end
	return out
end

-- The same mesh with a round hole at every pool, saved once per mesh. The id is kept as an attribute on the
-- island kit's original, so islands of one shape share it.
local saved: { [string]: string } = {}
local function holed(part: MeshPart, pools: { Pool }): string
	if saved[part.MeshId] then
		return saved[part.MeshId]
	end
	local known = data:GetAttribute("Cut_" .. part.MeshId:match("%d+"))
	if typeof(known) == "string" then
		saved[part.MeshId] = known
		return known
	end
	local mesh = AssetService:CreateEditableMeshAsync(part.MeshContent, { FixedSize = false })
	local scale = part.Size / part.MeshSize
	local gone = 0
	for _, pool in pools do
		local c = part.CFrame:PointToObjectSpace(pool.centre) / scale
		local r = (pool.radius - 1) / scale.X
		for _, id in mesh:GetFaces() do
			local ids, normals = mesh:GetFaceVertices(id), mesh:GetFaceNormals(id)
			local uvs = mesh:GetFaceUVs(id)
			local rest: { Corner } = {}
			for i, v in ids do
				rest[i] = {
					p = mesh:GetPosition(v),
					n = mesh:GetNormal(normals[i]) or Vector3.yAxis,
					t = mesh:GetUV(uvs[i]) or Vector2.zero,
				}
			end
			local pieces = {}
			for side = 1, SIDES do
				local turn = side / SIDES * 2 * math.pi
				local normal = Vector3.new(math.cos(turn), 0, math.sin(turn))
				local at = c + normal * r
				local outside = clip(rest, at, normal, 1)
				if #outside >= 3 then
					table.insert(pieces, outside)
				end
				rest = clip(rest, at, normal, -1)
				if #rest < 3 then
					break
				end
			end
			if #rest >= 3 then -- some of this face is inside the hole
				gone += 1
				mesh:RemoveFace(id)
				for _, piece in pieces do
					local vs, ns, ts = {}, {}, {}
					for i, corner in piece do
						vs[i], ns[i] = mesh:AddVertex(corner.p), mesh:AddNormal(corner.n.Unit)
						ts[i] = mesh:AddUV(corner.t)
					end
					for i = 2, #piece - 1 do
						local area = (piece[i].p - piece[1].p):Cross(piece[i + 1].p - piece[1].p)
						if area.Magnitude > 1e-5 then
							local new = mesh:AddTriangle(vs[1], vs[i], vs[i + 1])
							mesh:SetFaceNormals(new, { ns[1], ns[i], ns[i + 1] })
							mesh:SetFaceUVs(new, { ts[1], ts[i], ts[i + 1] })
						end
					end
				end
			end
		end
	end
	if gone == 0 then
		saved[part.MeshId] = part.MeshId
		return part.MeshId
	end
	mesh:RemoveUnused()
	local result, id = AssetService:CreateAssetAsync(mesh, Enum.AssetType.Mesh, {
		Name = part.Name .. "_Pools",
		Description = "Island ground with holes for its pools",
	})
	assert(result == Enum.CreateAssetResult.Success, `mesh not saved: {result} {id}`)
	saved[part.MeshId] = "rbxassetid://" .. id
	data:SetAttribute("Cut_" .. part.MeshId:match("%d+"), saved[part.MeshId])
	return saved[part.MeshId]
end

local function cut(part: MeshPart, pools: { Pool }, into: Instance, solid: boolean)
	local id = holed(part, pools)
	if id == part.MeshId then
		return
	end
	local new = AssetService:CreateMeshPartAsync(Content.fromUri(id), {
		CollisionFidelity = Enum.CollisionFidelity.PreciseConvexDecomposition,
	})
	-- the new mesh is centred on its own box, which the holes do not change
	new.Name, new.Anchored = part.Name .. "_Cut", true
	new.Size, new.CFrame = part.Size, part.CFrame
	new.Material, new.Color, new.DoubleSided = part.Material, part.Color, part.DoubleSided
	new.CastShadow = part.CastShadow
	new.TextureID = part.TextureID
	new.CanCollide, new.CanQuery, new.CanTouch = solid, solid, solid
	if solid then
		new:AddTag("PoolGround") -- client/Controllers/PondWaterController opens it for swimmers
	end
	new.Parent = into
	part.Transparency, part.CanCollide, part.CanQuery = 1, false, false
	part:SetAttribute(HIDDEN, true)
end

local function fill(pool: Pool)
	local reach = pool.radius + CELL
	local c = pool.centre
	local low = Vector3.new(c.X - reach, c.Y - DEPTH - FLOOR - CELL, c.Z - reach) // CELL * CELL
	local high = (Vector3.new(c.X + reach, c.Y + CELL, c.Z + reach) // CELL + Vector3.one) * CELL
	local n = (high - low) / CELL
	local solid, liquid, mats = {}, {}, {}
	for i = 1, n.X do
		solid[i], liquid[i], mats[i] = {}, {}, {}
		for j = 1, n.Y do
			solid[i][j], liquid[i][j], mats[i][j] = {}, {}, {}
			for k = 1, n.Z do
				local at = low + (Vector3.new(i, j, k) - Vector3.one / 2) * CELL
				local off = (at - c) * FLAT
				local d = off.Magnitude
				local inside = d < pool.radius + CELL / 2 and off:Dot(pool.out) < pool.lip - 1
				local depth = math.max(DEPTH * (1 - (d / pool.radius) ^ 2), SHORE)
				local bed, bottom = c.Y - depth, at.Y - CELL / 2
				local under = bed - FLOOR * math.clamp(depth / DEPTH + 0.3, 0, 1)
				local s, w = 0, 0
				if inside then
					local top = math.clamp((bed - bottom) / CELL, 0, 1)
					s = math.max(top - math.clamp((under - bottom) / CELL, 0, 1), 0)
					if bottom + CELL > bed then
						w = math.clamp((c.Y - bottom) / CELL, 0, 1)
					end
				end
				solid[i][j][k], liquid[i][j][k] = s, w
				mats[i][j][k] = if s == 0
					then Enum.Material.Air
					elseif off:Dot(pool.out) > pool.lip - LEDGE then Enum.Material.Rock
					else Enum.Material.Sand
			end
		end
	end
	terrain:WriteVoxelChannels(Region3.new(low, high), CELL, {
		SolidOccupancy = solid,
		LiquidOccupancy = liquid,
		SolidMaterial = mats,
	})
end

local count = 0
for _, entry in data:GetChildren() do
	if entry:GetAttribute("Open") then
		entry:Destroy()
	end
end
for _, island: Instance in scenery.Islands:GetChildren() do
	local grass = island:FindFirstChild(
		island.Name:match("Island[AB]") == "IslandA" and "Floating_Island_A_Grass"
			or "Floating_Island_B_Grass"
	)
	if (ONLY and not ONLY[island.Name]) or not grass then
		continue
	end
	local pools = poolsOf(grass)
	if #pools == 0 then
		continue
	end
	local old = island:FindFirstChild(NAME)
	if old then
		old:Destroy()
	end
	local ground = Instance.new("Model")
	ground.Name = NAME
	for _, part in island:GetChildren() do
		if part:IsA("MeshPart") and (part.Name:find("_Grass$") or part.Name:find("_Dirt$")) then
			cut(part, pools, ground, true)
		elseif
			part:IsA("MeshPart")
			and (part.Name:find("_Cliff%d*$") or part.Name:find("_Lip$") or part.Name:find("_Soil$"))
			and part.CanCollide
		then
			part:AddTag("PoolGround") -- its collision shape also reaches into the pools
		end
	end
	-- the turf edge and the soil under it cross the pools too; RestyleIslands made these copies
	for _, part in (island :: any).WaterparkLook:GetChildren() do
		if part.Name:find("_Lip$") or part.Name:find("_Soil$") then
			cut(part, pools, ground, false)
		end
	end
	ground.Parent = island
	for _, pool in pools do
		fill(pool)
		for _, beam in (pool.model :: any).Water:GetChildren() do
			if beam:IsA("Beam") then
				beam.Enabled = false
			end
		end
		local entry = Instance.new("Configuration")
		entry.Name = "Pond"
		entry:SetAttribute("Centre", pool.centre)
		entry:SetAttribute("Outward", pool.out)
		entry:SetAttribute("Radius", pool.radius)
		entry:SetAttribute("Lip", pool.lip)
		entry:SetAttribute("Open", true)
		entry.Parent = data
		count += 1
	end
end
return `{count} pools dug`
