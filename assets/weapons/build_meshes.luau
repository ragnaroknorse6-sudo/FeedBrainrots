--!strict
-- Meshes made in code: the GILL-O-WATT's back, with its scales and spines, and
-- the quiver's straps. A module of builders, for Studio's edit mode only: each
-- returns an EditableMesh and where its centre goes, to publish with
-- AssetService:CreateAssetAsync. The published ids are in studio_setup.luau and quiver_setup.luau.

local AssetService = game:GetService("AssetService")

local Build = {}

type Mesh = EditableMesh
type Grid = { { Vector3 } }

-- A sheet of points as triangles. `uv` colours it; `flip` turns it over.
local function sheet(mesh: Mesh, grid: Grid, flip: boolean, uv: ((number, number) -> Vector2)?)
	local rows, columns = #grid, #grid[1]
	local vertices, uvs = {}, {}
	for i, row in grid do
		vertices[i], uvs[i] = {}, {}
		for j, point in row do
			vertices[i][j] = mesh:AddVertex(point)
			local at = if uv
				then uv((i - 1) / (rows - 1), (j - 1) / (columns - 1))
				else Vector2.zero
			uvs[i][j] = mesh:AddUV(at)
		end
	end
	local function face(a: { number }, b: { number }, c: { number })
		local ids = if flip then { a, c, b } else { a, b, c }
		local function corner(from: any, k: number): number
			return from[ids[k][1]][ids[k][2]]
		end
		local made = mesh:AddTriangle(corner(vertices, 1), corner(vertices, 2), corner(vertices, 3))
		mesh:SetFaceUVs(made, { corner(uvs, 1), corner(uvs, 2), corner(uvs, 3) })
	end
	for i = 1, rows - 1 do
		for j = 1, columns - 1 do
			face({ i, j }, { i + 1, j }, { i + 1, j + 1 })
			face({ i, j }, { i + 1, j + 1 }, { i, j + 1 })
		end
	end
end

-- Moves the mesh onto its own centre, as a MeshPart expects. Returns where that
-- centre was.
local function centred(mesh: Mesh): Vector3
	local low, high = Vector3.one * math.huge, -Vector3.one * math.huge
	for _, id in mesh:GetVertices() do
		local at = mesh:GetPosition(id)
		low, high = low:Min(at), high:Max(at)
	end
	local centre = (low + high) / 2
	for _, id in mesh:GetVertices() do
		mesh:SetPosition(id, mesh:GetPosition(id) - centre)
	end
	return centre
end

local function lerp(a: number, b: number, t: number): number
	return a + (b - a) * t
end

-- Spine --------------------------------------------------------------------
-- Overlapping scales down the back, each its own part so GillRig can lift it,
-- over one closed hide. As on Godzilla, each carries a tall leaf-shaped plate
-- between two small ones, the tallest over the middle of the back.
-- In the model's own units, the barrel toward -Z, before studio_setup's SCALE.
local ART = Vector2.new(1278, 1068) -- GillOWatt_Color.png, in pixels
-- The back's shape: z, half-width, crown height, lower edge.
local BACK = {
	{ -0.66, 0.36, 0.93, 0.49 },
	{ -0.32, 0.5, 1.03, 0.5 },
	{ -0.15, 0.51, 1.07, 0.56 },
	{ 0.22, 0.48, 1.12, 0.7 },
	{ 0.54, 0.42, 1.09, 0.74 },
	{ 0.8, 0.33, 1.02, 0.74 },
	{ 1.04, 0.22, 0.93, 0.74 },
}
-- Each scale: along Z, its leaf's height, its patch of the artwork (left,
-- right, crown, edge), and the leaf's tip and foot there.
local SCALES = {
	{ -0.66, -0.17, 0.27, { 490, 618, 92, 290 }, { 560, 54 }, { 535, 130 } },
	{ -0.22, 0.18, 0.39, { 618, 740, 62, 252 }, { 710, 22 }, { 675, 100 } },
	{ 0.13, 0.47, 0.42, { 757, 850, 64, 196 }, { 850, 30 }, { 812, 92 } },
	{ 0.42, 0.71, 0.33, { 870, 941, 80, 148 }, { 955, 68 }, { 912, 98 } },
	{ 0.66, 0.89, 0.24, { 964, 1028, 112, 170 }, { 1034, 116 }, { 1000, 130 } },
	{ 0.84, 1.04, 0.16, { 1032, 1082, 166, 204 }, { 1104, 156 }, { 1066, 180 } },
}
local ARCH = 80 -- degrees each side of the crown that the back covers
local SQUARE = 0.8 -- below 1 fills out the arch's shoulders
local RISE, LIP = 0.012, 0.045 -- how far a scale's front and back stand off the hide
local DEEP = 0.11 -- the back edge reaches this far in, so lifting shows no gap
local HIDE_IN, HIDE_LOW = 0.075, 0.2 -- the hide is inside the scales and behind the tank
local FLESH, FLESH_COLUMNS = { 520, 610, 555, 590 }, 5 -- its sides: patch, columns each side
local ACROSS, ALONG = 28, 6
-- A leaf's outline from foot to tip: along (front -1, back 1) and up.
local LEAD = { { -1, 0 }, { -0.76, 0.2 }, { -0.98, 0.44 }, { -0.58, 0.42 }, { -0.46, 0.56 } }
local TRAIL = { { 1, 0 }, { 0.8, 0.14 }, { 1.08, 0.38 }, { 0.64, 0.36 }, { 0.5, 0.5 } }
for _, point in { { -0.6, 0.76 }, { -0.26, 0.74 }, { 0, 1 } } do
	table.insert(LEAD, point)
