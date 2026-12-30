-- Ultimate: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "Ultimate", DURATION = 7.657}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:cc_flake", "sim:cc_frost", "sim:cc_frost__em", "sim:cc_ice", "sim:cc_ice__em", "sim:cc_sign", "sim:cc_sign__em", "sim:cc_splinter_2x2", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_paint_4x4", "sim:smoke_cel_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle", "sim:stone_cel", "sim:stone_cel__em"}, meshes = {"sim:cc_chunk_0", "sim:cc_chunk_1", "sim:cc_chunk_2", "sim:cc_spike_0", "sim:cc_spike_1", "sim:cc_spike_2", "sim:cc_wall_0", "sim:cc_wall_1", "sim:crater_rim", "sim:dome", "sim:plane"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[Ultimate] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[Ultimate] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[Ultimate] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[Ultimate] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[Ultimate] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  soft(I[1], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(11, 11, 11))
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
  soft(I[2], "Rate", 112.93)
  soft(I[2], "Rotation", NumberRange.new(90, 90))
  soft(I[2], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[2], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[2], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[2], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[2], "Speed", NumberRange.new(16.2313, 21.9123))
  soft(I[2], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[2].Texture = tex(assets, "sim:spark_needle")
  I[2].Rate = 112.93
  I[2].Parent = I[1]
  I[3] = meshPart(assets, "sim:plane"); I[3].Name = "Stand0"
  I[3]:SetAttribute("SimPath", "Stand0")
  soft(I[3], "CFrame", CFrame.new(0, 0.22, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[3], "Size", Vector3.new(1.56, 0.05, 1.56))
  soft(I[3], "Color", Color3.new(1, 1, 1))
  soft(I[3], "Material", Enum.Material.SmoothPlastic)
  soft(I[3], "Transparency", 1)
  pcall(function() I[3].DoubleSided = true end)
  I[3].Anchored = true; I[3].CanCollide = false; I[3].CanQuery = false; I[3].CanTouch = false; I[3].CastShadow = false
  I[3].Parent = folder
  I[4] = Instance.new("SurfaceAppearance"); I[4].Name = "Look"
  I[4]:SetAttribute("SimPath", "Stand0.Look")
  soft(I[4], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[4], "Color", Color3.new(0.16, 0.68, 1))
  I[4].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[4], tex(assets, "sim:cc_frost__em"))
  soft(I[4], "EmissiveStrength", 1.6)
  soft(I[4], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[4].Parent = I[3]
  I[5] = meshPart(assets, "sim:plane"); I[5].Name = "Stand1"
  I[5]:SetAttribute("SimPath", "Stand1")
  soft(I[5], "CFrame", CFrame.new(0, 0.245, 0, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[5], "Size", Vector3.new(1.1544, 0.05, 1.1544))
  soft(I[5], "Color", Color3.new(1, 1, 1))
  soft(I[5], "Material", Enum.Material.SmoothPlastic)
  soft(I[5], "Transparency", 1)
  pcall(function() I[5].DoubleSided = true end)
  I[5].Anchored = true; I[5].CanCollide = false; I[5].CanQuery = false; I[5].CanTouch = false; I[5].CastShadow = false
  I[5].Parent = folder
  I[6] = Instance.new("SurfaceAppearance"); I[6].Name = "Look"
  I[6]:SetAttribute("SimPath", "Stand1.Look")
  soft(I[6], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[6], "Color", Color3.new(0.68, 0.93, 1))
  I[6].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[6], tex(assets, "sim:cc_frost__em"))
  soft(I[6], "EmissiveStrength", 2.1)
  soft(I[6], "EmissiveTint", Color3.new(0.68, 0.93, 1))
  I[6].Parent = I[5]
  I[7] = meshPart(assets, "sim:plane"); I[7].Name = "Stand2"
  I[7]:SetAttribute("SimPath", "Stand2")
  soft(I[7], "CFrame", CFrame.new(0, 0.27, 0, -0.6947, 0, 0.7193, 0, 1, 0, -0.7193, 0, -0.6947))
  soft(I[7], "Size", Vector3.new(1.794, 0.05, 1.794))
  soft(I[7], "Color", Color3.new(1, 1, 1))
  soft(I[7], "Material", Enum.Material.SmoothPlastic)
  soft(I[7], "Transparency", 1)
  pcall(function() I[7].DoubleSided = true end)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("SurfaceAppearance"); I[8].Name = "Look"
  I[8]:SetAttribute("SimPath", "Stand2.Look")
  soft(I[8], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[8], "Color", Color3.new(0.05, 0.3, 1))
  I[8].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[8], tex(assets, "sim:glow_falloff__em"))
  soft(I[8], "EmissiveStrength", 1.5)
  soft(I[8], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[8].Parent = I[7]
  I[9] = Instance.new("Part"); I[9].Name = "Coil0"
  I[9]:SetAttribute("SimPath", "Coil0")
  soft(I[9], "CFrame", CFrame.new(4.698, 0.4, 1.71, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[9], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[9], "Transparency", 1)
  I[9].Anchored = true; I[9].CanCollide = false; I[9].CanQuery = false; I[9].CanTouch = false; I[9].CastShadow = false
  I[9].Parent = folder
  I[10] = Instance.new("Attachment"); I[10].Name = "T0"
  I[10]:SetAttribute("SimPath", "Coil0.T0")
  soft(I[10], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[10].Parent = I[9]
  I[11] = Instance.new("Attachment"); I[11].Name = "T1"
  I[11]:SetAttribute("SimPath", "Coil0.T1")
  soft(I[11], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[11].Parent = I[9]
  I[12] = Instance.new("Trail"); I[12].Name = "Trail"
  I[12]:SetAttribute("SimPath", "Coil0.Trail")
  soft(I[12], "Brightness", 4)
  soft(I[12], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[12], "Enabled", true)
  soft(I[12], "FaceCamera", true)
  soft(I[12], "Lifetime", 0.465)
  soft(I[12], "LightEmission", 0.3)
  soft(I[12], "LightInfluence", 0)
  soft(I[12], "MinLength", 0.05)
  I[12].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[12], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[12], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[12].Parent = I[9]
  I[13] = Instance.new("Part"); I[13].Name = "Coil1"
  I[13]:SetAttribute("SimPath", "Coil1")
  soft(I[13], "CFrame", CFrame.new(-1.71, 0.4, 4.698, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[13], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[13], "Transparency", 1)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("Attachment"); I[14].Name = "T0"
  I[14]:SetAttribute("SimPath", "Coil1.T0")
  soft(I[14], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[14].Parent = I[13]
  I[15] = Instance.new("Attachment"); I[15].Name = "T1"
  I[15]:SetAttribute("SimPath", "Coil1.T1")
  soft(I[15], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[15].Parent = I[13]
  I[16] = Instance.new("Trail"); I[16].Name = "Trail"
  I[16]:SetAttribute("SimPath", "Coil1.Trail")
  soft(I[16], "Brightness", 4)
  soft(I[16], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[16], "Enabled", true)
  soft(I[16], "FaceCamera", true)
  soft(I[16], "Lifetime", 0.465)
  soft(I[16], "LightEmission", 0.3)
  soft(I[16], "LightInfluence", 0)
  soft(I[16], "MinLength", 0.05)
  I[16].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[16], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[16], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[16].Parent = I[13]
  I[17] = Instance.new("Part"); I[17].Name = "Coil2"
  I[17]:SetAttribute("SimPath", "Coil2")
  soft(I[17], "CFrame", CFrame.new(-4.698, 0.4, -1.71, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[17], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[17], "Transparency", 1)
  I[17].Anchored = true; I[17].CanCollide = false; I[17].CanQuery = false; I[17].CanTouch = false; I[17].CastShadow = false
  I[17].Parent = folder
  I[18] = Instance.new("Attachment"); I[18].Name = "T0"
  I[18]:SetAttribute("SimPath", "Coil2.T0")
  soft(I[18], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[18].Parent = I[17]
  I[19] = Instance.new("Attachment"); I[19].Name = "T1"
  I[19]:SetAttribute("SimPath", "Coil2.T1")
  soft(I[19], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[19].Parent = I[17]
  I[20] = Instance.new("Trail"); I[20].Name = "Trail"
  I[20]:SetAttribute("SimPath", "Coil2.Trail")
  soft(I[20], "Brightness", 4)
  soft(I[20], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[20], "Enabled", true)
  soft(I[20], "FaceCamera", true)
  soft(I[20], "Lifetime", 0.465)
  soft(I[20], "LightEmission", 0.3)
  soft(I[20], "LightInfluence", 0)
  soft(I[20], "MinLength", 0.05)
  I[20].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[20], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[20], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[20].Parent = I[17]
  I[21] = Instance.new("Part"); I[21].Name = "Coil3"
  I[21]:SetAttribute("SimPath", "Coil3")
  soft(I[21], "CFrame", CFrame.new(1.71, 0.4, -4.698, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[21], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[21], "Transparency", 1)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = Instance.new("Attachment"); I[22].Name = "T0"
  I[22]:SetAttribute("SimPath", "Coil3.T0")
  soft(I[22], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[22].Parent = I[21]
  I[23] = Instance.new("Attachment"); I[23].Name = "T1"
  I[23]:SetAttribute("SimPath", "Coil3.T1")
  soft(I[23], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[23].Parent = I[21]
  I[24] = Instance.new("Trail"); I[24].Name = "Trail"
  I[24]:SetAttribute("SimPath", "Coil3.Trail")
  soft(I[24], "Brightness", 4)
  soft(I[24], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[24], "Enabled", true)
  soft(I[24], "FaceCamera", true)
  soft(I[24], "Lifetime", 0.465)
  soft(I[24], "LightEmission", 0.3)
  soft(I[24], "LightInfluence", 0)
  soft(I[24], "MinLength", 0.05)
  I[24].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[24], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[24], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[24].Parent = I[21]
  I[25] = Instance.new("Part"); I[25].Name = "Jump"
  I[25]:SetAttribute("SimPath", "Jump")
  soft(I[25], "CFrame", CFrame.new(0, 0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[25], "Size", Vector3.new(1.28, 1.28, 1.28))
  soft(I[25], "Transparency", 1)
  soft(I[25], "Shape", Enum.PartType.Ball)
  I[25].Anchored = true; I[25].CanCollide = false; I[25].CanQuery = false; I[25].CanTouch = false; I[25].CastShadow = false
  I[25].Parent = folder
  I[26] = Instance.new("Attachment"); I[26].Name = "A"
  I[26]:SetAttribute("SimPath", "Jump.A")
  soft(I[26], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[26].Parent = I[25]
  I[27] = Instance.new("ParticleEmitter"); I[27].Name = "Flash"
  I[27]:SetAttribute("SimPath", "Jump.A.Flash")
  soft(I[27], "Brightness", 4)
  soft(I[27], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[27], "Enabled", true)
  soft(I[27], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[27], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[27], "FlipbookStartRandom", true)
  soft(I[27], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[27], "LightEmission", 1)
  soft(I[27], "LightInfluence", 0)
  soft(I[27], "Rate", 0)
  soft(I[27], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(1, 3.6, 0)}))
  soft(I[27], "Speed", NumberRange.new(0, 0))
  I[27].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[27], "ZOffset", 6)
  I[27].Rate = 0
  I[27].Parent = I[26]
  I[28] = Instance.new("ParticleEmitter"); I[28].Name = "Star"
  I[28]:SetAttribute("SimPath", "Jump.A.Star")
  soft(I[28], "Brightness", 7)
  soft(I[28], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[28], "Enabled", true)
  soft(I[28], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[28], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[28], "FlipbookBlendFrames", false)
  soft(I[28], "Lifetime", NumberRange.new(0.51, 0.51))
  soft(I[28], "LightInfluence", 0)
  soft(I[28], "Rate", 0)
  soft(I[28], "Rotation", NumberRange.new(0, 360))
  soft(I[28], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.4, 0), NumberSequenceKeypoint.new(1, 6, 0)}))
  soft(I[28], "Speed", NumberRange.new(0, 0))
  I[28].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[28], "ZOffset", 3)
  I[28].Rate = 0
  I[28].Parent = I[26]
  I[29] = Instance.new("ParticleEmitter"); I[29].Name = "Dark"
  I[29]:SetAttribute("SimPath", "Jump.A.Dark")
  soft(I[29], "Brightness", 3)
  soft(I[29], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[29], "Enabled", true)
  soft(I[29], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[29], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[29], "FlipbookBlendFrames", false)
  soft(I[29], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[29], "LightInfluence", 0)
  soft(I[29], "Rate", 0)
  soft(I[29], "Rotation", NumberRange.new(0, 360))
  soft(I[29], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.2, 0), NumberSequenceKeypoint.new(1, 7, 0)}))
  soft(I[29], "Speed", NumberRange.new(0, 0))
  I[29].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[29], "ZOffset", 0.5)
  I[29].Rate = 0
  I[29].Parent = I[26]
  I[30] = Instance.new("ParticleEmitter"); I[30].Name = "Needles"
  I[30]:SetAttribute("SimPath", "Jump.Needles")
  soft(I[30], "Brightness", 4.5)
  soft(I[30], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[30], "Drag", 3.689)
  soft(I[30], "Enabled", true)
  soft(I[30], "Lifetime", NumberRange.new(0.3, 0.675))
  soft(I[30], "LightEmission", 0.5)
  soft(I[30], "LightInfluence", 0)
  soft(I[30], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[30], "Rate", 0)
  soft(I[30], "Rotation", NumberRange.new(90, 90))
  soft(I[30], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[30], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1, 0.36), NumberSequenceKeypoint.new(0.6, 0.68, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[30], "Speed", NumberRange.new(24.7897, 49.5794))
  soft(I[30], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[30].Texture = tex(assets, "sim:spark_needle")
  soft(I[30], "ZOffset", 2)
  I[30].Rate = 0
  I[30].Parent = I[25]
  I[31] = Instance.new("ParticleEmitter"); I[31].Name = "Slivers"
  I[31]:SetAttribute("SimPath", "Jump.Slivers")
  soft(I[31], "Acceleration", Vector3.new(0, -19.863, 0))
  soft(I[31], "Brightness", 6)
  soft(I[31], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[31], "Drag", 1.771)
  soft(I[31], "Enabled", true)
  soft(I[31], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[31], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[31], "FlipbookStartRandom", true)
  soft(I[31], "Lifetime", NumberRange.new(0.675, 1.35))
  soft(I[31], "LightInfluence", 0)
  soft(I[31], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[31], "Rate", 0)
  soft(I[31], "Rotation", NumberRange.new(90, 90))
  soft(I[31], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[31], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2, 0), NumberSequenceKeypoint.new(0.12, 0.68, 0.28), NumberSequenceKeypoint.new(0.7, 0.56, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[31], "Speed", NumberRange.new(11.8046, 30.692))
  I[31].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[31], "ZOffset", 2.5)
  I[31].Rate = 0
  I[31].Parent = I[25]
  I[32] = Instance.new("ParticleEmitter"); I[32].Name = "Mist"
  I[32]:SetAttribute("SimPath", "Jump.Mist")
  soft(I[32], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[32], "Brightness", 4)
  soft(I[32], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[32], "Drag", 2.213)
  soft(I[32], "Enabled", true)
  soft(I[32], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[32], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[32], "FlipbookBlendFrames", false)
  soft(I[32], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[32], "LightInfluence", 0.1)
  soft(I[32], "Rate", 0)
  soft(I[32], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[32], "Rotation", NumberRange.new(0, 360))
  soft(I[32], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[32], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72, 0), NumberSequenceKeypoint.new(1, 2.4, 0.56)}))
  soft(I[32], "Speed", NumberRange.new(3.5414, 9.4437))
  I[32].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[32], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[32], "ZOffset", -1)
  I[32].Rate = 0
  I[32].Parent = I[25]
  I[33] = Instance.new("Part"); I[33].Name = "JumpSky"
  I[33]:SetAttribute("SimPath", "JumpSky")
  soft(I[33], "CFrame", CFrame.new(0, 0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[33], "Size", Vector3.new(1, 1, 1))
  soft(I[33], "Transparency", 1)
  I[33].Anchored = true; I[33].CanCollide = false; I[33].CanQuery = false; I[33].CanTouch = false; I[33].CastShadow = false
  I[33].Parent = folder
  I[34] = Instance.new("Attachment"); I[34].Name = "A"
  I[34]:SetAttribute("SimPath", "JumpSky.A")
  soft(I[34], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[34].Parent = I[33]
  I[35] = Instance.new("ParticleEmitter"); I[35].Name = "Up"
  I[35]:SetAttribute("SimPath", "JumpSky.A.Up")
  soft(I[35], "Acceleration", Vector3.new(0, -31.362, 0))
  soft(I[35], "Brightness", 6)
  soft(I[35], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[35], "Drag", 1.18)
  soft(I[35], "Enabled", true)
  soft(I[35], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[35], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[35], "FlipbookStartRandom", true)
  soft(I[35], "Lifetime", NumberRange.new(0.9, 1.725))
  soft(I[35], "LightInfluence", 0)
  soft(I[35], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[35], "Rate", 0)
  soft(I[35], "Rotation", NumberRange.new(90, 90))
  soft(I[35], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.16, 0), NumberSequenceKeypoint.new(0.15, 0.6, 0.24), NumberSequenceKeypoint.new(0.7, 0.44, 0.16), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[35], "Speed", NumberRange.new(20.0678, 41.3161))
  soft(I[35], "SpreadAngle", Vector2.new(42, 42))
  I[35].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[35], "ZOffset", 1)
  I[35].Rate = 0
  I[35].Parent = I[34]
  I[36] = Instance.new("ParticleEmitter"); I[36].Name = "Glitter"
  I[36]:SetAttribute("SimPath", "JumpSky.A.Glitter")
  soft(I[36], "Acceleration", Vector3.new(0, -13.59, 0))
  soft(I[36], "Brightness", 4)
  soft(I[36], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[36], "Drag", 1.18)
  soft(I[36], "Enabled", true)
  soft(I[36], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[36], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[36], "FlipbookStartRandom", true)
  soft(I[36], "Lifetime", NumberRange.new(1.05, 2.25))
  soft(I[36], "LightEmission", 1)
  soft(I[36], "LightInfluence", 0)
  soft(I[36], "Rate", 0)
  soft(I[36], "RotSpeed", NumberRange.new(-133.3333, 133.3333))
  soft(I[36], "Rotation", NumberRange.new(0, 360))
  soft(I[36], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.28, 0.1), NumberSequenceKeypoint.new(0.7, 0.16, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[36], "Speed", NumberRange.new(8.2632, 23.6092))
  soft(I[36], "SpreadAngle", Vector2.new(70, 70))
  I[36].Texture = tex(assets, "sim:impact_star4_2x2")
  I[36].Rate = 0
  I[36].Parent = I[34]
  I[37] = Instance.new("Part"); I[37].Name = "JumpRing"
  I[37]:SetAttribute("SimPath", "JumpRing")
  soft(I[37], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[37], "Size", Vector3.new(2.64, 0.1, 2.64))
  soft(I[37], "Transparency", 1)
  I[37].Anchored = true; I[37].CanCollide = false; I[37].CanQuery = false; I[37].CanTouch = false; I[37].CastShadow = false
  I[37].Parent = folder
  I[38] = Instance.new("Attachment"); I[38].Name = "A"
  I[38]:SetAttribute("SimPath", "JumpRing.A")
  soft(I[38], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[38].Parent = I[37]
  I[39] = Instance.new("ParticleEmitter"); I[39].Name = "Ring0"
  I[39]:SetAttribute("SimPath", "JumpRing.A.Ring0")
  soft(I[39], "Brightness", 5)
  soft(I[39], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[39], "Enabled", true)
  soft(I[39], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[39], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[39], "FlipbookBlendFrames", false)
  soft(I[39], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[39], "LightEmission", 0.2)
  soft(I[39], "LightInfluence", 0)
  soft(I[39], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[39], "Rate", 0)
  soft(I[39], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.2, 0), NumberSequenceKeypoint.new(1, 11, 0)}))
  soft(I[39], "Speed", NumberRange.new(0.0074, 0.0074))
  I[39].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[39], "ZOffset", 0.3)
  I[39].Rate = 0
  I[39].Parent = I[38]
  I[40] = Instance.new("ParticleEmitter"); I[40].Name = "Ring1"
  I[40]:SetAttribute("SimPath", "JumpRing.A.Ring1")
  soft(I[40], "Brightness", 5)
  soft(I[40], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[40], "Enabled", true)
  soft(I[40], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[40], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[40], "FlipbookBlendFrames", false)
  soft(I[40], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[40], "LightEmission", 0.2)
  soft(I[40], "LightInfluence", 0)
  soft(I[40], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[40], "Rate", 0)
  soft(I[40], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.2, 0), NumberSequenceKeypoint.new(1, 8.58, 0)}))
  soft(I[40], "Speed", NumberRange.new(0.0074, 0.0074))
  I[40].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[40], "ZOffset", 0.25)
  I[40].Rate = 0
  I[40].Parent = I[38]
  I[41] = Instance.new("ParticleEmitter"); I[41].Name = "Race"
  I[41]:SetAttribute("SimPath", "JumpRing.Race")
  soft(I[41], "Brightness", 4)
  soft(I[41], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[41], "Drag", 3.689)
  soft(I[41], "Enabled", true)
  soft(I[41], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[41], "LightEmission", 0.6)
  soft(I[41], "LightInfluence", 0)
  soft(I[41], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[41], "Rate", 0)
  soft(I[41], "Rotation", NumberRange.new(90, 90))
  soft(I[41], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[41], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[41], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.408, 0.528), NumberSequenceKeypoint.new(0.5, 1.056, 0.352), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[41], "Speed", NumberRange.new(19.4776, 42.8507))
  soft(I[41], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[41].Texture = tex(assets, "sim:spark_needle")
  I[41].Rate = 0
  I[41].Parent = I[37]
  I[42] = Instance.new("Part"); I[42].Name = "JumpRingSnow"
  I[42]:SetAttribute("SimPath", "JumpRingSnow")
  soft(I[42], "CFrame", CFrame.new(0, 2.024, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[42], "Size", Vector3.new(4.4, 0.5, 4.4))
  soft(I[42], "Transparency", 1)
  I[42].Anchored = true; I[42].CanCollide = false; I[42].CanQuery = false; I[42].CanTouch = false; I[42].CastShadow = false
  I[42].Parent = folder
  I[43] = Instance.new("ParticleEmitter"); I[43].Name = "Puffs"
  I[43]:SetAttribute("SimPath", "JumpRingSnow.Puffs")
  soft(I[43], "Acceleration", Vector3.new(0, 1.568, 0))
  soft(I[43], "Brightness", 4.5)
  soft(I[43], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[43], "Drag", 2.213)
  soft(I[43], "Enabled", true)
  soft(I[43], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[43], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[43], "FlipbookBlendFrames", false)
  soft(I[43], "Lifetime", NumberRange.new(0.825, 1.5))
  soft(I[43], "LightInfluence", 0)
  soft(I[43], "Rate", 0)
  soft(I[43], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[43], "Rotation", NumberRange.new(0, 360))
  soft(I[43], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[43], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[43], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.44, 0.176), NumberSequenceKeypoint.new(0.3, 1.496, 0.44), NumberSequenceKeypoint.new(0.6, 1.232, 0.352), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[43], "Speed", NumberRange.new(11.6866, 20.7761))
  I[43].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[43], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[43].Rate = 0
  I[43].Parent = I[42]
  I[44] = Instance.new("Part"); I[44].Name = "Body"
  I[44]:SetAttribute("SimPath", "Body")
  soft(I[44], "CFrame", CFrame.new(0, 2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[44], "Size", Vector3.new(2.6, 2.6, 2.6))
  soft(I[44], "Transparency", 1)
  soft(I[44], "Shape", Enum.PartType.Ball)
  I[44].Anchored = true; I[44].CanCollide = false; I[44].CanQuery = false; I[44].CanTouch = false; I[44].CastShadow = false
  I[44].Parent = folder
  I[45] = Instance.new("Attachment"); I[45].Name = "T0"
  I[45]:SetAttribute("SimPath", "Body.T0")
  soft(I[45], "CFrame", CFrame.new(0, 2.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[45].Parent = I[44]
  I[46] = Instance.new("Attachment"); I[46].Name = "T1"
  I[46]:SetAttribute("SimPath", "Body.T1")
  soft(I[46], "CFrame", CFrame.new(0, -2.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[46].Parent = I[44]
  I[47] = Instance.new("Trail"); I[47].Name = "Trail"
  I[47]:SetAttribute("SimPath", "Body.Trail")
  soft(I[47], "Brightness", 5)
  soft(I[47], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[47], "Enabled", true)
  soft(I[47], "FaceCamera", true)
  soft(I[47], "Lifetime", 0.558)
  soft(I[47], "LightEmission", 0.3)
  soft(I[47], "LightInfluence", 0)
  soft(I[47], "MinLength", 0.05)
  I[47].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[47], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[47], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[47].Parent = I[44]
  I[48] = Instance.new("ParticleEmitter"); I[48].Name = "Wake"
  I[48]:SetAttribute("SimPath", "Body.Wake")
  soft(I[48], "Brightness", 4.5)
  soft(I[48], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[48], "Enabled", true)
  soft(I[48], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[48], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[48], "FlipbookBlendFrames", false)
  soft(I[48], "Lifetime", NumberRange.new(0.6, 1.2))
  soft(I[48], "LightInfluence", 0)
  soft(I[48], "Rate", 0)
  soft(I[48], "Rotation", NumberRange.new(0, 360))
  soft(I[48], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[48], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.3, 1.7, 0.5), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[48], "Speed", NumberRange.new(0.7378, 3.6889))
  I[48].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[48], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.1, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[48].Rate = 0
  I[48].Parent = I[44]
  I[49] = Instance.new("ParticleEmitter"); I[49].Name = "Flame"
  I[49]:SetAttribute("SimPath", "Body.Flame")
  soft(I[49], "Brightness", 6)
  soft(I[49], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[49], "Enabled", true)
  soft(I[49], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[49], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[49], "FlipbookBlendFrames", false)
  soft(I[49], "Lifetime", NumberRange.new(0.525, 1.2))
  soft(I[49], "LightInfluence", 0)
  soft(I[49], "Rate", 0)
  soft(I[49], "Rotation", NumberRange.new(0, 360))
  soft(I[49], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[49], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.1, 0.4), NumberSequenceKeypoint.new(0.4, 1.6, 0.4), NumberSequenceKeypoint.new(1, 0.2, 0)}))
  soft(I[49], "Speed", NumberRange.new(0.7378, 3.6889))
  I[49].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[49], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.15, 0), NumberSequenceKeypoint.new(0.6, 0.45, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[49], "ZOffset", -2)
  I[49].Rate = 0
  I[49].Parent = I[44]
  I[50] = Instance.new("ParticleEmitter"); I[50].Name = "Shed"
  I[50]:SetAttribute("SimPath", "Body.Shed")
  soft(I[50], "Brightness", 6)
  soft(I[50], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[50], "Enabled", true)
  soft(I[50], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[50], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[50], "FlipbookStartRandom", true)
  soft(I[50], "Lifetime", NumberRange.new(0.75, 1.35))
  soft(I[50], "LightInfluence", 0)
  soft(I[50], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[50], "Rate", 0)
  soft(I[50], "Rotation", NumberRange.new(90, 90))
  soft(I[50], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[50], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[50], "Speed", NumberRange.new(4.4267, 13.2802))
  I[50].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[50], "ZOffset", 2)
  I[50].Rate = 0
  I[50].Parent = I[44]
  I[51] = Instance.new("Part"); I[51].Name = "Dive0"
  I[51]:SetAttribute("SimPath", "Dive0")
  soft(I[51], "CFrame", CFrame.new(3.4, 18, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[51], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[51], "Transparency", 1)
  I[51].Anchored = true; I[51].CanCollide = false; I[51].CanQuery = false; I[51].CanTouch = false; I[51].CastShadow = false
  I[51].Parent = folder
  I[52] = Instance.new("Attachment"); I[52].Name = "T0"
  I[52]:SetAttribute("SimPath", "Dive0.T0")
  soft(I[52], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[52].Parent = I[51]
  I[53] = Instance.new("Attachment"); I[53].Name = "T1"
  I[53]:SetAttribute("SimPath", "Dive0.T1")
  soft(I[53], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[53].Parent = I[51]
  I[54] = Instance.new("Trail"); I[54].Name = "Trail"
  I[54]:SetAttribute("SimPath", "Dive0.Trail")
  soft(I[54], "Brightness", 4)
  soft(I[54], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[54], "Enabled", true)
  soft(I[54], "FaceCamera", true)
  soft(I[54], "Lifetime", 0.398)
  soft(I[54], "LightEmission", 0.3)
  soft(I[54], "LightInfluence", 0)
  soft(I[54], "MinLength", 0.05)
  I[54].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[54], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[54], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[54].Parent = I[51]
  I[55] = Instance.new("Part"); I[55].Name = "Dive1"
  I[55]:SetAttribute("SimPath", "Dive1")
  soft(I[55], "CFrame", CFrame.new(0, 18, 2.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[55], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[55], "Transparency", 1)
  I[55].Anchored = true; I[55].CanCollide = false; I[55].CanQuery = false; I[55].CanTouch = false; I[55].CastShadow = false
  I[55].Parent = folder
  I[56] = Instance.new("Attachment"); I[56].Name = "T0"
  I[56]:SetAttribute("SimPath", "Dive1.T0")
  soft(I[56], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[56].Parent = I[55]
  I[57] = Instance.new("Attachment"); I[57].Name = "T1"
  I[57]:SetAttribute("SimPath", "Dive1.T1")
  soft(I[57], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[57].Parent = I[55]
  I[58] = Instance.new("Trail"); I[58].Name = "Trail"
  I[58]:SetAttribute("SimPath", "Dive1.Trail")
  soft(I[58], "Brightness", 4)
  soft(I[58], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[58], "Enabled", true)
  soft(I[58], "FaceCamera", true)
  soft(I[58], "Lifetime", 0.398)
  soft(I[58], "LightEmission", 0.3)
  soft(I[58], "LightInfluence", 0)
  soft(I[58], "MinLength", 0.05)
  I[58].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[58], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[58], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[58].Parent = I[55]
  I[59] = Instance.new("Part"); I[59].Name = "Dive2"
  I[59]:SetAttribute("SimPath", "Dive2")
  soft(I[59], "CFrame", CFrame.new(-3.4, 18, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[59], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[59], "Transparency", 1)
  I[59].Anchored = true; I[59].CanCollide = false; I[59].CanQuery = false; I[59].CanTouch = false; I[59].CastShadow = false
  I[59].Parent = folder
  I[60] = Instance.new("Attachment"); I[60].Name = "T0"
  I[60]:SetAttribute("SimPath", "Dive2.T0")
  soft(I[60], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[60].Parent = I[59]
  I[61] = Instance.new("Attachment"); I[61].Name = "T1"
  I[61]:SetAttribute("SimPath", "Dive2.T1")
  soft(I[61], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[61].Parent = I[59]
  I[62] = Instance.new("Trail"); I[62].Name = "Trail"
  I[62]:SetAttribute("SimPath", "Dive2.Trail")
  soft(I[62], "Brightness", 4)
  soft(I[62], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[62], "Enabled", true)
  soft(I[62], "FaceCamera", true)
  soft(I[62], "Lifetime", 0.398)
  soft(I[62], "LightEmission", 0.3)
  soft(I[62], "LightInfluence", 0)
  soft(I[62], "MinLength", 0.05)
  I[62].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[62], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[62], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[62].Parent = I[59]
  I[63] = Instance.new("Part"); I[63].Name = "Dive3"
  I[63]:SetAttribute("SimPath", "Dive3")
  soft(I[63], "CFrame", CFrame.new(0, 18, -4.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[63], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[63], "Transparency", 1)
  I[63].Anchored = true; I[63].CanCollide = false; I[63].CanQuery = false; I[63].CanTouch = false; I[63].CastShadow = false
  I[63].Parent = folder
  I[64] = Instance.new("Attachment"); I[64].Name = "T0"
  I[64]:SetAttribute("SimPath", "Dive3.T0")
  soft(I[64], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[64].Parent = I[63]
  I[65] = Instance.new("Attachment"); I[65].Name = "T1"
  I[65]:SetAttribute("SimPath", "Dive3.T1")
  soft(I[65], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[65].Parent = I[63]
  I[66] = Instance.new("Trail"); I[66].Name = "Trail"
  I[66]:SetAttribute("SimPath", "Dive3.Trail")
  soft(I[66], "Brightness", 4)
  soft(I[66], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[66], "Enabled", true)
  soft(I[66], "FaceCamera", true)
  soft(I[66], "Lifetime", 0.398)
  soft(I[66], "LightEmission", 0.3)
  soft(I[66], "LightInfluence", 0)
  soft(I[66], "MinLength", 0.05)
  I[66].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[66], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[66], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[66].Parent = I[63]
  I[67] = Instance.new("Part"); I[67].Name = "Sky"
  I[67]:SetAttribute("SimPath", "Sky")
  soft(I[67], "CFrame", CFrame.new(0, 18.6, -0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[67], "Size", Vector3.new(1, 1, 1))
  soft(I[67], "Transparency", 1)
  I[67].Anchored = true; I[67].CanCollide = false; I[67].CanQuery = false; I[67].CanTouch = false; I[67].CastShadow = false
  I[67].Parent = folder
  I[68] = Instance.new("Attachment"); I[68].Name = "A"
  I[68]:SetAttribute("SimPath", "Sky.A")
  soft(I[68], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[68].Parent = I[67]
  I[69] = Instance.new("ParticleEmitter"); I[69].Name = "Point"
  I[69]:SetAttribute("SimPath", "Sky.A.Point")
  soft(I[69], "Brightness", 4)
  soft(I[69], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[69], "Enabled", true)
  soft(I[69], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[69], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[69], "FlipbookStartRandom", true)
  soft(I[69], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[69], "LightEmission", 1)
  soft(I[69], "LightInfluence", 0)
  soft(I[69], "Rate", 0)
  soft(I[69], "RotSpeed", NumberRange.new(46.6667, 46.6667))
  soft(I[69], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.35, 2.5, 0), NumberSequenceKeypoint.new(0.55, 1.5, 0), NumberSequenceKeypoint.new(0.85, 5.5, 0), NumberSequenceKeypoint.new(1, 3, 0)}))
  soft(I[69], "Speed", NumberRange.new(0, 0))
  I[69].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[69], "ZOffset", 4)
  I[69].Rate = 0
  I[69].Parent = I[68]
  I[70] = Instance.new("ParticleEmitter"); I[70].Name = "Flake"
  I[70]:SetAttribute("SimPath", "Sky.A.Flake")
  soft(I[70], "Brightness", 6)
  soft(I[70], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))}))
  soft(I[70], "Enabled", true)
  soft(I[70], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[70], "LightEmission", 0.4)
  soft(I[70], "LightInfluence", 0)
  soft(I[70], "Rate", 0)
  soft(I[70], "RotSpeed", NumberRange.new(86.6667, 86.6667))
  soft(I[70], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.6, 4.5, 0), NumberSequenceKeypoint.new(1, 7, 0)}))
  soft(I[70], "Speed", NumberRange.new(0, 0))
  I[70].Texture = tex(assets, "sim:cc_flake")
  soft(I[70], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.4, 0.15, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[70], "ZOffset", 2)
  I[70].Rate = 0
  I[70].Parent = I[68]
  I[71] = Instance.new("ParticleEmitter"); I[71].Name = "Glow"
  I[71]:SetAttribute("SimPath", "Sky.A.Glow")
  soft(I[71], "Brightness", 1.5)
  soft(I[71], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[71], "Enabled", true)
  soft(I[71], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[71], "LightEmission", 1)
  soft(I[71], "LightInfluence", 0)
  soft(I[71], "Rate", 0)
  soft(I[71], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 6.5, 0)}))
  soft(I[71], "Speed", NumberRange.new(0, 0))
  I[71].Texture = tex(assets, "sim:glow_soft")
  soft(I[71], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.7, 0.2, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[71].Rate = 0
  I[71].Parent = I[68]
  I[72] = Instance.new("Part"); I[72].Name = "SkyPull"
  I[72]:SetAttribute("SimPath", "SkyPull")
  soft(I[72], "CFrame", CFrame.new(0, 18.6, -0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[72], "Size", Vector3.new(14, 14, 14))
  soft(I[72], "Transparency", 1)
  soft(I[72], "Shape", Enum.PartType.Ball)
  I[72].Anchored = true; I[72].CanCollide = false; I[72].CanQuery = false; I[72].CanTouch = false; I[72].CastShadow = false
  I[72].Parent = folder
  I[73] = Instance.new("ParticleEmitter"); I[73].Name = "Pull"
  I[73]:SetAttribute("SimPath", "SkyPull.Pull")
  soft(I[73], "Brightness", 4)
  soft(I[73], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[73], "Enabled", true)
  soft(I[73], "Lifetime", NumberRange.new(0.21, 0.3))
  soft(I[73], "LightEmission", 1)
  soft(I[73], "LightInfluence", 0)
  soft(I[73], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[73], "Rate", 0)
  soft(I[73], "Rotation", NumberRange.new(90, 90))
  soft(I[73], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[73], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[73], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[73], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[73], "Speed", NumberRange.new(20.6581, 27.8884))
  soft(I[73], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[73].Texture = tex(assets, "sim:spark_needle")
  I[73].Rate = 0
  I[73].Parent = I[72]
  I[74] = meshPart(assets, "sim:plane"); I[74].Name = "Aim0"
  I[74]:SetAttribute("SimPath", "Aim0")
  soft(I[74], "CFrame", CFrame.new(0, 0.3, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[74], "Size", Vector3.new(1.04, 0.05, 1.04))
  soft(I[74], "Color", Color3.new(1, 1, 1))
  soft(I[74], "Material", Enum.Material.SmoothPlastic)
  soft(I[74], "Transparency", 1)
  pcall(function() I[74].DoubleSided = true end)
  I[74].Anchored = true; I[74].CanCollide = false; I[74].CanQuery = false; I[74].CanTouch = false; I[74].CastShadow = false
  I[74].Parent = folder
  I[75] = Instance.new("SurfaceAppearance"); I[75].Name = "Look"
  I[75]:SetAttribute("SimPath", "Aim0.Look")
  soft(I[75], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[75], "Color", Color3.new(0.16, 0.68, 1))
  I[75].ColorMap = tex(assets, "sim:cc_sign")
  emissiveMask(I[75], tex(assets, "sim:cc_sign__em"))
  soft(I[75], "EmissiveStrength", 2)
  soft(I[75], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[75].Parent = I[74]
  I[76] = meshPart(assets, "sim:plane"); I[76].Name = "Aim1"
  I[76]:SetAttribute("SimPath", "Aim1")
  soft(I[76], "CFrame", CFrame.new(0, 0.33, -0.8, 0.866, 0, 0.5, 0, 1, 0, -0.5, 0, 0.866))
  soft(I[76], "Size", Vector3.new(0.624, 0.05, 0.624))
  soft(I[76], "Color", Color3.new(1, 1, 1))
  soft(I[76], "Material", Enum.Material.SmoothPlastic)
  soft(I[76], "Transparency", 1)
  pcall(function() I[76].DoubleSided = true end)
  I[76].Anchored = true; I[76].CanCollide = false; I[76].CanQuery = false; I[76].CanTouch = false; I[76].CastShadow = false
  I[76].Parent = folder
  I[77] = Instance.new("SurfaceAppearance"); I[77].Name = "Look"
  I[77]:SetAttribute("SimPath", "Aim1.Look")
  soft(I[77], "AlphaMode", Enum.AlphaMode.Transparency)
  I[77].ColorMap = tex(assets, "sim:cc_sign")
  emissiveMask(I[77], tex(assets, "sim:cc_sign__em"))
  soft(I[77], "EmissiveStrength", 2.4)
  I[77].Parent = I[76]
  I[78] = meshPart(assets, "sim:plane"); I[78].Name = "Aim2"
  I[78]:SetAttribute("SimPath", "Aim2")
  soft(I[78], "CFrame", CFrame.new(0, 0.36, -0.8, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5))
  soft(I[78], "Size", Vector3.new(1.248, 0.05, 1.248))
  soft(I[78], "Color", Color3.new(1, 1, 1))
  soft(I[78], "Material", Enum.Material.SmoothPlastic)
  soft(I[78], "Transparency", 1)
  pcall(function() I[78].DoubleSided = true end)
  I[78].Anchored = true; I[78].CanCollide = false; I[78].CanQuery = false; I[78].CanTouch = false; I[78].CastShadow = false
  I[78].Parent = folder
  I[79] = Instance.new("SurfaceAppearance"); I[79].Name = "Look"
  I[79]:SetAttribute("SimPath", "Aim2.Look")
  soft(I[79], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[79], "Color", Color3.new(0.05, 0.3, 1))
  I[79].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[79], tex(assets, "sim:glow_falloff__em"))
  soft(I[79], "EmissiveStrength", 1.6)
  soft(I[79], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[79].Parent = I[78]
  I[80] = Instance.new("Part"); I[80].Name = "Boom"
  I[80]:SetAttribute("SimPath", "Boom")
  soft(I[80], "CFrame", CFrame.new(0, 2.2, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[80], "Size", Vector3.new(2.72, 2.72, 2.72))
  soft(I[80], "Transparency", 1)
  soft(I[80], "Shape", Enum.PartType.Ball)
  I[80].Anchored = true; I[80].CanCollide = false; I[80].CanQuery = false; I[80].CanTouch = false; I[80].CastShadow = false
  I[80].Parent = folder
  I[81] = Instance.new("Attachment"); I[81].Name = "A"
  I[81]:SetAttribute("SimPath", "Boom.A")
  soft(I[81], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[81].Parent = I[80]
  I[82] = Instance.new("ParticleEmitter"); I[82].Name = "Flash"
  I[82]:SetAttribute("SimPath", "Boom.A.Flash")
  soft(I[82], "Brightness", 4)
  soft(I[82], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[82], "Enabled", true)
  soft(I[82], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[82], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[82], "FlipbookStartRandom", true)
  soft(I[82], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[82], "LightEmission", 1)
  soft(I[82], "LightInfluence", 0)
  soft(I[82], "Rate", 0)
  soft(I[82], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.25, 0), NumberSequenceKeypoint.new(1, 7.65, 0)}))
  soft(I[82], "Speed", NumberRange.new(0, 0))
  I[82].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[82], "ZOffset", 6)
  I[82].Rate = 0
  I[82].Parent = I[81]
  I[83] = Instance.new("ParticleEmitter"); I[83].Name = "Star"
  I[83]:SetAttribute("SimPath", "Boom.A.Star")
  soft(I[83], "Brightness", 7)
  soft(I[83], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[83], "Enabled", true)
  soft(I[83], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[83], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[83], "FlipbookBlendFrames", false)
  soft(I[83], "Lifetime", NumberRange.new(0.51, 0.51))
  soft(I[83], "LightInfluence", 0)
  soft(I[83], "Rate", 0)
  soft(I[83], "Rotation", NumberRange.new(0, 360))
  soft(I[83], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 5.1, 0), NumberSequenceKeypoint.new(1, 12.75, 0)}))
  soft(I[83], "Speed", NumberRange.new(0, 0))
  I[83].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[83], "ZOffset", 3)
  I[83].Rate = 0
  I[83].Parent = I[81]
  I[84] = Instance.new("ParticleEmitter"); I[84].Name = "Dark"
  I[84]:SetAttribute("SimPath", "Boom.A.Dark")
  soft(I[84], "Brightness", 3)
  soft(I[84], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[84], "Enabled", true)
  soft(I[84], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[84], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[84], "FlipbookBlendFrames", false)
  soft(I[84], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[84], "LightInfluence", 0)
  soft(I[84], "Rate", 0)
  soft(I[84], "Rotation", NumberRange.new(0, 360))
  soft(I[84], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6.8, 0), NumberSequenceKeypoint.new(1, 14.875, 0)}))
  soft(I[84], "Speed", NumberRange.new(0, 0))
  I[84].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[84], "ZOffset", 0.5)
  I[84].Rate = 0
  I[84].Parent = I[81]
  I[85] = Instance.new("ParticleEmitter"); I[85].Name = "Needles"
  I[85]:SetAttribute("SimPath", "Boom.Needles")
  soft(I[85], "Brightness", 4.5)
  soft(I[85], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[85], "Drag", 3.689)
  soft(I[85], "Enabled", true)
  soft(I[85], "Lifetime", NumberRange.new(0.3, 0.675))
  soft(I[85], "LightEmission", 0.5)
  soft(I[85], "LightInfluence", 0)
  soft(I[85], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[85], "Rate", 0)
  soft(I[85], "Rotation", NumberRange.new(90, 90))
  soft(I[85], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[85], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 2.125, 0.765), NumberSequenceKeypoint.new(0.6, 1.445, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[85], "Speed", NumberRange.new(52.6781, 105.3561))
  soft(I[85], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[85].Texture = tex(assets, "sim:spark_needle")
  soft(I[85], "ZOffset", 2)
  I[85].Rate = 0
  I[85].Parent = I[80]
  I[86] = Instance.new("ParticleEmitter"); I[86].Name = "Slivers"
  I[86]:SetAttribute("SimPath", "Boom.Slivers")
  soft(I[86], "Acceleration", Vector3.new(0, -19.863, 0))
  soft(I[86], "Brightness", 6)
  soft(I[86], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[86], "Drag", 1.771)
  soft(I[86], "Enabled", true)
  soft(I[86], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[86], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[86], "FlipbookStartRandom", true)
  soft(I[86], "Lifetime", NumberRange.new(0.675, 1.35))
  soft(I[86], "LightInfluence", 0)
  soft(I[86], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[86], "Rate", 0)
  soft(I[86], "Rotation", NumberRange.new(90, 90))
  soft(I[86], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[86], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.425, 0), NumberSequenceKeypoint.new(0.12, 1.445, 0.595), NumberSequenceKeypoint.new(0.7, 1.19, 0.425), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[86], "Speed", NumberRange.new(25.0848, 65.2205))
  I[86].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[86], "ZOffset", 2.5)
  I[86].Rate = 0
  I[86].Parent = I[80]
  I[87] = Instance.new("ParticleEmitter"); I[87].Name = "Mist"
  I[87]:SetAttribute("SimPath", "Boom.Mist")
  soft(I[87], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[87], "Brightness", 4)
  soft(I[87], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[87], "Drag", 2.213)
  soft(I[87], "Enabled", true)
  soft(I[87], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[87], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[87], "FlipbookBlendFrames", false)
  soft(I[87], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[87], "LightInfluence", 0.1)
  soft(I[87], "Rate", 0)
  soft(I[87], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[87], "Rotation", NumberRange.new(0, 360))
  soft(I[87], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[87], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.53, 0), NumberSequenceKeypoint.new(1, 5.1, 1.19)}))
  soft(I[87], "Speed", NumberRange.new(7.5254, 20.0678))
  I[87].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[87], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[87], "ZOffset", -1)
  I[87].Rate = 0
  I[87].Parent = I[80]
  I[88] = Instance.new("Part"); I[88].Name = "BoomSky"
  I[88]:SetAttribute("SimPath", "BoomSky")
  soft(I[88], "CFrame", CFrame.new(0, 2.2, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[88], "Size", Vector3.new(1, 1, 1))
  soft(I[88], "Transparency", 1)
  I[88].Anchored = true; I[88].CanCollide = false; I[88].CanQuery = false; I[88].CanTouch = false; I[88].CastShadow = false
  I[88].Parent = folder
  I[89] = Instance.new("Attachment"); I[89].Name = "A"
  I[89]:SetAttribute("SimPath", "BoomSky.A")
  soft(I[89], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[89].Parent = I[88]
  I[90] = Instance.new("ParticleEmitter"); I[90].Name = "Up"
  I[90]:SetAttribute("SimPath", "BoomSky.A.Up")
  soft(I[90], "Acceleration", Vector3.new(0, -31.362, 0))
  soft(I[90], "Brightness", 6)
  soft(I[90], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[90], "Drag", 1.18)
  soft(I[90], "Enabled", true)
  soft(I[90], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[90], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[90], "FlipbookStartRandom", true)
  soft(I[90], "Lifetime", NumberRange.new(0.9, 1.725))
  soft(I[90], "LightInfluence", 0)
  soft(I[90], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[90], "Rate", 0)
  soft(I[90], "Rotation", NumberRange.new(90, 90))
  soft(I[90], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.34, 0), NumberSequenceKeypoint.new(0.15, 1.275, 0.51), NumberSequenceKeypoint.new(0.7, 0.935, 0.34), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[90], "Speed", NumberRange.new(42.6441, 87.7968))
  soft(I[90], "SpreadAngle", Vector2.new(42, 42))
  I[90].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[90], "ZOffset", 1)
  I[90].Rate = 0
  I[90].Parent = I[89]
  I[91] = Instance.new("ParticleEmitter"); I[91].Name = "Glitter"
  I[91]:SetAttribute("SimPath", "BoomSky.A.Glitter")
  soft(I[91], "Acceleration", Vector3.new(0, -13.59, 0))
  soft(I[91], "Brightness", 4)
  soft(I[91], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[91], "Drag", 1.18)
  soft(I[91], "Enabled", true)
  soft(I[91], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[91], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[91], "FlipbookStartRandom", true)
  soft(I[91], "Lifetime", NumberRange.new(1.05, 2.25))
  soft(I[91], "LightEmission", 1)
  soft(I[91], "LightInfluence", 0)
  soft(I[91], "Rate", 0)
  soft(I[91], "RotSpeed", NumberRange.new(-133.3333, 133.3333))
  soft(I[91], "Rotation", NumberRange.new(0, 360))
  soft(I[91], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.595, 0.2125), NumberSequenceKeypoint.new(0.7, 0.34, 0.1275), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[91], "Speed", NumberRange.new(17.5594, 50.1696))
  soft(I[91], "SpreadAngle", Vector2.new(70, 70))
  I[91].Texture = tex(assets, "sim:impact_star4_2x2")
  I[91].Rate = 0
  I[91].Parent = I[89]
  I[92] = Instance.new("Part"); I[92].Name = "Boom2"
  I[92]:SetAttribute("SimPath", "Boom2")
  soft(I[92], "CFrame", CFrame.new(0, 3.4, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[92], "Size", Vector3.new(1.84, 1.84, 1.84))
  soft(I[92], "Transparency", 1)
  soft(I[92], "Shape", Enum.PartType.Ball)
  I[92].Anchored = true; I[92].CanCollide = false; I[92].CanQuery = false; I[92].CanTouch = false; I[92].CastShadow = false
  I[92].Parent = folder
  I[93] = Instance.new("Attachment"); I[93].Name = "A"
  I[93]:SetAttribute("SimPath", "Boom2.A")
  soft(I[93], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[93].Parent = I[92]
  I[94] = Instance.new("ParticleEmitter"); I[94].Name = "Flash"
  I[94]:SetAttribute("SimPath", "Boom2.A.Flash")
  soft(I[94], "Brightness", 4)
  soft(I[94], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[94], "Enabled", true)
  soft(I[94], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[94], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[94], "FlipbookStartRandom", true)
  soft(I[94], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[94], "LightEmission", 1)
  soft(I[94], "LightInfluence", 0)
  soft(I[94], "Rate", 0)
  soft(I[94], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.875, 0), NumberSequenceKeypoint.new(1, 5.175, 0)}))
  soft(I[94], "Speed", NumberRange.new(0, 0))
  I[94].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[94], "ZOffset", 6)
  I[94].Rate = 0
  I[94].Parent = I[93]
  I[95] = Instance.new("ParticleEmitter"); I[95].Name = "Star"
  I[95]:SetAttribute("SimPath", "Boom2.A.Star")
  soft(I[95], "Brightness", 7)
  soft(I[95], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[95], "Enabled", true)
  soft(I[95], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[95], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[95], "FlipbookBlendFrames", false)
  soft(I[95], "Lifetime", NumberRange.new(0.51, 0.51))
  soft(I[95], "LightInfluence", 0)
  soft(I[95], "Rate", 0)
  soft(I[95], "Rotation", NumberRange.new(0, 360))
  soft(I[95], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.45, 0), NumberSequenceKeypoint.new(1, 8.625, 0)}))
  soft(I[95], "Speed", NumberRange.new(0, 0))
  I[95].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[95], "ZOffset", 3)
  I[95].Rate = 0
  I[95].Parent = I[93]
  I[96] = Instance.new("ParticleEmitter"); I[96].Name = "Dark"
  I[96]:SetAttribute("SimPath", "Boom2.A.Dark")
  soft(I[96], "Brightness", 3)
  soft(I[96], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[96], "Enabled", true)
  soft(I[96], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[96], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[96], "FlipbookBlendFrames", false)
  soft(I[96], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[96], "LightInfluence", 0)
  soft(I[96], "Rate", 0)
  soft(I[96], "Rotation", NumberRange.new(0, 360))
  soft(I[96], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.6, 0), NumberSequenceKeypoint.new(1, 10.0625, 0)}))
  soft(I[96], "Speed", NumberRange.new(0, 0))
  I[96].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[96], "ZOffset", 0.5)
  I[96].Rate = 0
  I[96].Parent = I[93]
  I[97] = Instance.new("ParticleEmitter"); I[97].Name = "Needles"
  I[97]:SetAttribute("SimPath", "Boom2.Needles")
  soft(I[97], "Brightness", 4.5)
  soft(I[97], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[97], "Drag", 3.689)
  soft(I[97], "Enabled", true)
  soft(I[97], "Lifetime", NumberRange.new(0.3, 0.675))
  soft(I[97], "LightEmission", 0.5)
  soft(I[97], "LightInfluence", 0)
  soft(I[97], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[97], "Rate", 0)
  soft(I[97], "Rotation", NumberRange.new(90, 90))
  soft(I[97], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[97], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.4375, 0.5175), NumberSequenceKeypoint.new(0.6, 0.9775, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[97], "Speed", NumberRange.new(35.6352, 71.2703))
  soft(I[97], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[97].Texture = tex(assets, "sim:spark_needle")
  soft(I[97], "ZOffset", 2)
  I[97].Rate = 0
  I[97].Parent = I[92]
  I[98] = Instance.new("ParticleEmitter"); I[98].Name = "Slivers"
  I[98]:SetAttribute("SimPath", "Boom2.Slivers")
  soft(I[98], "Acceleration", Vector3.new(0, -19.863, 0))
  soft(I[98], "Brightness", 6)
  soft(I[98], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[98], "Drag", 1.771)
  soft(I[98], "Enabled", true)
  soft(I[98], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[98], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[98], "FlipbookStartRandom", true)
  soft(I[98], "Lifetime", NumberRange.new(0.675, 1.35))
  soft(I[98], "LightInfluence", 0)
  soft(I[98], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[98], "Rate", 0)
  soft(I[98], "Rotation", NumberRange.new(90, 90))
  soft(I[98], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[98], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2875, 0), NumberSequenceKeypoint.new(0.12, 0.9775, 0.4025), NumberSequenceKeypoint.new(0.7, 0.805, 0.2875), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[98], "Speed", NumberRange.new(16.9691, 44.1197))
  I[98].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[98], "ZOffset", 2.5)
  I[98].Rate = 0
  I[98].Parent = I[92]
  I[99] = Instance.new("ParticleEmitter"); I[99].Name = "Mist"
  I[99]:SetAttribute("SimPath", "Boom2.Mist")
  soft(I[99], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[99], "Brightness", 4)
  soft(I[99], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[99], "Drag", 2.213)
  soft(I[99], "Enabled", true)
  soft(I[99], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[99], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[99], "FlipbookBlendFrames", false)
  soft(I[99], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[99], "LightInfluence", 0.1)
  soft(I[99], "Rate", 0)
  soft(I[99], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[99], "Rotation", NumberRange.new(0, 360))
  soft(I[99], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[99], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.035, 0), NumberSequenceKeypoint.new(1, 3.45, 0.805)}))
  soft(I[99], "Speed", NumberRange.new(5.0907, 13.5753))
  I[99].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[99], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[99], "ZOffset", -1)
  I[99].Rate = 0
  I[99].Parent = I[92]
  I[100] = Instance.new("Part"); I[100].Name = "Boom2Sky"
  I[100]:SetAttribute("SimPath", "Boom2Sky")
  soft(I[100], "CFrame", CFrame.new(0, 3.4, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[100], "Size", Vector3.new(1, 1, 1))
  soft(I[100], "Transparency", 1)
  I[100].Anchored = true; I[100].CanCollide = false; I[100].CanQuery = false; I[100].CanTouch = false; I[100].CastShadow = false
  I[100].Parent = folder
  I[101] = Instance.new("Attachment"); I[101].Name = "A"
  I[101]:SetAttribute("SimPath", "Boom2Sky.A")
  soft(I[101], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[101].Parent = I[100]
  I[102] = Instance.new("ParticleEmitter"); I[102].Name = "Up"
  I[102]:SetAttribute("SimPath", "Boom2Sky.A.Up")
  soft(I[102], "Acceleration", Vector3.new(0, -31.362, 0))
  soft(I[102], "Brightness", 6)
  soft(I[102], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[102], "Drag", 1.18)
  soft(I[102], "Enabled", true)
  soft(I[102], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[102], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[102], "FlipbookStartRandom", true)
  soft(I[102], "Lifetime", NumberRange.new(0.9, 1.725))
  soft(I[102], "LightInfluence", 0)
  soft(I[102], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[102], "Rate", 0)
  soft(I[102], "Rotation", NumberRange.new(90, 90))
  soft(I[102], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.23, 0), NumberSequenceKeypoint.new(0.15, 0.8625, 0.345), NumberSequenceKeypoint.new(0.7, 0.6325, 0.23), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[102], "Speed", NumberRange.new(28.8475, 59.3919))
  soft(I[102], "SpreadAngle", Vector2.new(42, 42))
  I[102].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[102], "ZOffset", 1)
  I[102].Rate = 0
  I[102].Parent = I[101]
  I[103] = Instance.new("ParticleEmitter"); I[103].Name = "Glitter"
  I[103]:SetAttribute("SimPath", "Boom2Sky.A.Glitter")
  soft(I[103], "Acceleration", Vector3.new(0, -13.59, 0))
  soft(I[103], "Brightness", 4)
  soft(I[103], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[103], "Drag", 1.18)
  soft(I[103], "Enabled", true)
  soft(I[103], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[103], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[103], "FlipbookStartRandom", true)
  soft(I[103], "Lifetime", NumberRange.new(1.05, 2.25))
  soft(I[103], "LightEmission", 1)
  soft(I[103], "LightInfluence", 0)
  soft(I[103], "Rate", 0)
  soft(I[103], "RotSpeed", NumberRange.new(-133.3333, 133.3333))
  soft(I[103], "Rotation", NumberRange.new(0, 360))
  soft(I[103], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.4025, 0.1438), NumberSequenceKeypoint.new(0.7, 0.23, 0.0862), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[103], "Speed", NumberRange.new(11.8784, 33.9382))
  soft(I[103], "SpreadAngle", Vector2.new(70, 70))
  I[103].Texture = tex(assets, "sim:impact_star4_2x2")
  I[103].Rate = 0
  I[103].Parent = I[101]
  I[104] = Instance.new("Part"); I[104].Name = "Wave"
  I[104]:SetAttribute("SimPath", "Wave")
  soft(I[104], "CFrame", CFrame.new(0, 0.45, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[104], "Size", Vector3.new(5.52, 0.1, 5.52))
  soft(I[104], "Transparency", 1)
  I[104].Anchored = true; I[104].CanCollide = false; I[104].CanQuery = false; I[104].CanTouch = false; I[104].CastShadow = false
  I[104].Parent = folder
  I[105] = Instance.new("Attachment"); I[105].Name = "A"
  I[105]:SetAttribute("SimPath", "Wave.A")
  soft(I[105], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[105].Parent = I[104]
  I[106] = Instance.new("ParticleEmitter"); I[106].Name = "Ring0"
  I[106]:SetAttribute("SimPath", "Wave.A.Ring0")
  soft(I[106], "Brightness", 5)
  soft(I[106], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[106], "Enabled", true)
  soft(I[106], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[106], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[106], "FlipbookBlendFrames", false)
  soft(I[106], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[106], "LightEmission", 0.2)
  soft(I[106], "LightInfluence", 0)
  soft(I[106], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[106], "Rate", 0)
  soft(I[106], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.6, 0), NumberSequenceKeypoint.new(1, 23, 0)}))
  soft(I[106], "Speed", NumberRange.new(0.0074, 0.0074))
  I[106].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[106], "ZOffset", 0.3)
  I[106].Rate = 0
  I[106].Parent = I[105]
  I[107] = Instance.new("ParticleEmitter"); I[107].Name = "Ring1"
  I[107]:SetAttribute("SimPath", "Wave.A.Ring1")
  soft(I[107], "Brightness", 5)
  soft(I[107], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[107], "Enabled", true)
  soft(I[107], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[107], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[107], "FlipbookBlendFrames", false)
  soft(I[107], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[107], "LightEmission", 0.2)
  soft(I[107], "LightInfluence", 0)
  soft(I[107], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[107], "Rate", 0)
  soft(I[107], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.6, 0), NumberSequenceKeypoint.new(1, 17.94, 0)}))
  soft(I[107], "Speed", NumberRange.new(0.0074, 0.0074))
  I[107].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[107], "ZOffset", 0.25)
  I[107].Rate = 0
  I[107].Parent = I[105]
  I[108] = Instance.new("ParticleEmitter"); I[108].Name = "Race"
  I[108]:SetAttribute("SimPath", "Wave.Race")
  soft(I[108], "Brightness", 4)
  soft(I[108], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[108], "Drag", 3.689)
  soft(I[108], "Enabled", true)
  soft(I[108], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[108], "LightEmission", 0.6)
  soft(I[108], "LightInfluence", 0)
  soft(I[108], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[108], "Rate", 0)
  soft(I[108], "Rotation", NumberRange.new(90, 90))
  soft(I[108], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[108], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[108], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.944, 1.104), NumberSequenceKeypoint.new(0.5, 2.208, 0.736), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[108], "Speed", NumberRange.new(40.7259, 89.597))
  soft(I[108], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[108].Texture = tex(assets, "sim:spark_needle")
  I[108].Rate = 0
  I[108].Parent = I[104]
  I[109] = Instance.new("Part"); I[109].Name = "WaveSnow"
  I[109]:SetAttribute("SimPath", "WaveSnow")
  soft(I[109], "CFrame", CFrame.new(0, 4.232, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[109], "Size", Vector3.new(9.2, 0.5, 9.2))
  soft(I[109], "Transparency", 1)
  I[109].Anchored = true; I[109].CanCollide = false; I[109].CanQuery = false; I[109].CanTouch = false; I[109].CastShadow = false
  I[109].Parent = folder
  I[110] = Instance.new("ParticleEmitter"); I[110].Name = "Puffs"
  I[110]:SetAttribute("SimPath", "WaveSnow.Puffs")
  soft(I[110], "Acceleration", Vector3.new(0, 1.568, 0))
  soft(I[110], "Brightness", 4.5)
  soft(I[110], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[110], "Drag", 2.213)
  soft(I[110], "Enabled", true)
  soft(I[110], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[110], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[110], "FlipbookBlendFrames", false)
  soft(I[110], "Lifetime", NumberRange.new(0.825, 1.5))
  soft(I[110], "LightInfluence", 0)
  soft(I[110], "Rate", 0)
  soft(I[110], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[110], "Rotation", NumberRange.new(0, 360))
  soft(I[110], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[110], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[110], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.92, 0.368), NumberSequenceKeypoint.new(0.3, 3.128, 0.92), NumberSequenceKeypoint.new(0.6, 2.576, 0.736), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[110], "Speed", NumberRange.new(24.4355, 43.441))
  I[110].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[110], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[110].Rate = 0
  I[110].Parent = I[109]
  I[111] = meshPart(assets, "sim:dome"); I[111].Name = "WaveDome"
  I[111]:SetAttribute("SimPath", "WaveDome")
  soft(I[111], "CFrame", CFrame.new(0, 0.1, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[111], "Size", Vector3.new(2, 1, 2))
  soft(I[111], "Color", Color3.new(1, 1, 1))
  soft(I[111], "Material", Enum.Material.SmoothPlastic)
  soft(I[111], "Transparency", 1)
  pcall(function() I[111].DoubleSided = true end)
  I[111].Anchored = true; I[111].CanCollide = false; I[111].CanQuery = false; I[111].CanTouch = false; I[111].CastShadow = false
  I[111].Parent = folder
  I[112] = Instance.new("SurfaceAppearance"); I[112].Name = "Look"
  I[112]:SetAttribute("SimPath", "WaveDome.Look")
  soft(I[112], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[112], "Color", Color3.new(0.16, 0.68, 1))
  I[112].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[112], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[112], "EmissiveStrength", 2.2)
  soft(I[112], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[112].Parent = I[111]
  I[113] = Instance.new("Part"); I[113].Name = "Wave2"
  I[113]:SetAttribute("SimPath", "Wave2")
  soft(I[113], "CFrame", CFrame.new(0, 0.45, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[113], "Size", Vector3.new(4.08, 0.1, 4.08))
  soft(I[113], "Transparency", 1)
  I[113].Anchored = true; I[113].CanCollide = false; I[113].CanQuery = false; I[113].CanTouch = false; I[113].CastShadow = false
  I[113].Parent = folder
  I[114] = Instance.new("Attachment"); I[114].Name = "A"
  I[114]:SetAttribute("SimPath", "Wave2.A")
  soft(I[114], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[114].Parent = I[113]
  I[115] = Instance.new("ParticleEmitter"); I[115].Name = "Ring0"
  I[115]:SetAttribute("SimPath", "Wave2.A.Ring0")
  soft(I[115], "Brightness", 5)
  soft(I[115], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[115], "Enabled", true)
  soft(I[115], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[115], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[115], "FlipbookBlendFrames", false)
  soft(I[115], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[115], "LightEmission", 0.2)
  soft(I[115], "LightInfluence", 0)
  soft(I[115], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[115], "Rate", 0)
  soft(I[115], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.4, 0), NumberSequenceKeypoint.new(1, 17, 0)}))
  soft(I[115], "Speed", NumberRange.new(0.0074, 0.0074))
  I[115].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[115], "ZOffset", 0.3)
  I[115].Rate = 0
  I[115].Parent = I[114]
  I[116] = Instance.new("ParticleEmitter"); I[116].Name = "Ring1"
  I[116]:SetAttribute("SimPath", "Wave2.A.Ring1")
  soft(I[116], "Brightness", 5)
  soft(I[116], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[116], "Enabled", true)
  soft(I[116], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[116], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[116], "FlipbookBlendFrames", false)
  soft(I[116], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[116], "LightEmission", 0.2)
  soft(I[116], "LightInfluence", 0)
  soft(I[116], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[116], "Rate", 0)
  soft(I[116], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.4, 0), NumberSequenceKeypoint.new(1, 13.26, 0)}))
  soft(I[116], "Speed", NumberRange.new(0.0074, 0.0074))
  I[116].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[116], "ZOffset", 0.25)
  I[116].Rate = 0
  I[116].Parent = I[114]
  I[117] = Instance.new("ParticleEmitter"); I[117].Name = "Race"
  I[117]:SetAttribute("SimPath", "Wave2.Race")
  soft(I[117], "Brightness", 4)
  soft(I[117], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[117], "Drag", 3.689)
  soft(I[117], "Enabled", true)
  soft(I[117], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[117], "LightEmission", 0.6)
  soft(I[117], "LightInfluence", 0)
  soft(I[117], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[117], "Rate", 0)
  soft(I[117], "Rotation", NumberRange.new(90, 90))
  soft(I[117], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[117], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[117], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.176, 0.816), NumberSequenceKeypoint.new(0.5, 1.632, 0.544), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[117], "Speed", NumberRange.new(30.1017, 66.2238))
  soft(I[117], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[117].Texture = tex(assets, "sim:spark_needle")
  I[117].Rate = 0
  I[117].Parent = I[113]
  I[118] = Instance.new("Part"); I[118].Name = "Wave2Snow"
  I[118]:SetAttribute("SimPath", "Wave2Snow")
  soft(I[118], "CFrame", CFrame.new(0, 3.128, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[118], "Size", Vector3.new(6.8, 0.5, 6.8))
  soft(I[118], "Transparency", 1)
  I[118].Anchored = true; I[118].CanCollide = false; I[118].CanQuery = false; I[118].CanTouch = false; I[118].CastShadow = false
  I[118].Parent = folder
  I[119] = Instance.new("ParticleEmitter"); I[119].Name = "Puffs"
  I[119]:SetAttribute("SimPath", "Wave2Snow.Puffs")
  soft(I[119], "Acceleration", Vector3.new(0, 1.568, 0))
  soft(I[119], "Brightness", 4.5)
  soft(I[119], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[119], "Drag", 2.213)
  soft(I[119], "Enabled", true)
  soft(I[119], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[119], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[119], "FlipbookBlendFrames", false)
  soft(I[119], "Lifetime", NumberRange.new(0.825, 1.5))
  soft(I[119], "LightInfluence", 0)
  soft(I[119], "Rate", 0)
  soft(I[119], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[119], "Rotation", NumberRange.new(0, 360))
  soft(I[119], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[119], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[119], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.68, 0.272), NumberSequenceKeypoint.new(0.3, 2.312, 0.68), NumberSequenceKeypoint.new(0.6, 1.904, 0.544), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[119], "Speed", NumberRange.new(18.061, 32.1085))
  I[119].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[119], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[119].Rate = 0
  I[119].Parent = I[118]
  I[120] = meshPart(assets, "sim:plane"); I[120].Name = "Frost0"
  I[120]:SetAttribute("SimPath", "Frost0")
  soft(I[120], "CFrame", CFrame.new(0, 0.22, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[120], "Size", Vector3.new(4.32, 0.05, 4.32))
  soft(I[120], "Color", Color3.new(1, 1, 1))
  soft(I[120], "Material", Enum.Material.SmoothPlastic)
  soft(I[120], "Transparency", 1)
  pcall(function() I[120].DoubleSided = true end)
  I[120].Anchored = true; I[120].CanCollide = false; I[120].CanQuery = false; I[120].CanTouch = false; I[120].CastShadow = false
  I[120].Parent = folder
  I[121] = Instance.new("SurfaceAppearance"); I[121].Name = "Look"
  I[121]:SetAttribute("SimPath", "Frost0.Look")
  soft(I[121], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[121], "Color", Color3.new(0.16, 0.68, 1))
  I[121].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[121], tex(assets, "sim:cc_frost__em"))
  soft(I[121], "EmissiveStrength", 1.6)
  soft(I[121], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[121].Parent = I[120]
  I[122] = meshPart(assets, "sim:plane"); I[122].Name = "Frost1"
  I[122]:SetAttribute("SimPath", "Frost1")
  soft(I[122], "CFrame", CFrame.new(0, 0.245, -0.8, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[122], "Size", Vector3.new(3.1968, 0.05, 3.1968))
  soft(I[122], "Color", Color3.new(1, 1, 1))
  soft(I[122], "Material", Enum.Material.SmoothPlastic)
  soft(I[122], "Transparency", 1)
  pcall(function() I[122].DoubleSided = true end)
  I[122].Anchored = true; I[122].CanCollide = false; I[122].CanQuery = false; I[122].CanTouch = false; I[122].CastShadow = false
  I[122].Parent = folder
  I[123] = Instance.new("SurfaceAppearance"); I[123].Name = "Look"
  I[123]:SetAttribute("SimPath", "Frost1.Look")
  soft(I[123], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[123], "Color", Color3.new(0.68, 0.93, 1))
  I[123].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[123], tex(assets, "sim:cc_frost__em"))
  soft(I[123], "EmissiveStrength", 2.1)
  soft(I[123], "EmissiveTint", Color3.new(0.68, 0.93, 1))
  I[123].Parent = I[122]
  I[124] = meshPart(assets, "sim:plane"); I[124].Name = "Frost2"
  I[124]:SetAttribute("SimPath", "Frost2")
  soft(I[124], "CFrame", CFrame.new(0, 0.27, -0.8, -0.6947, 0, 0.7193, 0, 1, 0, -0.7193, 0, -0.6947))
  soft(I[124], "Size", Vector3.new(2.0736, 0.05, 2.0736))
  soft(I[124], "Color", Color3.new(1, 1, 1))
  soft(I[124], "Material", Enum.Material.SmoothPlastic)
  soft(I[124], "Transparency", 1)
  pcall(function() I[124].DoubleSided = true end)
  I[124].Anchored = true; I[124].CanCollide = false; I[124].CanQuery = false; I[124].CanTouch = false; I[124].CastShadow = false
  I[124].Parent = folder
  I[125] = Instance.new("SurfaceAppearance"); I[125].Name = "Look"
  I[125]:SetAttribute("SimPath", "Frost2.Look")
  soft(I[125], "AlphaMode", Enum.AlphaMode.Transparency)
  I[125].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[125], tex(assets, "sim:cc_frost__em"))
  soft(I[125], "EmissiveStrength", 2.6)
  I[125].Parent = I[124]
  I[126] = meshPart(assets, "sim:plane"); I[126].Name = "Frost3"
  I[126]:SetAttribute("SimPath", "Frost3")
  soft(I[126], "CFrame", CFrame.new(0, 0.295, -0.8, -0.9336, 0, -0.3584, 0, 1, 0, 0.3584, 0, -0.9336))
  soft(I[126], "Size", Vector3.new(4.968, 0.05, 4.968))
  soft(I[126], "Color", Color3.new(1, 1, 1))
  soft(I[126], "Material", Enum.Material.SmoothPlastic)
  soft(I[126], "Transparency", 1)
  pcall(function() I[126].DoubleSided = true end)
  I[126].Anchored = true; I[126].CanCollide = false; I[126].CanQuery = false; I[126].CanTouch = false; I[126].CastShadow = false
  I[126].Parent = folder
  I[127] = Instance.new("SurfaceAppearance"); I[127].Name = "Look"
  I[127]:SetAttribute("SimPath", "Frost3.Look")
  soft(I[127], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[127], "Color", Color3.new(0.05, 0.3, 1))
  I[127].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[127], tex(assets, "sim:glow_falloff__em"))
  soft(I[127], "EmissiveStrength", 1.5)
  soft(I[127], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[127].Parent = I[126]
  I[128] = meshPart(assets, "sim:plane"); I[128].Name = "Sign0"
  I[128]:SetAttribute("SimPath", "Sign0")
  soft(I[128], "CFrame", CFrame.new(0, 0.3, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[128], "Size", Vector3.new(2.4, 0.05, 2.4))
  soft(I[128], "Color", Color3.new(1, 1, 1))
  soft(I[128], "Material", Enum.Material.SmoothPlastic)
  soft(I[128], "Transparency", 1)
  pcall(function() I[128].DoubleSided = true end)
  I[128].Anchored = true; I[128].CanCollide = false; I[128].CanQuery = false; I[128].CanTouch = false; I[128].CastShadow = false
  I[128].Parent = folder
  I[129] = Instance.new("SurfaceAppearance"); I[129].Name = "Look"
  I[129]:SetAttribute("SimPath", "Sign0.Look")
  soft(I[129], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[129], "Color", Color3.new(0.16, 0.68, 1))
  I[129].ColorMap = tex(assets, "sim:cc_sign")
  emissiveMask(I[129], tex(assets, "sim:cc_sign__em"))
  soft(I[129], "EmissiveStrength", 2)
  soft(I[129], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[129].Parent = I[128]
  I[130] = meshPart(assets, "sim:plane"); I[130].Name = "Sign1"
  I[130]:SetAttribute("SimPath", "Sign1")
  soft(I[130], "CFrame", CFrame.new(0, 0.33, -0.8, 0.866, 0, 0.5, 0, 1, 0, -0.5, 0, 0.866))
  soft(I[130], "Size", Vector3.new(1.44, 0.05, 1.44))
  soft(I[130], "Color", Color3.new(1, 1, 1))
  soft(I[130], "Material", Enum.Material.SmoothPlastic)
  soft(I[130], "Transparency", 1)
  pcall(function() I[130].DoubleSided = true end)
  I[130].Anchored = true; I[130].CanCollide = false; I[130].CanQuery = false; I[130].CanTouch = false; I[130].CastShadow = false
  I[130].Parent = folder
  I[131] = Instance.new("SurfaceAppearance"); I[131].Name = "Look"
  I[131]:SetAttribute("SimPath", "Sign1.Look")
  soft(I[131], "AlphaMode", Enum.AlphaMode.Transparency)
  I[131].ColorMap = tex(assets, "sim:cc_sign")
  emissiveMask(I[131], tex(assets, "sim:cc_sign__em"))
  soft(I[131], "EmissiveStrength", 2.4)
  I[131].Parent = I[130]
  I[132] = meshPart(assets, "sim:plane"); I[132].Name = "Sign2"
  I[132]:SetAttribute("SimPath", "Sign2")
  soft(I[132], "CFrame", CFrame.new(0, 0.36, -0.8, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5))
  soft(I[132], "Size", Vector3.new(2.88, 0.05, 2.88))
  soft(I[132], "Color", Color3.new(1, 1, 1))
  soft(I[132], "Material", Enum.Material.SmoothPlastic)
  soft(I[132], "Transparency", 1)
  pcall(function() I[132].DoubleSided = true end)
  I[132].Anchored = true; I[132].CanCollide = false; I[132].CanQuery = false; I[132].CanTouch = false; I[132].CastShadow = false
  I[132].Parent = folder
  I[133] = Instance.new("SurfaceAppearance"); I[133].Name = "Look"
  I[133]:SetAttribute("SimPath", "Sign2.Look")
  soft(I[133], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[133], "Color", Color3.new(0.05, 0.3, 1))
  I[133].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[133], tex(assets, "sim:glow_falloff__em"))
  soft(I[133], "EmissiveStrength", 1.6)
  soft(I[133], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[133].Parent = I[132]
  I[134] = meshPart(assets, "sim:crater_rim"); I[134].Name = "Crater"
  I[134]:SetAttribute("SimPath", "Crater")
  soft(I[134], "CFrame", CFrame.new(0.0433, 0, -0.7723, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387))
  soft(I[134], "Size", Vector3.new(6.3008, 0.05, 6.5458))
  soft(I[134], "Color", Color3.new(1, 1, 1))
  soft(I[134], "Material", Enum.Material.SmoothPlastic)
  soft(I[134], "Transparency", 1)
  pcall(function() I[134].DoubleSided = true end)
  I[134].Anchored = true; I[134].CanCollide = false; I[134].CanQuery = false; I[134].CanTouch = false; I[134].CastShadow = false
  I[134].Parent = folder
  I[135] = Instance.new("SurfaceAppearance"); I[135].Name = "Look"
  I[135]:SetAttribute("SimPath", "Crater.Look")
  soft(I[135], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[135], "Color", Color3.new(0.55, 0.78, 1))
  I[135].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[135], tex(assets, "sim:stone_cel__em"))
  soft(I[135], "EmissiveStrength", 0)
  I[135].Parent = I[134]
  I[136] = meshPart(assets, "sim:cc_wall_0"); I[136].Name = "Glacier0"
  I[136]:SetAttribute("SimPath", "Glacier0")
  soft(I[136], "CFrame", CFrame.new(-2.003, -3.936, -11.107, 0.9816, 0, 0.1908, 0, 1, 0, -0.1908, 0, 0.9816))
  soft(I[136], "Size", Vector3.new(7.2103, 5.9873, 1.2593))
  soft(I[136], "Color", Color3.new(1, 1, 1))
  soft(I[136], "Material", Enum.Material.SmoothPlastic)
  soft(I[136], "Transparency", 1)
  pcall(function() I[136].DoubleSided = true end)
  I[136].Anchored = true; I[136].CanCollide = false; I[136].CanQuery = false; I[136].CanTouch = false; I[136].CastShadow = false
  I[136].Parent = folder
  I[137] = Instance.new("SurfaceAppearance"); I[137].Name = "Look"
  I[137]:SetAttribute("SimPath", "Glacier0.Look")
  soft(I[137], "Color", Color3.new(0.86, 0.93, 1))
  I[137].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[137], tex(assets, "sim:cc_ice__em"))
  soft(I[137], "EmissiveStrength", 0.8)
  soft(I[137], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[137].Parent = I[136]
  I[138] = meshPart(assets, "sim:cc_wall_1"); I[138].Name = "Glacier1"
  I[138]:SetAttribute("SimPath", "Glacier1")
  soft(I[138], "CFrame", CFrame.new(-8.16, -4.797, -7.408, 0.6293, 0, 0.7771, 0, 1, 0, -0.7771, 0, 0.6293))
  soft(I[138], "Size", Vector3.new(7.4831, 7.4729, 0.995))
  soft(I[138], "Color", Color3.new(1, 1, 1))
  soft(I[138], "Material", Enum.Material.SmoothPlastic)
  soft(I[138], "Transparency", 1)
  pcall(function() I[138].DoubleSided = true end)
  I[138].Anchored = true; I[138].CanCollide = false; I[138].CanQuery = false; I[138].CanTouch = false; I[138].CastShadow = false
  I[138].Parent = folder
  I[139] = Instance.new("SurfaceAppearance"); I[139].Name = "Look"
  I[139]:SetAttribute("SimPath", "Glacier1.Look")
  soft(I[139], "Color", Color3.new(0.86, 0.93, 1))
  I[139].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[139], tex(assets, "sim:cc_ice__em"))
  soft(I[139], "EmissiveStrength", 0.8)
  soft(I[139], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[139].Parent = I[138]
  I[140] = meshPart(assets, "sim:cc_wall_0"); I[140].Name = "Glacier2"
  I[140]:SetAttribute("SimPath", "Glacier2")
  soft(I[140], "CFrame", CFrame.new(-10.498, -5.658, -0.617, -0.0175, 0, 0.9998, 0, 1, 0, -0.9998, 0, -0.0175))
  soft(I[140], "Size", Vector3.new(7.2103, 8.6068, 1.2593))
  soft(I[140], "Color", Color3.new(1, 1, 1))
  soft(I[140], "Material", Enum.Material.SmoothPlastic)
  soft(I[140], "Transparency", 1)
  pcall(function() I[140].DoubleSided = true end)
  I[140].Anchored = true; I[140].CanCollide = false; I[140].CanQuery = false; I[140].CanTouch = false; I[140].CastShadow = false
  I[140].Parent = folder
  I[141] = Instance.new("SurfaceAppearance"); I[141].Name = "Look"
  I[141]:SetAttribute("SimPath", "Glacier2.Look")
  soft(I[141], "Color", Color3.new(0.86, 0.93, 1))
  I[141].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[141], tex(assets, "sim:cc_ice__em"))
  soft(I[141], "EmissiveStrength", 0.8)
  soft(I[141], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[141].Parent = I[140]
  I[142] = meshPart(assets, "sim:cc_wall_1"); I[142].Name = "Glacier3"
  I[142]:SetAttribute("SimPath", "Glacier3")
  soft(I[142], "CFrame", CFrame.new(-7.924, -4.3665, 6.089, -0.6561, 0, 0.7547, 0, 1, 0, -0.7547, 0, -0.6561))
  soft(I[142], "Size", Vector3.new(7.4831, 6.8023, 0.995))
  soft(I[142], "Color", Color3.new(1, 1, 1))
  soft(I[142], "Material", Enum.Material.SmoothPlastic)
  soft(I[142], "Transparency", 1)
  pcall(function() I[142].DoubleSided = true end)
  I[142].Anchored = true; I[142].CanCollide = false; I[142].CanQuery = false; I[142].CanTouch = false; I[142].CastShadow = false
  I[142].Parent = folder
  I[143] = Instance.new("SurfaceAppearance"); I[143].Name = "Look"
  I[143]:SetAttribute("SimPath", "Glacier3.Look")
  soft(I[143], "Color", Color3.new(0.86, 0.93, 1))
  I[143].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[143], tex(assets, "sim:cc_ice__em"))
  soft(I[143], "EmissiveStrength", 0.8)
  soft(I[143], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[143].Parent = I[142]
  I[144] = meshPart(assets, "sim:cc_wall_0"); I[144].Name = "Glacier6"
  I[144]:SetAttribute("SimPath", "Glacier6")
  soft(I[144], "CFrame", CFrame.new(9.928, -4.797, 2.618, -0.3256, 0, -0.9455, 0, 1, 0, 0.9455, 0, -0.3256))
  soft(I[144], "Size", Vector3.new(7.2103, 7.297, 1.2593))
  soft(I[144], "Color", Color3.new(1, 1, 1))
  soft(I[144], "Material", Enum.Material.SmoothPlastic)
  soft(I[144], "Transparency", 1)
  pcall(function() I[144].DoubleSided = true end)
  I[144].Anchored = true; I[144].CanCollide = false; I[144].CanQuery = false; I[144].CanTouch = false; I[144].CastShadow = false
  I[144].Parent = folder
  I[145] = Instance.new("SurfaceAppearance"); I[145].Name = "Look"
  I[145]:SetAttribute("SimPath", "Glacier6.Look")
  soft(I[145], "Color", Color3.new(0.86, 0.93, 1))
  I[145].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[145], tex(assets, "sim:cc_ice__em"))
  soft(I[145], "EmissiveStrength", 0.8)
  soft(I[145], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[145].Parent = I[144]
  I[146] = meshPart(assets, "sim:cc_wall_1"); I[146].Name = "Glacier7"
  I[146]:SetAttribute("SimPath", "Glacier7")
  soft(I[146], "CFrame", CFrame.new(9.803, -5.658, -4.563, 0.3584, 0, -0.9336, 0, 1, 0, 0.9336, 0, 0.3584))
  soft(I[146], "Size", Vector3.new(7.4831, 8.8142, 0.995))
  soft(I[146], "Color", Color3.new(1, 1, 1))
  soft(I[146], "Material", Enum.Material.SmoothPlastic)
  soft(I[146], "Transparency", 1)
  pcall(function() I[146].DoubleSided = true end)
  I[146].Anchored = true; I[146].CanCollide = false; I[146].CanQuery = false; I[146].CanTouch = false; I[146].CastShadow = false
  I[146].Parent = folder
  I[147] = Instance.new("SurfaceAppearance"); I[147].Name = "Look"
  I[147]:SetAttribute("SimPath", "Glacier7.Look")
  soft(I[147], "Color", Color3.new(0.86, 0.93, 1))
  I[147].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[147], tex(assets, "sim:cc_ice__em"))
  soft(I[147], "EmissiveStrength", 0.8)
  soft(I[147], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[147].Parent = I[146]
  I[148] = meshPart(assets, "sim:cc_wall_0"); I[148].Name = "Glacier8"
  I[148]:SetAttribute("SimPath", "Glacier8")
  soft(I[148], "CFrame", CFrame.new(5.091, -4.3665, -9.984, 0.8746, 0, -0.4848, 0, 1, 0, 0.4848, 0, 0.8746))
  soft(I[148], "Size", Vector3.new(7.2103, 6.6422, 1.2593))
  soft(I[148], "Color", Color3.new(1, 1, 1))
  soft(I[148], "Material", Enum.Material.SmoothPlastic)
  soft(I[148], "Transparency", 1)
  pcall(function() I[148].DoubleSided = true end)
  I[148].Anchored = true; I[148].CanCollide = false; I[148].CanQuery = false; I[148].CanTouch = false; I[148].CastShadow = false
  I[148].Parent = folder
  I[149] = Instance.new("SurfaceAppearance"); I[149].Name = "Look"
  I[149]:SetAttribute("SimPath", "Glacier8.Look")
  soft(I[149], "Color", Color3.new(0.86, 0.93, 1))
  I[149].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[149], tex(assets, "sim:cc_ice__em"))
  soft(I[149], "EmissiveStrength", 0.8)
  soft(I[149], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[149].Parent = I[148]
  I[150] = meshPart(assets, "sim:cc_spike_0"); I[150].Name = "Inner0"
  I[150]:SetAttribute("SimPath", "Inner0")
  soft(I[150], "CFrame", CFrame.new(-0.2099, -2.201, -5.4615, -0.3542, -0.0252, -0.9348, 0.5421, 0.809, -0.2272, 0.762, -0.5873, -0.2729))
  soft(I[150], "Size", Vector3.new(1.938, 4.685, 2.104))
  soft(I[150], "Color", Color3.new(1, 1, 1))
  soft(I[150], "Material", Enum.Material.SmoothPlastic)
  soft(I[150], "Transparency", 1)
  pcall(function() I[150].DoubleSided = true end)
  I[150].Anchored = true; I[150].CanCollide = false; I[150].CanQuery = false; I[150].CanTouch = false; I[150].CastShadow = false
  I[150].Parent = folder
  I[151] = Instance.new("SurfaceAppearance"); I[151].Name = "Look"
  I[151]:SetAttribute("SimPath", "Inner0.Look")
  soft(I[151], "Color", Color3.new(0.86, 0.93, 1))
  I[151].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[151], tex(assets, "sim:cc_ice__em"))
  soft(I[151], "EmissiveStrength", 0.22)
  soft(I[151], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[151].Parent = I[150]
  I[152] = meshPart(assets, "sim:cc_spike_0"); I[152].Name = "Inner0Glow"
  I[152]:SetAttribute("SimPath", "Inner0Glow")
  soft(I[152], "CFrame", CFrame.new(-0.2099, -2.201, -5.4615, -0.3542, -0.0252, -0.9348, 0.5421, 0.809, -0.2272, 0.762, -0.5873, -0.2729))
  soft(I[152], "Size", Vector3.new(2.0349, 4.9193, 2.2092))
  soft(I[152], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[152], "Material", Enum.Material.Neon)
  soft(I[152], "Transparency", 1)
  pcall(function() I[152].DoubleSided = true end)
  I[152].Anchored = true; I[152].CanCollide = false; I[152].CanQuery = false; I[152].CanTouch = false; I[152].CastShadow = false
  I[152].Parent = folder
  I[153] = meshPart(assets, "sim:cc_spike_1"); I[153].Name = "Inner1"
  I[153]:SetAttribute("SimPath", "Inner1")
  soft(I[153], "CFrame", CFrame.new(-4.6107, -1.0635, -5.796, 0.4707, -0.5116, 0.7188, -0.3455, 0.6428, 0.6837, -0.8119, -0.5701, 0.1258))
  soft(I[153], "Size", Vector3.new(0.898, 2.873, 0.921))
  soft(I[153], "Color", Color3.new(1, 1, 1))
  soft(I[153], "Material", Enum.Material.SmoothPlastic)
  soft(I[153], "Transparency", 1)
  pcall(function() I[153].DoubleSided = true end)
  I[153].Anchored = true; I[153].CanCollide = false; I[153].CanQuery = false; I[153].CanTouch = false; I[153].CastShadow = false
  I[153].Parent = folder
  I[154] = Instance.new("SurfaceAppearance"); I[154].Name = "Look"
  I[154]:SetAttribute("SimPath", "Inner1.Look")
  soft(I[154], "Color", Color3.new(0.86, 0.93, 1))
  I[154].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[154], tex(assets, "sim:cc_ice__em"))
  soft(I[154], "EmissiveStrength", 0.22)
  soft(I[154], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[154].Parent = I[153]
  I[155] = meshPart(assets, "sim:cc_spike_2"); I[155].Name = "Inner2"
  I[155]:SetAttribute("SimPath", "Inner2")
  soft(I[155], "CFrame", CFrame.new(-4.4513, -2.2893, -1.8952, -0.1802, -0.5723, -0.8, 0.0357, 0.809, -0.5867, 0.983, -0.1342, -0.1254))
  soft(I[155], "Size", Vector3.new(1.601, 4.887, 2.068))
  soft(I[155], "Color", Color3.new(1, 1, 1))
  soft(I[155], "Material", Enum.Material.SmoothPlastic)
  soft(I[155], "Transparency", 1)
  pcall(function() I[155].DoubleSided = true end)
  I[155].Anchored = true; I[155].CanCollide = false; I[155].CanQuery = false; I[155].CanTouch = false; I[155].CastShadow = false
  I[155].Parent = folder
  I[156] = Instance.new("SurfaceAppearance"); I[156].Name = "Look"
  I[156]:SetAttribute("SimPath", "Inner2.Look")
  soft(I[156], "Color", Color3.new(0.86, 0.93, 1))
  I[156].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[156], tex(assets, "sim:cc_ice__em"))
  soft(I[156], "EmissiveStrength", 0.22)
  soft(I[156], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[156].Parent = I[155]
  I[157] = meshPart(assets, "sim:cc_spike_2"); I[157].Name = "Inner2Glow"
  I[157]:SetAttribute("SimPath", "Inner2Glow")
  soft(I[157], "CFrame", CFrame.new(-4.4513, -2.2893, -1.8952, -0.1802, -0.5723, -0.8, 0.0357, 0.809, -0.5867, 0.983, -0.1342, -0.1254))
  soft(I[157], "Size", Vector3.new(1.6811, 5.1313, 2.1714))
  soft(I[157], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[157], "Material", Enum.Material.Neon)
  soft(I[157], "Transparency", 1)
  pcall(function() I[157].DoubleSided = true end)
  I[157].Anchored = true; I[157].CanCollide = false; I[157].CanQuery = false; I[157].CanTouch = false; I[157].CastShadow = false
  I[157].Parent = folder
  I[158] = meshPart(assets, "sim:cc_spike_0"); I[158].Name = "Inner3"
  I[158]:SetAttribute("SimPath", "Inner3")
  soft(I[158], "CFrame", CFrame.new(-6.8967, -0.9485, 0.2375, 0.5864, -0.7575, -0.2869, 0.593, 0.6428, -0.485, 0.5518, 0.1143, 0.8261))
  soft(I[158], "Size", Vector3.new(1.042, 2.518, 1.131))
  soft(I[158], "Color", Color3.new(1, 1, 1))
  soft(I[158], "Material", Enum.Material.SmoothPlastic)
  soft(I[158], "Transparency", 1)
  pcall(function() I[158].DoubleSided = true end)
  I[158].Anchored = true; I[158].CanCollide = false; I[158].CanQuery = false; I[158].CanTouch = false; I[158].CastShadow = false
  I[158].Parent = folder
  I[159] = Instance.new("SurfaceAppearance"); I[159].Name = "Look"
  I[159]:SetAttribute("SimPath", "Inner3.Look")
  soft(I[159], "Color", Color3.new(0.86, 0.93, 1))
  I[159].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[159], tex(assets, "sim:cc_ice__em"))
  soft(I[159], "EmissiveStrength", 0.22)
  soft(I[159], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[159].Parent = I[158]
  I[160] = meshPart(assets, "sim:cc_spike_1"); I[160].Name = "Inner4"
  I[160]:SetAttribute("SimPath", "Inner4")
  soft(I[160], "CFrame", CFrame.new(-2.2303, -2.0872, 3.2442, 0.9311, -0.2681, -0.2474, 0.0781, 0.809, -0.5826, 0.3563, 0.5231, 0.7742))
  soft(I[160], "Size", Vector3.new(1.425, 4.559, 1.461))
  soft(I[160], "Color", Color3.new(1, 1, 1))
  soft(I[160], "Material", Enum.Material.SmoothPlastic)
  soft(I[160], "Transparency", 1)
  pcall(function() I[160].DoubleSided = true end)
  I[160].Anchored = true; I[160].CanCollide = false; I[160].CanQuery = false; I[160].CanTouch = false; I[160].CastShadow = false
  I[160].Parent = folder
  I[161] = Instance.new("SurfaceAppearance"); I[161].Name = "Look"
  I[161]:SetAttribute("SimPath", "Inner4.Look")
  soft(I[161], "Color", Color3.new(0.86, 0.93, 1))
  I[161].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[161], tex(assets, "sim:cc_ice__em"))
  soft(I[161], "EmissiveStrength", 0.22)
  soft(I[161], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[161].Parent = I[160]
  I[162] = meshPart(assets, "sim:cc_spike_1"); I[162].Name = "Inner4Glow"
  I[162]:SetAttribute("SimPath", "Inner4Glow")
  soft(I[162], "CFrame", CFrame.new(-2.2303, -2.0872, 3.2442, 0.9311, -0.2681, -0.2474, 0.0781, 0.809, -0.5826, 0.3563, 0.5231, 0.7742))
  soft(I[162], "Size", Vector3.new(1.4963, 4.787, 1.5341))
  soft(I[162], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[162], "Material", Enum.Material.Neon)
  soft(I[162], "Transparency", 1)
  pcall(function() I[162].DoubleSided = true end)
  I[162].Anchored = true; I[162].CanCollide = false; I[162].CanQuery = false; I[162].CanTouch = false; I[162].CastShadow = false
  I[162].Parent = folder
  I[163] = meshPart(assets, "sim:cc_spike_2"); I[163].Name = "Inner5"
  I[163]:SetAttribute("SimPath", "Inner5")
  soft(I[163], "CFrame", CFrame.new(0.9867, -0.8043, 6.1876, -0.55, 0.1068, -0.8283, -0.5974, 0.6428, 0.4796, 0.5837, 0.7586, -0.2897))
  soft(I[163], "Size", Vector3.new(0.734, 2.242, 0.949))
  soft(I[163], "Color", Color3.new(1, 1, 1))
  soft(I[163], "Material", Enum.Material.SmoothPlastic)
  soft(I[163], "Transparency", 1)
  pcall(function() I[163].DoubleSided = true end)
  I[163].Anchored = true; I[163].CanCollide = false; I[163].CanQuery = false; I[163].CanTouch = false; I[163].CastShadow = false
  I[163].Parent = folder
  I[164] = Instance.new("SurfaceAppearance"); I[164].Name = "Look"
  I[164]:SetAttribute("SimPath", "Inner5.Look")
  soft(I[164], "Color", Color3.new(0.86, 0.93, 1))
  I[164].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[164], tex(assets, "sim:cc_ice__em"))
  soft(I[164], "EmissiveStrength", 0.22)
  soft(I[164], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[164].Parent = I[163]
  I[165] = meshPart(assets, "sim:cc_spike_0"); I[165].Name = "Inner6"
  I[165]:SetAttribute("SimPath", "Inner6")
  soft(I[165], "CFrame", CFrame.new(2.7671, -1.8667, 3.1052, 0.046, 0.3403, -0.9392, -0.5234, 0.809, 0.2676, 0.8509, 0.4792, 0.2153))
  soft(I[165], "Size", Vector3.new(1.692, 4.089, 1.836))
  soft(I[165], "Color", Color3.new(1, 1, 1))
  soft(I[165], "Material", Enum.Material.SmoothPlastic)
  soft(I[165], "Transparency", 1)
  pcall(function() I[165].DoubleSided = true end)
  I[165].Anchored = true; I[165].CanCollide = false; I[165].CanQuery = false; I[165].CanTouch = false; I[165].CastShadow = false
  I[165].Parent = folder
  I[166] = Instance.new("SurfaceAppearance"); I[166].Name = "Look"
  I[166]:SetAttribute("SimPath", "Inner6.Look")
  soft(I[166], "Color", Color3.new(0.86, 0.93, 1))
  I[166].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[166], tex(assets, "sim:cc_ice__em"))
  soft(I[166], "EmissiveStrength", 0.22)
  soft(I[166], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[166].Parent = I[165]
  I[167] = meshPart(assets, "sim:cc_spike_0"); I[167].Name = "Inner6Glow"
  I[167]:SetAttribute("SimPath", "Inner6Glow")
  soft(I[167], "CFrame", CFrame.new(2.7671, -1.8667, 3.1052, 0.046, 0.3403, -0.9392, -0.5234, 0.809, 0.2676, 0.8509, 0.4792, 0.2153))
  soft(I[167], "Size", Vector3.new(1.7766, 4.2935, 1.9278))
  soft(I[167], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[167], "Material", Enum.Material.Neon)
  soft(I[167], "Transparency", 1)
  pcall(function() I[167].DoubleSided = true end)
  I[167].Anchored = true; I[167].CanCollide = false; I[167].CanQuery = false; I[167].CanTouch = false; I[167].CastShadow = false
  I[167].Parent = folder
  I[168] = meshPart(assets, "sim:cc_spike_1"); I[168].Name = "Inner7"
  I[168]:SetAttribute("SimPath", "Inner7")
  soft(I[168], "CFrame", CFrame.new(6.6497, -1.0171, 1.286, -0.6347, 0.7321, 0.2474, 0.7639, 0.6428, 0.0576, -0.1169, 0.2256, -0.9672))
  soft(I[168], "Size", Vector3.new(0.811, 2.592, 0.831))
  soft(I[168], "Color", Color3.new(1, 1, 1))
  soft(I[168], "Material", Enum.Material.SmoothPlastic)
  soft(I[168], "Transparency", 1)
  pcall(function() I[168].DoubleSided = true end)
  I[168].Anchored = true; I[168].CanCollide = false; I[168].CanQuery = false; I[168].CanTouch = false; I[168].CastShadow = false
  I[168].Parent = folder
  I[169] = Instance.new("SurfaceAppearance"); I[169].Name = "Look"
  I[169]:SetAttribute("SimPath", "Inner7.Look")
  soft(I[169], "Color", Color3.new(0.86, 0.93, 1))
  I[169].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[169], tex(assets, "sim:cc_ice__em"))
  soft(I[169], "EmissiveStrength", 0.22)
  soft(I[169], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[169].Parent = I[168]
  I[170] = meshPart(assets, "sim:cc_spike_2"); I[170].Name = "Inner8"
  I[170]:SetAttribute("SimPath", "Inner8")
  soft(I[170], "CFrame", CFrame.new(4.7514, -1.8458, -1.4723, 0.8113, 0.5817, -0.0581, -0.5696, 0.809, 0.1449, 0.1312, -0.0845, 0.9877))
  soft(I[170], "Size", Vector3.new(1.324, 4.041, 1.71))
  soft(I[170], "Color", Color3.new(1, 1, 1))
  soft(I[170], "Material", Enum.Material.SmoothPlastic)
  soft(I[170], "Transparency", 1)
  pcall(function() I[170].DoubleSided = true end)
  I[170].Anchored = true; I[170].CanCollide = false; I[170].CanQuery = false; I[170].CanTouch = false; I[170].CastShadow = false
  I[170].Parent = folder
  I[171] = Instance.new("SurfaceAppearance"); I[171].Name = "Look"
  I[171]:SetAttribute("SimPath", "Inner8.Look")
  soft(I[171], "Color", Color3.new(0.86, 0.93, 1))
  I[171].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[171], tex(assets, "sim:cc_ice__em"))
  soft(I[171], "EmissiveStrength", 0.22)
  soft(I[171], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[171].Parent = I[170]
  I[172] = meshPart(assets, "sim:cc_spike_2"); I[172].Name = "Inner8Glow"
  I[172]:SetAttribute("SimPath", "Inner8Glow")
  soft(I[172], "CFrame", CFrame.new(4.7514, -1.8458, -1.4723, 0.8113, 0.5817, -0.0581, -0.5696, 0.809, 0.1449, 0.1312, -0.0845, 0.9877))
  soft(I[172], "Size", Vector3.new(1.3902, 4.2431, 1.7955))
  soft(I[172], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[172], "Material", Enum.Material.Neon)
  soft(I[172], "Transparency", 1)
  pcall(function() I[172].DoubleSided = true end)
  I[172].Anchored = true; I[172].CanCollide = false; I[172].CanQuery = false; I[172].CanTouch = false; I[172].CastShadow = false
  I[172].Parent = folder
  I[173] = meshPart(assets, "sim:cc_spike_0"); I[173].Name = "Inner9"
  I[173]:SetAttribute("SimPath", "Inner9")
  soft(I[173], "CFrame", CFrame.new(4.4291, -1.0434, -5.9556, -0.081, 0.4966, 0.8642, -0.6347, 0.6428, -0.4289, -0.7685, -0.5833, 0.2631))
  soft(I[173], "Size", Vector3.new(1.184, 2.861, 1.285))
  soft(I[173], "Color", Color3.new(1, 1, 1))
  soft(I[173], "Material", Enum.Material.SmoothPlastic)
  soft(I[173], "Transparency", 1)
  pcall(function() I[173].DoubleSided = true end)
  I[173].Anchored = true; I[173].CanCollide = false; I[173].CanQuery = false; I[173].CanTouch = false; I[173].CastShadow = false
  I[173].Parent = folder
  I[174] = Instance.new("SurfaceAppearance"); I[174].Name = "Look"
  I[174]:SetAttribute("SimPath", "Inner9.Look")
  soft(I[174], "Color", Color3.new(0.86, 0.93, 1))
  I[174].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[174], tex(assets, "sim:cc_ice__em"))
  soft(I[174], "EmissiveStrength", 0.22)
  soft(I[174], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[174].Parent = I[173]
  I[175] = Instance.new("Part"); I[175].Name = "Twist0"
  I[175]:SetAttribute("SimPath", "Twist0")
  soft(I[175], "CFrame", CFrame.new(5.638, 0.5, 1.252, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[175], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[175], "Transparency", 1)
  I[175].Anchored = true; I[175].CanCollide = false; I[175].CanQuery = false; I[175].CanTouch = false; I[175].CastShadow = false
  I[175].Parent = folder
  I[176] = Instance.new("Attachment"); I[176].Name = "T0"
  I[176]:SetAttribute("SimPath", "Twist0.T0")
  soft(I[176], "CFrame", CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[176].Parent = I[175]
  I[177] = Instance.new("Attachment"); I[177].Name = "T1"
  I[177]:SetAttribute("SimPath", "Twist0.T1")
  soft(I[177], "CFrame", CFrame.new(0, -0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[177].Parent = I[175]
  I[178] = Instance.new("Trail"); I[178].Name = "Trail"
  I[178]:SetAttribute("SimPath", "Twist0.Trail")
  soft(I[178], "Brightness", 4)
  soft(I[178], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[178], "Enabled", true)
  soft(I[178], "FaceCamera", true)
  soft(I[178], "Lifetime", 0.465)
  soft(I[178], "LightEmission", 0.3)
  soft(I[178], "LightInfluence", 0)
  soft(I[178], "MinLength", 0.05)
  I[178].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[178], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[178], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[178].Parent = I[175]
  I[179] = Instance.new("Part"); I[179].Name = "Twist1"
  I[179]:SetAttribute("SimPath", "Twist1")
  soft(I[179], "CFrame", CFrame.new(-2.052, 0.5, 4.838, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[179], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[179], "Transparency", 1)
  I[179].Anchored = true; I[179].CanCollide = false; I[179].CanQuery = false; I[179].CanTouch = false; I[179].CastShadow = false
  I[179].Parent = folder
  I[180] = Instance.new("Attachment"); I[180].Name = "T0"
  I[180]:SetAttribute("SimPath", "Twist1.T0")
  soft(I[180], "CFrame", CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[180].Parent = I[179]
  I[181] = Instance.new("Attachment"); I[181].Name = "T1"
  I[181]:SetAttribute("SimPath", "Twist1.T1")
  soft(I[181], "CFrame", CFrame.new(0, -0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[181].Parent = I[179]
  I[182] = Instance.new("Trail"); I[182].Name = "Trail"
  I[182]:SetAttribute("SimPath", "Twist1.Trail")
  soft(I[182], "Brightness", 4)
  soft(I[182], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[182], "Enabled", true)
  soft(I[182], "FaceCamera", true)
  soft(I[182], "Lifetime", 0.465)
  soft(I[182], "LightEmission", 0.3)
  soft(I[182], "LightInfluence", 0)
  soft(I[182], "MinLength", 0.05)
  I[182].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[182], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[182], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[182].Parent = I[179]
  I[183] = Instance.new("Part"); I[183].Name = "Twist2"
  I[183]:SetAttribute("SimPath", "Twist2")
  soft(I[183], "CFrame", CFrame.new(-5.638, 0.5, -2.852, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[183], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[183], "Transparency", 1)
  I[183].Anchored = true; I[183].CanCollide = false; I[183].CanQuery = false; I[183].CanTouch = false; I[183].CastShadow = false
  I[183].Parent = folder
  I[184] = Instance.new("Attachment"); I[184].Name = "T0"
  I[184]:SetAttribute("SimPath", "Twist2.T0")
  soft(I[184], "CFrame", CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[184].Parent = I[183]
  I[185] = Instance.new("Attachment"); I[185].Name = "T1"
  I[185]:SetAttribute("SimPath", "Twist2.T1")
  soft(I[185], "CFrame", CFrame.new(0, -0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[185].Parent = I[183]
  I[186] = Instance.new("Trail"); I[186].Name = "Trail"
  I[186]:SetAttribute("SimPath", "Twist2.Trail")
  soft(I[186], "Brightness", 4)
  soft(I[186], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[186], "Enabled", true)
  soft(I[186], "FaceCamera", true)
  soft(I[186], "Lifetime", 0.465)
  soft(I[186], "LightEmission", 0.3)
  soft(I[186], "LightInfluence", 0)
  soft(I[186], "MinLength", 0.05)
  I[186].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[186], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[186], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[186].Parent = I[183]
  I[187] = Instance.new("Part"); I[187].Name = "Twist3"
  I[187]:SetAttribute("SimPath", "Twist3")
  soft(I[187], "CFrame", CFrame.new(2.052, 0.5, -6.438, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[187], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[187], "Transparency", 1)
  I[187].Anchored = true; I[187].CanCollide = false; I[187].CanQuery = false; I[187].CanTouch = false; I[187].CastShadow = false
  I[187].Parent = folder
  I[188] = Instance.new("Attachment"); I[188].Name = "T0"
  I[188]:SetAttribute("SimPath", "Twist3.T0")
  soft(I[188], "CFrame", CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[188].Parent = I[187]
  I[189] = Instance.new("Attachment"); I[189].Name = "T1"
  I[189]:SetAttribute("SimPath", "Twist3.T1")
  soft(I[189], "CFrame", CFrame.new(0, -0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[189].Parent = I[187]
  I[190] = Instance.new("Trail"); I[190].Name = "Trail"
  I[190]:SetAttribute("SimPath", "Twist3.Trail")
  soft(I[190], "Brightness", 4)
  soft(I[190], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[190], "Enabled", true)
  soft(I[190], "FaceCamera", true)
  soft(I[190], "Lifetime", 0.465)
  soft(I[190], "LightEmission", 0.3)
  soft(I[190], "LightInfluence", 0)
  soft(I[190], "MinLength", 0.05)
  I[190].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[190], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[190], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[190].Parent = I[187]
  I[191] = meshPart(assets, "sim:cc_chunk_0"); I[191].Name = "Bit0"
  I[191]:SetAttribute("SimPath", "Bit0")
  soft(I[191], "CFrame", CFrame.new(-0.152, 1.5831, -0.3601, -0.9998, 0, -0.0175, -0.0007, 0.9992, 0.0404, 0.0175, 0.0404, -0.999))
  soft(I[191], "Size", Vector3.new(0.82, 1.3194, 0.7433))
  soft(I[191], "Color", Color3.new(1, 1, 1))
  soft(I[191], "Material", Enum.Material.SmoothPlastic)
  soft(I[191], "Transparency", 1)
  pcall(function() I[191].DoubleSided = true end)
  I[191].Anchored = true; I[191].CanCollide = false; I[191].CanQuery = false; I[191].CanTouch = false; I[191].CastShadow = false
  I[191].Parent = folder
  I[192] = Instance.new("SurfaceAppearance"); I[192].Name = "Look"
  I[192]:SetAttribute("SimPath", "Bit0.Look")
  soft(I[192], "Color", Color3.new(1.0746, 0.8702, 0.9886))
  I[192].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[192], tex(assets, "sim:cc_ice__em"))
  soft(I[192], "EmissiveStrength", 1.1)
  soft(I[192], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[192].Parent = I[191]
  I[193] = meshPart(assets, "sim:cc_chunk_1"); I[193].Name = "Bit1"
  I[193]:SetAttribute("SimPath", "Bit1")
  soft(I[193], "CFrame", CFrame.new(0.0075, 2.0543, -0.6915, -0.7445, 0, 0.6676, -0.6599, 0.1515, -0.7359, -0.1012, -0.9885, -0.1128))
  soft(I[193], "Size", Vector3.new(0.5992, 0.9314, 0.4609))
  soft(I[193], "Color", Color3.new(1, 1, 1))
  soft(I[193], "Material", Enum.Material.SmoothPlastic)
  soft(I[193], "Transparency", 1)
  pcall(function() I[193].DoubleSided = true end)
  I[193].Anchored = true; I[193].CanCollide = false; I[193].CanQuery = false; I[193].CanTouch = false; I[193].CastShadow = false
  I[193].Parent = folder
  I[194] = Instance.new("SurfaceAppearance"); I[194].Name = "Look"
  I[194]:SetAttribute("SimPath", "Bit1.Look")
  soft(I[194], "Color", Color3.new(1.0365, 0.8754, 0.9228))
  I[194].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[194], tex(assets, "sim:cc_ice__em"))
  soft(I[194], "EmissiveStrength", 1.1)
  soft(I[194], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[194].Parent = I[193]
  I[195] = meshPart(assets, "sim:cc_chunk_2"); I[195].Name = "Bit2"
  I[195]:SetAttribute("SimPath", "Bit2")
  soft(I[195], "CFrame", CFrame.new(0.4637, 2.0276, -1.3343, -0.9986, 0, 0.0521, 0.0359, -0.7239, 0.689, 0.0377, 0.6899, 0.7229))
  soft(I[195], "Size", Vector3.new(0.7651, 1.0308, 0.7074))
  soft(I[195], "Color", Color3.new(1, 1, 1))
  soft(I[195], "Material", Enum.Material.SmoothPlastic)
  soft(I[195], "Transparency", 1)
  pcall(function() I[195].DoubleSided = true end)
  I[195].Anchored = true; I[195].CanCollide = false; I[195].CanQuery = false; I[195].CanTouch = false; I[195].CastShadow = false
  I[195].Parent = folder
  I[196] = Instance.new("SurfaceAppearance"); I[196].Name = "Look"
  I[196]:SetAttribute("SimPath", "Bit2.Look")
  soft(I[196], "Color", Color3.new(0.8559, 0.9562, 1.0766))
  I[196].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[196], tex(assets, "sim:cc_ice__em"))
  soft(I[196], "EmissiveStrength", 1.1)
  soft(I[196], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[196].Parent = I[195]
  I[197] = meshPart(assets, "sim:cc_chunk_0"); I[197].Name = "Bit3"
  I[197]:SetAttribute("SimPath", "Bit3")
  soft(I[197], "CFrame", CFrame.new(-0.579, 1.5509, -0.8039, -0.8766, 0, 0.4812, -0.2293, 0.8791, -0.4178, -0.423, -0.4766, -0.7706))
  soft(I[197], "Size", Vector3.new(0.8729, 1.4045, 0.7912))
  soft(I[197], "Color", Color3.new(1, 1, 1))
  soft(I[197], "Material", Enum.Material.SmoothPlastic)
  soft(I[197], "Transparency", 1)
  pcall(function() I[197].DoubleSided = true end)
  I[197].Anchored = true; I[197].CanCollide = false; I[197].CanQuery = false; I[197].CanTouch = false; I[197].CastShadow = false
  I[197].Parent = folder
  I[198] = Instance.new("SurfaceAppearance"); I[198].Name = "Look"
  I[198]:SetAttribute("SimPath", "Bit3.Look")
  soft(I[198], "Color", Color3.new(0.9495, 1.0097, 0.8734))
  I[198].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[198], tex(assets, "sim:cc_ice__em"))
  soft(I[198], "EmissiveStrength", 1.1)
  soft(I[198], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[198].Parent = I[197]
  I[199] = meshPart(assets, "sim:cc_chunk_1"); I[199].Name = "Bit4"
  I[199]:SetAttribute("SimPath", "Bit4")
  soft(I[199], "CFrame", CFrame.new(0.5939, 2.0988, -1.2544, 0.9528, 0, -0.3035, 0.2917, -0.2762, 0.9158, -0.0838, -0.9611, -0.2631))
  soft(I[199], "Size", Vector3.new(0.7117, 1.1062, 0.5475))
  soft(I[199], "Color", Color3.new(1, 1, 1))
  soft(I[199], "Material", Enum.Material.SmoothPlastic)
  soft(I[199], "Transparency", 1)
  pcall(function() I[199].DoubleSided = true end)
  I[199].Anchored = true; I[199].CanCollide = false; I[199].CanQuery = false; I[199].CanTouch = false; I[199].CastShadow = false
  I[199].Parent = folder
  I[200] = Instance.new("SurfaceAppearance"); I[200].Name = "Look"
  I[200]:SetAttribute("SimPath", "Bit4.Look")
  soft(I[200], "Color", Color3.new(0.9092, 1.0028, 0.8608))
  I[200].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[200], tex(assets, "sim:cc_ice__em"))
  soft(I[200], "EmissiveStrength", 1.1)
  soft(I[200], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[200].Parent = I[199]
  I[201] = meshPart(assets, "sim:cc_chunk_2"); I[201].Name = "Bit5"
  I[201]:SetAttribute("SimPath", "Bit5")
  soft(I[201], "CFrame", CFrame.new(-0.1174, 2.0916, -0.7107, 0.3052, 0, -0.9523, -0.1096, 0.9933, -0.0351, 0.9459, 0.1151, 0.3032))
  soft(I[201], "Size", Vector3.new(0.973, 1.311, 0.8996))
  soft(I[201], "Color", Color3.new(1, 1, 1))
  soft(I[201], "Material", Enum.Material.SmoothPlastic)
  soft(I[201], "Transparency", 1)
  pcall(function() I[201].DoubleSided = true end)
  I[201].Anchored = true; I[201].CanCollide = false; I[201].CanQuery = false; I[201].CanTouch = false; I[201].CastShadow = false
  I[201].Parent = folder
  I[202] = Instance.new("SurfaceAppearance"); I[202].Name = "Look"
  I[202]:SetAttribute("SimPath", "Bit5.Look")
  soft(I[202], "Color", Color3.new(0.9322, 0.9584, 0.9034))
  I[202].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[202], tex(assets, "sim:cc_ice__em"))
  soft(I[202], "EmissiveStrength", 1.1)
  soft(I[202], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[202].Parent = I[201]
  I[203] = meshPart(assets, "sim:cc_chunk_0"); I[203].Name = "Bit6"
  I[203]:SetAttribute("SimPath", "Bit6")
  soft(I[203], "CFrame", CFrame.new(-0.0032, 1.9257, -1.1021, -0.891, 0, 0.454, -0.4526, -0.0777, -0.8883, 0.0353, -0.997, 0.0693))
  soft(I[203], "Size", Vector3.new(1.0574, 1.7013, 0.9585))
  soft(I[203], "Color", Color3.new(1, 1, 1))
  soft(I[203], "Material", Enum.Material.SmoothPlastic)
  soft(I[203], "Transparency", 1)
  pcall(function() I[203].DoubleSided = true end)
  I[203].Anchored = true; I[203].CanCollide = false; I[203].CanQuery = false; I[203].CanTouch = false; I[203].CastShadow = false
  I[203].Parent = folder
  I[204] = Instance.new("SurfaceAppearance"); I[204].Name = "Look"
  I[204]:SetAttribute("SimPath", "Bit6.Look")
  soft(I[204], "Color", Color3.new(0.9077, 1.091, 0.9502))
  I[204].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[204], tex(assets, "sim:cc_ice__em"))
  soft(I[204], "EmissiveStrength", 1.1)
  soft(I[204], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[204].Parent = I[203]
  I[205] = meshPart(assets, "sim:cc_chunk_1"); I[205].Name = "Bit7"
  I[205]:SetAttribute("SimPath", "Bit7")
  soft(I[205], "CFrame", CFrame.new(-0.3927, 2.0679, -0.2166, 0.9972, 0, 0.0745, -0.0463, -0.7841, 0.6189, 0.0584, -0.6206, -0.7819))
  soft(I[205], "Size", Vector3.new(1.2171, 1.8917, 0.9362))
  soft(I[205], "Color", Color3.new(1, 1, 1))
  soft(I[205], "Material", Enum.Material.SmoothPlastic)
  soft(I[205], "Transparency", 1)
  pcall(function() I[205].DoubleSided = true end)
  I[205].Anchored = true; I[205].CanCollide = false; I[205].CanQuery = false; I[205].CanTouch = false; I[205].CastShadow = false
  I[205].Parent = folder
  I[206] = Instance.new("SurfaceAppearance"); I[206].Name = "Look"
  I[206]:SetAttribute("SimPath", "Bit7.Look")
  soft(I[206], "Color", Color3.new(0.8652, 0.9022, 0.9472))
  I[206].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[206], tex(assets, "sim:cc_ice__em"))
  soft(I[206], "EmissiveStrength", 1.1)
  soft(I[206], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[206].Parent = I[205]
  I[207] = meshPart(assets, "sim:cc_chunk_2"); I[207].Name = "Bit8"
  I[207]:SetAttribute("SimPath", "Bit8")
  soft(I[207], "CFrame", CFrame.new(-0.5213, 1.7708, -0.5554, -0.7417, 0, 0.6707, -0.668, 0.0889, -0.7388, -0.0596, -0.996, -0.066))
  soft(I[207], "Size", Vector3.new(1.175, 1.5831, 1.0864))
  soft(I[207], "Color", Color3.new(1, 1, 1))
  soft(I[207], "Material", Enum.Material.SmoothPlastic)
  soft(I[207], "Transparency", 1)
  pcall(function() I[207].DoubleSided = true end)
  I[207].Anchored = true; I[207].CanCollide = false; I[207].CanQuery = false; I[207].CanTouch = false; I[207].CastShadow = false
  I[207].Parent = folder
  I[208] = Instance.new("SurfaceAppearance"); I[208].Name = "Look"
  I[208]:SetAttribute("SimPath", "Bit8.Look")
  soft(I[208], "Color", Color3.new(1.0718, 0.8923, 1.0289))
  I[208].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[208], tex(assets, "sim:cc_ice__em"))
  soft(I[208], "EmissiveStrength", 1.1)
  soft(I[208], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[208].Parent = I[207]
  I[209] = meshPart(assets, "sim:cc_chunk_0"); I[209].Name = "Bit9"
  I[209]:SetAttribute("SimPath", "Bit9")
  soft(I[209], "CFrame", CFrame.new(0.3362, 1.6334, -1.3844, -0.9632, 0, 0.2687, 0.2401, 0.4492, 0.8606, -0.1207, 0.8934, -0.4327))
  soft(I[209], "Size", Vector3.new(0.5591, 0.8996, 0.5068))
  soft(I[209], "Color", Color3.new(1, 1, 1))
  soft(I[209], "Material", Enum.Material.SmoothPlastic)
  soft(I[209], "Transparency", 1)
  pcall(function() I[209].DoubleSided = true end)
  I[209].Anchored = true; I[209].CanCollide = false; I[209].CanQuery = false; I[209].CanTouch = false; I[209].CastShadow = false
  I[209].Parent = folder
  I[210] = Instance.new("SurfaceAppearance"); I[210].Name = "Look"
  I[210]:SetAttribute("SimPath", "Bit9.Look")
  soft(I[210], "Color", Color3.new(0.9898, 0.9471, 0.8933))
  I[210].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[210], tex(assets, "sim:cc_ice__em"))
  soft(I[210], "EmissiveStrength", 1.1)
  soft(I[210], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[210].Parent = I[209]
  I[211] = meshPart(assets, "sim:cc_chunk_1"); I[211].Name = "Bit10"
  I[211]:SetAttribute("SimPath", "Bit10")
  soft(I[211], "CFrame", CFrame.new(0.0445, 2.0457, -1.3213, -0.9651, 0, -0.2618, 0.2046, -0.6237, -0.7544, -0.1633, -0.7816, 0.602))
  soft(I[211], "Size", Vector3.new(0.8942, 1.3897, 0.6878))
  soft(I[211], "Color", Color3.new(1, 1, 1))
  soft(I[211], "Material", Enum.Material.SmoothPlastic)
  soft(I[211], "Transparency", 1)
  pcall(function() I[211].DoubleSided = true end)
  I[211].Anchored = true; I[211].CanCollide = false; I[211].CanQuery = false; I[211].CanTouch = false; I[211].CastShadow = false
  I[211].Parent = folder
  I[212] = Instance.new("SurfaceAppearance"); I[212].Name = "Look"
  I[212]:SetAttribute("SimPath", "Bit10.Look")
  soft(I[212], "Color", Color3.new(0.9251, 1.0312, 1.0302))
  I[212].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[212], tex(assets, "sim:cc_ice__em"))
  soft(I[212], "EmissiveStrength", 1.1)
  soft(I[212], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[212].Parent = I[211]
  I[213] = meshPart(assets, "sim:cc_chunk_2"); I[213].Name = "Bit11"
  I[213]:SetAttribute("SimPath", "Bit11")
  soft(I[213], "CFrame", CFrame.new(-0.3227, 1.9939, -0.5245, 0.7109, 0, -0.7033, 0.4973, -0.7072, 0.5026, -0.4974, -0.707, -0.5027))
  soft(I[213], "Size", Vector3.new(1.3258, 1.7864, 1.2258))
  soft(I[213], "Color", Color3.new(1, 1, 1))
  soft(I[213], "Material", Enum.Material.SmoothPlastic)
  soft(I[213], "Transparency", 1)
  pcall(function() I[213].DoubleSided = true end)
  I[213].Anchored = true; I[213].CanCollide = false; I[213].CanQuery = false; I[213].CanTouch = false; I[213].CastShadow = false
  I[213].Parent = folder
  I[214] = Instance.new("SurfaceAppearance"); I[214].Name = "Look"
  I[214]:SetAttribute("SimPath", "Bit11.Look")
  soft(I[214], "Color", Color3.new(0.859, 0.9992, 1.0033))
  I[214].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[214], tex(assets, "sim:cc_ice__em"))
  soft(I[214], "EmissiveStrength", 1.1)
  soft(I[214], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[214].Parent = I[213]
  I[215] = Instance.new("Part"); I[215].Name = "Snow"
  I[215]:SetAttribute("SimPath", "Snow")
  soft(I[215], "CFrame", CFrame.new(0, 13, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[215], "Size", Vector3.new(26, 0.5, 24))
  soft(I[215], "Transparency", 1)
  I[215].Anchored = true; I[215].CanCollide = false; I[215].CanQuery = false; I[215].CanTouch = false; I[215].CastShadow = false
  I[215].Parent = folder
  I[216] = Instance.new("ParticleEmitter"); I[216].Name = "Snow"
  I[216]:SetAttribute("SimPath", "Snow.Snow")
  soft(I[216], "Acceleration", Vector3.new(0.784, -0.523, 0))
  soft(I[216], "Brightness", 6)
  soft(I[216], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[216], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[216], "Enabled", true)
  soft(I[216], "Lifetime", NumberRange.new(1.5, 2.55))
  soft(I[216], "LightEmission", 0.6)
  soft(I[216], "LightInfluence", 0)
  soft(I[216], "Rate", 0)
  soft(I[216], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.15, 0.18, 0.07), NumberSequenceKeypoint.new(0.8, 0.14, 0.05), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[216], "Speed", NumberRange.new(2.2134, 5.1645))
  soft(I[216], "SpreadAngle", Vector2.new(25, 25))
  I[216].Texture = tex(assets, "sim:glow_soft")
  I[216].Rate = 0
  I[216].Parent = I[215]
  I[217] = Instance.new("ParticleEmitter"); I[217].Name = "Flakes"
  I[217]:SetAttribute("SimPath", "Snow.Flakes")
  soft(I[217], "Brightness", 6)
  soft(I[217], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[217], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[217], "Enabled", true)
  soft(I[217], "Lifetime", NumberRange.new(1.5, 2.4))
  soft(I[217], "LightEmission", 0.6)
  soft(I[217], "LightInfluence", 0)
  soft(I[217], "Rate", 0)
  soft(I[217], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[217], "Rotation", NumberRange.new(0, 360))
  soft(I[217], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.375, 0.15), NumberSequenceKeypoint.new(0.8, 0.3, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[217], "Speed", NumberRange.new(2.2134, 4.4267))
  soft(I[217], "SpreadAngle", Vector2.new(30, 30))
  I[217].Texture = tex(assets, "sim:cc_flake")
  I[217].Rate = 0
  I[217].Parent = I[215]
  I[218] = Instance.new("Part"); I[218].Name = "Fog"
  I[218]:SetAttribute("SimPath", "Fog")
  soft(I[218], "CFrame", CFrame.new(0, 2.47, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[218], "Size", Vector3.new(18, 0.4, 18))
  soft(I[218], "Transparency", 1)
  I[218].Anchored = true; I[218].CanCollide = false; I[218].CanQuery = false; I[218].CanTouch = false; I[218].CastShadow = false
  I[218].Parent = folder
  I[219] = Instance.new("ParticleEmitter"); I[219].Name = "Fog"
  I[219]:SetAttribute("SimPath", "Fog.Fog")
  soft(I[219], "Brightness", 4)
  soft(I[219], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[219], "Enabled", true)
  soft(I[219], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[219], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[219], "FlipbookBlendFrames", false)
  soft(I[219], "Lifetime", NumberRange.new(1.5, 2.55))
  soft(I[219], "LightInfluence", 0)
  soft(I[219], "Rate", 0)
  soft(I[219], "RotSpeed", NumberRange.new(-13.3333, 13.3333))
  soft(I[219], "Rotation", NumberRange.new(0, 360))
  soft(I[219], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[219], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.91, 0), NumberSequenceKeypoint.new(1, 2.47, 0.4)}))
  soft(I[219], "Speed", NumberRange.new(0.2951, 1.1805))
  I[219].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[219], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.25, 0.7, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[219].Rate = 0
  I[219].Parent = I[218]
  I[220] = Instance.new("Part"); I[220].Name = "Shine"
  I[220]:SetAttribute("SimPath", "Shine")
  soft(I[220], "CFrame", CFrame.new(0, 4, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[220], "Size", Vector3.new(22, 11, 22))
  soft(I[220], "Transparency", 1)
  soft(I[220], "Shape", Enum.PartType.Ball)
  I[220].Anchored = true; I[220].CanCollide = false; I[220].CanQuery = false; I[220].CanTouch = false; I[220].CastShadow = false
  I[220].Parent = folder
  I[221] = Instance.new("ParticleEmitter"); I[221].Name = "Star"
  I[221]:SetAttribute("SimPath", "Shine.Star")
  soft(I[221], "Brightness", 4)
  soft(I[221], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[221], "Enabled", true)
  soft(I[221], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[221], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[221], "FlipbookStartRandom", true)
  soft(I[221], "Lifetime", NumberRange.new(0.45, 0.75))
  soft(I[221], "LightEmission", 0.9)
  soft(I[221], "LightInfluence", 0)
  soft(I[221], "Rate", 0)
  soft(I[221], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[221], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[221], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.275, 0.45), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[221], "Speed", NumberRange.new(0.0738, 0.0738))
  I[221].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[221], "ZOffset", 3)
  I[221].Rate = 0
  I[221].Parent = I[220]
  I[222] = Instance.new("Part"); I[222].Name = "Break0"
  I[222]:SetAttribute("SimPath", "Break0")
  soft(I[222], "CFrame", CFrame.new(-7.2774, 2.75, -6.9065, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[222], "Size", Vector3.new(7.2, 5.5, 7.2))
  soft(I[222], "Transparency", 1)
  I[222].Anchored = true; I[222].CanCollide = false; I[222].CanQuery = false; I[222].CanTouch = false; I[222].CastShadow = false
  I[222].Parent = folder
  I[223] = Instance.new("ParticleEmitter"); I[223].Name = "Slivers"
  I[223]:SetAttribute("SimPath", "Break0.Slivers")
  soft(I[223], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[223], "Brightness", 6)
  soft(I[223], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[223], "Drag", 1.328)
  soft(I[223], "Enabled", true)
  soft(I[223], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[223], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[223], "FlipbookStartRandom", true)
  soft(I[223], "Lifetime", NumberRange.new(0.75, 1.5))
  soft(I[223], "LightInfluence", 0)
  soft(I[223], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[223], "Rate", 0)
  soft(I[223], "Rotation", NumberRange.new(90, 90))
  soft(I[223], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[223], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.125, 0.45), NumberSequenceKeypoint.new(0.7, 0.825, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[223], "Speed", NumberRange.new(11.8046, 33.9382))
  soft(I[223], "SpreadAngle", Vector2.new(60, 60))
  I[223].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[223], "ZOffset", 1)
  I[223].Rate = 0
  I[223].Parent = I[222]
  I[224] = Instance.new("ParticleEmitter"); I[224].Name = "Powder"
  I[224]:SetAttribute("SimPath", "Break0.Powder")
  soft(I[224], "Brightness", 4.5)
  soft(I[224], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[224], "Drag", 1.476)
  soft(I[224], "Enabled", true)
  soft(I[224], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[224], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[224], "FlipbookBlendFrames", false)
  soft(I[224], "Lifetime", NumberRange.new(0.675, 1.2))
  soft(I[224], "LightInfluence", 0)
  soft(I[224], "Rate", 0)
  soft(I[224], "Rotation", NumberRange.new(0, 360))
  soft(I[224], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[224], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(0.3, 2.55, 0.75), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[224], "Speed", NumberRange.new(2.2134, 6.6401))
  I[224].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[224], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.1, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  I[224].Rate = 0
  I[224].Parent = I[222]
  I[225] = Instance.new("ParticleEmitter"); I[225].Name = "Glint"
  I[225]:SetAttribute("SimPath", "Break0.Glint")
  soft(I[225], "Brightness", 4)
  soft(I[225], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[225], "Enabled", true)
  soft(I[225], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[225], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[225], "FlipbookStartRandom", true)
  soft(I[225], "Lifetime", NumberRange.new(0.18, 0.45))
  soft(I[225], "LightEmission", 1)
  soft(I[225], "LightInfluence", 0)
  soft(I[225], "Rate", 0)
  soft(I[225], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[225], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.95, 0.6), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[225], "Speed", NumberRange.new(0.0738, 0.0738))
  I[225].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[225], "ZOffset", 4)
  I[225].Rate = 0
  I[225].Parent = I[222]
  I[226] = meshPart(assets, "sim:cc_chunk_2"); I[226].Name = "Break0Bit0"
  I[226]:SetAttribute("SimPath", "Break0Bit0")
  soft(I[226], "CFrame", CFrame.new(-6.74, 2.2339, -7.4046, -0.088, 0, -0.9961, 0.8558, 0.5117, -0.0756, 0.5097, -0.8591, -0.0451))
  soft(I[226], "Size", Vector3.new(1.4802, 1.9943, 1.3685))
  soft(I[226], "Color", Color3.new(1, 1, 1))
  soft(I[226], "Material", Enum.Material.SmoothPlastic)
  soft(I[226], "Transparency", 1)
  pcall(function() I[226].DoubleSided = true end)
  I[226].Anchored = true; I[226].CanCollide = false; I[226].CanQuery = false; I[226].CanTouch = false; I[226].CastShadow = false
  I[226].Parent = folder
  I[227] = Instance.new("SurfaceAppearance"); I[227].Name = "Look"
  I[227]:SetAttribute("SimPath", "Break0Bit0.Look")
  soft(I[227], "Color", Color3.new(1.0174, 0.927, 1.0015))
  I[227].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[227], tex(assets, "sim:cc_ice__em"))
  soft(I[227], "EmissiveStrength", 1.1)
  soft(I[227], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[227].Parent = I[226]
  I[228] = meshPart(assets, "sim:cc_chunk_0"); I[228].Name = "Break0Bit1"
  I[228]:SetAttribute("SimPath", "Break0Bit1")
  soft(I[228], "CFrame", CFrame.new(-7.3436, 2.3609, -7.4634, -0.9758, 0, 0.2188, 0.0375, 0.9852, 0.1674, -0.2155, 0.1716, -0.9613))
  soft(I[228], "Size", Vector3.new(0.9257, 1.4894, 0.8391))
  soft(I[228], "Color", Color3.new(1, 1, 1))
  soft(I[228], "Material", Enum.Material.SmoothPlastic)
  soft(I[228], "Transparency", 1)
  pcall(function() I[228].DoubleSided = true end)
  I[228].Anchored = true; I[228].CanCollide = false; I[228].CanQuery = false; I[228].CanTouch = false; I[228].CastShadow = false
  I[228].Parent = folder
  I[229] = Instance.new("SurfaceAppearance"); I[229].Name = "Look"
  I[229]:SetAttribute("SimPath", "Break0Bit1.Look")
  soft(I[229], "Color", Color3.new(0.9296, 0.945, 1.0729))
  I[229].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[229], tex(assets, "sim:cc_ice__em"))
  soft(I[229], "EmissiveStrength", 1.1)
  soft(I[229], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[229].Parent = I[228]
  I[230] = meshPart(assets, "sim:cc_chunk_1"); I[230].Name = "Break0Bit2"
  I[230]:SetAttribute("SimPath", "Break0Bit2")
  soft(I[230], "CFrame", CFrame.new(-7.6592, 2.7361, -6.5504, 0.8327, 0, -0.5538, 0.5511, -0.0979, 0.8287, -0.0542, -0.9952, -0.0815))
  soft(I[230], "Size", Vector3.new(1.0622, 1.6509, 0.817))
  soft(I[230], "Color", Color3.new(1, 1, 1))
  soft(I[230], "Material", Enum.Material.SmoothPlastic)
  soft(I[230], "Transparency", 1)
  pcall(function() I[230].DoubleSided = true end)
  I[230].Anchored = true; I[230].CanCollide = false; I[230].CanQuery = false; I[230].CanTouch = false; I[230].CastShadow = false
  I[230].Parent = folder
  I[231] = Instance.new("SurfaceAppearance"); I[231].Name = "Look"
  I[231]:SetAttribute("SimPath", "Break0Bit2.Look")
  soft(I[231], "Color", Color3.new(1.0407, 1.0474, 0.9384))
  I[231].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[231], tex(assets, "sim:cc_ice__em"))
  soft(I[231], "EmissiveStrength", 1.1)
  soft(I[231], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[231].Parent = I[230]
  I[232] = meshPart(assets, "sim:cc_chunk_2"); I[232].Name = "Break0Bit3"
  I[232]:SetAttribute("SimPath", "Break0Bit3")
  soft(I[232], "CFrame", CFrame.new(-7.2764, 2.6989, -7.0818, 0.8079, 0, -0.5893, 0.3956, 0.7411, 0.5424, 0.4367, -0.6714, 0.5988))
  soft(I[232], "Size", Vector3.new(1.4521, 1.9565, 1.3426))
  soft(I[232], "Color", Color3.new(1, 1, 1))
  soft(I[232], "Material", Enum.Material.SmoothPlastic)
  soft(I[232], "Transparency", 1)
  pcall(function() I[232].DoubleSided = true end)
  I[232].Anchored = true; I[232].CanCollide = false; I[232].CanQuery = false; I[232].CanTouch = false; I[232].CastShadow = false
  I[232].Parent = folder
  I[233] = Instance.new("SurfaceAppearance"); I[233].Name = "Look"
  I[233]:SetAttribute("SimPath", "Break0Bit3.Look")
  soft(I[233], "Color", Color3.new(0.9653, 0.9919, 1.0801))
  I[233].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[233], tex(assets, "sim:cc_ice__em"))
  soft(I[233], "EmissiveStrength", 1.1)
  soft(I[233], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[233].Parent = I[232]
  I[234] = meshPart(assets, "sim:cc_chunk_0"); I[234].Name = "Break0Bit4"
  I[234]:SetAttribute("SimPath", "Break0Bit4")
  soft(I[234], "CFrame", CFrame.new(-7.5059, 2.7744, -6.659, -0.9938, 0, -0.1113, 0.003, -0.9996, -0.0265, -0.1112, -0.0267, 0.9934))
  soft(I[234], "Size", Vector3.new(1.2017, 1.9334, 1.0892))
  soft(I[234], "Color", Color3.new(1, 1, 1))
  soft(I[234], "Material", Enum.Material.SmoothPlastic)
  soft(I[234], "Transparency", 1)
  pcall(function() I[234].DoubleSided = true end)
  I[234].Anchored = true; I[234].CanCollide = false; I[234].CanQuery = false; I[234].CanTouch = false; I[234].CastShadow = false
  I[234].Parent = folder
  I[235] = Instance.new("SurfaceAppearance"); I[235].Name = "Look"
  I[235]:SetAttribute("SimPath", "Break0Bit4.Look")
  soft(I[235], "Color", Color3.new(1.0129, 0.997, 0.928))
  I[235].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[235], tex(assets, "sim:cc_ice__em"))
  soft(I[235], "EmissiveStrength", 1.1)
  soft(I[235], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[235].Parent = I[234]
  I[236] = Instance.new("Part"); I[236].Name = "Break1"
  I[236]:SetAttribute("SimPath", "Break1")
  soft(I[236], "CFrame", CFrame.new(-6.1065, 2.75, 6.4774, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[236], "Size", Vector3.new(7.2, 5.5, 7.2))
  soft(I[236], "Transparency", 1)
  I[236].Anchored = true; I[236].CanCollide = false; I[236].CanQuery = false; I[236].CanTouch = false; I[236].CastShadow = false
  I[236].Parent = folder
  I[237] = Instance.new("ParticleEmitter"); I[237].Name = "Slivers"
  I[237]:SetAttribute("SimPath", "Break1.Slivers")
  soft(I[237], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[237], "Brightness", 6)
  soft(I[237], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[237], "Drag", 1.328)
  soft(I[237], "Enabled", true)
  soft(I[237], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[237], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[237], "FlipbookStartRandom", true)
  soft(I[237], "Lifetime", NumberRange.new(0.75, 1.5))
  soft(I[237], "LightInfluence", 0)
  soft(I[237], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[237], "Rate", 0)
  soft(I[237], "Rotation", NumberRange.new(90, 90))
  soft(I[237], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[237], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.125, 0.45), NumberSequenceKeypoint.new(0.7, 0.825, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[237], "Speed", NumberRange.new(11.8046, 33.9382))
  soft(I[237], "SpreadAngle", Vector2.new(60, 60))
  I[237].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[237], "ZOffset", 1)
  I[237].Rate = 0
  I[237].Parent = I[236]
  I[238] = Instance.new("ParticleEmitter"); I[238].Name = "Powder"
  I[238]:SetAttribute("SimPath", "Break1.Powder")
  soft(I[238], "Brightness", 4.5)
  soft(I[238], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[238], "Drag", 1.476)
  soft(I[238], "Enabled", true)
  soft(I[238], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[238], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[238], "FlipbookBlendFrames", false)
  soft(I[238], "Lifetime", NumberRange.new(0.675, 1.2))
  soft(I[238], "LightInfluence", 0)
  soft(I[238], "Rate", 0)
  soft(I[238], "Rotation", NumberRange.new(0, 360))
  soft(I[238], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[238], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(0.3, 2.55, 0.75), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[238], "Speed", NumberRange.new(2.2134, 6.6401))
  I[238].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[238], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.1, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  I[238].Rate = 0
  I[238].Parent = I[236]
  I[239] = Instance.new("ParticleEmitter"); I[239].Name = "Glint"
  I[239]:SetAttribute("SimPath", "Break1.Glint")
  soft(I[239], "Brightness", 4)
  soft(I[239], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[239], "Enabled", true)
  soft(I[239], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[239], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[239], "FlipbookStartRandom", true)
  soft(I[239], "Lifetime", NumberRange.new(0.18, 0.45))
  soft(I[239], "LightEmission", 1)
  soft(I[239], "LightInfluence", 0)
  soft(I[239], "Rate", 0)
  soft(I[239], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[239], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.95, 0.6), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[239], "Speed", NumberRange.new(0.0738, 0.0738))
  I[239].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[239], "ZOffset", 4)
  I[239].Rate = 0
  I[239].Parent = I[236]
  I[240] = meshPart(assets, "sim:cc_chunk_0"); I[240].Name = "Break1Bit0"
  I[240]:SetAttribute("SimPath", "Break1Bit0")
  soft(I[240], "CFrame", CFrame.new(-6.0534, 2.422, 6.6021, 0.9164, 0, 0.4002, -0.2843, -0.7039, 0.6509, 0.2817, -0.7103, -0.6451))
  soft(I[240], "Size", Vector3.new(0.6955, 1.1191, 0.6305))
  soft(I[240], "Color", Color3.new(1, 1, 1))
  soft(I[240], "Material", Enum.Material.SmoothPlastic)
  soft(I[240], "Transparency", 1)
  pcall(function() I[240].DoubleSided = true end)
  I[240].Anchored = true; I[240].CanCollide = false; I[240].CanQuery = false; I[240].CanTouch = false; I[240].CastShadow = false
  I[240].Parent = folder
  I[241] = Instance.new("SurfaceAppearance"); I[241].Name = "Look"
  I[241]:SetAttribute("SimPath", "Break1Bit0.Look")
  soft(I[241], "Color", Color3.new(0.8533, 1.0594, 0.9148))
  I[241].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[241], tex(assets, "sim:cc_ice__em"))
  soft(I[241], "EmissiveStrength", 1.1)
  soft(I[241], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[241].Parent = I[240]
  I[242] = meshPart(assets, "sim:cc_chunk_1"); I[242].Name = "Break1Bit1"
  I[242]:SetAttribute("SimPath", "Break1Bit1")
  soft(I[242], "CFrame", CFrame.new(-6.0787, 2.6448, 6.6831, 0.0517, 0, -0.9987, -0.391, 0.9202, -0.0202, 0.9189, 0.3916, 0.0476))
  soft(I[242], "Size", Vector3.new(1.2131, 1.8855, 0.9331))
  soft(I[242], "Color", Color3.new(1, 1, 1))
  soft(I[242], "Material", Enum.Material.SmoothPlastic)
  soft(I[242], "Transparency", 1)
  pcall(function() I[242].DoubleSided = true end)
  I[242].Anchored = true; I[242].CanCollide = false; I[242].CanQuery = false; I[242].CanTouch = false; I[242].CastShadow = false
  I[242].Parent = folder
  I[243] = Instance.new("SurfaceAppearance"); I[243].Name = "Look"
  I[243]:SetAttribute("SimPath", "Break1Bit1.Look")
  soft(I[243], "Color", Color3.new(0.9978, 0.9253, 0.8578))
  I[243].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[243], tex(assets, "sim:cc_ice__em"))
  soft(I[243], "EmissiveStrength", 1.1)
  soft(I[243], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[243].Parent = I[242]
  I[244] = meshPart(assets, "sim:cc_chunk_2"); I[244].Name = "Break1Bit2"
  I[244]:SetAttribute("SimPath", "Break1Bit2")
  soft(I[244], "CFrame", CFrame.new(-5.5838, 2.7273, 5.9944, 0.2059, 0, 0.9786, 0.738, 0.6567, -0.1553, -0.6427, 0.7541, 0.1352))
  soft(I[244], "Size", Vector3.new(1.0196, 1.3738, 0.9427))
  soft(I[244], "Color", Color3.new(1, 1, 1))
  soft(I[244], "Material", Enum.Material.SmoothPlastic)
  soft(I[244], "Transparency", 1)
  pcall(function() I[244].DoubleSided = true end)
  I[244].Anchored = true; I[244].CanCollide = false; I[244].CanQuery = false; I[244].CanTouch = false; I[244].CastShadow = false
  I[244].Parent = folder
  I[245] = Instance.new("SurfaceAppearance"); I[245].Name = "Look"
  I[245]:SetAttribute("SimPath", "Break1Bit2.Look")
  soft(I[245], "Color", Color3.new(1.0914, 0.959, 1.0067))
  I[245].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[245], tex(assets, "sim:cc_ice__em"))
  soft(I[245], "EmissiveStrength", 1.1)
  soft(I[245], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[245].Parent = I[244]
  I[246] = meshPart(assets, "sim:cc_chunk_0"); I[246].Name = "Break1Bit3"
  I[246]:SetAttribute("SimPath", "Break1Bit3")
  soft(I[246], "CFrame", CFrame.new(-5.6788, 2.7946, 6.683, 0.6405, 0, -0.768, -0.6563, 0.5193, -0.5474, 0.3988, 0.8546, 0.3326))
  soft(I[246], "Size", Vector3.new(1.2149, 1.9547, 1.1012))
  soft(I[246], "Color", Color3.new(1, 1, 1))
  soft(I[246], "Material", Enum.Material.SmoothPlastic)
  soft(I[246], "Transparency", 1)
  pcall(function() I[246].DoubleSided = true end)
  I[246].Anchored = true; I[246].CanCollide = false; I[246].CanQuery = false; I[246].CanTouch = false; I[246].CastShadow = false
  I[246].Parent = folder
  I[247] = Instance.new("SurfaceAppearance"); I[247].Name = "Look"
  I[247]:SetAttribute("SimPath", "Break1Bit3.Look")
  soft(I[247], "Color", Color3.new(1.0912, 1.0762, 0.9923))
  I[247].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[247], tex(assets, "sim:cc_ice__em"))
  soft(I[247], "EmissiveStrength", 1.1)
  soft(I[247], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[247].Parent = I[246]
  I[248] = meshPart(assets, "sim:cc_chunk_1"); I[248].Name = "Break1Bit4"
  I[248]:SetAttribute("SimPath", "Break1Bit4")
  soft(I[248], "CFrame", CFrame.new(-5.7458, 2.4463, 6.0583, 0.1178, 0, -0.993, -0.9555, -0.2723, -0.1133, -0.2704, 0.9622, -0.0321))
  soft(I[248], "Size", Vector3.new(0.6052, 0.9406, 0.4655))
  soft(I[248], "Color", Color3.new(1, 1, 1))
  soft(I[248], "Material", Enum.Material.SmoothPlastic)
  soft(I[248], "Transparency", 1)
  pcall(function() I[248].DoubleSided = true end)
  I[248].Anchored = true; I[248].CanCollide = false; I[248].CanQuery = false; I[248].CanTouch = false; I[248].CastShadow = false
  I[248].Parent = folder
  I[249] = Instance.new("SurfaceAppearance"); I[249].Name = "Look"
  I[249]:SetAttribute("SimPath", "Break1Bit4.Look")
  soft(I[249], "Color", Color3.new(1.0682, 0.861, 1.0036))
  I[249].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[249], tex(assets, "sim:cc_ice__em"))
  soft(I[249], "EmissiveStrength", 1.1)
  soft(I[249], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[249].Parent = I[248]
  I[250] = Instance.new("Part"); I[250].Name = "Break2"
  I[250]:SetAttribute("SimPath", "Break2")
  soft(I[250], "CFrame", CFrame.new(7.2774, 2.75, 5.3065, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[250], "Size", Vector3.new(7.2, 5.5, 7.2))
  soft(I[250], "Transparency", 1)
  I[250].Anchored = true; I[250].CanCollide = false; I[250].CanQuery = false; I[250].CanTouch = false; I[250].CastShadow = false
  I[250].Parent = folder
  I[251] = Instance.new("ParticleEmitter"); I[251].Name = "Slivers"
  I[251]:SetAttribute("SimPath", "Break2.Slivers")
  soft(I[251], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[251], "Brightness", 6)
  soft(I[251], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[251], "Drag", 1.328)
  soft(I[251], "Enabled", true)
  soft(I[251], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[251], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[251], "FlipbookStartRandom", true)
  soft(I[251], "Lifetime", NumberRange.new(0.75, 1.5))
  soft(I[251], "LightInfluence", 0)
  soft(I[251], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[251], "Rate", 0)
  soft(I[251], "Rotation", NumberRange.new(90, 90))
  soft(I[251], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[251], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.125, 0.45), NumberSequenceKeypoint.new(0.7, 0.825, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[251], "Speed", NumberRange.new(11.8046, 33.9382))
  soft(I[251], "SpreadAngle", Vector2.new(60, 60))
  I[251].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[251], "ZOffset", 1)
  I[251].Rate = 0
  I[251].Parent = I[250]
  I[252] = Instance.new("ParticleEmitter"); I[252].Name = "Powder"
  I[252]:SetAttribute("SimPath", "Break2.Powder")
  soft(I[252], "Brightness", 4.5)
  soft(I[252], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[252], "Drag", 1.476)
  soft(I[252], "Enabled", true)
  soft(I[252], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[252], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[252], "FlipbookBlendFrames", false)
  soft(I[252], "Lifetime", NumberRange.new(0.675, 1.2))
  soft(I[252], "LightInfluence", 0)
  soft(I[252], "Rate", 0)
  soft(I[252], "Rotation", NumberRange.new(0, 360))
  soft(I[252], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[252], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(0.3, 2.55, 0.75), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[252], "Speed", NumberRange.new(2.2134, 6.6401))
  I[252].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[252], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.1, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  I[252].Rate = 0
  I[252].Parent = I[250]
  I[253] = Instance.new("ParticleEmitter"); I[253].Name = "Glint"
  I[253]:SetAttribute("SimPath", "Break2.Glint")
  soft(I[253], "Brightness", 4)
  soft(I[253], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[253], "Enabled", true)
  soft(I[253], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[253], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[253], "FlipbookStartRandom", true)
  soft(I[253], "Lifetime", NumberRange.new(0.18, 0.45))
  soft(I[253], "LightEmission", 1)
  soft(I[253], "LightInfluence", 0)
  soft(I[253], "Rate", 0)
  soft(I[253], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[253], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.95, 0.6), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[253], "Speed", NumberRange.new(0.0738, 0.0738))
  I[253].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[253], "ZOffset", 4)
  I[253].Rate = 0
  I[253].Parent = I[250]
  I[254] = meshPart(assets, "sim:cc_chunk_1"); I[254].Name = "Break2Bit0"
  I[254]:SetAttribute("SimPath", "Break2Bit0")
  soft(I[254], "CFrame", CFrame.new(6.8012, 2.4376, 4.8924, -0.8149, 0, 0.5797, 0.2353, 0.9139, 0.3307, -0.5298, 0.4059, -0.7447))
  soft(I[254], "Size", Vector3.new(0.7203, 1.1195, 0.554))
  soft(I[254], "Color", Color3.new(1, 1, 1))
  soft(I[254], "Material", Enum.Material.SmoothPlastic)
  soft(I[254], "Transparency", 1)
  pcall(function() I[254].DoubleSided = true end)
  I[254].Anchored = true; I[254].CanCollide = false; I[254].CanQuery = false; I[254].CanTouch = false; I[254].CastShadow = false
  I[254].Parent = folder
  I[255] = Instance.new("SurfaceAppearance"); I[255].Name = "Look"
  I[255]:SetAttribute("SimPath", "Break2Bit0.Look")
  soft(I[255], "Color", Color3.new(1.0795, 1.0501, 1.0413))
  I[255].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[255], tex(assets, "sim:cc_ice__em"))
  soft(I[255], "EmissiveStrength", 1.1)
  soft(I[255], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[255].Parent = I[254]
  I[256] = meshPart(assets, "sim:cc_chunk_2"); I[256].Name = "Break2Bit1"
  I[256]:SetAttribute("SimPath", "Break2Bit1")
  soft(I[256], "CFrame", CFrame.new(7.638, 2.3161, 5.0783, -0.1135, 0, -0.9935, 0.7112, -0.6983, -0.0813, -0.6938, -0.7158, 0.0793))
  soft(I[256], "Size", Vector3.new(1.3456, 1.8131, 1.2442))
  soft(I[256], "Color", Color3.new(1, 1, 1))
  soft(I[256], "Material", Enum.Material.SmoothPlastic)
  soft(I[256], "Transparency", 1)
  pcall(function() I[256].DoubleSided = true end)
  I[256].Anchored = true; I[256].CanCollide = false; I[256].CanQuery = false; I[256].CanTouch = false; I[256].CastShadow = false
  I[256].Parent = folder
  I[257] = Instance.new("SurfaceAppearance"); I[257].Name = "Look"
  I[257]:SetAttribute("SimPath", "Break2Bit1.Look")
  soft(I[257], "Color", Color3.new(1.0637, 1.07, 0.8717))
  I[257].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[257], tex(assets, "sim:cc_ice__em"))
  soft(I[257], "EmissiveStrength", 1.1)
  soft(I[257], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[257].Parent = I[256]
  I[258] = meshPart(assets, "sim:cc_chunk_0"); I[258].Name = "Break2Bit2"
  I[258]:SetAttribute("SimPath", "Break2Bit2")
  soft(I[258], "CFrame", CFrame.new(7.0377, 2.7453, 5.3933, 0.5778, 0, -0.8162, 0.55, 0.7389, 0.3894, 0.603, -0.6739, 0.4269))
  soft(I[258], "Size", Vector3.new(0.9283, 1.4936, 0.8414))
  soft(I[258], "Color", Color3.new(1, 1, 1))
  soft(I[258], "Material", Enum.Material.SmoothPlastic)
  soft(I[258], "Transparency", 1)
  pcall(function() I[258].DoubleSided = true end)
  I[258].Anchored = true; I[258].CanCollide = false; I[258].CanQuery = false; I[258].CanTouch = false; I[258].CastShadow = false
  I[258].Parent = folder
  I[259] = Instance.new("SurfaceAppearance"); I[259].Name = "Look"
  I[259]:SetAttribute("SimPath", "Break2Bit2.Look")
  soft(I[259], "Color", Color3.new(0.9771, 0.9535, 0.9997))
  I[259].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[259], tex(assets, "sim:cc_ice__em"))
  soft(I[259], "EmissiveStrength", 1.1)
  soft(I[259], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[259].Parent = I[258]
  I[260] = meshPart(assets, "sim:cc_chunk_1"); I[260].Name = "Break2Bit3"
  I[260]:SetAttribute("SimPath", "Break2Bit3")
  soft(I[260], "CFrame", CFrame.new(7.2429, 2.4057, 5.9032, -0.8536, 0, 0.5209, 0.4908, 0.3353, 0.8042, -0.1747, 0.9421, -0.2863))
  soft(I[260], "Size", Vector3.new(0.9531, 1.4814, 0.7331))
  soft(I[260], "Color", Color3.new(1, 1, 1))
  soft(I[260], "Material", Enum.Material.SmoothPlastic)
  soft(I[260], "Transparency", 1)
  pcall(function() I[260].DoubleSided = true end)
  I[260].Anchored = true; I[260].CanCollide = false; I[260].CanQuery = false; I[260].CanTouch = false; I[260].CastShadow = false
  I[260].Parent = folder
  I[261] = Instance.new("SurfaceAppearance"); I[261].Name = "Look"
  I[261]:SetAttribute("SimPath", "Break2Bit3.Look")
  soft(I[261], "Color", Color3.new(0.9007, 1.0082, 0.9191))
  I[261].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[261], tex(assets, "sim:cc_ice__em"))
  soft(I[261], "EmissiveStrength", 1.1)
  soft(I[261], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[261].Parent = I[260]
  I[262] = meshPart(assets, "sim:cc_chunk_2"); I[262].Name = "Break2Bit4"
  I[262]:SetAttribute("SimPath", "Break2Bit4")
  soft(I[262], "CFrame", CFrame.new(7.4159, 2.3425, 5.1038, -0.967, 0, 0.2547, 0.2287, 0.4397, 0.8685, -0.112, 0.8981, -0.4252))
  soft(I[262], "Size", Vector3.new(1.3083, 1.7627, 1.2096))
  soft(I[262], "Color", Color3.new(1, 1, 1))
  soft(I[262], "Material", Enum.Material.SmoothPlastic)
  soft(I[262], "Transparency", 1)
  pcall(function() I[262].DoubleSided = true end)
  I[262].Anchored = true; I[262].CanCollide = false; I[262].CanQuery = false; I[262].CanTouch = false; I[262].CastShadow = false
  I[262].Parent = folder
  I[263] = Instance.new("SurfaceAppearance"); I[263].Name = "Look"
  I[263]:SetAttribute("SimPath", "Break2Bit4.Look")
  soft(I[263], "Color", Color3.new(0.8607, 1.0243, 1.074))
  I[263].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[263], tex(assets, "sim:cc_ice__em"))
  soft(I[263], "EmissiveStrength", 1.1)
  soft(I[263], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[263].Parent = I[262]
  I[264] = Instance.new("Part"); I[264].Name = "Break3"
  I[264]:SetAttribute("SimPath", "Break3")
  soft(I[264], "CFrame", CFrame.new(6.1065, 2.75, -8.0774, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[264], "Size", Vector3.new(7.2, 5.5, 7.2))
  soft(I[264], "Transparency", 1)
  I[264].Anchored = true; I[264].CanCollide = false; I[264].CanQuery = false; I[264].CanTouch = false; I[264].CastShadow = false
  I[264].Parent = folder
  I[265] = Instance.new("ParticleEmitter"); I[265].Name = "Slivers"
  I[265]:SetAttribute("SimPath", "Break3.Slivers")
  soft(I[265], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[265], "Brightness", 6)
  soft(I[265], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[265], "Drag", 1.328)
  soft(I[265], "Enabled", true)
  soft(I[265], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[265], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[265], "FlipbookStartRandom", true)
  soft(I[265], "Lifetime", NumberRange.new(0.75, 1.5))
  soft(I[265], "LightInfluence", 0)
  soft(I[265], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[265], "Rate", 0)
  soft(I[265], "Rotation", NumberRange.new(90, 90))
  soft(I[265], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[265], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.125, 0.45), NumberSequenceKeypoint.new(0.7, 0.825, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[265], "Speed", NumberRange.new(11.8046, 33.9382))
  soft(I[265], "SpreadAngle", Vector2.new(60, 60))
  I[265].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[265], "ZOffset", 1)
  I[265].Rate = 0
  I[265].Parent = I[264]
  I[266] = Instance.new("ParticleEmitter"); I[266].Name = "Powder"
  I[266]:SetAttribute("SimPath", "Break3.Powder")
  soft(I[266], "Brightness", 4.5)
  soft(I[266], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[266], "Drag", 1.476)
  soft(I[266], "Enabled", true)
  soft(I[266], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[266], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[266], "FlipbookBlendFrames", false)
  soft(I[266], "Lifetime", NumberRange.new(0.675, 1.2))
  soft(I[266], "LightInfluence", 0)
  soft(I[266], "Rate", 0)
  soft(I[266], "Rotation", NumberRange.new(0, 360))
  soft(I[266], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[266], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(0.3, 2.55, 0.75), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[266], "Speed", NumberRange.new(2.2134, 6.6401))
  I[266].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[266], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.1, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  I[266].Rate = 0
  I[266].Parent = I[264]
  I[267] = Instance.new("ParticleEmitter"); I[267].Name = "Glint"
  I[267]:SetAttribute("SimPath", "Break3.Glint")
  soft(I[267], "Brightness", 4)
  soft(I[267], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[267], "Enabled", true)
  soft(I[267], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[267], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[267], "FlipbookStartRandom", true)
  soft(I[267], "Lifetime", NumberRange.new(0.18, 0.45))
  soft(I[267], "LightEmission", 1)
  soft(I[267], "LightInfluence", 0)
  soft(I[267], "Rate", 0)
  soft(I[267], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[267], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.95, 0.6), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[267], "Speed", NumberRange.new(0.0738, 0.0738))
  I[267].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[267], "ZOffset", 4)
  I[267].Rate = 0
  I[267].Parent = I[264]
  I[268] = meshPart(assets, "sim:cc_chunk_2"); I[268].Name = "Break3Bit0"
  I[268]:SetAttribute("SimPath", "Break3Bit0")
  soft(I[268], "CFrame", CFrame.new(6.3966, 2.6771, -7.5465, 0.8833, 0, -0.4689, 0.468, -0.0634, 0.8815, -0.0297, -0.998, -0.056))
  soft(I[268], "Size", Vector3.new(1.1801, 1.5901, 1.0911))
  soft(I[268], "Color", Color3.new(1, 1, 1))
  soft(I[268], "Material", Enum.Material.SmoothPlastic)
  soft(I[268], "Transparency", 1)
  pcall(function() I[268].DoubleSided = true end)
  I[268].Anchored = true; I[268].CanCollide = false; I[268].CanQuery = false; I[268].CanTouch = false; I[268].CastShadow = false
  I[268].Parent = folder
  I[269] = Instance.new("SurfaceAppearance"); I[269].Name = "Look"
  I[269]:SetAttribute("SimPath", "Break3Bit0.Look")
  soft(I[269], "Color", Color3.new(0.8573, 0.9664, 1.0858))
  I[269].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[269], tex(assets, "sim:cc_ice__em"))
  soft(I[269], "EmissiveStrength", 1.1)
  soft(I[269], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[269].Parent = I[268]
  I[270] = meshPart(assets, "sim:cc_chunk_0"); I[270].Name = "Break3Bit1"
  I[270]:SetAttribute("SimPath", "Break3Bit1")
  soft(I[270], "CFrame", CFrame.new(5.8419, 2.7498, -7.7586, 0.2919, 0, -0.9564, -0.8063, 0.5379, -0.2461, 0.5145, 0.843, 0.157))
  soft(I[270], "Size", Vector3.new(0.6796, 1.0934, 0.616))
  soft(I[270], "Color", Color3.new(1, 1, 1))
  soft(I[270], "Material", Enum.Material.SmoothPlastic)
  soft(I[270], "Transparency", 1)
  pcall(function() I[270].DoubleSided = true end)
  I[270].Anchored = true; I[270].CanCollide = false; I[270].CanQuery = false; I[270].CanTouch = false; I[270].CastShadow = false
  I[270].Parent = folder
  I[271] = Instance.new("SurfaceAppearance"); I[271].Name = "Look"
  I[271]:SetAttribute("SimPath", "Break3Bit1.Look")
  soft(I[271], "Color", Color3.new(0.8847, 1.0044, 0.8817))
  I[271].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[271], tex(assets, "sim:cc_ice__em"))
  soft(I[271], "EmissiveStrength", 1.1)
  soft(I[271], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[271].Parent = I[270]
  I[272] = meshPart(assets, "sim:cc_chunk_1"); I[272].Name = "Break3Bit2"
  I[272]:SetAttribute("SimPath", "Break3Bit2")
  soft(I[272], "CFrame", CFrame.new(6.3199, 2.3229, -7.5483, 0.978, 0, -0.2085, 0.1942, -0.3644, 0.9108, -0.076, -0.9313, -0.3564))
  soft(I[272], "Size", Vector3.new(0.9567, 1.4869, 0.7359))
  soft(I[272], "Color", Color3.new(1, 1, 1))
  soft(I[272], "Material", Enum.Material.SmoothPlastic)
  soft(I[272], "Transparency", 1)
  pcall(function() I[272].DoubleSided = true end)
  I[272].Anchored = true; I[272].CanCollide = false; I[272].CanQuery = false; I[272].CanTouch = false; I[272].CastShadow = false
  I[272].Parent = folder
  I[273] = Instance.new("SurfaceAppearance"); I[273].Name = "Look"
  I[273]:SetAttribute("SimPath", "Break3Bit2.Look")
  soft(I[273], "Color", Color3.new(1.0734, 0.9247, 0.9403))
  I[273].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[273], tex(assets, "sim:cc_ice__em"))
  soft(I[273], "EmissiveStrength", 1.1)
  soft(I[273], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[273].Parent = I[272]
  I[274] = meshPart(assets, "sim:cc_chunk_2"); I[274].Name = "Break3Bit3"
  I[274]:SetAttribute("SimPath", "Break3Bit3")
  soft(I[274], "CFrame", CFrame.new(6.4887, 2.4884, -8.2985, -0.281, 0, -0.9597, -0.113, -0.993, 0.0331, -0.953, 0.1177, 0.279))
  soft(I[274], "Size", Vector3.new(0.8983, 1.2104, 0.8306))
  soft(I[274], "Color", Color3.new(1, 1, 1))
  soft(I[274], "Material", Enum.Material.SmoothPlastic)
  soft(I[274], "Transparency", 1)
  pcall(function() I[274].DoubleSided = true end)
  I[274].Anchored = true; I[274].CanCollide = false; I[274].CanQuery = false; I[274].CanTouch = false; I[274].CastShadow = false
  I[274].Parent = folder
  I[275] = Instance.new("SurfaceAppearance"); I[275].Name = "Look"
  I[275]:SetAttribute("SimPath", "Break3Bit3.Look")
  soft(I[275], "Color", Color3.new(0.8643, 1.0938, 0.8557))
  I[275].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[275], tex(assets, "sim:cc_ice__em"))
  soft(I[275], "EmissiveStrength", 1.1)
  soft(I[275], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[275].Parent = I[274]
  I[276] = meshPart(assets, "sim:cc_chunk_0"); I[276].Name = "Break3Bit4"
  I[276]:SetAttribute("SimPath", "Break3Bit4")
  soft(I[276], "CFrame", CFrame.new(6.6527, 2.3179, -7.7705, 0.9344, 0, -0.3562, 0.1523, 0.9039, 0.3997, 0.3219, -0.4277, 0.8446))
  soft(I[276], "Size", Vector3.new(0.6527, 1.0501, 0.5916))
  soft(I[276], "Color", Color3.new(1, 1, 1))
  soft(I[276], "Material", Enum.Material.SmoothPlastic)
  soft(I[276], "Transparency", 1)
  pcall(function() I[276].DoubleSided = true end)
  I[276].Anchored = true; I[276].CanCollide = false; I[276].CanQuery = false; I[276].CanTouch = false; I[276].CastShadow = false
  I[276].Parent = folder
  I[277] = Instance.new("SurfaceAppearance"); I[277].Name = "Look"
  I[277]:SetAttribute("SimPath", "Break3Bit4.Look")
  soft(I[277], "Color", Color3.new(0.9361, 0.9387, 0.9812))
  I[277].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[277], tex(assets, "sim:cc_ice__em"))
  soft(I[277], "EmissiveStrength", 1.1)
  soft(I[277], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[277].Parent = I[276]
  I[278] = Instance.new("Part"); I[278].Name = "Last"
  I[278]:SetAttribute("SimPath", "Last")
  soft(I[278], "CFrame", CFrame.new(0, 0.45, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[278], "Size", Vector3.new(4.8, 0.1, 4.8))
  soft(I[278], "Transparency", 1)
  I[278].Anchored = true; I[278].CanCollide = false; I[278].CanQuery = false; I[278].CanTouch = false; I[278].CastShadow = false
  I[278].Parent = folder
  I[279] = Instance.new("Attachment"); I[279].Name = "A"
  I[279]:SetAttribute("SimPath", "Last.A")
  soft(I[279], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[279].Parent = I[278]
  I[280] = Instance.new("ParticleEmitter"); I[280].Name = "Ring0"
  I[280]:SetAttribute("SimPath", "Last.A.Ring0")
  soft(I[280], "Brightness", 5)
  soft(I[280], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[280], "Enabled", true)
  soft(I[280], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[280], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[280], "FlipbookBlendFrames", false)
  soft(I[280], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[280], "LightEmission", 0.2)
  soft(I[280], "LightInfluence", 0)
  soft(I[280], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[280], "Rate", 0)
  soft(I[280], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4, 0), NumberSequenceKeypoint.new(1, 20, 0)}))
  soft(I[280], "Speed", NumberRange.new(0.0074, 0.0074))
  I[280].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[280], "ZOffset", 0.3)
  I[280].Rate = 0
  I[280].Parent = I[279]
  I[281] = Instance.new("ParticleEmitter"); I[281].Name = "Race"
  I[281]:SetAttribute("SimPath", "Last.Race")
  soft(I[281], "Brightness", 4)
  soft(I[281], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[281], "Drag", 3.689)
  soft(I[281], "Enabled", true)
  soft(I[281], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[281], "LightEmission", 0.6)
  soft(I[281], "LightInfluence", 0)
  soft(I[281], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[281], "Rate", 0)
  soft(I[281], "Rotation", NumberRange.new(90, 90))
  soft(I[281], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[281], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[281], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.56, 0.96), NumberSequenceKeypoint.new(0.5, 1.92, 0.64), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[281], "Speed", NumberRange.new(35.4138, 77.9104))
  soft(I[281], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[281].Texture = tex(assets, "sim:spark_needle")
  I[281].Rate = 0
  I[281].Parent = I[278]
  I[282] = Instance.new("Part"); I[282].Name = "LastSnow"
  I[282]:SetAttribute("SimPath", "LastSnow")
  soft(I[282], "CFrame", CFrame.new(0, 3.68, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[282], "Size", Vector3.new(8, 0.5, 8))
  soft(I[282], "Transparency", 1)
  I[282].Anchored = true; I[282].CanCollide = false; I[282].CanQuery = false; I[282].CanTouch = false; I[282].CastShadow = false
  I[282].Parent = folder
  I[283] = Instance.new("ParticleEmitter"); I[283].Name = "Puffs"
  I[283]:SetAttribute("SimPath", "LastSnow.Puffs")
  soft(I[283], "Acceleration", Vector3.new(0, 1.568, 0))
  soft(I[283], "Brightness", 4.5)
  soft(I[283], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[283], "Drag", 2.213)
  soft(I[283], "Enabled", true)
  soft(I[283], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[283], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[283], "FlipbookBlendFrames", false)
  soft(I[283], "Lifetime", NumberRange.new(0.825, 1.5))
  soft(I[283], "LightInfluence", 0)
  soft(I[283], "Rate", 0)
  soft(I[283], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[283], "Rotation", NumberRange.new(0, 360))
  soft(I[283], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[283], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[283], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0.32), NumberSequenceKeypoint.new(0.3, 2.72, 0.8), NumberSequenceKeypoint.new(0.6, 2.24, 0.64), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[283], "Speed", NumberRange.new(21.2483, 37.7747))
  I[283].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[283], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[283].Rate = 0
  I[283].Parent = I[282]
  I[284] = Instance.new("Part"); I[284].Name = "Lamp"
  I[284]:SetAttribute("SimPath", "Lamp")
  soft(I[284], "CFrame", CFrame.new(0, 5, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[284], "Size", Vector3.new(1, 1, 1))
  soft(I[284], "Transparency", 1)
  I[284].Anchored = true; I[284].CanCollide = false; I[284].CanQuery = false; I[284].CanTouch = false; I[284].CastShadow = false
  I[284].Parent = folder
  I[285] = Instance.new("PointLight"); I[285].Name = "L"
  I[285]:SetAttribute("SimPath", "Lamp.L")
  soft(I[285], "Brightness", 0)
  soft(I[285], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[285], "Enabled", true)
  soft(I[285], "Range", 44)
  I[285].Parent = I[284]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil0.T0" then I[12].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil0.T1" then I[12].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil1.T0" then I[16].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil1.T1" then I[16].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil2.T0" then I[20].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil2.T1" then I[20].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil3.T0" then I[24].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil3.T1" then I[24].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Body.T0" then I[47].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Body.T1" then I[47].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Dive0.T0" then I[54].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Dive0.T1" then I[54].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Dive1.T0" then I[58].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Dive1.T1" then I[58].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Dive2.T0" then I[62].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Dive2.T1" then I[62].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Dive3.T0" then I[66].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Dive3.T1" then I[66].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T0" then I[178].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T1" then I[178].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T0" then I[182].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T1" then I[182].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T0" then I[186].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T1" then I[186].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T0" then I[190].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T1" then I[190].Attachment1 = d end end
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

function M.play(h)
  do local UIS = game:GetService("UserInputService"); if UIS.TouchEnabled and not UIS.KeyboardEnabled then for _, d in h.folder:GetDescendants() do if d:IsA("Highlight") and d.Parent and d.Parent:IsA("BasePart") and d.Parent.Material == Enum.Material.Glass and d.FillTransparency >= 1 and d.OutlineTransparency >= 1 then d:Destroy() end end end end
  if h.caster then M.animate(h, h.caster) end
  for _, d in h.folder:GetDescendants() do if d:IsA("Highlight") and d:GetAttribute("AdorneeCaster") then d.Adornee = h.caster end; if d:IsA("Highlight") and d:GetAttribute("AdorneeTarget") then d.Adornee = h.target end; if d:IsA("Highlight") and d:GetAttribute("AdorneeActor") and h.actorModels then d.Adornee = h.actorModels[d:GetAttribute("AdorneeActor")] end end
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(21, 11.5, -29), Vector3.new(0, 8.4, -0.5)); cam.FieldOfView = 58 end
  task.delay(0.0000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 112.93 end)
  task.delay(0.0000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(0.701, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.1109, function() local x = find(h, "Stand0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.1109, function() local x = find(h, "Stand0"); TweenService:Create(x, TweenInfo.new(0.6601, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(13, 0.05, 13)}):Play() end)
  task.delay(0.1109, function() local x = find(h, "Stand1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.1109, function() local x = find(h, "Stand1"); TweenService:Create(x, TweenInfo.new(0.7933, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(9.62, 0.05, 9.62)}):Play() end)
  task.delay(0.1109, function() local x = find(h, "Stand2"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.1109, function() local x = find(h, "Stand2"); TweenService:Create(x, TweenInfo.new(0.9282, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(14.95, 0.05, 14.95)}):Play() end)
  task.delay(0.1869, function() local x = find(h, "Coil0"); local P = {Vector3.new(4.698, 0.4, 1.71), Vector3.new(4.12, 0.45, 2.575), Vector3.new(3.393, 0.5, 3.276), Vector3.new(2.558, 0.55, 3.793), Vector3.new(1.661, 0.6, 4.111), Vector3.new(0.745, 0.65, 4.226), Vector3.new(-0.145, 0.7, 4.147), Vector3.new(-0.97, 0.75, 3.889), Vector3.new(-1.695, 0.8, 3.475), Vector3.new(-2.293, 0.85, 2.935), Vector3.new(-2.745, 0.9, 2.303), Vector3.new(-3.039, 0.95, 1.616), Vector3.new(-3.172, 1, 0.91), Vector3.new(-3.151, 1.05, 0.22), Vector3.new(-2.987, 1.1, -0.42), Vector3.new(-2.702, 1.15, -0.983), Vector3.new(-2.318, 1.2, -1.448), Vector3.new(-1.864, 1.25, -1.8), Vector3.new(-1.37, 1.3, -2.031), Vector3.new(-0.865, 1.35, -2.14), Vector3.new(-0.376, 1.4, -2.134), Vector3.new(0.071, 1.45, -2.024), Vector3.new(0.456, 1.5, -1.827), Vector3.new(0.763, 1.55, -1.565), Vector3.new(0.985, 1.6, -1.261)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.6469, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1869, function() local x = find(h, "Coil0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1869, function() local x = find(h, "Coil2"); local P = {Vector3.new(-4.698, 0.4, -1.71), Vector3.new(-4.12, 0.45, -2.575), Vector3.new(-3.393, 0.5, -3.276), Vector3.new(-2.558, 0.55, -3.793), Vector3.new(-1.661, 0.6, -4.111), Vector3.new(-0.745, 0.65, -4.226), Vector3.new(0.145, 0.7, -4.147), Vector3.new(0.97, 0.75, -3.889), Vector3.new(1.695, 0.8, -3.475), Vector3.new(2.293, 0.85, -2.935), Vector3.new(2.745, 0.9, -2.303), Vector3.new(3.039, 0.95, -1.616), Vector3.new(3.172, 1, -0.91), Vector3.new(3.151, 1.05, -0.22), Vector3.new(2.987, 1.1, 0.42), Vector3.new(2.702, 1.15, 0.983), Vector3.new(2.318, 1.2, 1.448), Vector3.new(1.864, 1.25, 1.8), Vector3.new(1.37, 1.3, 2.031), Vector3.new(0.865, 1.35, 2.14), Vector3.new(0.376, 1.4, 2.134), Vector3.new(-0.071, 1.45, 2.024), Vector3.new(-0.456, 1.5, 1.827), Vector3.new(-0.763, 1.55, 1.565), Vector3.new(-0.985, 1.6, 1.261)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.6469, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1869, function() local x = find(h, "Coil2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.3752, function() local x = find(h, "Stand0"); TweenService:Create(x, TweenInfo.new(2.0248, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.3752, function() local x = find(h, "Stand1"); TweenService:Create(x, TweenInfo.new(2.0248, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.3752, function() local x = find(h, "Stand2"); TweenService:Create(x, TweenInfo.new(2.0248, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.3752, function() local x = find(h, "Coil1"); local P = {Vector3.new(-1.71, 0.4, 4.698), Vector3.new(-2.575, 0.45, 4.12), Vector3.new(-3.276, 0.5, 3.393), Vector3.new(-3.793, 0.55, 2.558), Vector3.new(-4.111, 0.6, 1.661), Vector3.new(-4.226, 0.65, 0.745), Vector3.new(-4.147, 0.7, -0.145), Vector3.new(-3.889, 0.75, -0.97), Vector3.new(-3.475, 0.8, -1.695), Vector3.new(-2.935, 0.85, -2.293), Vector3.new(-2.303, 0.9, -2.745), Vector3.new(-1.616, 0.95, -3.039), Vector3.new(-0.91, 1, -3.172), Vector3.new(-0.22, 1.05, -3.151), Vector3.new(0.42, 1.1, -2.987), Vector3.new(0.983, 1.15, -2.702), Vector3.new(1.448, 1.2, -2.318), Vector3.new(1.8, 1.25, -1.864), Vector3.new(2.031, 1.3, -1.37), Vector3.new(2.14, 1.35, -0.865), Vector3.new(2.134, 1.4, -0.376), Vector3.new(2.024, 1.45, 0.071), Vector3.new(1.827, 1.5, 0.456), Vector3.new(1.565, 1.55, 0.763), Vector3.new(1.261, 1.6, 0.985)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5908, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.3752, function() local x = find(h, "Coil1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.3752, function() local x = find(h, "Coil3"); local P = {Vector3.new(1.71, 0.4, -4.698), Vector3.new(2.575, 0.45, -4.12), Vector3.new(3.276, 0.5, -3.393), Vector3.new(3.793, 0.55, -2.558), Vector3.new(4.111, 0.6, -1.661), Vector3.new(4.226, 0.65, -0.745), Vector3.new(4.147, 0.7, 0.145), Vector3.new(3.889, 0.75, 0.97), Vector3.new(3.475, 0.8, 1.695), Vector3.new(2.935, 0.85, 2.293), Vector3.new(2.303, 0.9, 2.745), Vector3.new(1.616, 0.95, 3.039), Vector3.new(0.91, 1, 3.172), Vector3.new(0.22, 1.05, 3.151), Vector3.new(-0.42, 1.1, 2.987), Vector3.new(-0.983, 1.15, 2.702), Vector3.new(-1.448, 1.2, 2.318), Vector3.new(-1.8, 1.25, 1.864), Vector3.new(-2.031, 1.3, 1.37), Vector3.new(-2.14, 1.35, 0.865), Vector3.new(-2.134, 1.4, 0.376), Vector3.new(-2.024, 1.45, -0.071), Vector3.new(-1.827, 1.5, -0.456), Vector3.new(-1.565, 1.55, -0.763), Vector3.new(-1.261, 1.6, -0.985)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5908, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.3752, function() local x = find(h, "Coil3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7333, function() local x = find(h, "Body"); if not x then return end; x.CFrame = h.origin * CFrame.new(-0.15, 4.623, -0.782, 1, 0, 0, 0, 1, 0, 0, 0, 1) end)
  task.delay(0.7333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.232, 5.361, -0.752, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.232, 5.361, -0.752, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.327, 6.101, -0.711, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.327, 6.101, -0.711, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7799, function() local x = find(h, "Jump.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7799, function() local x = find(h, "Jump.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7799, function() local x = find(h, "Jump.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7799, function() local x = find(h, "Jump.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7799, function() local x = find(h, "Jump.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7799, function() local x = find(h, "JumpSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7799, function() local x = find(h, "JumpRing.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7799, function() local x = find(h, "JumpRing.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(24) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7799, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.08 end)
  task.delay(0.7799, function() if h.screen == false then return end; camfx("shake", {amp = 0.35, freq = 26, time = 0.28}) end)
  task.delay(0.7800, function() local x = find(h, "Body.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7800, function() local x = find(h, "Body.Wake"); if not x then return end; x.Rate = 70 end)
  task.delay(0.7800, function() local x = find(h, "Body.Wake"); if not x then return end; x.Enabled = true task.delay(0.47, function() local x = find(h, "Body.Wake"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.435, 6.893, -0.652, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.435, 6.893, -0.652, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.8249, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(0.8333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.547, 7.807, -0.563, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.547, 7.807, -0.563, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.8337, function() local x = find(h, "Coil0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.8337, function() local x = find(h, "Coil2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.8337, function() local x = find(h, "JumpRingSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8602, function() local x = find(h, "JumpSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.653, 8.875, -0.436, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.653, 8.875, -0.436, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.9000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.736, 10.069, -0.271, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.736, 10.069, -0.271, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.9129, function() local x = find(h, "Jump.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.781, 11.378, -0.078, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.781, 11.378, -0.078, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.9659, function() local x = find(h, "Coil1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.9659, function() local x = find(h, "Coil3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.9667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.772, 12.79, 0.142, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.772, 12.79, 0.142, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.0000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.698, 14.286, 0.36, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.698, 14.286, 0.36, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.0333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.559, 15.932, 0.551, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.559, 15.932, 0.551, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.0484, function() local x = find(h, "JumpRing.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.356, 17.831, 0.699, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.356, 17.831, 0.699, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.1000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.12, 19.39, 0.776, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.12, 19.39, 0.776, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.1333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.122, 20.145, 0.775, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.122, 20.145, 0.775, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.1667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.366, 20.217, 0.694, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.366, 20.217, 0.694, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.2000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.571, 20.015, 0.539, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.571, 20.015, 0.539, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.2333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.71, 19.88, 0.334, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.71, 19.88, 0.334, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.2500, function() local x = find(h, "Body.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.2667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.78, 19.88, 0.087, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.78, 19.88, 0.087, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.2670, function() local x = find(h, "Sky.A.Point"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2670, function() local x = find(h, "Sky.A.Flake"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2670, function() local x = find(h, "Sky.A.Glow"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2670, function() local x = find(h, "SkyPull.Pull"); if not x then return end; x.Rate = 82.82 end)
  task.delay(1.2670, function() local x = find(h, "SkyPull.Pull"); if not x then return end; x.Enabled = true task.delay(0.6583, function() local x = find(h, "SkyPull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.763, 19.88, -0.183, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.763, 19.88, -0.183, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.3333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.658, 19.88, -0.428, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.658, 19.88, -0.428, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.3667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.487, 19.88, -0.615, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.487, 19.88, -0.615, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.4000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.178, 19.88, -0.764, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.178, 19.88, -0.764, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.4245, function() local x = find(h, "Aim0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(1.4245, function() local x = find(h, "Aim0"); TweenService:Create(x, TweenInfo.new(0.9095, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(13, 0.05, 13)}):Play() end)
  task.delay(1.4245, function() local x = find(h, "Aim0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.043); local ang = math.rad(26.75 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.043 then c:Disconnect() end end) end)
  task.delay(1.4245, function() local x = find(h, "Aim1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.043); local ang = math.rad(-26.75 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.043 then c:Disconnect() end end) end)
  task.delay(1.4333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.203, 19.88, -0.758, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.203, 19.88, -0.758, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.4667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.46, 19.88, -0.636, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.46, 19.88, -0.636, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.554, 19.88, -0.555, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.554, 19.88, -0.555, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.718, 19.883, -0.314, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.718, 19.883, -0.314, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.5667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.775, 19.889, 0.095, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.775, 19.889, 0.095, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.6000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.652, 19.893, 0.428, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.652, 19.893, 0.428, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.6333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.521, 19.887, 0.583, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.521, 19.887, 0.583, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.6388, function() local x = find(h, "Aim1"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(1.6388, function() local x = find(h, "Aim1"); TweenService:Create(x, TweenInfo.new(0.8017, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(7.8, 0.05, 7.8)}):Play() end)
  task.delay(1.6667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.355, 19.868, 0.706, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.355, 19.868, 0.706, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.7000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.088, 19.837, 0.797, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.088, 19.837, 0.797, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.7333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.516, 19.796, 0.632, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.516, 19.796, 0.632, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.7667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.724, 19.744, 0.408, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.724, 19.744, 0.408, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.8000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.813, 19.686, 0.237, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.813, 19.686, 0.237, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.8333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.835, 19.638, -0.21, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.835, 19.638, -0.21, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.8482, function() local x = find(h, "Aim2"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(1.8482, function() local x = find(h, "Aim2"); TweenService:Create(x, TweenInfo.new(0.6598, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(15.6, 0.05, 15.6)}):Play() end)
  task.delay(1.8667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.556, 19.577, -0.669, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.556, 19.577, -0.669, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.9000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.139, 19.466, -0.859, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.139, 19.466, -0.859, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.9333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.073, 19.275, -0.862, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.073, 19.275, -0.862, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.9667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.099, 19.043, -0.852, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.099, 19.043, -0.852, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.9741, function() local x = find(h, "Dive0"); local P = {Vector3.new(3.4, 18, -0.8), Vector3.new(3.165, 17.32, 0.22799999999999998), Vector3.new(2.634, 16.64, 1.1139999999999999), Vector3.new(1.872, 15.96, 1.776), Vector3.new(0.962, 15.28, 2.16), Vector3.new(0, 14.6, 2.24), Vector3.new(-0.917, 13.92, 2.0229999999999997), Vector3.new(-1.702, 13.24, 1.543), Vector3.new(-2.285, 12.56, 0.8599999999999999), Vector3.new(-2.617, 11.88, 0.04999999999999993), Vector3.new(-2.68, 11.2, -0.8), Vector3.new(-2.48, 10.52, -1.606), Vector3.new(-2.052, 9.84, -2.2910000000000004), Vector3.new(-1.448, 9.16, -2.793), Vector3.new(-0.739, 8.48, -3.075), Vector3.new(0, 7.8, -3.12), Vector3.new(0.695, 7.12, -2.9379999999999997), Vector3.new(1.279, 6.44, -2.56), Vector3.new(1.702, 5.76, -2.037), Vector3.new(1.933, 5.08, -1.428), Vector3.new(1.96, 4.4, -0.8), Vector3.new(1.796, 3.72, -0.21700000000000008), Vector3.new(1.469, 3.04, 0.2669999999999999), Vector3.new(1.025, 2.36, 0.611), Vector3.new(0.517, 1.68, 0.79), Vector3.new(0, 1, 0.8)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4037, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9741, function() local x = find(h, "Dive0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9741, function() local x = find(h, "Dive1"); local P = {Vector3.new(0, 18, 2.5999999999999996), Vector3.new(-1.028, 17.32, 2.365), Vector3.new(-1.914, 16.64, 1.8339999999999999), Vector3.new(-2.576, 15.96, 1.072), Vector3.new(-2.96, 15.28, 0.16199999999999992), Vector3.new(-3.04, 14.6, -0.8), Vector3.new(-2.823, 13.92, -1.717), Vector3.new(-2.343, 13.24, -2.502), Vector3.new(-1.66, 12.56, -3.085), Vector3.new(-0.85, 11.88, -3.417), Vector3.new(0, 11.2, -3.4800000000000004), Vector3.new(0.806, 10.52, -3.2800000000000002), Vector3.new(1.491, 9.84, -2.8520000000000003), Vector3.new(1.993, 9.16, -2.248), Vector3.new(2.275, 8.48, -1.5390000000000001), Vector3.new(2.32, 7.8, -0.8), Vector3.new(2.138, 7.12, -0.1050000000000001), Vector3.new(1.76, 6.44, 0.47899999999999987), Vector3.new(1.237, 5.76, 0.9019999999999999), Vector3.new(0.628, 5.08, 1.133), Vector3.new(0, 4.4, 1.16), Vector3.new(-0.583, 3.72, 0.996), Vector3.new(-1.067, 3.04, 0.669), Vector3.new(-1.411, 2.36, 0.22499999999999987), Vector3.new(-1.59, 1.68, -0.28300000000000003), Vector3.new(-1.6, 1, -0.8)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4037, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9741, function() local x = find(h, "Dive1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9741, function() local x = find(h, "Dive2"); local P = {Vector3.new(-3.4, 18, -0.8), Vector3.new(-3.165, 17.32, -1.828), Vector3.new(-2.634, 16.64, -2.714), Vector3.new(-1.872, 15.96, -3.3760000000000003), Vector3.new(-0.962, 15.28, -3.76), Vector3.new(0, 14.6, -3.84), Vector3.new(0.917, 13.92, -3.623), Vector3.new(1.702, 13.24, -3.143), Vector3.new(2.285, 12.56, -2.46), Vector3.new(2.617, 11.88, -1.65), Vector3.new(2.68, 11.2, -0.8), Vector3.new(2.48, 10.52, 0.006000000000000005), Vector3.new(2.052, 9.84, 0.6910000000000001), Vector3.new(1.448, 9.16, 1.193), Vector3.new(0.739, 8.48, 1.4749999999999999), Vector3.new(0, 7.8, 1.5199999999999998), Vector3.new(-0.695, 7.12, 1.3379999999999999), Vector3.new(-1.279, 6.44, 0.96), Vector3.new(-1.702, 5.76, 0.43700000000000006), Vector3.new(-1.933, 5.08, -0.17200000000000004), Vector3.new(-1.96, 4.4, -0.8), Vector3.new(-1.796, 3.72, -1.383), Vector3.new(-1.469, 3.04, -1.867), Vector3.new(-1.025, 2.36, -2.2110000000000003), Vector3.new(-0.517, 1.68, -2.39), Vector3.new(0, 1, -2.4000000000000004)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4037, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9741, function() local x = find(h, "Dive2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9741, function() local x = find(h, "Dive3"); local P = {Vector3.new(0, 18, -4.2), Vector3.new(1.028, 17.32, -3.965), Vector3.new(1.914, 16.64, -3.434), Vector3.new(2.576, 15.96, -2.672), Vector3.new(2.96, 15.28, -1.762), Vector3.new(3.04, 14.6, -0.8), Vector3.new(2.823, 13.92, 0.11699999999999999), Vector3.new(2.343, 13.24, 0.9019999999999999), Vector3.new(1.66, 12.56, 1.485), Vector3.new(0.85, 11.88, 1.817), Vector3.new(0, 11.2, 1.8800000000000001), Vector3.new(-0.806, 10.52, 1.68), Vector3.new(-1.491, 9.84, 1.252), Vector3.new(-1.993, 9.16, 0.6479999999999999), Vector3.new(-2.275, 8.48, -0.061000000000000054), Vector3.new(-2.32, 7.8, -0.8), Vector3.new(-2.138, 7.12, -1.495), Vector3.new(-1.76, 6.44, -2.0789999999999997), Vector3.new(-1.237, 5.76, -2.502), Vector3.new(-0.628, 5.08, -2.733), Vector3.new(0, 4.4, -2.76), Vector3.new(0.583, 3.72, -2.596), Vector3.new(1.067, 3.04, -2.269), Vector3.new(1.411, 2.36, -1.825), Vector3.new(1.59, 1.68, -1.3170000000000002), Vector3.new(1.6, 1, -0.8)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4037, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9741, function() local x = find(h, "Dive3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.044, 18.719, -0.848, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.044, 18.719, -0.848, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.0200, function() local x = find(h, "Body.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0200, function() local x = find(h, "Body.Wake"); if not x then return end; x.Rate = 45 end)
  task.delay(2.0200, function() local x = find(h, "Body.Wake"); if not x then return end; x.Enabled = true task.delay(0.3799999999999999, function() local x = find(h, "Body.Wake"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0200, function() local x = find(h, "Body.Flame"); if not x then return end; x.Rate = 62 end)
  task.delay(2.0200, function() local x = find(h, "Body.Flame"); if not x then return end; x.Enabled = true task.delay(0.3799999999999999, function() local x = find(h, "Body.Flame"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0200, function() local x = find(h, "Body.Shed"); if not x then return end; x.Rate = 70 end)
  task.delay(2.0200, function() local x = find(h, "Body.Shed"); if not x then return end; x.Enabled = true task.delay(0.3799999999999999, function() local x = find(h, "Body.Shed"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 18.23, -0.842, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 18.23, -0.842, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.0667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 17.552, -0.839, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 17.552, -0.839, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 16.708, -0.84, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 16.708, -0.84, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.1333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 15.683, -0.842, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 15.683, -0.842, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.1667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 14.469, -0.842, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 14.469, -0.842, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 13.082, -0.844, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 13.082, -0.844, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2245, function() local x = find(h, "Aim0"); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.2245, function() local x = find(h, "Aim1"); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.2245, function() local x = find(h, "Aim2"); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.2333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 11.485, -0.845, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 11.485, -0.845, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 9.599, -0.84, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 9.599, -0.84, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.3000, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 7.066, -0.825, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 7.066, -0.825, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.3333, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.478, -0.808, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 4.478, -0.808, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.3667, function() local x = find(h, "Body"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.688, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 2.688, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.3778, function() local x = find(h, "Dive0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.3778, function() local x = find(h, "Dive1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.3778, function() local x = find(h, "Dive2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.3778, function() local x = find(h, "Dive3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.4000, function() local x = find(h, "Body.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.4000, function() local x = find(h, "Boom.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4000, function() local x = find(h, "Boom.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4000, function() local x = find(h, "Boom.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4000, function() local x = find(h, "Boom.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(36) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4000, function() local x = find(h, "Boom.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(34) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4000, function() local x = find(h, "BoomSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(46) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4000, function() local x = find(h, "Wave.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4000, function() local x = find(h, "Wave.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(52) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4000, function() local x = find(h, "WaveDome"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(2.4000, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(46, 16.56, 46)}):Play() end)
  task.delay(2.4000, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 8.33, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 8.33, -0.8, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.4000, function() local x = find(h, "Frost0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(2.4000, function() local x = find(h, "Frost0"); TweenService:Create(x, TweenInfo.new(0.216, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(36, 0.05, 36)}):Play() end)
  task.delay(2.4000, function() local x = find(h, "Frost1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(2.4000, function() local x = find(h, "Frost1"); TweenService:Create(x, TweenInfo.new(0.2875, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(26.64, 0.05, 26.64)}):Play() end)
  task.delay(2.4000, function() local x = find(h, "Frost2"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(2.4000, function() local x = find(h, "Frost2"); TweenService:Create(x, TweenInfo.new(0.375, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(17.28, 0.05, 17.28)}):Play() end)
  task.delay(2.4000, function() local x = find(h, "Frost3"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(2.4000, function() local x = find(h, "Frost3"); TweenService:Create(x, TweenInfo.new(0.4625, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(41.4, 0.05, 41.4)}):Play() end)
  task.delay(2.4000, function() local x = find(h, "Crater"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4000, function() local x = find(h, "Crater"); x.Size = Vector3.new(6.3008, 0.05, 6.5458); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(10.5014, 2.1849, 10.9096)}):Play() end)
  task.delay(2.4000, function() local x = find(h, "Crater"); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0433, 0.4563, -0.7723, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387) or CFrame.new(0.0433, 0.4563, -0.7723, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387)}):Play() end)
  task.delay(2.4000, function() local x = find(h, "Bit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4000, function() local x = find(h, "Bit0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.2, 49.7, -12.44); x.AssemblyAngularVelocity = Vector3.new(-0.670, 3.143, -4.787) end)
  task.delay(2.4000, function() local x = find(h, "Bit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4000, function() local x = find(h, "Bit1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(25.83, 32.46, -13.32); x.AssemblyAngularVelocity = Vector3.new(-3.257, -4.051, -3.055) end)
  task.delay(2.4000, function() local x = find(h, "Bit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4000, function() local x = find(h, "Bit2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-17.31, 46.2, 20.39); x.AssemblyAngularVelocity = Vector3.new(5.519, -4.146, -6.866) end)
  task.delay(2.4000, function() local x = find(h, "Bit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4000, function() local x = find(h, "Bit3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(9.18, 56.83, -16.75); x.AssemblyAngularVelocity = Vector3.new(-6.225, 0.769, 1.485) end)
  task.delay(2.4000, function() local x = find(h, "Bit4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4000, function() local x = find(h, "Bit4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-20.99, 51.69, -18.73); x.AssemblyAngularVelocity = Vector3.new(-5.770, -2.134, 5.083) end)
  task.delay(2.4000, function() local x = find(h, "Bit5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4000, function() local x = find(h, "Bit5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-7.53, 47.63, -20.51); x.AssemblyAngularVelocity = Vector3.new(-5.542, 3.967, -6.627) end)
  task.delay(2.4000, function() local x = find(h, "Bit6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4000, function() local x = find(h, "Bit6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-22.54, 48.69, -21.97); x.AssemblyAngularVelocity = Vector3.new(-4.593, 4.793, -3.366) end)
  task.delay(2.4000, function() local x = find(h, "Bit7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4000, function() local x = find(h, "Bit7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(21.54, 33.94, -25.52); x.AssemblyAngularVelocity = Vector3.new(0.865, -5.064, -5.772) end)
  task.delay(2.4000, function() local x = find(h, "Bit8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4000, function() local x = find(h, "Bit8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(31.55, 32.78, 4.33); x.AssemblyAngularVelocity = Vector3.new(-6.305, 0.403, -4.561) end)
  task.delay(2.4000, function() local x = find(h, "Bit9"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4000, function() local x = find(h, "Bit9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-3.72, 56.36, -32.83); x.AssemblyAngularVelocity = Vector3.new(-6.580, 6.886, 5.431) end)
  task.delay(2.4000, function() local x = find(h, "Bit10"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4000, function() local x = find(h, "Bit10"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-17.27, 43.73, 22.79); x.AssemblyAngularVelocity = Vector3.new(1.910, -6.242, 1.437) end)
  task.delay(2.4000, function() local x = find(h, "Bit11"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4000, function() local x = find(h, "Bit11"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(20.98, 35.29, -10.19); x.AssemblyAngularVelocity = Vector3.new(1.510, -4.450, -6.075) end)
  task.delay(2.4000, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 2.2 end)
  task.delay(2.4000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.24 end)
  task.delay(2.4000, function() if h.screen == false then return end; camfx("shake", {amp = 1, freq = 24, time = 0.84}) end)
  task.delay(2.4270, function() local x = find(h, "WaveSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4405, function() local x = find(h, "BoomSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(46) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4450, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(2.4540, function() local x = find(h, "Twist0"); local P = {Vector3.new(5.638, 0.5, 1.252), Vector3.new(5.141, 0.812, 2.413), Vector3.new(4.406, 1.125, 3.455), Vector3.new(3.46, 1.438, 4.33), Vector3.new(2.341, 1.75, 4.995), Vector3.new(1.096, 2.062, 5.417), Vector3.new(-0.222, 2.375, 5.571), Vector3.new(-1.557, 2.688, 5.446), Vector3.new(-2.849, 3, 5.042), Vector3.new(-4.04, 3.312, 4.371), Vector3.new(-5.075, 3.625, 3.458), Vector3.new(-5.905, 3.938, 2.34), Vector3.new(-6.489, 4.25, 1.061), Vector3.new(-6.796, 4.562, -0.325), Vector3.new(-6.808, 4.875, -1.757), Vector3.new(-6.519, 5.188, -3.173), Vector3.new(-5.936, 5.5, -4.509), Vector3.new(-5.08, 5.812, -5.706), Vector3.new(-3.984, 6.125, -6.707), Vector3.new(-2.692, 6.438, -7.464), Vector3.new(-1.259, 6.75, -7.94), Vector3.new(0.255, 7.062, -8.108), Vector3.new(1.784, 7.375, -7.956), Vector3.new(3.26, 7.688, -7.485), Vector3.new(4.617, 8, -6.71), Vector3.new(5.793, 8.312, -5.661), Vector3.new(6.732, 8.625, -4.38), Vector3.new(7.39, 8.938, -2.919), Vector3.new(7.731, 9.25, -1.341), Vector3.new(7.736, 9.562, 0.287), Vector3.new(7.4, 9.875, 1.893), Vector3.new(6.731, 10.188, 3.406), Vector3.new(5.755, 10.5, 4.757), Vector3.new(4.508, 10.812, 5.884), Vector3.new(3.044, 11.125, 6.733), Vector3.new(1.422, 11.438, 7.263), Vector3.new(-0.288, 11.75, 7.445), Vector3.new(-2.011, 12.062, 7.266), Vector3.new(-3.671, 12.375, 6.727), Vector3.new(-5.195, 12.688, 5.849), Vector3.new(-6.511, 13, 4.664), Vector3.new(-7.56, 13.312, 3.22), Vector3.new(-8.291, 13.625, 1.577), Vector3.new(-8.666, 13.938, -0.194), Vector3.new(-8.665, 14.25, -2.018), Vector3.new(-8.281, 14.562, -3.814), Vector3.new(-7.526, 14.875, -5.503), Vector3.new(-6.429, 15.188, -7.009), Vector3.new(-5.033, 15.5, -8.261)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2485, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4540, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.4540, function() local x = find(h, "Twist2"); local P = {Vector3.new(-5.638, 0.5, -2.852), Vector3.new(-5.141, 0.812, -4.013), Vector3.new(-4.406, 1.125, -5.055), Vector3.new(-3.46, 1.438, -5.93), Vector3.new(-2.341, 1.75, -6.595), Vector3.new(-1.096, 2.062, -7.017), Vector3.new(0.222, 2.375, -7.171), Vector3.new(1.557, 2.688, -7.046), Vector3.new(2.849, 3, -6.642), Vector3.new(4.04, 3.312, -5.971), Vector3.new(5.075, 3.625, -5.058), Vector3.new(5.905, 3.938, -3.94), Vector3.new(6.489, 4.25, -2.661), Vector3.new(6.796, 4.562, -1.275), Vector3.new(6.808, 4.875, 0.157), Vector3.new(6.519, 5.188, 1.573), Vector3.new(5.936, 5.5, 2.909), Vector3.new(5.08, 5.812, 4.106), Vector3.new(3.984, 6.125, 5.107), Vector3.new(2.692, 6.438, 5.864), Vector3.new(1.259, 6.75, 6.34), Vector3.new(-0.255, 7.062, 6.508), Vector3.new(-1.784, 7.375, 6.356), Vector3.new(-3.26, 7.688, 5.885), Vector3.new(-4.617, 8, 5.11), Vector3.new(-5.793, 8.312, 4.061), Vector3.new(-6.732, 8.625, 2.78), Vector3.new(-7.39, 8.938, 1.319), Vector3.new(-7.731, 9.25, -0.259), Vector3.new(-7.736, 9.562, -1.887), Vector3.new(-7.4, 9.875, -3.493), Vector3.new(-6.731, 10.188, -5.006), Vector3.new(-5.755, 10.5, -6.357), Vector3.new(-4.508, 10.812, -7.484), Vector3.new(-3.044, 11.125, -8.333), Vector3.new(-1.422, 11.438, -8.863), Vector3.new(0.288, 11.75, -9.045), Vector3.new(2.011, 12.062, -8.866), Vector3.new(3.671, 12.375, -8.327), Vector3.new(5.195, 12.688, -7.449), Vector3.new(6.511, 13, -6.264), Vector3.new(7.56, 13.312, -4.82), Vector3.new(8.291, 13.625, -3.177), Vector3.new(8.666, 13.938, -1.406), Vector3.new(8.665, 14.25, 0.418), Vector3.new(8.281, 14.562, 2.214), Vector3.new(7.526, 14.875, 3.903), Vector3.new(6.429, 15.188, 5.409), Vector3.new(5.033, 15.5, 6.661)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2485, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4540, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.4675, function() local x = find(h, "Boom.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4675, function() local x = find(h, "Inner0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4675, function() local x = find(h, "Inner0"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.3258, 1.5159, -8.1595, -0.3542, -0.0252, -0.9348, 0.5421, 0.809, -0.2272, 0.762, -0.5873, -0.2729) or CFrame.new(-0.3258, 1.5159, -8.1595, -0.3542, -0.0252, -0.9348, 0.5421, 0.809, -0.2272, 0.762, -0.5873, -0.2729)}):Play() end)
  task.delay(2.4675, function() local x = find(h, "Inner0Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(2.4675, function() local x = find(h, "Inner0Glow"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.3258, 1.5159, -8.1595, -0.3542, -0.0252, -0.9348, 0.5421, 0.809, -0.2272, 0.762, -0.5873, -0.2729) or CFrame.new(-0.3258, 1.5159, -8.1595, -0.3542, -0.0252, -0.9348, 0.5421, 0.809, -0.2272, 0.762, -0.5873, -0.2729)}):Play() end)
  task.delay(2.4675, function() local x = find(h, "Inner3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4675, function() local x = find(h, "Inner3"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-8.7669, 0.6385, 0.5197, 0.5864, -0.7575, -0.2869, 0.593, 0.6428, -0.485, 0.5518, 0.1143, 0.8261) or CFrame.new(-8.7669, 0.6385, 0.5197, 0.5864, -0.7575, -0.2869, 0.593, 0.6428, -0.485, 0.5518, 0.1143, 0.8261)}):Play() end)
  task.delay(2.4675, function() local x = find(h, "Inner6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4675, function() local x = find(h, "Inner6"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(4.132, 1.3777, 5.027, 0.046, 0.3403, -0.9392, -0.5234, 0.809, 0.2676, 0.8509, 0.4792, 0.2153) or CFrame.new(4.132, 1.3777, 5.027, 0.046, 0.3403, -0.9392, -0.5234, 0.809, 0.2676, 0.8509, 0.4792, 0.2153)}):Play() end)
  task.delay(2.4675, function() local x = find(h, "Inner6Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(2.4675, function() local x = find(h, "Inner6Glow"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(4.132, 1.3777, 5.027, 0.046, 0.3403, -0.9392, -0.5234, 0.809, 0.2676, 0.8509, 0.4792, 0.2153) or CFrame.new(4.132, 1.3777, 5.027, 0.046, 0.3403, -0.9392, -0.5234, 0.809, 0.2676, 0.8509, 0.4792, 0.2153)}):Play() end)
  task.delay(2.4675, function() local x = find(h, "Inner9"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4675, function() local x = find(h, "Inner9"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.8228, 0.7605, -7.5925, -0.081, 0.4966, 0.8642, -0.6347, 0.6428, -0.4289, -0.7685, -0.5833, 0.2631) or CFrame.new(5.8228, 0.7605, -7.5925, -0.081, 0.4966, 0.8642, -0.6347, 0.6428, -0.4289, -0.7685, -0.5833, 0.2631)}):Play() end)
  task.delay(2.4810, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.4810, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(2.744, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.4864, function() local x = find(h, "Inner1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4864, function() local x = find(h, "Inner1"); TweenService:Create(x, TweenInfo.new(0.2081, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-6.0565, 0.753, -7.4071, 0.4707, -0.5116, 0.7188, -0.3455, 0.6428, 0.6837, -0.8119, -0.5701, 0.1258) or CFrame.new(-6.0565, 0.753, -7.4071, 0.4707, -0.5116, 0.7188, -0.3455, 0.6428, 0.6837, -0.8119, -0.5701, 0.1258)}):Play() end)
  task.delay(2.4864, function() local x = find(h, "Inner4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4864, function() local x = find(h, "Inner4"); TweenService:Create(x, TweenInfo.new(0.2081, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.4325, 1.5411, 5.5902, 0.9311, -0.2681, -0.2474, 0.0781, 0.809, -0.5826, 0.3563, 0.5231, 0.7742) or CFrame.new(-3.4325, 1.5411, 5.5902, 0.9311, -0.2681, -0.2474, 0.0781, 0.809, -0.5826, 0.3563, 0.5231, 0.7742)}):Play() end)
  task.delay(2.4864, function() local x = find(h, "Inner4Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(2.4864, function() local x = find(h, "Inner4Glow"); TweenService:Create(x, TweenInfo.new(0.2081, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.4325, 1.5411, 5.5902, 0.9311, -0.2681, -0.2474, 0.0781, 0.809, -0.5826, 0.3563, 0.5231, 0.7742) or CFrame.new(-3.4325, 1.5411, 5.5902, 0.9311, -0.2681, -0.2474, 0.0781, 0.809, -0.5826, 0.3563, 0.5231, 0.7742)}):Play() end)
  task.delay(2.4864, function() local x = find(h, "Inner7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4864, function() local x = find(h, "Inner7"); TweenService:Create(x, TweenInfo.new(0.2081, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(8.5166, 0.6221, 1.8613, -0.6347, 0.7321, 0.2474, 0.7639, 0.6428, 0.0576, -0.1169, 0.2256, -0.9672) or CFrame.new(8.5166, 0.6221, 1.8613, -0.6347, 0.7321, 0.2474, 0.7639, 0.6428, 0.0576, -0.1169, 0.2256, -0.9672)}):Play() end)
  task.delay(2.5053, function() local x = find(h, "Inner2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5053, function() local x = find(h, "Inner2"); TweenService:Create(x, TweenInfo.new(0.2137, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-7.2023, 1.5999, -2.5406, -0.1802, -0.5723, -0.8, 0.0357, 0.809, -0.5867, 0.983, -0.1342, -0.1254) or CFrame.new(-7.2023, 1.5999, -2.5406, -0.1802, -0.5723, -0.8, 0.0357, 0.809, -0.5867, 0.983, -0.1342, -0.1254)}):Play() end)
  task.delay(2.5053, function() local x = find(h, "Inner2Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(2.5053, function() local x = find(h, "Inner2Glow"); TweenService:Create(x, TweenInfo.new(0.2137, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-7.2023, 1.5999, -2.5406, -0.1802, -0.5723, -0.8, 0.0357, 0.809, -0.5867, 0.983, -0.1342, -0.1254) or CFrame.new(-7.2023, 1.5999, -2.5406, -0.1802, -0.5723, -0.8, 0.0357, 0.809, -0.5867, 0.983, -0.1342, -0.1254)}):Play() end)
  task.delay(2.5053, function() local x = find(h, "Inner5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5053, function() local x = find(h, "Inner5"); TweenService:Create(x, TweenInfo.new(0.2137, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.2223, 0.6132, 7.8605, -0.55, 0.1068, -0.8283, -0.5974, 0.6428, 0.4796, 0.5837, 0.7586, -0.2897) or CFrame.new(1.2223, 0.6132, 7.8605, -0.55, 0.1068, -0.8283, -0.5974, 0.6428, 0.4796, 0.5837, 0.7586, -0.2897)}):Play() end)
  task.delay(2.5053, function() local x = find(h, "Inner8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5053, function() local x = find(h, "Inner8"); TweenService:Create(x, TweenInfo.new(0.2137, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(7.0637, 1.3701, -1.8081, 0.8113, 0.5817, -0.0581, -0.5696, 0.809, 0.1449, 0.1312, -0.0845, 0.9877) or CFrame.new(7.0637, 1.3701, -1.8081, 0.8113, 0.5817, -0.0581, -0.5696, 0.809, 0.1449, 0.1312, -0.0845, 0.9877)}):Play() end)
  task.delay(2.5053, function() local x = find(h, "Inner8Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(2.5053, function() local x = find(h, "Inner8Glow"); TweenService:Create(x, TweenInfo.new(0.2137, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(7.0637, 1.3701, -1.8081, 0.8113, 0.5817, -0.0581, -0.5696, 0.809, 0.1449, 0.1312, -0.0845, 0.9877) or CFrame.new(7.0637, 1.3701, -1.8081, 0.8113, 0.5817, -0.0581, -0.5696, 0.809, 0.1449, 0.1312, -0.0845, 0.9877)}):Play() end)
  task.delay(2.5080, function() local x = find(h, "Sign0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(2.5080, function() local x = find(h, "Sign0"); TweenService:Create(x, TweenInfo.new(0.477, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(30, 0.05, 30)}):Play() end)
  task.delay(2.5080, function() local x = find(h, "Sign0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 4.537); local ang = math.rad(15.014 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 4.537 then c:Disconnect() end end) end)
  task.delay(2.5080, function() local x = find(h, "Sign1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 4.537); local ang = math.rad(-15.014 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 4.537 then c:Disconnect() end end) end)
  task.delay(2.5215, function() local x = find(h, "Twist1"); local P = {Vector3.new(-2.052, 0.5, 4.838), Vector3.new(-3.213, 0.812, 4.341), Vector3.new(-4.255, 1.125, 3.606), Vector3.new(-5.13, 1.438, 2.66), Vector3.new(-5.795, 1.75, 1.541), Vector3.new(-6.217, 2.062, 0.296), Vector3.new(-6.371, 2.375, -1.022), Vector3.new(-6.246, 2.688, -2.357), Vector3.new(-5.842, 3, -3.649), Vector3.new(-5.171, 3.312, -4.84), Vector3.new(-4.258, 3.625, -5.875), Vector3.new(-3.14, 3.938, -6.705), Vector3.new(-1.861, 4.25, -7.289), Vector3.new(-0.475, 4.562, -7.596), Vector3.new(0.957, 4.875, -7.608), Vector3.new(2.373, 5.188, -7.319), Vector3.new(3.709, 5.5, -6.736), Vector3.new(4.906, 5.812, -5.88), Vector3.new(5.907, 6.125, -4.784), Vector3.new(6.664, 6.438, -3.492), Vector3.new(7.14, 6.75, -2.059), Vector3.new(7.308, 7.062, -0.545), Vector3.new(7.156, 7.375, 0.984), Vector3.new(6.685, 7.688, 2.46), Vector3.new(5.91, 8, 3.817), Vector3.new(4.861, 8.312, 4.993), Vector3.new(3.58, 8.625, 5.932), Vector3.new(2.119, 8.938, 6.59), Vector3.new(0.541, 9.25, 6.931), Vector3.new(-1.087, 9.562, 6.936), Vector3.new(-2.693, 9.875, 6.6), Vector3.new(-4.206, 10.188, 5.931), Vector3.new(-5.557, 10.5, 4.955), Vector3.new(-6.684, 10.812, 3.708), Vector3.new(-7.533, 11.125, 2.244), Vector3.new(-8.063, 11.438, 0.622), Vector3.new(-8.245, 11.75, -1.088), Vector3.new(-8.066, 12.062, -2.811), Vector3.new(-7.527, 12.375, -4.471), Vector3.new(-6.649, 12.688, -5.995), Vector3.new(-5.464, 13, -7.311), Vector3.new(-4.02, 13.312, -8.36), Vector3.new(-2.377, 13.625, -9.091), Vector3.new(-0.606, 13.938, -9.466), Vector3.new(1.218, 14.25, -9.465), Vector3.new(3.014, 14.562, -9.081), Vector3.new(4.703, 14.875, -8.326), Vector3.new(6.209, 15.188, -7.229), Vector3.new(7.461, 15.5, -5.833)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2685, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5215, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.5215, function() local x = find(h, "Twist3"); local P = {Vector3.new(2.052, 0.5, -6.438), Vector3.new(3.213, 0.812, -5.941), Vector3.new(4.255, 1.125, -5.206), Vector3.new(5.13, 1.438, -4.26), Vector3.new(5.795, 1.75, -3.141), Vector3.new(6.217, 2.062, -1.896), Vector3.new(6.371, 2.375, -0.578), Vector3.new(6.246, 2.688, 0.757), Vector3.new(5.842, 3, 2.049), Vector3.new(5.171, 3.312, 3.24), Vector3.new(4.258, 3.625, 4.275), Vector3.new(3.14, 3.938, 5.105), Vector3.new(1.861, 4.25, 5.689), Vector3.new(0.475, 4.562, 5.996), Vector3.new(-0.957, 4.875, 6.008), Vector3.new(-2.373, 5.188, 5.719), Vector3.new(-3.709, 5.5, 5.136), Vector3.new(-4.906, 5.812, 4.28), Vector3.new(-5.907, 6.125, 3.184), Vector3.new(-6.664, 6.438, 1.892), Vector3.new(-7.14, 6.75, 0.459), Vector3.new(-7.308, 7.062, -1.055), Vector3.new(-7.156, 7.375, -2.584), Vector3.new(-6.685, 7.688, -4.06), Vector3.new(-5.91, 8, -5.417), Vector3.new(-4.861, 8.312, -6.593), Vector3.new(-3.58, 8.625, -7.532), Vector3.new(-2.119, 8.938, -8.19), Vector3.new(-0.541, 9.25, -8.531), Vector3.new(1.087, 9.562, -8.536), Vector3.new(2.693, 9.875, -8.2), Vector3.new(4.206, 10.188, -7.531), Vector3.new(5.557, 10.5, -6.555), Vector3.new(6.684, 10.812, -5.308), Vector3.new(7.533, 11.125, -3.844), Vector3.new(8.063, 11.438, -2.222), Vector3.new(8.245, 11.75, -0.512), Vector3.new(8.066, 12.062, 1.211), Vector3.new(7.527, 12.375, 2.871), Vector3.new(6.649, 12.688, 4.395), Vector3.new(5.464, 13, 5.711), Vector3.new(4.02, 13.312, 6.76), Vector3.new(2.377, 13.625, 7.491), Vector3.new(0.606, 13.938, 7.866), Vector3.new(-1.218, 14.25, 7.865), Vector3.new(-3.014, 14.562, 7.481), Vector3.new(-4.703, 14.875, 6.726), Vector3.new(-6.209, 15.188, 5.629), Vector3.new(-7.461, 15.5, 4.233)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2685, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5215, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.5350, function() local x = find(h, "Wave.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5350, function() local x = find(h, "Glacier0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5350, function() local x = find(h, "Glacier0"); TweenService:Create(x, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.003, 2.362, -11.107, 0.9816, -0.0526, 0.1834, 0, 0.9613, 0.2756, -0.1908, -0.2706, 0.9436) or CFrame.new(-2.003, 2.362, -11.107, 0.9816, -0.0526, 0.1834, 0, 0.9613, 0.2756, -0.1908, -0.2706, 0.9436)}):Play() end)
  task.delay(2.5350, function() local x = find(h, "Glacier8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5350, function() local x = find(h, "Glacier8"); TweenService:Create(x, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.091, 2.62, -9.984, 0.8746, 0.1336, -0.466, 0, 0.9613, 0.2756, 0.4848, -0.2411, 0.8407) or CFrame.new(5.091, 2.62, -9.984, 0.8746, 0.1336, -0.466, 0, 0.9613, 0.2756, 0.4848, -0.2411, 0.8407)}):Play() end)
  task.delay(2.5620, function() local x = find(h, "Glacier1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5620, function() local x = find(h, "Glacier1"); TweenService:Create(x, TweenInfo.new(0.248, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-8.16, 2.878, -7.408, 0.6293, -0.2142, 0.747, 0, 0.9613, 0.2756, -0.7771, -0.1735, 0.6049) or CFrame.new(-8.16, 2.878, -7.408, 0.6293, -0.2142, 0.747, 0, 0.9613, 0.2756, -0.7771, -0.1735, 0.6049)}):Play() end)
  task.delay(2.5755, function() local x = find(h, "Sign1"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(2.5755, function() local x = find(h, "Sign1"); TweenService:Create(x, TweenInfo.new(0.497, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(18, 0.05, 18)}):Play() end)
  task.delay(2.5890, function() local x = find(h, "Boom2.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5890, function() local x = find(h, "Boom2.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5890, function() local x = find(h, "Boom2.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5890, function() local x = find(h, "Boom2.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5890, function() local x = find(h, "Boom2.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5890, function() local x = find(h, "Boom2Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5890, function() local x = find(h, "Glacier2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5890, function() local x = find(h, "Glacier2"); TweenService:Create(x, TweenInfo.new(0.256, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-10.498, 3.395, -0.617, -0.0174, -0.2756, 0.9611, 0, 0.9613, 0.2756, -0.9998, 0.0048, -0.0168) or CFrame.new(-10.498, 3.395, -0.617, -0.0174, -0.2756, 0.9611, 0, 0.9613, 0.2756, -0.9998, 0.0048, -0.0168)}):Play() end)
  task.delay(2.5890, function() local x = find(h, "Glacier6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5890, function() local x = find(h, "Glacier6"); TweenService:Create(x, TweenInfo.new(0.256, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(9.928, 2.878, 2.618, -0.3256, 0.2606, -0.9089, 0, 0.9613, 0.2756, 0.9455, 0.0897, -0.313) or CFrame.new(9.928, 2.878, 2.618, -0.3256, 0.2606, -0.9089, 0, 0.9613, 0.2756, 0.9455, 0.0897, -0.313)}):Play() end)
  task.delay(2.6025, function() local x = find(h, "Fog.Fog"); if not x then return end; x.Rate = 15.06 end)
  task.delay(2.6025, function() local x = find(h, "Fog.Fog"); if not x then return end; x.Enabled = true task.delay(3.2175, function() local x = find(h, "Fog.Fog"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.6160, function() local x = find(h, "Wave2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6160, function() local x = find(h, "Wave2.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6160, function() local x = find(h, "Glacier3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.6160, function() local x = find(h, "Glacier3"); TweenService:Create(x, TweenInfo.new(0.264, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-7.924, 2.62, 6.089, -0.6561, -0.208, 0.7255, 0, 0.9613, 0.2756, -0.7547, 0.1808, -0.6306) or CFrame.new(-7.924, 2.62, 6.089, -0.6561, -0.208, 0.7255, 0, 0.9613, 0.2756, -0.7547, 0.1808, -0.6306)}):Play() end)
  task.delay(2.6160, function() local x = find(h, "Glacier7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.6160, function() local x = find(h, "Glacier7"); TweenService:Create(x, TweenInfo.new(0.264, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(9.803, 3.395, -4.563, 0.3584, 0.2573, -0.8974, 0, 0.9613, 0.2756, 0.9336, -0.0988, 0.3445) or CFrame.new(9.803, 3.395, -4.563, 0.3584, 0.2573, -0.8974, 0, 0.9613, 0.2756, 0.9336, -0.0988, 0.3445)}):Play() end)
  task.delay(2.6160, function() if h.screen == false then return end; camfx("shake", {amp = 0.45, freq = 22, time = 0.42}) end)
  task.delay(2.6295, function() local x = find(h, "Boom2Sky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6430, function() local x = find(h, "Wave2Snow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(15) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6430, function() local x = find(h, "Sign2"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(2.6430, function() local x = find(h, "Sign2"); TweenService:Create(x, TweenInfo.new(0.517, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(36, 0.05, 36)}):Play() end)
  task.delay(2.6565, function() local x = find(h, "Boom2.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6700, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Rate = 46.68 end)
  task.delay(2.6700, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = true task.delay(3.4125, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.6700, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Rate = 11.67 end)
  task.delay(2.6700, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = true task.delay(3.4125, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.7750, function() local x = find(h, "Wave2.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8450, function() local x = find(h, "Shine.Star"); if not x then return end; x.Rate = 13.55 end)
  task.delay(2.8450, function() local x = find(h, "Shine.Star"); if not x then return end; x.Enabled = true task.delay(2.7125, function() local x = find(h, "Shine.Star"); if not x then return end; x.Enabled = false end) end)
  task.delay(3.7025, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.7025, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.7900, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.7900, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(5.1553, function() local x = find(h, "Bit6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0529, 0.0851, 0.0479)}):Play() end)
  task.delay(5.1784, function() local x = find(h, "Bit2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0383, 0.0515, 0.0354)}):Play() end)
  task.delay(5.2245, function() local x = find(h, "Bit3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0436, 0.0702, 0.0396)}):Play() end)
  task.delay(5.2866, function() local x = find(h, "Bit0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.041, 0.066, 0.0372)}):Play() end)
  task.delay(5.3683, function() local x = find(h, "Bit11"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0663, 0.0893, 0.0613)}):Play() end)
  task.delay(5.3813, function() local x = find(h, "Bit10"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0447, 0.0695, 0.0344)}):Play() end)
  task.delay(5.4875, function() local x = find(h, "Break0.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.5010, function() local x = find(h, "Bit9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.028, 0.045, 0.0253)}):Play() end)
  task.delay(5.5092, function() local x = find(h, "Bit7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0609, 0.0946, 0.0468)}):Play() end)
  task.delay(5.5290, function() local x = find(h, "Bit4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0356, 0.0553, 0.0274)}):Play() end)
  task.delay(5.5400, function() local x = find(h, "Break1.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.5608, function() local x = find(h, "Bit8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0588, 0.0792, 0.0543)}):Play() end)
  task.delay(5.5925, function() local x = find(h, "Break2.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.6450, function() local x = find(h, "Inner0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.6450, function() local x = find(h, "Inner0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.6450, function() local x = find(h, "Inner3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.6450, function() local x = find(h, "Inner6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.6450, function() local x = find(h, "Inner6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.6450, function() local x = find(h, "Inner9"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.6450, function() local x = find(h, "Break3.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.6665, function() local x = find(h, "Bit5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0487, 0.0656, 0.045)}):Play() end)
  task.delay(5.6866, function() local x = find(h, "Bit1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.03, 0.0466, 0.023)}):Play() end)
  task.delay(5.6887, function() local x = find(h, "Inner1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.6887, function() local x = find(h, "Inner4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.6887, function() local x = find(h, "Inner4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.6887, function() local x = find(h, "Inner7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7325, function() local x = find(h, "Glacier0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7325, function() local x = find(h, "Glacier3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7325, function() local x = find(h, "Glacier6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7325, function() local x = find(h, "Inner2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7325, function() local x = find(h, "Inner2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7325, function() local x = find(h, "Inner5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7325, function() local x = find(h, "Inner8"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7325, function() local x = find(h, "Inner8Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7325, function() local x = find(h, "Break0.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.7325, function() local x = find(h, "Break0.Powder"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.7325, function() local x = find(h, "Last.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.7325, function() local x = find(h, "Last.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.7325, function() if h.screen == false then return end; camfx("shake", {amp = 0.3, freq = 22, time = 0.42}) end)
  task.delay(5.7675, function() local x = find(h, "LastSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.7850, function() local x = find(h, "Glacier1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7850, function() local x = find(h, "Glacier7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7850, function() local x = find(h, "Break1.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.7850, function() local x = find(h, "Break1.Powder"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.8375, function() local x = find(h, "Glacier2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Glacier8"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8375, function() local x = find(h, "Break2.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.8375, function() local x = find(h, "Break2.Powder"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.8900, function() local x = find(h, "Break3.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.8900, function() local x = find(h, "Break3.Powder"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.9075, function() local x = find(h, "Crater"); TweenService:Create(x, TweenInfo.new(2.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0433, -2.1656, -0.7723, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387) or CFrame.new(0.0433, -2.1656, -0.7723, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387)}):Play() end)
  task.delay(5.9469, function() local x = find(h, "Break3Bit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.9469, function() local x = find(h, "Break3Bit3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(15.45, 22.6, -0.02); x.AssemblyAngularVelocity = Vector3.new(-1.868, 1.096, -6.855) end)
  task.delay(6.0825, function() local x = find(h, "Frost0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.0825, function() local x = find(h, "Frost1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.0825, function() local x = find(h, "Frost2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.0825, function() local x = find(h, "Frost3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.0953, function() local x = find(h, "Break3Bit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.0953, function() local x = find(h, "Break3Bit2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-7.31, 14.82, 4.26); x.AssemblyAngularVelocity = Vector3.new(1.440, -6.934, 2.484) end)
  task.delay(6.1700, function() local x = find(h, "Sign0"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.1700, function() local x = find(h, "Sign1"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.1700, function() local x = find(h, "Sign2"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.2314, function() local x = find(h, "Break0Bit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.2314, function() local x = find(h, "Break0Bit0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(7.97, 16.89, -10.03); x.AssemblyAngularVelocity = Vector3.new(-1.487, 3.114, 6.909) end)
  task.delay(6.2402, function() local x = find(h, "Break0Bit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.2402, function() local x = find(h, "Break0Bit2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(1.98, 22.06, 16.5); x.AssemblyAngularVelocity = Vector3.new(3.004, -0.539, 0.424) end)
  task.delay(6.2466, function() local x = find(h, "Break3Bit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.2466, function() local x = find(h, "Break3Bit0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(12.89, 17.51, -9.49); x.AssemblyAngularVelocity = Vector3.new(-3.539, 0.611, 1.032) end)
  task.delay(6.4313, function() local x = find(h, "Break0Bit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.4313, function() local x = find(h, "Break0Bit3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.71, 15.19, -1.95); x.AssemblyAngularVelocity = Vector3.new(2.787, -4.663, 5.696) end)
  task.delay(6.4762, function() local x = find(h, "Break0Bit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.4762, function() local x = find(h, "Break0Bit1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(2.03, 10.38, -12.44); x.AssemblyAngularVelocity = Vector3.new(-2.441, -5.073, 0.143) end)
  task.delay(6.5497, function() local x = find(h, "Break3Bit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.5497, function() local x = find(h, "Break3Bit1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-0.18, 13.45, 15.71); x.AssemblyAngularVelocity = Vector3.new(6.736, 5.200, -2.942) end)
  task.delay(6.7041, function() local x = find(h, "Break3Bit0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.059, 0.0795, 0.0546)}):Play() end)
  task.delay(6.7090, function() local x = find(h, "Break2Bit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.7090, function() local x = find(h, "Break2Bit0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-12.17, 12.76, 2.17); x.AssemblyAngularVelocity = Vector3.new(-5.499, -3.988, 5.969) end)
  task.delay(6.7277, function() local x = find(h, "Break3Bit3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0449, 0.0605, 0.0415)}):Play() end)
  task.delay(6.7589, function() local x = find(h, "Break3Bit4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0326, 0.0525, 0.0296)}):Play() end)
  task.delay(6.7986, function() local x = find(h, "Break2Bit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.7986, function() local x = find(h, "Break2Bit2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-3.62, 23, -7.82); x.AssemblyAngularVelocity = Vector3.new(-6.378, -6.335, 1.764) end)
  task.delay(6.8275, function() local x = find(h, "Break1Bit4"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.8275, function() local x = find(h, "Break1Bit4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-3.95, 24.09, 13.62); x.AssemblyAngularVelocity = Vector3.new(6.711, 0.076, 6.960) end)
  task.delay(6.8476, function() local x = find(h, "Break2Bit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.8476, function() local x = find(h, "Break2Bit3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-11.39, 18.94, -8.93); x.AssemblyAngularVelocity = Vector3.new(5.645, -5.571, -6.121) end)
  task.delay(6.8551, function() local x = find(h, "Break2Bit3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0477, 0.0741, 0.0367)}):Play() end)
  task.delay(6.8828, function() local x = find(h, "Break0Bit3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0726, 0.0978, 0.0671)}):Play() end)
  task.delay(6.8913, function() local x = find(h, "Break2Bit2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0464, 0.0747, 0.0421)}):Play() end)
  task.delay(6.9118, function() local x = find(h, "Break1Bit4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0303, 0.047, 0.0233)}):Play() end)
  task.delay(6.9316, function() local x = find(h, "Break3Bit2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0478, 0.0743, 0.0368)}):Play() end)
  task.delay(6.9823, function() local x = find(h, "Break2Bit4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0654, 0.0881, 0.0605)}):Play() end)
  task.delay(7.0005, function() local x = find(h, "Break1Bit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(7.0005, function() local x = find(h, "Break1Bit2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-11.46, 15.61, -3.8); x.AssemblyAngularVelocity = Vector3.new(1.188, 1.176, 5.644) end)
  task.delay(7.0380, function() local x = find(h, "Break0Bit2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0531, 0.0825, 0.0409)}):Play() end)
  task.delay(7.0450, function() local x = find(h, "Bit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0450, function() local x = find(h, "Bit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0450, function() local x = find(h, "Bit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0450, function() local x = find(h, "Bit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0450, function() local x = find(h, "Bit4"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0450, function() local x = find(h, "Bit5"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0450, function() local x = find(h, "Bit6"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0450, function() local x = find(h, "Bit7"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0450, function() local x = find(h, "Bit8"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0450, function() local x = find(h, "Bit9"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0450, function() local x = find(h, "Bit10"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0450, function() local x = find(h, "Bit11"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1393, function() local x = find(h, "Break1Bit0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0348, 0.056, 0.0315)}):Play() end)
  task.delay(7.1724, function() local x = find(h, "Break1Bit2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.051, 0.0687, 0.0471)}):Play() end)
  task.delay(7.2557, function() local x = find(h, "Break1Bit1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0607, 0.0943, 0.0467)}):Play() end)
  task.delay(7.2664, function() local x = find(h, "Break1Bit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(7.2664, function() local x = find(h, "Break1Bit0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-16.87, 23.38, 1.67); x.AssemblyAngularVelocity = Vector3.new(-0.330, 1.942, -4.878) end)
  task.delay(7.2753, function() local x = find(h, "Break2Bit0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.036, 0.056, 0.0277)}):Play() end)
  task.delay(7.3008, function() local x = find(h, "Break2Bit1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0673, 0.0907, 0.0622)}):Play() end)
  task.delay(7.3304, function() local x = find(h, "Break0Bit4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0601, 0.0967, 0.0545)}):Play() end)
  task.delay(7.3596, function() local x = find(h, "Break0Bit0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.074, 0.0997, 0.0684)}):Play() end)
  task.delay(7.3680, function() local x = find(h, "Break3Bit1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.034, 0.0547, 0.0308)}):Play() end)
  task.delay(7.3878, function() local x = find(h, "Break1Bit3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0607, 0.0977, 0.0551)}):Play() end)
  task.delay(7.3941, function() local x = find(h, "Break0Bit1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0463, 0.0745, 0.042)}):Play() end)
  task.delay(7.4312, function() local x = find(h, "Break2Bit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(7.4312, function() local x = find(h, "Break2Bit1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(8.47, 12.84, -10.79); x.AssemblyAngularVelocity = Vector3.new(-0.369, -5.734, 6.068) end)
  task.delay(8.0075, function() local x = find(h, "Crater"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.0493, function() local x = find(h, "Break1Bit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(8.0493, function() local x = find(h, "Break1Bit1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(8.77, 24.06, 7.78); x.AssemblyAngularVelocity = Vector3.new(2.990, 5.880, -1.467) end)
  task.delay(8.2474, function() local x = find(h, "Break3Bit4"); if not x then return end; x.Transparency = 0 end)
  task.delay(8.2474, function() local x = find(h, "Break3Bit4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(7.98, 22.76, 1.29); x.AssemblyAngularVelocity = Vector3.new(5.022, -6.470, 6.225) end)
  task.delay(8.4046, function() local x = find(h, "Break1Bit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(8.4046, function() local x = find(h, "Break1Bit3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(8.88, 19.18, -2.05); x.AssemblyAngularVelocity = Vector3.new(-3.003, -6.095, 4.942) end)
  task.delay(8.6200, function() local x = find(h, "Break0Bit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break0Bit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break0Bit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break0Bit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break0Bit4"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break1Bit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break1Bit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break1Bit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break1Bit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break1Bit4"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break2Bit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break2Bit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break2Bit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break2Bit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break2Bit4"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break3Bit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break3Bit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break3Bit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break3Bit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6200, function() local x = find(h, "Break3Bit4"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.6751, function() local x = find(h, "Break0Bit4"); if not x then return end; x.Transparency = 0 end)
  task.delay(8.6751, function() local x = find(h, "Break0Bit4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-11.7, 19.97, 3.17); x.AssemblyAngularVelocity = Vector3.new(-5.929, 4.474, 3.155) end)
  task.delay(8.8611, function() local x = find(h, "Break2Bit4"); if not x then return end; x.Transparency = 0 end)
  task.delay(8.8611, function() local x = find(h, "Break2Bit4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(4.03, 10.29, 13.77); x.AssemblyAngularVelocity = Vector3.new(-2.946, 6.507, 3.843) end)
  task.delay(7.66 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M