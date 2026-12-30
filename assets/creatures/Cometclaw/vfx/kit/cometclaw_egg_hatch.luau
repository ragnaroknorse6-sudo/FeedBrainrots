-- EggHatch: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "EggHatch", DURATION = 4.799999999998363}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:cc_flake", "sim:cc_frost", "sim:cc_frost__em", "sim:cc_ice", "sim:cc_ice__em", "sim:cc_sign", "sim:cc_sign__em", "sim:cc_splinter_2x2", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_paint_4x4", "sim:smoke_cel_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:cc_chunk_0", "sim:cc_chunk_1", "sim:cc_chunk_2", "sim:cc_spike_0", "sim:cc_spike_1", "sim:cc_spike_2", "sim:cc_spike_3", "sim:dome", "sim:plane"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[EggHatch] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[EggHatch] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[EggHatch] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[EggHatch] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[EggHatch] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = meshPart(assets, "sim:plane"); I[1].Name = "Floor0"
  I[1]:SetAttribute("SimPath", "Floor0")
  soft(I[1], "CFrame", CFrame.new(0, 0.22, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(0.96, 0.05, 0.96))
  soft(I[1], "Color", Color3.new(1, 1, 1))
  soft(I[1], "Material", Enum.Material.SmoothPlastic)
  soft(I[1], "Transparency", 1)
  pcall(function() I[1].DoubleSided = true end)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("SurfaceAppearance"); I[2].Name = "Look"
  I[2]:SetAttribute("SimPath", "Floor0.Look")
  soft(I[2], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[2], "Color", Color3.new(0.16, 0.68, 1))
  I[2].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[2], tex(assets, "sim:cc_frost__em"))
  soft(I[2], "EmissiveStrength", 1.6)
  soft(I[2], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[2].Parent = I[1]
  I[3] = meshPart(assets, "sim:plane"); I[3].Name = "Floor1"
  I[3]:SetAttribute("SimPath", "Floor1")
  soft(I[3], "CFrame", CFrame.new(0, 0.245, 0, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[3], "Size", Vector3.new(0.7104, 0.05, 0.7104))
  soft(I[3], "Color", Color3.new(1, 1, 1))
  soft(I[3], "Material", Enum.Material.SmoothPlastic)
  soft(I[3], "Transparency", 1)
  pcall(function() I[3].DoubleSided = true end)
  I[3].Anchored = true; I[3].CanCollide = false; I[3].CanQuery = false; I[3].CanTouch = false; I[3].CastShadow = false
  I[3].Parent = folder
  I[4] = Instance.new("SurfaceAppearance"); I[4].Name = "Look"
  I[4]:SetAttribute("SimPath", "Floor1.Look")
  soft(I[4], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[4], "Color", Color3.new(0.68, 0.93, 1))
  I[4].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[4], tex(assets, "sim:cc_frost__em"))
  soft(I[4], "EmissiveStrength", 2.1)
  soft(I[4], "EmissiveTint", Color3.new(0.68, 0.93, 1))
  I[4].Parent = I[3]
  I[5] = meshPart(assets, "sim:plane"); I[5].Name = "Floor2"
  I[5]:SetAttribute("SimPath", "Floor2")
  soft(I[5], "CFrame", CFrame.new(0, 0.27, 0, -0.6947, 0, 0.7193, 0, 1, 0, -0.7193, 0, -0.6947))
  soft(I[5], "Size", Vector3.new(1.104, 0.05, 1.104))
  soft(I[5], "Color", Color3.new(1, 1, 1))
  soft(I[5], "Material", Enum.Material.SmoothPlastic)
  soft(I[5], "Transparency", 1)
  pcall(function() I[5].DoubleSided = true end)
  I[5].Anchored = true; I[5].CanCollide = false; I[5].CanQuery = false; I[5].CanTouch = false; I[5].CastShadow = false
  I[5].Parent = folder
  I[6] = Instance.new("SurfaceAppearance"); I[6].Name = "Look"
  I[6]:SetAttribute("SimPath", "Floor2.Look")
  soft(I[6], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[6], "Color", Color3.new(0.05, 0.3, 1))
  I[6].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[6], tex(assets, "sim:glow_falloff__em"))
  soft(I[6], "EmissiveStrength", 1.5)
  soft(I[6], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[6].Parent = I[5]
  I[7] = Instance.new("Part"); I[7].Name = "Climb00"
  I[7]:SetAttribute("SimPath", "Climb00")
  soft(I[7], "CFrame", CFrame.new(1.879, 0.2, 0.684, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[7], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[7], "Transparency", 1)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("Attachment"); I[8].Name = "T0"
  I[8]:SetAttribute("SimPath", "Climb00.T0")
  soft(I[8], "CFrame", CFrame.new(0, 0.275, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[8].Parent = I[7]
  I[9] = Instance.new("Attachment"); I[9].Name = "T1"
  I[9]:SetAttribute("SimPath", "Climb00.T1")
  soft(I[9], "CFrame", CFrame.new(0, -0.275, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[9].Parent = I[7]
  I[10] = Instance.new("Trail"); I[10].Name = "Trail"
  I[10]:SetAttribute("SimPath", "Climb00.Trail")
  soft(I[10], "Brightness", 4)
  soft(I[10], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[10], "Enabled", true)
  soft(I[10], "FaceCamera", true)
  soft(I[10], "Lifetime", 0.35)
  soft(I[10], "LightEmission", 0.3)
  soft(I[10], "LightInfluence", 0)
  soft(I[10], "MinLength", 0.05)
  I[10].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[10], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[10], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[10].Parent = I[7]
  I[11] = Instance.new("Part"); I[11].Name = "Climb01"
  I[11]:SetAttribute("SimPath", "Climb01")
  soft(I[11], "CFrame", CFrame.new(-1.532, 0.2, 1.286, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[11], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[11], "Transparency", 1)
  I[11].Anchored = true; I[11].CanCollide = false; I[11].CanQuery = false; I[11].CanTouch = false; I[11].CastShadow = false
  I[11].Parent = folder
  I[12] = Instance.new("Attachment"); I[12].Name = "T0"
  I[12]:SetAttribute("SimPath", "Climb01.T0")
  soft(I[12], "CFrame", CFrame.new(0, 0.275, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[12].Parent = I[11]
  I[13] = Instance.new("Attachment"); I[13].Name = "T1"
  I[13]:SetAttribute("SimPath", "Climb01.T1")
  soft(I[13], "CFrame", CFrame.new(0, -0.275, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[13].Parent = I[11]
  I[14] = Instance.new("Trail"); I[14].Name = "Trail"
  I[14]:SetAttribute("SimPath", "Climb01.Trail")
  soft(I[14], "Brightness", 4)
  soft(I[14], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[14], "Enabled", true)
  soft(I[14], "FaceCamera", true)
  soft(I[14], "Lifetime", 0.35)
  soft(I[14], "LightEmission", 0.3)
  soft(I[14], "LightInfluence", 0)
  soft(I[14], "MinLength", 0.05)
  I[14].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[14], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[14], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[14].Parent = I[11]
  I[15] = Instance.new("Part"); I[15].Name = "Climb02"
  I[15]:SetAttribute("SimPath", "Climb02")
  soft(I[15], "CFrame", CFrame.new(-0.347, 0.2, -1.97, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[15], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[15], "Transparency", 1)
  I[15].Anchored = true; I[15].CanCollide = false; I[15].CanQuery = false; I[15].CanTouch = false; I[15].CastShadow = false
  I[15].Parent = folder
  I[16] = Instance.new("Attachment"); I[16].Name = "T0"
  I[16]:SetAttribute("SimPath", "Climb02.T0")
  soft(I[16], "CFrame", CFrame.new(0, 0.275, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[16].Parent = I[15]
  I[17] = Instance.new("Attachment"); I[17].Name = "T1"
  I[17]:SetAttribute("SimPath", "Climb02.T1")
  soft(I[17], "CFrame", CFrame.new(0, -0.275, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[17].Parent = I[15]
  I[18] = Instance.new("Trail"); I[18].Name = "Trail"
  I[18]:SetAttribute("SimPath", "Climb02.Trail")
  soft(I[18], "Brightness", 4)
  soft(I[18], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[18], "Enabled", true)
  soft(I[18], "FaceCamera", true)
  soft(I[18], "Lifetime", 0.35)
  soft(I[18], "LightEmission", 0.3)
  soft(I[18], "LightInfluence", 0)
  soft(I[18], "MinLength", 0.05)
  I[18].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[18], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[18], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[18].Parent = I[15]
  I[19] = Instance.new("Part"); I[19].Name = "Knock0"
  I[19]:SetAttribute("SimPath", "Knock0")
  soft(I[19], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[19], "Size", Vector3.new(0.6, 0.6, 0.6))
  soft(I[19], "Transparency", 1)
  soft(I[19], "Shape", Enum.PartType.Ball)
  I[19].Anchored = true; I[19].CanCollide = false; I[19].CanQuery = false; I[19].CanTouch = false; I[19].CastShadow = false
  I[19].Parent = folder
  I[20] = Instance.new("ParticleEmitter"); I[20].Name = "Puff"
  I[20]:SetAttribute("SimPath", "Knock0.Puff")
  soft(I[20], "Acceleration", Vector3.new(0, 1.8, 0))
  soft(I[20], "Brightness", 4.5)
  soft(I[20], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[20], "Drag", 4)
  soft(I[20], "Enabled", true)
  soft(I[20], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[20], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[20], "FlipbookBlendFrames", false)
  soft(I[20], "Lifetime", NumberRange.new(0.45, 0.8))
  soft(I[20], "LightInfluence", 0)
  soft(I[20], "Rate", 0)
  soft(I[20], "RotSpeed", NumberRange.new(-70, 70))
  soft(I[20], "Rotation", NumberRange.new(0, 360))
  soft(I[20], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[20], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2, 0), NumberSequenceKeypoint.new(0.25, 0.75, 0.225), NumberSequenceKeypoint.new(0.6, 0.6, 0.15), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[20], "Speed", NumberRange.new(3.5, 8.5))
  I[20].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[20], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[20].Rate = 0
  I[20].Parent = I[19]
  I[21] = Instance.new("ParticleEmitter"); I[21].Name = "Ball"
  I[21]:SetAttribute("SimPath", "Knock0.Ball")
  soft(I[21], "Acceleration", Vector3.new(0, -45, 0))
  soft(I[21], "Brightness", 7)
  soft(I[21], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[21], "Drag", 1.5)
  soft(I[21], "Enabled", true)
  soft(I[21], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[21], "LightInfluence", 0)
  soft(I[21], "Rate", 0)
  soft(I[21], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[21], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1875, 0.075), NumberSequenceKeypoint.new(0.8, 0.15, 0.05), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[21], "Speed", NumberRange.new(6, 15))
  I[21].Texture = tex(assets, "sim:glow_falloff")
  soft(I[21], "ZOffset", 1)
  I[21].Rate = 0
  I[21].Parent = I[19]
  I[22] = meshPart(assets, "sim:cc_spike_0"); I[22].Name = "Sprout00"
  I[22]:SetAttribute("SimPath", "Sprout00")
  soft(I[22], "CFrame", CFrame.new(0.0266, -0.5214, -1.1259, -0.9516, 0, 0.3074, -0.125, 0.9135, -0.387, -0.2808, -0.4067, -0.8693))
  soft(I[22], "Size", Vector3.new(0.994, 0.991, 1.079))
  soft(I[22], "Color", Color3.new(1, 1, 1))
  soft(I[22], "Material", Enum.Material.SmoothPlastic)
  soft(I[22], "Transparency", 1)
  pcall(function() I[22].DoubleSided = true end)
  I[22].Anchored = true; I[22].CanCollide = false; I[22].CanQuery = false; I[22].CanTouch = false; I[22].CastShadow = false
  I[22].Parent = folder
  I[23] = Instance.new("SurfaceAppearance"); I[23].Name = "Look"
  I[23]:SetAttribute("SimPath", "Sprout00.Look")
  soft(I[23], "Color", Color3.new(0.86, 0.93, 1))
  I[23].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[23], tex(assets, "sim:cc_ice__em"))
  soft(I[23], "EmissiveStrength", 0.22)
  soft(I[23], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[23].Parent = I[22]
  I[24] = meshPart(assets, "sim:cc_spike_1"); I[24].Name = "Sprout01"
  I[24]:SetAttribute("SimPath", "Sprout01")
  soft(I[24], "CFrame", CFrame.new(-1.0543, -0.6061, -0.2594, -0.1196, -0.3868, 0.9144, -0.1848, 0.9135, 0.3623, -0.9755, -0.1257, -0.1808))
  soft(I[24], "Size", Vector3.new(0.749, 1.153, 0.768))
  soft(I[24], "Color", Color3.new(1, 1, 1))
  soft(I[24], "Material", Enum.Material.SmoothPlastic)
  soft(I[24], "Transparency", 1)
  pcall(function() I[24].DoubleSided = true end)
  I[24].Anchored = true; I[24].CanCollide = false; I[24].CanQuery = false; I[24].CanTouch = false; I[24].CastShadow = false
  I[24].Parent = folder
  I[25] = Instance.new("SurfaceAppearance"); I[25].Name = "Look"
  I[25]:SetAttribute("SimPath", "Sprout01.Look")
  soft(I[25], "Color", Color3.new(0.86, 0.93, 1))
  I[25].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[25], tex(assets, "sim:cc_ice__em"))
  soft(I[25], "EmissiveStrength", 0.22)
  soft(I[25], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[25].Parent = I[24]
  I[26] = meshPart(assets, "sim:cc_spike_2"); I[26].Name = "Sprout02"
  I[26]:SetAttribute("SimPath", "Sprout02")
  soft(I[26], "CFrame", CFrame.new(-0.5865, -0.6887, 0.8591, -0.4654, -0.2391, 0.8522, 0.1896, 0.9135, 0.3598, -0.8646, 0.3291, -0.3798))
  soft(I[26], "Size", Vector3.new(0.785, 1.317, 1.014))
  soft(I[26], "Color", Color3.new(1, 1, 1))
  soft(I[26], "Material", Enum.Material.SmoothPlastic)
  soft(I[26], "Transparency", 1)
  pcall(function() I[26].DoubleSided = true end)
  I[26].Anchored = true; I[26].CanCollide = false; I[26].CanQuery = false; I[26].CanTouch = false; I[26].CastShadow = false
  I[26].Parent = folder
  I[27] = Instance.new("SurfaceAppearance"); I[27].Name = "Look"
  I[27]:SetAttribute("SimPath", "Sprout02.Look")
  soft(I[27], "Color", Color3.new(0.86, 0.93, 1))
  I[27].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[27], tex(assets, "sim:cc_ice__em"))
  soft(I[27], "EmissiveStrength", 0.22)
  soft(I[27], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[27].Parent = I[26]
  I[28] = meshPart(assets, "sim:cc_spike_3"); I[28].Name = "Sprout03"
  I[28]:SetAttribute("SimPath", "Sprout03")
  soft(I[28], "CFrame", CFrame.new(0.7107, -0.4962, 0.8341, -0.7349, 0.2391, -0.6347, -0.0513, 0.9135, 0.4035, 0.6763, 0.3291, -0.6591))
  soft(I[28], "Size", Vector3.new(0.558, 0.972, 0.255))
  soft(I[28], "Color", Color3.new(1, 1, 1))
  soft(I[28], "Material", Enum.Material.SmoothPlastic)
  soft(I[28], "Transparency", 1)
  pcall(function() I[28].DoubleSided = true end)
  I[28].Anchored = true; I[28].CanCollide = false; I[28].CanQuery = false; I[28].CanTouch = false; I[28].CastShadow = false
  I[28].Parent = folder
  I[29] = Instance.new("SurfaceAppearance"); I[29].Name = "Look"
  I[29]:SetAttribute("SimPath", "Sprout03.Look")
  soft(I[29], "Color", Color3.new(0.86, 0.93, 1))
  I[29].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[29], tex(assets, "sim:cc_ice__em"))
  soft(I[29], "EmissiveStrength", 0.22)
  soft(I[29], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[29].Parent = I[28]
  I[30] = meshPart(assets, "sim:cc_spike_0"); I[30].Name = "Sprout04"
  I[30]:SetAttribute("SimPath", "Sprout04")
  soft(I[30], "CFrame", CFrame.new(1.0453, -0.6148, -0.3527, -0.8979, 0.3868, -0.2101, 0.4042, 0.9135, -0.0454, 0.1744, -0.1257, -0.9766))
  soft(I[30], "Size", Vector3.new(0.994, 1.156, 1.079))
  soft(I[30], "Color", Color3.new(1, 1, 1))
  soft(I[30], "Material", Enum.Material.SmoothPlastic)
  soft(I[30], "Transparency", 1)
  pcall(function() I[30].DoubleSided = true end)
  I[30].Anchored = true; I[30].CanCollide = false; I[30].CanQuery = false; I[30].CanTouch = false; I[30].CastShadow = false
  I[30].Parent = folder
  I[31] = Instance.new("SurfaceAppearance"); I[31].Name = "Look"
  I[31]:SetAttribute("SimPath", "Sprout04.Look")
  soft(I[31], "Color", Color3.new(0.86, 0.93, 1))
  I[31].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[31], tex(assets, "sim:cc_ice__em"))
  soft(I[31], "EmissiveStrength", 0.22)
  soft(I[31], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[31].Parent = I[30]
  I[32] = Instance.new("Part"); I[32].Name = "Climb10"
  I[32]:SetAttribute("SimPath", "Climb10")
  soft(I[32], "CFrame", CFrame.new(1.879, 0.2, 0.684, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[32], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[32], "Transparency", 1)
  I[32].Anchored = true; I[32].CanCollide = false; I[32].CanQuery = false; I[32].CanTouch = false; I[32].CastShadow = false
  I[32].Parent = folder
  I[33] = Instance.new("Attachment"); I[33].Name = "T0"
  I[33]:SetAttribute("SimPath", "Climb10.T0")
  soft(I[33], "CFrame", CFrame.new(0, 0.325, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[33].Parent = I[32]
  I[34] = Instance.new("Attachment"); I[34].Name = "T1"
  I[34]:SetAttribute("SimPath", "Climb10.T1")
  soft(I[34], "CFrame", CFrame.new(0, -0.325, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[34].Parent = I[32]
  I[35] = Instance.new("Trail"); I[35].Name = "Trail"
  I[35]:SetAttribute("SimPath", "Climb10.Trail")
  soft(I[35], "Brightness", 4)
  soft(I[35], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[35], "Enabled", true)
  soft(I[35], "FaceCamera", true)
  soft(I[35], "Lifetime", 0.35)
  soft(I[35], "LightEmission", 0.3)
  soft(I[35], "LightInfluence", 0)
  soft(I[35], "MinLength", 0.05)
  I[35].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[35], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[35], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[35].Parent = I[32]
  I[36] = Instance.new("Part"); I[36].Name = "Climb11"
  I[36]:SetAttribute("SimPath", "Climb11")
  soft(I[36], "CFrame", CFrame.new(-1.532, 0.2, 1.286, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[36], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[36], "Transparency", 1)
  I[36].Anchored = true; I[36].CanCollide = false; I[36].CanQuery = false; I[36].CanTouch = false; I[36].CastShadow = false
  I[36].Parent = folder
  I[37] = Instance.new("Attachment"); I[37].Name = "T0"
  I[37]:SetAttribute("SimPath", "Climb11.T0")
  soft(I[37], "CFrame", CFrame.new(0, 0.325, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[37].Parent = I[36]
  I[38] = Instance.new("Attachment"); I[38].Name = "T1"
  I[38]:SetAttribute("SimPath", "Climb11.T1")
  soft(I[38], "CFrame", CFrame.new(0, -0.325, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[38].Parent = I[36]
  I[39] = Instance.new("Trail"); I[39].Name = "Trail"
  I[39]:SetAttribute("SimPath", "Climb11.Trail")
  soft(I[39], "Brightness", 4)
  soft(I[39], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[39], "Enabled", true)
  soft(I[39], "FaceCamera", true)
  soft(I[39], "Lifetime", 0.35)
  soft(I[39], "LightEmission", 0.3)
  soft(I[39], "LightInfluence", 0)
  soft(I[39], "MinLength", 0.05)
  I[39].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[39], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[39], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[39].Parent = I[36]
  I[40] = Instance.new("Part"); I[40].Name = "Climb12"
  I[40]:SetAttribute("SimPath", "Climb12")
  soft(I[40], "CFrame", CFrame.new(-0.347, 0.2, -1.97, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[40], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[40], "Transparency", 1)
  I[40].Anchored = true; I[40].CanCollide = false; I[40].CanQuery = false; I[40].CanTouch = false; I[40].CastShadow = false
  I[40].Parent = folder
  I[41] = Instance.new("Attachment"); I[41].Name = "T0"
  I[41]:SetAttribute("SimPath", "Climb12.T0")
  soft(I[41], "CFrame", CFrame.new(0, 0.325, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[41].Parent = I[40]
  I[42] = Instance.new("Attachment"); I[42].Name = "T1"
  I[42]:SetAttribute("SimPath", "Climb12.T1")
  soft(I[42], "CFrame", CFrame.new(0, -0.325, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[42].Parent = I[40]
  I[43] = Instance.new("Trail"); I[43].Name = "Trail"
  I[43]:SetAttribute("SimPath", "Climb12.Trail")
  soft(I[43], "Brightness", 4)
  soft(I[43], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[43], "Enabled", true)
  soft(I[43], "FaceCamera", true)
  soft(I[43], "Lifetime", 0.35)
  soft(I[43], "LightEmission", 0.3)
  soft(I[43], "LightInfluence", 0)
  soft(I[43], "MinLength", 0.05)
  I[43].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[43], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[43], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[43].Parent = I[40]
  I[44] = Instance.new("Part"); I[44].Name = "Knock1"
  I[44]:SetAttribute("SimPath", "Knock1")
  soft(I[44], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[44], "Size", Vector3.new(0.744, 0.744, 0.744))
  soft(I[44], "Transparency", 1)
  soft(I[44], "Shape", Enum.PartType.Ball)
  I[44].Anchored = true; I[44].CanCollide = false; I[44].CanQuery = false; I[44].CanTouch = false; I[44].CastShadow = false
  I[44].Parent = folder
  I[45] = Instance.new("ParticleEmitter"); I[45].Name = "Puff"
  I[45]:SetAttribute("SimPath", "Knock1.Puff")
  soft(I[45], "Acceleration", Vector3.new(0, 1.8, 0))
  soft(I[45], "Brightness", 4.5)
  soft(I[45], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[45], "Drag", 4)
  soft(I[45], "Enabled", true)
  soft(I[45], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[45], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[45], "FlipbookBlendFrames", false)
  soft(I[45], "Lifetime", NumberRange.new(0.45, 0.8))
  soft(I[45], "LightInfluence", 0)
  soft(I[45], "Rate", 0)
  soft(I[45], "RotSpeed", NumberRange.new(-70, 70))
  soft(I[45], "Rotation", NumberRange.new(0, 360))
  soft(I[45], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[45], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.248, 0), NumberSequenceKeypoint.new(0.25, 0.93, 0.279), NumberSequenceKeypoint.new(0.6, 0.744, 0.186), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[45], "Speed", NumberRange.new(4.34, 10.54))
  I[45].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[45], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[45].Rate = 0
  I[45].Parent = I[44]
  I[46] = Instance.new("ParticleEmitter"); I[46].Name = "Ball"
  I[46]:SetAttribute("SimPath", "Knock1.Ball")
  soft(I[46], "Acceleration", Vector3.new(0, -45, 0))
  soft(I[46], "Brightness", 7)
  soft(I[46], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[46], "Drag", 1.5)
  soft(I[46], "Enabled", true)
  soft(I[46], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[46], "LightInfluence", 0)
  soft(I[46], "Rate", 0)
  soft(I[46], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[46], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2325, 0.093), NumberSequenceKeypoint.new(0.8, 0.186, 0.062), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[46], "Speed", NumberRange.new(7.44, 18.6))
  I[46].Texture = tex(assets, "sim:glow_falloff")
  soft(I[46], "ZOffset", 1)
  I[46].Rate = 0
  I[46].Parent = I[44]
  I[47] = meshPart(assets, "sim:cc_spike_1"); I[47].Name = "Sprout10"
  I[47]:SetAttribute("SimPath", "Sprout10")
  soft(I[47], "CFrame", CFrame.new(-0.6102, -0.746, -1.1392, 0.7535, -0.2034, 0.6253, -0.1595, 0.866, 0.4739, -0.6379, -0.4568, 0.6201))
  soft(I[47], "Size", Vector3.new(0.905, 1.482, 0.928))
  soft(I[47], "Color", Color3.new(1, 1, 1))
  soft(I[47], "Material", Enum.Material.SmoothPlastic)
  soft(I[47], "Transparency", 1)
  pcall(function() I[47].DoubleSided = true end)
  I[47].Anchored = true; I[47].CanCollide = false; I[47].CanQuery = false; I[47].CanTouch = false; I[47].CastShadow = false
  I[47].Parent = folder
  I[48] = Instance.new("SurfaceAppearance"); I[48].Name = "Look"
  I[48]:SetAttribute("SimPath", "Sprout10.Look")
  soft(I[48], "Color", Color3.new(0.86, 0.93, 1))
  I[48].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[48], tex(assets, "sim:cc_ice__em"))
  soft(I[48], "EmissiveStrength", 0.22)
  soft(I[48], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[48].Parent = I[47]
  I[49] = meshPart(assets, "sim:cc_spike_2"); I[49].Name = "Sprout11"
  I[49]:SetAttribute("SimPath", "Sprout11")
  soft(I[49], "CFrame", CFrame.new(-1.2372, -0.825, 0.0957, -0.0608, -0.4973, -0.8655, -0.0949, 0.866, -0.4909, 0.9936, 0.0523, -0.0998))
  soft(I[49], "Size", Vector3.new(0.948, 1.647, 1.225))
  soft(I[49], "Color", Color3.new(1, 1, 1))
  soft(I[49], "Material", Enum.Material.SmoothPlastic)
  soft(I[49], "Transparency", 1)
  pcall(function() I[49].DoubleSided = true end)
  I[49].Anchored = true; I[49].CanCollide = false; I[49].CanQuery = false; I[49].CanTouch = false; I[49].CastShadow = false
  I[49].Parent = folder
  I[50] = Instance.new("SurfaceAppearance"); I[50].Name = "Look"
  I[50]:SetAttribute("SimPath", "Sprout11.Look")
  soft(I[50], "Color", Color3.new(0.86, 0.93, 1))
  I[50].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[50], tex(assets, "sim:cc_ice__em"))
  soft(I[50], "EmissiveStrength", 0.22)
  soft(I[50], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[50].Parent = I[49]
  I[51] = meshPart(assets, "sim:cc_spike_3"); I[51].Name = "Sprout12"
  I[51]:SetAttribute("SimPath", "Sprout12")
  soft(I[51], "CFrame", CFrame.new(-0.1578, -0.909, 1.2224, -0.6453, -0.104, 0.7569, 0.3155, 0.866, 0.3879, -0.6958, 0.4891, -0.526))
  soft(I[51], "Size", Vector3.new(0.675, 1.782, 0.309))
  soft(I[51], "Color", Color3.new(1, 1, 1))
  soft(I[51], "Material", Enum.Material.SmoothPlastic)
  soft(I[51], "Transparency", 1)
  pcall(function() I[51].DoubleSided = true end)
  I[51].Anchored = true; I[51].CanCollide = false; I[51].CanQuery = false; I[51].CanTouch = false; I[51].CastShadow = false
  I[51].Parent = folder
  I[52] = Instance.new("SurfaceAppearance"); I[52].Name = "Look"
  I[52]:SetAttribute("SimPath", "Sprout12.Look")
  soft(I[52], "Color", Color3.new(0.86, 0.93, 1))
  I[52].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[52], tex(assets, "sim:cc_ice__em"))
  soft(I[52], "EmissiveStrength", 0.22)
  soft(I[52], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[52].Parent = I[51]
  I[53] = meshPart(assets, "sim:cc_spike_0"); I[53].Name = "Sprout13"
  I[53]:SetAttribute("SimPath", "Sprout13")
  soft(I[53], "CFrame", CFrame.new(1.1095, -0.7308, 0.605, -0.6319, 0.433, -0.6428, 0.0939, 0.866, 0.4911, 0.7694, 0.25, -0.5879))
  soft(I[53], "Size", Vector3.new(1.201, 1.487, 1.304))
  soft(I[53], "Color", Color3.new(1, 1, 1))
  soft(I[53], "Material", Enum.Material.SmoothPlastic)
  soft(I[53], "Transparency", 1)
  pcall(function() I[53].DoubleSided = true end)
  I[53].Anchored = true; I[53].CanCollide = false; I[53].CanQuery = false; I[53].CanTouch = false; I[53].CastShadow = false
  I[53].Parent = folder
  I[54] = Instance.new("SurfaceAppearance"); I[54].Name = "Look"
  I[54]:SetAttribute("SimPath", "Sprout13.Look")
  soft(I[54], "Color", Color3.new(0.86, 0.93, 1))
  I[54].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[54], tex(assets, "sim:cc_ice__em"))
  soft(I[54], "EmissiveStrength", 0.22)
  soft(I[54], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[54].Parent = I[53]
  I[55] = meshPart(assets, "sim:cc_spike_1"); I[55].Name = "Sprout14"
  I[55]:SetAttribute("SimPath", "Sprout14")
  soft(I[55], "CFrame", CFrame.new(0.8904, -0.778, -0.7374, -0.2386, 0.3716, 0.8972, -0.2592, 0.866, -0.4276, -0.9359, -0.3346, -0.1103))
  soft(I[55], "Size", Vector3.new(0.905, 1.647, 0.928))
  soft(I[55], "Color", Color3.new(1, 1, 1))
  soft(I[55], "Material", Enum.Material.SmoothPlastic)
  soft(I[55], "Transparency", 1)
  pcall(function() I[55].DoubleSided = true end)
  I[55].Anchored = true; I[55].CanCollide = false; I[55].CanQuery = false; I[55].CanTouch = false; I[55].CastShadow = false
  I[55].Parent = folder
  I[56] = Instance.new("SurfaceAppearance"); I[56].Name = "Look"
  I[56]:SetAttribute("SimPath", "Sprout14.Look")
  soft(I[56], "Color", Color3.new(0.86, 0.93, 1))
  I[56].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[56], tex(assets, "sim:cc_ice__em"))
  soft(I[56], "EmissiveStrength", 0.22)
  soft(I[56], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[56].Parent = I[55]
  I[57] = Instance.new("Part"); I[57].Name = "Climb20"
  I[57]:SetAttribute("SimPath", "Climb20")
  soft(I[57], "CFrame", CFrame.new(1.879, 0.2, 0.684, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[57], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[57], "Transparency", 1)
  I[57].Anchored = true; I[57].CanCollide = false; I[57].CanQuery = false; I[57].CanTouch = false; I[57].CastShadow = false
  I[57].Parent = folder
  I[58] = Instance.new("Attachment"); I[58].Name = "T0"
  I[58]:SetAttribute("SimPath", "Climb20.T0")
  soft(I[58], "CFrame", CFrame.new(0, 0.375, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[58].Parent = I[57]
  I[59] = Instance.new("Attachment"); I[59].Name = "T1"
  I[59]:SetAttribute("SimPath", "Climb20.T1")
  soft(I[59], "CFrame", CFrame.new(0, -0.375, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[59].Parent = I[57]
  I[60] = Instance.new("Trail"); I[60].Name = "Trail"
  I[60]:SetAttribute("SimPath", "Climb20.Trail")
  soft(I[60], "Brightness", 4)
  soft(I[60], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[60], "Enabled", true)
  soft(I[60], "FaceCamera", true)
  soft(I[60], "Lifetime", 0.35)
  soft(I[60], "LightEmission", 0.3)
  soft(I[60], "LightInfluence", 0)
  soft(I[60], "MinLength", 0.05)
  I[60].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[60], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[60], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[60].Parent = I[57]
  I[61] = Instance.new("Part"); I[61].Name = "Climb21"
  I[61]:SetAttribute("SimPath", "Climb21")
  soft(I[61], "CFrame", CFrame.new(-1.532, 0.2, 1.286, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[61], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[61], "Transparency", 1)
  I[61].Anchored = true; I[61].CanCollide = false; I[61].CanQuery = false; I[61].CanTouch = false; I[61].CastShadow = false
  I[61].Parent = folder
  I[62] = Instance.new("Attachment"); I[62].Name = "T0"
  I[62]:SetAttribute("SimPath", "Climb21.T0")
  soft(I[62], "CFrame", CFrame.new(0, 0.375, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[62].Parent = I[61]
  I[63] = Instance.new("Attachment"); I[63].Name = "T1"
  I[63]:SetAttribute("SimPath", "Climb21.T1")
  soft(I[63], "CFrame", CFrame.new(0, -0.375, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[63].Parent = I[61]
  I[64] = Instance.new("Trail"); I[64].Name = "Trail"
  I[64]:SetAttribute("SimPath", "Climb21.Trail")
  soft(I[64], "Brightness", 4)
  soft(I[64], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[64], "Enabled", true)
  soft(I[64], "FaceCamera", true)
  soft(I[64], "Lifetime", 0.35)
  soft(I[64], "LightEmission", 0.3)
  soft(I[64], "LightInfluence", 0)
  soft(I[64], "MinLength", 0.05)
  I[64].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[64], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[64], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[64].Parent = I[61]
  I[65] = Instance.new("Part"); I[65].Name = "Climb22"
  I[65]:SetAttribute("SimPath", "Climb22")
  soft(I[65], "CFrame", CFrame.new(-0.347, 0.2, -1.97, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[65], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[65], "Transparency", 1)
  I[65].Anchored = true; I[65].CanCollide = false; I[65].CanQuery = false; I[65].CanTouch = false; I[65].CastShadow = false
  I[65].Parent = folder
  I[66] = Instance.new("Attachment"); I[66].Name = "T0"
  I[66]:SetAttribute("SimPath", "Climb22.T0")
  soft(I[66], "CFrame", CFrame.new(0, 0.375, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[66].Parent = I[65]
  I[67] = Instance.new("Attachment"); I[67].Name = "T1"
  I[67]:SetAttribute("SimPath", "Climb22.T1")
  soft(I[67], "CFrame", CFrame.new(0, -0.375, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[67].Parent = I[65]
  I[68] = Instance.new("Trail"); I[68].Name = "Trail"
  I[68]:SetAttribute("SimPath", "Climb22.Trail")
  soft(I[68], "Brightness", 4)
  soft(I[68], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[68], "Enabled", true)
  soft(I[68], "FaceCamera", true)
  soft(I[68], "Lifetime", 0.35)
  soft(I[68], "LightEmission", 0.3)
  soft(I[68], "LightInfluence", 0)
  soft(I[68], "MinLength", 0.05)
  I[68].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[68], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[68], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[68].Parent = I[65]
  I[69] = Instance.new("Part"); I[69].Name = "Knock2"
  I[69]:SetAttribute("SimPath", "Knock2")
  soft(I[69], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[69], "Size", Vector3.new(0.888, 0.888, 0.888))
  soft(I[69], "Transparency", 1)
  soft(I[69], "Shape", Enum.PartType.Ball)
  I[69].Anchored = true; I[69].CanCollide = false; I[69].CanQuery = false; I[69].CanTouch = false; I[69].CastShadow = false
  I[69].Parent = folder
  I[70] = Instance.new("ParticleEmitter"); I[70].Name = "Puff"
  I[70]:SetAttribute("SimPath", "Knock2.Puff")
  soft(I[70], "Acceleration", Vector3.new(0, 1.8, 0))
  soft(I[70], "Brightness", 4.5)
  soft(I[70], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[70], "Drag", 4)
  soft(I[70], "Enabled", true)
  soft(I[70], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[70], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[70], "FlipbookBlendFrames", false)
  soft(I[70], "Lifetime", NumberRange.new(0.45, 0.8))
  soft(I[70], "LightInfluence", 0)
  soft(I[70], "Rate", 0)
  soft(I[70], "RotSpeed", NumberRange.new(-70, 70))
  soft(I[70], "Rotation", NumberRange.new(0, 360))
  soft(I[70], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[70], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.296, 0), NumberSequenceKeypoint.new(0.25, 1.11, 0.333), NumberSequenceKeypoint.new(0.6, 0.888, 0.222), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[70], "Speed", NumberRange.new(5.18, 12.58))
  I[70].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[70], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[70].Rate = 0
  I[70].Parent = I[69]
  I[71] = Instance.new("ParticleEmitter"); I[71].Name = "Ball"
  I[71]:SetAttribute("SimPath", "Knock2.Ball")
  soft(I[71], "Acceleration", Vector3.new(0, -45, 0))
  soft(I[71], "Brightness", 7)
  soft(I[71], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[71], "Drag", 1.5)
  soft(I[71], "Enabled", true)
  soft(I[71], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[71], "LightInfluence", 0)
  soft(I[71], "Rate", 0)
  soft(I[71], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[71], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2775, 0.111), NumberSequenceKeypoint.new(0.8, 0.222, 0.074), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[71], "Speed", NumberRange.new(8.88, 22.2))
  I[71].Texture = tex(assets, "sim:glow_falloff")
  soft(I[71], "ZOffset", 1)
  I[71].Rate = 0
  I[71].Parent = I[69]
  I[72] = meshPart(assets, "sim:cc_spike_2"); I[72].Name = "Sprout20"
  I[72]:SetAttribute("SimPath", "Sprout20")
  soft(I[72], "CFrame", CFrame.new(-1.0641, -0.9401, -0.9347, 0.4709, -0.4368, -0.7665, 0.5782, 0.809, -0.1059, 0.6663, -0.3933, 0.6335))
  soft(I[72], "Size", Vector3.new(1.112, 1.976, 1.436))
  soft(I[72], "Color", Color3.new(1, 1, 1))
  soft(I[72], "Material", Enum.Material.SmoothPlastic)
  soft(I[72], "Transparency", 1)
  pcall(function() I[72].DoubleSided = true end)
  I[72].Anchored = true; I[72].CanCollide = false; I[72].CanQuery = false; I[72].CanTouch = false; I[72].CastShadow = false
  I[72].Parent = folder
  I[73] = Instance.new("SurfaceAppearance"); I[73].Name = "Look"
  I[73]:SetAttribute("SimPath", "Sprout20.Look")
  soft(I[73], "Color", Color3.new(0.86, 0.93, 1))
  I[73].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[73], tex(assets, "sim:cc_ice__em"))
  soft(I[73], "EmissiveStrength", 0.22)
  soft(I[73], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[73].Parent = I[72]
  I[74] = meshPart(assets, "sim:cc_spike_3"); I[74].Name = "Sprout21"
  I[74]:SetAttribute("SimPath", "Sprout21")
  soft(I[74], "CFrame", CFrame.new(-1.2679, -1.0281, 0.6201, 0.7633, -0.509, -0.3977, 0.2665, 0.809, -0.5239, 0.5884, 0.2939, 0.7532))
  soft(I[74], "Size", Vector3.new(0.791, 2.106, 0.362))
  soft(I[74], "Color", Color3.new(1, 1, 1))
  soft(I[74], "Material", Enum.Material.SmoothPlastic)
  soft(I[74], "Transparency", 1)
  pcall(function() I[74].DoubleSided = true end)
  I[74].Anchored = true; I[74].CanCollide = false; I[74].CanQuery = false; I[74].CanTouch = false; I[74].CastShadow = false
  I[74].Parent = folder
  I[75] = Instance.new("SurfaceAppearance"); I[75].Name = "Look"
  I[75]:SetAttribute("SimPath", "Sprout21.Look")
  soft(I[75], "Color", Color3.new(0.86, 0.93, 1))
  I[75].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[75], tex(assets, "sim:cc_ice__em"))
  soft(I[75], "EmissiveStrength", 0.22)
  soft(I[75], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[75].Parent = I[74]
  I[76] = meshPart(assets, "sim:cc_spike_0"); I[76].Name = "Sprout22"
  I[76]:SetAttribute("SimPath", "Sprout22")
  soft(I[76], "CFrame", CFrame.new(0.2294, -1.058, 1.2329, 0.5177, 0.1222, -0.8468, -0.5462, 0.809, -0.2172, 0.6585, 0.5749, 0.4856))
  soft(I[76], "Size", Vector3.new(1.408, 2.313, 1.528))
  soft(I[76], "Color", Color3.new(1, 1, 1))
  soft(I[76], "Material", Enum.Material.SmoothPlastic)
  soft(I[76], "Transparency", 1)
  pcall(function() I[76].DoubleSided = true end)
  I[76].Anchored = true; I[76].CanCollide = false; I[76].CanQuery = false; I[76].CanTouch = false; I[76].CastShadow = false
  I[76].Parent = folder
  I[77] = Instance.new("SurfaceAppearance"); I[77].Name = "Look"
  I[77]:SetAttribute("SimPath", "Sprout22.Look")
  soft(I[77], "Color", Color3.new(0.86, 0.93, 1))
  I[77].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[77], tex(assets, "sim:cc_ice__em"))
  soft(I[77], "EmissiveStrength", 0.22)
  soft(I[77], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[77].Parent = I[76]
  I[78] = meshPart(assets, "sim:cc_spike_1"); I[78].Name = "Sprout23"
  I[78]:SetAttribute("SimPath", "Sprout23")
  soft(I[78], "CFrame", CFrame.new(1.425, -0.9474, 0.0483, -0.0631, 0.5846, -0.8089, -0.0302, 0.809, 0.587, 0.9976, 0.0614, -0.0334))
  soft(I[78], "Size", Vector3.new(1.061, 1.976, 1.087))
  soft(I[78], "Color", Color3.new(1, 1, 1))
  soft(I[78], "Material", Enum.Material.SmoothPlastic)
  soft(I[78], "Transparency", 1)
  pcall(function() I[78].DoubleSided = true end)
  I[78].Anchored = true; I[78].CanCollide = false; I[78].CanQuery = false; I[78].CanTouch = false; I[78].CastShadow = false
  I[78].Parent = folder
  I[79] = Instance.new("SurfaceAppearance"); I[79].Name = "Look"
  I[79]:SetAttribute("SimPath", "Sprout23.Look")
  soft(I[79], "Color", Color3.new(0.86, 0.93, 1))
  I[79].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[79], tex(assets, "sim:cc_ice__em"))
  soft(I[79], "EmissiveStrength", 0.22)
  soft(I[79], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[79].Parent = I[78]
  I[80] = meshPart(assets, "sim:cc_spike_2"); I[80].Name = "Sprout24"
  I[80]:SetAttribute("SimPath", "Sprout24")
  soft(I[80], "CFrame", CFrame.new(0.5145, -0.9688, -1.1885, 0.9221, 0.2391, 0.3042, -0.3624, 0.809, 0.4628, -0.1354, -0.537, 0.8327))
  soft(I[80], "Size", Vector3.new(1.112, 2.141, 1.436))
  soft(I[80], "Color", Color3.new(1, 1, 1))
  soft(I[80], "Material", Enum.Material.SmoothPlastic)
  soft(I[80], "Transparency", 1)
  pcall(function() I[80].DoubleSided = true end)
  I[80].Anchored = true; I[80].CanCollide = false; I[80].CanQuery = false; I[80].CanTouch = false; I[80].CastShadow = false
  I[80].Parent = folder
  I[81] = Instance.new("SurfaceAppearance"); I[81].Name = "Look"
  I[81]:SetAttribute("SimPath", "Sprout24.Look")
  soft(I[81], "Color", Color3.new(0.86, 0.93, 1))
  I[81].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[81], tex(assets, "sim:cc_ice__em"))
  soft(I[81], "EmissiveStrength", 0.22)
  soft(I[81], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[81].Parent = I[80]
  I[82] = meshPart(assets, "sim:dome"); I[82].Name = "Skin"
  I[82]:SetAttribute("SimPath", "Skin")
  soft(I[82], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[82], "Size", Vector3.new(2.9, 0.2, 2.9))
  soft(I[82], "Color", Color3.new(1, 1, 1))
  soft(I[82], "Material", Enum.Material.SmoothPlastic)
  soft(I[82], "Transparency", 1)
  pcall(function() I[82].DoubleSided = true end)
  I[82].Anchored = true; I[82].CanCollide = false; I[82].CanQuery = false; I[82].CanTouch = false; I[82].CastShadow = false
  I[82].Parent = folder
  I[83] = Instance.new("SurfaceAppearance"); I[83].Name = "Look"
  I[83]:SetAttribute("SimPath", "Skin.Look")
  soft(I[83], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[83], "Color", Color3.new(0.68, 0.93, 1))
  I[83].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[83], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[83], "EmissiveStrength", 2)
  soft(I[83], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[83].Parent = I[82]
  I[84] = Instance.new("Part"); I[84].Name = "Pull"
  I[84]:SetAttribute("SimPath", "Pull")
  soft(I[84], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[84], "Size", Vector3.new(8, 8, 8))
  soft(I[84], "Transparency", 1)
  soft(I[84], "Shape", Enum.PartType.Ball)
  I[84].Anchored = true; I[84].CanCollide = false; I[84].CanQuery = false; I[84].CanTouch = false; I[84].CastShadow = false
  I[84].Parent = folder
  I[85] = Instance.new("ParticleEmitter"); I[85].Name = "Pull"
  I[85]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[85], "Brightness", 4)
  soft(I[85], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[85], "Enabled", true)
  soft(I[85], "Lifetime", NumberRange.new(0.14, 0.2))
  soft(I[85], "LightEmission", 1)
  soft(I[85], "LightInfluence", 0)
  soft(I[85], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[85], "Rate", 0)
  soft(I[85], "Rotation", NumberRange.new(90, 90))
  soft(I[85], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[85], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[85], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[85], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[85], "Speed", NumberRange.new(16, 21.6))
  soft(I[85], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[85].Texture = tex(assets, "sim:spark_needle")
  I[85].Rate = 0
  I[85].Parent = I[84]
  I[86] = Instance.new("Part"); I[86].Name = "Leak"
  I[86]:SetAttribute("SimPath", "Leak")
  soft(I[86], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[86], "Size", Vector3.new(2.8, 3.2, 2.8))
  soft(I[86], "Transparency", 1)
  soft(I[86], "Shape", Enum.PartType.Ball)
  I[86].Anchored = true; I[86].CanCollide = false; I[86].CanQuery = false; I[86].CanTouch = false; I[86].CastShadow = false
  I[86].Parent = folder
  I[87] = Instance.new("ParticleEmitter"); I[87].Name = "Star"
  I[87]:SetAttribute("SimPath", "Leak.Star")
  soft(I[87], "Brightness", 4)
  soft(I[87], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[87], "Enabled", true)
  soft(I[87], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[87], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[87], "FlipbookStartRandom", true)
  soft(I[87], "Lifetime", NumberRange.new(0.3, 0.5))
  soft(I[87], "LightEmission", 0.9)
  soft(I[87], "LightInfluence", 0)
  soft(I[87], "Rate", 0)
  soft(I[87], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[87], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[87], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 0.765, 0.27), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[87], "Speed", NumberRange.new(0.1, 0.1))
  I[87].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[87], "ZOffset", 3)
  I[87].Rate = 0
  I[87].Parent = I[86]
  I[88] = Instance.new("Part"); I[88].Name = "Pop"
  I[88]:SetAttribute("SimPath", "Pop")
  soft(I[88], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[88], "Size", Vector3.new(1.52, 1.52, 1.52))
  soft(I[88], "Transparency", 1)
  soft(I[88], "Shape", Enum.PartType.Ball)
  I[88].Anchored = true; I[88].CanCollide = false; I[88].CanQuery = false; I[88].CanTouch = false; I[88].CastShadow = false
  I[88].Parent = folder
  I[89] = Instance.new("Attachment"); I[89].Name = "A"
  I[89]:SetAttribute("SimPath", "Pop.A")
  soft(I[89], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[89].Parent = I[88]
  I[90] = Instance.new("ParticleEmitter"); I[90].Name = "Flash"
  I[90]:SetAttribute("SimPath", "Pop.A.Flash")
  soft(I[90], "Brightness", 4)
  soft(I[90], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[90], "Enabled", true)
  soft(I[90], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[90], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[90], "FlipbookStartRandom", true)
  soft(I[90], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[90], "LightEmission", 1)
  soft(I[90], "LightInfluence", 0)
  soft(I[90], "Rate", 0)
  soft(I[90], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.375, 0), NumberSequenceKeypoint.new(1, 4.275, 0)}))
  soft(I[90], "Speed", NumberRange.new(0, 0))
  I[90].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[90], "ZOffset", 6)
  I[90].Rate = 0
  I[90].Parent = I[89]
  I[91] = Instance.new("ParticleEmitter"); I[91].Name = "Star"
  I[91]:SetAttribute("SimPath", "Pop.A.Star")
  soft(I[91], "Brightness", 7)
  soft(I[91], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[91], "Enabled", true)
  soft(I[91], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[91], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[91], "FlipbookBlendFrames", false)
  soft(I[91], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[91], "LightInfluence", 0)
  soft(I[91], "Rate", 0)
  soft(I[91], "Rotation", NumberRange.new(0, 360))
  soft(I[91], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.85, 0), NumberSequenceKeypoint.new(1, 7.125, 0)}))
  soft(I[91], "Speed", NumberRange.new(0, 0))
  I[91].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[91], "ZOffset", 3)
  I[91].Rate = 0
  I[91].Parent = I[89]
  I[92] = Instance.new("ParticleEmitter"); I[92].Name = "Dark"
  I[92]:SetAttribute("SimPath", "Pop.A.Dark")
  soft(I[92], "Brightness", 3)
  soft(I[92], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[92], "Enabled", true)
  soft(I[92], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[92], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[92], "FlipbookBlendFrames", false)
  soft(I[92], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[92], "LightInfluence", 0)
  soft(I[92], "Rate", 0)
  soft(I[92], "Rotation", NumberRange.new(0, 360))
  soft(I[92], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.8, 0), NumberSequenceKeypoint.new(1, 8.3125, 0)}))
  soft(I[92], "Speed", NumberRange.new(0, 0))
  I[92].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[92], "ZOffset", 0.5)
  I[92].Rate = 0
  I[92].Parent = I[89]
  I[93] = Instance.new("ParticleEmitter"); I[93].Name = "Needles"
  I[93]:SetAttribute("SimPath", "Pop.Needles")
  soft(I[93], "Brightness", 4.5)
  soft(I[93], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[93], "Drag", 5)
  soft(I[93], "Enabled", true)
  soft(I[93], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[93], "LightEmission", 0.5)
  soft(I[93], "LightInfluence", 0)
  soft(I[93], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[93], "Rate", 0)
  soft(I[93], "Rotation", NumberRange.new(90, 90))
  soft(I[93], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[93], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.1875, 0.4275), NumberSequenceKeypoint.new(0.6, 0.8075, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[93], "Speed", NumberRange.new(39.9, 79.8))
  soft(I[93], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[93].Texture = tex(assets, "sim:spark_needle")
  soft(I[93], "ZOffset", 2)
  I[93].Rate = 0
  I[93].Parent = I[88]
  I[94] = Instance.new("ParticleEmitter"); I[94].Name = "Slivers"
  I[94]:SetAttribute("SimPath", "Pop.Slivers")
  soft(I[94], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[94], "Brightness", 6)
  soft(I[94], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[94], "Drag", 2.4)
  soft(I[94], "Enabled", true)
  soft(I[94], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[94], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[94], "FlipbookStartRandom", true)
  soft(I[94], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[94], "LightInfluence", 0)
  soft(I[94], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[94], "Rate", 0)
  soft(I[94], "Rotation", NumberRange.new(90, 90))
  soft(I[94], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[94], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2375, 0), NumberSequenceKeypoint.new(0.12, 0.8075, 0.3325), NumberSequenceKeypoint.new(0.7, 0.665, 0.2375), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[94], "Speed", NumberRange.new(19, 49.4))
  I[94].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[94], "ZOffset", 2.5)
  I[94].Rate = 0
  I[94].Parent = I[88]
  I[95] = Instance.new("ParticleEmitter"); I[95].Name = "Mist"
  I[95]:SetAttribute("SimPath", "Pop.Mist")
  soft(I[95], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[95], "Brightness", 4)
  soft(I[95], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[95], "Drag", 3)
  soft(I[95], "Enabled", true)
  soft(I[95], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[95], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[95], "FlipbookBlendFrames", false)
  soft(I[95], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[95], "LightInfluence", 0.1)
  soft(I[95], "Rate", 0)
  soft(I[95], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[95], "Rotation", NumberRange.new(0, 360))
  soft(I[95], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[95], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.855, 0), NumberSequenceKeypoint.new(1, 2.85, 0.665)}))
  soft(I[95], "Speed", NumberRange.new(5.7, 15.2))
  I[95].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[95], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[95], "ZOffset", -1)
  I[95].Rate = 0
  I[95].Parent = I[88]
  I[96] = Instance.new("Part"); I[96].Name = "PopSky"
  I[96]:SetAttribute("SimPath", "PopSky")
  soft(I[96], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[96], "Size", Vector3.new(1, 1, 1))
  soft(I[96], "Transparency", 1)
  I[96].Anchored = true; I[96].CanCollide = false; I[96].CanQuery = false; I[96].CanTouch = false; I[96].CastShadow = false
  I[96].Parent = folder
  I[97] = Instance.new("Attachment"); I[97].Name = "A"
  I[97]:SetAttribute("SimPath", "PopSky.A")
  soft(I[97], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[97].Parent = I[96]
  I[98] = Instance.new("ParticleEmitter"); I[98].Name = "Up"
  I[98]:SetAttribute("SimPath", "PopSky.A.Up")
  soft(I[98], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[98], "Brightness", 6)
  soft(I[98], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[98], "Drag", 1.6)
  soft(I[98], "Enabled", true)
  soft(I[98], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[98], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[98], "FlipbookStartRandom", true)
  soft(I[98], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[98], "LightInfluence", 0)
  soft(I[98], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[98], "Rate", 0)
  soft(I[98], "Rotation", NumberRange.new(90, 90))
  soft(I[98], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.19, 0), NumberSequenceKeypoint.new(0.15, 0.7125, 0.285), NumberSequenceKeypoint.new(0.7, 0.5225, 0.19), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[98], "Speed", NumberRange.new(32.3, 66.5))
  soft(I[98], "SpreadAngle", Vector2.new(42, 42))
  I[98].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[98], "ZOffset", 1)
  I[98].Rate = 0
  I[98].Parent = I[97]
  I[99] = Instance.new("ParticleEmitter"); I[99].Name = "Glitter"
  I[99]:SetAttribute("SimPath", "PopSky.A.Glitter")
  soft(I[99], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[99], "Brightness", 4)
  soft(I[99], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[99], "Drag", 1.6)
  soft(I[99], "Enabled", true)
  soft(I[99], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[99], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[99], "FlipbookStartRandom", true)
  soft(I[99], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[99], "LightEmission", 1)
  soft(I[99], "LightInfluence", 0)
  soft(I[99], "Rate", 0)
  soft(I[99], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[99], "Rotation", NumberRange.new(0, 360))
  soft(I[99], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.3325, 0.1188), NumberSequenceKeypoint.new(0.7, 0.19, 0.0712), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[99], "Speed", NumberRange.new(13.3, 38))
  soft(I[99], "SpreadAngle", Vector2.new(70, 70))
  I[99].Texture = tex(assets, "sim:impact_star4_2x2")
  I[99].Rate = 0
  I[99].Parent = I[97]
  I[100] = Instance.new("Part"); I[100].Name = "Pop2"
  I[100]:SetAttribute("SimPath", "Pop2")
  soft(I[100], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[100], "Size", Vector3.new(0.96, 0.96, 0.96))
  soft(I[100], "Transparency", 1)
  soft(I[100], "Shape", Enum.PartType.Ball)
  I[100].Anchored = true; I[100].CanCollide = false; I[100].CanQuery = false; I[100].CanTouch = false; I[100].CastShadow = false
  I[100].Parent = folder
  I[101] = Instance.new("Attachment"); I[101].Name = "A"
  I[101]:SetAttribute("SimPath", "Pop2.A")
  soft(I[101], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[101].Parent = I[100]
  I[102] = Instance.new("ParticleEmitter"); I[102].Name = "Flash"
  I[102]:SetAttribute("SimPath", "Pop2.A.Flash")
  soft(I[102], "Brightness", 4)
  soft(I[102], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[102], "Enabled", true)
  soft(I[102], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[102], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[102], "FlipbookStartRandom", true)
  soft(I[102], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[102], "LightEmission", 1)
  soft(I[102], "LightInfluence", 0)
  soft(I[102], "Rate", 0)
  soft(I[102], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 2.7, 0)}))
  soft(I[102], "Speed", NumberRange.new(0, 0))
  I[102].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[102], "ZOffset", 6)
  I[102].Rate = 0
  I[102].Parent = I[101]
  I[103] = Instance.new("ParticleEmitter"); I[103].Name = "Star"
  I[103]:SetAttribute("SimPath", "Pop2.A.Star")
  soft(I[103], "Brightness", 7)
  soft(I[103], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[103], "Enabled", true)
  soft(I[103], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[103], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[103], "FlipbookBlendFrames", false)
  soft(I[103], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[103], "LightInfluence", 0)
  soft(I[103], "Rate", 0)
  soft(I[103], "Rotation", NumberRange.new(0, 360))
  soft(I[103], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[103], "Speed", NumberRange.new(0, 0))
  I[103].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[103], "ZOffset", 3)
  I[103].Rate = 0
  I[103].Parent = I[101]
  I[104] = Instance.new("ParticleEmitter"); I[104].Name = "Dark"
  I[104]:SetAttribute("SimPath", "Pop2.A.Dark")
  soft(I[104], "Brightness", 3)
  soft(I[104], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[104], "Enabled", true)
  soft(I[104], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[104], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[104], "FlipbookBlendFrames", false)
  soft(I[104], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[104], "LightInfluence", 0)
  soft(I[104], "Rate", 0)
  soft(I[104], "Rotation", NumberRange.new(0, 360))
  soft(I[104], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.4, 0), NumberSequenceKeypoint.new(1, 5.25, 0)}))
  soft(I[104], "Speed", NumberRange.new(0, 0))
  I[104].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[104], "ZOffset", 0.5)
  I[104].Rate = 0
  I[104].Parent = I[101]
  I[105] = Instance.new("ParticleEmitter"); I[105].Name = "Needles"
  I[105]:SetAttribute("SimPath", "Pop2.Needles")
  soft(I[105], "Brightness", 4.5)
  soft(I[105], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[105], "Drag", 5)
  soft(I[105], "Enabled", true)
  soft(I[105], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[105], "LightEmission", 0.5)
  soft(I[105], "LightInfluence", 0)
  soft(I[105], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[105], "Rate", 0)
  soft(I[105], "Rotation", NumberRange.new(90, 90))
  soft(I[105], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[105], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.75, 0.27), NumberSequenceKeypoint.new(0.6, 0.51, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[105], "Speed", NumberRange.new(25.2, 50.4))
  soft(I[105], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[105].Texture = tex(assets, "sim:spark_needle")
  soft(I[105], "ZOffset", 2)
  I[105].Rate = 0
  I[105].Parent = I[100]
  I[106] = Instance.new("ParticleEmitter"); I[106].Name = "Slivers"
  I[106]:SetAttribute("SimPath", "Pop2.Slivers")
  soft(I[106], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[106], "Brightness", 6)
  soft(I[106], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[106], "Drag", 2.4)
  soft(I[106], "Enabled", true)
  soft(I[106], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[106], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[106], "FlipbookStartRandom", true)
  soft(I[106], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[106], "LightInfluence", 0)
  soft(I[106], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[106], "Rate", 0)
  soft(I[106], "Rotation", NumberRange.new(90, 90))
  soft(I[106], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[106], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.15, 0), NumberSequenceKeypoint.new(0.12, 0.51, 0.21), NumberSequenceKeypoint.new(0.7, 0.42, 0.15), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[106], "Speed", NumberRange.new(12, 31.2))
  I[106].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[106], "ZOffset", 2.5)
  I[106].Rate = 0
  I[106].Parent = I[100]
  I[107] = Instance.new("ParticleEmitter"); I[107].Name = "Mist"
  I[107]:SetAttribute("SimPath", "Pop2.Mist")
  soft(I[107], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[107], "Brightness", 4)
  soft(I[107], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[107], "Drag", 3)
  soft(I[107], "Enabled", true)
  soft(I[107], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[107], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[107], "FlipbookBlendFrames", false)
  soft(I[107], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[107], "LightInfluence", 0.1)
  soft(I[107], "Rate", 0)
  soft(I[107], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[107], "Rotation", NumberRange.new(0, 360))
  soft(I[107], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[107], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.54, 0), NumberSequenceKeypoint.new(1, 1.8, 0.42)}))
  soft(I[107], "Speed", NumberRange.new(3.6, 9.6))
  I[107].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[107], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[107], "ZOffset", -1)
  I[107].Rate = 0
  I[107].Parent = I[100]
  I[108] = Instance.new("Part"); I[108].Name = "Pop2Sky"
  I[108]:SetAttribute("SimPath", "Pop2Sky")
  soft(I[108], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[108], "Size", Vector3.new(1, 1, 1))
  soft(I[108], "Transparency", 1)
  I[108].Anchored = true; I[108].CanCollide = false; I[108].CanQuery = false; I[108].CanTouch = false; I[108].CastShadow = false
  I[108].Parent = folder
  I[109] = Instance.new("Attachment"); I[109].Name = "A"
  I[109]:SetAttribute("SimPath", "Pop2Sky.A")
  soft(I[109], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[109].Parent = I[108]
  I[110] = Instance.new("ParticleEmitter"); I[110].Name = "Up"
  I[110]:SetAttribute("SimPath", "Pop2Sky.A.Up")
  soft(I[110], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[110], "Brightness", 6)
  soft(I[110], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[110], "Drag", 1.6)
  soft(I[110], "Enabled", true)
  soft(I[110], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[110], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[110], "FlipbookStartRandom", true)
  soft(I[110], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[110], "LightInfluence", 0)
  soft(I[110], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[110], "Rate", 0)
  soft(I[110], "Rotation", NumberRange.new(90, 90))
  soft(I[110], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.12, 0), NumberSequenceKeypoint.new(0.15, 0.45, 0.18), NumberSequenceKeypoint.new(0.7, 0.33, 0.12), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[110], "Speed", NumberRange.new(20.4, 42))
  soft(I[110], "SpreadAngle", Vector2.new(42, 42))
  I[110].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[110], "ZOffset", 1)
  I[110].Rate = 0
  I[110].Parent = I[109]
  I[111] = Instance.new("ParticleEmitter"); I[111].Name = "Glitter"
  I[111]:SetAttribute("SimPath", "Pop2Sky.A.Glitter")
  soft(I[111], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[111], "Brightness", 4)
  soft(I[111], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[111], "Drag", 1.6)
  soft(I[111], "Enabled", true)
  soft(I[111], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[111], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[111], "FlipbookStartRandom", true)
  soft(I[111], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[111], "LightEmission", 1)
  soft(I[111], "LightInfluence", 0)
  soft(I[111], "Rate", 0)
  soft(I[111], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[111], "Rotation", NumberRange.new(0, 360))
  soft(I[111], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.075), NumberSequenceKeypoint.new(0.7, 0.12, 0.045), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[111], "Speed", NumberRange.new(8.4, 24))
  soft(I[111], "SpreadAngle", Vector2.new(70, 70))
  I[111].Texture = tex(assets, "sim:impact_star4_2x2")
  I[111].Rate = 0
  I[111].Parent = I[109]
  I[112] = Instance.new("Part"); I[112].Name = "Star"
  I[112]:SetAttribute("SimPath", "Star")
  soft(I[112], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[112], "Size", Vector3.new(1, 1, 1))
  soft(I[112], "Transparency", 1)
  I[112].Anchored = true; I[112].CanCollide = false; I[112].CanQuery = false; I[112].CanTouch = false; I[112].CastShadow = false
  I[112].Parent = folder
  I[113] = Instance.new("Attachment"); I[113].Name = "A"
  I[113]:SetAttribute("SimPath", "Star.A")
  soft(I[113], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[113].Parent = I[112]
  I[114] = Instance.new("ParticleEmitter"); I[114].Name = "S0"
  I[114]:SetAttribute("SimPath", "Star.A.S0")
  soft(I[114], "Brightness", 9)
  soft(I[114], "Enabled", true)
  soft(I[114], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[114], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[114], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[114], "LightInfluence", 0)
  soft(I[114], "Rate", 0)
  soft(I[114], "RotSpeed", NumberRange.new(60, 60))
  soft(I[114], "Rotation", NumberRange.new(8, 8))
  soft(I[114], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.675, 0), NumberSequenceKeypoint.new(0.18, 2.5875, 0), NumberSequenceKeypoint.new(0.35, 2.25, 0), NumberSequenceKeypoint.new(0.8, 2.1375, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[114], "Speed", NumberRange.new(0, 0))
  I[114].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[114], "ZOffset", 5)
  I[114].Rate = 0
  I[114].Parent = I[113]
  I[115] = Instance.new("ParticleEmitter"); I[115].Name = "S1"
  I[115]:SetAttribute("SimPath", "Star.A.S1")
  soft(I[115], "Brightness", 7)
  soft(I[115], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[115], "Enabled", true)
  soft(I[115], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[115], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[115], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[115], "LightInfluence", 0)
  soft(I[115], "Rate", 0)
  soft(I[115], "RotSpeed", NumberRange.new(60, 60))
  soft(I[115], "Rotation", NumberRange.new(26, 26))
  soft(I[115], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.999, 0), NumberSequenceKeypoint.new(0.18, 3.8295, 0), NumberSequenceKeypoint.new(0.35, 3.33, 0), NumberSequenceKeypoint.new(0.8, 3.1635, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[115], "Speed", NumberRange.new(0, 0))
  I[115].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[115], "ZOffset", 4)
  I[115].Rate = 0
  I[115].Parent = I[113]
  I[116] = Instance.new("ParticleEmitter"); I[116].Name = "S2"
  I[116]:SetAttribute("SimPath", "Star.A.S2")
  soft(I[116], "Brightness", 4)
  soft(I[116], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.03, 0.09, 0.45))}))
  soft(I[116], "Enabled", true)
  soft(I[116], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[116], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[116], "Lifetime", NumberRange.new(0.38, 0.38))
  soft(I[116], "LightInfluence", 0)
  soft(I[116], "Rate", 0)
  soft(I[116], "RotSpeed", NumberRange.new(60, 60))
  soft(I[116], "Rotation", NumberRange.new(44, 44))
  soft(I[116], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.215, 0), NumberSequenceKeypoint.new(0.18, 4.6575, 0), NumberSequenceKeypoint.new(0.35, 4.05, 0), NumberSequenceKeypoint.new(0.8, 3.8475, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[116], "Speed", NumberRange.new(0, 0))
  I[116].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[116], "ZOffset", 3)
  I[116].Rate = 0
  I[116].Parent = I[113]
  I[117] = Instance.new("Part"); I[117].Name = "Halo"
  I[117]:SetAttribute("SimPath", "Halo")
  soft(I[117], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[117], "Size", Vector3.new(1, 1, 1))
  soft(I[117], "Transparency", 1)
  I[117].Anchored = true; I[117].CanCollide = false; I[117].CanQuery = false; I[117].CanTouch = false; I[117].CastShadow = false
  I[117].Parent = folder
  I[118] = Instance.new("Attachment"); I[118].Name = "A"
  I[118]:SetAttribute("SimPath", "Halo.A")
  soft(I[118], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[118].Parent = I[117]
  I[119] = Instance.new("ParticleEmitter"); I[119].Name = "Ring0"
  I[119]:SetAttribute("SimPath", "Halo.A.Ring0")
  soft(I[119], "Brightness", 5)
  soft(I[119], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[119], "EmissionDirection", Enum.NormalId.Front)
  soft(I[119], "Enabled", true)
  soft(I[119], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[119], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[119], "FlipbookBlendFrames", false)
  soft(I[119], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[119], "LightEmission", 0.2)
  soft(I[119], "LightInfluence", 0)
  soft(I[119], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[119], "Rate", 0)
  soft(I[119], "Rotation", NumberRange.new(0, 360))
  soft(I[119], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(0.5, 3.825, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[119], "Speed", NumberRange.new(0.01, 0.01))
  I[119].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[119], "ZOffset", 0.5)
  I[119].Rate = 0
  I[119].Parent = I[118]
  I[120] = Instance.new("ParticleEmitter"); I[120].Name = "Ring1"
  I[120]:SetAttribute("SimPath", "Halo.A.Ring1")
  soft(I[120], "Brightness", 5)
  soft(I[120], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[120], "EmissionDirection", Enum.NormalId.Front)
  soft(I[120], "Enabled", true)
  soft(I[120], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[120], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[120], "FlipbookBlendFrames", false)
  soft(I[120], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[120], "LightEmission", 0.2)
  soft(I[120], "LightInfluence", 0)
  soft(I[120], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[120], "Rate", 0)
  soft(I[120], "Rotation", NumberRange.new(0, 360))
  soft(I[120], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.3, 0), NumberSequenceKeypoint.new(0.5, 5.525, 0), NumberSequenceKeypoint.new(1, 6.5, 0)}))
  soft(I[120], "Speed", NumberRange.new(0.01, 0.01))
  I[120].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[120], "ZOffset", 0.5)
  I[120].Rate = 0
  I[120].Parent = I[118]
  I[121] = Instance.new("Part"); I[121].Name = "Quake"
  I[121]:SetAttribute("SimPath", "Quake")
  soft(I[121], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[121], "Size", Vector3.new(2.4, 0.1, 2.4))
  soft(I[121], "Transparency", 1)
  I[121].Anchored = true; I[121].CanCollide = false; I[121].CanQuery = false; I[121].CanTouch = false; I[121].CastShadow = false
  I[121].Parent = folder
  I[122] = Instance.new("Attachment"); I[122].Name = "A"
  I[122]:SetAttribute("SimPath", "Quake.A")
  soft(I[122], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[122].Parent = I[121]
  I[123] = Instance.new("ParticleEmitter"); I[123].Name = "Ring0"
  I[123]:SetAttribute("SimPath", "Quake.A.Ring0")
  soft(I[123], "Brightness", 5)
  soft(I[123], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[123], "Enabled", true)
  soft(I[123], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[123], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[123], "FlipbookBlendFrames", false)
  soft(I[123], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[123], "LightEmission", 0.2)
  soft(I[123], "LightInfluence", 0)
  soft(I[123], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[123], "Rate", 0)
  soft(I[123], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(1, 10, 0)}))
  soft(I[123], "Speed", NumberRange.new(0.01, 0.01))
  I[123].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[123], "ZOffset", 0.3)
  I[123].Rate = 0
  I[123].Parent = I[122]
  I[124] = Instance.new("ParticleEmitter"); I[124].Name = "Ring1"
  I[124]:SetAttribute("SimPath", "Quake.A.Ring1")
  soft(I[124], "Brightness", 5)
  soft(I[124], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[124], "Enabled", true)
  soft(I[124], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[124], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[124], "FlipbookBlendFrames", false)
  soft(I[124], "Lifetime", NumberRange.new(0.52, 0.52))
  soft(I[124], "LightEmission", 0.2)
  soft(I[124], "LightInfluence", 0)
  soft(I[124], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[124], "Rate", 0)
  soft(I[124], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(1, 7.8, 0)}))
  soft(I[124], "Speed", NumberRange.new(0.01, 0.01))
  I[124].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[124], "ZOffset", 0.25)
  I[124].Rate = 0
  I[124].Parent = I[122]
  I[125] = Instance.new("ParticleEmitter"); I[125].Name = "Race"
  I[125]:SetAttribute("SimPath", "Quake.Race")
  soft(I[125], "Brightness", 4)
  soft(I[125], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[125], "Drag", 5)
  soft(I[125], "Enabled", true)
  soft(I[125], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[125], "LightEmission", 0.6)
  soft(I[125], "LightInfluence", 0)
  soft(I[125], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[125], "Rate", 0)
  soft(I[125], "Rotation", NumberRange.new(90, 90))
  soft(I[125], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[125], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[125], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.28, 0.48), NumberSequenceKeypoint.new(0.5, 0.96, 0.32), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[125], "Speed", NumberRange.new(24, 52.8))
  soft(I[125], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[125].Texture = tex(assets, "sim:spark_needle")
  I[125].Rate = 0
  I[125].Parent = I[121]
  I[126] = Instance.new("Part"); I[126].Name = "QuakeSnow"
  I[126]:SetAttribute("SimPath", "QuakeSnow")
  soft(I[126], "CFrame", CFrame.new(0, 1.84, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[126], "Size", Vector3.new(4, 0.5, 4))
  soft(I[126], "Transparency", 1)
  I[126].Anchored = true; I[126].CanCollide = false; I[126].CanQuery = false; I[126].CanTouch = false; I[126].CastShadow = false
  I[126].Parent = folder
  I[127] = Instance.new("ParticleEmitter"); I[127].Name = "Puffs"
  I[127]:SetAttribute("SimPath", "QuakeSnow.Puffs")
  soft(I[127], "Acceleration", Vector3.new(0, 3, 0))
  soft(I[127], "Brightness", 4.5)
  soft(I[127], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[127], "Drag", 3)
  soft(I[127], "Enabled", true)
  soft(I[127], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[127], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[127], "FlipbookBlendFrames", false)
  soft(I[127], "Lifetime", NumberRange.new(0.55, 1))
  soft(I[127], "LightInfluence", 0)
  soft(I[127], "Rate", 0)
  soft(I[127], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[127], "Rotation", NumberRange.new(0, 360))
  soft(I[127], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[127], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[127], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0.16), NumberSequenceKeypoint.new(0.3, 1.36, 0.4), NumberSequenceKeypoint.new(0.6, 1.12, 0.32), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[127], "Speed", NumberRange.new(14.4, 25.6))
  I[127].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[127], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[127].Rate = 0
  I[127].Parent = I[126]
  I[128] = meshPart(assets, "sim:dome"); I[128].Name = "QuakeDome"
  I[128]:SetAttribute("SimPath", "QuakeDome")
  soft(I[128], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[128], "Size", Vector3.new(2, 1, 2))
  soft(I[128], "Color", Color3.new(1, 1, 1))
  soft(I[128], "Material", Enum.Material.SmoothPlastic)
  soft(I[128], "Transparency", 1)
  pcall(function() I[128].DoubleSided = true end)
  I[128].Anchored = true; I[128].CanCollide = false; I[128].CanQuery = false; I[128].CanTouch = false; I[128].CastShadow = false
  I[128].Parent = folder
  I[129] = Instance.new("SurfaceAppearance"); I[129].Name = "Look"
  I[129]:SetAttribute("SimPath", "QuakeDome.Look")
  soft(I[129], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[129], "Color", Color3.new(0.16, 0.68, 1))
  I[129].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[129], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[129], "EmissiveStrength", 2.2)
  soft(I[129], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[129].Parent = I[128]
  I[130] = Instance.new("Part"); I[130].Name = "Shell"
  I[130]:SetAttribute("SimPath", "Shell")
  soft(I[130], "CFrame", CFrame.new(0, 1.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[130], "Size", Vector3.new(2.8, 2.6, 2.8))
  soft(I[130], "Transparency", 1)
  I[130].Anchored = true; I[130].CanCollide = false; I[130].CanQuery = false; I[130].CanTouch = false; I[130].CastShadow = false
  I[130].Parent = folder
  I[131] = Instance.new("ParticleEmitter"); I[131].Name = "Slivers"
  I[131]:SetAttribute("SimPath", "Shell.Slivers")
  soft(I[131], "Acceleration", Vector3.new(0, -46, 0))
  soft(I[131], "Brightness", 6)
  soft(I[131], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[131], "Drag", 1.8)
  soft(I[131], "Enabled", true)
  soft(I[131], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[131], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[131], "FlipbookStartRandom", true)
  soft(I[131], "Lifetime", NumberRange.new(0.5, 1))
  soft(I[131], "LightInfluence", 0)
  soft(I[131], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[131], "Rate", 0)
  soft(I[131], "Rotation", NumberRange.new(90, 90))
  soft(I[131], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[131], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0.3), NumberSequenceKeypoint.new(0.7, 0.55, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[131], "Speed", NumberRange.new(16, 46))
  soft(I[131], "SpreadAngle", Vector2.new(60, 60))
  I[131].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[131], "ZOffset", 1)
  I[131].Rate = 0
  I[131].Parent = I[130]
  I[132] = Instance.new("ParticleEmitter"); I[132].Name = "Powder"
  I[132]:SetAttribute("SimPath", "Shell.Powder")
  soft(I[132], "Brightness", 4.5)
  soft(I[132], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[132], "Drag", 2)
  soft(I[132], "Enabled", true)
  soft(I[132], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[132], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[132], "FlipbookBlendFrames", false)
  soft(I[132], "Lifetime", NumberRange.new(0.45, 0.8))
  soft(I[132], "LightInfluence", 0)
  soft(I[132], "Rate", 0)
  soft(I[132], "Rotation", NumberRange.new(0, 360))
  soft(I[132], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[132], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.3, 1.7, 0.5), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[132], "Speed", NumberRange.new(3, 9))
  I[132].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[132], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.1, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  I[132].Rate = 0
  I[132].Parent = I[130]
  I[133] = Instance.new("ParticleEmitter"); I[133].Name = "Glint"
  I[133]:SetAttribute("SimPath", "Shell.Glint")
  soft(I[133], "Brightness", 4)
  soft(I[133], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[133], "Enabled", true)
  soft(I[133], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[133], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[133], "FlipbookStartRandom", true)
  soft(I[133], "Lifetime", NumberRange.new(0.12, 0.3))
  soft(I[133], "LightEmission", 1)
  soft(I[133], "LightInfluence", 0)
  soft(I[133], "Rate", 0)
  soft(I[133], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[133], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.3, 0.4), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[133], "Speed", NumberRange.new(0.1, 0.1))
  I[133].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[133], "ZOffset", 4)
  I[133].Rate = 0
  I[133].Parent = I[130]
  I[134] = meshPart(assets, "sim:cc_chunk_2"); I[134].Name = "ShellBit0"
  I[134]:SetAttribute("SimPath", "ShellBit0")
  soft(I[134], "CFrame", CFrame.new(0.5374, 1.0739, -0.4982, -0.088, 0, -0.9961, 0.8558, 0.5117, -0.0756, 0.5097, -0.8591, -0.0451))
  soft(I[134], "Size", Vector3.new(0.9868, 1.3296, 0.9124))
  soft(I[134], "Color", Color3.new(1, 1, 1))
  soft(I[134], "Material", Enum.Material.SmoothPlastic)
  soft(I[134], "Transparency", 1)
  pcall(function() I[134].DoubleSided = true end)
  I[134].Anchored = true; I[134].CanCollide = false; I[134].CanQuery = false; I[134].CanTouch = false; I[134].CastShadow = false
  I[134].Parent = folder
  I[135] = Instance.new("SurfaceAppearance"); I[135].Name = "Look"
  I[135]:SetAttribute("SimPath", "ShellBit0.Look")
  soft(I[135], "Color", Color3.new(1.0174, 0.927, 1.0015))
  I[135].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[135], tex(assets, "sim:cc_ice__em"))
  soft(I[135], "EmissiveStrength", 1.1)
  soft(I[135], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[135].Parent = I[134]
  I[136] = meshPart(assets, "sim:cc_chunk_0"); I[136].Name = "ShellBit1"
  I[136]:SetAttribute("SimPath", "ShellBit1")
  soft(I[136], "CFrame", CFrame.new(-0.0662, 1.2009, -0.5569, -0.9758, 0, 0.2188, 0.0375, 0.9852, 0.1674, -0.2155, 0.1716, -0.9613))
  soft(I[136], "Size", Vector3.new(0.6171, 0.9929, 0.5594))
  soft(I[136], "Color", Color3.new(1, 1, 1))
  soft(I[136], "Material", Enum.Material.SmoothPlastic)
  soft(I[136], "Transparency", 1)
  pcall(function() I[136].DoubleSided = true end)
  I[136].Anchored = true; I[136].CanCollide = false; I[136].CanQuery = false; I[136].CanTouch = false; I[136].CastShadow = false
  I[136].Parent = folder
  I[137] = Instance.new("SurfaceAppearance"); I[137].Name = "Look"
  I[137]:SetAttribute("SimPath", "ShellBit1.Look")
  soft(I[137], "Color", Color3.new(0.9296, 0.945, 1.0729))
  I[137].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[137], tex(assets, "sim:cc_ice__em"))
  soft(I[137], "EmissiveStrength", 1.1)
  soft(I[137], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[137].Parent = I[136]
  I[138] = meshPart(assets, "sim:cc_chunk_1"); I[138].Name = "ShellBit2"
  I[138]:SetAttribute("SimPath", "ShellBit2")
  soft(I[138], "CFrame", CFrame.new(-0.3818, 1.5761, 0.3561, 0.8327, 0, -0.5538, 0.5511, -0.0979, 0.8287, -0.0542, -0.9952, -0.0815))
  soft(I[138], "Size", Vector3.new(0.7081, 1.1006, 0.5447))
  soft(I[138], "Color", Color3.new(1, 1, 1))
  soft(I[138], "Material", Enum.Material.SmoothPlastic)
  soft(I[138], "Transparency", 1)
  pcall(function() I[138].DoubleSided = true end)
  I[138].Anchored = true; I[138].CanCollide = false; I[138].CanQuery = false; I[138].CanTouch = false; I[138].CastShadow = false
  I[138].Parent = folder
  I[139] = Instance.new("SurfaceAppearance"); I[139].Name = "Look"
  I[139]:SetAttribute("SimPath", "ShellBit2.Look")
  soft(I[139], "Color", Color3.new(1.0407, 1.0474, 0.9384))
  I[139].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[139], tex(assets, "sim:cc_ice__em"))
  soft(I[139], "EmissiveStrength", 1.1)
  soft(I[139], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[139].Parent = I[138]
  I[140] = meshPart(assets, "sim:cc_chunk_2"); I[140].Name = "ShellBit3"
  I[140]:SetAttribute("SimPath", "ShellBit3")
  soft(I[140], "CFrame", CFrame.new(0.001, 1.5389, -0.1753, 0.8079, 0, -0.5893, 0.3956, 0.7411, 0.5424, 0.4367, -0.6714, 0.5988))
  soft(I[140], "Size", Vector3.new(0.968, 1.3043, 0.895))
  soft(I[140], "Color", Color3.new(1, 1, 1))
  soft(I[140], "Material", Enum.Material.SmoothPlastic)
  soft(I[140], "Transparency", 1)
  pcall(function() I[140].DoubleSided = true end)
  I[140].Anchored = true; I[140].CanCollide = false; I[140].CanQuery = false; I[140].CanTouch = false; I[140].CastShadow = false
  I[140].Parent = folder
  I[141] = Instance.new("SurfaceAppearance"); I[141].Name = "Look"
  I[141]:SetAttribute("SimPath", "ShellBit3.Look")
  soft(I[141], "Color", Color3.new(0.9653, 0.9919, 1.0801))
  I[141].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[141], tex(assets, "sim:cc_ice__em"))
  soft(I[141], "EmissiveStrength", 1.1)
  soft(I[141], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[141].Parent = I[140]
  I[142] = meshPart(assets, "sim:cc_chunk_0"); I[142].Name = "ShellBit4"
  I[142]:SetAttribute("SimPath", "ShellBit4")
  soft(I[142], "CFrame", CFrame.new(-0.2285, 1.6144, 0.2474, -0.9938, 0, -0.1113, 0.003, -0.9996, -0.0265, -0.1112, -0.0267, 0.9934))
  soft(I[142], "Size", Vector3.new(0.8011, 1.289, 0.7261))
  soft(I[142], "Color", Color3.new(1, 1, 1))
  soft(I[142], "Material", Enum.Material.SmoothPlastic)
  soft(I[142], "Transparency", 1)
  pcall(function() I[142].DoubleSided = true end)
  I[142].Anchored = true; I[142].CanCollide = false; I[142].CanQuery = false; I[142].CanTouch = false; I[142].CastShadow = false
  I[142].Parent = folder
  I[143] = Instance.new("SurfaceAppearance"); I[143].Name = "Look"
  I[143]:SetAttribute("SimPath", "ShellBit4.Look")
  soft(I[143], "Color", Color3.new(1.0129, 0.997, 0.928))
  I[143].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[143], tex(assets, "sim:cc_ice__em"))
  soft(I[143], "EmissiveStrength", 1.1)
  soft(I[143], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[143].Parent = I[142]
  I[144] = meshPart(assets, "sim:cc_chunk_1"); I[144].Name = "ShellBit5"
  I[144]:SetAttribute("SimPath", "ShellBit5")
  soft(I[144], "CFrame", CFrame.new(0.2937, 1.0753, 0.1835, 0.1464, 0, 0.9892, 0.9788, -0.1446, -0.1449, 0.1431, 0.9895, -0.0212))
  soft(I[144], "Size", Vector3.new(0.457, 0.7102, 0.3515))
  soft(I[144], "Color", Color3.new(1, 1, 1))
  soft(I[144], "Material", Enum.Material.SmoothPlastic)
  soft(I[144], "Transparency", 1)
  pcall(function() I[144].DoubleSided = true end)
  I[144].Anchored = true; I[144].CanCollide = false; I[144].CanQuery = false; I[144].CanTouch = false; I[144].CastShadow = false
  I[144].Parent = folder
  I[145] = Instance.new("SurfaceAppearance"); I[145].Name = "Look"
  I[145]:SetAttribute("SimPath", "ShellBit5.Look")
  soft(I[145], "Color", Color3.new(1.0689, 0.8766, 0.9806))
  I[145].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[145], tex(assets, "sim:cc_ice__em"))
  soft(I[145], "EmissiveStrength", 1.1)
  soft(I[145], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[145].Parent = I[144]
  I[146] = meshPart(assets, "sim:cc_chunk_2"); I[146].Name = "ShellBit6"
  I[146]:SetAttribute("SimPath", "ShellBit6")
  soft(I[146], "CFrame", CFrame.new(0.2073, 1.0897, 0.5455, -0.1289, 0, -0.9917, -0.1572, 0.9873, 0.0204, 0.9791, 0.1586, -0.1273))
  soft(I[146], "Size", Vector3.new(0.516, 0.6952, 0.4771))
  soft(I[146], "Color", Color3.new(1, 1, 1))
  soft(I[146], "Material", Enum.Material.SmoothPlastic)
  soft(I[146], "Transparency", 1)
  pcall(function() I[146].DoubleSided = true end)
  I[146].Anchored = true; I[146].CanCollide = false; I[146].CanQuery = false; I[146].CanTouch = false; I[146].CastShadow = false
  I[146].Parent = folder
  I[147] = Instance.new("SurfaceAppearance"); I[147].Name = "Look"
  I[147]:SetAttribute("SimPath", "ShellBit6.Look")
  soft(I[147], "Color", Color3.new(0.8553, 0.9139, 1.0533))
  I[147].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[147], tex(assets, "sim:cc_ice__em"))
  soft(I[147], "EmissiveStrength", 1.1)
  soft(I[147], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[147].Parent = I[146]
  I[148] = meshPart(assets, "sim:cc_chunk_0"); I[148].Name = "ShellBit7"
  I[148]:SetAttribute("SimPath", "ShellBit7")
  soft(I[148], "CFrame", CFrame.new(0.1383, 1.4855, -0.4643, 0.9813, 0, 0.1924, 0.1642, -0.521, -0.8376, 0.1002, 0.8536, -0.5112))
  soft(I[148], "Size", Vector3.new(0.5169, 0.8317, 0.4686))
  soft(I[148], "Color", Color3.new(1, 1, 1))
  soft(I[148], "Material", Enum.Material.SmoothPlastic)
  soft(I[148], "Transparency", 1)
  pcall(function() I[148].DoubleSided = true end)
  I[148].Anchored = true; I[148].CanCollide = false; I[148].CanQuery = false; I[148].CanTouch = false; I[148].CastShadow = false
  I[148].Parent = folder
  I[149] = Instance.new("SurfaceAppearance"); I[149].Name = "Look"
  I[149]:SetAttribute("SimPath", "ShellBit7.Look")
  soft(I[149], "Color", Color3.new(0.9622, 1.0415, 1.035))
  I[149].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[149], tex(assets, "sim:cc_ice__em"))
  soft(I[149], "EmissiveStrength", 1.1)
  soft(I[149], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[149].Parent = I[148]
  I[150] = meshPart(assets, "sim:cc_chunk_1"); I[150].Name = "ShellBit8"
  I[150]:SetAttribute("SimPath", "ShellBit8")
  soft(I[150], "CFrame", CFrame.new(-0.0626, 1.5649, -0.447, -0.7822, 0, 0.623, -0.317, -0.8609, -0.398, 0.5363, -0.5088, 0.6734))
  soft(I[150], "Size", Vector3.new(0.4105, 0.638, 0.3158))
  soft(I[150], "Color", Color3.new(1, 1, 1))
  soft(I[150], "Material", Enum.Material.SmoothPlastic)
  soft(I[150], "Transparency", 1)
  pcall(function() I[150].DoubleSided = true end)
  I[150].Anchored = true; I[150].CanCollide = false; I[150].CanQuery = false; I[150].CanTouch = false; I[150].CastShadow = false
  I[150].Parent = folder
  I[151] = Instance.new("SurfaceAppearance"); I[151].Name = "Look"
  I[151]:SetAttribute("SimPath", "ShellBit8.Look")
  soft(I[151], "Color", Color3.new(0.9787, 0.886, 1.0899))
  I[151].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[151], tex(assets, "sim:cc_ice__em"))
  soft(I[151], "EmissiveStrength", 1.1)
  soft(I[151], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[151].Parent = I[150]
  I[152] = meshPart(assets, "sim:cc_chunk_2"); I[152].Name = "ShellBit9"
  I[152]:SetAttribute("SimPath", "ShellBit9")
  soft(I[152], "CFrame", CFrame.new(-0.485, 1.421, 0.0099, 0.9156, 0, -0.4022, 0.0417, 0.9946, 0.0949, 0.4, -0.1037, 0.9106))
  soft(I[152], "Size", Vector3.new(0.5095, 0.6865, 0.4711))
  soft(I[152], "Color", Color3.new(1, 1, 1))
  soft(I[152], "Material", Enum.Material.SmoothPlastic)
  soft(I[152], "Transparency", 1)
  pcall(function() I[152].DoubleSided = true end)
  I[152].Anchored = true; I[152].CanCollide = false; I[152].CanQuery = false; I[152].CanTouch = false; I[152].CastShadow = false
  I[152].Parent = folder
  I[153] = Instance.new("SurfaceAppearance"); I[153].Name = "Look"
  I[153]:SetAttribute("SimPath", "ShellBit9.Look")
  soft(I[153], "Color", Color3.new(1.0986, 0.9081, 0.9612))
  I[153].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[153], tex(assets, "sim:cc_ice__em"))
  soft(I[153], "EmissiveStrength", 1.1)
  soft(I[153], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[153].Parent = I[152]
  I[154] = meshPart(assets, "sim:cc_chunk_0"); I[154].Name = "ShellBit10"
  I[154]:SetAttribute("SimPath", "ShellBit10")
  soft(I[154], "CFrame", CFrame.new(-0.5574, 1.2852, -0.4666, 0.0574, 0, 0.9984, -0.9848, -0.1641, 0.0566, 0.1638, -0.9864, -0.0094))
  soft(I[154], "Size", Vector3.new(0.3469, 0.5581, 0.3144))
  soft(I[154], "Color", Color3.new(1, 1, 1))
  soft(I[154], "Material", Enum.Material.SmoothPlastic)
  soft(I[154], "Transparency", 1)
  pcall(function() I[154].DoubleSided = true end)
  I[154].Anchored = true; I[154].CanCollide = false; I[154].CanQuery = false; I[154].CanTouch = false; I[154].CastShadow = false
  I[154].Parent = folder
  I[155] = Instance.new("SurfaceAppearance"); I[155].Name = "Look"
  I[155]:SetAttribute("SimPath", "ShellBit10.Look")
  soft(I[155], "Color", Color3.new(0.8749, 0.8954, 0.9079))
  I[155].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[155], tex(assets, "sim:cc_ice__em"))
  soft(I[155], "EmissiveStrength", 1.1)
  soft(I[155], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[155].Parent = I[154]
  I[156] = meshPart(assets, "sim:cc_chunk_1"); I[156].Name = "ShellBit11"
  I[156]:SetAttribute("SimPath", "ShellBit11")
  soft(I[156], "CFrame", CFrame.new(-0.0795, 1.3469, 0.0973, -0.8702, 0, 0.4926, 0.1559, 0.9486, 0.2753, -0.4673, 0.3164, -0.8255))
  soft(I[156], "Size", Vector3.new(0.7364, 1.1446, 0.5665))
  soft(I[156], "Color", Color3.new(1, 1, 1))
  soft(I[156], "Material", Enum.Material.SmoothPlastic)
  soft(I[156], "Transparency", 1)
  pcall(function() I[156].DoubleSided = true end)
  I[156].Anchored = true; I[156].CanCollide = false; I[156].CanQuery = false; I[156].CanTouch = false; I[156].CastShadow = false
  I[156].Parent = folder
  I[157] = Instance.new("SurfaceAppearance"); I[157].Name = "Look"
  I[157]:SetAttribute("SimPath", "ShellBit11.Look")
  soft(I[157], "Color", Color3.new(0.9813, 0.8953, 0.8734))
  I[157].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[157], tex(assets, "sim:cc_ice__em"))
  soft(I[157], "EmissiveStrength", 1.1)
  soft(I[157], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[157].Parent = I[156]
  I[158] = meshPart(assets, "sim:cc_chunk_2"); I[158].Name = "ShellBit12"
  I[158]:SetAttribute("SimPath", "ShellBit12")
  soft(I[158], "CFrame", CFrame.new(0.2224, 1.1007, -0.2329, -0.4675, 0, -0.884, 0.7445, 0.5391, -0.3938, 0.4765, -0.8423, -0.252))
  soft(I[158], "Size", Vector3.new(0.4242, 0.5716, 0.3922))
  soft(I[158], "Color", Color3.new(1, 1, 1))
  soft(I[158], "Material", Enum.Material.SmoothPlastic)
  soft(I[158], "Transparency", 1)
  pcall(function() I[158].DoubleSided = true end)
  I[158].Anchored = true; I[158].CanCollide = false; I[158].CanQuery = false; I[158].CanTouch = false; I[158].CastShadow = false
  I[158].Parent = folder
  I[159] = Instance.new("SurfaceAppearance"); I[159].Name = "Look"
  I[159]:SetAttribute("SimPath", "ShellBit12.Look")
  soft(I[159], "Color", Color3.new(0.8539, 0.9629, 0.9527))
  I[159].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[159], tex(assets, "sim:cc_ice__em"))
  soft(I[159], "EmissiveStrength", 1.1)
  soft(I[159], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[159].Parent = I[158]
  I[160] = meshPart(assets, "sim:cc_chunk_0"); I[160].Name = "ShellBit13"
  I[160]:SetAttribute("SimPath", "ShellBit13")
  soft(I[160], "CFrame", CFrame.new(-0.3692, 1.3829, -0.1299, 0.0225, 0, -0.9997, -0.229, -0.9734, -0.0052, -0.9732, 0.229, -0.0219))
  soft(I[160], "Size", Vector3.new(0.7227, 1.1629, 0.6551))
  soft(I[160], "Color", Color3.new(1, 1, 1))
  soft(I[160], "Material", Enum.Material.SmoothPlastic)
  soft(I[160], "Transparency", 1)
  pcall(function() I[160].DoubleSided = true end)
  I[160].Anchored = true; I[160].CanCollide = false; I[160].CanQuery = false; I[160].CanTouch = false; I[160].CastShadow = false
  I[160].Parent = folder
  I[161] = Instance.new("SurfaceAppearance"); I[161].Name = "Look"
  I[161]:SetAttribute("SimPath", "ShellBit13.Look")
  soft(I[161], "Color", Color3.new(0.9488, 0.8804, 0.8804))
  I[161].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[161], tex(assets, "sim:cc_ice__em"))
  soft(I[161], "EmissiveStrength", 1.1)
  soft(I[161], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[161].Parent = I[160]
  I[162] = Instance.new("Part"); I[162].Name = "Flakes"
  I[162]:SetAttribute("SimPath", "Flakes")
  soft(I[162], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[162], "Size", Vector3.new(1.32, 1.32, 1.32))
  soft(I[162], "Transparency", 1)
  soft(I[162], "Shape", Enum.PartType.Ball)
  I[162].Anchored = true; I[162].CanCollide = false; I[162].CanQuery = false; I[162].CanTouch = false; I[162].CastShadow = false
  I[162].Parent = folder
  I[163] = Instance.new("ParticleEmitter"); I[163].Name = "Flake"
  I[163]:SetAttribute("SimPath", "Flakes.Flake")
  soft(I[163], "Acceleration", Vector3.new(0, -4, 0))
  soft(I[163], "Brightness", 6)
  soft(I[163], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[163], "Drag", 4.5)
  soft(I[163], "Enabled", true)
  soft(I[163], "Lifetime", NumberRange.new(0.9, 1.6))
  soft(I[163], "LightEmission", 0.4)
  soft(I[163], "LightInfluence", 0)
  soft(I[163], "Rate", 0)
  soft(I[163], "RotSpeed", NumberRange.new(-160, 160))
  soft(I[163], "Rotation", NumberRange.new(0, 360))
  soft(I[163], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[163], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.12, 1.1, 0.44), NumberSequenceKeypoint.new(0.75, 0.825, 0.33), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[163], "Speed", NumberRange.new(11, 26.4))
  I[163].Texture = tex(assets, "sim:cc_flake")
  soft(I[163], "ZOffset", 2)
  I[163].Rate = 0
  I[163].Parent = I[162]
  I[164] = meshPart(assets, "sim:plane"); I[164].Name = "Sign0"
  I[164]:SetAttribute("SimPath", "Sign0")
  soft(I[164], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[164], "Size", Vector3.new(0.88, 0.05, 0.88))
  soft(I[164], "Color", Color3.new(1, 1, 1))
  soft(I[164], "Material", Enum.Material.SmoothPlastic)
  soft(I[164], "Transparency", 1)
  pcall(function() I[164].DoubleSided = true end)
  I[164].Anchored = true; I[164].CanCollide = false; I[164].CanQuery = false; I[164].CanTouch = false; I[164].CastShadow = false
  I[164].Parent = folder
  I[165] = Instance.new("SurfaceAppearance"); I[165].Name = "Look"
  I[165]:SetAttribute("SimPath", "Sign0.Look")
  soft(I[165], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[165], "Color", Color3.new(0.16, 0.68, 1))
  I[165].ColorMap = tex(assets, "sim:cc_sign")
  emissiveMask(I[165], tex(assets, "sim:cc_sign__em"))
  soft(I[165], "EmissiveStrength", 2)
  soft(I[165], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[165].Parent = I[164]
  I[166] = meshPart(assets, "sim:plane"); I[166].Name = "Sign1"
  I[166]:SetAttribute("SimPath", "Sign1")
  soft(I[166], "CFrame", CFrame.new(0, 0.33, 0, 0.866, 0, 0.5, 0, 1, 0, -0.5, 0, 0.866))
  soft(I[166], "Size", Vector3.new(0.528, 0.05, 0.528))
  soft(I[166], "Color", Color3.new(1, 1, 1))
  soft(I[166], "Material", Enum.Material.SmoothPlastic)
  soft(I[166], "Transparency", 1)
  pcall(function() I[166].DoubleSided = true end)
  I[166].Anchored = true; I[166].CanCollide = false; I[166].CanQuery = false; I[166].CanTouch = false; I[166].CastShadow = false
  I[166].Parent = folder
  I[167] = Instance.new("SurfaceAppearance"); I[167].Name = "Look"
  I[167]:SetAttribute("SimPath", "Sign1.Look")
  soft(I[167], "AlphaMode", Enum.AlphaMode.Transparency)
  I[167].ColorMap = tex(assets, "sim:cc_sign")
  emissiveMask(I[167], tex(assets, "sim:cc_sign__em"))
  soft(I[167], "EmissiveStrength", 2.4)
  I[167].Parent = I[166]
  I[168] = meshPart(assets, "sim:plane"); I[168].Name = "Sign2"
  I[168]:SetAttribute("SimPath", "Sign2")
  soft(I[168], "CFrame", CFrame.new(0, 0.36, 0, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5))
  soft(I[168], "Size", Vector3.new(1.056, 0.05, 1.056))
  soft(I[168], "Color", Color3.new(1, 1, 1))
  soft(I[168], "Material", Enum.Material.SmoothPlastic)
  soft(I[168], "Transparency", 1)
  pcall(function() I[168].DoubleSided = true end)
  I[168].Anchored = true; I[168].CanCollide = false; I[168].CanQuery = false; I[168].CanTouch = false; I[168].CastShadow = false
  I[168].Parent = folder
  I[169] = Instance.new("SurfaceAppearance"); I[169].Name = "Look"
  I[169]:SetAttribute("SimPath", "Sign2.Look")
  soft(I[169], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[169], "Color", Color3.new(0.05, 0.3, 1))
  I[169].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[169], tex(assets, "sim:glow_falloff__em"))
  soft(I[169], "EmissiveStrength", 1.6)
  soft(I[169], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[169].Parent = I[168]
  I[170] = Instance.new("Part"); I[170].Name = "Twist0"
  I[170]:SetAttribute("SimPath", "Twist0")
  soft(I[170], "CFrame", CFrame.new(2.255, 0.3, 0.821, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[170], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[170], "Transparency", 1)
  I[170].Anchored = true; I[170].CanCollide = false; I[170].CanQuery = false; I[170].CanTouch = false; I[170].CastShadow = false
  I[170].Parent = folder
  I[171] = Instance.new("Attachment"); I[171].Name = "T0"
  I[171]:SetAttribute("SimPath", "Twist0.T0")
  soft(I[171], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[171].Parent = I[170]
  I[172] = Instance.new("Attachment"); I[172].Name = "T1"
  I[172]:SetAttribute("SimPath", "Twist0.T1")
  soft(I[172], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[172].Parent = I[170]
  I[173] = Instance.new("Trail"); I[173].Name = "Trail"
  I[173]:SetAttribute("SimPath", "Twist0.Trail")
  soft(I[173], "Brightness", 4)
  soft(I[173], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[173], "Enabled", true)
  soft(I[173], "FaceCamera", true)
  soft(I[173], "Lifetime", 0.35)
  soft(I[173], "LightEmission", 0.3)
  soft(I[173], "LightInfluence", 0)
  soft(I[173], "MinLength", 0.05)
  I[173].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[173], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[173], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[173].Parent = I[170]
  I[174] = Instance.new("Part"); I[174].Name = "Twist1"
  I[174]:SetAttribute("SimPath", "Twist1")
  soft(I[174], "CFrame", CFrame.new(-0.821, 0.3, 2.255, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[174], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[174], "Transparency", 1)
  I[174].Anchored = true; I[174].CanCollide = false; I[174].CanQuery = false; I[174].CanTouch = false; I[174].CastShadow = false
  I[174].Parent = folder
  I[175] = Instance.new("Attachment"); I[175].Name = "T0"
  I[175]:SetAttribute("SimPath", "Twist1.T0")
  soft(I[175], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[175].Parent = I[174]
  I[176] = Instance.new("Attachment"); I[176].Name = "T1"
  I[176]:SetAttribute("SimPath", "Twist1.T1")
  soft(I[176], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[176].Parent = I[174]
  I[177] = Instance.new("Trail"); I[177].Name = "Trail"
  I[177]:SetAttribute("SimPath", "Twist1.Trail")
  soft(I[177], "Brightness", 4)
  soft(I[177], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[177], "Enabled", true)
  soft(I[177], "FaceCamera", true)
  soft(I[177], "Lifetime", 0.35)
  soft(I[177], "LightEmission", 0.3)
  soft(I[177], "LightInfluence", 0)
  soft(I[177], "MinLength", 0.05)
  I[177].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[177], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[177], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[177].Parent = I[174]
  I[178] = Instance.new("Part"); I[178].Name = "Twist2"
  I[178]:SetAttribute("SimPath", "Twist2")
  soft(I[178], "CFrame", CFrame.new(-2.255, 0.3, -0.821, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[178], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[178], "Transparency", 1)
  I[178].Anchored = true; I[178].CanCollide = false; I[178].CanQuery = false; I[178].CanTouch = false; I[178].CastShadow = false
  I[178].Parent = folder
  I[179] = Instance.new("Attachment"); I[179].Name = "T0"
  I[179]:SetAttribute("SimPath", "Twist2.T0")
  soft(I[179], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[179].Parent = I[178]
  I[180] = Instance.new("Attachment"); I[180].Name = "T1"
  I[180]:SetAttribute("SimPath", "Twist2.T1")
  soft(I[180], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[180].Parent = I[178]
  I[181] = Instance.new("Trail"); I[181].Name = "Trail"
  I[181]:SetAttribute("SimPath", "Twist2.Trail")
  soft(I[181], "Brightness", 4)
  soft(I[181], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[181], "Enabled", true)
  soft(I[181], "FaceCamera", true)
  soft(I[181], "Lifetime", 0.35)
  soft(I[181], "LightEmission", 0.3)
  soft(I[181], "LightInfluence", 0)
  soft(I[181], "MinLength", 0.05)
  I[181].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[181], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[181], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[181].Parent = I[178]
  I[182] = Instance.new("Part"); I[182].Name = "Twist3"
  I[182]:SetAttribute("SimPath", "Twist3")
  soft(I[182], "CFrame", CFrame.new(0.821, 0.3, -2.255, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[182], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[182], "Transparency", 1)
  I[182].Anchored = true; I[182].CanCollide = false; I[182].CanQuery = false; I[182].CanTouch = false; I[182].CastShadow = false
  I[182].Parent = folder
  I[183] = Instance.new("Attachment"); I[183].Name = "T0"
  I[183]:SetAttribute("SimPath", "Twist3.T0")
  soft(I[183], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[183].Parent = I[182]
  I[184] = Instance.new("Attachment"); I[184].Name = "T1"
  I[184]:SetAttribute("SimPath", "Twist3.T1")
  soft(I[184], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[184].Parent = I[182]
  I[185] = Instance.new("Trail"); I[185].Name = "Trail"
  I[185]:SetAttribute("SimPath", "Twist3.Trail")
  soft(I[185], "Brightness", 4)
  soft(I[185], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[185], "Enabled", true)
  soft(I[185], "FaceCamera", true)
  soft(I[185], "Lifetime", 0.35)
  soft(I[185], "LightEmission", 0.3)
  soft(I[185], "LightInfluence", 0)
  soft(I[185], "MinLength", 0.05)
  I[185].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[185], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[185], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[185].Parent = I[182]
  I[186] = Instance.new("Part"); I[186].Name = "Snow"
  I[186]:SetAttribute("SimPath", "Snow")
  soft(I[186], "CFrame", CFrame.new(0, 6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[186], "Size", Vector3.new(8, 0.4, 8))
  soft(I[186], "Transparency", 1)
  I[186].Anchored = true; I[186].CanCollide = false; I[186].CanQuery = false; I[186].CanTouch = false; I[186].CastShadow = false
  I[186].Parent = folder
  I[187] = Instance.new("ParticleEmitter"); I[187].Name = "Snow"
  I[187]:SetAttribute("SimPath", "Snow.Snow")
  soft(I[187], "Acceleration", Vector3.new(1.5, -1, 0))
  soft(I[187], "Brightness", 6)
  soft(I[187], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[187], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[187], "Enabled", true)
  soft(I[187], "Lifetime", NumberRange.new(1, 1.7))
  soft(I[187], "LightEmission", 0.6)
  soft(I[187], "LightInfluence", 0)
  soft(I[187], "Rate", 0)
  soft(I[187], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.15, 0.18, 0.07), NumberSequenceKeypoint.new(0.8, 0.14, 0.05), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[187], "Speed", NumberRange.new(3, 7))
  soft(I[187], "SpreadAngle", Vector2.new(25, 25))
  I[187].Texture = tex(assets, "sim:glow_soft")
  I[187].Rate = 0
  I[187].Parent = I[186]
  I[188] = Instance.new("ParticleEmitter"); I[188].Name = "Flakes"
  I[188]:SetAttribute("SimPath", "Snow.Flakes")
  soft(I[188], "Brightness", 6)
  soft(I[188], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[188], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[188], "Enabled", true)
  soft(I[188], "Lifetime", NumberRange.new(1, 1.6))
  soft(I[188], "LightEmission", 0.6)
  soft(I[188], "LightInfluence", 0)
  soft(I[188], "Rate", 0)
  soft(I[188], "RotSpeed", NumberRange.new(-90, 90))
  soft(I[188], "Rotation", NumberRange.new(0, 360))
  soft(I[188], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.375, 0.15), NumberSequenceKeypoint.new(0.8, 0.3, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[188], "Speed", NumberRange.new(3, 6))
  soft(I[188], "SpreadAngle", Vector2.new(30, 30))
  I[188].Texture = tex(assets, "sim:cc_flake")
  I[188].Rate = 0
  I[188].Parent = I[186]
  I[189] = Instance.new("Part"); I[189].Name = "After"
  I[189]:SetAttribute("SimPath", "After")
  soft(I[189], "CFrame", CFrame.new(0, 2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[189], "Size", Vector3.new(6, 4, 6))
  soft(I[189], "Transparency", 1)
  soft(I[189], "Shape", Enum.PartType.Ball)
  I[189].Anchored = true; I[189].CanCollide = false; I[189].CanQuery = false; I[189].CanTouch = false; I[189].CastShadow = false
  I[189].Parent = folder
  I[190] = Instance.new("ParticleEmitter"); I[190].Name = "Star"
  I[190]:SetAttribute("SimPath", "After.Star")
  soft(I[190], "Brightness", 4)
  soft(I[190], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[190], "Enabled", true)
  soft(I[190], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[190], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[190], "FlipbookStartRandom", true)
  soft(I[190], "Lifetime", NumberRange.new(0.3, 0.5))
  soft(I[190], "LightEmission", 0.9)
  soft(I[190], "LightInfluence", 0)
  soft(I[190], "Rate", 0)
  soft(I[190], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[190], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[190], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 0.85, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[190], "Speed", NumberRange.new(0.1, 0.1))
  I[190].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[190], "ZOffset", 3)
  I[190].Rate = 0
  I[190].Parent = I[189]
  I[191] = Instance.new("Part"); I[191].Name = "Lamp"
  I[191]:SetAttribute("SimPath", "Lamp")
  soft(I[191], "CFrame", CFrame.new(0, 2.5, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[191], "Size", Vector3.new(1, 1, 1))
  soft(I[191], "Transparency", 1)
  I[191].Anchored = true; I[191].CanCollide = false; I[191].CanQuery = false; I[191].CanTouch = false; I[191].CastShadow = false
  I[191].Parent = folder
  I[192] = Instance.new("PointLight"); I[192].Name = "L"
  I[192]:SetAttribute("SimPath", "Lamp.L")
  soft(I[192], "Brightness", 0)
  soft(I[192], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[192], "Enabled", true)
  soft(I[192], "Range", 26)
  I[192].Parent = I[191]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb00.T0" then I[10].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb00.T1" then I[10].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb01.T0" then I[14].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb01.T1" then I[14].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb02.T0" then I[18].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb02.T1" then I[18].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb10.T0" then I[35].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb10.T1" then I[35].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb11.T0" then I[39].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb11.T1" then I[39].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb12.T0" then I[43].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb12.T1" then I[43].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb20.T0" then I[60].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb20.T1" then I[60].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb21.T0" then I[64].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb21.T1" then I[64].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb22.T0" then I[68].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb22.T1" then I[68].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T0" then I[173].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T1" then I[173].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T0" then I[177].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T1" then I[177].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T0" then I[181].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T1" then I[181].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T0" then I[185].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T1" then I[185].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(6.2, 4.6, -11.2), Vector3.new(0, 2.4, 0)); cam.FieldOfView = 50 end
  task.delay(0.1000, function() local x = find(h, "Floor0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.1000, function() local x = find(h, "Floor0"); TweenService:Create(x, TweenInfo.new(1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8, 0.05, 8)}):Play() end)
  task.delay(0.1000, function() local x = find(h, "Floor1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.1000, function() local x = find(h, "Floor1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.92, 0.05, 5.92)}):Play() end)
  task.delay(0.1000, function() local x = find(h, "Floor2"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.1000, function() local x = find(h, "Floor2"); TweenService:Create(x, TweenInfo.new(1.1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(9.2, 0.05, 9.2)}):Play() end)
  task.delay(0.1500, function() local x = find(h, "Climb00"); local P = {Vector3.new(1.879, 0.2, 0.684), Vector3.new(1.668, 0.247, 1.042), Vector3.new(1.391, 0.293, 1.343), Vector3.new(1.062, 0.34, 1.575), Vector3.new(0.699, 0.387, 1.731), Vector3.new(0.318, 0.433, 1.805), Vector3.new(-0.063, 0.48, 1.799), Vector3.new(-0.427, 0.527, 1.714), Vector3.new(-0.76, 0.573, 1.558), Vector3.new(-1.047, 0.62, 1.34), Vector3.new(-1.277, 0.667, 1.071), Vector3.new(-1.442, 0.713, 0.767), Vector3.new(-1.538, 0.76, 0.441), Vector3.new(-1.563, 0.807, 0.109), Vector3.new(-1.518, 0.853, -0.213), Vector3.new(-1.41, 0.9, -0.513), Vector3.new(-1.244, 0.947, -0.777), Vector3.new(-1.031, 0.993, -0.996), Vector3.new(-0.783, 1.04, -1.161), Vector3.new(-0.512, 1.087, -1.267), Vector3.new(-0.232, 1.133, -1.313), Vector3.new(0.045, 1.18, -1.299), Vector3.new(0.306, 1.227, -1.229), Vector3.new(0.541, 1.273, -1.109), Vector3.new(0.739, 1.32, -0.946), Vector3.new(0.894, 1.367, -0.75), Vector3.new(1.001, 1.413, -0.532), Vector3.new(1.057, 1.46, -0.303), Vector3.new(1.064, 1.507, -0.074), Vector3.new(1.023, 1.553, 0.144), Vector3.new(0.94, 1.6, 0.342)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.65, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1500, function() local x = find(h, "Climb00.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1500, function() local x = find(h, "Climb02"); local P = {Vector3.new(-0.347, 0.2, -1.97), Vector3.new(0.069, 0.247, -1.965), Vector3.new(0.468, 0.293, -1.876), Vector3.new(0.833, 0.34, -1.708), Vector3.new(1.149, 0.387, -1.471), Vector3.new(1.404, 0.433, -1.178), Vector3.new(1.589, 0.48, -0.845), Vector3.new(1.698, 0.527, -0.487), Vector3.new(1.729, 0.573, -0.121), Vector3.new(1.683, 0.62, 0.237), Vector3.new(1.566, 0.667, 0.57), Vector3.new(1.385, 0.713, 0.866), Vector3.new(1.151, 0.76, 1.111), Vector3.new(0.876, 0.807, 1.299), Vector3.new(0.574, 0.853, 1.422), Vector3.new(0.26, 0.9, 1.477), Vector3.new(-0.051, 0.947, 1.466), Vector3.new(-0.347, 0.993, 1.391), Vector3.new(-0.614, 1.04, 1.258), Vector3.new(-0.841, 1.087, 1.077), Vector3.new(-1.021, 1.133, 0.857), Vector3.new(-1.148, 1.18, 0.61), Vector3.new(-1.218, 1.227, 0.349), Vector3.new(-1.23, 1.273, 0.086), Vector3.new(-1.188, 1.32, -0.167), Vector3.new(-1.096, 1.367, -0.399), Vector3.new(-0.961, 1.413, -0.601), Vector3.new(-0.791, 1.46, -0.764), Vector3.new(-0.596, 1.507, -0.884), Vector3.new(-0.387, 1.553, -0.958), Vector3.new(-0.174, 1.6, -0.985)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.65, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1500, function() local x = find(h, "Climb02.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1500, function() local x = find(h, "Sprout00"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1500, function() local x = find(h, "Sprout00"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0266, 0.3666, -1.5212, -0.9516, 0, 0.3074, -0.125, 0.9135, -0.387, -0.2808, -0.4067, -0.8693) or CFrame.new(0.0266, 0.3666, -1.5212, -0.9516, 0, 0.3074, -0.125, 0.9135, -0.387, -0.2808, -0.4067, -0.8693)}):Play() end)
  task.delay(0.1900, function() local x = find(h, "Sprout01"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1900, function() local x = find(h, "Sprout01"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.493, 0.4299, -0.4019, -0.1196, -0.3868, 0.9144, -0.1848, 0.9135, 0.3623, -0.9755, -0.1257, -0.1808) or CFrame.new(-1.493, 0.4299, -0.4019, -0.1196, -0.3868, 0.9144, -0.1848, 0.9135, 0.3623, -0.9755, -0.1257, -0.1808)}):Play() end)
  task.delay(0.2000, function() local x = find(h, "Climb01"); local P = {Vector3.new(-1.532, 0.2, 1.286), Vector3.new(-1.736, 0.247, 0.923), Vector3.new(-1.858, 0.293, 0.533), Vector3.new(-1.895, 0.34, 0.133), Vector3.new(-1.849, 0.387, -0.26), Vector3.new(-1.723, 0.433, -0.627), Vector3.new(-1.526, 0.48, -0.954), Vector3.new(-1.271, 0.527, -1.227), Vector3.new(-0.969, 0.573, -1.437), Vector3.new(-0.637, 0.62, -1.576), Vector3.new(-0.289, 0.667, -1.641), Vector3.new(0.057, 0.713, -1.632), Vector3.new(0.387, 0.76, -1.552), Vector3.new(0.687, 0.807, -1.408), Vector3.new(0.944, 0.853, -1.208), Vector3.new(1.149, 0.9, -0.964), Vector3.new(1.295, 0.947, -0.689), Vector3.new(1.378, 0.993, -0.395), Vector3.new(1.397, 1.04, -0.098), Vector3.new(1.353, 1.087, 0.19), Vector3.new(1.253, 1.133, 0.456), Vector3.new(1.102, 1.18, 0.689), Vector3.new(0.911, 1.227, 0.88), Vector3.new(0.69, 1.273, 1.022), Vector3.new(0.45, 1.32, 1.113), Vector3.new(0.203, 1.367, 1.149), Vector3.new(-0.04, 1.413, 1.133), Vector3.new(-0.266, 1.46, 1.067), Vector3.new(-0.468, 1.507, 0.959), Vector3.new(-0.636, 1.553, 0.814), Vector3.new(-0.766, 1.6, 0.643)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.65, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.2000, function() local x = find(h, "Climb01.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.2300, function() local x = find(h, "Sprout02"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.2300, function() local x = find(h, "Sprout02"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.8963, 0.4952, 1.2855, -0.4654, -0.2391, 0.8522, 0.1896, 0.9135, 0.3598, -0.8646, 0.3291, -0.3798) or CFrame.new(-0.8963, 0.4952, 1.2855, -0.4654, -0.2391, 0.8522, 0.1896, 0.9135, 0.3598, -0.8646, 0.3291, -0.3798)}):Play() end)
  task.delay(0.2500, function() local x = find(h, "Knock0.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.2500, function() local x = find(h, "Knock0.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.2500, function() if h.screen == false then return end; camfx("shake", {amp = 0.06, freq = 28, time = 0.15}) end)
  task.delay(0.2700, function() local x = find(h, "Sprout03"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.2700, function() local x = find(h, "Sprout03"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.9431, 0.3918, 1.154, -0.7349, 0.2391, -0.6347, -0.0513, 0.9135, 0.4035, 0.6763, 0.3291, -0.6591) or CFrame.new(0.9431, 0.3918, 1.154, -0.7349, 0.2391, -0.6347, -0.0513, 0.9135, 0.4035, 0.6763, 0.3291, -0.6591)}):Play() end)
  task.delay(0.3100, function() local x = find(h, "Sprout04"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.3100, function() local x = find(h, "Sprout04"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.484, 0.4212, -0.4953, -0.8979, 0.3868, -0.2101, 0.4042, 0.9135, -0.0454, 0.1744, -0.1257, -0.9766) or CFrame.new(1.484, 0.4212, -0.4953, -0.8979, 0.3868, -0.2101, 0.4042, 0.9135, -0.0454, 0.1744, -0.1257, -0.9766)}):Play() end)
  task.delay(0.7500, function() local x = find(h, "Climb10"); local P = {Vector3.new(1.879, 0.2, 0.684), Vector3.new(1.676, 0.277, 1.047), Vector3.new(1.405, 0.353, 1.357), Vector3.new(1.079, 0.43, 1.6), Vector3.new(0.714, 0.507, 1.768), Vector3.new(0.327, 0.583, 1.855), Vector3.new(-0.065, 0.66, 1.859), Vector3.new(-0.444, 0.737, 1.782), Vector3.new(-0.795, 0.813, 1.63), Vector3.new(-1.102, 0.89, 1.411), Vector3.new(-1.353, 0.967, 1.136), Vector3.new(-1.539, 1.043, 0.818), Vector3.new(-1.653, 1.12, 0.474), Vector3.new(-1.693, 1.197, 0.118), Vector3.new(-1.657, 1.273, -0.233), Vector3.new(-1.55, 1.35, -0.564), Vector3.new(-1.379, 1.427, -0.862), Vector3.new(-1.153, 1.503, -1.114), Vector3.new(-0.884, 1.58, -1.31), Vector3.new(-0.583, 1.657, -1.443), Vector3.new(-0.266, 1.733, -1.51), Vector3.new(0.053, 1.81, -1.509), Vector3.new(0.36, 1.887, -1.443), Vector3.new(0.641, 1.963, -1.315), Vector3.new(0.887, 2.04, -1.135), Vector3.new(1.085, 2.117, -0.911), Vector3.new(1.23, 2.193, -0.654), Vector3.new(1.317, 2.27, -0.378), Vector3.new(1.343, 2.347, -0.094), Vector3.new(1.31, 2.423, 0.184), Vector3.new(1.222, 2.5, 0.445)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.53, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7500, function() local x = find(h, "Climb10.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7500, function() local x = find(h, "Climb12"); local P = {Vector3.new(-0.347, 0.2, -1.97), Vector3.new(0.069, 0.277, -1.975), Vector3.new(0.473, 0.353, -1.895), Vector3.new(0.846, 0.43, -1.735), Vector3.new(1.174, 0.507, -1.502), Vector3.new(1.443, 0.583, -1.211), Vector3.new(1.642, 0.66, -0.873), Vector3.new(1.766, 0.737, -0.506), Vector3.new(1.809, 0.813, -0.126), Vector3.new(1.773, 0.89, 0.249), Vector3.new(1.66, 0.967, 0.604), Vector3.new(1.478, 1.043, 0.924), Vector3.new(1.237, 1.12, 1.195), Vector3.new(0.949, 1.197, 1.407), Vector3.new(0.627, 1.273, 1.551), Vector3.new(0.287, 1.35, 1.625), Vector3.new(-0.057, 1.427, 1.626), Vector3.new(-0.388, 1.503, 1.556), Vector3.new(-0.693, 1.58, 1.42), Vector3.new(-0.958, 1.657, 1.227), Vector3.new(-1.175, 1.733, 0.986), Vector3.new(-1.333, 1.81, 0.709), Vector3.new(-1.429, 1.887, 0.41), Vector3.new(-1.46, 1.963, 0.102), Vector3.new(-1.426, 2.04, -0.2), Vector3.new(-1.331, 2.117, -0.485), Vector3.new(-1.182, 2.193, -0.738), Vector3.new(-0.985, 2.27, -0.952), Vector3.new(-0.753, 2.347, -1.116), Vector3.new(-0.496, 2.423, -1.227), Vector3.new(-0.226, 2.5, -1.28)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.53, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7500, function() local x = find(h, "Climb12.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7500, function() local x = find(h, "Sprout10"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7500, function() local x = find(h, "Sprout10"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.9068, 0.5167, -1.8052, 0.7535, -0.2034, 0.6253, -0.1595, 0.866, 0.4739, -0.6379, -0.4568, 0.6201) or CFrame.new(-0.9068, 0.5167, -1.8052, 0.7535, -0.2034, 0.6253, -0.1595, 0.866, 0.4739, -0.6379, -0.4568, 0.6201)}):Play() end)
  task.delay(0.7900, function() local x = find(h, "Sprout11"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7900, function() local x = find(h, "Sprout11"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.0428, 0.578, 0.1804, -0.0608, -0.4973, -0.8655, -0.0949, 0.866, -0.4909, 0.9936, 0.0523, -0.0998) or CFrame.new(-2.0428, 0.578, 0.1804, -0.0608, -0.4973, -0.8655, -0.0949, 0.866, -0.4909, 0.9936, 0.0523, -0.0998)}):Play() end)
  task.delay(0.8000, function() local x = find(h, "Climb00.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.8000, function() local x = find(h, "Climb02.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.8000, function() local x = find(h, "Climb11"); local P = {Vector3.new(-1.532, 0.2, 1.286), Vector3.new(-1.745, 0.277, 0.928), Vector3.new(-1.878, 0.353, 0.538), Vector3.new(-1.925, 0.43, 0.135), Vector3.new(-1.888, 0.507, -0.265), Vector3.new(-1.77, 0.583, -0.644), Vector3.new(-1.577, 0.66, -0.986), Vector3.new(-1.321, 0.737, -1.276), Vector3.new(-1.014, 0.813, -1.503), Vector3.new(-0.671, 0.89, -1.66), Vector3.new(-0.307, 0.967, -1.74), Vector3.new(0.061, 1.043, -1.742), Vector3.new(0.416, 1.12, -1.669), Vector3.new(0.744, 1.197, -1.525), Vector3.new(1.03, 1.273, -1.319), Vector3.new(1.264, 1.35, -1.061), Vector3.new(1.436, 1.427, -0.764), Vector3.new(1.541, 1.503, -0.442), Vector3.new(1.576, 1.58, -0.11), Vector3.new(1.542, 1.657, 0.217), Vector3.new(1.441, 1.733, 0.524), Vector3.new(1.281, 1.81, 0.8), Vector3.new(1.069, 1.887, 1.033), Vector3.new(0.818, 1.963, 1.213), Vector3.new(0.539, 2.04, 1.335), Vector3.new(0.246, 2.117, 1.395), Vector3.new(-0.049, 2.193, 1.392), Vector3.new(-0.331, 2.27, 1.329), Vector3.new(-0.59, 2.347, 1.21), Vector3.new(-0.815, 2.423, 1.043), Vector3.new(-0.996, 2.5, 0.836)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.53, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8000, function() local x = find(h, "Climb11.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.8300, function() local x = find(h, "Sprout12"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8300, function() local x = find(h, "Sprout12"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.3431, 0.6342, 2.0939, -0.6453, -0.104, 0.7569, 0.3155, 0.866, 0.3879, -0.6958, 0.4891, -0.526) or CFrame.new(-0.3431, 0.6342, 2.0939, -0.6453, -0.104, 0.7569, 0.3155, 0.866, 0.3879, -0.6958, 0.4891, -0.526)}):Play() end)
  task.delay(0.8500, function() local x = find(h, "Climb01.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.8500, function() local x = find(h, "Knock1.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8500, function() local x = find(h, "Knock1.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8500, function() if h.screen == false then return end; camfx("shake", {amp = 0.1, freq = 28, time = 0.15}) end)
  task.delay(0.8700, function() local x = find(h, "Sprout13"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8700, function() local x = find(h, "Sprout13"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.7409, 0.5319, 0.9695, -0.6319, 0.433, -0.6428, 0.0939, 0.866, 0.4911, 0.7694, 0.25, -0.5879) or CFrame.new(1.7409, 0.5319, 0.9695, -0.6319, 0.433, -0.6428, 0.0939, 0.866, 0.4911, 0.7694, 0.25, -0.5879)}):Play() end)
  task.delay(0.9000, function() local x = find(h, "Skin"); if not x then return end; x.Transparency = 0.35 end)
  task.delay(0.9000, function() local x = find(h, "Skin"); TweenService:Create(x, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(3, 3.5, 3)}):Play() end)
  task.delay(0.9000, function() local x = find(h, "Skin"); TweenService:Create(x, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 1.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 1.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.9000, function() local x = find(h, "Leak.Star"); if not x then return end; x.Rate = 16 end)
  task.delay(0.9000, function() local x = find(h, "Leak.Star"); if not x then return end; x.Enabled = true task.delay(0.849999999998363, function() local x = find(h, "Leak.Star"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9100, function() local x = find(h, "Sprout14"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9100, function() local x = find(h, "Sprout14"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.4923, 0.625, -1.2794, -0.2386, 0.3716, 0.8972, -0.2592, 0.866, -0.4276, -0.9359, -0.3346, -0.1103) or CFrame.new(1.4923, 0.625, -1.2794, -0.2386, 0.3716, 0.8972, -0.2592, 0.866, -0.4276, -0.9359, -0.3346, -0.1103)}):Play() end)
  task.delay(1.2000, function() local x = find(h, "Floor0"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.2000, function() local x = find(h, "Floor1"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.2000, function() local x = find(h, "Floor2"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.2000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 120 end)
  task.delay(1.2000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(0.5199999999983629, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2500, function() local x = find(h, "Climb20"); local P = {Vector3.new(1.879, 0.2, 0.684), Vector3.new(1.685, 0.307, 1.053), Vector3.new(1.419, 0.413, 1.371), Vector3.new(1.096, 0.52, 1.625), Vector3.new(0.729, 0.627, 1.805), Vector3.new(0.336, 0.733, 1.904), Vector3.new(-0.067, 0.84, 1.919), Vector3.new(-0.461, 0.947, 1.85), Vector3.new(-0.83, 1.053, 1.702), Vector3.new(-1.157, 1.16, 1.481), Vector3.new(-1.43, 1.267, 1.2), Vector3.new(-1.636, 1.373, 0.87), Vector3.new(-1.769, 1.48, 0.507), Vector3.new(-1.822, 1.587, 0.127), Vector3.new(-1.796, 1.693, -0.252), Vector3.new(-1.691, 1.8, -0.616), Vector3.new(-1.515, 1.907, -0.947), Vector3.new(-1.276, 2.013, -1.232), Vector3.new(-0.984, 2.12, -1.459), Vector3.new(-0.654, 2.227, -1.619), Vector3.new(-0.301, 2.333, -1.707), Vector3.new(0.06, 2.44, -1.719), Vector3.new(0.413, 2.547, -1.656), Vector3.new(0.742, 2.653, -1.522), Vector3.new(1.034, 2.76, -1.324), Vector3.new(1.277, 2.867, -1.071), Vector3.new(1.46, 2.973, -0.776), Vector3.new(1.576, 3.08, -0.452), Vector3.new(1.623, 3.187, -0.113), Vector3.new(1.598, 3.293, 0.225), Vector3.new(1.504, 3.4, 0.547)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.41000000000000003, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.2500, function() local x = find(h, "Climb20.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.2500, function() local x = find(h, "Climb22"); local P = {Vector3.new(-0.347, 0.2, -1.97), Vector3.new(0.069, 0.307, -1.985), Vector3.new(0.477, 0.413, -1.915), Vector3.new(0.859, 0.52, -1.762), Vector3.new(1.198, 0.627, -1.534), Vector3.new(1.481, 0.733, -1.243), Vector3.new(1.695, 0.84, -0.901), Vector3.new(1.833, 0.947, -0.526), Vector3.new(1.889, 1.053, -0.132), Vector3.new(1.862, 1.16, 0.262), Vector3.new(1.754, 1.267, 0.638), Vector3.new(1.572, 1.373, 0.982), Vector3.new(1.324, 1.48, 1.278), Vector3.new(1.021, 1.587, 1.514), Vector3.new(0.679, 1.693, 1.681), Vector3.new(0.313, 1.8, 1.773), Vector3.new(-0.062, 1.907, 1.786), Vector3.new(-0.429, 2.013, 1.721), Vector3.new(-0.772, 2.12, 1.582), Vector3.new(-1.075, 2.227, 1.376), Vector3.new(-1.328, 2.333, 1.114), Vector3.new(-1.519, 2.44, 0.807), Vector3.new(-1.641, 2.547, 0.47), Vector3.new(-1.689, 2.653, 0.118), Vector3.new(-1.664, 2.76, -0.234), Vector3.new(-1.566, 2.867, -0.57), Vector3.new(-1.402, 2.973, -0.876), Vector3.new(-1.18, 3.08, -1.139), Vector3.new(-0.91, 3.187, -1.349), Vector3.new(-0.604, 3.293, -1.496), Vector3.new(-0.278, 3.4, -1.576)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.41000000000000003, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.2500, function() local x = find(h, "Climb22.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.2500, function() local x = find(h, "Sprout20"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2500, function() local x = find(h, "Sprout20"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.9133, 0.6326, -1.6993, 0.4709, -0.4368, -0.7665, 0.5782, 0.809, -0.1059, 0.6663, -0.3933, 0.6335) or CFrame.new(-1.9133, 0.6326, -1.6993, 0.4709, -0.4368, -0.7665, 0.5782, 0.809, -0.1059, 0.6663, -0.3933, 0.6335)}):Play() end)
  task.delay(1.2800, function() local x = find(h, "Climb10.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.2800, function() local x = find(h, "Climb12.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.2900, function() local x = find(h, "Sprout21"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2900, function() local x = find(h, "Sprout21"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.34, 0.6757, 1.239, 0.7633, -0.509, -0.3977, 0.2665, 0.809, -0.5239, 0.5884, 0.2939, 0.7532) or CFrame.new(-2.34, 0.6757, 1.239, 0.7633, -0.509, -0.3977, 0.2665, 0.809, -0.5239, 0.5884, 0.2939, 0.7532)}):Play() end)
  task.delay(1.3000, function() local x = find(h, "Climb21"); local P = {Vector3.new(-1.532, 0.2, 1.286), Vector3.new(-1.754, 0.307, 0.933), Vector3.new(-1.897, 0.413, 0.544), Vector3.new(-1.955, 0.52, 0.137), Vector3.new(-1.928, 0.627, -0.271), Vector3.new(-1.817, 0.733, -0.661), Vector3.new(-1.628, 0.84, -1.017), Vector3.new(-1.372, 0.947, -1.324), Vector3.new(-1.059, 1.053, -1.57), Vector3.new(-0.704, 1.16, -1.743), Vector3.new(-0.324, 1.267, -1.838), Vector3.new(0.065, 1.373, -1.852), Vector3.new(0.445, 1.48, -1.785), Vector3.new(0.801, 1.587, -1.642), Vector3.new(1.116, 1.693, -1.429), Vector3.new(1.379, 1.8, -1.157), Vector3.new(1.578, 1.907, -0.839), Vector3.new(1.705, 2.013, -0.489), Vector3.new(1.756, 2.12, -0.123), Vector3.new(1.73, 2.227, 0.243), Vector3.new(1.629, 2.333, 0.593), Vector3.new(1.459, 2.44, 0.911), Vector3.new(1.228, 2.547, 1.186), Vector3.new(0.947, 2.653, 1.404), Vector3.new(0.629, 2.76, 1.558), Vector3.new(0.289, 2.867, 1.641), Vector3.new(-0.058, 2.973, 1.652), Vector3.new(-0.397, 3.08, 1.591), Vector3.new(-0.713, 3.187, 1.462), Vector3.new(-0.993, 3.293, 1.271), Vector3.new(-1.226, 3.4, 1.028)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.41000000000000003, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Climb21.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.3300, function() local x = find(h, "Climb11.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.3300, function() local x = find(h, "Sprout22"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3300, function() local x = find(h, "Sprout22"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.5065, 0.7768, 2.5368, 0.5177, 0.1222, -0.8468, -0.5462, 0.809, -0.2172, 0.6585, 0.5749, 0.4856) or CFrame.new(0.5065, 0.7768, 2.5368, 0.5177, 0.1222, -0.8468, -0.5462, 0.809, -0.2172, 0.6585, 0.5749, 0.4856)}):Play() end)
  task.delay(1.3500, function() local x = find(h, "Knock2.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3500, function() local x = find(h, "Knock2.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3500, function() if h.screen == false then return end; camfx("shake", {amp = 0.14, freq = 28, time = 0.15}) end)
  task.delay(1.3700, function() local x = find(h, "Sprout23"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3700, function() local x = find(h, "Sprout23"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.5613, 0.6254, 0.1678, -0.0631, 0.5846, -0.8089, -0.0302, 0.809, 0.587, 0.9976, 0.0614, -0.0334) or CFrame.new(2.5613, 0.6254, 0.1678, -0.0631, 0.5846, -0.8089, -0.0302, 0.809, 0.587, 0.9976, 0.0614, -0.0334)}):Play() end)
  task.delay(1.4100, function() local x = find(h, "Sprout24"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.4100, function() local x = find(h, "Sprout24"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.018, 0.735, -2.3194, 0.9221, 0.2391, 0.3042, -0.3624, 0.809, 0.4628, -0.1354, -0.537, 0.8327) or CFrame.new(1.018, 0.735, -2.3194, 0.9221, 0.2391, 0.3042, -0.3624, 0.809, 0.4628, -0.1354, -0.537, 0.8327)}):Play() end)
  task.delay(1.6600, function() local x = find(h, "Climb20.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.6600, function() local x = find(h, "Climb22.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.6600, function() local x = find(h, "Shell.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7100, function() local x = find(h, "Climb21.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.8000, function() local x = find(h, "Sprout00"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Sprout01"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Sprout02"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Sprout03"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Sprout04"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Sprout10"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Sprout11"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Sprout12"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Sprout13"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Sprout14"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Sprout20"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Sprout21"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Sprout22"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Sprout23"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Sprout24"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Skin"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8000, function() local x = find(h, "Pop.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Pop.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Pop.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Pop.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Pop.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(24) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "PopSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Star.A.S0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Star.A.S1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Star.A.S2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Shell.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(40) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Shell.Powder"); if x then if x:IsA("ParticleEmitter") then x:Emit(13) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 1.8 end)
  task.delay(1.8000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.18 end)
  task.delay(1.8000, function() if h.screen == false then return end; camfx("shake", {amp = 0.5, freq = 26, time = 0.4}) end)
  task.delay(1.8100, function() local x = find(h, "Quake.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8100, function() local x = find(h, "Quake.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8100, function() local x = find(h, "QuakeDome"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(1.8100, function() local x = find(h, "QuakeDome"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(20, 7.2, 20)}):Play() end)
  task.delay(1.8100, function() local x = find(h, "QuakeDome"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.8200, function() local x = find(h, "Halo.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8300, function() local x = find(h, "PopSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8300, function() local x = find(h, "QuakeSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(15) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8333, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(1.8500, function() local x = find(h, "Pop.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8500, function() local x = find(h, "Flakes.Flake"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8500, function() local x = find(h, "Twist0"); local P = {Vector3.new(2.255, 0.3, 0.821), Vector3.new(2.054, 0.444, 1.284), Vector3.new(1.758, 0.589, 1.698), Vector3.new(1.379, 0.733, 2.045), Vector3.new(0.932, 0.878, 2.308), Vector3.new(0.436, 1.022, 2.473), Vector3.new(-0.088, 1.167, 2.532), Vector3.new(-0.618, 1.311, 2.48), Vector3.new(-1.13, 1.456, 2.317), Vector3.new(-1.601, 1.6, 2.049), Vector3.new(-2.009, 1.744, 1.686), Vector3.new(-2.335, 1.889, 1.241), Vector3.new(-2.563, 2.033, 0.735), Vector3.new(-2.682, 2.178, 0.188), Vector3.new(-2.685, 2.322, -0.377), Vector3.new(-2.568, 2.467, -0.935), Vector3.new(-2.337, 2.611, -1.46), Vector3.new(-1.998, 2.756, -1.93), Vector3.new(-1.566, 2.9, -2.321), Vector3.new(-1.057, 3.044, -2.617), Vector3.new(-0.494, 3.189, -2.801), Vector3.new(0.1, 3.333, -2.865), Vector3.new(0.699, 3.478, -2.803), Vector3.new(1.276, 3.622, -2.616), Vector3.new(1.806, 3.767, -2.311), Vector3.new(2.264, 3.911, -1.9), Vector3.new(2.629, 4.056, -1.398), Vector3.new(2.884, 4.2, -0.827), Vector3.new(3.015, 4.344, -0.211), Vector3.new(3.015, 4.489, 0.424), Vector3.new(2.882, 4.633, 1.049), Vector3.new(2.62, 4.778, 1.637), Vector3.new(2.238, 4.922, 2.161), Vector3.new(1.752, 5.067, 2.598), Vector3.new(1.182, 5.211, 2.926), Vector3.new(0.552, 5.356, 3.13), Vector3.new(-0.112, 5.5, 3.198), Vector3.new(-0.78, 5.644, 3.127), Vector3.new(-1.422, 5.789, 2.916), Vector3.new(-2.011, 5.933, 2.574), Vector3.new(-2.519, 6.078, 2.114), Vector3.new(-2.924, 6.222, 1.554), Vector3.new(-3.204, 6.367, 0.919), Vector3.new(-3.347, 6.511, 0.234), Vector3.new(-3.345, 6.656, -0.47), Vector3.new(-3.195, 6.8, -1.163)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8500, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.8500, function() local x = find(h, "Twist2"); local P = {Vector3.new(-2.255, 0.3, -0.821), Vector3.new(-2.054, 0.444, -1.284), Vector3.new(-1.758, 0.589, -1.698), Vector3.new(-1.379, 0.733, -2.045), Vector3.new(-0.932, 0.878, -2.308), Vector3.new(-0.436, 1.022, -2.473), Vector3.new(0.088, 1.167, -2.532), Vector3.new(0.618, 1.311, -2.48), Vector3.new(1.13, 1.456, -2.317), Vector3.new(1.601, 1.6, -2.049), Vector3.new(2.009, 1.744, -1.686), Vector3.new(2.335, 1.889, -1.241), Vector3.new(2.563, 2.033, -0.735), Vector3.new(2.682, 2.178, -0.188), Vector3.new(2.685, 2.322, 0.377), Vector3.new(2.568, 2.467, 0.935), Vector3.new(2.337, 2.611, 1.46), Vector3.new(1.998, 2.756, 1.93), Vector3.new(1.566, 2.9, 2.321), Vector3.new(1.057, 3.044, 2.617), Vector3.new(0.494, 3.189, 2.801), Vector3.new(-0.1, 3.333, 2.865), Vector3.new(-0.699, 3.478, 2.803), Vector3.new(-1.276, 3.622, 2.616), Vector3.new(-1.806, 3.767, 2.311), Vector3.new(-2.264, 3.911, 1.9), Vector3.new(-2.629, 4.056, 1.398), Vector3.new(-2.884, 4.2, 0.827), Vector3.new(-3.015, 4.344, 0.211), Vector3.new(-3.015, 4.489, -0.424), Vector3.new(-2.882, 4.633, -1.049), Vector3.new(-2.62, 4.778, -1.637), Vector3.new(-2.238, 4.922, -2.161), Vector3.new(-1.752, 5.067, -2.598), Vector3.new(-1.182, 5.211, -2.926), Vector3.new(-0.552, 5.356, -3.13), Vector3.new(0.112, 5.5, -3.198), Vector3.new(0.78, 5.644, -3.127), Vector3.new(1.422, 5.789, -2.916), Vector3.new(2.011, 5.933, -2.574), Vector3.new(2.519, 6.078, -2.114), Vector3.new(2.924, 6.222, -1.554), Vector3.new(3.204, 6.367, -0.919), Vector3.new(3.347, 6.511, -0.234), Vector3.new(3.345, 6.656, 0.47), Vector3.new(3.195, 6.8, 1.163)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8500, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.8600, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(1.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.8700, function() local x = find(h, "QuakeDome"); TweenService:Create(x, TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.8800, function() local x = find(h, "Sign0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(1.8800, function() local x = find(h, "Sign0"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(11, 0.05, 11)}):Play() end)
  task.delay(1.8800, function() local x = find(h, "Sign0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 2.2199999999999998); local ang = math.rad(30 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 2.2199999999999998 then c:Disconnect() end end) end)
  task.delay(1.8800, function() local x = find(h, "Sign1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 2.2199999999999998); local ang = math.rad(-30 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 2.2199999999999998 then c:Disconnect() end end) end)
  task.delay(1.9000, function() local x = find(h, "Halo.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Twist1"); local P = {Vector3.new(-0.821, 0.3, 2.255), Vector3.new(-1.284, 0.444, 2.054), Vector3.new(-1.698, 0.589, 1.758), Vector3.new(-2.045, 0.733, 1.379), Vector3.new(-2.308, 0.878, 0.932), Vector3.new(-2.473, 1.022, 0.436), Vector3.new(-2.532, 1.167, -0.088), Vector3.new(-2.48, 1.311, -0.618), Vector3.new(-2.317, 1.456, -1.13), Vector3.new(-2.049, 1.6, -1.601), Vector3.new(-1.686, 1.744, -2.009), Vector3.new(-1.241, 1.889, -2.335), Vector3.new(-0.735, 2.033, -2.563), Vector3.new(-0.188, 2.178, -2.682), Vector3.new(0.377, 2.322, -2.685), Vector3.new(0.935, 2.467, -2.568), Vector3.new(1.46, 2.611, -2.337), Vector3.new(1.93, 2.756, -1.998), Vector3.new(2.321, 2.9, -1.566), Vector3.new(2.617, 3.044, -1.057), Vector3.new(2.801, 3.189, -0.494), Vector3.new(2.865, 3.333, 0.1), Vector3.new(2.803, 3.478, 0.699), Vector3.new(2.616, 3.622, 1.276), Vector3.new(2.311, 3.767, 1.806), Vector3.new(1.9, 3.911, 2.264), Vector3.new(1.398, 4.056, 2.629), Vector3.new(0.827, 4.2, 2.884), Vector3.new(0.211, 4.344, 3.015), Vector3.new(-0.424, 4.489, 3.015), Vector3.new(-1.049, 4.633, 2.882), Vector3.new(-1.637, 4.778, 2.62), Vector3.new(-2.161, 4.922, 2.238), Vector3.new(-2.598, 5.067, 1.752), Vector3.new(-2.926, 5.211, 1.182), Vector3.new(-3.13, 5.356, 0.552), Vector3.new(-3.198, 5.5, -0.112), Vector3.new(-3.127, 5.644, -0.78), Vector3.new(-2.916, 5.789, -1.422), Vector3.new(-2.574, 5.933, -2.011), Vector3.new(-2.114, 6.078, -2.519), Vector3.new(-1.554, 6.222, -2.924), Vector3.new(-0.919, 6.367, -3.204), Vector3.new(-0.234, 6.511, -3.347), Vector3.new(0.47, 6.656, -3.345), Vector3.new(1.163, 6.8, -3.195)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9000, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9000, function() local x = find(h, "Twist3"); local P = {Vector3.new(0.821, 0.3, -2.255), Vector3.new(1.284, 0.444, -2.054), Vector3.new(1.698, 0.589, -1.758), Vector3.new(2.045, 0.733, -1.379), Vector3.new(2.308, 0.878, -0.932), Vector3.new(2.473, 1.022, -0.436), Vector3.new(2.532, 1.167, 0.088), Vector3.new(2.48, 1.311, 0.618), Vector3.new(2.317, 1.456, 1.13), Vector3.new(2.049, 1.6, 1.601), Vector3.new(1.686, 1.744, 2.009), Vector3.new(1.241, 1.889, 2.335), Vector3.new(0.735, 2.033, 2.563), Vector3.new(0.188, 2.178, 2.682), Vector3.new(-0.377, 2.322, 2.685), Vector3.new(-0.935, 2.467, 2.568), Vector3.new(-1.46, 2.611, 2.337), Vector3.new(-1.93, 2.756, 1.998), Vector3.new(-2.321, 2.9, 1.566), Vector3.new(-2.617, 3.044, 1.057), Vector3.new(-2.801, 3.189, 0.494), Vector3.new(-2.865, 3.333, -0.1), Vector3.new(-2.803, 3.478, -0.699), Vector3.new(-2.616, 3.622, -1.276), Vector3.new(-2.311, 3.767, -1.806), Vector3.new(-1.9, 3.911, -2.264), Vector3.new(-1.398, 4.056, -2.629), Vector3.new(-0.827, 4.2, -2.884), Vector3.new(-0.211, 4.344, -3.015), Vector3.new(0.424, 4.489, -3.015), Vector3.new(1.049, 4.633, -2.882), Vector3.new(1.637, 4.778, -2.62), Vector3.new(2.161, 4.922, -2.238), Vector3.new(2.598, 5.067, -1.752), Vector3.new(2.926, 5.211, -1.182), Vector3.new(3.13, 5.356, -0.552), Vector3.new(3.198, 5.5, 0.112), Vector3.new(3.127, 5.644, 0.78), Vector3.new(2.916, 5.789, 1.422), Vector3.new(2.574, 5.933, 2.011), Vector3.new(2.114, 6.078, 2.519), Vector3.new(1.554, 6.222, 2.924), Vector3.new(0.919, 6.367, 3.204), Vector3.new(0.234, 6.511, 3.347), Vector3.new(-0.47, 6.656, 3.345), Vector3.new(-1.163, 6.8, 3.195)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9000, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.9100, function() local x = find(h, "Quake.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9109, function() local x = find(h, "ShellBit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9109, function() toss(h, "ShellBit0", Vector3.new(7.97, 16.89, -10.03), Vector3.new(-1.487, 3.114, 6.909)) end)
  task.delay(1.9128, function() local x = find(h, "ShellBit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9128, function() toss(h, "ShellBit2", Vector3.new(1.98, 22.06, 16.5), Vector3.new(3.004, -0.539, 0.424)) end)
  task.delay(1.9300, function() local x = find(h, "Sign1"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(1.9300, function() local x = find(h, "Sign1"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(6.6, 0.05, 6.6)}):Play() end)
  task.delay(1.9473, function() local x = find(h, "ShellBit5"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9473, function() toss(h, "ShellBit5", Vector3.new(7.5, 24.09, 5.74), Vector3.new(-1.076, 3.029, -6.536)) end)
  task.delay(1.9553, function() local x = find(h, "ShellBit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9553, function() toss(h, "ShellBit3", Vector3.new(11.71, 15.19, -1.95), Vector3.new(2.787, -4.663, 5.696)) end)
  task.delay(1.9600, function() local x = find(h, "Pop2.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9600, function() local x = find(h, "Pop2.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9600, function() local x = find(h, "Pop2.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9600, function() local x = find(h, "Pop2.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9600, function() local x = find(h, "Pop2Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9653, function() local x = find(h, "ShellBit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.9653, function() toss(h, "ShellBit1", Vector3.new(2.03, 10.38, -12.44), Vector3.new(-2.441, -5.073, 0.143)) end)
  task.delay(1.9800, function() local x = find(h, "Sign2"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(1.9800, function() local x = find(h, "Sign2"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(13.2, 0.05, 13.2)}):Play() end)
  task.delay(1.9900, function() local x = find(h, "Pop2Sky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0100, function() local x = find(h, "Pop2.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0938, function() local x = find(h, "ShellBit8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0938, function() toss(h, "ShellBit8", Vector3.new(-13.04, 10.29, -0.75), Vector3.new(0.809, -5.019, -6.189)) end)
  task.delay(2.1000, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Rate = 28 end)
  task.delay(2.1000, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = true task.delay(1.8, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.1000, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Rate = 7 end)
  task.delay(2.1000, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = true task.delay(1.8, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.1251, function() local x = find(h, "ShellBit10"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1251, function() toss(h, "ShellBit10", Vector3.new(-11.95, 14.96, 2.49), Vector3.new(1.979, -4.015, 5.677)) end)
  task.delay(2.1634, function() local x = find(h, "ShellBit11"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1634, function() toss(h, "ShellBit11", Vector3.new(10.08, 24.74, 3.46), Vector3.new(1.543, -2.938, 6.751)) end)
  task.delay(2.2121, function() local x = find(h, "ShellBit12"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2121, function() toss(h, "ShellBit12", Vector3.new(-0.81, 11.18, -9.05), Vector3.new(-3.011, -1.775, 6.078)) end)
  task.delay(2.2369, function() local x = find(h, "ShellBit9"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2369, function() toss(h, "ShellBit9", Vector3.new(-12.91, 22.8, -0.06), Vector3.new(2.925, -3.398, -1.075)) end)
  task.delay(2.2487, function() local x = find(h, "ShellBit13"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2487, function() toss(h, "ShellBit13", Vector3.new(-7.51, 25.35, 13.56), Vector3.new(2.690, -6.637, 2.222)) end)
  task.delay(2.2840, function() local x = find(h, "ShellBit6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2840, function() toss(h, "ShellBit6", Vector3.new(-7.37, 16.17, 4.87), Vector3.new(-6.379, 6.842, -4.867)) end)
  task.delay(2.3000, function() local x = find(h, "After.Star"); if not x then return end; x.Rate = 10 end)
  task.delay(2.3000, function() local x = find(h, "After.Star"); if not x then return end; x.Enabled = true task.delay(1.5, function() local x = find(h, "After.Star"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.4037, function() local x = find(h, "ShellBit7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4037, function() toss(h, "ShellBit7", Vector3.new(8.41, 21.29, 11.88), Vector3.new(-0.380, -3.832, 2.246)) end)
  task.delay(2.4539, function() local x = find(h, "ShellBit4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4539, function() toss(h, "ShellBit4", Vector3.new(-11.7, 19.97, 3.17), Vector3.new(-5.929, 4.474, 3.155)) end)
  task.delay(2.8500, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.8500, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.9000, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.9000, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.1134, function() local x = find(h, "ShellBit8"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0205, 0.0319, 0.0158)}):Play() end)
  task.delay(3.1145, function() local x = find(h, "ShellBit6"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0258, 0.0348, 0.0239)}):Play() end)
  task.delay(3.1306, function() local x = find(h, "ShellBit12"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0212, 0.0286, 0.0196)}):Play() end)
  task.delay(3.2073, function() local x = find(h, "ShellBit3"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0484, 0.0652, 0.0448)}):Play() end)
  task.delay(3.2265, function() local x = find(h, "ShellBit7"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0258, 0.0416, 0.0234)}):Play() end)
  task.delay(3.2449, function() local x = find(h, "ShellBit5"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0229, 0.0355, 0.0176)}):Play() end)
  task.delay(3.2489, function() local x = find(h, "ShellBit11"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0368, 0.0572, 0.0283)}):Play() end)
  task.delay(3.2960, function() local x = find(h, "ShellBit2"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0354, 0.055, 0.0272)}):Play() end)
  task.delay(3.3105, function() local x = find(h, "ShellBit9"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0255, 0.0343, 0.0236)}):Play() end)
  task.delay(3.4109, function() local x = find(h, "ShellBit13"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0361, 0.0581, 0.0328)}):Play() end)
  task.delay(3.4631, function() local x = find(h, "ShellBit4"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0401, 0.0644, 0.0363)}):Play() end)
  task.delay(3.4798, function() local x = find(h, "ShellBit0"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0493, 0.0665, 0.0456)}):Play() end)
  task.delay(3.4852, function() local x = find(h, "ShellBit10"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0173, 0.0279, 0.0157)}):Play() end)
  task.delay(3.4995, function() local x = find(h, "ShellBit1"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0309, 0.0496, 0.028)}):Play() end)
  task.delay(3.6000, function() local x = find(h, "Sign0"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.6000, function() local x = find(h, "Sign1"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.6000, function() local x = find(h, "Sign2"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.2000, function() local x = find(h, "ShellBit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2000, function() local x = find(h, "ShellBit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2000, function() local x = find(h, "ShellBit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2000, function() local x = find(h, "ShellBit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2000, function() local x = find(h, "ShellBit4"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2000, function() local x = find(h, "ShellBit5"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2000, function() local x = find(h, "ShellBit6"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2000, function() local x = find(h, "ShellBit7"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2000, function() local x = find(h, "ShellBit8"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2000, function() local x = find(h, "ShellBit9"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2000, function() local x = find(h, "ShellBit10"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2000, function() local x = find(h, "ShellBit11"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2000, function() local x = find(h, "ShellBit12"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2000, function() local x = find(h, "ShellBit13"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.80 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M