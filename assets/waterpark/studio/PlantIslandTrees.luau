--!strict
-- Puts the waterpark's trees where the main and floating islands' own trees stand. Run in Studio (Edit);
-- safe to run again. The old trees are one mesh per island: they are hidden, not deleted.
-- To undo: destroy every "WaterparkTrees" model and set the hidden parts' Transparency back to 0
-- (they carry the attribute "HiddenByTrees").
local AssetService = game:GetService("AssetService")
local NAME, HIDDEN = "WaterparkTrees", "HiddenByTrees"
local LEAST = 60 -- a trunk has at least this many points; branches have fewer
local LEAVES = 5 -- the old leaves stood this far over the trunk, in the mesh's own units
local FOOT = 0.15 -- the lowest share of a trunk is its foot

type Kind = { trunk: MeshPart, crown: MeshPart, rise: CFrame, low: number, tall: number }
type Tree = { at: Vector3, tall: number }

local park = (workspace :: any).Waterpark.WP_EXPANSION_PLANTING
local function kind(letter: string): Kind
	for _, crown in park:GetChildren() do
		local n = string.match(crown.Name, "TREE_V02_" .. letter .. "_CROWN_(%d+)$")
		local trunk = n
			and park:FindFirstChild("WATERPARK_ENV_TREE_V02_" .. letter .. "_TRUNK_" .. n)
		if trunk then
			local rise = trunk.CFrame:ToObjectSpace(crown.CFrame)
			local low = trunk.Size.Y / 2
			return {
				trunk = trunk,
				crown = crown,
				rise = rise,
				low = low,
				tall = low + rise.Y + crown.Size.Y / 2,
			}
		end
	end
	error("no tree " .. letter)
end
local kinds = { kind("A"), kind("A"), kind("B") }

-- Every trunk in a mesh: joins the triangles that touch, then keeps the big pieces
local known: { [string]: { Tree } } = {}
local function trees(part: MeshPart): { Tree }
	if known[part.MeshId] then
		return known[part.MeshId]
	end
	local mesh = AssetService:CreateEditableMeshAsync(part.MeshContent)
	local parent: { [number]: number } = {}
	local function root(v: number): number
		while parent[v] ~= v do
			parent[v] = parent[parent[v]]
			v = parent[v]
		end
		return v
	end
	local first: { [string]: number }, place: { [number]: Vector3 } = {}, {}
	local points = mesh:GetVertices()
	for _, v in points do
		local p = mesh:GetPosition(v)
		place[v] = p
		local key = string.format("%.3f,%.3f,%.3f", p.X, p.Y, p.Z)
		first[key] = first[key] or v
		parent[v] = first[key]
	end
	for _, face in mesh:GetFaces() do
		local corners = mesh:GetFaceVertices(face)
		for i = 2, #corners do
			parent[root(corners[i])] = root(corners[1])
		end
	end
	local groups: { [number]: { Vector3 } } = {}
	for _, v in points do
		local r = root(v)
		groups[r] = groups[r] or {}
		table.insert(groups[r], place[v])
	end
	mesh:Destroy()
	local found: { Tree } = {}
	for _, group in groups do
		if #group < LEAST then
			continue
		end
		local low, high = math.huge, -math.huge
		for _, p in group do
			low, high = math.min(low, p.Y), math.max(high, p.Y)
		end
		local sum, n = Vector3.zero, 0
		for _, p in group do
			if p.Y < low + (high - low) * FOOT then
				sum, n = sum + p, n + 1
			end
		end
		local foot = sum / n
		table.insert(found, { at = Vector3.new(foot.X, low, foot.Z), tall = high - low + LEAVES })
	end
	table.sort(found, function(a, b)
		return a.at.X < b.at.X
	end)
	known[part.MeshId] = found
	return found
end

local function plant(trunks: MeshPart, far: boolean): number
	local island = trunks.Parent :: Instance
	local old = island:FindFirstChild(NAME)
	if old then
		old:Destroy()
	end
	local grove = Instance.new("Model")
	grove.Name = NAME
	local scale = trunks.Size / trunks.MeshSize
	local list = trees(trunks)
	for i, tree in list do
		local use = kinds[i % #kinds + 1]
		local size = tree.tall * scale.Y / use.tall
		local at = CFrame.new(trunks.CFrame * (tree.at * scale))
			* CFrame.Angles(0, i * 2.4, 0)
			* CFrame.new(0, use.low * size, 0)
		for _, from in { use.trunk, use.crown } do
			local new = from:Clone()
			new:ClearAllChildren()
			new.Name = if from == use.trunk then "Trunk" else "Crown"
			new.Size = from.Size * size
			new.CFrame = if from == use.trunk
				then at
				else at * CFrame.new(use.rise.Position * size) * use.rise.Rotation
			new.Anchored, new.CanCollide, new.CanTouch, new.CanQuery = true, false, false, false
			if far then
				new.CastShadow = false
				new.RenderFidelity = Enum.RenderFidelity.Performance
			end
			new.Parent = grove
		end
	end
	for _, part in island:GetChildren() do
		if
			part:IsA("MeshPart")
			and (
				part.Name:find("_Trunks$")
				or part.Name:find("_Leaves[ab]?$")
				or part.Name:find("_LeafCards[ab]?$")
			)
		then
			part.Transparency = 1
			part:SetAttribute(HIDDEN, true)
		end
	end
	grove.Parent = island
	return #list
end

local count, islands = 0, 0
for _, set in { (workspace :: any).World, (workspace :: any).Scenery } do
	for _, part in set:GetDescendants() do
		if part:IsA("MeshPart") and part.Name:find("_Trunks$") then
			count += plant(part, set.Name == "Scenery")
			islands += 1
			task.wait()
		end
	end
end
return `{count} trees on {islands} islands`
