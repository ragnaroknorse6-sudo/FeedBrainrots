local fs, roblox, serde = require("@lune/fs"), require("@lune/roblox"), require("@lune/serde")
local I, CF, V3 = roblox.Instance, roblox.CFrame, roblox.Vector3
local data = serde.decode("json", fs.readFile("clips.json"))
local place = roblox.deserializePlace(fs.readFile("DrakinoImport.rbxlx"))
local ws, rs = place:GetService("Workspace"), place:GetService("ReplicatedStorage")
-- Blender bone space -> Roblox bone space: a half turn about the bone's own length
local function cf(t) return CF.new(-t[1], t[2], -t[3], -t[4], t[5], -t[6], t[7]) end
local plant = require("./plant")
local worst, checked = 0, 0
local models = I.new("Folder") models.Name = "Models" models.Parent = rs
local clips = I.new("Folder") clips.Name = "Clips" clips.Parent = rs
for _, label in {"Egg", "Baby", "Grown", "Apex"} do
	local s, m = data[label], ws:FindFirstChild("LunarDrakino_" .. label)
	local bones = {}
	for _, d in m:GetDescendants() do if d.ClassName == "Bone" then bones[d.Name] = d end end
	for name, rest in s.rest do
		local b = assert(bones[name], label .. " lacks " .. name)
		if s.parent[name] then
			local a, e = {b.CFrame:GetComponents()}, {cf(rest):GetComponents()}
			for i = 1, 12 do worst = math.max(worst, math.abs(a[i] - e[i])) end
			assert(b.Parent.Name == s.parent[name], name)
		end
		checked += 1
	end
	for name, a in s.atts do
		local b = I.new("Bone") b.Name = name b.CFrame = cf(a.cf) b.Parent = bones[a.bone]
	end
	for _, d in m:GetDescendants() do
		if d.ClassName == "Motor6D" and d.Part0 == d.Part1 then
			local r = m:FindFirstChild("RootPart")
			if r then d.Part0 = r d.C0 = r.CFrame:Inverse() * d.Part1.CFrame d.C1 = CF.new() d.Name = "BodyMotor6D" else d:Destroy() end
		end
	end
	local junk = m:FindFirstChild("InitialPoses") if junk then junk:Destroy() end
	local rootName = bones.RootBone.Parent.Name
	-- a fresh Model leaves the importer's reserved attribute behind
	local clean = I.new("Model") clean.Name = "LunarDrakino_" .. label
	for _, c in m:GetChildren() do c.Parent = clean end
	m:Destroy() clean.Parent = models
	-- floating parts ride a bone: halo with the head, ring with the chest
	local riders = {}
	if label == "Apex" then for _, d in clean:GetDescendants() do if d.ClassName == "Motor6D" then
		local bone = ({HeadHalo = "HeadBone", OrbitRing = "SpineBone"})[d.Part1.Name]
		if bone then riders[d.Part1.Name] = {bone = bone, c0 = d.C0} end
	end end end
	local function world(f, name)
		local own = bones[name].CFrame if f then own = own * f[name] end
		return if s.parent[name] then world(f, s.parent[name]) * own else own
	end
	local folder = I.new("Folder") folder.Name = label folder.Parent = clips
	for clip, c in s.clips do
		local ks = I.new("KeyframeSequence") ks.Name = clip ks.Loop = c.loop
		ks.Priority = roblox.Enum.AnimationPriority[if clip:find("Idle") then "Idle" elseif clip == "Walk" or clip == "Run" then "Movement" else "Action"]
		local frames, n = {}, #c.frames
		local fix = if label ~= "Egg" then plant(s, cf) else nil
		local b0, a0, jump = 0, 0, 0
		local was, prev = 0, nil
		for i, raw in c.frames do
			for _, bone in {"LeftFrontLeg","RightFrontLeg","LeftFrontFoot","RightFrontFoot"} do if prev and raw[bone] then
				local _, ang = (cf(prev[bone]):Inverse() * cf(raw[bone])):ToAxisAngle() ang = math.abs(ang) if ang > math.pi then ang = 2 * math.pi - ang end
				was = math.max(was, math.deg(ang)) end end prev = raw
			local f = {} for bone, t in raw do f[bone] = cf(t) end
			if fix then local b, a = fix(f, clip == "Run" or clip == "Happy") b0, a0 = math.min(b0, b), math.min(a0, a) end
			if i > 1 then for bone, t in f do
				local _, ang = (frames[i - 1][bone]:Inverse() * t):ToAxisAngle() ang = math.abs(ang) if ang > math.pi then ang = 2 * math.pi - ang end if bone:find("Front") then jump = math.max(jump, math.deg(ang)) end end end
			frames[i] = f
		end
		if fix then print(label, clip, string.format("paw depth %.2f -> %.2f, front leg turn per frame %.0f (was %.0f) deg", b0, a0, jump, was)) end
		if c.loop then table.insert(frames, frames[1]) end
		for i, f in frames do
			local k = I.new("Keyframe") k.Time = (i - 1) / 30 k.Name = "Keyframe"
			local top = I.new("Pose") top.Name = rootName top.Weight = 0 top.Parent = k
			local made = {}
			local function make(name)
				if made[name] then return made[name] end
				local p = I.new("Pose") p.Name = name p.CFrame = f[name] p.Weight = 1
				p.Parent = if s.parent[name] then make(s.parent[name]) else top
				made[name] = p return p
			end
			for name in s.rest do make(name) end
			for part, r in riders do
				local p = I.new("Pose") p.Name = part p.Weight = 1
				p.CFrame = r.c0:Inverse() * (world(f, r.bone) * world(nil, r.bone):Inverse()) * r.c0
				p.Parent = top
			end
			for mark, at in c.markers do if at - c.first + 1 == i and i <= n then
				local mk = I.new("KeyframeMarker") mk.Name = mark mk.Value = "" mk.Parent = k end end
			k.Parent = ks
		end
		ks.Parent = folder
	end
end
print("bones checked", checked, "largest rest difference", worst)
fs.writeFile("DrakinoRig.rbxl", roblox.serializePlace(place))