end
for _, point in { { 0.68, 0.7 }, { 0.3, 0.7 }, { 0, 1 } } do
	table.insert(TRAIL, point)
end
local LEAF_HALF = 0.05 -- half-thickness at the foot; the edges are knife thin
local LEAF_LEAN = 0.6 -- swept back, as a part of its height
local SMALL, SMALL_AT, SMALL_OUT = 0.5, 40, 34 -- the side leaves: size, place, lean

local function power(value: number): number
	return math.sign(value) * math.abs(value) ^ SQUARE
end

-- The back at z: half-width, crown, lower edge.
local function back(z: number): (number, number, number)
	for i = 1, #BACK - 1 do
		local a, b = BACK[i], BACK[i + 1]
		if z <= b[1] or i == #BACK - 1 then
			local t = math.clamp((z - a[1]) / (b[1] - a[1]), 0, 1)
			t = t * t * (3 - 2 * t)
			return lerp(a[2], b[2], t), lerp(a[3], b[3], t), lerp(a[4], b[4], t)
		end
	end
	error("no back")
end

local function onBack(z: number, degrees: number, out: number, low: number?): Vector3
	local half, crown, edge = back(z)
	local foot = low or edge
	local angle = math.rad(degrees)
	return Vector3.new(
		(half + out) * power(math.sin(angle)),
		foot + (crown + out - foot) * power(math.cos(angle)),
		z
	)
end

local function arch(z: number, out: number, wide: number, low: number?): { Vector3 }
	local row = {}
	for j = 0, ACROSS do
		table.insert(row, onBack(z, lerp(-wide, wide, j / ACROSS), out, low))
	end
	return row
end

