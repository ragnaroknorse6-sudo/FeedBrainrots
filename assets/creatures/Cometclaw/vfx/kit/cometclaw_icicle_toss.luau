-- IcicleToss: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "IcicleToss", DURATION = 5.045}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:cc_flake", "sim:cc_frost", "sim:cc_frost__em", "sim:cc_ice", "sim:cc_ice__em", "sim:cc_splinter_2x2", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_paint_4x4", "sim:smoke_cel_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:cc_chunk_0", "sim:cc_chunk_1", "sim:cc_chunk_2", "sim:cc_spear", "sim:cc_spike_0", "sim:cc_spike_1", "sim:cc_spike_2", "sim:cc_spike_3", "sim:dome", "sim:plane"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[IcicleToss] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[IcicleToss] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[IcicleToss] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[IcicleToss] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[IcicleToss] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
  end
  return meshCache[uri] and meshCache[uri]:Clone() or Instance.new("Part")
end

function M.buildTemplate(assets, parent)
  local folder = Instance.new("Folder"); folder.Name = M.NAME
  local I = {}   -- instances in a table: big kits (a shrine, a giant spirit armour) passed Luau's 200-local limit as locals
  I[0] = Instance.new("ColorCorrectionEffect"); I[0].Name = "Grade"
  I[0]:SetAttribute("SimPath", "Grade")
  soft(I[0], "Enabled", true)
  I[0]:SetAttribute("InLighting", true)
  I[0].Parent = folder
  I[1] = Instance.new("Part"); I[1].Name = "Pull"
  I[1]:SetAttribute("SimPath", "Pull")
  soft(I[1], "CFrame", CFrame.new(0, 2.25, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(9.2, 9.2, 9.2))
  soft(I[1], "Transparency", 1)
  soft(I[1], "Shape", Enum.PartType.Ball)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("ParticleEmitter"); I[2].Name = "Pull"
  I[2]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[2], "Brightness", 4)
  soft(I[2], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[2], "Enabled", true)
  soft(I[2], "Lifetime", NumberRange.new(0.21, 0.3))
  soft(I[2], "LightEmission", 1)
  soft(I[2], "LightInfluence", 0)
  soft(I[2], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[2], "Rate", 143.05)
  soft(I[2], "Rotation", NumberRange.new(90, 90))
  soft(I[2], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[2], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[2], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[2], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[2], "Speed", NumberRange.new(13.5753, 18.3267))
  soft(I[2], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[2].Texture = tex(assets, "sim:spark_needle")
  I[2].Rate = 143.05
  I[2].Parent = I[1]
  I[3] = Instance.new("Part"); I[3].Name = "Suck0"
  I[3]:SetAttribute("SimPath", "Suck0")
  soft(I[3], "CFrame", CFrame.new(3.947, 0.5, -1.864, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[3], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[3], "Transparency", 1)
  I[3].Anchored = true; I[3].CanCollide = false; I[3].CanQuery = false; I[3].CanTouch = false; I[3].CastShadow = false
  I[3].Parent = folder
  I[4] = Instance.new("Attachment"); I[4].Name = "T0"
  I[4]:SetAttribute("SimPath", "Suck0.T0")
  soft(I[4], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[4].Parent = I[3]
  I[5] = Instance.new("Attachment"); I[5].Name = "T1"
  I[5]:SetAttribute("SimPath", "Suck0.T1")
  soft(I[5], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[5].Parent = I[3]
  I[6] = Instance.new("Trail"); I[6].Name = "Trail"
  I[6]:SetAttribute("SimPath", "Suck0.Trail")
  soft(I[6], "Brightness", 4)
  soft(I[6], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[6], "Enabled", true)
  soft(I[6], "FaceCamera", true)
  soft(I[6], "Lifetime", 0.465)
  soft(I[6], "LightEmission", 0.3)
  soft(I[6], "LightInfluence", 0)
  soft(I[6], "MinLength", 0.05)
  I[6].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[6], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[6], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[6].Parent = I[3]
  I[7] = Instance.new("Part"); I[7].Name = "Suck1"
  I[7]:SetAttribute("SimPath", "Suck1")
  soft(I[7], "CFrame", CFrame.new(-3.217, 0.5, -0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[7], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[7], "Transparency", 1)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("Attachment"); I[8].Name = "T0"
  I[8]:SetAttribute("SimPath", "Suck1.T0")
  soft(I[8], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[8].Parent = I[7]
  I[9] = Instance.new("Attachment"); I[9].Name = "T1"
  I[9]:SetAttribute("SimPath", "Suck1.T1")
  soft(I[9], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[9].Parent = I[7]
  I[10] = Instance.new("Trail"); I[10].Name = "Trail"
  I[10]:SetAttribute("SimPath", "Suck1.Trail")
  soft(I[10], "Brightness", 4)
  soft(I[10], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[10], "Enabled", true)
  soft(I[10], "FaceCamera", true)
  soft(I[10], "Lifetime", 0.465)
  soft(I[10], "LightEmission", 0.3)
  soft(I[10], "LightInfluence", 0)
  soft(I[10], "MinLength", 0.05)
  I[10].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[10], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[10], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[10].Parent = I[7]
  I[11] = Instance.new("Part"); I[11].Name = "Suck2"
  I[11]:SetAttribute("SimPath", "Suck2")
  soft(I[11], "CFrame", CFrame.new(-0.729, 0.5, -7.436, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[11], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[11], "Transparency", 1)
  I[11].Anchored = true; I[11].CanCollide = false; I[11].CanQuery = false; I[11].CanTouch = false; I[11].CastShadow = false
  I[11].Parent = folder
  I[12] = Instance.new("Attachment"); I[12].Name = "T0"
  I[12]:SetAttribute("SimPath", "Suck2.T0")
  soft(I[12], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[12].Parent = I[11]
  I[13] = Instance.new("Attachment"); I[13].Name = "T1"
  I[13]:SetAttribute("SimPath", "Suck2.T1")
  soft(I[13], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[13].Parent = I[11]
  I[14] = Instance.new("Trail"); I[14].Name = "Trail"
  I[14]:SetAttribute("SimPath", "Suck2.Trail")
  soft(I[14], "Brightness", 4)
  soft(I[14], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[14], "Enabled", true)
  soft(I[14], "FaceCamera", true)
  soft(I[14], "Lifetime", 0.465)
  soft(I[14], "LightEmission", 0.3)
  soft(I[14], "LightInfluence", 0)
  soft(I[14], "MinLength", 0.05)
  I[14].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[14], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[14], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[14].Parent = I[11]
  I[15] = meshPart(assets, "sim:plane"); I[15].Name = "Stand0"
  I[15]:SetAttribute("SimPath", "Stand0")
  soft(I[15], "CFrame", CFrame.new(0, 0.22, -0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[15], "Size", Vector3.new(1.32, 0.05, 1.32))
  soft(I[15], "Color", Color3.new(1, 1, 1))
  soft(I[15], "Material", Enum.Material.SmoothPlastic)
  soft(I[15], "Transparency", 1)
  pcall(function() I[15].DoubleSided = true end)
  I[15].Anchored = true; I[15].CanCollide = false; I[15].CanQuery = false; I[15].CanTouch = false; I[15].CastShadow = false
  I[15].Parent = folder
  I[16] = Instance.new("SurfaceAppearance"); I[16].Name = "Look"
  I[16]:SetAttribute("SimPath", "Stand0.Look")
  soft(I[16], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[16], "Color", Color3.new(0.16, 0.68, 1))
  I[16].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[16], tex(assets, "sim:cc_frost__em"))
  soft(I[16], "EmissiveStrength", 1.6)
  soft(I[16], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[16].Parent = I[15]
  I[17] = meshPart(assets, "sim:plane"); I[17].Name = "Stand1"
  I[17]:SetAttribute("SimPath", "Stand1")
  soft(I[17], "CFrame", CFrame.new(0, 0.245, -0.6, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[17], "Size", Vector3.new(0.9768, 0.05, 0.9768))
  soft(I[17], "Color", Color3.new(1, 1, 1))
  soft(I[17], "Material", Enum.Material.SmoothPlastic)
  soft(I[17], "Transparency", 1)
  pcall(function() I[17].DoubleSided = true end)
  I[17].Anchored = true; I[17].CanCollide = false; I[17].CanQuery = false; I[17].CanTouch = false; I[17].CastShadow = false
  I[17].Parent = folder
  I[18] = Instance.new("SurfaceAppearance"); I[18].Name = "Look"
  I[18]:SetAttribute("SimPath", "Stand1.Look")
  soft(I[18], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[18], "Color", Color3.new(0.68, 0.93, 1))
  I[18].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[18], tex(assets, "sim:cc_frost__em"))
  soft(I[18], "EmissiveStrength", 2.1)
  soft(I[18], "EmissiveTint", Color3.new(0.68, 0.93, 1))
  I[18].Parent = I[17]
  I[19] = meshPart(assets, "sim:plane"); I[19].Name = "Stand2"
  I[19]:SetAttribute("SimPath", "Stand2")
  soft(I[19], "CFrame", CFrame.new(0, 0.27, -0.6, -0.6947, 0, 0.7193, 0, 1, 0, -0.7193, 0, -0.6947))
  soft(I[19], "Size", Vector3.new(1.518, 0.05, 1.518))
  soft(I[19], "Color", Color3.new(1, 1, 1))
  soft(I[19], "Material", Enum.Material.SmoothPlastic)
  soft(I[19], "Transparency", 1)
  pcall(function() I[19].DoubleSided = true end)
  I[19].Anchored = true; I[19].CanCollide = false; I[19].CanQuery = false; I[19].CanTouch = false; I[19].CastShadow = false
  I[19].Parent = folder
  I[20] = Instance.new("SurfaceAppearance"); I[20].Name = "Look"
  I[20]:SetAttribute("SimPath", "Stand2.Look")
  soft(I[20], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[20], "Color", Color3.new(0.05, 0.3, 1))
  I[20].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[20], tex(assets, "sim:glow_falloff__em"))
  soft(I[20], "EmissiveStrength", 1.5)
  soft(I[20], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[20].Parent = I[19]
  I[21] = Instance.new("Part"); I[21].Name = "Seed"
  I[21]:SetAttribute("SimPath", "Seed")
  soft(I[21], "CFrame", CFrame.new(0, 2.25, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[21], "Size", Vector3.new(1, 1, 1))
  soft(I[21], "Transparency", 1)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = Instance.new("Attachment"); I[22].Name = "A"
  I[22]:SetAttribute("SimPath", "Seed.A")
  soft(I[22], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[22].Parent = I[21]
  I[23] = Instance.new("ParticleEmitter"); I[23].Name = "Core"
  I[23]:SetAttribute("SimPath", "Seed.A.Core")
  soft(I[23], "Brightness", 1.7)
  soft(I[23], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[23], "Enabled", true)
  soft(I[23], "Lifetime", NumberRange.new(0.12, 0.12))
  soft(I[23], "LightEmission", 1)
  soft(I[23], "LightInfluence", 0)
  soft(I[23], "Rate", 0)
  soft(I[23], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.3, 0), NumberSequenceKeypoint.new(1, 1.8, 0)}))
  soft(I[23], "Speed", NumberRange.new(0, 0))
  I[23].Texture = tex(assets, "sim:glow_soft")
  I[23].Rate = 0
  I[23].Parent = I[22]
  I[24] = Instance.new("ParticleEmitter"); I[24].Name = "Flake"
  I[24]:SetAttribute("SimPath", "Seed.A.Flake")
  soft(I[24], "Brightness", 5)
  soft(I[24], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))}))
  soft(I[24], "Enabled", true)
  soft(I[24], "Lifetime", NumberRange.new(0.12, 0.12))
  soft(I[24], "LightEmission", 0.5)
  soft(I[24], "LightInfluence", 0)
  soft(I[24], "Rate", 0)
  soft(I[24], "Rotation", NumberRange.new(0, 60))
  soft(I[24], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.2, 0), NumberSequenceKeypoint.new(1, 1.3, 0)}))
  soft(I[24], "Speed", NumberRange.new(0, 0))
  I[24].Texture = tex(assets, "sim:cc_flake")
  soft(I[24], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[24], "ZOffset", 1)
  I[24].Rate = 0
  I[24].Parent = I[22]
  I[25] = meshPart(assets, "sim:cc_spear"); I[25].Name = "Spear"
  I[25]:SetAttribute("SimPath", "Spear")
  soft(I[25], "CFrame", CFrame.new(0, 2.25, -3.3, 1, 0, 0, 0, 0, 1, 0, -1, 0))
  soft(I[25], "Size", Vector3.new(0.1002, 0.38, 0.1106))
  soft(I[25], "Color", Color3.new(1, 1, 1))
  soft(I[25], "Material", Enum.Material.SmoothPlastic)
  soft(I[25], "Transparency", 1)
  pcall(function() I[25].DoubleSided = true end)
  I[25].Anchored = true; I[25].CanCollide = false; I[25].CanQuery = false; I[25].CanTouch = false; I[25].CastShadow = false
  I[25].Parent = folder
  I[26] = Instance.new("SurfaceAppearance"); I[26].Name = "Look"
  I[26]:SetAttribute("SimPath", "Spear.Look")
  soft(I[26], "Color", Color3.new(0.86, 0.93, 1))
  I[26].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[26], tex(assets, "sim:cc_ice__em"))
  soft(I[26], "EmissiveStrength", 1.5)
  soft(I[26], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[26].Parent = I[25]
  I[27] = Instance.new("Attachment"); I[27].Name = "T0"
  I[27]:SetAttribute("SimPath", "Spear.T0")
  soft(I[27], "CFrame", CFrame.new(0, 1.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[27].Parent = I[25]
  I[28] = Instance.new("Attachment"); I[28].Name = "T1"
  I[28]:SetAttribute("SimPath", "Spear.T1")
  soft(I[28], "CFrame", CFrame.new(0, -1.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[28].Parent = I[25]
  I[29] = Instance.new("Trail"); I[29].Name = "Trail"
  I[29]:SetAttribute("SimPath", "Spear.Trail")
  soft(I[29], "Brightness", 5)
  soft(I[29], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[29], "Enabled", true)
  soft(I[29], "FaceCamera", true)
  soft(I[29], "Lifetime", 0.452)
  soft(I[29], "LightEmission", 0.3)
  soft(I[29], "LightInfluence", 0)
  soft(I[29], "MinLength", 0.05)
  I[29].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[29], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[29], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[29].Parent = I[25]
  I[30] = Instance.new("ParticleEmitter"); I[30].Name = "Tail"
  I[30]:SetAttribute("SimPath", "Spear.Tail")
  soft(I[30], "Brightness", 6)
  soft(I[30], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.2, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[30], "Enabled", true)
  soft(I[30], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[30], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[30], "FlipbookBlendFrames", false)
  soft(I[30], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[30], "LightInfluence", 0)
  soft(I[30], "Rate", 0)
  soft(I[30], "Rotation", NumberRange.new(0, 360))
  soft(I[30], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[30], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0.2), NumberSequenceKeypoint.new(0.4, 0.75, 0.2), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[30], "Speed", NumberRange.new(0.7378, 3.6889))
  I[30].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[30], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.15, 0), NumberSequenceKeypoint.new(0.6, 0.45, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[30], "ZOffset", -3)
  I[30].Rate = 0
  I[30].Parent = I[25]
  I[31] = Instance.new("ParticleEmitter"); I[31].Name = "Shed"
  I[31]:SetAttribute("SimPath", "Spear.Shed")
  soft(I[31], "Acceleration", Vector3.new(0, -7.318, 0))
  soft(I[31], "Brightness", 6)
  soft(I[31], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[31], "Enabled", true)
  soft(I[31], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[31], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[31], "FlipbookStartRandom", true)
  soft(I[31], "Lifetime", NumberRange.new(0.6, 1.2))
  soft(I[31], "LightInfluence", 0)
  soft(I[31], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[31], "Rate", 0)
  soft(I[31], "Rotation", NumberRange.new(90, 90))
  soft(I[31], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[31], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[31], "Speed", NumberRange.new(2.9512, 10.329))
  I[31].Texture = tex(assets, "sim:cc_splinter_2x2")
  I[31].Rate = 0
  I[31].Parent = I[25]
  I[32] = Instance.new("Part"); I[32].Name = "Form"
  I[32]:SetAttribute("SimPath", "Form")
  soft(I[32], "CFrame", CFrame.new(0, 2.25, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[32], "Size", Vector3.new(0.352, 0.352, 0.352))
  soft(I[32], "Transparency", 1)
  soft(I[32], "Shape", Enum.PartType.Ball)
  I[32].Anchored = true; I[32].CanCollide = false; I[32].CanQuery = false; I[32].CanTouch = false; I[32].CastShadow = false
  I[32].Parent = folder
  I[33] = Instance.new("Attachment"); I[33].Name = "A"
  I[33]:SetAttribute("SimPath", "Form.A")
  soft(I[33], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[33].Parent = I[32]
  I[34] = Instance.new("ParticleEmitter"); I[34].Name = "Flash"
  I[34]:SetAttribute("SimPath", "Form.A.Flash")
  soft(I[34], "Brightness", 4)
  soft(I[34], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[34], "Enabled", true)
  soft(I[34], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[34], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[34], "FlipbookStartRandom", true)
  soft(I[34], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[34], "LightEmission", 1)
  soft(I[34], "LightInfluence", 0)
  soft(I[34], "Rate", 0)
  soft(I[34], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55, 0), NumberSequenceKeypoint.new(1, 0.99, 0)}))
  soft(I[34], "Speed", NumberRange.new(0, 0))
  I[34].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[34], "ZOffset", 6)
  I[34].Rate = 0
  I[34].Parent = I[33]
  I[35] = Instance.new("ParticleEmitter"); I[35].Name = "Star"
  I[35]:SetAttribute("SimPath", "Form.A.Star")
  soft(I[35], "Brightness", 7)
  soft(I[35], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[35], "Enabled", true)
  soft(I[35], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[35], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[35], "FlipbookBlendFrames", false)
  soft(I[35], "Lifetime", NumberRange.new(0.51, 0.51))
  soft(I[35], "LightInfluence", 0)
  soft(I[35], "Rate", 0)
  soft(I[35], "Rotation", NumberRange.new(0, 360))
  soft(I[35], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.66, 0), NumberSequenceKeypoint.new(1, 1.65, 0)}))
  soft(I[35], "Speed", NumberRange.new(0, 0))
  I[35].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[35], "ZOffset", 3)
  I[35].Rate = 0
  I[35].Parent = I[33]
  I[36] = Instance.new("ParticleEmitter"); I[36].Name = "Dark"
  I[36]:SetAttribute("SimPath", "Form.A.Dark")
  soft(I[36], "Brightness", 3)
  soft(I[36], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[36], "Enabled", true)
  soft(I[36], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[36], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[36], "FlipbookBlendFrames", false)
  soft(I[36], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[36], "LightInfluence", 0)
  soft(I[36], "Rate", 0)
  soft(I[36], "Rotation", NumberRange.new(0, 360))
  soft(I[36], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.88, 0), NumberSequenceKeypoint.new(1, 1.925, 0)}))
  soft(I[36], "Speed", NumberRange.new(0, 0))
  I[36].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[36], "ZOffset", 0.5)
  I[36].Rate = 0
  I[36].Parent = I[33]
  I[37] = Instance.new("ParticleEmitter"); I[37].Name = "Needles"
  I[37]:SetAttribute("SimPath", "Form.Needles")
  soft(I[37], "Brightness", 4.5)
  soft(I[37], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[37], "Drag", 3.689)
  soft(I[37], "Enabled", true)
  soft(I[37], "Lifetime", NumberRange.new(0.3, 0.675))
  soft(I[37], "LightEmission", 0.5)
  soft(I[37], "LightInfluence", 0)
  soft(I[37], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[37], "Rate", 0)
  soft(I[37], "Rotation", NumberRange.new(90, 90))
  soft(I[37], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[37], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.275, 0.099), NumberSequenceKeypoint.new(0.6, 0.187, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[37], "Speed", NumberRange.new(6.8172, 13.6343))
  soft(I[37], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[37].Texture = tex(assets, "sim:spark_needle")
  soft(I[37], "ZOffset", 2)
  I[37].Rate = 0
  I[37].Parent = I[32]
  I[38] = Instance.new("ParticleEmitter"); I[38].Name = "Slivers"
  I[38]:SetAttribute("SimPath", "Form.Slivers")
  soft(I[38], "Acceleration", Vector3.new(0, -19.863, 0))
  soft(I[38], "Brightness", 6)
  soft(I[38], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[38], "Drag", 1.771)
  soft(I[38], "Enabled", true)
  soft(I[38], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[38], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[38], "FlipbookStartRandom", true)
  soft(I[38], "Lifetime", NumberRange.new(0.675, 1.35))
  soft(I[38], "LightInfluence", 0)
  soft(I[38], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[38], "Rate", 0)
  soft(I[38], "Rotation", NumberRange.new(90, 90))
  soft(I[38], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[38], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.055, 0), NumberSequenceKeypoint.new(0.12, 0.187, 0.077), NumberSequenceKeypoint.new(0.7, 0.154, 0.055), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[38], "Speed", NumberRange.new(3.2463, 8.4403))
  I[38].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[38], "ZOffset", 2.5)
  I[38].Rate = 0
  I[38].Parent = I[32]
  I[39] = Instance.new("ParticleEmitter"); I[39].Name = "Mist"
  I[39]:SetAttribute("SimPath", "Form.Mist")
  soft(I[39], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[39], "Brightness", 4)
  soft(I[39], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[39], "Drag", 2.213)
  soft(I[39], "Enabled", true)
  soft(I[39], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[39], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[39], "FlipbookBlendFrames", false)
  soft(I[39], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[39], "LightInfluence", 0.1)
  soft(I[39], "Rate", 0)
  soft(I[39], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[39], "Rotation", NumberRange.new(0, 360))
  soft(I[39], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[39], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.198, 0), NumberSequenceKeypoint.new(1, 0.66, 0.154)}))
  soft(I[39], "Speed", NumberRange.new(0.9739, 2.597))
  I[39].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[39], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[39], "ZOffset", -1)
  I[39].Rate = 0
  I[39].Parent = I[32]
  I[40] = Instance.new("Part"); I[40].Name = "FormSky"
  I[40]:SetAttribute("SimPath", "FormSky")
  soft(I[40], "CFrame", CFrame.new(0, 2.25, -3.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[40], "Size", Vector3.new(1, 1, 1))
  soft(I[40], "Transparency", 1)
  I[40].Anchored = true; I[40].CanCollide = false; I[40].CanQuery = false; I[40].CanTouch = false; I[40].CastShadow = false
  I[40].Parent = folder
  I[41] = Instance.new("Attachment"); I[41].Name = "A"
  I[41]:SetAttribute("SimPath", "FormSky.A")
  soft(I[41], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[41].Parent = I[40]
  I[42] = Instance.new("ParticleEmitter"); I[42].Name = "Up"
  I[42]:SetAttribute("SimPath", "FormSky.A.Up")
  soft(I[42], "Acceleration", Vector3.new(0, -31.362, 0))
  soft(I[42], "Brightness", 6)
  soft(I[42], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[42], "Drag", 1.18)
  soft(I[42], "Enabled", true)
  soft(I[42], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[42], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[42], "FlipbookStartRandom", true)
  soft(I[42], "Lifetime", NumberRange.new(0.9, 1.725))
  soft(I[42], "LightInfluence", 0)
  soft(I[42], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[42], "Rate", 0)
  soft(I[42], "Rotation", NumberRange.new(90, 90))
  soft(I[42], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.044, 0), NumberSequenceKeypoint.new(0.15, 0.165, 0.066), NumberSequenceKeypoint.new(0.7, 0.121, 0.044), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[42], "Speed", NumberRange.new(5.5187, 11.3619))
  soft(I[42], "SpreadAngle", Vector2.new(42, 42))
  I[42].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[42], "ZOffset", 1)
  I[42].Rate = 0
  I[42].Parent = I[41]
  I[43] = Instance.new("ParticleEmitter"); I[43].Name = "Glitter"
  I[43]:SetAttribute("SimPath", "FormSky.A.Glitter")
  soft(I[43], "Acceleration", Vector3.new(0, -13.59, 0))
  soft(I[43], "Brightness", 4)
  soft(I[43], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[43], "Drag", 1.18)
  soft(I[43], "Enabled", true)
  soft(I[43], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[43], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[43], "FlipbookStartRandom", true)
  soft(I[43], "Lifetime", NumberRange.new(1.05, 2.25))
  soft(I[43], "LightEmission", 1)
  soft(I[43], "LightInfluence", 0)
  soft(I[43], "Rate", 0)
  soft(I[43], "RotSpeed", NumberRange.new(-133.3333, 133.3333))
  soft(I[43], "Rotation", NumberRange.new(0, 360))
  soft(I[43], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.077, 0.0275), NumberSequenceKeypoint.new(0.7, 0.044, 0.0165), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[43], "Speed", NumberRange.new(2.2724, 6.4925))
  soft(I[43], "SpreadAngle", Vector2.new(70, 70))
  I[43].Texture = tex(assets, "sim:impact_star4_2x2")
  I[43].Rate = 0
  I[43].Parent = I[41]
  I[44] = Instance.new("Part"); I[44].Name = "Fire"
  I[44]:SetAttribute("SimPath", "Fire")
  soft(I[44], "CFrame", CFrame.new(0, 2.5, -2.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[44], "Size", Vector3.new(0.96, 0.96, 0.96))
  soft(I[44], "Transparency", 1)
  soft(I[44], "Shape", Enum.PartType.Ball)
  I[44].Anchored = true; I[44].CanCollide = false; I[44].CanQuery = false; I[44].CanTouch = false; I[44].CastShadow = false
  I[44].Parent = folder
  I[45] = Instance.new("Attachment"); I[45].Name = "A"
  I[45]:SetAttribute("SimPath", "Fire.A")
  soft(I[45], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[45].Parent = I[44]
  I[46] = Instance.new("ParticleEmitter"); I[46].Name = "Flash"
  I[46]:SetAttribute("SimPath", "Fire.A.Flash")
  soft(I[46], "Brightness", 4)
  soft(I[46], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[46], "Enabled", true)
  soft(I[46], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[46], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[46], "FlipbookStartRandom", true)
  soft(I[46], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[46], "LightEmission", 1)
  soft(I[46], "LightInfluence", 0)
  soft(I[46], "Rate", 0)
  soft(I[46], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 2.7, 0)}))
  soft(I[46], "Speed", NumberRange.new(0, 0))
  I[46].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[46], "ZOffset", 6)
  I[46].Rate = 0
  I[46].Parent = I[45]
  I[47] = Instance.new("ParticleEmitter"); I[47].Name = "Star"
  I[47]:SetAttribute("SimPath", "Fire.A.Star")
  soft(I[47], "Brightness", 7)
  soft(I[47], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[47], "Enabled", true)
  soft(I[47], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[47], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[47], "FlipbookBlendFrames", false)
  soft(I[47], "Lifetime", NumberRange.new(0.51, 0.51))
  soft(I[47], "LightInfluence", 0)
  soft(I[47], "Rate", 0)
  soft(I[47], "Rotation", NumberRange.new(0, 360))
  soft(I[47], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[47], "Speed", NumberRange.new(0, 0))
  I[47].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[47], "ZOffset", 3)
  I[47].Rate = 0
  I[47].Parent = I[45]
  I[48] = Instance.new("ParticleEmitter"); I[48].Name = "Dark"
  I[48]:SetAttribute("SimPath", "Fire.A.Dark")
  soft(I[48], "Brightness", 3)
  soft(I[48], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[48], "Enabled", true)
  soft(I[48], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[48], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[48], "FlipbookBlendFrames", false)
  soft(I[48], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[48], "LightInfluence", 0)
  soft(I[48], "Rate", 0)
  soft(I[48], "Rotation", NumberRange.new(0, 360))
  soft(I[48], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.4, 0), NumberSequenceKeypoint.new(1, 5.25, 0)}))
  soft(I[48], "Speed", NumberRange.new(0, 0))
  I[48].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[48], "ZOffset", 0.5)
  I[48].Rate = 0
  I[48].Parent = I[45]
  I[49] = Instance.new("ParticleEmitter"); I[49].Name = "Needles"
  I[49]:SetAttribute("SimPath", "Fire.Needles")
  soft(I[49], "Brightness", 4.5)
  soft(I[49], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[49], "Drag", 3.689)
  soft(I[49], "Enabled", true)
  soft(I[49], "Lifetime", NumberRange.new(0.3, 0.675))
  soft(I[49], "LightEmission", 0.5)
  soft(I[49], "LightInfluence", 0)
  soft(I[49], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[49], "Rate", 0)
  soft(I[49], "Rotation", NumberRange.new(90, 90))
  soft(I[49], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[49], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.75, 0.27), NumberSequenceKeypoint.new(0.6, 0.51, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[49], "Speed", NumberRange.new(18.5923, 37.1845))
  soft(I[49], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[49].Texture = tex(assets, "sim:spark_needle")
  soft(I[49], "ZOffset", 2)
  I[49].Rate = 0
  I[49].Parent = I[44]
  I[50] = Instance.new("ParticleEmitter"); I[50].Name = "Slivers"
  I[50]:SetAttribute("SimPath", "Fire.Slivers")
  soft(I[50], "Acceleration", Vector3.new(0, -19.863, 0))
  soft(I[50], "Brightness", 6)
  soft(I[50], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[50], "Drag", 1.771)
  soft(I[50], "Enabled", true)
  soft(I[50], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[50], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[50], "FlipbookStartRandom", true)
  soft(I[50], "Lifetime", NumberRange.new(0.675, 1.35))
  soft(I[50], "LightInfluence", 0)
  soft(I[50], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[50], "Rate", 0)
  soft(I[50], "Rotation", NumberRange.new(90, 90))
  soft(I[50], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[50], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.15, 0), NumberSequenceKeypoint.new(0.12, 0.51, 0.21), NumberSequenceKeypoint.new(0.7, 0.42, 0.15), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[50], "Speed", NumberRange.new(8.8535, 23.019))
  I[50].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[50], "ZOffset", 2.5)
  I[50].Rate = 0
  I[50].Parent = I[44]
  I[51] = Instance.new("ParticleEmitter"); I[51].Name = "Mist"
  I[51]:SetAttribute("SimPath", "Fire.Mist")
  soft(I[51], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[51], "Brightness", 4)
  soft(I[51], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[51], "Drag", 2.213)
  soft(I[51], "Enabled", true)
  soft(I[51], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[51], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[51], "FlipbookBlendFrames", false)
  soft(I[51], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[51], "LightInfluence", 0.1)
  soft(I[51], "Rate", 0)
  soft(I[51], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[51], "Rotation", NumberRange.new(0, 360))
  soft(I[51], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[51], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.54, 0), NumberSequenceKeypoint.new(1, 1.8, 0.42)}))
  soft(I[51], "Speed", NumberRange.new(2.656, 7.0828))
  I[51].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[51], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[51], "ZOffset", -1)
  I[51].Rate = 0
  I[51].Parent = I[44]
  I[52] = Instance.new("Part"); I[52].Name = "FireSky"
  I[52]:SetAttribute("SimPath", "FireSky")
  soft(I[52], "CFrame", CFrame.new(0, 2.5, -2.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[52], "Size", Vector3.new(1, 1, 1))
  soft(I[52], "Transparency", 1)
  I[52].Anchored = true; I[52].CanCollide = false; I[52].CanQuery = false; I[52].CanTouch = false; I[52].CastShadow = false
  I[52].Parent = folder
  I[53] = Instance.new("Attachment"); I[53].Name = "A"
  I[53]:SetAttribute("SimPath", "FireSky.A")
  soft(I[53], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[53].Parent = I[52]
  I[54] = Instance.new("ParticleEmitter"); I[54].Name = "Up"
  I[54]:SetAttribute("SimPath", "FireSky.A.Up")
  soft(I[54], "Acceleration", Vector3.new(0, -31.362, 0))
  soft(I[54], "Brightness", 6)
  soft(I[54], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[54], "Drag", 1.18)
  soft(I[54], "Enabled", true)
  soft(I[54], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[54], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[54], "FlipbookStartRandom", true)
  soft(I[54], "Lifetime", NumberRange.new(0.9, 1.725))
  soft(I[54], "LightInfluence", 0)
  soft(I[54], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[54], "Rate", 0)
  soft(I[54], "Rotation", NumberRange.new(90, 90))
  soft(I[54], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.12, 0), NumberSequenceKeypoint.new(0.15, 0.45, 0.18), NumberSequenceKeypoint.new(0.7, 0.33, 0.12), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[54], "Speed", NumberRange.new(15.0509, 30.9871))
  soft(I[54], "SpreadAngle", Vector2.new(42, 42))
  I[54].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[54], "ZOffset", 1)
  I[54].Rate = 0
  I[54].Parent = I[53]
  I[55] = Instance.new("ParticleEmitter"); I[55].Name = "Glitter"
  I[55]:SetAttribute("SimPath", "FireSky.A.Glitter")
  soft(I[55], "Acceleration", Vector3.new(0, -13.59, 0))
  soft(I[55], "Brightness", 4)
  soft(I[55], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[55], "Drag", 1.18)
  soft(I[55], "Enabled", true)
  soft(I[55], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[55], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[55], "FlipbookStartRandom", true)
  soft(I[55], "Lifetime", NumberRange.new(1.05, 2.25))
  soft(I[55], "LightEmission", 1)
  soft(I[55], "LightInfluence", 0)
  soft(I[55], "Rate", 0)
  soft(I[55], "RotSpeed", NumberRange.new(-133.3333, 133.3333))
  soft(I[55], "Rotation", NumberRange.new(0, 360))
  soft(I[55], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.075), NumberSequenceKeypoint.new(0.7, 0.12, 0.045), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[55], "Speed", NumberRange.new(6.1974, 17.7069))
  soft(I[55], "SpreadAngle", Vector2.new(70, 70))
  I[55].Texture = tex(assets, "sim:impact_star4_2x2")
  I[55].Rate = 0
  I[55].Parent = I[53]
  I[56] = Instance.new("Part"); I[56].Name = "Muzzle"
  I[56]:SetAttribute("SimPath", "Muzzle")
  soft(I[56], "CFrame", CFrame.new(0, 2.7, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[56], "Size", Vector3.new(1, 1, 1))
  soft(I[56], "Transparency", 1)
  I[56].Anchored = true; I[56].CanCollide = false; I[56].CanQuery = false; I[56].CanTouch = false; I[56].CastShadow = false
  I[56].Parent = folder
  I[57] = Instance.new("Attachment"); I[57].Name = "A"
  I[57]:SetAttribute("SimPath", "Muzzle.A")
  soft(I[57], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[57].Parent = I[56]
  I[58] = Instance.new("ParticleEmitter"); I[58].Name = "Ring0"
  I[58]:SetAttribute("SimPath", "Muzzle.A.Ring0")
  soft(I[58], "Brightness", 5)
  soft(I[58], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[58], "EmissionDirection", Enum.NormalId.Front)
  soft(I[58], "Enabled", true)
  soft(I[58], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[58], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[58], "FlipbookBlendFrames", false)
  soft(I[58], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[58], "LightEmission", 0.2)
  soft(I[58], "LightInfluence", 0)
  soft(I[58], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[58], "Rate", 0)
  soft(I[58], "Rotation", NumberRange.new(0, 360))
  soft(I[58], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(0.5, 3.4, 0), NumberSequenceKeypoint.new(1, 4, 0)}))
  soft(I[58], "Speed", NumberRange.new(0.0074, 0.0074))
  I[58].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[58], "ZOffset", 0.5)
  I[58].Rate = 0
  I[58].Parent = I[57]
  I[59] = Instance.new("ParticleEmitter"); I[59].Name = "Ring1"
  I[59]:SetAttribute("SimPath", "Muzzle.A.Ring1")
  soft(I[59], "Brightness", 5)
  soft(I[59], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[59], "EmissionDirection", Enum.NormalId.Front)
  soft(I[59], "Enabled", true)
  soft(I[59], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[59], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[59], "FlipbookBlendFrames", false)
  soft(I[59], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[59], "LightEmission", 0.2)
  soft(I[59], "LightInfluence", 0)
  soft(I[59], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[59], "Rate", 0)
  soft(I[59], "Rotation", NumberRange.new(0, 360))
  soft(I[59], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(0.5, 5.1, 0), NumberSequenceKeypoint.new(1, 6, 0)}))
  soft(I[59], "Speed", NumberRange.new(0.0074, 0.0074))
  I[59].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[59], "ZOffset", 0.5)
  I[59].Rate = 0
  I[59].Parent = I[57]
  I[60] = Instance.new("Part"); I[60].Name = "Kick"
  I[60]:SetAttribute("SimPath", "Kick")
  soft(I[60], "CFrame", CFrame.new(0, 0.45, -3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[60], "Size", Vector3.new(2.04, 0.1, 2.04))
  soft(I[60], "Transparency", 1)
  I[60].Anchored = true; I[60].CanCollide = false; I[60].CanQuery = false; I[60].CanTouch = false; I[60].CastShadow = false
  I[60].Parent = folder
  I[61] = Instance.new("Attachment"); I[61].Name = "A"
  I[61]:SetAttribute("SimPath", "Kick.A")
  soft(I[61], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[61].Parent = I[60]
  I[62] = Instance.new("ParticleEmitter"); I[62].Name = "Ring0"
  I[62]:SetAttribute("SimPath", "Kick.A.Ring0")
  soft(I[62], "Brightness", 5)
  soft(I[62], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[62], "Enabled", true)
  soft(I[62], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[62], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[62], "FlipbookBlendFrames", false)
  soft(I[62], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[62], "LightEmission", 0.2)
  soft(I[62], "LightInfluence", 0)
  soft(I[62], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[62], "Rate", 0)
  soft(I[62], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[62], "Speed", NumberRange.new(0.0074, 0.0074))
  I[62].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[62], "ZOffset", 0.3)
  I[62].Rate = 0
  I[62].Parent = I[61]
  I[63] = Instance.new("ParticleEmitter"); I[63].Name = "Ring1"
  I[63]:SetAttribute("SimPath", "Kick.A.Ring1")
  soft(I[63], "Brightness", 5)
  soft(I[63], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[63], "Enabled", true)
  soft(I[63], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[63], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[63], "FlipbookBlendFrames", false)
  soft(I[63], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[63], "LightEmission", 0.2)
  soft(I[63], "LightInfluence", 0)
  soft(I[63], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[63], "Rate", 0)
  soft(I[63], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 6.63, 0)}))
  soft(I[63], "Speed", NumberRange.new(0.0074, 0.0074))
  I[63].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[63], "ZOffset", 0.25)
  I[63].Rate = 0
  I[63].Parent = I[61]
  I[64] = Instance.new("ParticleEmitter"); I[64].Name = "Race"
  I[64]:SetAttribute("SimPath", "Kick.Race")
  soft(I[64], "Brightness", 4)
  soft(I[64], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[64], "Drag", 3.689)
  soft(I[64], "Enabled", true)
  soft(I[64], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[64], "LightEmission", 0.6)
  soft(I[64], "LightInfluence", 0)
  soft(I[64], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[64], "Rate", 0)
  soft(I[64], "Rotation", NumberRange.new(90, 90))
  soft(I[64], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[64], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[64], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.088, 0.408), NumberSequenceKeypoint.new(0.5, 0.816, 0.272), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[64], "Speed", NumberRange.new(15.0509, 33.1119))
  soft(I[64], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[64].Texture = tex(assets, "sim:spark_needle")
  I[64].Rate = 0
  I[64].Parent = I[60]
  I[65] = Instance.new("Part"); I[65].Name = "KickSnow"
  I[65]:SetAttribute("SimPath", "KickSnow")
  soft(I[65], "CFrame", CFrame.new(0, 1.564, -3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[65], "Size", Vector3.new(3.4, 0.5, 3.4))
  soft(I[65], "Transparency", 1)
  I[65].Anchored = true; I[65].CanCollide = false; I[65].CanQuery = false; I[65].CanTouch = false; I[65].CastShadow = false
  I[65].Parent = folder
  I[66] = Instance.new("ParticleEmitter"); I[66].Name = "Puffs"
  I[66]:SetAttribute("SimPath", "KickSnow.Puffs")
  soft(I[66], "Acceleration", Vector3.new(0, 1.568, 0))
  soft(I[66], "Brightness", 4.5)
  soft(I[66], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[66], "Drag", 2.213)
  soft(I[66], "Enabled", true)
  soft(I[66], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[66], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[66], "FlipbookBlendFrames", false)
  soft(I[66], "Lifetime", NumberRange.new(0.825, 1.5))
  soft(I[66], "LightInfluence", 0)
  soft(I[66], "Rate", 0)
  soft(I[66], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[66], "Rotation", NumberRange.new(0, 360))
  soft(I[66], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[66], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[66], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.34, 0.136), NumberSequenceKeypoint.new(0.3, 1.156, 0.34), NumberSequenceKeypoint.new(0.6, 0.952, 0.272), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[66], "Speed", NumberRange.new(9.0305, 16.0543))
  I[66].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[66], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[66].Rate = 0
  I[66].Parent = I[65]
  I[67] = meshPart(assets, "sim:plane"); I[67].Name = "Wake00"
  I[67]:SetAttribute("SimPath", "Wake00")
  soft(I[67], "CFrame", CFrame.new(0, 0.22, -5.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[67], "Size", Vector3.new(0.528, 0.05, 0.528))
  soft(I[67], "Color", Color3.new(1, 1, 1))
  soft(I[67], "Material", Enum.Material.SmoothPlastic)
  soft(I[67], "Transparency", 1)
  pcall(function() I[67].DoubleSided = true end)
  I[67].Anchored = true; I[67].CanCollide = false; I[67].CanQuery = false; I[67].CanTouch = false; I[67].CastShadow = false
  I[67].Parent = folder
  I[68] = Instance.new("SurfaceAppearance"); I[68].Name = "Look"
  I[68]:SetAttribute("SimPath", "Wake00.Look")
  soft(I[68], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[68], "Color", Color3.new(0.16, 0.68, 1))
  I[68].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[68], tex(assets, "sim:cc_frost__em"))
  soft(I[68], "EmissiveStrength", 1.6)
  soft(I[68], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[68].Parent = I[67]
  I[69] = meshPart(assets, "sim:plane"); I[69].Name = "Wake01"
  I[69]:SetAttribute("SimPath", "Wake01")
  soft(I[69], "CFrame", CFrame.new(0, 0.245, -5.6, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[69], "Size", Vector3.new(0.6072, 0.05, 0.6072))
  soft(I[69], "Color", Color3.new(1, 1, 1))
  soft(I[69], "Material", Enum.Material.SmoothPlastic)
  soft(I[69], "Transparency", 1)
  pcall(function() I[69].DoubleSided = true end)
  I[69].Anchored = true; I[69].CanCollide = false; I[69].CanQuery = false; I[69].CanTouch = false; I[69].CastShadow = false
  I[69].Parent = folder
  I[70] = Instance.new("SurfaceAppearance"); I[70].Name = "Look"
  I[70]:SetAttribute("SimPath", "Wake01.Look")
  soft(I[70], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[70], "Color", Color3.new(0.05, 0.3, 1))
  I[70].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[70], tex(assets, "sim:glow_falloff__em"))
  soft(I[70], "EmissiveStrength", 1.5)
  soft(I[70], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[70].Parent = I[69]
  I[71] = meshPart(assets, "sim:cc_spike_0"); I[71].Name = "Rail0L"
  I[71]:SetAttribute("SimPath", "Rail0L")
  soft(I[71], "CFrame", CFrame.new(-0.6964, -0.5482, -5.5234, -0.6601, -0.4699, -0.5861, -0.2161, 0.866, -0.4509, 0.7194, -0.171, -0.6732))
  soft(I[71], "Size", Vector3.new(1.16, 1.101, 1.259))
  soft(I[71], "Color", Color3.new(1, 1, 1))
  soft(I[71], "Material", Enum.Material.SmoothPlastic)
  soft(I[71], "Transparency", 1)
  pcall(function() I[71].DoubleSided = true end)
  I[71].Anchored = true; I[71].CanCollide = false; I[71].CanQuery = false; I[71].CanTouch = false; I[71].CastShadow = false
  I[71].Parent = folder
  I[72] = Instance.new("SurfaceAppearance"); I[72].Name = "Look"
  I[72]:SetAttribute("SimPath", "Rail0L.Look")
  soft(I[72], "Color", Color3.new(0.86, 0.93, 1))
  I[72].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[72], tex(assets, "sim:cc_ice__em"))
  soft(I[72], "EmissiveStrength", 0.22)
  soft(I[72], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[72].Parent = I[71]
  I[73] = meshPart(assets, "sim:cc_spike_1"); I[73].Name = "Rail0R"
  I[73]:SetAttribute("SimPath", "Rail0R")
  soft(I[73], "CFrame", CFrame.new(0.7123, -0.5686, -5.5813, 0.3406, 0.4699, -0.8144, 0.0009, 0.866, 0.5, 0.9402, -0.171, 0.2945))
  soft(I[73], "Size", Vector3.new(0.874, 1.098, 0.896))
  soft(I[73], "Color", Color3.new(1, 1, 1))
  soft(I[73], "Material", Enum.Material.SmoothPlastic)
  soft(I[73], "Transparency", 1)
  pcall(function() I[73].DoubleSided = true end)
  I[73].Anchored = true; I[73].CanCollide = false; I[73].CanQuery = false; I[73].CanTouch = false; I[73].CastShadow = false
  I[73].Parent = folder
  I[74] = Instance.new("SurfaceAppearance"); I[74].Name = "Look"
  I[74]:SetAttribute("SimPath", "Rail0R.Look")
  soft(I[74], "Color", Color3.new(0.86, 0.93, 1))
  I[74].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[74], tex(assets, "sim:cc_ice__em"))
  soft(I[74], "EmissiveStrength", 0.22)
  soft(I[74], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[74].Parent = I[73]
  I[75] = meshPart(assets, "sim:plane"); I[75].Name = "Wake10"
  I[75]:SetAttribute("SimPath", "Wake10")
  soft(I[75], "CFrame", CFrame.new(0, 0.232, -7.7, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[75], "Size", Vector3.new(0.528, 0.05, 0.528))
  soft(I[75], "Color", Color3.new(1, 1, 1))
  soft(I[75], "Material", Enum.Material.SmoothPlastic)
  soft(I[75], "Transparency", 1)
  pcall(function() I[75].DoubleSided = true end)
  I[75].Anchored = true; I[75].CanCollide = false; I[75].CanQuery = false; I[75].CanTouch = false; I[75].CastShadow = false
  I[75].Parent = folder
  I[76] = Instance.new("SurfaceAppearance"); I[76].Name = "Look"
  I[76]:SetAttribute("SimPath", "Wake10.Look")
  soft(I[76], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[76], "Color", Color3.new(0.16, 0.68, 1))
  I[76].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[76], tex(assets, "sim:cc_frost__em"))
  soft(I[76], "EmissiveStrength", 1.6)
  soft(I[76], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[76].Parent = I[75]
  I[77] = meshPart(assets, "sim:plane"); I[77].Name = "Wake11"
  I[77]:SetAttribute("SimPath", "Wake11")
  soft(I[77], "CFrame", CFrame.new(0, 0.257, -7.7, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[77], "Size", Vector3.new(0.6072, 0.05, 0.6072))
  soft(I[77], "Color", Color3.new(1, 1, 1))
  soft(I[77], "Material", Enum.Material.SmoothPlastic)
  soft(I[77], "Transparency", 1)
  pcall(function() I[77].DoubleSided = true end)
  I[77].Anchored = true; I[77].CanCollide = false; I[77].CanQuery = false; I[77].CanTouch = false; I[77].CastShadow = false
  I[77].Parent = folder
  I[78] = Instance.new("SurfaceAppearance"); I[78].Name = "Look"
  I[78]:SetAttribute("SimPath", "Wake11.Look")
  soft(I[78], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[78], "Color", Color3.new(0.05, 0.3, 1))
  I[78].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[78], tex(assets, "sim:glow_falloff__em"))
  soft(I[78], "EmissiveStrength", 1.5)
  soft(I[78], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[78].Parent = I[77]
  I[79] = meshPart(assets, "sim:cc_spike_1"); I[79].Name = "Rail1L"
  I[79]:SetAttribute("SimPath", "Rail1L")
  soft(I[79], "CFrame", CFrame.new(-0.6941, -0.5897, -7.5226, -0.8649, -0.4698, 0.1765, -0.4904, 0.866, -0.0976, -0.107, -0.171, -0.9794))
  soft(I[79], "Size", Vector3.new(0.874, 1.273, 0.896))
  soft(I[79], "Color", Color3.new(1, 1, 1))
  soft(I[79], "Material", Enum.Material.SmoothPlastic)
  soft(I[79], "Transparency", 1)
  pcall(function() I[79].DoubleSided = true end)
  I[79].Anchored = true; I[79].CanCollide = false; I[79].CanQuery = false; I[79].CanTouch = false; I[79].CastShadow = false
  I[79].Parent = folder
  I[80] = Instance.new("SurfaceAppearance"); I[80].Name = "Look"
  I[80]:SetAttribute("SimPath", "Rail1L.Look")
  soft(I[80], "Color", Color3.new(0.86, 0.93, 1))
  I[80].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[80], tex(assets, "sim:cc_ice__em"))
  soft(I[80], "EmissiveStrength", 0.22)
  soft(I[80], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[80].Parent = I[79]
  I[81] = meshPart(assets, "sim:cc_spike_2"); I[81].Name = "Rail1R"
  I[81]:SetAttribute("SimPath", "Rail1R")
  soft(I[81], "CFrame", CFrame.new(0.765, -0.6299, -7.5403, 0.2906, 0.4698, 0.8335, -0.3347, 0.866, -0.3715, -0.8964, -0.171, 0.4089))
  soft(I[81], "Size", Vector3.new(0.916, 1.274, 1.182))
  soft(I[81], "Color", Color3.new(1, 1, 1))
  soft(I[81], "Material", Enum.Material.SmoothPlastic)
  soft(I[81], "Transparency", 1)
  pcall(function() I[81].DoubleSided = true end)
  I[81].Anchored = true; I[81].CanCollide = false; I[81].CanQuery = false; I[81].CanTouch = false; I[81].CastShadow = false
  I[81].Parent = folder
  I[82] = Instance.new("SurfaceAppearance"); I[82].Name = "Look"
  I[82]:SetAttribute("SimPath", "Rail1R.Look")
  soft(I[82], "Color", Color3.new(0.86, 0.93, 1))
  I[82].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[82], tex(assets, "sim:cc_ice__em"))
  soft(I[82], "EmissiveStrength", 0.22)
  soft(I[82], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[82].Parent = I[81]
  I[83] = meshPart(assets, "sim:plane"); I[83].Name = "Wake20"
  I[83]:SetAttribute("SimPath", "Wake20")
  soft(I[83], "CFrame", CFrame.new(0, 0.244, -9.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[83], "Size", Vector3.new(0.528, 0.05, 0.528))
  soft(I[83], "Color", Color3.new(1, 1, 1))
  soft(I[83], "Material", Enum.Material.SmoothPlastic)
  soft(I[83], "Transparency", 1)
  pcall(function() I[83].DoubleSided = true end)
  I[83].Anchored = true; I[83].CanCollide = false; I[83].CanQuery = false; I[83].CanTouch = false; I[83].CastShadow = false
  I[83].Parent = folder
  I[84] = Instance.new("SurfaceAppearance"); I[84].Name = "Look"
  I[84]:SetAttribute("SimPath", "Wake20.Look")
  soft(I[84], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[84], "Color", Color3.new(0.16, 0.68, 1))
  I[84].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[84], tex(assets, "sim:cc_frost__em"))
  soft(I[84], "EmissiveStrength", 1.6)
  soft(I[84], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[84].Parent = I[83]
  I[85] = meshPart(assets, "sim:plane"); I[85].Name = "Wake21"
  I[85]:SetAttribute("SimPath", "Wake21")
  soft(I[85], "CFrame", CFrame.new(0, 0.269, -9.8, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[85], "Size", Vector3.new(0.6072, 0.05, 0.6072))
  soft(I[85], "Color", Color3.new(1, 1, 1))
  soft(I[85], "Material", Enum.Material.SmoothPlastic)
  soft(I[85], "Transparency", 1)
  pcall(function() I[85].DoubleSided = true end)
  I[85].Anchored = true; I[85].CanCollide = false; I[85].CanQuery = false; I[85].CanTouch = false; I[85].CastShadow = false
  I[85].Parent = folder
  I[86] = Instance.new("SurfaceAppearance"); I[86].Name = "Look"
  I[86]:SetAttribute("SimPath", "Wake21.Look")
  soft(I[86], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[86], "Color", Color3.new(0.05, 0.3, 1))
  I[86].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[86], tex(assets, "sim:glow_falloff__em"))
  soft(I[86], "EmissiveStrength", 1.5)
  soft(I[86], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[86].Parent = I[85]
  I[87] = meshPart(assets, "sim:cc_spike_2"); I[87].Name = "Rail2L"
  I[87]:SetAttribute("SimPath", "Rail2L")
  soft(I[87], "CFrame", CFrame.new(-0.8411, -0.7357, -9.6529, 0.7559, -0.4698, -0.456, 0.4948, 0.866, -0.0722, 0.4288, -0.171, 0.8871))
  soft(I[87], "Size", Vector3.new(0.916, 1.449, 1.182))
  soft(I[87], "Color", Color3.new(1, 1, 1))
  soft(I[87], "Material", Enum.Material.SmoothPlastic)
  soft(I[87], "Transparency", 1)
  pcall(function() I[87].DoubleSided = true end)
  I[87].Anchored = true; I[87].CanCollide = false; I[87].CanQuery = false; I[87].CanTouch = false; I[87].CastShadow = false
  I[87].Parent = folder
  I[88] = Instance.new("SurfaceAppearance"); I[88].Name = "Look"
  I[88]:SetAttribute("SimPath", "Rail2L.Look")
  soft(I[88], "Color", Color3.new(0.86, 0.93, 1))
  I[88].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[88], tex(assets, "sim:cc_ice__em"))
  soft(I[88], "EmissiveStrength", 0.22)
  soft(I[88], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[88].Parent = I[87]
  I[89] = meshPart(assets, "sim:cc_spike_3"); I[89].Name = "Rail2R"
  I[89]:SetAttribute("SimPath", "Rail2R")
  soft(I[89], "CFrame", CFrame.new(0.7466, -0.6588, -9.5964, 0.776, 0.4698, 0.4208, -0.4976, 0.866, -0.0494, -0.3876, -0.171, 0.9058))
  soft(I[89], "Size", Vector3.new(0.651, 1.426, 0.298))
  soft(I[89], "Color", Color3.new(1, 1, 1))
  soft(I[89], "Material", Enum.Material.SmoothPlastic)
  soft(I[89], "Transparency", 1)
  pcall(function() I[89].DoubleSided = true end)
  I[89].Anchored = true; I[89].CanCollide = false; I[89].CanQuery = false; I[89].CanTouch = false; I[89].CastShadow = false
  I[89].Parent = folder
  I[90] = Instance.new("SurfaceAppearance"); I[90].Name = "Look"
  I[90]:SetAttribute("SimPath", "Rail2R.Look")
  soft(I[90], "Color", Color3.new(0.86, 0.93, 1))
  I[90].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[90], tex(assets, "sim:cc_ice__em"))
  soft(I[90], "EmissiveStrength", 0.22)
  soft(I[90], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[90].Parent = I[89]
  I[91] = meshPart(assets, "sim:plane"); I[91].Name = "Wake30"
  I[91]:SetAttribute("SimPath", "Wake30")
  soft(I[91], "CFrame", CFrame.new(0, 0.256, -11.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[91], "Size", Vector3.new(0.528, 0.05, 0.528))
  soft(I[91], "Color", Color3.new(1, 1, 1))
  soft(I[91], "Material", Enum.Material.SmoothPlastic)
  soft(I[91], "Transparency", 1)
  pcall(function() I[91].DoubleSided = true end)
  I[91].Anchored = true; I[91].CanCollide = false; I[91].CanQuery = false; I[91].CanTouch = false; I[91].CastShadow = false
  I[91].Parent = folder
  I[92] = Instance.new("SurfaceAppearance"); I[92].Name = "Look"
  I[92]:SetAttribute("SimPath", "Wake30.Look")
  soft(I[92], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[92], "Color", Color3.new(0.16, 0.68, 1))
  I[92].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[92], tex(assets, "sim:cc_frost__em"))
  soft(I[92], "EmissiveStrength", 1.6)
  soft(I[92], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[92].Parent = I[91]
  I[93] = meshPart(assets, "sim:plane"); I[93].Name = "Wake31"
  I[93]:SetAttribute("SimPath", "Wake31")
  soft(I[93], "CFrame", CFrame.new(0, 0.281, -11.9, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[93], "Size", Vector3.new(0.6072, 0.05, 0.6072))
  soft(I[93], "Color", Color3.new(1, 1, 1))
  soft(I[93], "Material", Enum.Material.SmoothPlastic)
  soft(I[93], "Transparency", 1)
  pcall(function() I[93].DoubleSided = true end)
  I[93].Anchored = true; I[93].CanCollide = false; I[93].CanQuery = false; I[93].CanTouch = false; I[93].CastShadow = false
  I[93].Parent = folder
  I[94] = Instance.new("SurfaceAppearance"); I[94].Name = "Look"
  I[94]:SetAttribute("SimPath", "Wake31.Look")
  soft(I[94], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[94], "Color", Color3.new(0.05, 0.3, 1))
  I[94].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[94], tex(assets, "sim:glow_falloff__em"))
  soft(I[94], "EmissiveStrength", 1.5)
  soft(I[94], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[94].Parent = I[93]
  I[95] = meshPart(assets, "sim:cc_spike_3"); I[95].Name = "Rail3L"
  I[95]:SetAttribute("SimPath", "Rail3L")
  soft(I[95], "CFrame", CFrame.new(-0.9109, -0.7983, -11.6457, 0.5785, -0.4699, 0.6668, 0.1558, 0.866, 0.4751, -0.8007, -0.171, 0.5742))
  soft(I[95], "Size", Vector3.new(0.651, 1.598, 0.298))
  soft(I[95], "Color", Color3.new(1, 1, 1))
  soft(I[95], "Material", Enum.Material.SmoothPlastic)
  soft(I[95], "Transparency", 1)
  pcall(function() I[95].DoubleSided = true end)
  I[95].Anchored = true; I[95].CanCollide = false; I[95].CanQuery = false; I[95].CanTouch = false; I[95].CastShadow = false
  I[95].Parent = folder
  I[96] = Instance.new("SurfaceAppearance"); I[96].Name = "Look"
  I[96]:SetAttribute("SimPath", "Rail3L.Look")
  soft(I[96], "Color", Color3.new(0.86, 0.93, 1))
  I[96].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[96], tex(assets, "sim:cc_ice__em"))
  soft(I[96], "EmissiveStrength", 0.22)
  soft(I[96], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[96].Parent = I[95]
  I[97] = meshPart(assets, "sim:cc_spike_0"); I[97].Name = "Rail3R"
  I[97]:SetAttribute("SimPath", "Rail3R")
  soft(I[97], "CFrame", CFrame.new(0.8851, -0.8169, -11.7204, -0.3425, 0.4698, 0.8136, 0.0003, 0.866, -0.5, -0.9395, -0.171, -0.2968))
  soft(I[97], "Size", Vector3.new(1.16, 1.63, 1.259))
  soft(I[97], "Color", Color3.new(1, 1, 1))
  soft(I[97], "Material", Enum.Material.SmoothPlastic)
  soft(I[97], "Transparency", 1)
  pcall(function() I[97].DoubleSided = true end)
  I[97].Anchored = true; I[97].CanCollide = false; I[97].CanQuery = false; I[97].CanTouch = false; I[97].CastShadow = false
  I[97].Parent = folder
  I[98] = Instance.new("SurfaceAppearance"); I[98].Name = "Look"
  I[98]:SetAttribute("SimPath", "Rail3R.Look")
  soft(I[98], "Color", Color3.new(0.86, 0.93, 1))
  I[98].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[98], tex(assets, "sim:cc_ice__em"))
  soft(I[98], "EmissiveStrength", 0.22)
  soft(I[98], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[98].Parent = I[97]
  I[99] = meshPart(assets, "sim:plane"); I[99].Name = "Wake40"
  I[99]:SetAttribute("SimPath", "Wake40")
  soft(I[99], "CFrame", CFrame.new(0, 0.268, -14, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[99], "Size", Vector3.new(0.528, 0.05, 0.528))
  soft(I[99], "Color", Color3.new(1, 1, 1))
  soft(I[99], "Material", Enum.Material.SmoothPlastic)
  soft(I[99], "Transparency", 1)
  pcall(function() I[99].DoubleSided = true end)
  I[99].Anchored = true; I[99].CanCollide = false; I[99].CanQuery = false; I[99].CanTouch = false; I[99].CastShadow = false
  I[99].Parent = folder
  I[100] = Instance.new("SurfaceAppearance"); I[100].Name = "Look"
  I[100]:SetAttribute("SimPath", "Wake40.Look")
  soft(I[100], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[100], "Color", Color3.new(0.16, 0.68, 1))
  I[100].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[100], tex(assets, "sim:cc_frost__em"))
  soft(I[100], "EmissiveStrength", 1.6)
  soft(I[100], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[100].Parent = I[99]
  I[101] = meshPart(assets, "sim:plane"); I[101].Name = "Wake41"
  I[101]:SetAttribute("SimPath", "Wake41")
  soft(I[101], "CFrame", CFrame.new(0, 0.293, -14, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[101], "Size", Vector3.new(0.6072, 0.05, 0.6072))
  soft(I[101], "Color", Color3.new(1, 1, 1))
  soft(I[101], "Material", Enum.Material.SmoothPlastic)
  soft(I[101], "Transparency", 1)
  pcall(function() I[101].DoubleSided = true end)
  I[101].Anchored = true; I[101].CanCollide = false; I[101].CanQuery = false; I[101].CanTouch = false; I[101].CastShadow = false
  I[101].Parent = folder
  I[102] = Instance.new("SurfaceAppearance"); I[102].Name = "Look"
  I[102]:SetAttribute("SimPath", "Wake41.Look")
  soft(I[102], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[102], "Color", Color3.new(0.05, 0.3, 1))
  I[102].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[102], tex(assets, "sim:glow_falloff__em"))
  soft(I[102], "EmissiveStrength", 1.5)
  soft(I[102], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[102].Parent = I[101]
  I[103] = meshPart(assets, "sim:cc_spike_0"); I[103].Name = "Rail4L"
  I[103]:SetAttribute("SimPath", "Rail4L")
  soft(I[103], "CFrame", CFrame.new(-0.8864, -0.8822, -13.8323, -0.8194, -0.4698, 0.3284, -0.4999, 0.866, -0.0084, -0.2804, -0.171, -0.9445))
  soft(I[103], "Size", Vector3.new(1.16, 1.806, 1.259))
  soft(I[103], "Color", Color3.new(1, 1, 1))
  soft(I[103], "Material", Enum.Material.SmoothPlastic)
  soft(I[103], "Transparency", 1)
  pcall(function() I[103].DoubleSided = true end)
  I[103].Anchored = true; I[103].CanCollide = false; I[103].CanQuery = false; I[103].CanTouch = false; I[103].CastShadow = false
  I[103].Parent = folder
  I[104] = Instance.new("SurfaceAppearance"); I[104].Name = "Look"
  I[104]:SetAttribute("SimPath", "Rail4L.Look")
  soft(I[104], "Color", Color3.new(0.86, 0.93, 1))
  I[104].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[104], tex(assets, "sim:cc_ice__em"))
  soft(I[104], "EmissiveStrength", 0.22)
  soft(I[104], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[104].Parent = I[103]
  I[105] = meshPart(assets, "sim:cc_spike_1"); I[105].Name = "Rail4R"
  I[105]:SetAttribute("SimPath", "Rail4R")
  soft(I[105], "CFrame", CFrame.new(0.9293, -0.8863, -13.7325, -0.5633, 0.4698, 0.6796, 0.145, 0.866, -0.4785, -0.8134, -0.171, -0.556))
  soft(I[105], "Size", Vector3.new(0.874, 1.8, 0.896))
  soft(I[105], "Color", Color3.new(1, 1, 1))
  soft(I[105], "Material", Enum.Material.SmoothPlastic)
  soft(I[105], "Transparency", 1)
  pcall(function() I[105].DoubleSided = true end)
  I[105].Anchored = true; I[105].CanCollide = false; I[105].CanQuery = false; I[105].CanTouch = false; I[105].CastShadow = false
  I[105].Parent = folder
  I[106] = Instance.new("SurfaceAppearance"); I[106].Name = "Look"
  I[106]:SetAttribute("SimPath", "Rail4R.Look")
  soft(I[106], "Color", Color3.new(0.86, 0.93, 1))
  I[106].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[106], tex(assets, "sim:cc_ice__em"))
  soft(I[106], "EmissiveStrength", 0.22)
  soft(I[106], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[106].Parent = I[105]
  I[107] = meshPart(assets, "sim:plane"); I[107].Name = "Wake50"
  I[107]:SetAttribute("SimPath", "Wake50")
  soft(I[107], "CFrame", CFrame.new(0, 0.28, -16.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[107], "Size", Vector3.new(0.528, 0.05, 0.528))
  soft(I[107], "Color", Color3.new(1, 1, 1))
  soft(I[107], "Material", Enum.Material.SmoothPlastic)
  soft(I[107], "Transparency", 1)
  pcall(function() I[107].DoubleSided = true end)
  I[107].Anchored = true; I[107].CanCollide = false; I[107].CanQuery = false; I[107].CanTouch = false; I[107].CastShadow = false
  I[107].Parent = folder
  I[108] = Instance.new("SurfaceAppearance"); I[108].Name = "Look"
  I[108]:SetAttribute("SimPath", "Wake50.Look")
  soft(I[108], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[108], "Color", Color3.new(0.16, 0.68, 1))
  I[108].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[108], tex(assets, "sim:cc_frost__em"))
  soft(I[108], "EmissiveStrength", 1.6)
  soft(I[108], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[108].Parent = I[107]
  I[109] = meshPart(assets, "sim:plane"); I[109].Name = "Wake51"
  I[109]:SetAttribute("SimPath", "Wake51")
  soft(I[109], "CFrame", CFrame.new(0, 0.305, -16.1, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[109], "Size", Vector3.new(0.6072, 0.05, 0.6072))
  soft(I[109], "Color", Color3.new(1, 1, 1))
  soft(I[109], "Material", Enum.Material.SmoothPlastic)
  soft(I[109], "Transparency", 1)
  pcall(function() I[109].DoubleSided = true end)
  I[109].Anchored = true; I[109].CanCollide = false; I[109].CanQuery = false; I[109].CanTouch = false; I[109].CastShadow = false
  I[109].Parent = folder
  I[110] = Instance.new("SurfaceAppearance"); I[110].Name = "Look"
  I[110]:SetAttribute("SimPath", "Wake51.Look")
  soft(I[110], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[110], "Color", Color3.new(0.05, 0.3, 1))
  I[110].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[110], tex(assets, "sim:glow_falloff__em"))
  soft(I[110], "EmissiveStrength", 1.5)
  soft(I[110], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[110].Parent = I[109]
  I[111] = meshPart(assets, "sim:cc_spike_1"); I[111].Name = "Rail5L"
  I[111]:SetAttribute("SimPath", "Rail5L")
  soft(I[111], "CFrame", CFrame.new(-0.9189, -0.973, -15.9843, -0.1058, -0.4698, -0.8764, 0.1371, 0.866, -0.4808, 0.9849, -0.171, -0.0272))
  soft(I[111], "Size", Vector3.new(0.874, 1.976, 0.896))
  soft(I[111], "Color", Color3.new(1, 1, 1))
  soft(I[111], "Material", Enum.Material.SmoothPlastic)
  soft(I[111], "Transparency", 1)
  pcall(function() I[111].DoubleSided = true end)
  I[111].Anchored = true; I[111].CanCollide = false; I[111].CanQuery = false; I[111].CanTouch = false; I[111].CastShadow = false
  I[111].Parent = folder
  I[112] = Instance.new("SurfaceAppearance"); I[112].Name = "Look"
  I[112]:SetAttribute("SimPath", "Rail5L.Look")
  soft(I[112], "Color", Color3.new(0.86, 0.93, 1))
  I[112].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[112], tex(assets, "sim:cc_ice__em"))
  soft(I[112], "EmissiveStrength", 0.22)
  soft(I[112], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[112].Parent = I[111]
  I[113] = meshPart(assets, "sim:cc_spike_2"); I[113].Name = "Rail5R"
  I[113]:SetAttribute("SimPath", "Rail5R")
  soft(I[113], "CFrame", CFrame.new(0.943, -0.9641, -15.8867, 0.8794, 0.4698, 0.0766, -0.476, 0.866, 0.153, 0.0055, -0.171, 0.9853))
  soft(I[113], "Size", Vector3.new(0.916, 1.976, 1.182))
  soft(I[113], "Color", Color3.new(1, 1, 1))
  soft(I[113], "Material", Enum.Material.SmoothPlastic)
  soft(I[113], "Transparency", 1)
  pcall(function() I[113].DoubleSided = true end)
  I[113].Anchored = true; I[113].CanCollide = false; I[113].CanQuery = false; I[113].CanTouch = false; I[113].CastShadow = false
  I[113].Parent = folder
  I[114] = Instance.new("SurfaceAppearance"); I[114].Name = "Look"
  I[114]:SetAttribute("SimPath", "Rail5R.Look")
  soft(I[114], "Color", Color3.new(0.86, 0.93, 1))
  I[114].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[114], tex(assets, "sim:cc_ice__em"))
  soft(I[114], "EmissiveStrength", 0.22)
  soft(I[114], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[114].Parent = I[113]
  I[115] = Instance.new("Part"); I[115].Name = "Stick"
  I[115]:SetAttribute("SimPath", "Stick")
  soft(I[115], "CFrame", CFrame.new(0, 2.6, -18.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[115], "Size", Vector3.new(1.12, 1.12, 1.12))
  soft(I[115], "Transparency", 1)
  soft(I[115], "Shape", Enum.PartType.Ball)
  I[115].Anchored = true; I[115].CanCollide = false; I[115].CanQuery = false; I[115].CanTouch = false; I[115].CastShadow = false
  I[115].Parent = folder
  I[116] = Instance.new("Attachment"); I[116].Name = "A"
  I[116]:SetAttribute("SimPath", "Stick.A")
  soft(I[116], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[116].Parent = I[115]
  I[117] = Instance.new("ParticleEmitter"); I[117].Name = "Flash"
  I[117]:SetAttribute("SimPath", "Stick.A.Flash")
  soft(I[117], "Brightness", 4)
  soft(I[117], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[117], "Enabled", true)
  soft(I[117], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[117], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[117], "FlipbookStartRandom", true)
  soft(I[117], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[117], "LightEmission", 1)
  soft(I[117], "LightInfluence", 0)
  soft(I[117], "Rate", 0)
  soft(I[117], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.75, 0), NumberSequenceKeypoint.new(1, 3.15, 0)}))
  soft(I[117], "Speed", NumberRange.new(0, 0))
  I[117].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[117], "ZOffset", 6)
  I[117].Rate = 0
  I[117].Parent = I[116]
  I[118] = Instance.new("ParticleEmitter"); I[118].Name = "Star"
  I[118]:SetAttribute("SimPath", "Stick.A.Star")
  soft(I[118], "Brightness", 7)
  soft(I[118], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[118], "Enabled", true)
  soft(I[118], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[118], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[118], "FlipbookBlendFrames", false)
  soft(I[118], "Lifetime", NumberRange.new(0.51, 0.51))
  soft(I[118], "LightInfluence", 0)
  soft(I[118], "Rate", 0)
  soft(I[118], "Rotation", NumberRange.new(0, 360))
  soft(I[118], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.1, 0), NumberSequenceKeypoint.new(1, 5.25, 0)}))
  soft(I[118], "Speed", NumberRange.new(0, 0))
  I[118].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[118], "ZOffset", 3)
  I[118].Rate = 0
  I[118].Parent = I[116]
  I[119] = Instance.new("ParticleEmitter"); I[119].Name = "Dark"
  I[119]:SetAttribute("SimPath", "Stick.A.Dark")
  soft(I[119], "Brightness", 3)
  soft(I[119], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[119], "Enabled", true)
  soft(I[119], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[119], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[119], "FlipbookBlendFrames", false)
  soft(I[119], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[119], "LightInfluence", 0)
  soft(I[119], "Rate", 0)
  soft(I[119], "Rotation", NumberRange.new(0, 360))
  soft(I[119], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.8, 0), NumberSequenceKeypoint.new(1, 6.125, 0)}))
  soft(I[119], "Speed", NumberRange.new(0, 0))
  I[119].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[119], "ZOffset", 0.5)
  I[119].Rate = 0
  I[119].Parent = I[116]
  I[120] = Instance.new("ParticleEmitter"); I[120].Name = "Needles"
  I[120]:SetAttribute("SimPath", "Stick.Needles")
  soft(I[120], "Brightness", 4.5)
  soft(I[120], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[120], "Drag", 3.689)
  soft(I[120], "Enabled", true)
  soft(I[120], "Lifetime", NumberRange.new(0.3, 0.675))
  soft(I[120], "LightEmission", 0.5)
  soft(I[120], "LightInfluence", 0)
  soft(I[120], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[120], "Rate", 0)
  soft(I[120], "Rotation", NumberRange.new(90, 90))
  soft(I[120], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[120], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.875, 0.315), NumberSequenceKeypoint.new(0.6, 0.595, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[120], "Speed", NumberRange.new(21.691, 43.3819))
  soft(I[120], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[120].Texture = tex(assets, "sim:spark_needle")
  soft(I[120], "ZOffset", 2)
  I[120].Rate = 0
  I[120].Parent = I[115]
  I[121] = Instance.new("ParticleEmitter"); I[121].Name = "Slivers"
  I[121]:SetAttribute("SimPath", "Stick.Slivers")
  soft(I[121], "Acceleration", Vector3.new(0, -19.863, 0))
  soft(I[121], "Brightness", 6)
  soft(I[121], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[121], "Drag", 1.771)
  soft(I[121], "Enabled", true)
  soft(I[121], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[121], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[121], "FlipbookStartRandom", true)
  soft(I[121], "Lifetime", NumberRange.new(0.675, 1.35))
  soft(I[121], "LightInfluence", 0)
  soft(I[121], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[121], "Rate", 0)
  soft(I[121], "Rotation", NumberRange.new(90, 90))
  soft(I[121], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[121], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.175, 0), NumberSequenceKeypoint.new(0.12, 0.595, 0.245), NumberSequenceKeypoint.new(0.7, 0.49, 0.175), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[121], "Speed", NumberRange.new(10.329, 26.8555))
  I[121].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[121], "ZOffset", 2.5)
  I[121].Rate = 0
  I[121].Parent = I[115]
  I[122] = Instance.new("ParticleEmitter"); I[122].Name = "Mist"
  I[122]:SetAttribute("SimPath", "Stick.Mist")
  soft(I[122], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[122], "Brightness", 4)
  soft(I[122], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[122], "Drag", 2.213)
  soft(I[122], "Enabled", true)
  soft(I[122], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[122], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[122], "FlipbookBlendFrames", false)
  soft(I[122], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[122], "LightInfluence", 0.1)
  soft(I[122], "Rate", 0)
  soft(I[122], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[122], "Rotation", NumberRange.new(0, 360))
  soft(I[122], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[122], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.63, 0), NumberSequenceKeypoint.new(1, 2.1, 0.49)}))
  soft(I[122], "Speed", NumberRange.new(3.0987, 8.2632))
  I[122].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[122], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[122], "ZOffset", -1)
  I[122].Rate = 0
  I[122].Parent = I[115]
  I[123] = Instance.new("Part"); I[123].Name = "StickSky"
  I[123]:SetAttribute("SimPath", "StickSky")
  soft(I[123], "CFrame", CFrame.new(0, 2.6, -18.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[123], "Size", Vector3.new(1, 1, 1))
  soft(I[123], "Transparency", 1)
  I[123].Anchored = true; I[123].CanCollide = false; I[123].CanQuery = false; I[123].CanTouch = false; I[123].CastShadow = false
  I[123].Parent = folder
  I[124] = Instance.new("Attachment"); I[124].Name = "A"
  I[124]:SetAttribute("SimPath", "StickSky.A")
  soft(I[124], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[124].Parent = I[123]
  I[125] = Instance.new("ParticleEmitter"); I[125].Name = "Up"
  I[125]:SetAttribute("SimPath", "StickSky.A.Up")
  soft(I[125], "Acceleration", Vector3.new(0, -31.362, 0))
  soft(I[125], "Brightness", 6)
  soft(I[125], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[125], "Drag", 1.18)
  soft(I[125], "Enabled", true)
  soft(I[125], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[125], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[125], "FlipbookStartRandom", true)
  soft(I[125], "Lifetime", NumberRange.new(0.9, 1.725))
  soft(I[125], "LightInfluence", 0)
  soft(I[125], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[125], "Rate", 0)
  soft(I[125], "Rotation", NumberRange.new(90, 90))
  soft(I[125], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.14, 0), NumberSequenceKeypoint.new(0.15, 0.525, 0.21), NumberSequenceKeypoint.new(0.7, 0.385, 0.14), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[125], "Speed", NumberRange.new(17.5594, 36.1516))
  soft(I[125], "SpreadAngle", Vector2.new(42, 42))
  I[125].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[125], "ZOffset", 1)
  I[125].Rate = 0
  I[125].Parent = I[124]
  I[126] = Instance.new("ParticleEmitter"); I[126].Name = "Glitter"
  I[126]:SetAttribute("SimPath", "StickSky.A.Glitter")
  soft(I[126], "Acceleration", Vector3.new(0, -13.59, 0))
  soft(I[126], "Brightness", 4)
  soft(I[126], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[126], "Drag", 1.18)
  soft(I[126], "Enabled", true)
  soft(I[126], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[126], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[126], "FlipbookStartRandom", true)
  soft(I[126], "Lifetime", NumberRange.new(1.05, 2.25))
  soft(I[126], "LightEmission", 1)
  soft(I[126], "LightInfluence", 0)
  soft(I[126], "Rate", 0)
  soft(I[126], "RotSpeed", NumberRange.new(-133.3333, 133.3333))
  soft(I[126], "Rotation", NumberRange.new(0, 360))
  soft(I[126], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.245, 0.0875), NumberSequenceKeypoint.new(0.7, 0.14, 0.0525), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[126], "Speed", NumberRange.new(7.2303, 20.6581))
  soft(I[126], "SpreadAngle", Vector2.new(70, 70))
  I[126].Texture = tex(assets, "sim:impact_star4_2x2")
  I[126].Rate = 0
  I[126].Parent = I[124]
  I[127] = Instance.new("Part"); I[127].Name = "StickRing"
  I[127]:SetAttribute("SimPath", "StickRing")
  soft(I[127], "CFrame", CFrame.new(0, 2.6, -17.7, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[127], "Size", Vector3.new(1, 1, 1))
  soft(I[127], "Transparency", 1)
  I[127].Anchored = true; I[127].CanCollide = false; I[127].CanQuery = false; I[127].CanTouch = false; I[127].CastShadow = false
  I[127].Parent = folder
  I[128] = Instance.new("Attachment"); I[128].Name = "A"
  I[128]:SetAttribute("SimPath", "StickRing.A")
  soft(I[128], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[128].Parent = I[127]
  I[129] = Instance.new("ParticleEmitter"); I[129].Name = "Ring0"
  I[129]:SetAttribute("SimPath", "StickRing.A.Ring0")
  soft(I[129], "Brightness", 5)
  soft(I[129], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[129], "EmissionDirection", Enum.NormalId.Front)
  soft(I[129], "Enabled", true)
  soft(I[129], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[129], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[129], "FlipbookBlendFrames", false)
  soft(I[129], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[129], "LightEmission", 0.2)
  soft(I[129], "LightInfluence", 0)
  soft(I[129], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[129], "Rate", 0)
  soft(I[129], "Rotation", NumberRange.new(0, 360))
  soft(I[129], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(0.5, 3.4, 0), NumberSequenceKeypoint.new(1, 4, 0)}))
  soft(I[129], "Speed", NumberRange.new(0.0074, 0.0074))
  I[129].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[129], "ZOffset", 0.5)
  I[129].Rate = 0
  I[129].Parent = I[128]
  I[130] = Instance.new("ParticleEmitter"); I[130].Name = "Ring1"
  I[130]:SetAttribute("SimPath", "StickRing.A.Ring1")
  soft(I[130], "Brightness", 5)
  soft(I[130], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[130], "EmissionDirection", Enum.NormalId.Front)
  soft(I[130], "Enabled", true)
  soft(I[130], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[130], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[130], "FlipbookBlendFrames", false)
  soft(I[130], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[130], "LightEmission", 0.2)
  soft(I[130], "LightInfluence", 0)
  soft(I[130], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[130], "Rate", 0)
  soft(I[130], "Rotation", NumberRange.new(0, 360))
  soft(I[130], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(0.5, 5.1, 0), NumberSequenceKeypoint.new(1, 6, 0)}))
  soft(I[130], "Speed", NumberRange.new(0.0074, 0.0074))
  I[130].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[130], "ZOffset", 0.5)
  I[130].Rate = 0
  I[130].Parent = I[128]
  I[131] = meshPart(assets, "sim:plane"); I[131].Name = "Frost0"
  I[131]:SetAttribute("SimPath", "Frost0")
  soft(I[131], "CFrame", CFrame.new(0, 0.22, -18.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[131], "Size", Vector3.new(1.56, 0.05, 1.56))
  soft(I[131], "Color", Color3.new(1, 1, 1))
  soft(I[131], "Material", Enum.Material.SmoothPlastic)
  soft(I[131], "Transparency", 1)
  pcall(function() I[131].DoubleSided = true end)
  I[131].Anchored = true; I[131].CanCollide = false; I[131].CanQuery = false; I[131].CanTouch = false; I[131].CastShadow = false
  I[131].Parent = folder
  I[132] = Instance.new("SurfaceAppearance"); I[132].Name = "Look"
  I[132]:SetAttribute("SimPath", "Frost0.Look")
  soft(I[132], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[132], "Color", Color3.new(0.16, 0.68, 1))
  I[132].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[132], tex(assets, "sim:cc_frost__em"))
  soft(I[132], "EmissiveStrength", 1.6)
  soft(I[132], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[132].Parent = I[131]
  I[133] = meshPart(assets, "sim:plane"); I[133].Name = "Frost1"
  I[133]:SetAttribute("SimPath", "Frost1")
  soft(I[133], "CFrame", CFrame.new(0, 0.245, -18.5, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[133], "Size", Vector3.new(1.1544, 0.05, 1.1544))
  soft(I[133], "Color", Color3.new(1, 1, 1))
  soft(I[133], "Material", Enum.Material.SmoothPlastic)
  soft(I[133], "Transparency", 1)
  pcall(function() I[133].DoubleSided = true end)
  I[133].Anchored = true; I[133].CanCollide = false; I[133].CanQuery = false; I[133].CanTouch = false; I[133].CastShadow = false
  I[133].Parent = folder
  I[134] = Instance.new("SurfaceAppearance"); I[134].Name = "Look"
  I[134]:SetAttribute("SimPath", "Frost1.Look")
  soft(I[134], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[134], "Color", Color3.new(0.68, 0.93, 1))
  I[134].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[134], tex(assets, "sim:cc_frost__em"))
  soft(I[134], "EmissiveStrength", 2.1)
  soft(I[134], "EmissiveTint", Color3.new(0.68, 0.93, 1))
  I[134].Parent = I[133]
  I[135] = meshPart(assets, "sim:plane"); I[135].Name = "Frost2"
  I[135]:SetAttribute("SimPath", "Frost2")
  soft(I[135], "CFrame", CFrame.new(0, 0.27, -18.5, -0.6947, 0, 0.7193, 0, 1, 0, -0.7193, 0, -0.6947))
  soft(I[135], "Size", Vector3.new(1.794, 0.05, 1.794))
  soft(I[135], "Color", Color3.new(1, 1, 1))
  soft(I[135], "Material", Enum.Material.SmoothPlastic)
  soft(I[135], "Transparency", 1)
  pcall(function() I[135].DoubleSided = true end)
  I[135].Anchored = true; I[135].CanCollide = false; I[135].CanQuery = false; I[135].CanTouch = false; I[135].CastShadow = false
  I[135].Parent = folder
  I[136] = Instance.new("SurfaceAppearance"); I[136].Name = "Look"
  I[136]:SetAttribute("SimPath", "Frost2.Look")
  soft(I[136], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[136], "Color", Color3.new(0.05, 0.3, 1))
  I[136].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[136], tex(assets, "sim:glow_falloff__em"))
  soft(I[136], "EmissiveStrength", 1.5)
  soft(I[136], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[136].Parent = I[135]
  I[137] = Instance.new("Part"); I[137].Name = "Leak"
  I[137]:SetAttribute("SimPath", "Leak")
  soft(I[137], "CFrame", CFrame.new(0, 2.6, -17.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[137], "Size", Vector3.new(3, 3, 6))
  soft(I[137], "Transparency", 1)
  soft(I[137], "Shape", Enum.PartType.Ball)
  I[137].Anchored = true; I[137].CanCollide = false; I[137].CanQuery = false; I[137].CanTouch = false; I[137].CastShadow = false
  I[137].Parent = folder
  I[138] = Instance.new("ParticleEmitter"); I[138].Name = "Star"
  I[138]:SetAttribute("SimPath", "Leak.Star")
  soft(I[138], "Brightness", 4)
  soft(I[138], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[138], "Enabled", true)
  soft(I[138], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[138], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[138], "FlipbookStartRandom", true)
  soft(I[138], "Lifetime", NumberRange.new(0.45, 0.75))
  soft(I[138], "LightEmission", 0.9)
  soft(I[138], "LightInfluence", 0)
  soft(I[138], "Rate", 0)
  soft(I[138], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[138], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[138], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 0.85, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[138], "Speed", NumberRange.new(0.0738, 0.0738))
  I[138].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[138], "ZOffset", 3)
  I[138].Rate = 0
  I[138].Parent = I[137]
  I[139] = Instance.new("Part"); I[139].Name = "Boom"
  I[139]:SetAttribute("SimPath", "Boom")
  soft(I[139], "CFrame", CFrame.new(0, 2.6, -18.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[139], "Size", Vector3.new(1.84, 1.84, 1.84))
  soft(I[139], "Transparency", 1)
  soft(I[139], "Shape", Enum.PartType.Ball)
  I[139].Anchored = true; I[139].CanCollide = false; I[139].CanQuery = false; I[139].CanTouch = false; I[139].CastShadow = false
  I[139].Parent = folder
  I[140] = Instance.new("Attachment"); I[140].Name = "A"
  I[140]:SetAttribute("SimPath", "Boom.A")
  soft(I[140], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[140].Parent = I[139]
  I[141] = Instance.new("ParticleEmitter"); I[141].Name = "Flash"
  I[141]:SetAttribute("SimPath", "Boom.A.Flash")
  soft(I[141], "Brightness", 4)
  soft(I[141], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[141], "Enabled", true)
  soft(I[141], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[141], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[141], "FlipbookStartRandom", true)
  soft(I[141], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[141], "LightEmission", 1)
  soft(I[141], "LightInfluence", 0)
  soft(I[141], "Rate", 0)
  soft(I[141], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.875, 0), NumberSequenceKeypoint.new(1, 5.175, 0)}))
  soft(I[141], "Speed", NumberRange.new(0, 0))
  I[141].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[141], "ZOffset", 6)
  I[141].Rate = 0
  I[141].Parent = I[140]
  I[142] = Instance.new("ParticleEmitter"); I[142].Name = "Star"
  I[142]:SetAttribute("SimPath", "Boom.A.Star")
  soft(I[142], "Brightness", 7)
  soft(I[142], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[142], "Enabled", true)
  soft(I[142], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[142], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[142], "FlipbookBlendFrames", false)
  soft(I[142], "Lifetime", NumberRange.new(0.51, 0.51))
  soft(I[142], "LightInfluence", 0)
  soft(I[142], "Rate", 0)
  soft(I[142], "Rotation", NumberRange.new(0, 360))
  soft(I[142], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.45, 0), NumberSequenceKeypoint.new(1, 8.625, 0)}))
  soft(I[142], "Speed", NumberRange.new(0, 0))
  I[142].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[142], "ZOffset", 3)
  I[142].Rate = 0
  I[142].Parent = I[140]
  I[143] = Instance.new("ParticleEmitter"); I[143].Name = "Dark"
  I[143]:SetAttribute("SimPath", "Boom.A.Dark")
  soft(I[143], "Brightness", 3)
  soft(I[143], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[143], "Enabled", true)
  soft(I[143], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[143], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[143], "FlipbookBlendFrames", false)
  soft(I[143], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[143], "LightInfluence", 0)
  soft(I[143], "Rate", 0)
  soft(I[143], "Rotation", NumberRange.new(0, 360))
  soft(I[143], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.6, 0), NumberSequenceKeypoint.new(1, 10.0625, 0)}))
  soft(I[143], "Speed", NumberRange.new(0, 0))
  I[143].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[143], "ZOffset", 0.5)
  I[143].Rate = 0
  I[143].Parent = I[140]
  I[144] = Instance.new("ParticleEmitter"); I[144].Name = "Needles"
  I[144]:SetAttribute("SimPath", "Boom.Needles")
  soft(I[144], "Brightness", 4.5)
  soft(I[144], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[144], "Drag", 3.689)
  soft(I[144], "Enabled", true)
  soft(I[144], "Lifetime", NumberRange.new(0.3, 0.675))
  soft(I[144], "LightEmission", 0.5)
  soft(I[144], "LightInfluence", 0)
  soft(I[144], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[144], "Rate", 0)
  soft(I[144], "Rotation", NumberRange.new(90, 90))
  soft(I[144], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[144], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.4375, 0.5175), NumberSequenceKeypoint.new(0.6, 0.9775, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[144], "Speed", NumberRange.new(35.6352, 71.2703))
  soft(I[144], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[144].Texture = tex(assets, "sim:spark_needle")
  soft(I[144], "ZOffset", 2)
  I[144].Rate = 0
  I[144].Parent = I[139]
  I[145] = Instance.new("ParticleEmitter"); I[145].Name = "Slivers"
  I[145]:SetAttribute("SimPath", "Boom.Slivers")
  soft(I[145], "Acceleration", Vector3.new(0, -19.863, 0))
  soft(I[145], "Brightness", 6)
  soft(I[145], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[145], "Drag", 1.771)
  soft(I[145], "Enabled", true)
  soft(I[145], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[145], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[145], "FlipbookStartRandom", true)
  soft(I[145], "Lifetime", NumberRange.new(0.675, 1.35))
  soft(I[145], "LightInfluence", 0)
  soft(I[145], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[145], "Rate", 0)
  soft(I[145], "Rotation", NumberRange.new(90, 90))
  soft(I[145], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[145], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2875, 0), NumberSequenceKeypoint.new(0.12, 0.9775, 0.4025), NumberSequenceKeypoint.new(0.7, 0.805, 0.2875), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[145], "Speed", NumberRange.new(16.9691, 44.1197))
  I[145].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[145], "ZOffset", 2.5)
  I[145].Rate = 0
  I[145].Parent = I[139]
  I[146] = Instance.new("ParticleEmitter"); I[146].Name = "Mist"
  I[146]:SetAttribute("SimPath", "Boom.Mist")
  soft(I[146], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[146], "Brightness", 4)
  soft(I[146], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[146], "Drag", 2.213)
  soft(I[146], "Enabled", true)
  soft(I[146], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[146], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[146], "FlipbookBlendFrames", false)
  soft(I[146], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[146], "LightInfluence", 0.1)
  soft(I[146], "Rate", 0)
  soft(I[146], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[146], "Rotation", NumberRange.new(0, 360))
  soft(I[146], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[146], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.035, 0), NumberSequenceKeypoint.new(1, 3.45, 0.805)}))
  soft(I[146], "Speed", NumberRange.new(5.0907, 13.5753))
  I[146].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[146], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[146], "ZOffset", -1)
  I[146].Rate = 0
  I[146].Parent = I[139]
  I[147] = Instance.new("Part"); I[147].Name = "BoomSky"
  I[147]:SetAttribute("SimPath", "BoomSky")
  soft(I[147], "CFrame", CFrame.new(0, 2.6, -18.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[147], "Size", Vector3.new(1, 1, 1))
  soft(I[147], "Transparency", 1)
  I[147].Anchored = true; I[147].CanCollide = false; I[147].CanQuery = false; I[147].CanTouch = false; I[147].CastShadow = false
  I[147].Parent = folder
  I[148] = Instance.new("Attachment"); I[148].Name = "A"
  I[148]:SetAttribute("SimPath", "BoomSky.A")
  soft(I[148], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[148].Parent = I[147]
  I[149] = Instance.new("ParticleEmitter"); I[149].Name = "Up"
  I[149]:SetAttribute("SimPath", "BoomSky.A.Up")
  soft(I[149], "Acceleration", Vector3.new(0, -31.362, 0))
  soft(I[149], "Brightness", 6)
  soft(I[149], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[149], "Drag", 1.18)
  soft(I[149], "Enabled", true)
  soft(I[149], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[149], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[149], "FlipbookStartRandom", true)
  soft(I[149], "Lifetime", NumberRange.new(0.9, 1.725))
  soft(I[149], "LightInfluence", 0)
  soft(I[149], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[149], "Rate", 0)
  soft(I[149], "Rotation", NumberRange.new(90, 90))
  soft(I[149], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.23, 0), NumberSequenceKeypoint.new(0.15, 0.8625, 0.345), NumberSequenceKeypoint.new(0.7, 0.6325, 0.23), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[149], "Speed", NumberRange.new(28.8475, 59.3919))
  soft(I[149], "SpreadAngle", Vector2.new(42, 42))
  I[149].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[149], "ZOffset", 1)
  I[149].Rate = 0
  I[149].Parent = I[148]
  I[150] = Instance.new("ParticleEmitter"); I[150].Name = "Glitter"
  I[150]:SetAttribute("SimPath", "BoomSky.A.Glitter")
  soft(I[150], "Acceleration", Vector3.new(0, -13.59, 0))
  soft(I[150], "Brightness", 4)
  soft(I[150], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[150], "Drag", 1.18)
  soft(I[150], "Enabled", true)
  soft(I[150], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[150], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[150], "FlipbookStartRandom", true)
  soft(I[150], "Lifetime", NumberRange.new(1.05, 2.25))
  soft(I[150], "LightEmission", 1)
  soft(I[150], "LightInfluence", 0)
  soft(I[150], "Rate", 0)
  soft(I[150], "RotSpeed", NumberRange.new(-133.3333, 133.3333))
  soft(I[150], "Rotation", NumberRange.new(0, 360))
  soft(I[150], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.4025, 0.1438), NumberSequenceKeypoint.new(0.7, 0.23, 0.0862), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[150], "Speed", NumberRange.new(11.8784, 33.9382))
  soft(I[150], "SpreadAngle", Vector2.new(70, 70))
  I[150].Texture = tex(assets, "sim:impact_star4_2x2")
  I[150].Rate = 0
  I[150].Parent = I[148]
  I[151] = Instance.new("Part"); I[151].Name = "Wave"
  I[151]:SetAttribute("SimPath", "Wave")
  soft(I[151], "CFrame", CFrame.new(0, 0.45, -18.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[151], "Size", Vector3.new(3.12, 0.1, 3.12))
  soft(I[151], "Transparency", 1)
  I[151].Anchored = true; I[151].CanCollide = false; I[151].CanQuery = false; I[151].CanTouch = false; I[151].CastShadow = false
  I[151].Parent = folder
  I[152] = Instance.new("Attachment"); I[152].Name = "A"
  I[152]:SetAttribute("SimPath", "Wave.A")
  soft(I[152], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[152].Parent = I[151]
  I[153] = Instance.new("ParticleEmitter"); I[153].Name = "Ring0"
  I[153]:SetAttribute("SimPath", "Wave.A.Ring0")
  soft(I[153], "Brightness", 5)
  soft(I[153], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[153], "Enabled", true)
  soft(I[153], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[153], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[153], "FlipbookBlendFrames", false)
  soft(I[153], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[153], "LightEmission", 0.2)
  soft(I[153], "LightInfluence", 0)
  soft(I[153], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[153], "Rate", 0)
  soft(I[153], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.6, 0), NumberSequenceKeypoint.new(1, 13, 0)}))
  soft(I[153], "Speed", NumberRange.new(0.0074, 0.0074))
  I[153].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[153], "ZOffset", 0.3)
  I[153].Rate = 0
  I[153].Parent = I[152]
  I[154] = Instance.new("ParticleEmitter"); I[154].Name = "Ring1"
  I[154]:SetAttribute("SimPath", "Wave.A.Ring1")
  soft(I[154], "Brightness", 5)
  soft(I[154], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[154], "Enabled", true)
  soft(I[154], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[154], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[154], "FlipbookBlendFrames", false)
  soft(I[154], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[154], "LightEmission", 0.2)
  soft(I[154], "LightInfluence", 0)
  soft(I[154], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[154], "Rate", 0)
  soft(I[154], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.6, 0), NumberSequenceKeypoint.new(1, 10.14, 0)}))
  soft(I[154], "Speed", NumberRange.new(0.0074, 0.0074))
  I[154].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[154], "ZOffset", 0.25)
  I[154].Rate = 0
  I[154].Parent = I[152]
  I[155] = Instance.new("ParticleEmitter"); I[155].Name = "Race"
  I[155]:SetAttribute("SimPath", "Wave.Race")
  soft(I[155], "Brightness", 4)
  soft(I[155], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[155], "Drag", 3.689)
  soft(I[155], "Enabled", true)
  soft(I[155], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[155], "LightEmission", 0.6)
  soft(I[155], "LightInfluence", 0)
  soft(I[155], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[155], "Rate", 0)
  soft(I[155], "Rotation", NumberRange.new(90, 90))
  soft(I[155], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[155], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[155], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.664, 0.624), NumberSequenceKeypoint.new(0.5, 1.248, 0.416), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[155], "Speed", NumberRange.new(23.019, 50.6418))
  soft(I[155], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[155].Texture = tex(assets, "sim:spark_needle")
  I[155].Rate = 0
  I[155].Parent = I[151]
  I[156] = Instance.new("Part"); I[156].Name = "WaveSnow"
  I[156]:SetAttribute("SimPath", "WaveSnow")
  soft(I[156], "CFrame", CFrame.new(0, 2.392, -18.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[156], "Size", Vector3.new(5.2, 0.5, 5.2))
  soft(I[156], "Transparency", 1)
  I[156].Anchored = true; I[156].CanCollide = false; I[156].CanQuery = false; I[156].CanTouch = false; I[156].CastShadow = false
  I[156].Parent = folder
  I[157] = Instance.new("ParticleEmitter"); I[157].Name = "Puffs"
  I[157]:SetAttribute("SimPath", "WaveSnow.Puffs")
  soft(I[157], "Acceleration", Vector3.new(0, 1.568, 0))
  soft(I[157], "Brightness", 4.5)
  soft(I[157], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[157], "Drag", 2.213)
  soft(I[157], "Enabled", true)
  soft(I[157], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[157], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[157], "FlipbookBlendFrames", false)
  soft(I[157], "Lifetime", NumberRange.new(0.825, 1.5))
  soft(I[157], "LightInfluence", 0)
  soft(I[157], "Rate", 0)
  soft(I[157], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[157], "Rotation", NumberRange.new(0, 360))
  soft(I[157], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[157], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[157], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.52, 0.208), NumberSequenceKeypoint.new(0.3, 1.768, 0.52), NumberSequenceKeypoint.new(0.6, 1.456, 0.416), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[157], "Speed", NumberRange.new(13.8114, 24.5536))
  I[157].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[157], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[157].Rate = 0
  I[157].Parent = I[156]
  I[158] = meshPart(assets, "sim:dome"); I[158].Name = "WaveDome"
  I[158]:SetAttribute("SimPath", "WaveDome")
  soft(I[158], "CFrame", CFrame.new(0, 0.1, -18.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[158], "Size", Vector3.new(2, 1, 2))
  soft(I[158], "Color", Color3.new(1, 1, 1))
  soft(I[158], "Material", Enum.Material.SmoothPlastic)
  soft(I[158], "Transparency", 1)
  pcall(function() I[158].DoubleSided = true end)
  I[158].Anchored = true; I[158].CanCollide = false; I[158].CanQuery = false; I[158].CanTouch = false; I[158].CastShadow = false
  I[158].Parent = folder
  I[159] = Instance.new("SurfaceAppearance"); I[159].Name = "Look"
  I[159]:SetAttribute("SimPath", "WaveDome.Look")
  soft(I[159], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[159], "Color", Color3.new(0.16, 0.68, 1))
  I[159].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[159], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[159], "EmissiveStrength", 2.2)
  soft(I[159], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[159].Parent = I[158]
  I[160] = meshPart(assets, "sim:cc_spike_0"); I[160].Name = "Tree0"
  I[160]:SetAttribute("SimPath", "Tree0")
  soft(I[160], "CFrame", CFrame.new(0.12, -3.7896, -19.1684, -0.9921, 0.0371, -0.1195, 0.0822, 0.9135, -0.3983, 0.0944, -0.405, -0.9094))
  soft(I[160], "Size", Vector3.new(2.979, 7.2, 3.233))
  soft(I[160], "Color", Color3.new(1, 1, 1))
  soft(I[160], "Material", Enum.Material.SmoothPlastic)
  soft(I[160], "Transparency", 1)
  pcall(function() I[160].DoubleSided = true end)
  I[160].Anchored = true; I[160].CanCollide = false; I[160].CanQuery = false; I[160].CanTouch = false; I[160].CastShadow = false
  I[160].Parent = folder
  I[161] = Instance.new("SurfaceAppearance"); I[161].Name = "Look"
  I[161]:SetAttribute("SimPath", "Tree0.Look")
  soft(I[161], "Color", Color3.new(0.86, 0.93, 1))
  I[161].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[161], tex(assets, "sim:cc_ice__em"))
  soft(I[161], "EmissiveStrength", 0.22)
  soft(I[161], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[161].Parent = I[160]
  I[162] = meshPart(assets, "sim:cc_spike_0"); I[162].Name = "Tree0Glow"
  I[162]:SetAttribute("SimPath", "Tree0Glow")
  soft(I[162], "CFrame", CFrame.new(0.12, -3.7896, -19.1684, -0.9921, 0.0371, -0.1195, 0.0822, 0.9135, -0.3983, 0.0944, -0.405, -0.9094))
  soft(I[162], "Size", Vector3.new(3.128, 7.56, 3.3947))
  soft(I[162], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[162], "Material", Enum.Material.Neon)
  soft(I[162], "Transparency", 1)
  pcall(function() I[162].DoubleSided = true end)
  I[162].Anchored = true; I[162].CanCollide = false; I[162].CanQuery = false; I[162].CanTouch = false; I[162].CastShadow = false
  I[162].Parent = folder
  I[163] = meshPart(assets, "sim:cc_spike_1"); I[163].Name = "Tree1"
  I[163]:SetAttribute("SimPath", "Tree1")
  soft(I[163], "CFrame", CFrame.new(-0.9878, -1.8875, -19.5756, 0.1624, -0.3739, 0.9131, -0.4636, 0.788, 0.4051, -0.871, -0.4891, -0.0454))
  soft(I[163], "Size", Vector3.new(1.324, 4.234, 1.357))
  soft(I[163], "Color", Color3.new(1, 1, 1))
  soft(I[163], "Material", Enum.Material.SmoothPlastic)
  soft(I[163], "Transparency", 1)
  pcall(function() I[163].DoubleSided = true end)
  I[163].Anchored = true; I[163].CanCollide = false; I[163].CanQuery = false; I[163].CanTouch = false; I[163].CastShadow = false
  I[163].Parent = folder
  I[164] = Instance.new("SurfaceAppearance"); I[164].Name = "Look"
  I[164]:SetAttribute("SimPath", "Tree1.Look")
  soft(I[164], "Color", Color3.new(0.86, 0.93, 1))
  I[164].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[164], tex(assets, "sim:cc_ice__em"))
  soft(I[164], "EmissiveStrength", 0.22)
  soft(I[164], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[164].Parent = I[163]
  I[165] = meshPart(assets, "sim:cc_spike_2"); I[165].Name = "Tree2"
  I[165]:SetAttribute("SimPath", "Tree2")
  soft(I[165], "CFrame", CFrame.new(-0.8696, -3.2924, -18.6796, -0.099, -0.4033, -0.9097, 0.014, 0.9135, -0.4065, 0.995, -0.053, -0.0848))
  soft(I[165], "Size", Vector3.new(2.047, 6.249, 2.644))
  soft(I[165], "Color", Color3.new(1, 1, 1))
  soft(I[165], "Material", Enum.Material.SmoothPlastic)
  soft(I[165], "Transparency", 1)
  pcall(function() I[165].DoubleSided = true end)
  I[165].Anchored = true; I[165].CanCollide = false; I[165].CanQuery = false; I[165].CanTouch = false; I[165].CastShadow = false
  I[165].Parent = folder
  I[166] = Instance.new("SurfaceAppearance"); I[166].Name = "Look"
  I[166]:SetAttribute("SimPath", "Tree2.Look")
  soft(I[166], "Color", Color3.new(0.86, 0.93, 1))
  I[166].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[166], tex(assets, "sim:cc_ice__em"))
  soft(I[166], "EmissiveStrength", 0.22)
  soft(I[166], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[166].Parent = I[165]
  I[167] = meshPart(assets, "sim:cc_spike_2"); I[167].Name = "Tree2Glow"
  I[167]:SetAttribute("SimPath", "Tree2Glow")
  soft(I[167], "CFrame", CFrame.new(-0.8696, -3.2924, -18.6796, -0.099, -0.4033, -0.9097, 0.014, 0.9135, -0.4065, 0.995, -0.053, -0.0848))
  soft(I[167], "Size", Vector3.new(2.1494, 6.5615, 2.7762))
  soft(I[167], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[167], "Material", Enum.Material.Neon)
  soft(I[167], "Transparency", 1)
  pcall(function() I[167].DoubleSided = true end)
  I[167].Anchored = true; I[167].CanCollide = false; I[167].CanQuery = false; I[167].CanTouch = false; I[167].CastShadow = false
  I[167].Parent = folder
  I[168] = meshPart(assets, "sim:cc_spike_0"); I[168].Name = "Tree3"
  I[168]:SetAttribute("SimPath", "Tree3")
  soft(I[168], "CFrame", CFrame.new(-1.2979, -2.028, -18.0663, -0.5575, -0.5776, -0.5964, -0.5715, 0.788, -0.2289, 0.6022, 0.2132, -0.7694))
  soft(I[168], "Size", Vector3.new(1.877, 4.535, 2.037))
  soft(I[168], "Color", Color3.new(1, 1, 1))
  soft(I[168], "Material", Enum.Material.SmoothPlastic)
  soft(I[168], "Transparency", 1)
  pcall(function() I[168].DoubleSided = true end)
  I[168].Anchored = true; I[168].CanCollide = false; I[168].CanQuery = false; I[168].CanTouch = false; I[168].CastShadow = false
  I[168].Parent = folder
  I[169] = Instance.new("SurfaceAppearance"); I[169].Name = "Look"
  I[169]:SetAttribute("SimPath", "Tree3.Look")
  soft(I[169], "Color", Color3.new(0.86, 0.93, 1))
  I[169].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[169], tex(assets, "sim:cc_ice__em"))
  soft(I[169], "EmissiveStrength", 0.22)
  soft(I[169], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[169].Parent = I[168]
  I[170] = meshPart(assets, "sim:cc_spike_1"); I[170].Name = "Tree4"
  I[170]:SetAttribute("SimPath", "Tree4")
  soft(I[170], "CFrame", CFrame.new(-0.4548, -3.4103, -17.9728, 0.912, -0.1707, -0.3729, 0.0047, 0.9135, -0.4067, 0.4101, 0.3692, 0.834))
  soft(I[170], "Size", Vector3.new(2.056, 6.576, 2.108))
  soft(I[170], "Color", Color3.new(1, 1, 1))
  soft(I[170], "Material", Enum.Material.SmoothPlastic)
  soft(I[170], "Transparency", 1)
  pcall(function() I[170].DoubleSided = true end)
  I[170].Anchored = true; I[170].CanCollide = false; I[170].CanQuery = false; I[170].CanTouch = false; I[170].CastShadow = false
  I[170].Parent = folder
  I[171] = Instance.new("SurfaceAppearance"); I[171].Name = "Look"
  I[171]:SetAttribute("SimPath", "Tree4.Look")
  soft(I[171], "Color", Color3.new(0.86, 0.93, 1))
  I[171].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[171], tex(assets, "sim:cc_ice__em"))
  soft(I[171], "EmissiveStrength", 0.22)
  soft(I[171], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[171].Parent = I[170]
  I[172] = meshPart(assets, "sim:cc_spike_1"); I[172].Name = "Tree4Glow"
  I[172]:SetAttribute("SimPath", "Tree4Glow")
  soft(I[172], "CFrame", CFrame.new(-0.4548, -3.4103, -17.9728, 0.912, -0.1707, -0.3729, 0.0047, 0.9135, -0.4067, 0.4101, 0.3692, 0.834))
  soft(I[172], "Size", Vector3.new(2.1588, 6.9048, 2.2134))
  soft(I[172], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[172], "Material", Enum.Material.Neon)
  soft(I[172], "Transparency", 1)
  pcall(function() I[172].DoubleSided = true end)
  I[172].Anchored = true; I[172].CanCollide = false; I[172].CanQuery = false; I[172].CanTouch = false; I[172].CastShadow = false
  I[172].Parent = folder
  I[173] = meshPart(assets, "sim:cc_spike_2"); I[173].Name = "Tree5"
  I[173]:SetAttribute("SimPath", "Tree5")
  soft(I[173], "CFrame", CFrame.new(0.8206, -1.8399, -17.1781, -0.9316, 0.307, 0.1948, 0.3636, 0.788, 0.4968, -0.001, 0.5337, -0.8457))
  soft(I[173], "Size", Vector3.new(1.333, 4.07, 1.722))
  soft(I[173], "Color", Color3.new(1, 1, 1))
  soft(I[173], "Material", Enum.Material.SmoothPlastic)
  soft(I[173], "Transparency", 1)
  pcall(function() I[173].DoubleSided = true end)
  I[173].Anchored = true; I[173].CanCollide = false; I[173].CanQuery = false; I[173].CanTouch = false; I[173].CastShadow = false
  I[173].Parent = folder
  I[174] = Instance.new("SurfaceAppearance"); I[174].Name = "Look"
  I[174]:SetAttribute("SimPath", "Tree5.Look")
  soft(I[174], "Color", Color3.new(0.86, 0.93, 1))
  I[174].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[174], tex(assets, "sim:cc_ice__em"))
  soft(I[174], "EmissiveStrength", 0.22)
  soft(I[174], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[174].Parent = I[173]
  I[175] = meshPart(assets, "sim:cc_spike_0"); I[175].Name = "Tree6"
  I[175]:SetAttribute("SimPath", "Tree6")
  soft(I[175], "CFrame", CFrame.new(0.5896, -3.7062, -18.1618, 0.6195, 0.3736, 0.6904, -0.1168, 0.9135, -0.3896, -0.7763, 0.1607, 0.6096))
  soft(I[175], "Size", Vector3.new(2.925, 7.068, 3.174))
  soft(I[175], "Color", Color3.new(1, 1, 1))
  soft(I[175], "Material", Enum.Material.SmoothPlastic)
  soft(I[175], "Transparency", 1)
  pcall(function() I[175].DoubleSided = true end)
  I[175].Anchored = true; I[175].CanCollide = false; I[175].CanQuery = false; I[175].CanTouch = false; I[175].CastShadow = false
  I[175].Parent = folder
  I[176] = Instance.new("SurfaceAppearance"); I[176].Name = "Look"
  I[176]:SetAttribute("SimPath", "Tree6.Look")
  soft(I[176], "Color", Color3.new(0.86, 0.93, 1))
  I[176].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[176], tex(assets, "sim:cc_ice__em"))
  soft(I[176], "EmissiveStrength", 0.22)
  soft(I[176], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[176].Parent = I[175]
  I[177] = meshPart(assets, "sim:cc_spike_0"); I[177].Name = "Tree6Glow"
  I[177]:SetAttribute("SimPath", "Tree6Glow")
  soft(I[177], "CFrame", CFrame.new(0.5896, -3.7062, -18.1618, 0.6195, 0.3736, 0.6904, -0.1168, 0.9135, -0.3896, -0.7763, 0.1607, 0.6096))
  soft(I[177], "Size", Vector3.new(3.0713, 7.4214, 3.3327))
  soft(I[177], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[177], "Material", Enum.Material.Neon)
  soft(I[177], "Transparency", 1)
  pcall(function() I[177].DoubleSided = true end)
  I[177].Anchored = true; I[177].CanCollide = false; I[177].CanQuery = false; I[177].CanTouch = false; I[177].CastShadow = false
  I[177].Parent = folder
  I[178] = meshPart(assets, "sim:cc_spike_1"); I[178].Name = "Tree7"
  I[178]:SetAttribute("SimPath", "Tree7")
  soft(I[178], "CFrame", CFrame.new(1.6072, -1.6529, -18.9877, 0.6436, 0.6004, -0.4747, -0.375, 0.788, 0.4883, 0.6672, -0.1362, 0.7323))
  soft(I[178], "Size", Vector3.new(1.149, 3.675, 1.178))
  soft(I[178], "Color", Color3.new(1, 1, 1))
  soft(I[178], "Material", Enum.Material.SmoothPlastic)
  soft(I[178], "Transparency", 1)
  pcall(function() I[178].DoubleSided = true end)
  I[178].Anchored = true; I[178].CanCollide = false; I[178].CanQuery = false; I[178].CanTouch = false; I[178].CastShadow = false
  I[178].Parent = folder
  I[179] = Instance.new("SurfaceAppearance"); I[179].Name = "Look"
  I[179]:SetAttribute("SimPath", "Tree7.Look")
  soft(I[179], "Color", Color3.new(0.86, 0.93, 1))
  I[179].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[179], tex(assets, "sim:cc_ice__em"))
  soft(I[179], "EmissiveStrength", 0.22)
  soft(I[179], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[179].Parent = I[178]
  I[180] = meshPart(assets, "sim:cc_spike_2"); I[180].Name = "Tree8"
  I[180]:SetAttribute("SimPath", "Tree8")
  soft(I[180], "CFrame", CFrame.new(0.196, -4.0739, -18.9102, 0.6636, 0.2465, -0.7063, 0.0842, 0.9135, 0.3979, 0.7433, -0.3235, 0.5855))
  soft(I[180], "Size", Vector3.new(2.558, 7.807, 3.303))
  soft(I[180], "Color", Color3.new(1, 1, 1))
  soft(I[180], "Material", Enum.Material.SmoothPlastic)
  soft(I[180], "Transparency", 1)
  pcall(function() I[180].DoubleSided = true end)
  I[180].Anchored = true; I[180].CanCollide = false; I[180].CanQuery = false; I[180].CanTouch = false; I[180].CastShadow = false
  I[180].Parent = folder
  I[181] = Instance.new("SurfaceAppearance"); I[181].Name = "Look"
  I[181]:SetAttribute("SimPath", "Tree8.Look")
  soft(I[181], "Color", Color3.new(0.86, 0.93, 1))
  I[181].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[181], tex(assets, "sim:cc_ice__em"))
  soft(I[181], "EmissiveStrength", 0.22)
  soft(I[181], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[181].Parent = I[180]
  I[182] = meshPart(assets, "sim:cc_spike_2"); I[182].Name = "Tree8Glow"
  I[182]:SetAttribute("SimPath", "Tree8Glow")
  soft(I[182], "CFrame", CFrame.new(0.196, -4.0739, -18.9102, 0.6636, 0.2465, -0.7063, 0.0842, 0.9135, 0.3979, 0.7433, -0.3235, 0.5855))
  soft(I[182], "Size", Vector3.new(2.6859, 8.1974, 3.4682))
  soft(I[182], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[182], "Material", Enum.Material.Neon)
  soft(I[182], "Transparency", 1)
  pcall(function() I[182].DoubleSided = true end)
  I[182].Anchored = true; I[182].CanCollide = false; I[182].CanQuery = false; I[182].CanTouch = false; I[182].CastShadow = false
  I[182].Parent = folder
  I[183] = Instance.new("Part"); I[183].Name = "Snow"
  I[183]:SetAttribute("SimPath", "Snow")
  soft(I[183], "CFrame", CFrame.new(0, 8.5, -18.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[183], "Size", Vector3.new(12, 0.5, 11))
  soft(I[183], "Transparency", 1)
  I[183].Anchored = true; I[183].CanCollide = false; I[183].CanQuery = false; I[183].CanTouch = false; I[183].CastShadow = false
  I[183].Parent = folder
  I[184] = Instance.new("ParticleEmitter"); I[184].Name = "Snow"
  I[184]:SetAttribute("SimPath", "Snow.Snow")
  soft(I[184], "Acceleration", Vector3.new(0.784, -0.523, 0))
  soft(I[184], "Brightness", 6)
  soft(I[184], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[184], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[184], "Enabled", true)
  soft(I[184], "Lifetime", NumberRange.new(1.5, 2.55))
  soft(I[184], "LightEmission", 0.6)
  soft(I[184], "LightInfluence", 0)
  soft(I[184], "Rate", 0)
  soft(I[184], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.15, 0.18, 0.07), NumberSequenceKeypoint.new(0.8, 0.14, 0.05), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[184], "Speed", NumberRange.new(2.2134, 5.1645))
  soft(I[184], "SpreadAngle", Vector2.new(25, 25))
  I[184].Texture = tex(assets, "sim:glow_soft")
  I[184].Rate = 0
  I[184].Parent = I[183]
  I[185] = Instance.new("ParticleEmitter"); I[185].Name = "Flakes"
  I[185]:SetAttribute("SimPath", "Snow.Flakes")
  soft(I[185], "Brightness", 6)
  soft(I[185], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[185], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[185], "Enabled", true)
  soft(I[185], "Lifetime", NumberRange.new(1.5, 2.4))
  soft(I[185], "LightEmission", 0.6)
  soft(I[185], "LightInfluence", 0)
  soft(I[185], "Rate", 0)
  soft(I[185], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[185], "Rotation", NumberRange.new(0, 360))
  soft(I[185], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.375, 0.15), NumberSequenceKeypoint.new(0.8, 0.3, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[185], "Speed", NumberRange.new(2.2134, 4.4267))
  soft(I[185], "SpreadAngle", Vector2.new(30, 30))
  I[185].Texture = tex(assets, "sim:cc_flake")
  I[185].Rate = 0
  I[185].Parent = I[183]
  I[186] = Instance.new("Part"); I[186].Name = "Break"
  I[186]:SetAttribute("SimPath", "Break")
  soft(I[186], "CFrame", CFrame.new(0, 2.3, -18.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[186], "Size", Vector3.new(6, 4.6, 6))
  soft(I[186], "Transparency", 1)
  I[186].Anchored = true; I[186].CanCollide = false; I[186].CanQuery = false; I[186].CanTouch = false; I[186].CastShadow = false
  I[186].Parent = folder
  I[187] = Instance.new("ParticleEmitter"); I[187].Name = "Slivers"
  I[187]:SetAttribute("SimPath", "Break.Slivers")
  soft(I[187], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[187], "Brightness", 6)
  soft(I[187], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[187], "Drag", 1.328)
  soft(I[187], "Enabled", true)
  soft(I[187], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[187], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[187], "FlipbookStartRandom", true)
  soft(I[187], "Lifetime", NumberRange.new(0.75, 1.5))
  soft(I[187], "LightInfluence", 0)
  soft(I[187], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[187], "Rate", 0)
  soft(I[187], "Rotation", NumberRange.new(90, 90))
  soft(I[187], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[187], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0.36), NumberSequenceKeypoint.new(0.7, 0.66, 0.24), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[187], "Speed", NumberRange.new(11.8046, 33.9382))
  soft(I[187], "SpreadAngle", Vector2.new(60, 60))
  I[187].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[187], "ZOffset", 1)
  I[187].Rate = 0
  I[187].Parent = I[186]
  I[188] = Instance.new("ParticleEmitter"); I[188].Name = "Powder"
  I[188]:SetAttribute("SimPath", "Break.Powder")
  soft(I[188], "Brightness", 4.5)
  soft(I[188], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[188], "Drag", 1.476)
  soft(I[188], "Enabled", true)
  soft(I[188], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[188], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[188], "FlipbookBlendFrames", false)
  soft(I[188], "Lifetime", NumberRange.new(0.675, 1.2))
  soft(I[188], "LightInfluence", 0)
  soft(I[188], "Rate", 0)
  soft(I[188], "Rotation", NumberRange.new(0, 360))
  soft(I[188], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[188], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.3, 2.04, 0.6), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[188], "Speed", NumberRange.new(2.2134, 6.6401))
  I[188].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[188], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.1, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  I[188].Rate = 0
  I[188].Parent = I[186]
  I[189] = Instance.new("ParticleEmitter"); I[189].Name = "Glint"
  I[189]:SetAttribute("SimPath", "Break.Glint")
  soft(I[189], "Brightness", 4)
  soft(I[189], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[189], "Enabled", true)
  soft(I[189], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[189], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[189], "FlipbookStartRandom", true)
  soft(I[189], "Lifetime", NumberRange.new(0.18, 0.45))
  soft(I[189], "LightEmission", 1)
  soft(I[189], "LightInfluence", 0)
  soft(I[189], "Rate", 0)
  soft(I[189], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[189], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.56, 0.48), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[189], "Speed", NumberRange.new(0.0738, 0.0738))
  I[189].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[189], "ZOffset", 4)
  I[189].Rate = 0
  I[189].Parent = I[186]
  I[190] = meshPart(assets, "sim:cc_chunk_2"); I[190].Name = "BreakBit0"
  I[190]:SetAttribute("SimPath", "BreakBit0")
  soft(I[190], "CFrame", CFrame.new(0.5374, 1.8739, -18.9982, -0.088, 0, -0.9961, 0.8558, 0.5117, -0.0756, 0.5097, -0.8591, -0.0451))
  soft(I[190], "Size", Vector3.new(1.1841, 1.5955, 1.0948))
  soft(I[190], "Color", Color3.new(1, 1, 1))
  soft(I[190], "Material", Enum.Material.SmoothPlastic)
  soft(I[190], "Transparency", 1)
  pcall(function() I[190].DoubleSided = true end)
  I[190].Anchored = true; I[190].CanCollide = false; I[190].CanQuery = false; I[190].CanTouch = false; I[190].CastShadow = false
  I[190].Parent = folder
  I[191] = Instance.new("SurfaceAppearance"); I[191].Name = "Look"
  I[191]:SetAttribute("SimPath", "BreakBit0.Look")
  soft(I[191], "Color", Color3.new(1.0174, 0.927, 1.0015))
  I[191].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[191], tex(assets, "sim:cc_ice__em"))
  soft(I[191], "EmissiveStrength", 1.1)
  soft(I[191], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[191].Parent = I[190]
  I[192] = meshPart(assets, "sim:cc_chunk_0"); I[192].Name = "BreakBit1"
  I[192]:SetAttribute("SimPath", "BreakBit1")
  soft(I[192], "CFrame", CFrame.new(-0.0662, 2.0009, -19.0569, -0.9758, 0, 0.2188, 0.0375, 0.9852, 0.1674, -0.2155, 0.1716, -0.9613))
  soft(I[192], "Size", Vector3.new(0.7405, 1.1915, 0.6713))
  soft(I[192], "Color", Color3.new(1, 1, 1))
  soft(I[192], "Material", Enum.Material.SmoothPlastic)
  soft(I[192], "Transparency", 1)
  pcall(function() I[192].DoubleSided = true end)
  I[192].Anchored = true; I[192].CanCollide = false; I[192].CanQuery = false; I[192].CanTouch = false; I[192].CastShadow = false
  I[192].Parent = folder
  I[193] = Instance.new("SurfaceAppearance"); I[193].Name = "Look"
  I[193]:SetAttribute("SimPath", "BreakBit1.Look")
  soft(I[193], "Color", Color3.new(0.9296, 0.945, 1.0729))
  I[193].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[193], tex(assets, "sim:cc_ice__em"))
  soft(I[193], "EmissiveStrength", 1.1)
  soft(I[193], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[193].Parent = I[192]
  I[194] = meshPart(assets, "sim:cc_chunk_1"); I[194].Name = "BreakBit2"
  I[194]:SetAttribute("SimPath", "BreakBit2")
  soft(I[194], "CFrame", CFrame.new(-0.3818, 2.3761, -18.1439, 0.8327, 0, -0.5538, 0.5511, -0.0979, 0.8287, -0.0542, -0.9952, -0.0815))
  soft(I[194], "Size", Vector3.new(0.8497, 1.3207, 0.6536))
  soft(I[194], "Color", Color3.new(1, 1, 1))
  soft(I[194], "Material", Enum.Material.SmoothPlastic)
  soft(I[194], "Transparency", 1)
  pcall(function() I[194].DoubleSided = true end)
  I[194].Anchored = true; I[194].CanCollide = false; I[194].CanQuery = false; I[194].CanTouch = false; I[194].CastShadow = false
  I[194].Parent = folder
  I[195] = Instance.new("SurfaceAppearance"); I[195].Name = "Look"
  I[195]:SetAttribute("SimPath", "BreakBit2.Look")
  soft(I[195], "Color", Color3.new(1.0407, 1.0474, 0.9384))
  I[195].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[195], tex(assets, "sim:cc_ice__em"))
  soft(I[195], "EmissiveStrength", 1.1)
  soft(I[195], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[195].Parent = I[194]
  I[196] = meshPart(assets, "sim:cc_chunk_2"); I[196].Name = "BreakBit3"
  I[196]:SetAttribute("SimPath", "BreakBit3")
  soft(I[196], "CFrame", CFrame.new(0.001, 2.3389, -18.6753, 0.8079, 0, -0.5893, 0.3956, 0.7411, 0.5424, 0.4367, -0.6714, 0.5988))
  soft(I[196], "Size", Vector3.new(1.1617, 1.5652, 1.074))
  soft(I[196], "Color", Color3.new(1, 1, 1))
  soft(I[196], "Material", Enum.Material.SmoothPlastic)
  soft(I[196], "Transparency", 1)
  pcall(function() I[196].DoubleSided = true end)
  I[196].Anchored = true; I[196].CanCollide = false; I[196].CanQuery = false; I[196].CanTouch = false; I[196].CastShadow = false
  I[196].Parent = folder
  I[197] = Instance.new("SurfaceAppearance"); I[197].Name = "Look"
  I[197]:SetAttribute("SimPath", "BreakBit3.Look")
  soft(I[197], "Color", Color3.new(0.9653, 0.9919, 1.0801))
  I[197].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[197], tex(assets, "sim:cc_ice__em"))
  soft(I[197], "EmissiveStrength", 1.1)
  soft(I[197], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[197].Parent = I[196]
  I[198] = meshPart(assets, "sim:cc_chunk_0"); I[198].Name = "BreakBit4"
  I[198]:SetAttribute("SimPath", "BreakBit4")
  soft(I[198], "CFrame", CFrame.new(-0.2285, 2.4144, -18.2526, -0.9938, 0, -0.1113, 0.003, -0.9996, -0.0265, -0.1112, -0.0267, 0.9934))
  soft(I[198], "Size", Vector3.new(0.9613, 1.5467, 0.8714))
  soft(I[198], "Color", Color3.new(1, 1, 1))
  soft(I[198], "Material", Enum.Material.SmoothPlastic)
  soft(I[198], "Transparency", 1)
  pcall(function() I[198].DoubleSided = true end)
  I[198].Anchored = true; I[198].CanCollide = false; I[198].CanQuery = false; I[198].CanTouch = false; I[198].CastShadow = false
  I[198].Parent = folder
  I[199] = Instance.new("SurfaceAppearance"); I[199].Name = "Look"
  I[199]:SetAttribute("SimPath", "BreakBit4.Look")
  soft(I[199], "Color", Color3.new(1.0129, 0.997, 0.928))
  I[199].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[199], tex(assets, "sim:cc_ice__em"))
  soft(I[199], "EmissiveStrength", 1.1)
  soft(I[199], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[199].Parent = I[198]
  I[200] = meshPart(assets, "sim:cc_chunk_1"); I[200].Name = "BreakBit5"
  I[200]:SetAttribute("SimPath", "BreakBit5")
  soft(I[200], "CFrame", CFrame.new(0.2937, 1.8753, -18.3165, 0.1464, 0, 0.9892, 0.9788, -0.1446, -0.1449, 0.1431, 0.9895, -0.0212))
  soft(I[200], "Size", Vector3.new(0.5484, 0.8523, 0.4218))
  soft(I[200], "Color", Color3.new(1, 1, 1))
  soft(I[200], "Material", Enum.Material.SmoothPlastic)
  soft(I[200], "Transparency", 1)
  pcall(function() I[200].DoubleSided = true end)
  I[200].Anchored = true; I[200].CanCollide = false; I[200].CanQuery = false; I[200].CanTouch = false; I[200].CastShadow = false
  I[200].Parent = folder
  I[201] = Instance.new("SurfaceAppearance"); I[201].Name = "Look"
  I[201]:SetAttribute("SimPath", "BreakBit5.Look")
  soft(I[201], "Color", Color3.new(1.0689, 0.8766, 0.9806))
  I[201].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[201], tex(assets, "sim:cc_ice__em"))
  soft(I[201], "EmissiveStrength", 1.1)
  soft(I[201], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[201].Parent = I[200]
  I[202] = meshPart(assets, "sim:cc_chunk_2"); I[202].Name = "BreakBit6"
  I[202]:SetAttribute("SimPath", "BreakBit6")
  soft(I[202], "CFrame", CFrame.new(0.2073, 1.8897, -17.9545, -0.1289, 0, -0.9917, -0.1572, 0.9873, 0.0204, 0.9791, 0.1586, -0.1273))
  soft(I[202], "Size", Vector3.new(0.6192, 0.8342, 0.5725))
  soft(I[202], "Color", Color3.new(1, 1, 1))
  soft(I[202], "Material", Enum.Material.SmoothPlastic)
  soft(I[202], "Transparency", 1)
  pcall(function() I[202].DoubleSided = true end)
  I[202].Anchored = true; I[202].CanCollide = false; I[202].CanQuery = false; I[202].CanTouch = false; I[202].CastShadow = false
  I[202].Parent = folder
  I[203] = Instance.new("SurfaceAppearance"); I[203].Name = "Look"
  I[203]:SetAttribute("SimPath", "BreakBit6.Look")
  soft(I[203], "Color", Color3.new(0.8553, 0.9139, 1.0533))
  I[203].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[203], tex(assets, "sim:cc_ice__em"))
  soft(I[203], "EmissiveStrength", 1.1)
  soft(I[203], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[203].Parent = I[202]
  I[204] = meshPart(assets, "sim:cc_chunk_0"); I[204].Name = "BreakBit7"
  I[204]:SetAttribute("SimPath", "BreakBit7")
  soft(I[204], "CFrame", CFrame.new(0.1383, 2.2855, -18.9643, 0.9813, 0, 0.1924, 0.1642, -0.521, -0.8376, 0.1002, 0.8536, -0.5112))
  soft(I[204], "Size", Vector3.new(0.6203, 0.9981, 0.5623))
  soft(I[204], "Color", Color3.new(1, 1, 1))
  soft(I[204], "Material", Enum.Material.SmoothPlastic)
  soft(I[204], "Transparency", 1)
  pcall(function() I[204].DoubleSided = true end)
  I[204].Anchored = true; I[204].CanCollide = false; I[204].CanQuery = false; I[204].CanTouch = false; I[204].CastShadow = false
  I[204].Parent = folder
  I[205] = Instance.new("SurfaceAppearance"); I[205].Name = "Look"
  I[205]:SetAttribute("SimPath", "BreakBit7.Look")
  soft(I[205], "Color", Color3.new(0.9622, 1.0415, 1.035))
  I[205].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[205], tex(assets, "sim:cc_ice__em"))
  soft(I[205], "EmissiveStrength", 1.1)
  soft(I[205], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[205].Parent = I[204]
  I[206] = meshPart(assets, "sim:cc_chunk_1"); I[206].Name = "BreakBit8"
  I[206]:SetAttribute("SimPath", "BreakBit8")
  soft(I[206], "CFrame", CFrame.new(-0.0626, 2.3649, -18.947, -0.7822, 0, 0.623, -0.317, -0.8609, -0.398, 0.5363, -0.5088, 0.6734))
  soft(I[206], "Size", Vector3.new(0.4926, 0.7656, 0.3789))
  soft(I[206], "Color", Color3.new(1, 1, 1))
  soft(I[206], "Material", Enum.Material.SmoothPlastic)
  soft(I[206], "Transparency", 1)
  pcall(function() I[206].DoubleSided = true end)
  I[206].Anchored = true; I[206].CanCollide = false; I[206].CanQuery = false; I[206].CanTouch = false; I[206].CastShadow = false
  I[206].Parent = folder
  I[207] = Instance.new("SurfaceAppearance"); I[207].Name = "Look"
  I[207]:SetAttribute("SimPath", "BreakBit8.Look")
  soft(I[207], "Color", Color3.new(0.9787, 0.886, 1.0899))
  I[207].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[207], tex(assets, "sim:cc_ice__em"))
  soft(I[207], "EmissiveStrength", 1.1)
  soft(I[207], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[207].Parent = I[206]
  I[208] = meshPart(assets, "sim:cc_chunk_2"); I[208].Name = "BreakBit9"
  I[208]:SetAttribute("SimPath", "BreakBit9")
  soft(I[208], "CFrame", CFrame.new(-0.485, 2.221, -18.4901, 0.9156, 0, -0.4022, 0.0417, 0.9946, 0.0949, 0.4, -0.1037, 0.9106))
  soft(I[208], "Size", Vector3.new(0.6114, 0.8238, 0.5653))
  soft(I[208], "Color", Color3.new(1, 1, 1))
  soft(I[208], "Material", Enum.Material.SmoothPlastic)
  soft(I[208], "Transparency", 1)
  pcall(function() I[208].DoubleSided = true end)
  I[208].Anchored = true; I[208].CanCollide = false; I[208].CanQuery = false; I[208].CanTouch = false; I[208].CastShadow = false
  I[208].Parent = folder
  I[209] = Instance.new("SurfaceAppearance"); I[209].Name = "Look"
  I[209]:SetAttribute("SimPath", "BreakBit9.Look")
  soft(I[209], "Color", Color3.new(1.0986, 0.9081, 0.9612))
  I[209].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[209], tex(assets, "sim:cc_ice__em"))
  soft(I[209], "EmissiveStrength", 1.1)
  soft(I[209], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[209].Parent = I[208]
  I[210] = meshPart(assets, "sim:cc_chunk_0"); I[210].Name = "BreakBit10"
  I[210]:SetAttribute("SimPath", "BreakBit10")
  soft(I[210], "CFrame", CFrame.new(-0.5574, 2.0852, -18.9666, 0.0574, 0, 0.9984, -0.9848, -0.1641, 0.0566, 0.1638, -0.9864, -0.0094))
  soft(I[210], "Size", Vector3.new(0.4163, 0.6697, 0.3773))
  soft(I[210], "Color", Color3.new(1, 1, 1))
  soft(I[210], "Material", Enum.Material.SmoothPlastic)
  soft(I[210], "Transparency", 1)
  pcall(function() I[210].DoubleSided = true end)
  I[210].Anchored = true; I[210].CanCollide = false; I[210].CanQuery = false; I[210].CanTouch = false; I[210].CastShadow = false
  I[210].Parent = folder
  I[211] = Instance.new("SurfaceAppearance"); I[211].Name = "Look"
  I[211]:SetAttribute("SimPath", "BreakBit10.Look")
  soft(I[211], "Color", Color3.new(0.8749, 0.8954, 0.9079))
  I[211].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[211], tex(assets, "sim:cc_ice__em"))
  soft(I[211], "EmissiveStrength", 1.1)
  soft(I[211], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[211].Parent = I[210]
  I[212] = Instance.new("Part"); I[212].Name = "Lamp"
  I[212]:SetAttribute("SimPath", "Lamp")
  soft(I[212], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[212], "Size", Vector3.new(1, 1, 1))
  soft(I[212], "Transparency", 1)
  I[212].Anchored = true; I[212].CanCollide = false; I[212].CanQuery = false; I[212].CanTouch = false; I[212].CastShadow = false
  I[212].Parent = folder
  I[213] = Instance.new("PointLight"); I[213].Name = "L"
  I[213]:SetAttribute("SimPath", "Lamp.L")
  soft(I[213], "Brightness", 0)
  soft(I[213], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[213], "Enabled", true)
  soft(I[213], "Range", 20)
  I[213].Parent = I[212]
  I[214] = Instance.new("Part"); I[214].Name = "Lamp2"
  I[214]:SetAttribute("SimPath", "Lamp2")
  soft(I[214], "CFrame", CFrame.new(0, 4, -18.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[214], "Size", Vector3.new(1, 1, 1))
  soft(I[214], "Transparency", 1)
  I[214].Anchored = true; I[214].CanCollide = false; I[214].CanQuery = false; I[214].CanTouch = false; I[214].CastShadow = false
  I[214].Parent = folder
  I[215] = Instance.new("PointLight"); I[215].Name = "L"
  I[215]:SetAttribute("SimPath", "Lamp2.L")
  soft(I[215], "Brightness", 0)
  soft(I[215], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[215], "Enabled", true)
  soft(I[215], "Range", 30)
  I[215].Parent = I[214]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck0.T0" then I[6].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck0.T1" then I[6].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck1.T0" then I[10].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck1.T1" then I[10].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck2.T0" then I[14].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck2.T1" then I[14].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spear.T0" then I[29].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spear.T1" then I[29].Attachment1 = d end end
  folder.Parent = parent
  return folder
end

-- opts (game mode, 2026-10-30): {game = true} keeps the caster's root under the game's physics,
-- {screen = false} drops the screen-space pieces (Lighting effects, the IF* impact-frame rig) so a move someone
-- else throws never grades or blanks this player's screen. No opts = the showcase behaviour, unchanged.
function M.spawn(origin, template, opts)
  origin = origin or CFrame.new()
  local f = template:Clone()
  local byPath, light, parts = {}, {}, {}
  for _, d in f:GetDescendants() do
    local p = d:GetAttribute("SimPath"); if p then byPath[p] = d end
    if d:IsA("BasePart") then table.insert(parts, d) end
    if d:GetAttribute("InLighting") then table.insert(light, d) end
  end
  for _, d in parts do d.CFrame = origin * d.CFrame end
  local screen = not (opts and opts.screen == false)
  if not screen then for _, d in f:GetDescendants() do if d.Name:sub(1, 2) == "IF" then byPath[d:GetAttribute("SimPath") or ""] = nil; d:Destroy() end end; for _, d in light do d:Destroy() end; light = {} end
  for _, d in light do d.Parent = Lighting end
  f.Parent = workspace
  return {folder = f, byPath = byPath, origin = origin, lighting = light, screen = screen, game = opts ~= nil and opts.game == true}
end

function M.preload(template)
  local list = {}
  local seen = {}
  for _, d in template:GetDescendants() do
    table.insert(list, d)
    if d:IsA("SurfaceAppearance") then for _, k in {"ColorMap", "EmissiveMask", "NormalMap", "MetalnessMap", "RoughnessMap"} do local ok, v = pcall(function() return d[k] end); if ok and typeof(v) == "string" and v ~= "" and not seen[v] then seen[v] = true; table.insert(list, v) elseif ok and typeof(v) == "Content" and v.Uri and not seen[v.Uri] then seen[v.Uri] = true; table.insert(list, v.Uri) end end end
    if d:IsA("MeshPart") then local v = d.TextureID; if v ~= "" and not seen[v] then seen[v] = true; table.insert(list, v) end end
  end
  local failed = 0
  game:GetService("ContentProvider"):PreloadAsync(list, function(_, status) if status ~= Enum.AssetFetchStatus.Success then failed += 1 end end)
  return failed
end

M.ACTORS = {
}
M.FOLLOW = {}
local JOINTS = {"Torso", "Head", "RightArm", "LeftArm", "RightLeg", "LeftLeg"}
local LIMBS = {"RightArm", "LeftArm", "RightLeg", "LeftLeg"}
local function easeV(style, dir, a)
  if a <= 0 then return 0 elseif a >= 1 then return 1 end
  if style == "Constant" then return 0 end   -- a step key (hold until the key's time); not an Enum.EasingStyle (v4 probe: indexing it errored)
  local okS, es = pcall(function() return Enum.EasingStyle[style] end)
  local okD, ed = pcall(function() return Enum.EasingDirection[dir] end)
  return TweenService:GetValue(a, okS and es or Enum.EasingStyle.Quad, okD and ed or Enum.EasingDirection.InOut)
end
local function C(x, y, z, rx, ry, rz) return CFrame.new(x, y, z) * CFrame.Angles(math.rad(rx or 0), math.rad(ry or 0), math.rad(rz or 0)) end
-- the sim's poseAt / rigCFs, ported 1:1 (effect space; the caller applies the origin)
local function poseAtRaw(t, rig)
  local K = rig.keys
  local i = 1
  while i < #K and K[i + 1].t <= t do i += 1 end
  local a, b = K[i], K[math.min(#K, i + 1)]
  local f = 0
  if b ~= a and b.t > a.t then f = easeV(b.style, b.dir, (t - a.t) / (b.t - a.t)) end
  local pose = {stretch = {}}
  for _, j in JOINTS do
    local p, q = a.pose[j] or {0, 0, 0}, b.pose[j] or {0, 0, 0}
    pose[j] = {p[1] + (q[1] - p[1]) * f, p[2] + (q[2] - p[2]) * f, p[3] + (q[3] - p[3]) * f}
    local function sv(s) local v = (s or {})[j]; if type(v) == "table" then return v[1] or 1, v[2] or 1 end; return v or 1, 1 end
    local pk, pw = sv(a.stretch)
    local qk, qw = sv(b.stretch)
    pose.stretch[j] = {pk + (qk - pk) * f, pw + (qw - pw) * f}
  end
  local ra, rb = a.root, b.root
  pose.root = {}
  for k = 1, 5 do pose.root[k] = (ra[k] or 0) + ((rb[k] or 0) - (ra[k] or 0)) * f end
  pose.reach = {}
  for _, j in {"RightArm", "LeftArm"} do
    local p, q = (a.reach or {})[j] or {0, 0.6}, (b.reach or {})[j] or {0, 0.6}
    pose.reach[j] = {p[1] + (q[1] - p[1]) * f, p[2] + (q[2] - p[2]) * f}
  end
  pose.move = {}
  for _, j in JOINTS do
    local p, q = (a.move or {})[j], (b.move or {})[j]
    if p or q then p, q = p or {0, 0, 0}, q or {0, 0, 0}; pose.move[j] = {p[1] + (q[1] - p[1]) * f, p[2] + (q[2] - p[2]) * f, p[3] + (q[3] - p[3]) * f} end
  end
  local sa, sb = a.scale or 1, b.scale or 1
  pose.scale = sa + (sb - sa) * f
  local fa, fb = a.fade or 0, b.fade or 0
  pose.fade = fa + (fb - fa) * f
  return pose
end
function M.poseAt(t, rig)
  rig = rig or M.RIG
  local pose = poseAtRaw(t, rig)
  for j, d in rig.lag or {} do pose[j] = poseAtRaw(math.max(0, t - d), rig)[j] end   -- overlapping action
  return pose
end
function M.rigCFs(pose, rig)
  rig = rig or M.RIG
  local at, r, k = rig.at, pose.root, pose.stretch or {}
  local S = (rig.scale or 1) * (pose.scale or 1)   -- rig-local offsets scale with the body (the sim's rigCFs)
  local mv = pose.move or {}
  local base = C(at[1], at[2], at[3], 0, rig.facing, 0)
  local torso = base * C(r[1], 3 * S + r[2], r[3], r[5], r[4], 0) * C(0, 0, 0, pose.Torso[1], pose.Torso[2], pose.Torso[3])
  local function chain(px, py, pz, rot, ox, oy, oz, j) local m = j and mv[j] or {0, 0, 0}; return torso * CFrame.new(m[1], m[2], m[3]) * CFrame.new(px * S, py * S, pz * S) * C(0, 0, 0, rot[1], rot[2], rot[3]) * CFrame.new(ox * S, oy * S, oz * S) end
  local function kw(j) local v = k[j]; if type(v) == "table" then return v[1], v[2] end; return v or 1, 1 end
  local rch = pose.reach or {}
  local dR, dL = (rch.RightArm or {0})[1], (rch.LeftArm or {0})[1]
  local kRA, wRA = kw("RightArm")
  local kLA, wLA = kw("LeftArm")
  local kRL, wRL = kw("RightLeg")
  local kLL, wLL = kw("LeftLeg")
  local out = {Torso = torso, Head = chain(0, 1, 0, pose.Head, 0, 0.5, 0, "Head"), RightArm = chain(1, 0.5, 0, pose.RightArm, 0.5 * wRA, 0.5 - kRA - dR, 0, "RightArm"),
    LeftArm = chain(-1, 0.5, 0, pose.LeftArm, -0.5 * wLA, 0.5 - kLA - dL, 0, "LeftArm"), RightLeg = chain(1, -1, 0, pose.RightLeg, -0.5 * wRL, -kRL, 0, "RightLeg"), LeftLeg = chain(-1, -1, 0, pose.LeftLeg, 0.5 * wLL, -kLL, 0, "LeftLeg")}
  out.RightHand = out.RightArm * CFrame.new(0, (-kRA - 0.15) * S, 0)
  out.LeftHand = out.LeftArm * CFrame.new(0, (-kLA - 0.15) * S, 0)
  out.RightFoot = out.RightLeg * CFrame.new(0, (-kRL + 0.2) * S, -0.2 * S)
  out.LeftFoot = out.LeftLeg * CFrame.new(0, (-kLL + 0.2) * S, -0.2 * S)
  out.Chest = torso * CFrame.new(0, 0.2 * S, -0.7 * S)
  out.Root = base * C(r[1], r[2], r[3], 0, r[4], 0)
  return out
end
-- One R6 model driven by one key track: HumanoidRootPart anchored and placed every frame, each
-- Motor6D.Transform = the sim's joint rotation conjugated into the joint's frame
-- (Transform = Rc0^-1 * R * Rc0), and stretched limbs resized with the joint end held (C1 shifted
-- by (k - 1) * half the limb's length), so the pose matches the sim exactly.
local function driver(character, game)
  local hrp = character:FindFirstChild("HumanoidRootPart")
  local torso = character:FindFirstChild("Torso")
  if not (hrp and torso) then return nil end
  local animate = character:FindFirstChild("Animate")
  if animate then animate.Disabled = true end
  local hum = character:FindFirstChildOfClass("Humanoid")
  local animator = hum and hum:FindFirstChildOfClass("Animator")
  if animator then for _, tr in animator:GetPlayingAnimationTracks() do tr:Stop(0) end end
  local motors = {Torso = hrp:FindFirstChild("RootJoint"), Head = torso:FindFirstChild("Neck"), RightArm = torso:FindFirstChild("Right Shoulder"),
    LeftArm = torso:FindFirstChild("Left Shoulder"), RightLeg = torso:FindFirstChild("Right Hip"), LeftLeg = torso:FindFirstChild("Left Hip")}
  local rc0, c1, size = {}, {}, {}
  for j, m in motors do
    rc0[j] = m.C0 - m.C0.Position
    c1[j] = m.C1
    if m.Part1 then size[j] = m.Part1.Size end
  end
  if not game then hrp.Anchored = true end
  local tubes = {}
  for _, j in {"RightArm", "LeftArm"} do
    local arm = character:FindFirstChild(j == "RightArm" and "Right Arm" or "Left Arm")
    local tb = Instance.new("Part")
    tb.Name = j .. "Tube"
    tb.Shape = Enum.PartType.Cylinder
    tb.Anchored, tb.CanCollide, tb.CanQuery, tb.CanTouch, tb.CastShadow = true, false, false, false, true
    tb.Material = Enum.Material.SmoothPlastic
    tb.Color = arm and arm.Color or Color3.fromRGB(234, 184, 146)
    tb.Transparency = 1
    tb.Size = Vector3.new(1, 0.6, 0.6)
    tb.Parent = character
    tubes[j] = tb
  end
  local d = {character = character, hrp = hrp, motors = motors, tubes = tubes, scale = 1, fade = 0}
  -- fade: LocalTransparencyModifier on every part and decal (a stand fading in, a caster hidden until a fusion)
  local skin = {}
  for _, x in character:GetDescendants() do if x:IsA("BasePart") or x:IsA("Decal") then table.insert(skin, x) end end
  local function setFade(f)
    if math.abs(f - d.fade) < 0.003 then return end
    d.fade = f
    for _, x in skin do x.LocalTransparencyModifier = f end
  end
  -- scale: a key multiplier on the model as built (Model:ScaleTo scales parts AND joints); the cached joint
  -- frames and limb sizes are re-read after each rescale so the stretch code does not undo it
  local function setScale(s)
    if math.abs(s - d.scale) < 0.004 then return end
    d.scale = s
    local ok, err = pcall(function() character:ScaleTo(s) end)
    if not ok and not M.PROP_FAILS.ScaleTo then M.PROP_FAILS.ScaleTo = true; warn("[" .. M.NAME .. "] ScaleTo failed on " .. character.Name .. ": " .. tostring(err)) end
    if ok and not d.scaleLogged and math.abs(s - 1) > 0.3 then d.scaleLogged = true; local t = character:FindFirstChild("Torso"); print("[" .. M.NAME .. "] " .. character.Name .. " scale " .. string.format("%.2f", character:GetScale()) .. " torso " .. tostring(t and t.Size)) end
    for j, m in motors do rc0[j] = m.C0 - m.C0.Position; c1[j] = m.C1; if m.Part1 then size[j] = m.Part1.Size end end
  end
  function d.apply(origin, rig, pose)
    local r = pose.root
    setScale(pose.scale or 1)
    setFade(pose.fade or 0)
    local S = (rig.scale or 1) * (pose.scale or 1)
    -- game mode: the root belongs to the game's physics (replicated, owned by the player), so the root keys move
    -- the body through the RootJoint instead: same pose on screen, no fight with replication
    local D
    if game then
      -- the visual offset is where the move's path puts the root (as the showcase would place it) relative to
      -- where the root REALLY is: a client-side lunge that moved the root along the path leaves ~nothing to
      -- add (no double count, no snap back at the end), a remote player's lagging root is made up for
      D = hrp.CFrame:Inverse() * (origin * C(rig.at[1], rig.at[2], rig.at[3], 0, rig.facing, 0) * C(r[1], 3 * S + r[2], r[3], r[5], r[4], 0))
    else
      hrp.CFrame = origin * C(rig.at[1], rig.at[2], rig.at[3], 0, rig.facing, 0) * C(r[1], 3 * S + r[2], r[3], r[5], r[4], 0)
    end
    local mv = pose.move or {}
    for j, m in motors do
      local rot = pose[j]
      local o = mv[j]
      -- a joint offset (torso frame) slides the limb off its joint: Transform = Rc0^-1 * T(o) * R * Rc0
      m.Transform = rc0[j]:Inverse() * (o and CFrame.new(o[1], o[2], o[3]) or CFrame.new()) * C(0, 0, 0, rot[1], rot[2], rot[3]) * rc0[j]
      if D and j == "Torso" then m.Transform = m.C0:Inverse() * D * m.C0 * m.Transform end
    end
    for _, j in LIMBS do
      local m, s = motors[j], pose.stretch[j]
      local k, w = 1, 1
      if type(s) == "table" then k, w = s[1], s[2] elseif s then k = s end
      local rr = pose.reach and pose.reach[j]
      local rd = rr and rr[1] or 0
      if m and m.Part1 and size[j] then
        local want = Vector3.new(size[j].X * w, size[j].Y * k, size[j].Z * w)
        if (m.Part1.Size - want).Magnitude > 1e-3 then m.Part1.Size = want end
        -- hold the joint end: shift C1 by (k - 1) * half the length, and sideways by (w - 1) * half
        -- the width toward the joint's side, so a thicker limb grows outward, not into the torso;
        -- a rubber reach slides the whole limb a further rd studs out along its own line
        local jx = c1[j].Position.X
        local sx = jx > 0 and 1 or (jx < 0 and -1 or 0)
        m.C1 = CFrame.new(sx * (w - 1) * size[j].X / 2, (k - 1) * size[j].Y / 2 + rd, 0) * c1[j]
        local tb = tubes[j]
        if tb then
          if rd > 0.35 then
            -- the tube runs from inside the shoulder to 0.15 inside the slid-out limb's top, in the
            -- limb's own frame: limb top = Part1.CFrame * (0, Y*k/2, 0); shoulder end rd further up
            local top = m.Part1.CFrame * CFrame.new(0, size[j].Y * k / 2 - 0.15, 0)
            local len = rd                                  -- 0.15 inside the limb up to 0.35 above the shoulder pivot (= the sim)
            tb.Size = Vector3.new(len, rr[2], rr[2])
            tb.CFrame = top * CFrame.new(0, len / 2, 0) * CFrame.Angles(0, 0, math.rad(90))
            tb.Transparency = 0
          elseif tb.Transparency < 1 then
            tb.Transparency = 1
          end
        end
      end
    end
  end
  function d.release()
    setFade(0)
    if d.scale ~= 1 then setScale(1) end
    for j, m in motors do
      m.Transform = CFrame.new()
      if size[j] and m.Part1 then m.Part1.Size = size[j]; m.C1 = c1[j] end
    end
    for _, tb in tubes do tb:Destroy() end
    if animate then animate.Disabled = false end
  end
  return d
end
-- Drive the caster (M.RIG) and every actor (M.ACTORS: runtime copies of the caster, e.g. shadow
-- clones, shown only inside their show window) for the move's duration; parts with Follow ride
-- the rig they name ("RightHand" = caster, "Clone1.RightHand" = actor Clone1).
function M.animate(h, character)
  if not M.RIG or not character then return end
  local main = driver(character, h.game)
  if not main then warn("[" .. M.NAME .. "] caster is not an R6 rig") return end
  h.actorModels = {}
  local actors = {}
  if #M.ACTORS > 0 then
    local was = character.Archivable
    character.Archivable = true
    local folder = Instance.new("Folder")
    folder.Name = M.NAME .. "_Actors"
    h.actorFolder = folder
    local cast = game:GetService("ReplicatedStorage"):FindFirstChild("Showcase")
    cast = cast and cast:FindFirstChild("Cast")
    for _, a in M.ACTORS do
      -- an actor copies the caster, another rig ("model" = a Showcase.Cast model name) or the target ("@target")
      local src = character
      if a.rig.model == "@target" then src = h.target elseif a.rig.model then src = cast and cast:FindFirstChild(a.rig.model) end
      if not src then warn("[" .. M.NAME .. "] no model for actor " .. a.name .. " (" .. tostring(a.rig.model) .. ")"); continue end
      local wasA = src.Archivable
      src.Archivable = true
      local c = src:Clone()
      src.Archivable = wasA
      for _, x in c:GetDescendants() do if x:IsA("BillboardGui") or x:IsA("Highlight") then x:Destroy() end end
      c.Name = a.name
      for _, x in c:GetDescendants() do if x:IsA("BaseScript") then x:Destroy() end end
      local hum = c:FindFirstChildOfClass("Humanoid")
      if hum then hum.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None end
      local d = driver(c)
      if d then table.insert(actors, {spec = a, model = c, d = d, shown = false}) h.actorModels[a.name] = c end
    end
    character.Archivable = was
    folder.Parent = workspace
  end
  local t0 = os.clock()
  local hold = M.DURATION + 0.6
  local conn
  -- game mode drives the joints on Stepped: on a live character the Animator rewrites Motor6D.Transform after
  -- RenderStepped, so poses written there never showed (2026-10-30, in a real game: the effects played, the body
  -- stood idle). Stepped runs after the animation step, so these poses win. The showcase (anchored dummies)
  -- keeps RenderStepped, unchanged.
  conn = (h.game and RunService.Stepped or RunService.RenderStepped):Connect(function()
    local t = os.clock() - t0
    if t > hold or not character.Parent then
      conn:Disconnect()
      main.release()
      if h.actorFolder then h.actorFolder:Destroy() end
      if h.targetHidden then M.hideTarget(h, false) end
      return
    end
    local sets = {}
    local pose = M.poseAt(t, M.RIG)
    main.apply(h.origin, M.RIG, pose)
    sets[""] = M.rigCFs(pose, M.RIG)
    for _, A in actors do
      local on = t >= A.spec.show[1] and t < A.spec.show[2]
      if on then
        local p = M.poseAt(t, A.spec.rig)
        A.d.apply(h.origin, A.spec.rig, p)
        sets[A.spec.name] = M.rigCFs(p, A.spec.rig)
        if not A.shown then A.shown = true; A.model.Parent = h.actorFolder end
      elseif A.shown then
        A.shown = false
        A.model.Parent = nil
      end
    end
    for _, f in M.FOLLOW do
      local part = h.byPath[f[1]]
      local who, pn = string.match(f[2], "^(.-)%.(.+)$")
      local cfs = sets[who or ""]
      local cf = cfs and cfs[pn or f[2]]
      if part and cf then part.CFrame = h.origin * cf * f[3] end
    end
  end)
end
-- the real target hidden while a copy of it ("@target" actor) acts (cut apart, frozen, shattered); the
-- health bar (a BillboardGui) stays up so the damage still reads
function M.hideTarget(h, on)
  local tg = h.target
  if not tg then return end
  h.targetHidden = on
  for _, x in tg:GetDescendants() do if x:IsA("BasePart") or x:IsA("Decal") then x.LocalTransparencyModifier = on and 1 or 0 end end
end
-- afterimage: an anchored copy of the caster's (or an actor's) visible body at this instant, fading out
function M.ghost(h, life, color, tr0, actor, parts, keep)
  local character = actor and h.actorModels and h.actorModels[actor] or h.caster
  if not character then return end
  local only
  if parts then
    -- sim joint names -> R6 part names ("RightArm" is "Right Arm" on a real rig; v1 matched nothing,
    -- so the Gatling's arm afterimages never appeared), plus that limb's rubber tube
    local R6 = {RightArm = "Right Arm", LeftArm = "Left Arm", RightLeg = "Right Leg", LeftLeg = "Left Leg"}
    only = {}
    for _, p in parts do only[p] = true; if R6[p] then only[R6[p]] = true end; only[p .. "Tube"] = true end
  end
  local folder = Instance.new("Folder")
  folder.Name = "Ghost"
  for _, d in character:GetDescendants() do
    if d:IsA("BasePart") and d.Transparency < 1 and d.Name ~= "HumanoidRootPart" and (not only or only[d.Name] or (d.Parent:IsA("Accessory") and false)) then
      local g = d:Clone()
      for _, c in g:GetChildren() do if not (c:IsA("SpecialMesh") or (keep and (c:IsA("Decal") or c:IsA("SurfaceAppearance")))) then c:Destroy() end end
      g.Anchored, g.CanCollide, g.CanQuery, g.CanTouch, g.CastShadow = true, false, false, false, false
      g.CFrame = d.CFrame
      if not keep then
        g.Color = color
        g.Material = Enum.Material.Neon
        if g:IsA("MeshPart") then g.TextureID = "" end
      end
      g.Transparency = tr0
      g.Parent = folder
      TweenService:Create(g, TweenInfo.new(life, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Transparency = 1}):Play()
    end
  end
  folder.Parent = workspace
  task.delay(life + 0.1, function() folder:Destroy() end)
end

M.STAGE = {night = false}
function M.applyStage(h)
  local keep = {ClockTime = Lighting.ClockTime, Brightness = Lighting.Brightness, Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient, FogStart = Lighting.FogStart, FogEnd = Lighting.FogEnd, FogColor = Lighting.FogColor}
  h.restoreStage = function() for k, v in keep do Lighting[k] = v end end
  if M.STAGE.night then Lighting.ClockTime = 0; Lighting.Brightness = 0.6; Lighting.Ambient = Color3.new(0.05, 0.06, 0.1); Lighting.OutdoorAmbient = Color3.new(0.12, 0.14, 0.22) end
  if M.STAGE.fogEnd then Lighting.FogStart = M.STAGE.fogStart; Lighting.FogEnd = M.STAGE.fogEnd; Lighting.FogColor = M.STAGE.fogColor end
end

local function find(h, path) return h.byPath[path] end

-- camera effects (shake + FOV punch) through one driver: each frame it takes back the offset it
-- added last frame (unless something else moved the camera since, e.g. a tween or a cut), then adds this frame's
local CamFX = {sh = {}, fv = {}}
local function camStep()
  local cam = workspace.CurrentCamera
  local now = os.clock()
  local cf, fov = cam.CFrame, cam.FieldOfView
  local base = (CamFX.lastCF and cf == CamFX.lastCF) and cf * CamFX.lastOff:Inverse() or cf
  local bfov = (CamFX.lastFov and math.abs(fov - CamFX.lastFov) < 1e-4) and fov - CamFX.lastD or fov
  local ox, oy, oz, d = 0, 0, 0, 0
  for i = #CamFX.sh, 1, -1 do
    local s = CamFX.sh[i]; local a = (now - s.t0) / s.time
    if a > 1 then table.remove(CamFX.sh, i) else
      local k = s.amp * (1 - a) ^ 2; local ph = (now - s.t0) * s.freq
      ox += math.sin(ph * 6.1) * k; oy += math.sin(ph * 7.3 + 1) * k; oz += math.sin(ph * 5.7 + 2) * k * 0.5
    end
  end
  for i = #CamFX.fv, 1, -1 do
    local f = CamFX.fv[i]; local a = now - f.t0
    if a > f.i + f.o then table.remove(CamFX.fv, i)
    elseif a < f.i then d += f.by * TweenService:GetValue(a / f.i, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    else d += f.by * (1 - TweenService:GetValue((a - f.i) / f.o, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)) end
  end
  local off = CFrame.new(ox, oy, oz)
  cam.CFrame = base * off
  cam.FieldOfView = math.clamp(bfov + d, 1, 120)
  CamFX.lastCF, CamFX.lastOff, CamFX.lastFov, CamFX.lastD = cam.CFrame, off, cam.FieldOfView, d
  if #CamFX.sh == 0 and #CamFX.fv == 0 then
    RunService:UnbindFromRenderStep("RVFX_CamFX"); CamFX.on = false; CamFX.lastCF = nil; CamFX.lastFov = nil
  end
end
local function camfx(kind, e)
  e.t0 = os.clock()
  table.insert(kind == "shake" and CamFX.sh or CamFX.fv, e)
  if not CamFX.on then CamFX.on = true; RunService:BindToRenderStep("RVFX_CamFX", Enum.RenderPriority.Camera.Value + 2, camStep) end
end
-- screen overlays in the player's PlayerGui: "lines" = an image re-rolled at 30 Hz (focus/speed lines), "bars" = letterbox
local function overlay(h, o)
  local plr = game:GetService("Players").LocalPlayer
  local pg = plr and plr:FindFirstChildOfClass("PlayerGui"); if not pg then return end
  local g = Instance.new("ScreenGui"); g.Name = "RVFX_" .. o.kind; g.IgnoreGuiInset = true; g.ResetOnSpawn = false; g.DisplayOrder = o.order or 40
  g.Parent = pg
  task.delay(o.time + 0.05, function() g:Destroy() end)
  if o.kind == "bars" then
    for _, top in {true, false} do
      local f = Instance.new("Frame"); f.BorderSizePixel = 0; f.BackgroundColor3 = o.color; f.BackgroundTransparency = o.tr
      f.AnchorPoint = Vector2.new(0, top and 0 or 1); f.Position = UDim2.fromScale(0, top and 0 or 1); f.Size = UDim2.fromScale(1, 0); f.Parent = g
      TweenService:Create(f, TweenInfo.new(o.fin, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.fromScale(1, o.size)}):Play()
      task.delay(math.max(0, o.time - o.fout), function() TweenService:Create(f, TweenInfo.new(o.fout, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Size = UDim2.fromScale(1, 0)}):Play() end)
    end
    return
  end
  local uri = h.folder and h.folder:GetAttribute("Overlay_" .. (o.image:gsub("[^%w_]", "_")))
  if not uri or uri == "" then warn("[RVFX] overlay image missing " .. o.image); return end
  local im = Instance.new("ImageLabel"); im.BackgroundTransparency = 1; im.Image = uri; im.ImageColor3 = o.color
  im.AnchorPoint = Vector2.new(0.5, 0.5); im.Position = UDim2.fromScale(0.5, 0.5); im.Parent = g
  local t0, fr = os.clock(), -1
  local rng = Random.new(o.seed or 1)
  local c; c = RunService.RenderStepped:Connect(function()
    local a = os.clock() - t0
    if a > o.time or not g.Parent then c:Disconnect() return end
    local vp = workspace.CurrentCamera.ViewportSize
    local D = math.sqrt(vp.X * vp.X + vp.Y * vp.Y) * (o.scale or 1.08)
    local k = math.floor(a * 30)
    if k ~= fr then fr = k; im.Rotation = o.spin and rng:NextNumber(0, 360) or (o.rot or 0); local s = 1 + rng:NextNumber(-0.04, 0.04); im.Size = UDim2.fromOffset(D * s, D * s) end
    local fade = math.min(1, a / math.max(o.fin, 1e-3), (o.time - a) / math.max(o.fout, 1e-3))
    im.ImageTransparency = 1 - (1 - o.tr) * math.clamp(fade, 0, 1)
  end)
end

-- Thrown debris without the physics engine: gravity, bounces on the effect's floor, then a settle onto the flattest side.
-- 20-40 loose parts that start inside each other cost Roblox's solver 150-200 ms, so nothing is ever unanchored.
local function toss(h, name, vel, spin)
  local x = find(h, name)
  if not x then return end
  local o = h.origin or CFrame.new()
  local list = h.tossed
  if not list then
    list = {}
    h.tossed = list
    local parts, cfs = {}, {}
    local c
    c = RunService.Heartbeat:Connect(function(dt)
      if not h.folder.Parent then c:Disconnect() return end
      dt = math.min(dt, 0.05)
      table.clear(parts)
      table.clear(cfs)
      for i = #list, 1, -1 do
        local q = list[i]
        local p, cf = q.part, q.cf
        local pos, rot = cf.Position, cf.Rotation
        if q.lie then
          q.lie = math.min(q.lie + dt / 0.22, 1)
          rot = q.from:Lerp(q.to, 1 - (1 - q.lie) ^ 2)
        else
          q.v -= Vector3.new(0, 196.2 * dt, 0)
          pos += q.v * dt
          local w = q.w.Magnitude
          if w > 1e-3 then rot = CFrame.fromAxisAngle(q.w / w, w * dt) * rot end
        end
        local r, u, b, s = rot.RightVector, rot.UpVector, rot.LookVector, p.Size
        local floor = o.Y + (math.abs(r.Y) * s.X + math.abs(u.Y) * s.Y + math.abs(b.Y) * s.Z) / 2
        if q.lie then
          pos = Vector3.new(pos.X, floor, pos.Z)
        elseif pos.Y < floor and q.v.Y < 0 then
          pos = Vector3.new(pos.X, floor, pos.Z)
          q.v = Vector3.new(q.v.X * 0.55, -q.v.Y * 0.3, q.v.Z * 0.55)
          q.w *= 0.5
          if q.v.Y < 6 then
            -- turn the thinnest axis to straight up or down, whichever is nearer
            local a = if s.Y <= s.X and s.Y <= s.Z then u elseif s.X <= s.Z then r else b
            local up = if a.Y >= 0 then Vector3.yAxis else -Vector3.yAxis
            local k = a:Cross(up)
            q.from = rot
            q.to = if k.Magnitude > 1e-3 then CFrame.fromAxisAngle(k.Unit, math.acos(math.clamp(a:Dot(up), -1, 1))) * rot else rot
            q.lie = 0
          end
        end
        q.cf = CFrame.new(pos) * rot
        table.insert(parts, p)
        table.insert(cfs, q.cf)
        if q.lie == 1 then table.remove(list, i) end
      end
      if #parts > 0 then workspace:BulkMoveTo(parts, cfs, Enum.BulkMoveMode.FireCFrameChanged) end
    end)
  end
  table.insert(list, {part = x, cf = x.CFrame, v = o:VectorToWorldSpace(vel), w = o:VectorToWorldSpace(spin)})
end

function M.play(h)
  do local UIS = game:GetService("UserInputService"); if UIS.TouchEnabled and not UIS.KeyboardEnabled then for _, d in h.folder:GetDescendants() do if d:IsA("Highlight") and d.Parent and d.Parent:IsA("BasePart") and d.Parent.Material == Enum.Material.Glass and d.FillTransparency >= 1 and d.OutlineTransparency >= 1 then d:Destroy() end end end end
  if h.caster then M.animate(h, h.caster) end
  for _, d in h.folder:GetDescendants() do if d:IsA("Highlight") and d:GetAttribute("AdorneeCaster") then d.Adornee = h.caster end; if d:IsA("Highlight") and d:GetAttribute("AdorneeTarget") then d.Adornee = h.target end; if d:IsA("Highlight") and d:GetAttribute("AdorneeActor") and h.actorModels then d.Adornee = h.actorModels[d:GetAttribute("AdorneeActor")] end end
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(21, 9, 2), Vector3.new(0, 3, -8.2)); cam.FieldOfView = 60 end
  task.delay(0.0000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 143.05 end)
  task.delay(0.0000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(0.6502, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0720, function() local x = find(h, "Stand0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.0720, function() local x = find(h, "Stand0"); TweenService:Create(x, TweenInfo.new(0.3594, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(11, 0.05, 11)}):Play() end)
  task.delay(0.0720, function() local x = find(h, "Stand1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.0720, function() local x = find(h, "Stand1"); TweenService:Create(x, TweenInfo.new(0.4739, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.14, 0.05, 8.14)}):Play() end)
  task.delay(0.0720, function() local x = find(h, "Stand2"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.0720, function() local x = find(h, "Stand2"); TweenService:Create(x, TweenInfo.new(0.615, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12.65, 0.05, 12.65)}):Play() end)
  task.delay(0.0960, function() local x = find(h, "Suck0"); local P = {Vector3.new(3.947, 0.5, -1.864), Vector3.new(3.408, 0.581, -1.17), Vector3.new(2.761, 0.662, -0.634), Vector3.new(2.045, 0.743, -0.268), Vector3.new(1.302, 0.824, -0.077), Vector3.new(0.572, 0.905, -0.055), Vector3.new(-0.109, 0.986, -0.188), Vector3.new(-0.71, 1.067, -0.454), Vector3.new(-1.207, 1.148, -0.826), Vector3.new(-1.583, 1.229, -1.274), Vector3.new(-1.831, 1.31, -1.763), Vector3.new(-1.951, 1.39, -2.263), Vector3.new(-1.95, 1.471, -2.741), Vector3.new(-1.843, 1.552, -3.171), Vector3.new(-1.65, 1.633, -3.532), Vector3.new(-1.396, 1.714, -3.808), Vector3.new(-1.107, 1.795, -3.991), Vector3.new(-0.808, 1.876, -4.081), Vector3.new(-0.527, 1.957, -4.082), Vector3.new(-0.285, 2.038, -4.006), Vector3.new(-0.101, 2.119, -3.872), Vector3.new(0.014, 2.2, -3.7)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.591, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0960, function() local x = find(h, "Suck0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0960, function() local x = find(h, "Suck2"); local P = {Vector3.new(-0.729, 0.5, -7.436), Vector3.new(0.14, 0.581, -7.317), Vector3.new(0.929, 0.662, -7.024), Vector3.new(1.603, 0.743, -6.587), Vector3.new(2.14, 0.824, -6.039), Vector3.new(2.524, 0.905, -5.418), Vector3.new(2.75, 0.986, -4.762), Vector3.new(2.82, 1.067, -4.109), Vector3.new(2.746, 1.148, -3.492), Vector3.new(2.546, 1.229, -2.942), Vector3.new(2.246, 1.31, -2.482), Vector3.new(1.874, 1.39, -2.129), Vector3.new(1.459, 1.471, -1.891), Vector3.new(1.033, 1.552, -1.768), Vector3.new(0.624, 1.633, -1.755), Vector3.new(0.258, 1.714, -1.837), Vector3.new(-0.046, 1.795, -1.996), Vector3.new(-0.272, 1.876, -2.21), Vector3.new(-0.413, 1.957, -2.453), Vector3.new(-0.469, 2.038, -2.7), Vector3.new(-0.445, 2.119, -2.927), Vector3.new(-0.353, 2.2, -3.112)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.591, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0960, function() local x = find(h, "Suck2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1200, function() local x = find(h, "Seed.A.Core"); if not x then return end; x.Rate = 26 end)
  task.delay(0.1200, function() local x = find(h, "Seed.A.Core"); if not x then return end; x.Enabled = true task.delay(0.24, function() local x = find(h, "Seed.A.Core"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.1200, function() local x = find(h, "Seed.A.Flake"); if not x then return end; x.Rate = 16 end)
  task.delay(0.1200, function() local x = find(h, "Seed.A.Flake"); if not x then return end; x.Enabled = true task.delay(0.24, function() local x = find(h, "Seed.A.Flake"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.1920, function() local x = find(h, "Spear"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1920, function() local x = find(h, "Spear"); TweenService:Create(x, TweenInfo.new(0.2851, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(1.1022, 4.18, 1.2161)}):Play() end)
  task.delay(0.2160, function() local x = find(h, "Suck1"); local P = {Vector3.new(-3.217, 0.5, -0.6), Vector3.new(-3.549, 0.581, -1.413), Vector3.new(-3.689, 0.662, -2.242), Vector3.new(-3.648, 0.743, -3.045), Vector3.new(-3.442, 0.824, -3.784), Vector3.new(-3.097, 0.905, -4.427), Vector3.new(-2.641, 0.986, -4.95), Vector3.new(-2.11, 1.067, -5.338), Vector3.new(-1.539, 1.148, -5.582), Vector3.new(-0.963, 1.229, -5.684), Vector3.new(-0.415, 1.31, -5.654), Vector3.new(0.077, 1.39, -5.508), Vector3.new(0.491, 1.471, -5.268), Vector3.new(0.81, 1.552, -4.961), Vector3.new(1.026, 1.633, -4.613), Vector3.new(1.138, 1.714, -4.255), Vector3.new(1.152, 1.795, -3.913), Vector3.new(1.08, 1.876, -3.61), Vector3.new(0.941, 1.957, -3.366), Vector3.new(0.754, 2.038, -3.194), Vector3.new(0.546, 2.119, -3.101), Vector3.new(0.339, 2.2, -3.088)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5745, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.2160, function() local x = find(h, "Suck1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.4998, function() local x = find(h, "Spear"); TweenService:Create(x, TweenInfo.new(0.1872, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.0039, 7.6, 2.2111)}):Play() end)
  task.delay(0.4998, function() local x = find(h, "Form.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4998, function() local x = find(h, "Form.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4998, function() local x = find(h, "Form.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4998, function() local x = find(h, "Form.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6870, function() local x = find(h, "Suck0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.6870, function() local x = find(h, "Suck2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.7500, function() local x = find(h, "Spear.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7500, function() local x = find(h, "Spear.Shed"); if not x then return end; x.Rate = 60.23 end)
  task.delay(0.7500, function() local x = find(h, "Spear.Shed"); if not x then return end; x.Enabled = true task.delay(0.445, function() local x = find(h, "Spear.Shed"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7500, function() local x = find(h, "Spear"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.6, -16.5, 1, 0, 0, 0, 0, 1, 0, -1, 0) or CFrame.new(0, 2.6, -16.5, 1, 0, 0, 0, 0, 1, 0, -1, 0)}):Play() end)
  task.delay(0.7500, function() local x = find(h, "Fire.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "Fire.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "Fire.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "Fire.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "Fire.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "FireSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "Muzzle.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "Kick.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "Kick.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 1.4 end)
  task.delay(0.7500, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.1 end)
  task.delay(0.7500, function() if h.screen == false then return end; camfx("shake", {amp = 0.25, freq = 28, time = 0.21}) end)
  task.delay(0.7725, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(0.7770, function() local x = find(h, "KickSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7905, function() local x = find(h, "Suck1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.7905, function() local x = find(h, "FireSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8175, function() local x = find(h, "Spear.Tail"); if not x then return end; x.Rate = 45.17 end)
  task.delay(0.8175, function() local x = find(h, "Spear.Tail"); if not x then return end; x.Enabled = true task.delay(0.3775, function() local x = find(h, "Spear.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8175, function() local x = find(h, "Fire.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8175, function() local x = find(h, "Wake00"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.8175, function() local x = find(h, "Wake00"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.4, 0.05, 4.4)}):Play() end)
  task.delay(0.8175, function() local x = find(h, "Wake01"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.8175, function() local x = find(h, "Wake01"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.06, 0.05, 5.06)}):Play() end)
  task.delay(0.8310, function() local x = find(h, "Rail0L"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8310, function() local x = find(h, "Rail0L"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.2038, 0.3871, -5.7081, -0.6601, -0.4699, -0.5861, -0.2161, 0.866, -0.4509, 0.7194, -0.171, -0.6732) or CFrame.new(-1.2038, 0.3871, -5.7081, -0.6601, -0.4699, -0.5861, -0.2161, 0.866, -0.4509, 0.7194, -0.171, -0.6732)}):Play() end)
  task.delay(0.8310, function() local x = find(h, "Rail0R"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8310, function() local x = find(h, "Rail0R"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.2198, 0.3667, -5.766, 0.3406, 0.4699, -0.8144, 0.0009, 0.866, 0.5, 0.9402, -0.171, 0.2945) or CFrame.new(1.2198, 0.3667, -5.766, 0.3406, 0.4699, -0.8144, 0.0009, 0.866, 0.5, 0.9402, -0.171, 0.2945)}):Play() end)
  task.delay(0.8310, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(0.819, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(0.8580, function() local x = find(h, "Muzzle.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8782, function() local x = find(h, "Wake10"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.8782, function() local x = find(h, "Wake10"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.4, 0.05, 4.4)}):Play() end)
  task.delay(0.8782, function() local x = find(h, "Wake11"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.8782, function() local x = find(h, "Wake11"); TweenService:Create(x, TweenInfo.new(0.2205, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.06, 0.05, 5.06)}):Play() end)
  task.delay(0.8850, function() local x = find(h, "Kick.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8917, function() local x = find(h, "Rail1L"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8917, function() local x = find(h, "Rail1L"); TweenService:Create(x, TweenInfo.new(0.137, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.2827, 0.4953, -7.7368, -0.8649, -0.4698, 0.1765, -0.4904, 0.866, -0.0976, -0.107, -0.171, -0.9794) or CFrame.new(-1.2827, 0.4953, -7.7368, -0.8649, -0.4698, 0.1765, -0.4904, 0.866, -0.0976, -0.107, -0.171, -0.9794)}):Play() end)
  task.delay(0.8917, function() local x = find(h, "Rail1R"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8917, function() local x = find(h, "Rail1R"); TweenService:Create(x, TweenInfo.new(0.137, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.3536, 0.4551, -7.7546, 0.2906, 0.4698, 0.8335, -0.3347, 0.866, -0.3715, -0.8964, -0.171, 0.4089) or CFrame.new(1.3536, 0.4551, -7.7546, 0.2906, 0.4698, 0.8335, -0.3347, 0.866, -0.3715, -0.8964, -0.171, 0.4089)}):Play() end)
  task.delay(0.9390, function() local x = find(h, "Wake20"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.9390, function() local x = find(h, "Wake20"); TweenService:Create(x, TweenInfo.new(0.151, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.4, 0.05, 4.4)}):Play() end)
  task.delay(0.9390, function() local x = find(h, "Wake21"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.9390, function() local x = find(h, "Wake21"); TweenService:Create(x, TweenInfo.new(0.2385, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.06, 0.05, 5.06)}):Play() end)
  task.delay(0.9525, function() local x = find(h, "Rail2L"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9525, function() local x = find(h, "Rail2L"); TweenService:Create(x, TweenInfo.new(0.155, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.511, 0.4989, -9.8967, 0.7559, -0.4698, -0.456, 0.4948, 0.866, -0.0722, 0.4288, -0.171, 0.8871) or CFrame.new(-1.511, 0.4989, -9.8967, 0.7559, -0.4698, -0.456, 0.4948, 0.866, -0.0722, 0.4288, -0.171, 0.8871)}):Play() end)
  task.delay(0.9525, function() local x = find(h, "Rail2R"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9525, function() local x = find(h, "Rail2R"); TweenService:Create(x, TweenInfo.new(0.155, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.4165, 0.5758, -9.8402, 0.776, 0.4698, 0.4208, -0.4976, 0.866, -0.0494, -0.3876, -0.171, 0.9058) or CFrame.new(1.4165, 0.5758, -9.8402, 0.776, 0.4698, 0.4208, -0.4976, 0.866, -0.0494, -0.3876, -0.171, 0.9058)}):Play() end)
  task.delay(0.9997, function() local x = find(h, "Wake30"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.9997, function() local x = find(h, "Wake30"); TweenService:Create(x, TweenInfo.new(0.169, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.4, 0.05, 4.4)}):Play() end)
  task.delay(0.9997, function() local x = find(h, "Wake31"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.9997, function() local x = find(h, "Wake31"); TweenService:Create(x, TweenInfo.new(0.2565, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.06, 0.05, 5.06)}):Play() end)
  task.delay(1.0132, function() local x = find(h, "Rail3L"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0132, function() local x = find(h, "Rail3L"); TweenService:Create(x, TweenInfo.new(0.173, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.6619, 0.586, -11.919, 0.5785, -0.4699, 0.6668, 0.1558, 0.866, 0.4751, -0.8007, -0.171, 0.5742) or CFrame.new(-1.6619, 0.586, -11.919, 0.5785, -0.4699, 0.6668, 0.1558, 0.866, 0.4751, -0.8007, -0.171, 0.5742)}):Play() end)
  task.delay(1.0132, function() local x = find(h, "Rail3R"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0132, function() local x = find(h, "Rail3R"); TweenService:Create(x, TweenInfo.new(0.173, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.6361, 0.5673, -11.9937, -0.3425, 0.4698, 0.8136, 0.0003, 0.866, -0.5, -0.9395, -0.171, -0.2968) or CFrame.new(1.6361, 0.5673, -11.9937, -0.3425, 0.4698, 0.8136, 0.0003, 0.866, -0.5, -0.9395, -0.171, -0.2968)}):Play() end)
  task.delay(1.0725, function() local x = find(h, "Wake40"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(1.0725, function() local x = find(h, "Wake40"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.4, 0.05, 4.4)}):Play() end)
  task.delay(1.0725, function() local x = find(h, "Wake41"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(1.0725, function() local x = find(h, "Wake41"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.06, 0.05, 5.06)}):Play() end)
  task.delay(1.0900, function() local x = find(h, "Rail4L"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0900, function() local x = find(h, "Rail4L"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.7185, 0.6517, -14.1352, -0.8194, -0.4698, 0.3284, -0.4999, 0.866, -0.0084, -0.2804, -0.171, -0.9445) or CFrame.new(-1.7185, 0.6517, -14.1352, -0.8194, -0.4698, 0.3284, -0.4999, 0.866, -0.0084, -0.2804, -0.171, -0.9445)}):Play() end)
  task.delay(1.0900, function() local x = find(h, "Rail4R"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0900, function() local x = find(h, "Rail4R"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.7615, 0.6476, -14.0354, -0.5633, 0.4698, 0.6796, 0.145, 0.866, -0.4785, -0.8134, -0.171, -0.556) or CFrame.new(1.7615, 0.6476, -14.0354, -0.5633, 0.4698, 0.6796, 0.145, 0.866, -0.4785, -0.8134, -0.171, -0.556)}):Play() end)
  task.delay(1.1512, function() local x = find(h, "Wake50"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(1.1512, function() local x = find(h, "Wake50"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.4, 0.05, 4.4)}):Play() end)
  task.delay(1.1512, function() local x = find(h, "Wake51"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(1.1512, function() local x = find(h, "Wake51"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.06, 0.05, 5.06)}):Play() end)
  task.delay(1.1687, function() local x = find(h, "Rail5L"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1687, function() local x = find(h, "Rail5L"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.8323, 0.7105, -16.3168, -0.1058, -0.4698, -0.8764, 0.1371, 0.866, -0.4808, 0.9849, -0.171, -0.0272) or CFrame.new(-1.8323, 0.7105, -16.3168, -0.1058, -0.4698, -0.8764, 0.1371, 0.866, -0.4808, 0.9849, -0.171, -0.0272)}):Play() end)
  task.delay(1.1687, function() local x = find(h, "Rail5R"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1687, function() local x = find(h, "Rail5R"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.8564, 0.7195, -16.2191, 0.8794, 0.4698, 0.0766, -0.476, 0.866, 0.153, 0.0055, -0.171, 0.9853) or CFrame.new(1.8564, 0.7195, -16.2191, 0.8794, 0.4698, 0.0766, -0.476, 0.866, 0.153, 0.0055, -0.171, 0.9853)}):Play() end)
  task.delay(1.1950, function() local x = find(h, "Stand0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.1950, function() local x = find(h, "Stand1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.1950, function() local x = find(h, "Stand2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.1950, function() local x = find(h, "Spear.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.1950, function() local x = find(h, "Stick.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1950, function() local x = find(h, "Stick.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1950, function() local x = find(h, "Stick.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1950, function() local x = find(h, "Stick.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1950, function() local x = find(h, "Stick.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1950, function() local x = find(h, "StickSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1950, function() local x = find(h, "StickRing.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1950, function() local x = find(h, "Frost0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(1.1950, function() local x = find(h, "Frost0"); TweenService:Create(x, TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(13, 0.05, 13)}):Play() end)
  task.delay(1.1950, function() local x = find(h, "Frost1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(1.1950, function() local x = find(h, "Frost1"); TweenService:Create(x, TweenInfo.new(0.3675, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(9.62, 0.05, 9.62)}):Play() end)
  task.delay(1.1950, function() local x = find(h, "Frost2"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(1.1950, function() local x = find(h, "Frost2"); TweenService:Create(x, TweenInfo.new(0.455, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(14.95, 0.05, 14.95)}):Play() end)
  task.delay(1.1950, function() if h.screen == false then return end; camfx("shake", {amp = 0.3, freq = 28, time = 0.21}) end)
  task.delay(1.2300, function() local x = find(h, "Spear"); TweenService:Create(x, TweenInfo.new(0.0875, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.6, -16.8, 0.9962, -0.0872, 0, 0.0091, 0.1041, 0.9945, -0.0867, -0.9907, 0.1045) or CFrame.new(0, 2.6, -16.8, 0.9962, -0.0872, 0, 0.0091, 0.1041, 0.9945, -0.0867, -0.9907, 0.1045)}):Play() end)
  task.delay(1.2475, function() local x = find(h, "StickSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2825, function() local x = find(h, "Stick.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3175, function() local x = find(h, "Spear"); TweenService:Create(x, TweenInfo.new(0.105, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.6, -16.7, 0.9976, 0.0698, 0, 0.0024, -0.0348, 0.9994, 0.0697, -0.997, -0.0349) or CFrame.new(0, 2.6, -16.7, 0.9976, 0.0698, 0, 0.0024, -0.0348, 0.9994, 0.0697, -0.997, -0.0349)}):Play() end)
  task.delay(1.3350, function() local x = find(h, "StickRing.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3350, function() local x = find(h, "Leak.Star"); if not x then return end; x.Rate = 45.17 end)
  task.delay(1.3350, function() local x = find(h, "Leak.Star"); if not x then return end; x.Enabled = true task.delay(0.28, function() local x = find(h, "Leak.Star"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.4750, function() local x = find(h, "Spear.Look"); TweenService:Create(x, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {EmissiveStrength = 2.4}):Play() end)
  task.delay(1.4750, function() if h.screen == false then return end; camfx("shake", {amp = 0.12, freq = 30, time = 0.084}) end)
  task.delay(1.5625, function() if h.screen == false then return end; camfx("shake", {amp = 0.18, freq = 30, time = 0.084}) end)
  task.delay(1.6500, function() if h.screen == false then return end; camfx("shake", {amp = 0.24, freq = 30, time = 0.084}) end)
  task.delay(1.7200, function() local x = find(h, "Wake00"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.7200, function() local x = find(h, "Wake01"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.7200, function() local x = find(h, "Wake10"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.7200, function() local x = find(h, "Wake11"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.7200, function() local x = find(h, "Wake20"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.7200, function() local x = find(h, "Wake21"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.7200, function() local x = find(h, "Wake30"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.7200, function() local x = find(h, "Wake31"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.7200, function() local x = find(h, "Wake40"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.7200, function() local x = find(h, "Wake41"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.7200, function() local x = find(h, "Wake50"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.7200, function() local x = find(h, "Wake51"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.7550, function() local x = find(h, "Spear"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.7550, function() local x = find(h, "Boom.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7550, function() local x = find(h, "Boom.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7550, function() local x = find(h, "Boom.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7550, function() local x = find(h, "Boom.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(28) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7550, function() local x = find(h, "Boom.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(28) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7550, function() local x = find(h, "BoomSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7550, function() local x = find(h, "Lamp2.L"); if not x then return end; x.Brightness = 1.9 end)
  task.delay(1.7550, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.16 end)
  task.delay(1.7550, function() if h.screen == false then return end; camfx("shake", {amp = 0.55, freq = 26, time = 0.49}) end)
  task.delay(1.7725, function() local x = find(h, "Wave.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7725, function() local x = find(h, "Wave.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(34) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7725, function() local x = find(h, "WaveDome"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(1.7725, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(26, 9.36, 26)}):Play() end)
  task.delay(1.7725, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.73, -18.5, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 4.73, -18.5, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.8075, function() local x = find(h, "BoomSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8075, function() local x = find(h, "WaveSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(17) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8075, function() local x = find(h, "Tree0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8075, function() local x = find(h, "Tree0"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.3823, 2.6611, -22.0285, -0.9921, 0.0371, -0.1195, 0.0822, 0.9135, -0.3983, 0.0944, -0.405, -0.9094) or CFrame.new(0.3823, 2.6611, -22.0285, -0.9921, 0.0371, -0.1195, 0.0822, 0.9135, -0.3983, 0.0944, -0.405, -0.9094)}):Play() end)
  task.delay(1.8075, function() local x = find(h, "Tree0Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(1.8075, function() local x = find(h, "Tree0Glow"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.3823, 2.6611, -22.0285, -0.9921, 0.0371, -0.1195, 0.0822, 0.9135, -0.3983, 0.0944, -0.405, -0.9094) or CFrame.new(0.3823, 2.6611, -22.0285, -0.9921, 0.0371, -0.1195, 0.0822, 0.9135, -0.3983, 0.0944, -0.405, -0.9094)}):Play() end)
  task.delay(1.8075, function() local x = find(h, "Tree3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8075, function() local x = find(h, "Tree3"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.867, 1.4772, -17.1179, -0.5575, -0.5776, -0.5964, -0.5715, 0.788, -0.2289, 0.6022, 0.2132, -0.7694) or CFrame.new(-3.867, 1.4772, -17.1179, -0.5575, -0.5776, -0.5964, -0.5715, 0.788, -0.2289, 0.6022, 0.2132, -0.7694)}):Play() end)
  task.delay(1.8075, function() local x = find(h, "Tree6"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8075, function() local x = find(h, "Tree6"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.1796, 2.6261, -17.048, 0.6195, 0.3736, 0.6904, -0.1168, 0.9135, -0.3896, -0.7763, 0.1607, 0.6096) or CFrame.new(3.1796, 2.6261, -17.048, 0.6195, 0.3736, 0.6904, -0.1168, 0.9135, -0.3896, -0.7763, 0.1607, 0.6096)}):Play() end)
  task.delay(1.8075, function() local x = find(h, "Tree6Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(1.8075, function() local x = find(h, "Tree6Glow"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.1796, 2.6261, -17.048, 0.6195, 0.3736, 0.6904, -0.1168, 0.9135, -0.3896, -0.7763, 0.1607, 0.6096) or CFrame.new(3.1796, 2.6261, -17.048, 0.6195, 0.3736, 0.6904, -0.1168, 0.9135, -0.3896, -0.7763, 0.1607, 0.6096)}):Play() end)
  task.delay(1.8133, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(1.8320, function() local x = find(h, "Tree1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8320, function() local x = find(h, "Tree1"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.5453, 1.3946, -21.6128, 0.1624, -0.3739, 0.9131, -0.4636, 0.788, 0.4051, -0.871, -0.4891, -0.0454) or CFrame.new(-2.5453, 1.3946, -21.6128, 0.1624, -0.3739, 0.9131, -0.4636, 0.788, 0.4051, -0.871, -0.4891, -0.0454)}):Play() end)
  task.delay(1.8320, function() local x = find(h, "Tree4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8320, function() local x = find(h, "Tree4"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.5591, 2.4999, -15.5844, 0.912, -0.1707, -0.3729, 0.0047, 0.9135, -0.4067, 0.4101, 0.3692, 0.834) or CFrame.new(-1.5591, 2.4999, -15.5844, 0.912, -0.1707, -0.3729, 0.0047, 0.9135, -0.4067, 0.4101, 0.3692, 0.834)}):Play() end)
  task.delay(1.8320, function() local x = find(h, "Tree4Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(1.8320, function() local x = find(h, "Tree4Glow"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.5591, 2.4999, -15.5844, 0.912, -0.1707, -0.3729, 0.0047, 0.9135, -0.4067, 0.4101, 0.3692, 0.834) or CFrame.new(-1.5591, 2.4999, -15.5844, 0.912, -0.1707, -0.3729, 0.0047, 0.9135, -0.4067, 0.4101, 0.3692, 0.834)}):Play() end)
  task.delay(1.8320, function() local x = find(h, "Tree7"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8320, function() local x = find(h, "Tree7"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.7782, 1.1964, -19.4802, 0.6436, 0.6004, -0.4747, -0.375, 0.788, 0.4883, 0.6672, -0.1362, 0.7323) or CFrame.new(3.7782, 1.1964, -19.4802, 0.6436, 0.6004, -0.4747, -0.375, 0.788, 0.4883, 0.6672, -0.1362, 0.7323)}):Play() end)
  task.delay(1.8425, function() local x = find(h, "Boom.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8565, function() local x = find(h, "Tree2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8565, function() local x = find(h, "Tree2"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.3486, 2.3234, -19.0053, -0.099, -0.4033, -0.9097, 0.014, 0.9135, -0.4065, 0.995, -0.053, -0.0848) or CFrame.new(-3.3486, 2.3234, -19.0053, -0.099, -0.4033, -0.9097, 0.014, 0.9135, -0.4065, 0.995, -0.053, -0.0848)}):Play() end)
  task.delay(1.8565, function() local x = find(h, "Tree2Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(1.8565, function() local x = find(h, "Tree2Glow"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.3486, 2.3234, -19.0053, -0.099, -0.4033, -0.9097, 0.014, 0.9135, -0.4065, 0.995, -0.053, -0.0848) or CFrame.new(-3.3486, 2.3234, -19.0053, -0.099, -0.4033, -0.9097, 0.014, 0.9135, -0.4065, 0.995, -0.053, -0.0848)}):Play() end)
  task.delay(1.8565, function() local x = find(h, "Tree5"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8565, function() local x = find(h, "Tree5"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.0497, 1.3146, -15.0418, -0.9316, 0.307, 0.1948, 0.3636, 0.788, 0.4968, -0.001, 0.5337, -0.8457) or CFrame.new(2.0497, 1.3146, -15.0418, -0.9316, 0.307, 0.1948, 0.3636, 0.788, 0.4968, -0.001, 0.5337, -0.8457)}):Play() end)
  task.delay(1.8565, function() local x = find(h, "Tree8"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8565, function() local x = find(h, "Tree8"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.0889, 2.9417, -21.3948, 0.6636, 0.2465, -0.7063, 0.0842, 0.9135, 0.3979, 0.7433, -0.3235, 0.5855) or CFrame.new(2.0889, 2.9417, -21.3948, 0.6636, 0.2465, -0.7063, 0.0842, 0.9135, 0.3979, 0.7433, -0.3235, 0.5855)}):Play() end)
  task.delay(1.8565, function() local x = find(h, "Tree8Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(1.8565, function() local x = find(h, "Tree8Glow"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.0889, 2.9417, -21.3948, 0.6636, 0.2465, -0.7063, 0.0842, 0.9135, 0.3979, 0.7433, -0.3235, 0.5855) or CFrame.new(2.0889, 2.9417, -21.3948, 0.6636, 0.2465, -0.7063, 0.0842, 0.9135, 0.3979, 0.7433, -0.3235, 0.5855)}):Play() end)
  task.delay(1.8600, function() local x = find(h, "Lamp2.L"); TweenService:Create(x, TweenInfo.new(2.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.8775, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.9475, function() local x = find(h, "Wave.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1050, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Rate = 22.59 end)
  task.delay(2.1050, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = true task.delay(1.575, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.1050, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Rate = 5.65 end)
  task.delay(2.1050, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = true task.delay(1.575, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2450, function() local x = find(h, "Rail0L"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.2450, function() local x = find(h, "Rail0R"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.3150, function() local x = find(h, "Rail1L"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.3150, function() local x = find(h, "Rail1R"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.3850, function() local x = find(h, "Rail2L"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.3850, function() local x = find(h, "Rail2R"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4550, function() local x = find(h, "Rail3L"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4550, function() local x = find(h, "Rail3R"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.5250, function() local x = find(h, "Rail4L"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.5250, function() local x = find(h, "Rail4R"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.5950, function() local x = find(h, "Rail5L"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.5950, function() local x = find(h, "Rail5R"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1725, function() local x = find(h, "Break.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3300, function() local x = find(h, "Frost0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.3300, function() local x = find(h, "Frost1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.3300, function() local x = find(h, "Frost2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.4175, function() local x = find(h, "Tree0"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.4175, function() local x = find(h, "Tree0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.4175, function() local x = find(h, "Tree3"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.4175, function() local x = find(h, "Tree6"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.4175, function() local x = find(h, "Tree6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.4175, function() local x = find(h, "Break.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(46) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4175, function() local x = find(h, "Break.Powder"); if x then if x:IsA("ParticleEmitter") then x:Emit(15) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4612, function() local x = find(h, "Tree1"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.4612, function() local x = find(h, "Tree4"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.4612, function() local x = find(h, "Tree4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.4612, function() local x = find(h, "Tree7"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.5050, function() local x = find(h, "Tree2"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.5050, function() local x = find(h, "Tree2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.5050, function() local x = find(h, "Tree5"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.5050, function() local x = find(h, "Tree8"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.5050, function() local x = find(h, "Tree8Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8333, function() local x = find(h, "BreakBit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.8333, function() toss(h, "BreakBit0", Vector3.new(7.97, 16.89, -10.03), Vector3.new(-1.487, 3.114, 6.909)) end)
  task.delay(3.8406, function() local x = find(h, "BreakBit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.8406, function() toss(h, "BreakBit2", Vector3.new(1.98, 22.06, 16.5), Vector3.new(3.004, -0.539, 0.424)) end)
  task.delay(3.9700, function() local x = find(h, "BreakBit5"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.9700, function() toss(h, "BreakBit5", Vector3.new(7.5, 24.09, 5.74), Vector3.new(-1.076, 3.029, -6.536)) end)
  task.delay(3.9997, function() local x = find(h, "BreakBit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.9997, function() toss(h, "BreakBit3", Vector3.new(11.71, 15.19, -1.95), Vector3.new(2.787, -4.663, 5.696)) end)
  task.delay(4.0373, function() local x = find(h, "BreakBit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.0373, function() toss(h, "BreakBit1", Vector3.new(2.03, 10.38, -12.44), Vector3.new(-2.441, -5.073, 0.143)) end)
  task.delay(4.3159, function() local x = find(h, "BreakBit8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0246, 0.0383, 0.0189)}):Play() end)
  task.delay(4.3179, function() local x = find(h, "BreakBit6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.031, 0.0417, 0.0286)}):Play() end)
  task.delay(4.4803, function() local x = find(h, "BreakBit3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0581, 0.0783, 0.0537)}):Play() end)
  task.delay(4.5139, function() local x = find(h, "BreakBit7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.031, 0.0499, 0.0281)}):Play() end)
  task.delay(4.5193, function() local x = find(h, "BreakBit8"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.5193, function() toss(h, "BreakBit8", Vector3.new(-13.04, 10.29, -0.75), Vector3.new(0.809, -5.019, -6.189)) end)
  task.delay(4.5461, function() local x = find(h, "BreakBit5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0274, 0.0426, 0.0211)}):Play() end)
  task.delay(4.6355, function() local x = find(h, "BreakBit2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0425, 0.066, 0.0327)}):Play() end)
  task.delay(4.6365, function() local x = find(h, "BreakBit10"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.6365, function() toss(h, "BreakBit10", Vector3.new(-11.95, 14.96, 2.49), Vector3.new(1.979, -4.015, 5.677)) end)
  task.delay(4.6609, function() local x = find(h, "BreakBit9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0306, 0.0412, 0.0283)}):Play() end)
  task.delay(4.9279, function() local x = find(h, "BreakBit4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0481, 0.0773, 0.0436)}):Play() end)
  task.delay(4.9571, function() local x = find(h, "BreakBit0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0592, 0.0798, 0.0547)}):Play() end)
  task.delay(4.9666, function() local x = find(h, "BreakBit10"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0208, 0.0335, 0.0189)}):Play() end)
  task.delay(4.9916, function() local x = find(h, "BreakBit1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.037, 0.0596, 0.0336)}):Play() end)
  task.delay(5.0558, function() local x = find(h, "BreakBit9"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.0558, function() toss(h, "BreakBit9", Vector3.new(-12.91, 22.8, -0.06), Vector3.new(2.925, -3.398, -1.075)) end)
  task.delay(5.2326, function() local x = find(h, "BreakBit6"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.2326, function() toss(h, "BreakBit6", Vector3.new(-7.37, 16.17, 4.87), Vector3.new(-6.379, 6.842, -4.867)) end)
  task.delay(5.6815, function() local x = find(h, "BreakBit7"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.6815, function() toss(h, "BreakBit7", Vector3.new(8.41, 21.29, 11.88), Vector3.new(-0.380, -3.832, 2.246)) end)
  task.delay(5.8696, function() local x = find(h, "BreakBit4"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.8696, function() toss(h, "BreakBit4", Vector3.new(-11.7, 19.97, 3.17), Vector3.new(-5.929, 4.474, 3.155)) end)
  task.delay(6.2175, function() local x = find(h, "BreakBit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2175, function() local x = find(h, "BreakBit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2175, function() local x = find(h, "BreakBit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2175, function() local x = find(h, "BreakBit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2175, function() local x = find(h, "BreakBit4"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2175, function() local x = find(h, "BreakBit5"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2175, function() local x = find(h, "BreakBit6"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2175, function() local x = find(h, "BreakBit7"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2175, function() local x = find(h, "BreakBit8"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2175, function() local x = find(h, "BreakBit9"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2175, function() local x = find(h, "BreakBit10"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.04 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M