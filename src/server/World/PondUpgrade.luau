--!strict
-- Turns an arena pond so its falls run along the island's edge, makes it bigger
-- and fills the notch beside it with rock and ground. The plank bridge goes; its
-- replacement comes from ArchedBridge. Edit mode, command bar:
--
--   require(game.ServerScriptService.Server.World.PondUpgrade:Clone()).run("Arena1", "Pond1")
--
-- A pond that is already done is refused. WorldDress.apply() would lay the old
-- pond's ground again, so run this after it.

local AssetService = game:GetService("AssetService")
local ChangeHistoryService = game:GetService("ChangeHistoryService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local fresh = ReplicatedStorage.Shared.Config:Clone()
fresh.Parent = ReplicatedStorage.Shared
local Config = (require :: any)(fresh)
fresh:Destroy()

local LOOK, FISH = Config.PondWater.Build, Config.World.Ponds.Fish
local UPGRADE = Config.PondWater.Upgrade
local M, FLAT, UP = Enum.Material, Vector3.new(1, 0, 1), Vector3.yAxis
local CELL = 4 -- the terrain's own grid

local PondUpgrade = {}

function PondUpgrade.run(arenaName: string, pondName: string): string
	assert(RunService:IsEdit(), "Edit mode only")
	local RADIUS, SPILL, BRIDGE_HALF = UPGRADE.Radius, UPGRADE.Spill, UPGRADE.BridgeHalf
	local PIER_ALONG, PIER_ACROSS, PIER_CLEAR =
		UPGRADE.PierAlong, UPGRADE.PierAcross, UPGRADE.PierClear
	local SEARCH, CLIFF = UPGRADE.Search, UPGRADE.Cliff
	local terrain = Workspace.Terrain :: any
	local arena = (Workspace :: any).World[arenaName]
	local set = arena.Paths[pondName]
	assert(not set:GetAttribute("Upgraded"), "this pond is already upgraded")
	local entry: any, pool: any = nil, nil
	local middle = set:FindFirstChild("Fish"):GetAttribute(FISH.CentreAttribute)
	for _, item in (ReplicatedStorage :: any).PondData:GetChildren() do
		if ((item:GetAttribute("Centre") - middle) * FLAT).Magnitude < 5 then
			entry = item
		end
	end
	for _, item in (Workspace :: any).Scenery.Pools:GetChildren() do
		local ripples = item:FindFirstChild("Ripples")
		if ripples and ((ripples.Position - middle) * FLAT).Magnitude < 5 then
			pool = item
		end
	end
	assert(entry and pool, "pond not found")

	local c0: Vector3, o0: Vector3 =
		entry:GetAttribute("Centre"), entry:GetAttribute("Outward").Unit
	local r0: number, lip0: number = entry:GetAttribute("Radius"), entry:GetAttribute("Lip")
	local a0 = o0:Cross(UP)
	local spill0 = pool.Foam.Size.X / 2

	-- The island's outline, from its grass and the lip that hangs over the cliff.
	local meshes: { any } = {}
	for _, part in arena.Island:GetChildren() do
		if part:IsA("MeshPart") and (part.Name:find("_Grass$") or part.Name:find("_Lip$")) then
			if not part.Name:find("FloatRock") then
				local mesh = AssetService:CreateEditableMeshAsync(part.MeshContent)
				table.insert(
					meshes,
					{ part = part, mesh = mesh, stretch = part.Size / part.MeshSize }
				)
			end
		end
	end
	local function inside(x: number, z: number): boolean
		for _, one in meshes do
			local from = one.part.CFrame:PointToObjectSpace(Vector3.new(x, c0.Y + 12, z))
				/ one.stretch
			local way = one.part.CFrame:VectorToObjectSpace(UP * -20) / one.stretch
			local _, point = one.mesh:RaycastLocal(from, way)
			if point then
				return true
			end
		end
		return false
	end
	local function edge(across: number): number
		for along = 110, 0, -1 do
			local p = c0 + o0 * along + a0 * across
			if inside(p.X, p.Z) then
				return along
			end
		end
		return 0
	end

	-- The straight line that follows the edge best becomes the new lip.
	local n, sx, sy, sxx, sxy = 0, 0, 0, 0, 0
	for across = -SEARCH, SEARCH, 4 do
		local along = edge(across)
		if along > 0 then
			n, sx, sy = n + 1, sx + across, sy + along
			sxx, sxy = sxx + across * across, sxy + across * along
		end
	end
	local slope = (n * sxy - sx * sy) / (n * sxx - sx * sx)
	local level = (sy - slope * sx) / n
	local o1 = (o0 - a0 * slope).Unit
	local a1 = o1:Cross(UP)
	local lip1 = math.sqrt(RADIUS ^ 2 - (SPILL + 2) ^ 2)
	local lipMiddle = c0 + o0 * level
	local c1 = lipMiddle - o1 * lip1
	local depth = math.min(LOOK.PondDepth, RADIUS * 0.5)

	-- The bridge: its middle, and which way it runs.
	local back: { number } = UPGRADE.Inland[arenaName][pondName]
	local half = UPGRADE.BridgeLength / 2
	local bridge = c1 - o1 * (back[1] + back[2]) / 2 + a1 * (back[3] or 0)
	local b1 = (a1 * half * 2 - o1 * (back[1] - back[2])).Unit
	local b0 = UP:Cross(b1) -- towards the falls
	local function onBridge(p: Vector3): (number, number)
		return (p - bridge):Dot(b0), (p - bridge):Dot(b1)
	end

	-- Trees baked into the island that end up in the pond keep a bank under them.
	local roots: { Vector3 } = {}
	for _, part in arena.Island:GetChildren() do
		if not part.Name:find("_Trunks$") then
			continue
		end
		local mesh = AssetService:CreateEditableMeshAsync(part.MeshContent) :: any
		local stretch = part.Size / part.MeshSize
		for _, vertex in mesh:GetVertices() do
			local p = part.CFrame:PointToWorldSpace(mesh:GetPosition(vertex) * stretch)
			local flat = Vector3.new(p.X, c0.Y, p.Z)
			if math.abs(p.Y - c0.Y) > UPGRADE.RootHeight or (flat - c1).Magnitude > RADIUS then
				continue
			end
			local known = false
			for _, root in roots do
				known = known or (root - flat).Magnitude < CELL
			end
			if not known then
				table.insert(roots, flat)
			end
		end
		mesh:Destroy()
	end
	local function bank(p: Vector3): number
		local height = -math.huge
		for _, root in roots do
			local out = math.max((p - root).Magnitude - UPGRADE.RootBank, 0)
			height = math.max(height, LOOK.WaterDrop + LOOK.Lift - out)
		end
		return height
	end

	-- The bed over the water at a spot of the new pond (as in WorldDress).
	local function bed(along: number, across: number): (number?, boolean?)
		local d = math.sqrt(along * along + across * across) / (RADIUS + 1)
		if d > 1.15 then
			return nil
		end
		local side = math.abs(across)
		local height = -depth + (depth + LOOK.WaterDrop) * d ^ 4
		if side < SPILL and along > 0 then
			height = math.min(height, -LOOK.SillDepth)
		end
		local near = math.clamp((along - lip1 + 14) / 10, 0, 1)
		local wet = along < lip1 - 1 and (side < SPILL or along < lip1 - LOOK.DryCorner)
		return height + math.max(-LOOK.SillDepth - height, 0) * near, wet
	end

	-- Terrain: every column that belonged to the old pond, its falls or the notch,
	-- or belongs to the new pond, is laid again. The rest is left as it is.
	local reach = 128
	local function snap(v: number): number
		return math.floor(v / CELL) * CELL
	end
	local x0, z0 = snap(c1.X) - reach, snap(c1.Z) - reach
	local bottom, top = snap(c0.Y - 76), snap(c0.Y + 8)
	local levels, size = (top - bottom) / CELL, reach * 2 / CELL
	local ground = c0.Y + LOOK.WaterDrop + LOOK.Lift
	local SLAB = 16
	for first = 0, size - 1, SLAB do
		local region = Region3.new(
			Vector3.new(x0 + first * CELL, bottom, z0),
			Vector3.new(x0 + (first + SLAB) * CELL, top, z0 + size * CELL)
		)
		local data = terrain:ReadVoxelChannels(
			region,
			CELL,
			{ "SolidMaterial", "SolidOccupancy", "LiquidOccupancy" }
		)
		local solid, amount, liquid = data.SolidMaterial, data.SolidOccupancy, data.LiquidOccupancy
		for i = 1, SLAB do
			local x = x0 + (first + i - 0.5) * CELL
			for k = 1, size do
				local z = z0 + (k - 0.5) * CELL
				local p = Vector3.new(x, c0.Y, z)
				local d0, d1 = p - c0, p - c1
				local along0, across0 = d0:Dot(o0), math.abs(d0:Dot(a0))
				local along, across = d1:Dot(o1), d1:Dot(a1)
				local side = math.abs(across)
				local wasPond = d0.Magnitude < r0 * 1.2
				local wasNotch = along0 > 0 and along0 < 92 and across0 < spill0 + 24
				local isPond = d1.Magnitude < RADIUS * 1.2
				if not (wasPond or wasNotch or isPond) then
					continue
				end

				local kept = 0
				for _, dx in { -1.3, 0, 1.3 } do
					for _, dz in { -1.3, 0, 1.3 } do
						kept += if inside(x + dx, z + dz) then 1 / 9 else 0
					end
				end
				-- The meshes have seams: with island farther out, this is not its edge.
				if kept < 1 and along < lip1 then
					for out = 8, 56, 8 do
						if inside(x + o1.X * out, z + o1.Z * out) then
							kept = 1
							break
						end
					end
				end
				if along > 0 and side < SPILL + LOOK.BankWidth then
					local line = math.clamp((lip1 - along) / CELL + 0.5, 0, 1)
					kept = if side < SPILL then line else math.max(kept, line)
				end

				local height, water, basin = ground, nil, false
				local rise, wet = bed(along, across)
				rise = if rise then math.max(rise, bank(p)) else nil
				if rise and c0.Y + rise < height then
					height = c0.Y + rise
					water = if wet then c0.Y else nil
					basin = rise < LOOK.WaterDrop * 0.5
				end
				-- Rock down to where the old cliff's face was cut back, thinner and
				-- rougher towards the bottom; elsewhere the usual skin.
				local base = math.min(c0.Y - LOOK.RimThickness - 5, height - 14)
				if along0 > lip0 - 8 and across0 < spill0 + 14 then
					local rough = math.noise(x / 13, z / 13, 7) * 12
					local ends = math.clamp((SPILL + 12 - side) / 14, 0, 1)
					base = math.min(base, c0.Y - (CLIFF + rough) * ends)
				end
				local over, down = onBridge(p)
				local bare = math.abs(over) < BRIDGE_HALF and math.abs(down) < half + 8
				for j = 1, levels do
					local y = bottom + (j - 0.5) * CELL
					-- The rock leans back under the lip as it goes down.
					local lean = math.clamp(
						(lip1 - math.max(c0.Y - 8 - y, 0) * 0.12 - along) / CELL + 0.5,
						0,
						1
					)
					local fill = math.clamp((height - y) / CELL, 0, 1)
						* math.clamp((y - base) / CELL + 0.5, 0, 1)
						* (
							if y < c0.Y - 8 and side < SPILL + LOOK.BankWidth
								then math.min(kept, lean)
								else kept
						)
					if fill > 0.01 then
						amount[i][j][k] = fill
						solid[i][j][k] = if basin and y > c0.Y - depth - 6
							then M.Sand
							elseif height - y > 5 then M.Rock
							elseif bare then M.LeafyGrass
							else M.Grass
					else
						amount[i][j][k], solid[i][j][k] = 0, M.Air
					end
					liquid[i][j][k] = if water
							and y > base
							and y > c0.Y - depth - 6
						then math.clamp((water - y) / CELL + 0.5, 0, 1) * kept
						else 0
				end
			end
		end
		terrain:WriteVoxelChannels(
			region,
			CELL,
			{ SolidMaterial = solid, SolidOccupancy = amount, LiquidOccupancy = liquid }
		)
		task.wait()
	end

	-- Everything round the pond turns and spreads with it.
	local grow = RADIUS / r0
	local before, after = CFrame.lookAt(c0, c0 + o0), CFrame.lookAt(c1, c1 + o1)
	local function moved(at: CFrame): CFrame
		local rel = before:ToObjectSpace(at)
		return after * (rel.Rotation + rel.Position * Vector3.new(grow, 1, grow))
	end
	local function rel(p: Vector3): (number, number)
		return (p - c1):Dot(o1), (p - c1):Dot(a1)
	end
	local function at(along: number, across: number, y: number): Vector3
		return (c1 + o1 * along + a1 * across) * FLAT + UP * y
	end

	local GONE = {
		Plank = true,
		Walk = true,
		Post = true,
		Rope = true,
		LanternFrame = true,
		LanternGlass = true,
	}
	local dropped = 0
	for _, part in set:GetChildren() do
		if GONE[part.Name] then
			part:Destroy()
			continue
		end
		local where = moved(part.CFrame)
		local was = before:PointToObjectSpace(part.Position)
		if part.Name ~= "Fish" and math.abs(was.X) > r0 + 12 and math.abs(was.Z) < BRIDGE_HALF then
			-- The stones that lead away from the old bridge's ends follow the new ones.
			local gap = math.abs(was.X) - r0 - UPGRADE.OldOverhang + UPGRADE.LandingGap
			where = where.Rotation
				+ (bridge - b0 * was.Z - b1 * math.sign(was.X) * -(half + gap)) * FLAT
				+ UP * part.Position.Y
		end
		local along, across = rel(where.Position)
		local over, down = onBridge(where.Position)
		local d = math.sqrt(along ^ 2 + across ^ 2) / RADIUS
		if part.Name == "LilyPad" or part.Name:find("^Flower") and d < 0.75 then
			-- Off the piers; a pad and its flower move alike.
			if
				math.abs(math.abs(over) - PIER_ALONG) < PIER_CLEAR
				and math.abs(math.abs(down) - PIER_ACROSS) < PIER_CLEAR
			then
				where += b1 * (if down > 0 then -1 else 1) * PIER_CLEAR * 1.6
			end
		elseif part.Name == "Rock" and d < 0.8 then
			where = where.Rotation + at(along, across, c0.Y + (bed(along, across) or 0) + 0.2)
		elseif d >= 0.8 and part.Name ~= "Fish" then
			-- Off the bridge's landing, unless it is a stone leading to it.
			local long = if part.Name == "Log" then part.Size.Magnitude / 2 else 0
			local past = if long > 0 then long * 2 else 1
			if math.abs(over) < BRIDGE_HALF + long and math.abs(down) < half + past then
				where += b0 * ((if over > 0 then 1 else -1) * (BRIDGE_HALF + 2 + long) - over)
			end
			if not inside(where.Position.X, where.Position.Z) then
				dropped += 1
				part:Destroy()
				continue
			end
		end
		part.CFrame = where
		if part.Name == "Fish" then
			local swim = part:GetAttribute(FISH.CentreAttribute)
			part:SetAttribute(FISH.CentreAttribute, Vector3.new(c1.X, swim.Y, c1.Z))
			part:SetAttribute(FISH.RadiusAttribute, RADIUS)
		end
	end

	for _, part in pool:GetDescendants() do
		if not part:IsA("BasePart") then
			continue
		end
		part.CFrame = moved(part.CFrame)
		if part.Name == "Ripples" then
			part.Size = Vector3.new(RADIUS, part.Size.Y, RADIUS)
		elseif part.Name == "Foam" then
			part.Size = Vector3.new(SPILL * 2, part.Size.Y, part.Size.Z)
			part.Position = at(lip1, 0, part.Position.Y)
		elseif part:IsA("MeshPart") then
			part.Size *= 1.1
			local wide = part.Size.X / 2
			local over, down = onBridge(part.Position)
			if math.abs(over) < BRIDGE_HALF + wide then -- round the bank, clear of the bridge
				local spot = bridge
					+ b0 * (if over > 0 then 1 else -1) * (BRIDGE_HALF + wide)
					+ b1 * down
				local x, y = rel(spot)
				local out = math.sqrt(math.max(RADIUS ^ 2 - x ^ 2, 0))
				part.Position = at(x, math.sign(y) * out, part.Position.Y)
			end
			local along, across = rel(part.Position)
			if along > 0 then -- the falls' own rocks frame the wider lip
				local least = SPILL + wide * 0.45
				if along > lip1 - 12 and math.abs(across) < least then
					across = math.sign(across) * least
				end
			end
			part.Position = at(along, across, part.Position.Y)
		end
	end

	-- The falls: new water over the new lip; the emitters move with it.
	local dress = (Workspace :: any).WorldDress
	local bulk = math.clamp(RADIUS / 40, 0.4, 1.3)
	local deep = math.max(LOOK.FallDepth * bulk, 5)
	local start = at(lip1 + 1, 0, c0.Y)
	local facing = CFrame.lookAt(start, start + o1)
	local strand = SPILL * 1.7 / #LOOK.FallEnds
	for index, share in LOOK.FallEnds do
		local long = LOOK.FallLength * bulk * share
		terrain:FillBlock(
			facing
				* CFrame.new((index - (#LOOK.FallEnds + 1) / 2) * strand, -long / 2, -deep / 2 + 2),
			Vector3.new(strand + 1, long, deep),
			M.Water
		)
	end
	for _, part in dress:GetChildren() do
		if part:IsA("BasePart") and ((part.Position - c0) * FLAT).Magnitude < r0 + 20 then
			if part.Name:find("^Falls") then
				part.Size = Vector3.new(SPILL * 1.9, part.Size.Y, part.Size.Z)
				local out = (part.Position - c0):Dot(o0) - lip0 - 1
				part.CFrame = facing * CFrame.new(0, part.Position.Y - c0.Y, -out)
			else
				part.CFrame = moved(part.CFrame)
			end
		end
	end
	for _, part in (Workspace :: any).Scenery.Waterfalls:GetChildren() do
		if
			part:IsA("BasePart")
			and ((part.Position - c0 - o0 * lip0) * FLAT).Magnitude < r0 / 2
		then
			local out = (part.Position - c0):Dot(o0) - lip0
			part.CFrame = CFrame.lookAt(Vector3.zero, o1)
					* CFrame.lookAt(Vector3.zero, o0):ToObjectSpace(part.CFrame.Rotation)
				+ at(lip1 + out, 0, part.Position.Y)
		end
	end

	entry:SetAttribute("Centre", c1)
	entry:SetAttribute("Outward", o1)
	entry:SetAttribute("Radius", RADIUS)
	entry:SetAttribute("Lip", lip1)
	set:SetAttribute("Upgraded", true)
	set:SetAttribute("BridgeAt", Vector3.new(bridge.X, ground, bridge.Z))
	set:SetAttribute("BridgeAlong", b1)
	for _, one in meshes do
		one.mesh:Destroy()
	end
	ChangeHistoryService:SetWaypoint(`Pond upgrade {arenaName} {pondName}`)
	return `turned {math.deg(math.atan(slope))} deg, centre {c1}, lip {lip1}, moved {(c1 - c0).Magnitude}, roots {#roots}, dropped {dropped}`
end

return PondUpgrade