-- The hide under the scales: one closed skin, coloured like the scale above.
function Build.hide(): (Mesh, Vector3)
	local mesh = AssetService:CreateEditableMesh()
	local first, last
	for index, scale in SCALES do
		local from = scale[1] :: number
		local to = if SCALES[index + 1] then SCALES[index + 1][1] :: number else scale[2] :: number
		local art = scale[4] :: { number }
		local rows = {}
		for i = 0, ALONG do
			rows[i + 1] = arch(lerp(from, to, i / ALONG), -HIDE_IN, ARCH, HIDE_LOW)
		end
		first, last = first or rows[1], rows[#rows]
		local function columns(left: number, right: number): Grid
			local part = {}
			for i, row in rows do
				part[i] = table.move(row, left, right, 1, {})
			end
			return part
		end
		local cut = FLESH_COLUMNS + 1
		sheet(mesh, columns(cut, ACROSS + 2 - cut), false, function(s: number, t: number)
			local down = math.abs(t - 0.5) * 2
			return Vector2.new(lerp(art[1], art[2], s), lerp(art[3], art[4], down)) / ART
		end)
		for _, left in { true, false } do
			local side = if left then columns(1, cut) else columns(ACROSS + 2 - cut, ACROSS + 1)
			sheet(mesh, side, false, function(s: number, t: number)
				local down = if left then 1 - t else t
				return Vector2.new(lerp(FLESH[1], FLESH[2], s), lerp(FLESH[3], FLESH[4], down))
					/ ART
			end)
		end
	end
	for index, ring in { first, last } do
		local middle = table.create(#ring, Vector3.new(0, 0.6, ring[1].Z))
		local art = SCALES[if index == 1 then 1 else #SCALES][4] :: { number }
		sheet(mesh, { ring, middle }, index == 1, function(s: number, t: number)
			local down = math.abs(t - 0.5) * 2
			return Vector2.new(lerp(art[1], art[2], 0.5), lerp(art[3], art[4], math.max(s, down)))
				/ ART
		end)
	end
	return mesh, centred(mesh)
end

-- One leaf standing at `frame` (Y up, Z back), every facet flat.
local function leaf(
	mesh: Mesh,
	frame: CFrame,
	half: number,
	tall: number,
	tip: Vector2,
	foot: Vector2
)
	local function at(point: { number }, side: number): Vector3
		local up = point[2]
		return frame
			* Vector3.new(
				side,
				up * tall - (if up == 0 then DEEP * 0.6 else 0),
				point[1] * half + up * LEAF_LEAN * tall
			)
	end
	for _, side in { -1, 1 } do
		for i = 1, #LEAD - 1 do
			local ridge = {}
			for k = 0, 1 do
				local up = (LEAD[i + k][2] + TRAIL[i + k][2]) / 2
				ridge[k + 1] = at({ 0, up }, side * LEAF_HALF * (half / 0.2) * (1 - up))
			end
			for edge, outline in { LEAD, TRAIL } do
				local rim = { at(outline[i], 0), at(outline[i + 1], 0) }
				local grid = if edge == 1
					then { { rim[1], ridge[1] }, { rim[2], ridge[2] } }
					else { { ridge[1], rim[1] }, { ridge[2], rim[2] } }
				sheet(mesh, grid, side == 1, function(s: number, t: number)
					local up = lerp(outline[i][2], outline[i + 1][2], s)
					local across = if edge == 1 then t - 1 else t
					return (foot:Lerp(tip, up) + Vector2.new(across * 26 * (1 - up), 0)) / ART
				end)
			end
		end
	end
end

Build.Scales = #SCALES

-- Scale `index` with its three leaves. Also returns its hinge: the middle of
-- its front edge.
function Build.scale(index: number): (Mesh, Vector3, Vector3)
	local mesh = AssetService:CreateEditableMesh()
	local scale = SCALES[index]
	local from, to, tall = scale[1] :: number, scale[2] :: number, scale[3] :: number
	local art, tip, foot = scale[4] :: { number }, scale[5] :: { number }, scale[6] :: { number }
	local top, under = {}, {}
	for i = 0, ALONG do
		local s = i / ALONG
		local z = lerp(from, to, s)
		-- The sides curve up toward the back edge, like a fish's scale.
		local wide = ARCH * (1 - 0.22 * s ^ 3)
		top[i + 1] = arch(z, lerp(RISE, LIP, s ^ 1.5), wide)
		under[i + 1] = arch(z, -lerp(HIDE_IN + 0.01, DEEP, s), wide)
	end
	local function paint(s: number, t: number): Vector2
		local down = (math.abs(t - 0.5) * 2) ^ 1.6 -- keeps the blue top wide
		return Vector2.new(lerp(art[1], art[2], s), lerp(art[3], art[4], down)) / ART
	end
	sheet(mesh, top, false, paint)
	sheet(mesh, under, true, paint)
	-- The edges are their own faces, so they stay crisp.
	sheet(mesh, { top[1], under[1] }, true, function(_, t: number)
		return paint(0, t)
	end)
	sheet(mesh, { top[ALONG + 1], under[ALONG + 1] }, false, function(_, t: number)
		return paint(1, t)
	end)
	for _, j in { 1, ACROSS + 1 } do
		local outer, inner = {}, {}
		for i = 1, ALONG + 1 do
			outer[i], inner[i] = top[i][j], under[i][j]
		end
		sheet(mesh, { outer, inner }, j ~= 1, function(_, t: number)
			return paint(t, 0)
		end)
	end

	local tipAt, footAt = Vector2.new(tip[1], tip[2]), Vector2.new(foot[1], foot[2])
	local middle, half = lerp(from, to, 0.58), (to - from) * 0.42
	local function stand(degrees: number, lean: number, size: number)
		local place = onBack(middle, degrees, lerp(RISE, LIP, 0.4))
		local ahead = onBack(middle + 0.05, degrees, lerp(RISE, LIP, 0.4))
		local frame = CFrame.lookAt(place, place - (ahead - place)) * CFrame.Angles(0, 0, lean)
		leaf(mesh, frame, half * size, tall * size, tipAt, footAt)
	end
	stand(0, 0, 1)
	stand(SMALL_AT, -math.rad(SMALL_OUT), SMALL)
	stand(-SMALL_AT, math.rad(SMALL_OUT), SMALL)
	local _, crown = back(from)
	return mesh, centred(mesh), Vector3.new(0, crown, from)
end

-- Straps -------------------------------------------------------------------
-- Fitted to a body whose R15 attachments are at these places, from the
-- UpperTorso's centre: chest and back surfaces, the shoulders' top, half-width.
-- WeaponService stretches them to each wearer from the same attachments.
Build.Body = { Front = -0.387, Back = 0.463, Top = 0.77, Half = 0.635 }

-- The right strap, from the pack's top over the shoulder, down the chest and
-- back under the arm to the pack's foot: a point and the way out of the body.
local PATH: { { Vector3 } } = {
	{ Vector3.new(0.27, 0.42, 0.49), Vector3.new(0, 0, 1) },
	{ Vector3.new(0.29, 0.63, 0.45), Vector3.new(0, 0.4, 1) },
	{ Vector3.new(0.32, 0.76, 0.27), Vector3.new(0, 1, 0.4) },
	{ Vector3.new(0.35, 0.785, 0.04), Vector3.new(0, 1, 0) },
	{ Vector3.new(0.37, 0.74, -0.19), Vector3.new(0, 1, -0.5) },
	{ Vector3.new(0.38, 0.59, -0.345), Vector3.new(0, 0.4, -1) },
	{ Vector3.new(0.385, 0.35, -0.39), Vector3.new(0, 0, -1) },
	{ Vector3.new(0.395, 0.08, -0.39), Vector3.new(0, 0, -1) },
	{ Vector3.new(0.44, -0.16, -0.375), Vector3.new(0.2, 0, -1) },
	{ Vector3.new(0.56, -0.34, -0.26), Vector3.new(1, 0, -0.8) },
	{ Vector3.new(0.63, -0.45, -0.03), Vector3.new(1, 0, 0) },
	{ Vector3.new(0.58, -0.53, 0.24), Vector3.new(1, 0, 0.6) },
	{ Vector3.new(0.42, -0.58, 0.42), Vector3.new(0.5, 0, 1) },
	{ Vector3.new(0.22, -0.6, 0.5), Vector3.new(0, 0, 1) },
}
local STEPS = 6 -- per path point
local STRAP_HALF, STRAP_THICK = 0.085, 0.045
local TRIM_HALF, TRIM_THICK = 0.012, 0.055
local STERNUM = 7 -- the path point the chest strap joins at
local BUCKLE, STAR = 8, 6

local function spline(a: Vector3, b: Vector3, c: Vector3, d: Vector3, t: number): Vector3
	return 0.5
		* (
			2 * b
			+ (c - a) * t
			+ (2 * a - 5 * b + 4 * c - d) * t * t
			+ (3 * b - a - 3 * c + d) * t * t * t
		)
end

-- Frames along the strap: X across it, Y out of the body, Z back along it.
local function frames(mirror: number): { CFrame }
	local list = {}
	local function key(i: number, which: number): Vector3
		local v = PATH[math.clamp(i, 1, #PATH)][which]
		return Vector3.new(v.X * mirror, v.Y, v.Z)
	end
	local points, outs = {}, {}
	for i = 1, #PATH - 1 do
		for s = 0, STEPS - 1 do
			local t = s / STEPS
			table.insert(points, spline(key(i - 1, 1), key(i, 1), key(i + 1, 1), key(i + 2, 1), t))
			table.insert(outs, key(i, 2).Unit:Lerp(key(i + 1, 2).Unit, t))
		end
	end
	table.insert(points, key(#PATH, 1))
	table.insert(outs, key(#PATH, 2))
	for i, point in points do
		local along = (points[math.min(i + 1, #points)] - points[math.max(i - 1, 1)]).Unit
		local across = along:Cross(outs[i]).Unit
		table.insert(list, CFrame.fromMatrix(point, across, across:Cross(-along).Unit * -1))
	end
	return list
end

-- A flat bar along `path`, `centre` across it, from the body to `thick` out.
local function bar(mesh: Mesh, path: { CFrame }, centre: number, half: number, thick: number)
	local corners = {
		Vector3.new(centre - half, -0.02, 0),
		Vector3.new(centre - half, thick, 0),
		Vector3.new(centre + half, thick, 0),
		Vector3.new(centre + half, -0.02, 0),
	}
	for k = 1, 4 do
		local from, to = corners[k], corners[k % 4 + 1]
		local grid = {}
		for i, frame in path do
			grid[i] = { frame * from, frame * to }
		end
		sheet(mesh, grid, false)
		sheet(mesh, grid, true)
	end
end

local function star(mesh: Mesh, frame: CFrame, radius: number, thick: number)
	local ring = {}
	for i = 0, 10 do
		local r = if i % 2 == 0 then radius else radius * 0.45
		local angle = i * math.pi / 5
		ring[i + 1] = Vector3.new(r * math.sin(angle), STRAP_THICK, -r * math.cos(angle))
	end
	local top, rim, peak = {}, {}, {}
	for i, point in ring do
		rim[i] = frame * point
		top[i] = frame * (point + Vector3.yAxis * thick * 0.4)
		peak[i] = frame * Vector3.new(0, STRAP_THICK + thick, 0)
	end
	for _, flip in { false, true } do
		sheet(mesh, { rim, top }, flip)
		for i = 1, #ring - 1 do -- each facet flat
			sheet(mesh, { { top[i], top[i + 1] }, { peak[i], peak[i + 1] } }, flip)
		end
	end
end

local function buckle(mesh: Mesh, frame: CFrame, half: Vector2)
	local lift, w = STRAP_THICK, 0.018
	for _, side in { -1, 1 } do
		bar(mesh, {
			frame * CFrame.new(side * half.X, lift, -half.Y),
			frame * CFrame.new(side * half.X, lift, half.Y),
		}, 0, w, 0.03)
		local turned = frame * CFrame.new(0, lift, side * half.Y) * CFrame.Angles(0, math.pi / 2, 0)
		bar(
			mesh,
			{ turned * CFrame.new(0, 0, -half.X), turned * CFrame.new(0, 0, half.X) },
			0,
			w,
			0.03
		)
	end
end

-- The webbing, and the gold on it.
function Build.straps(): (Mesh, Vector3, Mesh, Vector3)
	local band, trim = AssetService:CreateEditableMesh(), AssetService:CreateEditableMesh()
	local inner: { Vector3 } = {}
	for _, mirror in { -1, 1 } do
		local path = frames(mirror)
		bar(band, path, 0, STRAP_HALF, STRAP_THICK)
		for _, side in { -1, 1 } do
			bar(trim, path, side * STRAP_HALF, TRIM_HALF, TRIM_THICK)
		end
		star(trim, path[(STAR - 1) * STEPS + 1], 0.085, 0.04)
		buckle(trim, path[(BUCKLE - 1) * STEPS + 1], Vector2.new(STRAP_HALF + 0.025, 0.06))
		table.insert(inner, path[(STERNUM - 1) * STEPS + 1].Position)
	end
	-- The chest strap, an inch below the collarbones.
	local chest = {}
	for i = 0, 8 do
		local at = inner[1]:Lerp(inner[2], i / 8)
		chest[i + 1] = CFrame.fromMatrix(at, Vector3.yAxis, -Vector3.zAxis)
	end
	bar(band, chest, 0, 0.04, 0.035)
	buckle(trim, chest[5] * CFrame.new(0, -0.012, 0), Vector2.new(0.055, 0.07))
	return band, centred(band), trim, centred(trim)
end

return Build
