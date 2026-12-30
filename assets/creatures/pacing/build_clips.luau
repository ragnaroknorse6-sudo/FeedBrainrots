-- Clip samples -> Clips.rbxm: Clips/<Creature>/<Stage>/<KeyframeSequence>, 60 FPS, frames dropped where Roblox's own blending gives the same pose.
-- lune run build_clips.luau <folder with <Creature>.json> <LunarDrakino_Apex.rbxm> <out.rbxm>
local fs, process, roblox, serde =
	require("@lune/fs"), require("@lune/process"), require("@lune/roblox"), require("@lune/serde")
local plant = require("./plant")
local I, CF = roblox.Instance, roblox.CFrame
local src, apexFile, out = process.args[1], process.args[2], process.args[3]
-- Blender bone space -> Roblox bone space: a half turn about the bone's own length
local function cf(t)
	return CF.new(-t[1], t[2], -t[3], -t[4], t[5], -t[6], t[7])
end
-- Drakino Apex: the halo rides the head and the ring rides the chest through joints, not skin
local riders = {}
for _, d in roblox.deserializeModel(fs.readFile(apexFile))[1]:GetDescendants() do
	if d.ClassName == "Motor6D" then
		local bone = ({ HeadHalo = "HeadBone", OrbitRing = "SpineBone" })[d.Part1.Name]
		if bone then
			riders[d.Part1.Name] = { bone = bone, c0 = d.C0 }
		end
	end
end
local function near(a, b, c) -- is b the halfway pose of a and c?
	for bone, t in b do
		local m = a[bone]:Lerp(c[bone], 0.5)
		if (m.Position - t.Position).Magnitude > 0.004 then
			return false
		end
		if
			(m.LookVector - t.LookVector).Magnitude > 0.005
			or (m.UpVector - t.UpVector).Magnitude > 0.005
		then
			return false
		end
	end
	return true
end
local root = I.new("Folder")
root.Name = "Clips"
for _, who in { "Cometclaw", "OrreryForgemaster", "LunarDrakino" } do
	local data = serde.decode("json", fs.readFile(src .. "/" .. who .. ".json"))
	local folder = I.new("Folder")
	folder.Name = who
	folder.Parent = root
	for _, label in { "Egg", "Baby", "Grown", "Apex" } do
		local s = data[label]
		local stage = I.new("Folder")
		stage.Name = label
		stage.Parent = folder
		local info = I.new("StringValue")
		info.Name = "Atts"
		info.Parent = stage
		local atts, rest = {}, {}
		for n, a in s.atts do
			atts[n] = { a.bone, { cf(a.cf):GetComponents() } }
		end
		for n, t in s.rest do
			rest[n] = { s.parent[n] or "", { cf(t):GetComponents() } }
		end
		info.Value = serde.encode("json", { atts = atts, rest = rest })
		local fix = if who == "LunarDrakino" and label ~= "Egg" then plant(s, cf) else nil
		local ride = if who == "LunarDrakino" and label == "Apex" then riders else {}
		local restCf = {}
		for n, t in s.rest do
			restCf[n] = cf(t)
		end
		local function world(f, name)
			local own = if f then restCf[name] * f[name] else restCf[name]
			return if s.parent[name] then world(f, s.parent[name]) * own else own
		end
		local total, kept, deep = 0, 0, 0
		for clip, c in s.clips do
			local ks = I.new("KeyframeSequence")
			ks.Name = clip
			ks.Loop = c.loop
			ks.Priority = roblox.Enum.AnimationPriority[if clip:find("Idle")
				then "Idle"
				elseif clip == "Walk" or clip == "Run" then "Movement"
				else "Action"]
			local frames, mark = {}, {}
			for i, raw in c.frames do
				local f = {}
				for bone, t in raw do
					f[bone] = cf(t)
				end
				if fix then
					local _, after = fix(f, clip == "Run" or clip == "Happy")
					deep = math.min(deep, after)
				end
				frames[i] = f
			end
			if c.loop then
				table.insert(frames, frames[1])
			end
			for name, at in c.markers do
				mark[at - c.first + 1] = name
			end
			for i, f in frames do
				total += 1
				if
					i % 2 == 0
					and i < #frames
					and not mark[i]
					and near(frames[i - 1], f, frames[i + 1])
				then
					continue
				end
				kept += 1
				local k = I.new("Keyframe")
				k.Time = (i - 1) / 60
				k.Name = "Keyframe"
				local top = I.new("Pose")
				top.Name = "RootPart"
				top.Weight = 0
				top.Parent = k
				local made = {}
				local function make(name)
					if made[name] then
						return made[name]
					end
					local p = I.new("Pose")
					p.Name = name
					p.CFrame = f[name]
					p.Weight = 1
					p.Parent = if s.parent[name] then make(s.parent[name]) else top
					made[name] = p
					return p
				end
				for name in s.rest do
					make(name)
				end
				for part, r in ride do
					local p = I.new("Pose")
					p.Name = part
					p.Weight = 1
					p.CFrame = r.c0:Inverse()
						* (world(f, r.bone) * world(nil, r.bone):Inverse())
						* r.c0
					p.Parent = top
				end
				if mark[i] then
					local m = I.new("KeyframeMarker")
					m.Name = mark[i]
					m.Value = ""
					m.Parent = k
				end
				k.Parent = ks
			end
			ks.Parent = stage
		end
		print(who, label, "keys", kept, "of", total, "deepest paw", string.format("%.3f", deep))
	end
end
fs.writeFile(out, roblox.serializeModel({ root }))
