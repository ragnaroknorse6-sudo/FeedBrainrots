--!strict
-- The Arcane Shield's dome mesh (Config.LockShield.Mesh), for Studio's edit
-- mode: returns an EditableMesh to publish with AssetService:CreateAssetAsync.
-- A half ball, 2 wide and 1 tall. The inside faces come before the outside
-- ones so the far side is drawn behind the near side. UVs match make_textures.py.

local AssetService = game:GetService("AssetService")

local RINGS, SEGMENTS = 20, 64

return function(): EditableMesh
	local mesh = AssetService:CreateEditableMesh()
	for _, inside in { true, false } do
		local vertices: { { number } }, uvs: { { number } }, normals: { { number } } = {}, {}, {}
		for i = 0, RINGS do
			local polar = i / RINGS * math.pi / 2
			vertices[i], uvs[i], normals[i] = {}, {}, {}
			for j = 0, SEGMENTS - 1 do
				local turn = j / SEGMENTS * math.pi * 2
				local flat = Vector2.new(math.cos(turn), math.sin(turn))
				local out = Vector3.new(
					math.sin(polar) * flat.X,
					math.cos(polar),
					math.sin(polar) * flat.Y
				)
				vertices[i][j] = mesh:AddVertex(out)
				uvs[i][j] = mesh:AddUV(Vector2.new(0.5, 0.5) + flat * (i / RINGS * 0.5))
				normals[i][j] = mesh:AddNormal(if inside then -out else out)
			end
		end
		local function face(a: { number }, b: { number }, c: { number })
			local order = if inside then { a, c, b } else { a, b, c }
			local function corners(from: { { number } }): { number }
				local ids = {}
				for k, at in order do
					ids[k] = from[at[1]][at[2]]
				end
				return ids
			end
			local v = corners(vertices)
			local id = mesh:AddTriangle(v[1], v[2], v[3])
			mesh:SetFaceUVs(id, corners(uvs))
			mesh:SetFaceNormals(id, corners(normals))
		end
		for i = 0, RINGS - 1 do
			for j = 0, SEGMENTS - 1 do
				local k = (j + 1) % SEGMENTS
				face({ i, j }, { i + 1, k }, { i + 1, j })
				if i > 0 then
					face({ i, j }, { i, k }, { i + 1, k })
				end
			end
		end
	end
	return mesh
end
