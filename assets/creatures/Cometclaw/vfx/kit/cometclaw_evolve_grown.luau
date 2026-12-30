-- EvolveBabyToGrown: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "EvolveBabyToGrown", DURATION = 6.4}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:cc_flake", "sim:cc_frost", "sim:cc_frost__em", "sim:cc_ice", "sim:cc_ice__em", "sim:cc_sign", "sim:cc_sign__em", "sim:cc_splinter_2x2", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_paint_4x4", "sim:smoke_cel_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:cc_chunk_0", "sim:cc_chunk_1", "sim:cc_chunk_2", "sim:cc_spike_0", "sim:cc_spike_1", "sim:cc_spike_2", "sim:dome", "sim:plane"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[EvolveBabyToGrown] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[EvolveBabyToGrown] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[EvolveBabyToGrown] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[EvolveBabyToGrown] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[EvolveBabyToGrown] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  soft(I[1], "Size", Vector3.new(1.56, 0.05, 1.56))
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
  soft(I[3], "Size", Vector3.new(1.1544, 0.05, 1.1544))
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
  soft(I[5], "Size", Vector3.new(0.7488, 0.05, 0.7488))
  soft(I[5], "Color", Color3.new(1, 1, 1))
  soft(I[5], "Material", Enum.Material.SmoothPlastic)
  soft(I[5], "Transparency", 1)
  pcall(function() I[5].DoubleSided = true end)
  I[5].Anchored = true; I[5].CanCollide = false; I[5].CanQuery = false; I[5].CanTouch = false; I[5].CastShadow = false
  I[5].Parent = folder
  I[6] = Instance.new("SurfaceAppearance"); I[6].Name = "Look"
  I[6]:SetAttribute("SimPath", "Floor2.Look")
  soft(I[6], "AlphaMode", Enum.AlphaMode.Transparency)
  I[6].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[6], tex(assets, "sim:cc_frost__em"))
  soft(I[6], "EmissiveStrength", 2.6)
  I[6].Parent = I[5]
  I[7] = meshPart(assets, "sim:plane"); I[7].Name = "Floor3"
  I[7]:SetAttribute("SimPath", "Floor3")
  soft(I[7], "CFrame", CFrame.new(0, 0.295, 0, -0.9336, 0, -0.3584, 0, 1, 0, 0.3584, 0, -0.9336))
  soft(I[7], "Size", Vector3.new(1.794, 0.05, 1.794))
  soft(I[7], "Color", Color3.new(1, 1, 1))
  soft(I[7], "Material", Enum.Material.SmoothPlastic)
  soft(I[7], "Transparency", 1)
  pcall(function() I[7].DoubleSided = true end)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("SurfaceAppearance"); I[8].Name = "Look"
  I[8]:SetAttribute("SimPath", "Floor3.Look")
  soft(I[8], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[8], "Color", Color3.new(0.05, 0.3, 1))
  I[8].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[8], tex(assets, "sim:glow_falloff__em"))
  soft(I[8], "EmissiveStrength", 1.5)
  soft(I[8], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[8].Parent = I[7]
  I[9] = Instance.new("Part"); I[9].Name = "Spin00"
  I[9]:SetAttribute("SimPath", "Spin00")
  soft(I[9], "CFrame", CFrame.new(4.323, 0.3, 1.573, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[9], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[9], "Transparency", 1)
  I[9].Anchored = true; I[9].CanCollide = false; I[9].CanQuery = false; I[9].CanTouch = false; I[9].CastShadow = false
  I[9].Parent = folder
  I[10] = Instance.new("Attachment"); I[10].Name = "T0"
  I[10]:SetAttribute("SimPath", "Spin00.T0")
  soft(I[10], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[10].Parent = I[9]
  I[11] = Instance.new("Attachment"); I[11].Name = "T1"
  I[11]:SetAttribute("SimPath", "Spin00.T1")
  soft(I[11], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[11].Parent = I[9]
  I[12] = Instance.new("Trail"); I[12].Name = "Trail"
  I[12]:SetAttribute("SimPath", "Spin00.Trail")
  soft(I[12], "Brightness", 4)
  soft(I[12], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[12], "Enabled", true)
  soft(I[12], "FaceCamera", true)
  soft(I[12], "Lifetime", 0.35)
  soft(I[12], "LightEmission", 0.3)
  soft(I[12], "LightInfluence", 0)
  soft(I[12], "MinLength", 0.05)
  I[12].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[12], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[12], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[12].Parent = I[9]
  I[13] = Instance.new("Part"); I[13].Name = "Spin01"
  I[13]:SetAttribute("SimPath", "Spin01")
  soft(I[13], "CFrame", CFrame.new(-1.573, 0.3, 4.323, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[13], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[13], "Transparency", 1)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("Attachment"); I[14].Name = "T0"
  I[14]:SetAttribute("SimPath", "Spin01.T0")
  soft(I[14], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[14].Parent = I[13]
  I[15] = Instance.new("Attachment"); I[15].Name = "T1"
  I[15]:SetAttribute("SimPath", "Spin01.T1")
  soft(I[15], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[15].Parent = I[13]
  I[16] = Instance.new("Trail"); I[16].Name = "Trail"
  I[16]:SetAttribute("SimPath", "Spin01.Trail")
  soft(I[16], "Brightness", 4)
  soft(I[16], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[16], "Enabled", true)
  soft(I[16], "FaceCamera", true)
  soft(I[16], "Lifetime", 0.35)
  soft(I[16], "LightEmission", 0.3)
  soft(I[16], "LightInfluence", 0)
  soft(I[16], "MinLength", 0.05)
  I[16].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[16], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[16], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[16].Parent = I[13]
  I[17] = Instance.new("Part"); I[17].Name = "Spin02"
  I[17]:SetAttribute("SimPath", "Spin02")
  soft(I[17], "CFrame", CFrame.new(-4.323, 0.3, -1.573, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[17], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[17], "Transparency", 1)
  I[17].Anchored = true; I[17].CanCollide = false; I[17].CanQuery = false; I[17].CanTouch = false; I[17].CastShadow = false
  I[17].Parent = folder
  I[18] = Instance.new("Attachment"); I[18].Name = "T0"
  I[18]:SetAttribute("SimPath", "Spin02.T0")
  soft(I[18], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[18].Parent = I[17]
  I[19] = Instance.new("Attachment"); I[19].Name = "T1"
  I[19]:SetAttribute("SimPath", "Spin02.T1")
  soft(I[19], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[19].Parent = I[17]
  I[20] = Instance.new("Trail"); I[20].Name = "Trail"
  I[20]:SetAttribute("SimPath", "Spin02.Trail")
  soft(I[20], "Brightness", 4)
  soft(I[20], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[20], "Enabled", true)
  soft(I[20], "FaceCamera", true)
  soft(I[20], "Lifetime", 0.35)
  soft(I[20], "LightEmission", 0.3)
  soft(I[20], "LightInfluence", 0)
  soft(I[20], "MinLength", 0.05)
  I[20].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[20], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[20], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[20].Parent = I[17]
  I[21] = Instance.new("Part"); I[21].Name = "Spin03"
  I[21]:SetAttribute("SimPath", "Spin03")
  soft(I[21], "CFrame", CFrame.new(1.573, 0.3, -4.323, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[21], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[21], "Transparency", 1)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = Instance.new("Attachment"); I[22].Name = "T0"
  I[22]:SetAttribute("SimPath", "Spin03.T0")
  soft(I[22], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[22].Parent = I[21]
  I[23] = Instance.new("Attachment"); I[23].Name = "T1"
  I[23]:SetAttribute("SimPath", "Spin03.T1")
  soft(I[23], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[23].Parent = I[21]
  I[24] = Instance.new("Trail"); I[24].Name = "Trail"
  I[24]:SetAttribute("SimPath", "Spin03.Trail")
  soft(I[24], "Brightness", 4)
  soft(I[24], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[24], "Enabled", true)
  soft(I[24], "FaceCamera", true)
  soft(I[24], "Lifetime", 0.35)
  soft(I[24], "LightEmission", 0.3)
  soft(I[24], "LightInfluence", 0)
  soft(I[24], "MinLength", 0.05)
  I[24].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[24], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[24], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[24].Parent = I[21]
  I[25] = Instance.new("Part"); I[25].Name = "Spin10"
  I[25]:SetAttribute("SimPath", "Spin10")
  soft(I[25], "CFrame", CFrame.new(3.994, 0.45, 1.454, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[25], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[25], "Transparency", 1)
  I[25].Anchored = true; I[25].CanCollide = false; I[25].CanQuery = false; I[25].CanTouch = false; I[25].CastShadow = false
  I[25].Parent = folder
  I[26] = Instance.new("Attachment"); I[26].Name = "T0"
  I[26]:SetAttribute("SimPath", "Spin10.T0")
  soft(I[26], "CFrame", CFrame.new(0, 0.51, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[26].Parent = I[25]
  I[27] = Instance.new("Attachment"); I[27].Name = "T1"
  I[27]:SetAttribute("SimPath", "Spin10.T1")
  soft(I[27], "CFrame", CFrame.new(0, -0.51, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[27].Parent = I[25]
  I[28] = Instance.new("Trail"); I[28].Name = "Trail"
  I[28]:SetAttribute("SimPath", "Spin10.Trail")
  soft(I[28], "Brightness", 4)
  soft(I[28], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[28], "Enabled", true)
  soft(I[28], "FaceCamera", true)
  soft(I[28], "Lifetime", 0.35)
  soft(I[28], "LightEmission", 0.3)
  soft(I[28], "LightInfluence", 0)
  soft(I[28], "MinLength", 0.05)
  I[28].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[28], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[28], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[28].Parent = I[25]
  I[29] = Instance.new("Part"); I[29].Name = "Spin11"
  I[29]:SetAttribute("SimPath", "Spin11")
  soft(I[29], "CFrame", CFrame.new(-1.454, 0.45, 3.994, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[29], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[29], "Transparency", 1)
  I[29].Anchored = true; I[29].CanCollide = false; I[29].CanQuery = false; I[29].CanTouch = false; I[29].CastShadow = false
  I[29].Parent = folder
  I[30] = Instance.new("Attachment"); I[30].Name = "T0"
  I[30]:SetAttribute("SimPath", "Spin11.T0")
  soft(I[30], "CFrame", CFrame.new(0, 0.51, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[30].Parent = I[29]
  I[31] = Instance.new("Attachment"); I[31].Name = "T1"
  I[31]:SetAttribute("SimPath", "Spin11.T1")
  soft(I[31], "CFrame", CFrame.new(0, -0.51, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[31].Parent = I[29]
  I[32] = Instance.new("Trail"); I[32].Name = "Trail"
  I[32]:SetAttribute("SimPath", "Spin11.Trail")
  soft(I[32], "Brightness", 4)
  soft(I[32], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[32], "Enabled", true)
  soft(I[32], "FaceCamera", true)
  soft(I[32], "Lifetime", 0.35)
  soft(I[32], "LightEmission", 0.3)
  soft(I[32], "LightInfluence", 0)
  soft(I[32], "MinLength", 0.05)
  I[32].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[32], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[32], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[32].Parent = I[29]
  I[33] = Instance.new("Part"); I[33].Name = "Spin12"
  I[33]:SetAttribute("SimPath", "Spin12")
  soft(I[33], "CFrame", CFrame.new(-3.994, 0.45, -1.454, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[33], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[33], "Transparency", 1)
  I[33].Anchored = true; I[33].CanCollide = false; I[33].CanQuery = false; I[33].CanTouch = false; I[33].CastShadow = false
  I[33].Parent = folder
  I[34] = Instance.new("Attachment"); I[34].Name = "T0"
  I[34]:SetAttribute("SimPath", "Spin12.T0")
  soft(I[34], "CFrame", CFrame.new(0, 0.51, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[34].Parent = I[33]
  I[35] = Instance.new("Attachment"); I[35].Name = "T1"
  I[35]:SetAttribute("SimPath", "Spin12.T1")
  soft(I[35], "CFrame", CFrame.new(0, -0.51, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[35].Parent = I[33]
  I[36] = Instance.new("Trail"); I[36].Name = "Trail"
  I[36]:SetAttribute("SimPath", "Spin12.Trail")
  soft(I[36], "Brightness", 4)
  soft(I[36], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[36], "Enabled", true)
  soft(I[36], "FaceCamera", true)
  soft(I[36], "Lifetime", 0.35)
  soft(I[36], "LightEmission", 0.3)
  soft(I[36], "LightInfluence", 0)
  soft(I[36], "MinLength", 0.05)
  I[36].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[36], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[36], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[36].Parent = I[33]
  I[37] = Instance.new("Part"); I[37].Name = "Spin13"
  I[37]:SetAttribute("SimPath", "Spin13")
  soft(I[37], "CFrame", CFrame.new(1.454, 0.45, -3.994, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[37], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[37], "Transparency", 1)
  I[37].Anchored = true; I[37].CanCollide = false; I[37].CanQuery = false; I[37].CanTouch = false; I[37].CastShadow = false
  I[37].Parent = folder
  I[38] = Instance.new("Attachment"); I[38].Name = "T0"
  I[38]:SetAttribute("SimPath", "Spin13.T0")
  soft(I[38], "CFrame", CFrame.new(0, 0.51, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[38].Parent = I[37]
  I[39] = Instance.new("Attachment"); I[39].Name = "T1"
  I[39]:SetAttribute("SimPath", "Spin13.T1")
  soft(I[39], "CFrame", CFrame.new(0, -0.51, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[39].Parent = I[37]
  I[40] = Instance.new("Trail"); I[40].Name = "Trail"
  I[40]:SetAttribute("SimPath", "Spin13.Trail")
  soft(I[40], "Brightness", 4)
  soft(I[40], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[40], "Enabled", true)
  soft(I[40], "FaceCamera", true)
  soft(I[40], "Lifetime", 0.35)
  soft(I[40], "LightEmission", 0.3)
  soft(I[40], "LightInfluence", 0)
  soft(I[40], "MinLength", 0.05)
  I[40].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[40], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[40], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[40].Parent = I[37]
  I[41] = Instance.new("Part"); I[41].Name = "Spin20"
  I[41]:SetAttribute("SimPath", "Spin20")
  soft(I[41], "CFrame", CFrame.new(3.665, 0.6, 1.334, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[41], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[41], "Transparency", 1)
  I[41].Anchored = true; I[41].CanCollide = false; I[41].CanQuery = false; I[41].CanTouch = false; I[41].CastShadow = false
  I[41].Parent = folder
  I[42] = Instance.new("Attachment"); I[42].Name = "T0"
  I[42]:SetAttribute("SimPath", "Spin20.T0")
  soft(I[42], "CFrame", CFrame.new(0, 0.57, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[42].Parent = I[41]
  I[43] = Instance.new("Attachment"); I[43].Name = "T1"
  I[43]:SetAttribute("SimPath", "Spin20.T1")
  soft(I[43], "CFrame", CFrame.new(0, -0.57, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[43].Parent = I[41]
  I[44] = Instance.new("Trail"); I[44].Name = "Trail"
  I[44]:SetAttribute("SimPath", "Spin20.Trail")
  soft(I[44], "Brightness", 4)
  soft(I[44], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[44], "Enabled", true)
  soft(I[44], "FaceCamera", true)
  soft(I[44], "Lifetime", 0.35)
  soft(I[44], "LightEmission", 0.3)
  soft(I[44], "LightInfluence", 0)
  soft(I[44], "MinLength", 0.05)
  I[44].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[44], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[44], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[44].Parent = I[41]
  I[45] = Instance.new("Part"); I[45].Name = "Spin21"
  I[45]:SetAttribute("SimPath", "Spin21")
  soft(I[45], "CFrame", CFrame.new(-1.334, 0.6, 3.665, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[45], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[45], "Transparency", 1)
  I[45].Anchored = true; I[45].CanCollide = false; I[45].CanQuery = false; I[45].CanTouch = false; I[45].CastShadow = false
  I[45].Parent = folder
  I[46] = Instance.new("Attachment"); I[46].Name = "T0"
  I[46]:SetAttribute("SimPath", "Spin21.T0")
  soft(I[46], "CFrame", CFrame.new(0, 0.57, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[46].Parent = I[45]
  I[47] = Instance.new("Attachment"); I[47].Name = "T1"
  I[47]:SetAttribute("SimPath", "Spin21.T1")
  soft(I[47], "CFrame", CFrame.new(0, -0.57, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[47].Parent = I[45]
  I[48] = Instance.new("Trail"); I[48].Name = "Trail"
  I[48]:SetAttribute("SimPath", "Spin21.Trail")
  soft(I[48], "Brightness", 4)
  soft(I[48], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[48], "Enabled", true)
  soft(I[48], "FaceCamera", true)
  soft(I[48], "Lifetime", 0.35)
  soft(I[48], "LightEmission", 0.3)
  soft(I[48], "LightInfluence", 0)
  soft(I[48], "MinLength", 0.05)
  I[48].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[48], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[48], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[48].Parent = I[45]
  I[49] = Instance.new("Part"); I[49].Name = "Spin22"
  I[49]:SetAttribute("SimPath", "Spin22")
  soft(I[49], "CFrame", CFrame.new(-3.665, 0.6, -1.334, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[49], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[49], "Transparency", 1)
  I[49].Anchored = true; I[49].CanCollide = false; I[49].CanQuery = false; I[49].CanTouch = false; I[49].CastShadow = false
  I[49].Parent = folder
  I[50] = Instance.new("Attachment"); I[50].Name = "T0"
  I[50]:SetAttribute("SimPath", "Spin22.T0")
  soft(I[50], "CFrame", CFrame.new(0, 0.57, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[50].Parent = I[49]
  I[51] = Instance.new("Attachment"); I[51].Name = "T1"
  I[51]:SetAttribute("SimPath", "Spin22.T1")
  soft(I[51], "CFrame", CFrame.new(0, -0.57, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[51].Parent = I[49]
  I[52] = Instance.new("Trail"); I[52].Name = "Trail"
  I[52]:SetAttribute("SimPath", "Spin22.Trail")
  soft(I[52], "Brightness", 4)
  soft(I[52], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[52], "Enabled", true)
  soft(I[52], "FaceCamera", true)
  soft(I[52], "Lifetime", 0.35)
  soft(I[52], "LightEmission", 0.3)
  soft(I[52], "LightInfluence", 0)
  soft(I[52], "MinLength", 0.05)
  I[52].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[52], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[52], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[52].Parent = I[49]
  I[53] = Instance.new("Part"); I[53].Name = "Spin23"
  I[53]:SetAttribute("SimPath", "Spin23")
  soft(I[53], "CFrame", CFrame.new(1.334, 0.6, -3.665, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[53], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[53], "Transparency", 1)
  I[53].Anchored = true; I[53].CanCollide = false; I[53].CanQuery = false; I[53].CanTouch = false; I[53].CastShadow = false
  I[53].Parent = folder
  I[54] = Instance.new("Attachment"); I[54].Name = "T0"
  I[54]:SetAttribute("SimPath", "Spin23.T0")
  soft(I[54], "CFrame", CFrame.new(0, 0.57, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[54].Parent = I[53]
  I[55] = Instance.new("Attachment"); I[55].Name = "T1"
  I[55]:SetAttribute("SimPath", "Spin23.T1")
  soft(I[55], "CFrame", CFrame.new(0, -0.57, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[55].Parent = I[53]
  I[56] = Instance.new("Trail"); I[56].Name = "Trail"
  I[56]:SetAttribute("SimPath", "Spin23.Trail")
  soft(I[56], "Brightness", 4)
  soft(I[56], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[56], "Enabled", true)
  soft(I[56], "FaceCamera", true)
  soft(I[56], "Lifetime", 0.35)
  soft(I[56], "LightEmission", 0.3)
  soft(I[56], "LightInfluence", 0)
  soft(I[56], "MinLength", 0.05)
  I[56].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[56], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[56], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[56].Parent = I[53]
  I[57] = Instance.new("Part"); I[57].Name = "Spin30"
  I[57]:SetAttribute("SimPath", "Spin30")
  soft(I[57], "CFrame", CFrame.new(3.336, 0.75, 1.214, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[57], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[57], "Transparency", 1)
  I[57].Anchored = true; I[57].CanCollide = false; I[57].CanQuery = false; I[57].CanTouch = false; I[57].CastShadow = false
  I[57].Parent = folder
  I[58] = Instance.new("Attachment"); I[58].Name = "T0"
  I[58]:SetAttribute("SimPath", "Spin30.T0")
  soft(I[58], "CFrame", CFrame.new(0, 0.63, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[58].Parent = I[57]
  I[59] = Instance.new("Attachment"); I[59].Name = "T1"
  I[59]:SetAttribute("SimPath", "Spin30.T1")
  soft(I[59], "CFrame", CFrame.new(0, -0.63, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[59].Parent = I[57]
  I[60] = Instance.new("Trail"); I[60].Name = "Trail"
  I[60]:SetAttribute("SimPath", "Spin30.Trail")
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
  I[61] = Instance.new("Part"); I[61].Name = "Spin31"
  I[61]:SetAttribute("SimPath", "Spin31")
  soft(I[61], "CFrame", CFrame.new(-1.214, 0.75, 3.336, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[61], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[61], "Transparency", 1)
  I[61].Anchored = true; I[61].CanCollide = false; I[61].CanQuery = false; I[61].CanTouch = false; I[61].CastShadow = false
  I[61].Parent = folder
  I[62] = Instance.new("Attachment"); I[62].Name = "T0"
  I[62]:SetAttribute("SimPath", "Spin31.T0")
  soft(I[62], "CFrame", CFrame.new(0, 0.63, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[62].Parent = I[61]
  I[63] = Instance.new("Attachment"); I[63].Name = "T1"
  I[63]:SetAttribute("SimPath", "Spin31.T1")
  soft(I[63], "CFrame", CFrame.new(0, -0.63, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[63].Parent = I[61]
  I[64] = Instance.new("Trail"); I[64].Name = "Trail"
  I[64]:SetAttribute("SimPath", "Spin31.Trail")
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
  I[65] = Instance.new("Part"); I[65].Name = "Spin32"
  I[65]:SetAttribute("SimPath", "Spin32")
  soft(I[65], "CFrame", CFrame.new(-3.336, 0.75, -1.214, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[65], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[65], "Transparency", 1)
  I[65].Anchored = true; I[65].CanCollide = false; I[65].CanQuery = false; I[65].CanTouch = false; I[65].CastShadow = false
  I[65].Parent = folder
  I[66] = Instance.new("Attachment"); I[66].Name = "T0"
  I[66]:SetAttribute("SimPath", "Spin32.T0")
  soft(I[66], "CFrame", CFrame.new(0, 0.63, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[66].Parent = I[65]
  I[67] = Instance.new("Attachment"); I[67].Name = "T1"
  I[67]:SetAttribute("SimPath", "Spin32.T1")
  soft(I[67], "CFrame", CFrame.new(0, -0.63, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[67].Parent = I[65]
  I[68] = Instance.new("Trail"); I[68].Name = "Trail"
  I[68]:SetAttribute("SimPath", "Spin32.Trail")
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
  I[69] = Instance.new("Part"); I[69].Name = "Spin33"
  I[69]:SetAttribute("SimPath", "Spin33")
  soft(I[69], "CFrame", CFrame.new(1.214, 0.75, -3.336, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[69], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[69], "Transparency", 1)
  I[69].Anchored = true; I[69].CanCollide = false; I[69].CanQuery = false; I[69].CanTouch = false; I[69].CastShadow = false
  I[69].Parent = folder
  I[70] = Instance.new("Attachment"); I[70].Name = "T0"
  I[70]:SetAttribute("SimPath", "Spin33.T0")
  soft(I[70], "CFrame", CFrame.new(0, 0.63, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[70].Parent = I[69]
  I[71] = Instance.new("Attachment"); I[71].Name = "T1"
  I[71]:SetAttribute("SimPath", "Spin33.T1")
  soft(I[71], "CFrame", CFrame.new(0, -0.63, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[71].Parent = I[69]
  I[72] = Instance.new("Trail"); I[72].Name = "Trail"
  I[72]:SetAttribute("SimPath", "Spin33.Trail")
  soft(I[72], "Brightness", 4)
  soft(I[72], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[72], "Enabled", true)
  soft(I[72], "FaceCamera", true)
  soft(I[72], "Lifetime", 0.35)
  soft(I[72], "LightEmission", 0.3)
  soft(I[72], "LightInfluence", 0)
  soft(I[72], "MinLength", 0.05)
  I[72].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[72], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[72], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[72].Parent = I[69]
  I[73] = Instance.new("Part"); I[73].Name = "Spin40"
  I[73]:SetAttribute("SimPath", "Spin40")
  soft(I[73], "CFrame", CFrame.new(3.007, 0.9, 1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[73], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[73], "Transparency", 1)
  I[73].Anchored = true; I[73].CanCollide = false; I[73].CanQuery = false; I[73].CanTouch = false; I[73].CastShadow = false
  I[73].Parent = folder
  I[74] = Instance.new("Attachment"); I[74].Name = "T0"
  I[74]:SetAttribute("SimPath", "Spin40.T0")
  soft(I[74], "CFrame", CFrame.new(0, 0.69, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[74].Parent = I[73]
  I[75] = Instance.new("Attachment"); I[75].Name = "T1"
  I[75]:SetAttribute("SimPath", "Spin40.T1")
  soft(I[75], "CFrame", CFrame.new(0, -0.69, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[75].Parent = I[73]
  I[76] = Instance.new("Trail"); I[76].Name = "Trail"
  I[76]:SetAttribute("SimPath", "Spin40.Trail")
  soft(I[76], "Brightness", 4)
  soft(I[76], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[76], "Enabled", true)
  soft(I[76], "FaceCamera", true)
  soft(I[76], "Lifetime", 0.35)
  soft(I[76], "LightEmission", 0.3)
  soft(I[76], "LightInfluence", 0)
  soft(I[76], "MinLength", 0.05)
  I[76].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[76], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[76], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[76].Parent = I[73]
  I[77] = Instance.new("Part"); I[77].Name = "Spin41"
  I[77]:SetAttribute("SimPath", "Spin41")
  soft(I[77], "CFrame", CFrame.new(-1.094, 0.9, 3.007, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[77], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[77], "Transparency", 1)
  I[77].Anchored = true; I[77].CanCollide = false; I[77].CanQuery = false; I[77].CanTouch = false; I[77].CastShadow = false
  I[77].Parent = folder
  I[78] = Instance.new("Attachment"); I[78].Name = "T0"
  I[78]:SetAttribute("SimPath", "Spin41.T0")
  soft(I[78], "CFrame", CFrame.new(0, 0.69, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[78].Parent = I[77]
  I[79] = Instance.new("Attachment"); I[79].Name = "T1"
  I[79]:SetAttribute("SimPath", "Spin41.T1")
  soft(I[79], "CFrame", CFrame.new(0, -0.69, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[79].Parent = I[77]
  I[80] = Instance.new("Trail"); I[80].Name = "Trail"
  I[80]:SetAttribute("SimPath", "Spin41.Trail")
  soft(I[80], "Brightness", 4)
  soft(I[80], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[80], "Enabled", true)
  soft(I[80], "FaceCamera", true)
  soft(I[80], "Lifetime", 0.35)
  soft(I[80], "LightEmission", 0.3)
  soft(I[80], "LightInfluence", 0)
  soft(I[80], "MinLength", 0.05)
  I[80].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[80], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[80], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[80].Parent = I[77]
  I[81] = Instance.new("Part"); I[81].Name = "Spin42"
  I[81]:SetAttribute("SimPath", "Spin42")
  soft(I[81], "CFrame", CFrame.new(-3.007, 0.9, -1.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[81], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[81], "Transparency", 1)
  I[81].Anchored = true; I[81].CanCollide = false; I[81].CanQuery = false; I[81].CanTouch = false; I[81].CastShadow = false
  I[81].Parent = folder
  I[82] = Instance.new("Attachment"); I[82].Name = "T0"
  I[82]:SetAttribute("SimPath", "Spin42.T0")
  soft(I[82], "CFrame", CFrame.new(0, 0.69, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[82].Parent = I[81]
  I[83] = Instance.new("Attachment"); I[83].Name = "T1"
  I[83]:SetAttribute("SimPath", "Spin42.T1")
  soft(I[83], "CFrame", CFrame.new(0, -0.69, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[83].Parent = I[81]
  I[84] = Instance.new("Trail"); I[84].Name = "Trail"
  I[84]:SetAttribute("SimPath", "Spin42.Trail")
  soft(I[84], "Brightness", 4)
  soft(I[84], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[84], "Enabled", true)
  soft(I[84], "FaceCamera", true)
  soft(I[84], "Lifetime", 0.35)
  soft(I[84], "LightEmission", 0.3)
  soft(I[84], "LightInfluence", 0)
  soft(I[84], "MinLength", 0.05)
  I[84].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[84], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[84], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[84].Parent = I[81]
  I[85] = Instance.new("Part"); I[85].Name = "Spin43"
  I[85]:SetAttribute("SimPath", "Spin43")
  soft(I[85], "CFrame", CFrame.new(1.094, 0.9, -3.007, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[85], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[85], "Transparency", 1)
  I[85].Anchored = true; I[85].CanCollide = false; I[85].CanQuery = false; I[85].CanTouch = false; I[85].CastShadow = false
  I[85].Parent = folder
  I[86] = Instance.new("Attachment"); I[86].Name = "T0"
  I[86]:SetAttribute("SimPath", "Spin43.T0")
  soft(I[86], "CFrame", CFrame.new(0, 0.69, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[86].Parent = I[85]
  I[87] = Instance.new("Attachment"); I[87].Name = "T1"
  I[87]:SetAttribute("SimPath", "Spin43.T1")
  soft(I[87], "CFrame", CFrame.new(0, -0.69, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[87].Parent = I[85]
  I[88] = Instance.new("Trail"); I[88].Name = "Trail"
  I[88]:SetAttribute("SimPath", "Spin43.Trail")
  soft(I[88], "Brightness", 4)
  soft(I[88], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[88], "Enabled", true)
  soft(I[88], "FaceCamera", true)
  soft(I[88], "Lifetime", 0.35)
  soft(I[88], "LightEmission", 0.3)
  soft(I[88], "LightInfluence", 0)
  soft(I[88], "MinLength", 0.05)
  I[88].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[88], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[88], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[88].Parent = I[85]
  I[89] = Instance.new("Part"); I[89].Name = "Drift0"
  I[89]:SetAttribute("SimPath", "Drift0")
  soft(I[89], "CFrame", CFrame.new(4, 0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[89], "Size", Vector3.new(1, 1, 1))
  soft(I[89], "Transparency", 1)
  soft(I[89], "Shape", Enum.PartType.Ball)
  I[89].Anchored = true; I[89].CanCollide = false; I[89].CanQuery = false; I[89].CanTouch = false; I[89].CastShadow = false
  I[89].Parent = folder
  I[90] = Instance.new("ParticleEmitter"); I[90].Name = "Snow"
  I[90]:SetAttribute("SimPath", "Drift0.Snow")
  soft(I[90], "Acceleration", Vector3.new(0, 5, 0))
  soft(I[90], "Brightness", 4.5)
  soft(I[90], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[90], "Enabled", true)
  soft(I[90], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[90], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[90], "FlipbookBlendFrames", false)
  soft(I[90], "Lifetime", NumberRange.new(0.45, 0.85))
  soft(I[90], "LightInfluence", 0)
  soft(I[90], "Rate", 0)
  soft(I[90], "Rotation", NumberRange.new(0, 360))
  soft(I[90], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[90], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.3, 1.15, 0.35), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[90], "Speed", NumberRange.new(1, 4))
  I[90].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[90], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[90].Rate = 0
  I[90].Parent = I[89]
  I[91] = Instance.new("ParticleEmitter"); I[91].Name = "Flake"
  I[91]:SetAttribute("SimPath", "Drift0.Flake")
  soft(I[91], "Brightness", 6)
  soft(I[91], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[91], "Enabled", true)
  soft(I[91], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[91], "LightEmission", 0.4)
  soft(I[91], "LightInfluence", 0)
  soft(I[91], "Rate", 0)
  soft(I[91], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[91], "Rotation", NumberRange.new(0, 360))
  soft(I[91], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[91], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.3, 0.6, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[91], "Speed", NumberRange.new(2, 6))
  I[91].Texture = tex(assets, "sim:cc_flake")
  I[91].Rate = 0
  I[91].Parent = I[89]
  I[92] = Instance.new("Part"); I[92].Name = "Drift1"
  I[92]:SetAttribute("SimPath", "Drift1")
  soft(I[92], "CFrame", CFrame.new(4, 0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[92], "Size", Vector3.new(1, 1, 1))
  soft(I[92], "Transparency", 1)
  soft(I[92], "Shape", Enum.PartType.Ball)
  I[92].Anchored = true; I[92].CanCollide = false; I[92].CanQuery = false; I[92].CanTouch = false; I[92].CastShadow = false
  I[92].Parent = folder
  I[93] = Instance.new("ParticleEmitter"); I[93].Name = "Snow"
  I[93]:SetAttribute("SimPath", "Drift1.Snow")
  soft(I[93], "Acceleration", Vector3.new(0, 5, 0))
  soft(I[93], "Brightness", 4.5)
  soft(I[93], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[93], "Enabled", true)
  soft(I[93], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[93], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[93], "FlipbookBlendFrames", false)
  soft(I[93], "Lifetime", NumberRange.new(0.45, 0.85))
  soft(I[93], "LightInfluence", 0)
  soft(I[93], "Rate", 0)
  soft(I[93], "Rotation", NumberRange.new(0, 360))
  soft(I[93], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[93], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.3, 1.15, 0.35), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[93], "Speed", NumberRange.new(1, 4))
  I[93].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[93], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[93].Rate = 0
  I[93].Parent = I[92]
  I[94] = Instance.new("ParticleEmitter"); I[94].Name = "Flake"
  I[94]:SetAttribute("SimPath", "Drift1.Flake")
  soft(I[94], "Brightness", 6)
  soft(I[94], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[94], "Enabled", true)
  soft(I[94], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[94], "LightEmission", 0.4)
  soft(I[94], "LightInfluence", 0)
  soft(I[94], "Rate", 0)
  soft(I[94], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[94], "Rotation", NumberRange.new(0, 360))
  soft(I[94], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[94], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.3, 0.6, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[94], "Speed", NumberRange.new(2, 6))
  I[94].Texture = tex(assets, "sim:cc_flake")
  I[94].Rate = 0
  I[94].Parent = I[92]
  I[95] = Instance.new("Part"); I[95].Name = "Drift2"
  I[95]:SetAttribute("SimPath", "Drift2")
  soft(I[95], "CFrame", CFrame.new(4, 0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[95], "Size", Vector3.new(1, 1, 1))
  soft(I[95], "Transparency", 1)
  soft(I[95], "Shape", Enum.PartType.Ball)
  I[95].Anchored = true; I[95].CanCollide = false; I[95].CanQuery = false; I[95].CanTouch = false; I[95].CastShadow = false
  I[95].Parent = folder
  I[96] = Instance.new("ParticleEmitter"); I[96].Name = "Snow"
  I[96]:SetAttribute("SimPath", "Drift2.Snow")
  soft(I[96], "Acceleration", Vector3.new(0, 5, 0))
  soft(I[96], "Brightness", 4.5)
  soft(I[96], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[96], "Enabled", true)
  soft(I[96], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[96], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[96], "FlipbookBlendFrames", false)
  soft(I[96], "Lifetime", NumberRange.new(0.45, 0.85))
  soft(I[96], "LightInfluence", 0)
  soft(I[96], "Rate", 0)
  soft(I[96], "Rotation", NumberRange.new(0, 360))
  soft(I[96], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[96], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.3, 1.15, 0.35), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[96], "Speed", NumberRange.new(1, 4))
  I[96].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[96], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[96].Rate = 0
  I[96].Parent = I[95]
  I[97] = Instance.new("ParticleEmitter"); I[97].Name = "Flake"
  I[97]:SetAttribute("SimPath", "Drift2.Flake")
  soft(I[97], "Brightness", 6)
  soft(I[97], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[97], "Enabled", true)
  soft(I[97], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[97], "LightEmission", 0.4)
  soft(I[97], "LightInfluence", 0)
  soft(I[97], "Rate", 0)
  soft(I[97], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[97], "Rotation", NumberRange.new(0, 360))
  soft(I[97], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[97], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.3, 0.6, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[97], "Speed", NumberRange.new(2, 6))
  I[97].Texture = tex(assets, "sim:cc_flake")
  I[97].Rate = 0
  I[97].Parent = I[95]
  I[98] = Instance.new("Part"); I[98].Name = "Pull"
  I[98]:SetAttribute("SimPath", "Pull")
  soft(I[98], "CFrame", CFrame.new(0, 1.9, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[98], "Size", Vector3.new(11.2, 11.2, 11.2))
  soft(I[98], "Transparency", 1)
  soft(I[98], "Shape", Enum.PartType.Ball)
  I[98].Anchored = true; I[98].CanCollide = false; I[98].CanQuery = false; I[98].CanTouch = false; I[98].CastShadow = false
  I[98].Parent = folder
  I[99] = Instance.new("ParticleEmitter"); I[99].Name = "Pull"
  I[99]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[99], "Brightness", 4)
  soft(I[99], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[99], "Enabled", true)
  soft(I[99], "Lifetime", NumberRange.new(0.14, 0.2))
  soft(I[99], "LightEmission", 1)
  soft(I[99], "LightInfluence", 0)
  soft(I[99], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[99], "Rate", 0)
  soft(I[99], "Rotation", NumberRange.new(90, 90))
  soft(I[99], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[99], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[99], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[99], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[99], "Speed", NumberRange.new(22.4, 30.24))
  soft(I[99], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[99].Texture = tex(assets, "sim:spark_needle")
  I[99].Rate = 0
  I[99].Parent = I[98]
  I[100] = Instance.new("Part"); I[100].Name = "White"
  I[100]:SetAttribute("SimPath", "White")
  soft(I[100], "CFrame", CFrame.new(0, 1.9, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[100], "Size", Vector3.new(1, 1, 1))
  soft(I[100], "Transparency", 1)
  I[100].Anchored = true; I[100].CanCollide = false; I[100].CanQuery = false; I[100].CanTouch = false; I[100].CastShadow = false
  I[100].Parent = folder
  I[101] = Instance.new("Attachment"); I[101].Name = "A"
  I[101]:SetAttribute("SimPath", "White.A")
  soft(I[101], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[101].Parent = I[100]
  I[102] = Instance.new("ParticleEmitter"); I[102].Name = "Glow"
  I[102]:SetAttribute("SimPath", "White.A.Glow")
  soft(I[102], "Brightness", 1.6)
  soft(I[102], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))}))
  soft(I[102], "Enabled", true)
  soft(I[102], "Lifetime", NumberRange.new(0.7, 0.7))
  soft(I[102], "LightEmission", 1)
  soft(I[102], "LightInfluence", 0)
  soft(I[102], "Rate", 0)
  soft(I[102], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.9, 4.5, 0), NumberSequenceKeypoint.new(1, 3, 0)}))
  soft(I[102], "Speed", NumberRange.new(0, 0))
  I[102].Texture = tex(assets, "sim:glow_soft")
  soft(I[102], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.8, 0.05, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[102], "ZOffset", 2)
  I[102].Rate = 0
  I[102].Parent = I[101]
  I[103] = Instance.new("Part"); I[103].Name = "Pop"
  I[103]:SetAttribute("SimPath", "Pop")
  soft(I[103], "CFrame", CFrame.new(0, 1.9, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[103], "Size", Vector3.new(2.08, 2.08, 2.08))
  soft(I[103], "Transparency", 1)
  soft(I[103], "Shape", Enum.PartType.Ball)
  I[103].Anchored = true; I[103].CanCollide = false; I[103].CanQuery = false; I[103].CanTouch = false; I[103].CastShadow = false
  I[103].Parent = folder
  I[104] = Instance.new("Attachment"); I[104].Name = "A"
  I[104]:SetAttribute("SimPath", "Pop.A")
  soft(I[104], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[104].Parent = I[103]
  I[105] = Instance.new("ParticleEmitter"); I[105].Name = "Flash"
  I[105]:SetAttribute("SimPath", "Pop.A.Flash")
  soft(I[105], "Brightness", 4)
  soft(I[105], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[105], "Enabled", true)
  soft(I[105], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[105], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[105], "FlipbookStartRandom", true)
  soft(I[105], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[105], "LightEmission", 1)
  soft(I[105], "LightInfluence", 0)
  soft(I[105], "Rate", 0)
  soft(I[105], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.25, 0), NumberSequenceKeypoint.new(1, 5.85, 0)}))
  soft(I[105], "Speed", NumberRange.new(0, 0))
  I[105].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[105], "ZOffset", 6)
  I[105].Rate = 0
  I[105].Parent = I[104]
  I[106] = Instance.new("ParticleEmitter"); I[106].Name = "Star"
  I[106]:SetAttribute("SimPath", "Pop.A.Star")
  soft(I[106], "Brightness", 7)
  soft(I[106], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[106], "Enabled", true)
  soft(I[106], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[106], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[106], "FlipbookBlendFrames", false)
  soft(I[106], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[106], "LightInfluence", 0)
  soft(I[106], "Rate", 0)
  soft(I[106], "Rotation", NumberRange.new(0, 360))
  soft(I[106], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.9, 0), NumberSequenceKeypoint.new(1, 9.75, 0)}))
  soft(I[106], "Speed", NumberRange.new(0, 0))
  I[106].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[106], "ZOffset", 3)
  I[106].Rate = 0
  I[106].Parent = I[104]
  I[107] = Instance.new("ParticleEmitter"); I[107].Name = "Dark"
  I[107]:SetAttribute("SimPath", "Pop.A.Dark")
  soft(I[107], "Brightness", 3)
  soft(I[107], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[107], "Enabled", true)
  soft(I[107], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[107], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[107], "FlipbookBlendFrames", false)
  soft(I[107], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[107], "LightInfluence", 0)
  soft(I[107], "Rate", 0)
  soft(I[107], "Rotation", NumberRange.new(0, 360))
  soft(I[107], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 5.2, 0), NumberSequenceKeypoint.new(1, 11.375, 0)}))
  soft(I[107], "Speed", NumberRange.new(0, 0))
  I[107].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[107], "ZOffset", 0.5)
  I[107].Rate = 0
  I[107].Parent = I[104]
  I[108] = Instance.new("ParticleEmitter"); I[108].Name = "Needles"
  I[108]:SetAttribute("SimPath", "Pop.Needles")
  soft(I[108], "Brightness", 4.5)
  soft(I[108], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[108], "Drag", 5)
  soft(I[108], "Enabled", true)
  soft(I[108], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[108], "LightEmission", 0.5)
  soft(I[108], "LightInfluence", 0)
  soft(I[108], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[108], "Rate", 0)
  soft(I[108], "Rotation", NumberRange.new(90, 90))
  soft(I[108], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[108], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.625, 0.585), NumberSequenceKeypoint.new(0.6, 1.105, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[108], "Speed", NumberRange.new(54.6, 109.2))
  soft(I[108], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[108].Texture = tex(assets, "sim:spark_needle")
  soft(I[108], "ZOffset", 2)
  I[108].Rate = 0
  I[108].Parent = I[103]
  I[109] = Instance.new("ParticleEmitter"); I[109].Name = "Slivers"
  I[109]:SetAttribute("SimPath", "Pop.Slivers")
  soft(I[109], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[109], "Brightness", 6)
  soft(I[109], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[109], "Drag", 2.4)
  soft(I[109], "Enabled", true)
  soft(I[109], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[109], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[109], "FlipbookStartRandom", true)
  soft(I[109], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[109], "LightInfluence", 0)
  soft(I[109], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[109], "Rate", 0)
  soft(I[109], "Rotation", NumberRange.new(90, 90))
  soft(I[109], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[109], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.325, 0), NumberSequenceKeypoint.new(0.12, 1.105, 0.455), NumberSequenceKeypoint.new(0.7, 0.91, 0.325), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[109], "Speed", NumberRange.new(26, 67.6))
  I[109].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[109], "ZOffset", 2.5)
  I[109].Rate = 0
  I[109].Parent = I[103]
  I[110] = Instance.new("ParticleEmitter"); I[110].Name = "Mist"
  I[110]:SetAttribute("SimPath", "Pop.Mist")
  soft(I[110], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[110], "Brightness", 4)
  soft(I[110], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[110], "Drag", 3)
  soft(I[110], "Enabled", true)
  soft(I[110], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[110], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[110], "FlipbookBlendFrames", false)
  soft(I[110], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[110], "LightInfluence", 0.1)
  soft(I[110], "Rate", 0)
  soft(I[110], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[110], "Rotation", NumberRange.new(0, 360))
  soft(I[110], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[110], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.17, 0), NumberSequenceKeypoint.new(1, 3.9, 0.91)}))
  soft(I[110], "Speed", NumberRange.new(7.8, 20.8))
  I[110].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[110], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[110], "ZOffset", -1)
  I[110].Rate = 0
  I[110].Parent = I[103]
  I[111] = Instance.new("Part"); I[111].Name = "PopSky"
  I[111]:SetAttribute("SimPath", "PopSky")
  soft(I[111], "CFrame", CFrame.new(0, 1.9, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[111], "Size", Vector3.new(1, 1, 1))
  soft(I[111], "Transparency", 1)
  I[111].Anchored = true; I[111].CanCollide = false; I[111].CanQuery = false; I[111].CanTouch = false; I[111].CastShadow = false
  I[111].Parent = folder
  I[112] = Instance.new("Attachment"); I[112].Name = "A"
  I[112]:SetAttribute("SimPath", "PopSky.A")
  soft(I[112], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[112].Parent = I[111]
  I[113] = Instance.new("ParticleEmitter"); I[113].Name = "Up"
  I[113]:SetAttribute("SimPath", "PopSky.A.Up")
  soft(I[113], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[113], "Brightness", 6)
  soft(I[113], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[113], "Drag", 1.6)
  soft(I[113], "Enabled", true)
  soft(I[113], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[113], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[113], "FlipbookStartRandom", true)
  soft(I[113], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[113], "LightInfluence", 0)
  soft(I[113], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[113], "Rate", 0)
  soft(I[113], "Rotation", NumberRange.new(90, 90))
  soft(I[113], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.26, 0), NumberSequenceKeypoint.new(0.15, 0.975, 0.39), NumberSequenceKeypoint.new(0.7, 0.715, 0.26), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[113], "Speed", NumberRange.new(44.2, 91))
  soft(I[113], "SpreadAngle", Vector2.new(42, 42))
  I[113].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[113], "ZOffset", 1)
  I[113].Rate = 0
  I[113].Parent = I[112]
  I[114] = Instance.new("ParticleEmitter"); I[114].Name = "Glitter"
  I[114]:SetAttribute("SimPath", "PopSky.A.Glitter")
  soft(I[114], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[114], "Brightness", 4)
  soft(I[114], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[114], "Drag", 1.6)
  soft(I[114], "Enabled", true)
  soft(I[114], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[114], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[114], "FlipbookStartRandom", true)
  soft(I[114], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[114], "LightEmission", 1)
  soft(I[114], "LightInfluence", 0)
  soft(I[114], "Rate", 0)
  soft(I[114], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[114], "Rotation", NumberRange.new(0, 360))
  soft(I[114], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.455, 0.1625), NumberSequenceKeypoint.new(0.7, 0.26, 0.0975), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[114], "Speed", NumberRange.new(18.2, 52))
  soft(I[114], "SpreadAngle", Vector2.new(70, 70))
  I[114].Texture = tex(assets, "sim:impact_star4_2x2")
  I[114].Rate = 0
  I[114].Parent = I[112]
  I[115] = Instance.new("Part"); I[115].Name = "Wave"
  I[115]:SetAttribute("SimPath", "Wave")
  soft(I[115], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[115], "Size", Vector3.new(3.6, 0.1, 3.6))
  soft(I[115], "Transparency", 1)
  I[115].Anchored = true; I[115].CanCollide = false; I[115].CanQuery = false; I[115].CanTouch = false; I[115].CastShadow = false
  I[115].Parent = folder
  I[116] = Instance.new("Attachment"); I[116].Name = "A"
  I[116]:SetAttribute("SimPath", "Wave.A")
  soft(I[116], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[116].Parent = I[115]
  I[117] = Instance.new("ParticleEmitter"); I[117].Name = "Ring0"
  I[117]:SetAttribute("SimPath", "Wave.A.Ring0")
  soft(I[117], "Brightness", 5)
  soft(I[117], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[117], "Enabled", true)
  soft(I[117], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[117], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[117], "FlipbookBlendFrames", false)
  soft(I[117], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[117], "LightEmission", 0.2)
  soft(I[117], "LightInfluence", 0)
  soft(I[117], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[117], "Rate", 0)
  soft(I[117], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(1, 15, 0)}))
  soft(I[117], "Speed", NumberRange.new(0.01, 0.01))
  I[117].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[117], "ZOffset", 0.3)
  I[117].Rate = 0
  I[117].Parent = I[116]
  I[118] = Instance.new("ParticleEmitter"); I[118].Name = "Ring1"
  I[118]:SetAttribute("SimPath", "Wave.A.Ring1")
  soft(I[118], "Brightness", 5)
  soft(I[118], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[118], "Enabled", true)
  soft(I[118], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[118], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[118], "FlipbookBlendFrames", false)
  soft(I[118], "Lifetime", NumberRange.new(0.52, 0.52))
  soft(I[118], "LightEmission", 0.2)
  soft(I[118], "LightInfluence", 0)
  soft(I[118], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[118], "Rate", 0)
  soft(I[118], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(1, 11.7, 0)}))
  soft(I[118], "Speed", NumberRange.new(0.01, 0.01))
  I[118].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[118], "ZOffset", 0.25)
  I[118].Rate = 0
  I[118].Parent = I[116]
  I[119] = Instance.new("ParticleEmitter"); I[119].Name = "Race"
  I[119]:SetAttribute("SimPath", "Wave.Race")
  soft(I[119], "Brightness", 4)
  soft(I[119], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[119], "Drag", 5)
  soft(I[119], "Enabled", true)
  soft(I[119], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[119], "LightEmission", 0.6)
  soft(I[119], "LightInfluence", 0)
  soft(I[119], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[119], "Rate", 0)
  soft(I[119], "Rotation", NumberRange.new(90, 90))
  soft(I[119], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[119], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[119], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.92, 0.72), NumberSequenceKeypoint.new(0.5, 1.44, 0.48), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[119], "Speed", NumberRange.new(36, 79.2))
  soft(I[119], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[119].Texture = tex(assets, "sim:spark_needle")
  I[119].Rate = 0
  I[119].Parent = I[115]
  I[120] = Instance.new("Part"); I[120].Name = "WaveSnow"
  I[120]:SetAttribute("SimPath", "WaveSnow")
  soft(I[120], "CFrame", CFrame.new(0, 2.76, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[120], "Size", Vector3.new(6, 0.5, 6))
  soft(I[120], "Transparency", 1)
  I[120].Anchored = true; I[120].CanCollide = false; I[120].CanQuery = false; I[120].CanTouch = false; I[120].CastShadow = false
  I[120].Parent = folder
  I[121] = Instance.new("ParticleEmitter"); I[121].Name = "Puffs"
  I[121]:SetAttribute("SimPath", "WaveSnow.Puffs")
  soft(I[121], "Acceleration", Vector3.new(0, 3, 0))
  soft(I[121], "Brightness", 4.5)
  soft(I[121], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[121], "Drag", 3)
  soft(I[121], "Enabled", true)
  soft(I[121], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[121], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[121], "FlipbookBlendFrames", false)
  soft(I[121], "Lifetime", NumberRange.new(0.55, 1))
  soft(I[121], "LightInfluence", 0)
  soft(I[121], "Rate", 0)
  soft(I[121], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[121], "Rotation", NumberRange.new(0, 360))
  soft(I[121], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[121], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[121], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0.24), NumberSequenceKeypoint.new(0.3, 2.04, 0.6), NumberSequenceKeypoint.new(0.6, 1.68, 0.48), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[121], "Speed", NumberRange.new(21.6, 38.4))
  I[121].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[121], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[121].Rate = 0
  I[121].Parent = I[120]
  I[122] = meshPart(assets, "sim:dome"); I[122].Name = "WaveDome"
  I[122]:SetAttribute("SimPath", "WaveDome")
  soft(I[122], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[122], "Size", Vector3.new(2, 1, 2))
  soft(I[122], "Color", Color3.new(1, 1, 1))
  soft(I[122], "Material", Enum.Material.SmoothPlastic)
  soft(I[122], "Transparency", 1)
  pcall(function() I[122].DoubleSided = true end)
  I[122].Anchored = true; I[122].CanCollide = false; I[122].CanQuery = false; I[122].CanTouch = false; I[122].CastShadow = false
  I[122].Parent = folder
  I[123] = Instance.new("SurfaceAppearance"); I[123].Name = "Look"
  I[123]:SetAttribute("SimPath", "WaveDome.Look")
  soft(I[123], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[123], "Color", Color3.new(0.16, 0.68, 1))
  I[123].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[123], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[123], "EmissiveStrength", 2.2)
  soft(I[123], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[123].Parent = I[122]
  I[124] = Instance.new("Part"); I[124].Name = "Shell"
  I[124]:SetAttribute("SimPath", "Shell")
  soft(I[124], "CFrame", CFrame.new(0, 1.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[124], "Size", Vector3.new(4, 3.4, 4))
  soft(I[124], "Transparency", 1)
  I[124].Anchored = true; I[124].CanCollide = false; I[124].CanQuery = false; I[124].CanTouch = false; I[124].CastShadow = false
  I[124].Parent = folder
  I[125] = Instance.new("ParticleEmitter"); I[125].Name = "Slivers"
  I[125]:SetAttribute("SimPath", "Shell.Slivers")
  soft(I[125], "Acceleration", Vector3.new(0, -46, 0))
  soft(I[125], "Brightness", 6)
  soft(I[125], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[125], "Drag", 1.8)
  soft(I[125], "Enabled", true)
  soft(I[125], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[125], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[125], "FlipbookStartRandom", true)
  soft(I[125], "Lifetime", NumberRange.new(0.5, 1))
  soft(I[125], "LightInfluence", 0)
  soft(I[125], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[125], "Rate", 0)
  soft(I[125], "Rotation", NumberRange.new(90, 90))
  soft(I[125], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[125], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.825, 0.33), NumberSequenceKeypoint.new(0.7, 0.605, 0.22), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[125], "Speed", NumberRange.new(16, 46))
  soft(I[125], "SpreadAngle", Vector2.new(60, 60))
  I[125].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[125], "ZOffset", 1)
  I[125].Rate = 0
  I[125].Parent = I[124]
  I[126] = Instance.new("ParticleEmitter"); I[126].Name = "Powder"
  I[126]:SetAttribute("SimPath", "Shell.Powder")
  soft(I[126], "Brightness", 4.5)
  soft(I[126], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[126], "Drag", 2)
  soft(I[126], "Enabled", true)
  soft(I[126], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[126], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[126], "FlipbookBlendFrames", false)
  soft(I[126], "Lifetime", NumberRange.new(0.45, 0.8))
  soft(I[126], "LightInfluence", 0)
  soft(I[126], "Rate", 0)
  soft(I[126], "Rotation", NumberRange.new(0, 360))
  soft(I[126], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[126], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55, 0), NumberSequenceKeypoint.new(0.3, 1.87, 0.55), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[126], "Speed", NumberRange.new(3, 9))
  I[126].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[126], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.1, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  I[126].Rate = 0
  I[126].Parent = I[124]
  I[127] = Instance.new("ParticleEmitter"); I[127].Name = "Glint"
  I[127]:SetAttribute("SimPath", "Shell.Glint")
  soft(I[127], "Brightness", 4)
  soft(I[127], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[127], "Enabled", true)
  soft(I[127], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[127], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[127], "FlipbookStartRandom", true)
  soft(I[127], "Lifetime", NumberRange.new(0.12, 0.3))
  soft(I[127], "LightEmission", 1)
  soft(I[127], "LightInfluence", 0)
  soft(I[127], "Rate", 0)
  soft(I[127], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[127], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.43, 0.44), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[127], "Speed", NumberRange.new(0.1, 0.1))
  I[127].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[127], "ZOffset", 4)
  I[127].Rate = 0
  I[127].Parent = I[124]
  I[128] = meshPart(assets, "sim:cc_chunk_2"); I[128].Name = "ShellBit0"
  I[128]:SetAttribute("SimPath", "ShellBit0")
  soft(I[128], "CFrame", CFrame.new(0.5374, 1.3939, -0.4982, -0.088, 0, -0.9961, 0.8558, 0.5117, -0.0756, 0.5097, -0.8591, -0.0451))
  soft(I[128], "Size", Vector3.new(1.0855, 1.4625, 1.0036))
  soft(I[128], "Color", Color3.new(1, 1, 1))
  soft(I[128], "Material", Enum.Material.SmoothPlastic)
  soft(I[128], "Transparency", 1)
  pcall(function() I[128].DoubleSided = true end)
  I[128].Anchored = true; I[128].CanCollide = false; I[128].CanQuery = false; I[128].CanTouch = false; I[128].CastShadow = false
  I[128].Parent = folder
  I[129] = Instance.new("SurfaceAppearance"); I[129].Name = "Look"
  I[129]:SetAttribute("SimPath", "ShellBit0.Look")
  soft(I[129], "Color", Color3.new(1.0174, 0.927, 1.0015))
  I[129].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[129], tex(assets, "sim:cc_ice__em"))
  soft(I[129], "EmissiveStrength", 1.1)
  soft(I[129], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[129].Parent = I[128]
  I[130] = meshPart(assets, "sim:cc_chunk_0"); I[130].Name = "ShellBit1"
  I[130]:SetAttribute("SimPath", "ShellBit1")
  soft(I[130], "CFrame", CFrame.new(-0.0662, 1.5209, -0.5569, -0.9758, 0, 0.2188, 0.0375, 0.9852, 0.1674, -0.2155, 0.1716, -0.9613))
  soft(I[130], "Size", Vector3.new(0.6788, 1.0922, 0.6153))
  soft(I[130], "Color", Color3.new(1, 1, 1))
  soft(I[130], "Material", Enum.Material.SmoothPlastic)
  soft(I[130], "Transparency", 1)
  pcall(function() I[130].DoubleSided = true end)
  I[130].Anchored = true; I[130].CanCollide = false; I[130].CanQuery = false; I[130].CanTouch = false; I[130].CastShadow = false
  I[130].Parent = folder
  I[131] = Instance.new("SurfaceAppearance"); I[131].Name = "Look"
  I[131]:SetAttribute("SimPath", "ShellBit1.Look")
  soft(I[131], "Color", Color3.new(0.9296, 0.945, 1.0729))
  I[131].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[131], tex(assets, "sim:cc_ice__em"))
  soft(I[131], "EmissiveStrength", 1.1)
  soft(I[131], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[131].Parent = I[130]
  I[132] = meshPart(assets, "sim:cc_chunk_1"); I[132].Name = "ShellBit2"
  I[132]:SetAttribute("SimPath", "ShellBit2")
  soft(I[132], "CFrame", CFrame.new(-0.3818, 1.8961, 0.3561, 0.8327, 0, -0.5538, 0.5511, -0.0979, 0.8287, -0.0542, -0.9952, -0.0815))
  soft(I[132], "Size", Vector3.new(0.7789, 1.2106, 0.5992))
  soft(I[132], "Color", Color3.new(1, 1, 1))
  soft(I[132], "Material", Enum.Material.SmoothPlastic)
  soft(I[132], "Transparency", 1)
  pcall(function() I[132].DoubleSided = true end)
  I[132].Anchored = true; I[132].CanCollide = false; I[132].CanQuery = false; I[132].CanTouch = false; I[132].CastShadow = false
  I[132].Parent = folder
  I[133] = Instance.new("SurfaceAppearance"); I[133].Name = "Look"
  I[133]:SetAttribute("SimPath", "ShellBit2.Look")
  soft(I[133], "Color", Color3.new(1.0407, 1.0474, 0.9384))
  I[133].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[133], tex(assets, "sim:cc_ice__em"))
  soft(I[133], "EmissiveStrength", 1.1)
  soft(I[133], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[133].Parent = I[132]
  I[134] = meshPart(assets, "sim:cc_chunk_2"); I[134].Name = "ShellBit3"
  I[134]:SetAttribute("SimPath", "ShellBit3")
  soft(I[134], "CFrame", CFrame.new(0.001, 1.8589, -0.1753, 0.8079, 0, -0.5893, 0.3956, 0.7411, 0.5424, 0.4367, -0.6714, 0.5988))
  soft(I[134], "Size", Vector3.new(1.0648, 1.4347, 0.9845))
  soft(I[134], "Color", Color3.new(1, 1, 1))
  soft(I[134], "Material", Enum.Material.SmoothPlastic)
  soft(I[134], "Transparency", 1)
  pcall(function() I[134].DoubleSided = true end)
  I[134].Anchored = true; I[134].CanCollide = false; I[134].CanQuery = false; I[134].CanTouch = false; I[134].CastShadow = false
  I[134].Parent = folder
  I[135] = Instance.new("SurfaceAppearance"); I[135].Name = "Look"
  I[135]:SetAttribute("SimPath", "ShellBit3.Look")
  soft(I[135], "Color", Color3.new(0.9653, 0.9919, 1.0801))
  I[135].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[135], tex(assets, "sim:cc_ice__em"))
  soft(I[135], "EmissiveStrength", 1.1)
  soft(I[135], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[135].Parent = I[134]
  I[136] = meshPart(assets, "sim:cc_chunk_0"); I[136].Name = "ShellBit4"
  I[136]:SetAttribute("SimPath", "ShellBit4")
  soft(I[136], "CFrame", CFrame.new(-0.2285, 1.9344, 0.2474, -0.9938, 0, -0.1113, 0.003, -0.9996, -0.0265, -0.1112, -0.0267, 0.9934))
  soft(I[136], "Size", Vector3.new(0.8812, 1.4178, 0.7988))
  soft(I[136], "Color", Color3.new(1, 1, 1))
  soft(I[136], "Material", Enum.Material.SmoothPlastic)
  soft(I[136], "Transparency", 1)
  pcall(function() I[136].DoubleSided = true end)
  I[136].Anchored = true; I[136].CanCollide = false; I[136].CanQuery = false; I[136].CanTouch = false; I[136].CastShadow = false
  I[136].Parent = folder
  I[137] = Instance.new("SurfaceAppearance"); I[137].Name = "Look"
  I[137]:SetAttribute("SimPath", "ShellBit4.Look")
  soft(I[137], "Color", Color3.new(1.0129, 0.997, 0.928))
  I[137].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[137], tex(assets, "sim:cc_ice__em"))
  soft(I[137], "EmissiveStrength", 1.1)
  soft(I[137], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[137].Parent = I[136]
  I[138] = meshPart(assets, "sim:cc_chunk_1"); I[138].Name = "ShellBit5"
  I[138]:SetAttribute("SimPath", "ShellBit5")
  soft(I[138], "CFrame", CFrame.new(0.2937, 1.3953, 0.1835, 0.1464, 0, 0.9892, 0.9788, -0.1446, -0.1449, 0.1431, 0.9895, -0.0212))
  soft(I[138], "Size", Vector3.new(0.5027, 0.7812, 0.3866))
  soft(I[138], "Color", Color3.new(1, 1, 1))
  soft(I[138], "Material", Enum.Material.SmoothPlastic)
  soft(I[138], "Transparency", 1)
  pcall(function() I[138].DoubleSided = true end)
  I[138].Anchored = true; I[138].CanCollide = false; I[138].CanQuery = false; I[138].CanTouch = false; I[138].CastShadow = false
  I[138].Parent = folder
  I[139] = Instance.new("SurfaceAppearance"); I[139].Name = "Look"
  I[139]:SetAttribute("SimPath", "ShellBit5.Look")
  soft(I[139], "Color", Color3.new(1.0689, 0.8766, 0.9806))
  I[139].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[139], tex(assets, "sim:cc_ice__em"))
  soft(I[139], "EmissiveStrength", 1.1)
  soft(I[139], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[139].Parent = I[138]
  I[140] = meshPart(assets, "sim:cc_chunk_2"); I[140].Name = "ShellBit6"
  I[140]:SetAttribute("SimPath", "ShellBit6")
  soft(I[140], "CFrame", CFrame.new(0.2073, 1.4097, 0.5455, -0.1289, 0, -0.9917, -0.1572, 0.9873, 0.0204, 0.9791, 0.1586, -0.1273))
  soft(I[140], "Size", Vector3.new(0.5676, 0.7647, 0.5248))
  soft(I[140], "Color", Color3.new(1, 1, 1))
  soft(I[140], "Material", Enum.Material.SmoothPlastic)
  soft(I[140], "Transparency", 1)
  pcall(function() I[140].DoubleSided = true end)
  I[140].Anchored = true; I[140].CanCollide = false; I[140].CanQuery = false; I[140].CanTouch = false; I[140].CastShadow = false
  I[140].Parent = folder
  I[141] = Instance.new("SurfaceAppearance"); I[141].Name = "Look"
  I[141]:SetAttribute("SimPath", "ShellBit6.Look")
  soft(I[141], "Color", Color3.new(0.8553, 0.9139, 1.0533))
  I[141].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[141], tex(assets, "sim:cc_ice__em"))
  soft(I[141], "EmissiveStrength", 1.1)
  soft(I[141], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[141].Parent = I[140]
  I[142] = meshPart(assets, "sim:cc_chunk_0"); I[142].Name = "ShellBit7"
  I[142]:SetAttribute("SimPath", "ShellBit7")
  soft(I[142], "CFrame", CFrame.new(0.1383, 1.8055, -0.4643, 0.9813, 0, 0.1924, 0.1642, -0.521, -0.8376, 0.1002, 0.8536, -0.5112))
  soft(I[142], "Size", Vector3.new(0.5686, 0.9149, 0.5154))
  soft(I[142], "Color", Color3.new(1, 1, 1))
  soft(I[142], "Material", Enum.Material.SmoothPlastic)
  soft(I[142], "Transparency", 1)
  pcall(function() I[142].DoubleSided = true end)
  I[142].Anchored = true; I[142].CanCollide = false; I[142].CanQuery = false; I[142].CanTouch = false; I[142].CastShadow = false
  I[142].Parent = folder
  I[143] = Instance.new("SurfaceAppearance"); I[143].Name = "Look"
  I[143]:SetAttribute("SimPath", "ShellBit7.Look")
  soft(I[143], "Color", Color3.new(0.9622, 1.0415, 1.035))
  I[143].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[143], tex(assets, "sim:cc_ice__em"))
  soft(I[143], "EmissiveStrength", 1.1)
  soft(I[143], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[143].Parent = I[142]
  I[144] = meshPart(assets, "sim:cc_chunk_1"); I[144].Name = "ShellBit8"
  I[144]:SetAttribute("SimPath", "ShellBit8")
  soft(I[144], "CFrame", CFrame.new(-0.0626, 1.8849, -0.447, -0.7822, 0, 0.623, -0.317, -0.8609, -0.398, 0.5363, -0.5088, 0.6734))
  soft(I[144], "Size", Vector3.new(0.4516, 0.7018, 0.3473))
  soft(I[144], "Color", Color3.new(1, 1, 1))
  soft(I[144], "Material", Enum.Material.SmoothPlastic)
  soft(I[144], "Transparency", 1)
  pcall(function() I[144].DoubleSided = true end)
  I[144].Anchored = true; I[144].CanCollide = false; I[144].CanQuery = false; I[144].CanTouch = false; I[144].CastShadow = false
  I[144].Parent = folder
  I[145] = Instance.new("SurfaceAppearance"); I[145].Name = "Look"
  I[145]:SetAttribute("SimPath", "ShellBit8.Look")
  soft(I[145], "Color", Color3.new(0.9787, 0.886, 1.0899))
  I[145].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[145], tex(assets, "sim:cc_ice__em"))
  soft(I[145], "EmissiveStrength", 1.1)
  soft(I[145], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[145].Parent = I[144]
  I[146] = meshPart(assets, "sim:cc_chunk_2"); I[146].Name = "ShellBit9"
  I[146]:SetAttribute("SimPath", "ShellBit9")
  soft(I[146], "CFrame", CFrame.new(-0.485, 1.741, 0.0099, 0.9156, 0, -0.4022, 0.0417, 0.9946, 0.0949, 0.4, -0.1037, 0.9106))
  soft(I[146], "Size", Vector3.new(0.5605, 0.7552, 0.5182))
  soft(I[146], "Color", Color3.new(1, 1, 1))
  soft(I[146], "Material", Enum.Material.SmoothPlastic)
  soft(I[146], "Transparency", 1)
  pcall(function() I[146].DoubleSided = true end)
  I[146].Anchored = true; I[146].CanCollide = false; I[146].CanQuery = false; I[146].CanTouch = false; I[146].CastShadow = false
  I[146].Parent = folder
  I[147] = Instance.new("SurfaceAppearance"); I[147].Name = "Look"
  I[147]:SetAttribute("SimPath", "ShellBit9.Look")
  soft(I[147], "Color", Color3.new(1.0986, 0.9081, 0.9612))
  I[147].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[147], tex(assets, "sim:cc_ice__em"))
  soft(I[147], "EmissiveStrength", 1.1)
  soft(I[147], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[147].Parent = I[146]
  I[148] = meshPart(assets, "sim:cc_chunk_0"); I[148].Name = "ShellBit10"
  I[148]:SetAttribute("SimPath", "ShellBit10")
  soft(I[148], "CFrame", CFrame.new(-0.5574, 1.6052, -0.4666, 0.0574, 0, 0.9984, -0.9848, -0.1641, 0.0566, 0.1638, -0.9864, -0.0094))
  soft(I[148], "Size", Vector3.new(0.3816, 0.6139, 0.3459))
  soft(I[148], "Color", Color3.new(1, 1, 1))
  soft(I[148], "Material", Enum.Material.SmoothPlastic)
  soft(I[148], "Transparency", 1)
  pcall(function() I[148].DoubleSided = true end)
  I[148].Anchored = true; I[148].CanCollide = false; I[148].CanQuery = false; I[148].CanTouch = false; I[148].CastShadow = false
  I[148].Parent = folder
  I[149] = Instance.new("SurfaceAppearance"); I[149].Name = "Look"
  I[149]:SetAttribute("SimPath", "ShellBit10.Look")
  soft(I[149], "Color", Color3.new(0.8749, 0.8954, 0.9079))
  I[149].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[149], tex(assets, "sim:cc_ice__em"))
  soft(I[149], "EmissiveStrength", 1.1)
  soft(I[149], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[149].Parent = I[148]
  I[150] = meshPart(assets, "sim:cc_chunk_1"); I[150].Name = "ShellBit11"
  I[150]:SetAttribute("SimPath", "ShellBit11")
  soft(I[150], "CFrame", CFrame.new(-0.0795, 1.6669, 0.0973, -0.8702, 0, 0.4926, 0.1559, 0.9486, 0.2753, -0.4673, 0.3164, -0.8255))
  soft(I[150], "Size", Vector3.new(0.8101, 1.259, 0.6231))
  soft(I[150], "Color", Color3.new(1, 1, 1))
  soft(I[150], "Material", Enum.Material.SmoothPlastic)
  soft(I[150], "Transparency", 1)
  pcall(function() I[150].DoubleSided = true end)
  I[150].Anchored = true; I[150].CanCollide = false; I[150].CanQuery = false; I[150].CanTouch = false; I[150].CastShadow = false
  I[150].Parent = folder
  I[151] = Instance.new("SurfaceAppearance"); I[151].Name = "Look"
  I[151]:SetAttribute("SimPath", "ShellBit11.Look")
  soft(I[151], "Color", Color3.new(0.9813, 0.8953, 0.8734))
  I[151].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[151], tex(assets, "sim:cc_ice__em"))
  soft(I[151], "EmissiveStrength", 1.1)
  soft(I[151], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[151].Parent = I[150]
  I[152] = meshPart(assets, "sim:plane"); I[152].Name = "Sign0"
  I[152]:SetAttribute("SimPath", "Sign0")
  soft(I[152], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[152], "Size", Vector3.new(1.44, 0.05, 1.44))
  soft(I[152], "Color", Color3.new(1, 1, 1))
  soft(I[152], "Material", Enum.Material.SmoothPlastic)
  soft(I[152], "Transparency", 1)
  pcall(function() I[152].DoubleSided = true end)
  I[152].Anchored = true; I[152].CanCollide = false; I[152].CanQuery = false; I[152].CanTouch = false; I[152].CastShadow = false
  I[152].Parent = folder
  I[153] = Instance.new("SurfaceAppearance"); I[153].Name = "Look"
  I[153]:SetAttribute("SimPath", "Sign0.Look")
  soft(I[153], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[153], "Color", Color3.new(0.16, 0.68, 1))
  I[153].ColorMap = tex(assets, "sim:cc_sign")
  emissiveMask(I[153], tex(assets, "sim:cc_sign__em"))
  soft(I[153], "EmissiveStrength", 2)
  soft(I[153], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[153].Parent = I[152]
  I[154] = meshPart(assets, "sim:plane"); I[154].Name = "Sign1"
  I[154]:SetAttribute("SimPath", "Sign1")
  soft(I[154], "CFrame", CFrame.new(0, 0.33, 0, 0.866, 0, 0.5, 0, 1, 0, -0.5, 0, 0.866))
  soft(I[154], "Size", Vector3.new(0.864, 0.05, 0.864))
  soft(I[154], "Color", Color3.new(1, 1, 1))
  soft(I[154], "Material", Enum.Material.SmoothPlastic)
  soft(I[154], "Transparency", 1)
  pcall(function() I[154].DoubleSided = true end)
  I[154].Anchored = true; I[154].CanCollide = false; I[154].CanQuery = false; I[154].CanTouch = false; I[154].CastShadow = false
  I[154].Parent = folder
  I[155] = Instance.new("SurfaceAppearance"); I[155].Name = "Look"
  I[155]:SetAttribute("SimPath", "Sign1.Look")
  soft(I[155], "AlphaMode", Enum.AlphaMode.Transparency)
  I[155].ColorMap = tex(assets, "sim:cc_sign")
  emissiveMask(I[155], tex(assets, "sim:cc_sign__em"))
  soft(I[155], "EmissiveStrength", 2.4)
  I[155].Parent = I[154]
  I[156] = meshPart(assets, "sim:plane"); I[156].Name = "Sign2"
  I[156]:SetAttribute("SimPath", "Sign2")
  soft(I[156], "CFrame", CFrame.new(0, 0.36, 0, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5))
  soft(I[156], "Size", Vector3.new(1.728, 0.05, 1.728))
  soft(I[156], "Color", Color3.new(1, 1, 1))
  soft(I[156], "Material", Enum.Material.SmoothPlastic)
  soft(I[156], "Transparency", 1)
  pcall(function() I[156].DoubleSided = true end)
  I[156].Anchored = true; I[156].CanCollide = false; I[156].CanQuery = false; I[156].CanTouch = false; I[156].CastShadow = false
  I[156].Parent = folder
  I[157] = Instance.new("SurfaceAppearance"); I[157].Name = "Look"
  I[157]:SetAttribute("SimPath", "Sign2.Look")
  soft(I[157], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[157], "Color", Color3.new(0.05, 0.3, 1))
  I[157].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[157], tex(assets, "sim:glow_falloff__em"))
  soft(I[157], "EmissiveStrength", 1.6)
  soft(I[157], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[157].Parent = I[156]
  I[158] = meshPart(assets, "sim:cc_spike_0"); I[158].Name = "Big0"
  I[158]:SetAttribute("SimPath", "Big0")
  soft(I[158], "CFrame", CFrame.new(-2.1649, -3.4171, 2.5062, 0.5844, -0.2095, 0.7839, 0.0251, 0.9703, 0.2406, -0.8111, -0.121, 0.5723))
  soft(I[158], "Size", Vector3.new(2.877, 6.167, 3.122))
  soft(I[158], "Color", Color3.new(1, 1, 1))
  soft(I[158], "Material", Enum.Material.SmoothPlastic)
  soft(I[158], "Transparency", 1)
  pcall(function() I[158].DoubleSided = true end)
  I[158].Anchored = true; I[158].CanCollide = false; I[158].CanQuery = false; I[158].CanTouch = false; I[158].CastShadow = false
  I[158].Parent = folder
  I[159] = Instance.new("SurfaceAppearance"); I[159].Name = "Look"
  I[159]:SetAttribute("SimPath", "Big0.Look")
  soft(I[159], "Color", Color3.new(0.86, 0.93, 1))
  I[159].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[159], tex(assets, "sim:cc_ice__em"))
  soft(I[159], "EmissiveStrength", 0.22)
  soft(I[159], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[159].Parent = I[158]
  I[160] = meshPart(assets, "sim:cc_spike_0"); I[160].Name = "Big0Glow"
  I[160]:SetAttribute("SimPath", "Big0Glow")
  soft(I[160], "CFrame", CFrame.new(-2.1649, -3.4171, 2.5062, 0.5844, -0.2095, 0.7839, 0.0251, 0.9703, 0.2406, -0.8111, -0.121, 0.5723))
  soft(I[160], "Size", Vector3.new(3.0208, 6.4754, 3.2781))
  soft(I[160], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[160], "Material", Enum.Material.Neon)
  soft(I[160], "Transparency", 1)
  pcall(function() I[160].DoubleSided = true end)
  I[160].Anchored = true; I[160].CanCollide = false; I[160].CanQuery = false; I[160].CanTouch = false; I[160].CastShadow = false
  I[160].Parent = folder
  I[161] = Instance.new("Part"); I[161].Name = "Click0"
  I[161]:SetAttribute("SimPath", "Click0")
  soft(I[161], "CFrame", CFrame.new(-2.9, 3.36, 1.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[161], "Size", Vector3.new(0.8, 0.8, 0.8))
  soft(I[161], "Transparency", 1)
  soft(I[161], "Shape", Enum.PartType.Ball)
  I[161].Anchored = true; I[161].CanCollide = false; I[161].CanQuery = false; I[161].CanTouch = false; I[161].CastShadow = false
  I[161].Parent = folder
  I[162] = Instance.new("Attachment"); I[162].Name = "A"
  I[162]:SetAttribute("SimPath", "Click0.A")
  soft(I[162], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[162].Parent = I[161]
  I[163] = Instance.new("ParticleEmitter"); I[163].Name = "Flash"
  I[163]:SetAttribute("SimPath", "Click0.A.Flash")
  soft(I[163], "Brightness", 4)
  soft(I[163], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[163], "Enabled", true)
  soft(I[163], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[163], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[163], "FlipbookStartRandom", true)
  soft(I[163], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[163], "LightEmission", 1)
  soft(I[163], "LightInfluence", 0)
  soft(I[163], "Rate", 0)
  soft(I[163], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.25, 0), NumberSequenceKeypoint.new(1, 2.25, 0)}))
  soft(I[163], "Speed", NumberRange.new(0, 0))
  I[163].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[163], "ZOffset", 6)
  I[163].Rate = 0
  I[163].Parent = I[162]
  I[164] = Instance.new("ParticleEmitter"); I[164].Name = "Star"
  I[164]:SetAttribute("SimPath", "Click0.A.Star")
  soft(I[164], "Brightness", 7)
  soft(I[164], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[164], "Enabled", true)
  soft(I[164], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[164], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[164], "FlipbookBlendFrames", false)
  soft(I[164], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[164], "LightInfluence", 0)
  soft(I[164], "Rate", 0)
  soft(I[164], "Rotation", NumberRange.new(0, 360))
  soft(I[164], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 3.75, 0)}))
  soft(I[164], "Speed", NumberRange.new(0, 0))
  I[164].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[164], "ZOffset", 3)
  I[164].Rate = 0
  I[164].Parent = I[162]
  I[165] = Instance.new("ParticleEmitter"); I[165].Name = "Dark"
  I[165]:SetAttribute("SimPath", "Click0.A.Dark")
  soft(I[165], "Brightness", 3)
  soft(I[165], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[165], "Enabled", true)
  soft(I[165], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[165], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[165], "FlipbookBlendFrames", false)
  soft(I[165], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[165], "LightInfluence", 0)
  soft(I[165], "Rate", 0)
  soft(I[165], "Rotation", NumberRange.new(0, 360))
  soft(I[165], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(1, 4.375, 0)}))
  soft(I[165], "Speed", NumberRange.new(0, 0))
  I[165].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[165], "ZOffset", 0.5)
  I[165].Rate = 0
  I[165].Parent = I[162]
  I[166] = Instance.new("ParticleEmitter"); I[166].Name = "Needles"
  I[166]:SetAttribute("SimPath", "Click0.Needles")
  soft(I[166], "Brightness", 4.5)
  soft(I[166], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[166], "Drag", 5)
  soft(I[166], "Enabled", true)
  soft(I[166], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[166], "LightEmission", 0.5)
  soft(I[166], "LightInfluence", 0)
  soft(I[166], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[166], "Rate", 0)
  soft(I[166], "Rotation", NumberRange.new(90, 90))
  soft(I[166], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[166], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.625, 0.225), NumberSequenceKeypoint.new(0.6, 0.425, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[166], "Speed", NumberRange.new(21, 42))
  soft(I[166], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[166].Texture = tex(assets, "sim:spark_needle")
  soft(I[166], "ZOffset", 2)
  I[166].Rate = 0
  I[166].Parent = I[161]
  I[167] = Instance.new("ParticleEmitter"); I[167].Name = "Slivers"
  I[167]:SetAttribute("SimPath", "Click0.Slivers")
  soft(I[167], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[167], "Brightness", 6)
  soft(I[167], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[167], "Drag", 2.4)
  soft(I[167], "Enabled", true)
  soft(I[167], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[167], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[167], "FlipbookStartRandom", true)
  soft(I[167], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[167], "LightInfluence", 0)
  soft(I[167], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[167], "Rate", 0)
  soft(I[167], "Rotation", NumberRange.new(90, 90))
  soft(I[167], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[167], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.125, 0), NumberSequenceKeypoint.new(0.12, 0.425, 0.175), NumberSequenceKeypoint.new(0.7, 0.35, 0.125), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[167], "Speed", NumberRange.new(10, 26))
  I[167].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[167], "ZOffset", 2.5)
  I[167].Rate = 0
  I[167].Parent = I[161]
  I[168] = Instance.new("ParticleEmitter"); I[168].Name = "Mist"
  I[168]:SetAttribute("SimPath", "Click0.Mist")
  soft(I[168], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[168], "Brightness", 4)
  soft(I[168], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[168], "Drag", 3)
  soft(I[168], "Enabled", true)
  soft(I[168], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[168], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[168], "FlipbookBlendFrames", false)
  soft(I[168], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[168], "LightInfluence", 0.1)
  soft(I[168], "Rate", 0)
  soft(I[168], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[168], "Rotation", NumberRange.new(0, 360))
  soft(I[168], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[168], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(1, 1.5, 0.35)}))
  soft(I[168], "Speed", NumberRange.new(3, 8))
  I[168].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[168], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[168], "ZOffset", -1)
  I[168].Rate = 0
  I[168].Parent = I[161]
  I[169] = Instance.new("Part"); I[169].Name = "Click0Sky"
  I[169]:SetAttribute("SimPath", "Click0Sky")
  soft(I[169], "CFrame", CFrame.new(-2.9, 3.36, 1.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[169], "Size", Vector3.new(1, 1, 1))
  soft(I[169], "Transparency", 1)
  I[169].Anchored = true; I[169].CanCollide = false; I[169].CanQuery = false; I[169].CanTouch = false; I[169].CastShadow = false
  I[169].Parent = folder
  I[170] = Instance.new("Attachment"); I[170].Name = "A"
  I[170]:SetAttribute("SimPath", "Click0Sky.A")
  soft(I[170], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[170].Parent = I[169]
  I[171] = Instance.new("ParticleEmitter"); I[171].Name = "Up"
  I[171]:SetAttribute("SimPath", "Click0Sky.A.Up")
  soft(I[171], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[171], "Brightness", 6)
  soft(I[171], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[171], "Drag", 1.6)
  soft(I[171], "Enabled", true)
  soft(I[171], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[171], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[171], "FlipbookStartRandom", true)
  soft(I[171], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[171], "LightInfluence", 0)
  soft(I[171], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[171], "Rate", 0)
  soft(I[171], "Rotation", NumberRange.new(90, 90))
  soft(I[171], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.15, 0.375, 0.15), NumberSequenceKeypoint.new(0.7, 0.275, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[171], "Speed", NumberRange.new(17, 35))
  soft(I[171], "SpreadAngle", Vector2.new(42, 42))
  I[171].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[171], "ZOffset", 1)
  I[171].Rate = 0
  I[171].Parent = I[170]
  I[172] = Instance.new("ParticleEmitter"); I[172].Name = "Glitter"
  I[172]:SetAttribute("SimPath", "Click0Sky.A.Glitter")
  soft(I[172], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[172], "Brightness", 4)
  soft(I[172], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[172], "Drag", 1.6)
  soft(I[172], "Enabled", true)
  soft(I[172], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[172], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[172], "FlipbookStartRandom", true)
  soft(I[172], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[172], "LightEmission", 1)
  soft(I[172], "LightInfluence", 0)
  soft(I[172], "Rate", 0)
  soft(I[172], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[172], "Rotation", NumberRange.new(0, 360))
  soft(I[172], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.175, 0.0625), NumberSequenceKeypoint.new(0.7, 0.1, 0.0375), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[172], "Speed", NumberRange.new(7, 20))
  soft(I[172], "SpreadAngle", Vector2.new(70, 70))
  I[172].Texture = tex(assets, "sim:impact_star4_2x2")
  I[172].Rate = 0
  I[172].Parent = I[170]
  I[173] = Instance.new("Part"); I[173].Name = "Frost0"
  I[173]:SetAttribute("SimPath", "Frost0")
  soft(I[173], "CFrame", CFrame.new(-1.16, 0.45, 0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[173], "Size", Vector3.new(1.8, 0.1, 1.8))
  soft(I[173], "Transparency", 1)
  I[173].Anchored = true; I[173].CanCollide = false; I[173].CanQuery = false; I[173].CanTouch = false; I[173].CastShadow = false
  I[173].Parent = folder
  I[174] = Instance.new("Attachment"); I[174].Name = "A"
  I[174]:SetAttribute("SimPath", "Frost0.A")
  soft(I[174], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[174].Parent = I[173]
  I[175] = Instance.new("ParticleEmitter"); I[175].Name = "Ring0"
  I[175]:SetAttribute("SimPath", "Frost0.A.Ring0")
  soft(I[175], "Brightness", 5)
  soft(I[175], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[175], "Enabled", true)
  soft(I[175], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[175], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[175], "FlipbookBlendFrames", false)
  soft(I[175], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[175], "LightEmission", 0.2)
  soft(I[175], "LightInfluence", 0)
  soft(I[175], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[175], "Rate", 0)
  soft(I[175], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 7.5, 0)}))
  soft(I[175], "Speed", NumberRange.new(0.01, 0.01))
  I[175].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[175], "ZOffset", 0.3)
  I[175].Rate = 0
  I[175].Parent = I[174]
  I[176] = Instance.new("ParticleEmitter"); I[176].Name = "Race"
  I[176]:SetAttribute("SimPath", "Frost0.Race")
  soft(I[176], "Brightness", 4)
  soft(I[176], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[176], "Drag", 5)
  soft(I[176], "Enabled", true)
  soft(I[176], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[176], "LightEmission", 0.6)
  soft(I[176], "LightInfluence", 0)
  soft(I[176], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[176], "Rate", 0)
  soft(I[176], "Rotation", NumberRange.new(90, 90))
  soft(I[176], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[176], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[176], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.96, 0.36), NumberSequenceKeypoint.new(0.5, 0.72, 0.24), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[176], "Speed", NumberRange.new(18, 39.6))
  soft(I[176], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[176].Texture = tex(assets, "sim:spark_needle")
  I[176].Rate = 0
  I[176].Parent = I[173]
  I[177] = Instance.new("Part"); I[177].Name = "Frost0Snow"
  I[177]:SetAttribute("SimPath", "Frost0Snow")
  soft(I[177], "CFrame", CFrame.new(-1.16, 1.38, 0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[177], "Size", Vector3.new(3, 0.5, 3))
  soft(I[177], "Transparency", 1)
  I[177].Anchored = true; I[177].CanCollide = false; I[177].CanQuery = false; I[177].CanTouch = false; I[177].CastShadow = false
  I[177].Parent = folder
  I[178] = Instance.new("ParticleEmitter"); I[178].Name = "Puffs"
  I[178]:SetAttribute("SimPath", "Frost0Snow.Puffs")
  soft(I[178], "Acceleration", Vector3.new(0, 3, 0))
  soft(I[178], "Brightness", 4.5)
  soft(I[178], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[178], "Drag", 3)
  soft(I[178], "Enabled", true)
  soft(I[178], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[178], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[178], "FlipbookBlendFrames", false)
  soft(I[178], "Lifetime", NumberRange.new(0.55, 1))
  soft(I[178], "LightInfluence", 0)
  soft(I[178], "Rate", 0)
  soft(I[178], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[178], "Rotation", NumberRange.new(0, 360))
  soft(I[178], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[178], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[178], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.12), NumberSequenceKeypoint.new(0.3, 1.02, 0.3), NumberSequenceKeypoint.new(0.6, 0.84, 0.24), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[178], "Speed", NumberRange.new(10.8, 19.2))
  I[178].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[178], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[178].Rate = 0
  I[178].Parent = I[177]
  I[179] = Instance.new("Part"); I[179].Name = "Halo0"
  I[179]:SetAttribute("SimPath", "Halo0")
  soft(I[179], "CFrame", CFrame.new(-2.9, 3.08, 1.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[179], "Size", Vector3.new(1, 1, 1))
  soft(I[179], "Transparency", 1)
  I[179].Anchored = true; I[179].CanCollide = false; I[179].CanQuery = false; I[179].CanTouch = false; I[179].CastShadow = false
  I[179].Parent = folder
  I[180] = Instance.new("Attachment"); I[180].Name = "A"
  I[180]:SetAttribute("SimPath", "Halo0.A")
  soft(I[180], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[180].Parent = I[179]
  I[181] = Instance.new("ParticleEmitter"); I[181].Name = "Ring0"
  I[181]:SetAttribute("SimPath", "Halo0.A.Ring0")
  soft(I[181], "Brightness", 5)
  soft(I[181], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[181], "EmissionDirection", Enum.NormalId.Front)
  soft(I[181], "Enabled", true)
  soft(I[181], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[181], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[181], "FlipbookBlendFrames", false)
  soft(I[181], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[181], "LightEmission", 0.2)
  soft(I[181], "LightInfluence", 0)
  soft(I[181], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[181], "Rate", 0)
  soft(I[181], "Rotation", NumberRange.new(0, 360))
  soft(I[181], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0), NumberSequenceKeypoint.new(0.5, 2.975, 0), NumberSequenceKeypoint.new(1, 3.5, 0)}))
  soft(I[181], "Speed", NumberRange.new(0.01, 0.01))
  I[181].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[181], "ZOffset", 0.5)
  I[181].Rate = 0
  I[181].Parent = I[180]
  I[182] = Instance.new("ParticleEmitter"); I[182].Name = "Ring1"
  I[182]:SetAttribute("SimPath", "Halo0.A.Ring1")
  soft(I[182], "Brightness", 5)
  soft(I[182], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[182], "EmissionDirection", Enum.NormalId.Front)
  soft(I[182], "Enabled", true)
  soft(I[182], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[182], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[182], "FlipbookBlendFrames", false)
  soft(I[182], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[182], "LightEmission", 0.2)
  soft(I[182], "LightInfluence", 0)
  soft(I[182], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[182], "Rate", 0)
  soft(I[182], "Rotation", NumberRange.new(0, 360))
  soft(I[182], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.5, 4.25, 0), NumberSequenceKeypoint.new(1, 5, 0)}))
  soft(I[182], "Speed", NumberRange.new(0.01, 0.01))
  I[182].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[182], "ZOffset", 0.5)
  I[182].Rate = 0
  I[182].Parent = I[180]
  I[183] = Instance.new("Part"); I[183].Name = "Lamp0"
  I[183]:SetAttribute("SimPath", "Lamp0")
  soft(I[183], "CFrame", CFrame.new(-2.9, 4, 2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[183], "Size", Vector3.new(1, 1, 1))
  soft(I[183], "Transparency", 1)
  I[183].Anchored = true; I[183].CanCollide = false; I[183].CanQuery = false; I[183].CanTouch = false; I[183].CastShadow = false
  I[183].Parent = folder
  I[184] = Instance.new("PointLight"); I[184].Name = "L"
  I[184]:SetAttribute("SimPath", "Lamp0.L")
  soft(I[184], "Brightness", 0)
  soft(I[184], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[184], "Enabled", true)
  soft(I[184], "Range", 20)
  I[184].Parent = I[183]
  I[185] = meshPart(assets, "sim:cc_spike_1"); I[185].Name = "Big1"
  I[185]:SetAttribute("SimPath", "Big1")
  soft(I[185], "CFrame", CFrame.new(1.9799, -3.4061, 2.2873, 0.969, 0.2095, -0.1307, -0.1895, 0.9703, 0.1504, 0.1583, -0.121, 0.9799))
  soft(I[185], "Size", Vector3.new(2.167, 6.148, 2.221))
  soft(I[185], "Color", Color3.new(1, 1, 1))
  soft(I[185], "Material", Enum.Material.SmoothPlastic)
  soft(I[185], "Transparency", 1)
  pcall(function() I[185].DoubleSided = true end)
  I[185].Anchored = true; I[185].CanCollide = false; I[185].CanQuery = false; I[185].CanTouch = false; I[185].CastShadow = false
  I[185].Parent = folder
  I[186] = Instance.new("SurfaceAppearance"); I[186].Name = "Look"
  I[186]:SetAttribute("SimPath", "Big1.Look")
  soft(I[186], "Color", Color3.new(0.86, 0.93, 1))
  I[186].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[186], tex(assets, "sim:cc_ice__em"))
  soft(I[186], "EmissiveStrength", 0.22)
  soft(I[186], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[186].Parent = I[185]
  I[187] = meshPart(assets, "sim:cc_spike_1"); I[187].Name = "Big1Glow"
  I[187]:SetAttribute("SimPath", "Big1Glow")
  soft(I[187], "CFrame", CFrame.new(1.9799, -3.4061, 2.2873, 0.969, 0.2095, -0.1307, -0.1895, 0.9703, 0.1504, 0.1583, -0.121, 0.9799))
  soft(I[187], "Size", Vector3.new(2.2754, 6.4554, 2.3321))
  soft(I[187], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[187], "Material", Enum.Material.Neon)
  soft(I[187], "Transparency", 1)
  pcall(function() I[187].DoubleSided = true end)
  I[187].Anchored = true; I[187].CanCollide = false; I[187].CanQuery = false; I[187].CanTouch = false; I[187].CastShadow = false
  I[187].Parent = folder
  I[188] = Instance.new("Part"); I[188].Name = "Click1"
  I[188]:SetAttribute("SimPath", "Click1")
  soft(I[188], "CFrame", CFrame.new(2.9, 3.36, 1.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[188], "Size", Vector3.new(0.96, 0.96, 0.96))
  soft(I[188], "Transparency", 1)
  soft(I[188], "Shape", Enum.PartType.Ball)
  I[188].Anchored = true; I[188].CanCollide = false; I[188].CanQuery = false; I[188].CanTouch = false; I[188].CastShadow = false
  I[188].Parent = folder
  I[189] = Instance.new("Attachment"); I[189].Name = "A"
  I[189]:SetAttribute("SimPath", "Click1.A")
  soft(I[189], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[189].Parent = I[188]
  I[190] = Instance.new("ParticleEmitter"); I[190].Name = "Flash"
  I[190]:SetAttribute("SimPath", "Click1.A.Flash")
  soft(I[190], "Brightness", 4)
  soft(I[190], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[190], "Enabled", true)
  soft(I[190], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[190], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[190], "FlipbookStartRandom", true)
  soft(I[190], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[190], "LightEmission", 1)
  soft(I[190], "LightInfluence", 0)
  soft(I[190], "Rate", 0)
  soft(I[190], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 2.7, 0)}))
  soft(I[190], "Speed", NumberRange.new(0, 0))
  I[190].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[190], "ZOffset", 6)
  I[190].Rate = 0
  I[190].Parent = I[189]
  I[191] = Instance.new("ParticleEmitter"); I[191].Name = "Star"
  I[191]:SetAttribute("SimPath", "Click1.A.Star")
  soft(I[191], "Brightness", 7)
  soft(I[191], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[191], "Enabled", true)
  soft(I[191], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[191], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[191], "FlipbookBlendFrames", false)
  soft(I[191], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[191], "LightInfluence", 0)
  soft(I[191], "Rate", 0)
  soft(I[191], "Rotation", NumberRange.new(0, 360))
  soft(I[191], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[191], "Speed", NumberRange.new(0, 0))
  I[191].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[191], "ZOffset", 3)
  I[191].Rate = 0
  I[191].Parent = I[189]
  I[192] = Instance.new("ParticleEmitter"); I[192].Name = "Dark"
  I[192]:SetAttribute("SimPath", "Click1.A.Dark")
  soft(I[192], "Brightness", 3)
  soft(I[192], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[192], "Enabled", true)
  soft(I[192], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[192], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[192], "FlipbookBlendFrames", false)
  soft(I[192], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[192], "LightInfluence", 0)
  soft(I[192], "Rate", 0)
  soft(I[192], "Rotation", NumberRange.new(0, 360))
  soft(I[192], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.4, 0), NumberSequenceKeypoint.new(1, 5.25, 0)}))
  soft(I[192], "Speed", NumberRange.new(0, 0))
  I[192].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[192], "ZOffset", 0.5)
  I[192].Rate = 0
  I[192].Parent = I[189]
  I[193] = Instance.new("ParticleEmitter"); I[193].Name = "Needles"
  I[193]:SetAttribute("SimPath", "Click1.Needles")
  soft(I[193], "Brightness", 4.5)
  soft(I[193], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[193], "Drag", 5)
  soft(I[193], "Enabled", true)
  soft(I[193], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[193], "LightEmission", 0.5)
  soft(I[193], "LightInfluence", 0)
  soft(I[193], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[193], "Rate", 0)
  soft(I[193], "Rotation", NumberRange.new(90, 90))
  soft(I[193], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[193], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.75, 0.27), NumberSequenceKeypoint.new(0.6, 0.51, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[193], "Speed", NumberRange.new(25.2, 50.4))
  soft(I[193], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[193].Texture = tex(assets, "sim:spark_needle")
  soft(I[193], "ZOffset", 2)
  I[193].Rate = 0
  I[193].Parent = I[188]
  I[194] = Instance.new("ParticleEmitter"); I[194].Name = "Slivers"
  I[194]:SetAttribute("SimPath", "Click1.Slivers")
  soft(I[194], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[194], "Brightness", 6)
  soft(I[194], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[194], "Drag", 2.4)
  soft(I[194], "Enabled", true)
  soft(I[194], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[194], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[194], "FlipbookStartRandom", true)
  soft(I[194], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[194], "LightInfluence", 0)
  soft(I[194], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[194], "Rate", 0)
  soft(I[194], "Rotation", NumberRange.new(90, 90))
  soft(I[194], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[194], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.15, 0), NumberSequenceKeypoint.new(0.12, 0.51, 0.21), NumberSequenceKeypoint.new(0.7, 0.42, 0.15), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[194], "Speed", NumberRange.new(12, 31.2))
  I[194].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[194], "ZOffset", 2.5)
  I[194].Rate = 0
  I[194].Parent = I[188]
  I[195] = Instance.new("ParticleEmitter"); I[195].Name = "Mist"
  I[195]:SetAttribute("SimPath", "Click1.Mist")
  soft(I[195], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[195], "Brightness", 4)
  soft(I[195], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[195], "Drag", 3)
  soft(I[195], "Enabled", true)
  soft(I[195], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[195], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[195], "FlipbookBlendFrames", false)
  soft(I[195], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[195], "LightInfluence", 0.1)
  soft(I[195], "Rate", 0)
  soft(I[195], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[195], "Rotation", NumberRange.new(0, 360))
  soft(I[195], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[195], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.54, 0), NumberSequenceKeypoint.new(1, 1.8, 0.42)}))
  soft(I[195], "Speed", NumberRange.new(3.6, 9.6))
  I[195].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[195], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[195], "ZOffset", -1)
  I[195].Rate = 0
  I[195].Parent = I[188]
  I[196] = Instance.new("Part"); I[196].Name = "Click1Sky"
  I[196]:SetAttribute("SimPath", "Click1Sky")
  soft(I[196], "CFrame", CFrame.new(2.9, 3.36, 1.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[196], "Size", Vector3.new(1, 1, 1))
  soft(I[196], "Transparency", 1)
  I[196].Anchored = true; I[196].CanCollide = false; I[196].CanQuery = false; I[196].CanTouch = false; I[196].CastShadow = false
  I[196].Parent = folder
  I[197] = Instance.new("Attachment"); I[197].Name = "A"
  I[197]:SetAttribute("SimPath", "Click1Sky.A")
  soft(I[197], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[197].Parent = I[196]
  I[198] = Instance.new("ParticleEmitter"); I[198].Name = "Up"
  I[198]:SetAttribute("SimPath", "Click1Sky.A.Up")
  soft(I[198], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[198], "Brightness", 6)
  soft(I[198], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[198], "Drag", 1.6)
  soft(I[198], "Enabled", true)
  soft(I[198], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[198], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[198], "FlipbookStartRandom", true)
  soft(I[198], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[198], "LightInfluence", 0)
  soft(I[198], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[198], "Rate", 0)
  soft(I[198], "Rotation", NumberRange.new(90, 90))
  soft(I[198], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.12, 0), NumberSequenceKeypoint.new(0.15, 0.45, 0.18), NumberSequenceKeypoint.new(0.7, 0.33, 0.12), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[198], "Speed", NumberRange.new(20.4, 42))
  soft(I[198], "SpreadAngle", Vector2.new(42, 42))
  I[198].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[198], "ZOffset", 1)
  I[198].Rate = 0
  I[198].Parent = I[197]
  I[199] = Instance.new("ParticleEmitter"); I[199].Name = "Glitter"
  I[199]:SetAttribute("SimPath", "Click1Sky.A.Glitter")
  soft(I[199], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[199], "Brightness", 4)
  soft(I[199], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[199], "Drag", 1.6)
  soft(I[199], "Enabled", true)
  soft(I[199], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[199], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[199], "FlipbookStartRandom", true)
  soft(I[199], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[199], "LightEmission", 1)
  soft(I[199], "LightInfluence", 0)
  soft(I[199], "Rate", 0)
  soft(I[199], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[199], "Rotation", NumberRange.new(0, 360))
  soft(I[199], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.075), NumberSequenceKeypoint.new(0.7, 0.12, 0.045), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[199], "Speed", NumberRange.new(8.4, 24))
  soft(I[199], "SpreadAngle", Vector2.new(70, 70))
  I[199].Texture = tex(assets, "sim:impact_star4_2x2")
  I[199].Rate = 0
  I[199].Parent = I[197]
  I[200] = Instance.new("Part"); I[200].Name = "Frost1"
  I[200]:SetAttribute("SimPath", "Frost1")
  soft(I[200], "CFrame", CFrame.new(1.16, 0.45, 0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[200], "Size", Vector3.new(2.52, 0.1, 2.52))
  soft(I[200], "Transparency", 1)
  I[200].Anchored = true; I[200].CanCollide = false; I[200].CanQuery = false; I[200].CanTouch = false; I[200].CastShadow = false
  I[200].Parent = folder
  I[201] = Instance.new("Attachment"); I[201].Name = "A"
  I[201]:SetAttribute("SimPath", "Frost1.A")
  soft(I[201], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[201].Parent = I[200]
  I[202] = Instance.new("ParticleEmitter"); I[202].Name = "Ring0"
  I[202]:SetAttribute("SimPath", "Frost1.A.Ring0")
  soft(I[202], "Brightness", 5)
  soft(I[202], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[202], "Enabled", true)
  soft(I[202], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[202], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[202], "FlipbookBlendFrames", false)
  soft(I[202], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[202], "LightEmission", 0.2)
  soft(I[202], "LightInfluence", 0)
  soft(I[202], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[202], "Rate", 0)
  soft(I[202], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.1, 0), NumberSequenceKeypoint.new(1, 10.5, 0)}))
  soft(I[202], "Speed", NumberRange.new(0.01, 0.01))
  I[202].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[202], "ZOffset", 0.3)
  I[202].Rate = 0
  I[202].Parent = I[201]
  I[203] = Instance.new("ParticleEmitter"); I[203].Name = "Race"
  I[203]:SetAttribute("SimPath", "Frost1.Race")
  soft(I[203], "Brightness", 4)
  soft(I[203], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[203], "Drag", 5)
  soft(I[203], "Enabled", true)
  soft(I[203], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[203], "LightEmission", 0.6)
  soft(I[203], "LightInfluence", 0)
  soft(I[203], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[203], "Rate", 0)
  soft(I[203], "Rotation", NumberRange.new(90, 90))
  soft(I[203], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[203], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[203], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.344, 0.504), NumberSequenceKeypoint.new(0.5, 1.008, 0.336), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[203], "Speed", NumberRange.new(25.2, 55.44))
  soft(I[203], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[203].Texture = tex(assets, "sim:spark_needle")
  I[203].Rate = 0
  I[203].Parent = I[200]
  I[204] = Instance.new("Part"); I[204].Name = "Frost1Snow"
  I[204]:SetAttribute("SimPath", "Frost1Snow")
  soft(I[204], "CFrame", CFrame.new(1.16, 1.932, 0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[204], "Size", Vector3.new(4.2, 0.5, 4.2))
  soft(I[204], "Transparency", 1)
  I[204].Anchored = true; I[204].CanCollide = false; I[204].CanQuery = false; I[204].CanTouch = false; I[204].CastShadow = false
  I[204].Parent = folder
  I[205] = Instance.new("ParticleEmitter"); I[205].Name = "Puffs"
  I[205]:SetAttribute("SimPath", "Frost1Snow.Puffs")
  soft(I[205], "Acceleration", Vector3.new(0, 3, 0))
  soft(I[205], "Brightness", 4.5)
  soft(I[205], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[205], "Drag", 3)
  soft(I[205], "Enabled", true)
  soft(I[205], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[205], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[205], "FlipbookBlendFrames", false)
  soft(I[205], "Lifetime", NumberRange.new(0.55, 1))
  soft(I[205], "LightInfluence", 0)
  soft(I[205], "Rate", 0)
  soft(I[205], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[205], "Rotation", NumberRange.new(0, 360))
  soft(I[205], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[205], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[205], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0.168), NumberSequenceKeypoint.new(0.3, 1.428, 0.42), NumberSequenceKeypoint.new(0.6, 1.176, 0.336), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[205], "Speed", NumberRange.new(15.12, 26.88))
  I[205].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[205], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[205].Rate = 0
  I[205].Parent = I[204]
  I[206] = Instance.new("Part"); I[206].Name = "Halo1"
  I[206]:SetAttribute("SimPath", "Halo1")
  soft(I[206], "CFrame", CFrame.new(2.9, 3.08, 1.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[206], "Size", Vector3.new(1, 1, 1))
  soft(I[206], "Transparency", 1)
  I[206].Anchored = true; I[206].CanCollide = false; I[206].CanQuery = false; I[206].CanTouch = false; I[206].CastShadow = false
  I[206].Parent = folder
  I[207] = Instance.new("Attachment"); I[207].Name = "A"
  I[207]:SetAttribute("SimPath", "Halo1.A")
  soft(I[207], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[207].Parent = I[206]
  I[208] = Instance.new("ParticleEmitter"); I[208].Name = "Ring0"
  I[208]:SetAttribute("SimPath", "Halo1.A.Ring0")
  soft(I[208], "Brightness", 5)
  soft(I[208], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[208], "EmissionDirection", Enum.NormalId.Front)
  soft(I[208], "Enabled", true)
  soft(I[208], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[208], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[208], "FlipbookBlendFrames", false)
  soft(I[208], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[208], "LightEmission", 0.2)
  soft(I[208], "LightInfluence", 0)
  soft(I[208], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[208], "Rate", 0)
  soft(I[208], "Rotation", NumberRange.new(0, 360))
  soft(I[208], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(0.5, 3.825, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[208], "Speed", NumberRange.new(0.01, 0.01))
  I[208].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[208], "ZOffset", 0.5)
  I[208].Rate = 0
  I[208].Parent = I[207]
  I[209] = Instance.new("ParticleEmitter"); I[209].Name = "Ring1"
  I[209]:SetAttribute("SimPath", "Halo1.A.Ring1")
  soft(I[209], "Brightness", 5)
  soft(I[209], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[209], "EmissionDirection", Enum.NormalId.Front)
  soft(I[209], "Enabled", true)
  soft(I[209], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[209], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[209], "FlipbookBlendFrames", false)
  soft(I[209], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[209], "LightEmission", 0.2)
  soft(I[209], "LightInfluence", 0)
  soft(I[209], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[209], "Rate", 0)
  soft(I[209], "Rotation", NumberRange.new(0, 360))
  soft(I[209], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(0.5, 5.1, 0), NumberSequenceKeypoint.new(1, 6, 0)}))
  soft(I[209], "Speed", NumberRange.new(0.01, 0.01))
  I[209].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[209], "ZOffset", 0.5)
  I[209].Rate = 0
  I[209].Parent = I[207]
  I[210] = Instance.new("Part"); I[210].Name = "Lamp1"
  I[210]:SetAttribute("SimPath", "Lamp1")
  soft(I[210], "CFrame", CFrame.new(2.9, 4, 2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[210], "Size", Vector3.new(1, 1, 1))
  soft(I[210], "Transparency", 1)
  I[210].Anchored = true; I[210].CanCollide = false; I[210].CanQuery = false; I[210].CanTouch = false; I[210].CastShadow = false
  I[210].Parent = folder
  I[211] = Instance.new("PointLight"); I[211].Name = "L"
  I[211]:SetAttribute("SimPath", "Lamp1.L")
  soft(I[211], "Brightness", 0)
  soft(I[211], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[211], "Enabled", true)
  soft(I[211], "Range", 20)
  I[211].Parent = I[210]
  I[212] = meshPart(assets, "sim:cc_spike_2"); I[212].Name = "Big2"
  I[212]:SetAttribute("SimPath", "Big2")
  soft(I[212], "CFrame", CFrame.new(0.1291, -5.132, 2.3448, -0.8907, 0, 0.4546, 0.0475, 0.9945, 0.0931, -0.4522, 0.1045, -0.8858))
  soft(I[212], "Size", Vector3.new(3.325, 9.003, 4.294))
  soft(I[212], "Color", Color3.new(1, 1, 1))
  soft(I[212], "Material", Enum.Material.SmoothPlastic)
  soft(I[212], "Transparency", 1)
  pcall(function() I[212].DoubleSided = true end)
  I[212].Anchored = true; I[212].CanCollide = false; I[212].CanQuery = false; I[212].CanTouch = false; I[212].CastShadow = false
  I[212].Parent = folder
  I[213] = Instance.new("SurfaceAppearance"); I[213].Name = "Look"
  I[213]:SetAttribute("SimPath", "Big2.Look")
  soft(I[213], "Color", Color3.new(0.86, 0.93, 1))
  I[213].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[213], tex(assets, "sim:cc_ice__em"))
  soft(I[213], "EmissiveStrength", 0.22)
  soft(I[213], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[213].Parent = I[212]
  I[214] = meshPart(assets, "sim:cc_spike_2"); I[214].Name = "Big2Glow"
  I[214]:SetAttribute("SimPath", "Big2Glow")
  soft(I[214], "CFrame", CFrame.new(0.1291, -5.132, 2.3448, -0.8907, 0, 0.4546, 0.0475, 0.9945, 0.0931, -0.4522, 0.1045, -0.8858))
  soft(I[214], "Size", Vector3.new(3.4913, 9.4532, 4.5087))
  soft(I[214], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[214], "Material", Enum.Material.Neon)
  soft(I[214], "Transparency", 1)
  pcall(function() I[214].DoubleSided = true end)
  I[214].Anchored = true; I[214].CanCollide = false; I[214].CanQuery = false; I[214].CanTouch = false; I[214].CastShadow = false
  I[214].Parent = folder
  I[215] = Instance.new("Part"); I[215].Name = "Click2"
  I[215]:SetAttribute("SimPath", "Click2")
  soft(I[215], "CFrame", CFrame.new(0, 4.92, 2.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[215], "Size", Vector3.new(1.12, 1.12, 1.12))
  soft(I[215], "Transparency", 1)
  soft(I[215], "Shape", Enum.PartType.Ball)
  I[215].Anchored = true; I[215].CanCollide = false; I[215].CanQuery = false; I[215].CanTouch = false; I[215].CastShadow = false
  I[215].Parent = folder
  I[216] = Instance.new("Attachment"); I[216].Name = "A"
  I[216]:SetAttribute("SimPath", "Click2.A")
  soft(I[216], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[216].Parent = I[215]
  I[217] = Instance.new("ParticleEmitter"); I[217].Name = "Flash"
  I[217]:SetAttribute("SimPath", "Click2.A.Flash")
  soft(I[217], "Brightness", 4)
  soft(I[217], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[217], "Enabled", true)
  soft(I[217], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[217], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[217], "FlipbookStartRandom", true)
  soft(I[217], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[217], "LightEmission", 1)
  soft(I[217], "LightInfluence", 0)
  soft(I[217], "Rate", 0)
  soft(I[217], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.75, 0), NumberSequenceKeypoint.new(1, 3.15, 0)}))
  soft(I[217], "Speed", NumberRange.new(0, 0))
  I[217].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[217], "ZOffset", 6)
  I[217].Rate = 0
  I[217].Parent = I[216]
  I[218] = Instance.new("ParticleEmitter"); I[218].Name = "Star"
  I[218]:SetAttribute("SimPath", "Click2.A.Star")
  soft(I[218], "Brightness", 7)
  soft(I[218], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[218], "Enabled", true)
  soft(I[218], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[218], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[218], "FlipbookBlendFrames", false)
  soft(I[218], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[218], "LightInfluence", 0)
  soft(I[218], "Rate", 0)
  soft(I[218], "Rotation", NumberRange.new(0, 360))
  soft(I[218], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.1, 0), NumberSequenceKeypoint.new(1, 5.25, 0)}))
  soft(I[218], "Speed", NumberRange.new(0, 0))
  I[218].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[218], "ZOffset", 3)
  I[218].Rate = 0
  I[218].Parent = I[216]
  I[219] = Instance.new("ParticleEmitter"); I[219].Name = "Dark"
  I[219]:SetAttribute("SimPath", "Click2.A.Dark")
  soft(I[219], "Brightness", 3)
  soft(I[219], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[219], "Enabled", true)
  soft(I[219], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[219], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[219], "FlipbookBlendFrames", false)
  soft(I[219], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[219], "LightInfluence", 0)
  soft(I[219], "Rate", 0)
  soft(I[219], "Rotation", NumberRange.new(0, 360))
  soft(I[219], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.8, 0), NumberSequenceKeypoint.new(1, 6.125, 0)}))
  soft(I[219], "Speed", NumberRange.new(0, 0))
  I[219].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[219], "ZOffset", 0.5)
  I[219].Rate = 0
  I[219].Parent = I[216]
  I[220] = Instance.new("ParticleEmitter"); I[220].Name = "Needles"
  I[220]:SetAttribute("SimPath", "Click2.Needles")
  soft(I[220], "Brightness", 4.5)
  soft(I[220], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[220], "Drag", 5)
  soft(I[220], "Enabled", true)
  soft(I[220], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[220], "LightEmission", 0.5)
  soft(I[220], "LightInfluence", 0)
  soft(I[220], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[220], "Rate", 0)
  soft(I[220], "Rotation", NumberRange.new(90, 90))
  soft(I[220], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[220], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.875, 0.315), NumberSequenceKeypoint.new(0.6, 0.595, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[220], "Speed", NumberRange.new(29.4, 58.8))
  soft(I[220], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[220].Texture = tex(assets, "sim:spark_needle")
  soft(I[220], "ZOffset", 2)
  I[220].Rate = 0
  I[220].Parent = I[215]
  I[221] = Instance.new("ParticleEmitter"); I[221].Name = "Slivers"
  I[221]:SetAttribute("SimPath", "Click2.Slivers")
  soft(I[221], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[221], "Brightness", 6)
  soft(I[221], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[221], "Drag", 2.4)
  soft(I[221], "Enabled", true)
  soft(I[221], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[221], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[221], "FlipbookStartRandom", true)
  soft(I[221], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[221], "LightInfluence", 0)
  soft(I[221], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[221], "Rate", 0)
  soft(I[221], "Rotation", NumberRange.new(90, 90))
  soft(I[221], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[221], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.175, 0), NumberSequenceKeypoint.new(0.12, 0.595, 0.245), NumberSequenceKeypoint.new(0.7, 0.49, 0.175), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[221], "Speed", NumberRange.new(14, 36.4))
  I[221].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[221], "ZOffset", 2.5)
  I[221].Rate = 0
  I[221].Parent = I[215]
  I[222] = Instance.new("ParticleEmitter"); I[222].Name = "Mist"
  I[222]:SetAttribute("SimPath", "Click2.Mist")
  soft(I[222], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[222], "Brightness", 4)
  soft(I[222], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[222], "Drag", 3)
  soft(I[222], "Enabled", true)
  soft(I[222], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[222], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[222], "FlipbookBlendFrames", false)
  soft(I[222], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[222], "LightInfluence", 0.1)
  soft(I[222], "Rate", 0)
  soft(I[222], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[222], "Rotation", NumberRange.new(0, 360))
  soft(I[222], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[222], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.63, 0), NumberSequenceKeypoint.new(1, 2.1, 0.49)}))
  soft(I[222], "Speed", NumberRange.new(4.2, 11.2))
  I[222].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[222], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[222], "ZOffset", -1)
  I[222].Rate = 0
  I[222].Parent = I[215]
  I[223] = Instance.new("Part"); I[223].Name = "Click2Sky"
  I[223]:SetAttribute("SimPath", "Click2Sky")
  soft(I[223], "CFrame", CFrame.new(0, 4.92, 2.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[223], "Size", Vector3.new(1, 1, 1))
  soft(I[223], "Transparency", 1)
  I[223].Anchored = true; I[223].CanCollide = false; I[223].CanQuery = false; I[223].CanTouch = false; I[223].CastShadow = false
  I[223].Parent = folder
  I[224] = Instance.new("Attachment"); I[224].Name = "A"
  I[224]:SetAttribute("SimPath", "Click2Sky.A")
  soft(I[224], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[224].Parent = I[223]
  I[225] = Instance.new("ParticleEmitter"); I[225].Name = "Up"
  I[225]:SetAttribute("SimPath", "Click2Sky.A.Up")
  soft(I[225], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[225], "Brightness", 6)
  soft(I[225], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[225], "Drag", 1.6)
  soft(I[225], "Enabled", true)
  soft(I[225], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[225], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[225], "FlipbookStartRandom", true)
  soft(I[225], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[225], "LightInfluence", 0)
  soft(I[225], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[225], "Rate", 0)
  soft(I[225], "Rotation", NumberRange.new(90, 90))
  soft(I[225], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.14, 0), NumberSequenceKeypoint.new(0.15, 0.525, 0.21), NumberSequenceKeypoint.new(0.7, 0.385, 0.14), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[225], "Speed", NumberRange.new(23.8, 49))
  soft(I[225], "SpreadAngle", Vector2.new(42, 42))
  I[225].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[225], "ZOffset", 1)
  I[225].Rate = 0
  I[225].Parent = I[224]
  I[226] = Instance.new("ParticleEmitter"); I[226].Name = "Glitter"
  I[226]:SetAttribute("SimPath", "Click2Sky.A.Glitter")
  soft(I[226], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[226], "Brightness", 4)
  soft(I[226], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[226], "Drag", 1.6)
  soft(I[226], "Enabled", true)
  soft(I[226], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[226], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[226], "FlipbookStartRandom", true)
  soft(I[226], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[226], "LightEmission", 1)
  soft(I[226], "LightInfluence", 0)
  soft(I[226], "Rate", 0)
  soft(I[226], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[226], "Rotation", NumberRange.new(0, 360))
  soft(I[226], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.245, 0.0875), NumberSequenceKeypoint.new(0.7, 0.14, 0.0525), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[226], "Speed", NumberRange.new(9.8, 28))
  soft(I[226], "SpreadAngle", Vector2.new(70, 70))
  I[226].Texture = tex(assets, "sim:impact_star4_2x2")
  I[226].Rate = 0
  I[226].Parent = I[224]
  I[227] = Instance.new("Part"); I[227].Name = "Frost2"
  I[227]:SetAttribute("SimPath", "Frost2")
  soft(I[227], "CFrame", CFrame.new(0, 0.45, 0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[227], "Size", Vector3.new(3.24, 0.1, 3.24))
  soft(I[227], "Transparency", 1)
  I[227].Anchored = true; I[227].CanCollide = false; I[227].CanQuery = false; I[227].CanTouch = false; I[227].CastShadow = false
  I[227].Parent = folder
  I[228] = Instance.new("Attachment"); I[228].Name = "A"
  I[228]:SetAttribute("SimPath", "Frost2.A")
  soft(I[228], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[228].Parent = I[227]
  I[229] = Instance.new("ParticleEmitter"); I[229].Name = "Ring0"
  I[229]:SetAttribute("SimPath", "Frost2.A.Ring0")
  soft(I[229], "Brightness", 5)
  soft(I[229], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[229], "Enabled", true)
  soft(I[229], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[229], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[229], "FlipbookBlendFrames", false)
  soft(I[229], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[229], "LightEmission", 0.2)
  soft(I[229], "LightInfluence", 0)
  soft(I[229], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[229], "Rate", 0)
  soft(I[229], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.7, 0), NumberSequenceKeypoint.new(1, 13.5, 0)}))
  soft(I[229], "Speed", NumberRange.new(0.01, 0.01))
  I[229].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[229], "ZOffset", 0.3)
  I[229].Rate = 0
  I[229].Parent = I[228]
  I[230] = Instance.new("ParticleEmitter"); I[230].Name = "Race"
  I[230]:SetAttribute("SimPath", "Frost2.Race")
  soft(I[230], "Brightness", 4)
  soft(I[230], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[230], "Drag", 5)
  soft(I[230], "Enabled", true)
  soft(I[230], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[230], "LightEmission", 0.6)
  soft(I[230], "LightInfluence", 0)
  soft(I[230], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[230], "Rate", 0)
  soft(I[230], "Rotation", NumberRange.new(90, 90))
  soft(I[230], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[230], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[230], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.728, 0.648), NumberSequenceKeypoint.new(0.5, 1.296, 0.432), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[230], "Speed", NumberRange.new(32.4, 71.28))
  soft(I[230], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[230].Texture = tex(assets, "sim:spark_needle")
  I[230].Rate = 0
  I[230].Parent = I[227]
  I[231] = Instance.new("Part"); I[231].Name = "Frost2Snow"
  I[231]:SetAttribute("SimPath", "Frost2Snow")
  soft(I[231], "CFrame", CFrame.new(0, 2.484, 0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[231], "Size", Vector3.new(5.4, 0.5, 5.4))
  soft(I[231], "Transparency", 1)
  I[231].Anchored = true; I[231].CanCollide = false; I[231].CanQuery = false; I[231].CanTouch = false; I[231].CastShadow = false
  I[231].Parent = folder
  I[232] = Instance.new("ParticleEmitter"); I[232].Name = "Puffs"
  I[232]:SetAttribute("SimPath", "Frost2Snow.Puffs")
  soft(I[232], "Acceleration", Vector3.new(0, 3, 0))
  soft(I[232], "Brightness", 4.5)
  soft(I[232], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[232], "Drag", 3)
  soft(I[232], "Enabled", true)
  soft(I[232], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[232], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[232], "FlipbookBlendFrames", false)
  soft(I[232], "Lifetime", NumberRange.new(0.55, 1))
  soft(I[232], "LightInfluence", 0)
  soft(I[232], "Rate", 0)
  soft(I[232], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[232], "Rotation", NumberRange.new(0, 360))
  soft(I[232], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[232], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[232], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.54, 0.216), NumberSequenceKeypoint.new(0.3, 1.836, 0.54), NumberSequenceKeypoint.new(0.6, 1.512, 0.432), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[232], "Speed", NumberRange.new(19.44, 34.56))
  I[232].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[232], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[232].Rate = 0
  I[232].Parent = I[231]
  I[233] = meshPart(assets, "sim:dome"); I[233].Name = "Frost2Dome"
  I[233]:SetAttribute("SimPath", "Frost2Dome")
  soft(I[233], "CFrame", CFrame.new(0, 0.1, 0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[233], "Size", Vector3.new(2, 1, 2))
  soft(I[233], "Color", Color3.new(1, 1, 1))
  soft(I[233], "Material", Enum.Material.SmoothPlastic)
  soft(I[233], "Transparency", 1)
  pcall(function() I[233].DoubleSided = true end)
  I[233].Anchored = true; I[233].CanCollide = false; I[233].CanQuery = false; I[233].CanTouch = false; I[233].CastShadow = false
  I[233].Parent = folder
  I[234] = Instance.new("SurfaceAppearance"); I[234].Name = "Look"
  I[234]:SetAttribute("SimPath", "Frost2Dome.Look")
  soft(I[234], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[234], "Color", Color3.new(0.16, 0.68, 1))
  I[234].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[234], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[234], "EmissiveStrength", 2.2)
  soft(I[234], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[234].Parent = I[233]
  I[235] = Instance.new("Part"); I[235].Name = "Halo2"
  I[235]:SetAttribute("SimPath", "Halo2")
  soft(I[235], "CFrame", CFrame.new(0, 4.51, 2.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[235], "Size", Vector3.new(1, 1, 1))
  soft(I[235], "Transparency", 1)
  I[235].Anchored = true; I[235].CanCollide = false; I[235].CanQuery = false; I[235].CanTouch = false; I[235].CastShadow = false
  I[235].Parent = folder
  I[236] = Instance.new("Attachment"); I[236].Name = "A"
  I[236]:SetAttribute("SimPath", "Halo2.A")
  soft(I[236], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[236].Parent = I[235]
  I[237] = Instance.new("ParticleEmitter"); I[237].Name = "Ring0"
  I[237]:SetAttribute("SimPath", "Halo2.A.Ring0")
  soft(I[237], "Brightness", 5)
  soft(I[237], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[237], "EmissionDirection", Enum.NormalId.Front)
  soft(I[237], "Enabled", true)
  soft(I[237], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[237], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[237], "FlipbookBlendFrames", false)
  soft(I[237], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[237], "LightEmission", 0.2)
  soft(I[237], "LightInfluence", 0)
  soft(I[237], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[237], "Rate", 0)
  soft(I[237], "Rotation", NumberRange.new(0, 360))
  soft(I[237], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.1, 0), NumberSequenceKeypoint.new(0.5, 4.675, 0), NumberSequenceKeypoint.new(1, 5.5, 0)}))
  soft(I[237], "Speed", NumberRange.new(0.01, 0.01))
  I[237].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[237], "ZOffset", 0.5)
  I[237].Rate = 0
  I[237].Parent = I[236]
  I[238] = Instance.new("ParticleEmitter"); I[238].Name = "Ring1"
  I[238]:SetAttribute("SimPath", "Halo2.A.Ring1")
  soft(I[238], "Brightness", 5)
  soft(I[238], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[238], "EmissionDirection", Enum.NormalId.Front)
  soft(I[238], "Enabled", true)
  soft(I[238], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[238], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[238], "FlipbookBlendFrames", false)
  soft(I[238], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[238], "LightEmission", 0.2)
  soft(I[238], "LightInfluence", 0)
  soft(I[238], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[238], "Rate", 0)
  soft(I[238], "Rotation", NumberRange.new(0, 360))
  soft(I[238], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(0.5, 5.95, 0), NumberSequenceKeypoint.new(1, 7, 0)}))
  soft(I[238], "Speed", NumberRange.new(0.01, 0.01))
  I[238].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[238], "ZOffset", 0.5)
  I[238].Rate = 0
  I[238].Parent = I[236]
  I[239] = Instance.new("Part"); I[239].Name = "Lamp2"
  I[239]:SetAttribute("SimPath", "Lamp2")
  soft(I[239], "CFrame", CFrame.new(0, 4, 2.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[239], "Size", Vector3.new(1, 1, 1))
  soft(I[239], "Transparency", 1)
  I[239].Anchored = true; I[239].CanCollide = false; I[239].CanQuery = false; I[239].CanTouch = false; I[239].CastShadow = false
  I[239].Parent = folder
  I[240] = Instance.new("PointLight"); I[240].Name = "L"
  I[240]:SetAttribute("SimPath", "Lamp2.L")
  soft(I[240], "Brightness", 0)
  soft(I[240], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[240], "Enabled", true)
  soft(I[240], "Range", 20)
  I[240].Parent = I[239]
  I[241] = Instance.new("Part"); I[241].Name = "Punch0"
  I[241]:SetAttribute("SimPath", "Punch0")
  soft(I[241], "CFrame", CFrame.new(-1, 2, -0.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[241], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[241], "Transparency", 1)
  I[241].Anchored = true; I[241].CanCollide = false; I[241].CanQuery = false; I[241].CanTouch = false; I[241].CastShadow = false
  I[241].Parent = folder
  I[242] = Instance.new("Attachment"); I[242].Name = "T0"
  I[242]:SetAttribute("SimPath", "Punch0.T0")
  soft(I[242], "CFrame", CFrame.new(0, 0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[242].Parent = I[241]
  I[243] = Instance.new("Attachment"); I[243].Name = "T1"
  I[243]:SetAttribute("SimPath", "Punch0.T1")
  soft(I[243], "CFrame", CFrame.new(0, -0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[243].Parent = I[241]
  I[244] = Instance.new("Trail"); I[244].Name = "Trail"
  I[244]:SetAttribute("SimPath", "Punch0.Trail")
  soft(I[244], "Brightness", 4)
  soft(I[244], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[244], "Enabled", true)
  soft(I[244], "FaceCamera", true)
  soft(I[244], "Lifetime", 0.22)
  soft(I[244], "LightEmission", 0.3)
  soft(I[244], "LightInfluence", 0)
  soft(I[244], "MinLength", 0.05)
  I[244].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[244], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[244], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[244].Parent = I[241]
  I[245] = Instance.new("Part"); I[245].Name = "Hit0"
  I[245]:SetAttribute("SimPath", "Hit0")
  soft(I[245], "CFrame", CFrame.new(-3, 2.3, -1.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[245], "Size", Vector3.new(1, 1, 1))
  soft(I[245], "Transparency", 1)
  I[245].Anchored = true; I[245].CanCollide = false; I[245].CanQuery = false; I[245].CanTouch = false; I[245].CastShadow = false
  I[245].Parent = folder
  I[246] = Instance.new("Attachment"); I[246].Name = "A"
  I[246]:SetAttribute("SimPath", "Hit0.A")
  soft(I[246], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[246].Parent = I[245]
  I[247] = Instance.new("ParticleEmitter"); I[247].Name = "S0"
  I[247]:SetAttribute("SimPath", "Hit0.A.S0")
  soft(I[247], "Brightness", 9)
  soft(I[247], "Enabled", true)
  soft(I[247], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[247], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[247], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[247], "LightInfluence", 0)
  soft(I[247], "Rate", 0)
  soft(I[247], "RotSpeed", NumberRange.new(60, 60))
  soft(I[247], "Rotation", NumberRange.new(8, 8))
  soft(I[247], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.525, 0), NumberSequenceKeypoint.new(0.18, 2.0125, 0), NumberSequenceKeypoint.new(0.35, 1.75, 0), NumberSequenceKeypoint.new(0.8, 1.6625, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[247], "Speed", NumberRange.new(0, 0))
  I[247].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[247], "ZOffset", 5)
  I[247].Rate = 0
  I[247].Parent = I[246]
  I[248] = Instance.new("ParticleEmitter"); I[248].Name = "S1"
  I[248]:SetAttribute("SimPath", "Hit0.A.S1")
  soft(I[248], "Brightness", 7)
  soft(I[248], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[248], "Enabled", true)
  soft(I[248], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[248], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[248], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[248], "LightInfluence", 0)
  soft(I[248], "Rate", 0)
  soft(I[248], "RotSpeed", NumberRange.new(60, 60))
  soft(I[248], "Rotation", NumberRange.new(26, 26))
  soft(I[248], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.777, 0), NumberSequenceKeypoint.new(0.18, 2.9785, 0), NumberSequenceKeypoint.new(0.35, 2.59, 0), NumberSequenceKeypoint.new(0.8, 2.4605, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[248], "Speed", NumberRange.new(0, 0))
  I[248].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[248], "ZOffset", 4)
  I[248].Rate = 0
  I[248].Parent = I[246]
  I[249] = Instance.new("ParticleEmitter"); I[249].Name = "S2"
  I[249]:SetAttribute("SimPath", "Hit0.A.S2")
  soft(I[249], "Brightness", 4)
  soft(I[249], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.03, 0.09, 0.45))}))
  soft(I[249], "Enabled", true)
  soft(I[249], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[249], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[249], "Lifetime", NumberRange.new(0.38, 0.38))
  soft(I[249], "LightInfluence", 0)
  soft(I[249], "Rate", 0)
  soft(I[249], "RotSpeed", NumberRange.new(60, 60))
  soft(I[249], "Rotation", NumberRange.new(44, 44))
  soft(I[249], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.945, 0), NumberSequenceKeypoint.new(0.18, 3.6225, 0), NumberSequenceKeypoint.new(0.35, 3.15, 0), NumberSequenceKeypoint.new(0.8, 2.9925, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[249], "Speed", NumberRange.new(0, 0))
  I[249].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[249], "ZOffset", 3)
  I[249].Rate = 0
  I[249].Parent = I[246]
  I[250] = Instance.new("Part"); I[250].Name = "Snow0"
  I[250]:SetAttribute("SimPath", "Snow0")
  soft(I[250], "CFrame", CFrame.new(-3, 2.3, -1.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[250], "Size", Vector3.new(0.96, 0.96, 0.96))
  soft(I[250], "Transparency", 1)
  soft(I[250], "Shape", Enum.PartType.Ball)
  I[250].Anchored = true; I[250].CanCollide = false; I[250].CanQuery = false; I[250].CanTouch = false; I[250].CastShadow = false
  I[250].Parent = folder
  I[251] = Instance.new("ParticleEmitter"); I[251].Name = "Puff"
  I[251]:SetAttribute("SimPath", "Snow0.Puff")
  soft(I[251], "Acceleration", Vector3.new(0, 1.8, 0))
  soft(I[251], "Brightness", 4.5)
  soft(I[251], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[251], "Drag", 4)
  soft(I[251], "Enabled", true)
  soft(I[251], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[251], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[251], "FlipbookBlendFrames", false)
  soft(I[251], "Lifetime", NumberRange.new(0.54, 0.96))
  soft(I[251], "LightInfluence", 0)
  soft(I[251], "Rate", 0)
  soft(I[251], "RotSpeed", NumberRange.new(-70, 70))
  soft(I[251], "Rotation", NumberRange.new(0, 360))
  soft(I[251], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[251], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.32, 0), NumberSequenceKeypoint.new(0.25, 1.2, 0.36), NumberSequenceKeypoint.new(0.6, 0.96, 0.24), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[251], "Speed", NumberRange.new(5.6, 13.6))
  I[251].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[251], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[251].Rate = 0
  I[251].Parent = I[250]
  I[252] = Instance.new("ParticleEmitter"); I[252].Name = "Ball"
  I[252]:SetAttribute("SimPath", "Snow0.Ball")
  soft(I[252], "Acceleration", Vector3.new(0, -45, 0))
  soft(I[252], "Brightness", 7)
  soft(I[252], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[252], "Drag", 1.5)
  soft(I[252], "Enabled", true)
  soft(I[252], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[252], "LightInfluence", 0)
  soft(I[252], "Rate", 0)
  soft(I[252], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[252], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.12), NumberSequenceKeypoint.new(0.8, 0.24, 0.08), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[252], "Speed", NumberRange.new(9.6, 24))
  I[252].Texture = tex(assets, "sim:glow_falloff")
  soft(I[252], "ZOffset", 1)
  I[252].Rate = 0
  I[252].Parent = I[250]
  I[253] = Instance.new("Part"); I[253].Name = "Bash0"
  I[253]:SetAttribute("SimPath", "Bash0")
  soft(I[253], "CFrame", CFrame.new(-3, 2.3, -1.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[253], "Size", Vector3.new(0.72, 0.72, 0.72))
  soft(I[253], "Transparency", 1)
  soft(I[253], "Shape", Enum.PartType.Ball)
  I[253].Anchored = true; I[253].CanCollide = false; I[253].CanQuery = false; I[253].CanTouch = false; I[253].CastShadow = false
  I[253].Parent = folder
  I[254] = Instance.new("Attachment"); I[254].Name = "A"
  I[254]:SetAttribute("SimPath", "Bash0.A")
  soft(I[254], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[254].Parent = I[253]
  I[255] = Instance.new("ParticleEmitter"); I[255].Name = "Flash"
  I[255]:SetAttribute("SimPath", "Bash0.A.Flash")
  soft(I[255], "Brightness", 4)
  soft(I[255], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[255], "Enabled", true)
  soft(I[255], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[255], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[255], "FlipbookStartRandom", true)
  soft(I[255], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[255], "LightEmission", 1)
  soft(I[255], "LightInfluence", 0)
  soft(I[255], "Rate", 0)
  soft(I[255], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.125, 0), NumberSequenceKeypoint.new(1, 2.025, 0)}))
  soft(I[255], "Speed", NumberRange.new(0, 0))
  I[255].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[255], "ZOffset", 6)
  I[255].Rate = 0
  I[255].Parent = I[254]
  I[256] = Instance.new("ParticleEmitter"); I[256].Name = "Star"
  I[256]:SetAttribute("SimPath", "Bash0.A.Star")
  soft(I[256], "Brightness", 7)
  soft(I[256], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[256], "Enabled", true)
  soft(I[256], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[256], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[256], "FlipbookBlendFrames", false)
  soft(I[256], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[256], "LightInfluence", 0)
  soft(I[256], "Rate", 0)
  soft(I[256], "Rotation", NumberRange.new(0, 360))
  soft(I[256], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.35, 0), NumberSequenceKeypoint.new(1, 3.375, 0)}))
  soft(I[256], "Speed", NumberRange.new(0, 0))
  I[256].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[256], "ZOffset", 3)
  I[256].Rate = 0
  I[256].Parent = I[254]
  I[257] = Instance.new("ParticleEmitter"); I[257].Name = "Dark"
  I[257]:SetAttribute("SimPath", "Bash0.A.Dark")
  soft(I[257], "Brightness", 3)
  soft(I[257], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[257], "Enabled", true)
  soft(I[257], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[257], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[257], "FlipbookBlendFrames", false)
  soft(I[257], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[257], "LightInfluence", 0)
  soft(I[257], "Rate", 0)
  soft(I[257], "Rotation", NumberRange.new(0, 360))
  soft(I[257], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 3.9375, 0)}))
  soft(I[257], "Speed", NumberRange.new(0, 0))
  I[257].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[257], "ZOffset", 0.5)
  I[257].Rate = 0
  I[257].Parent = I[254]
  I[258] = Instance.new("ParticleEmitter"); I[258].Name = "Needles"
  I[258]:SetAttribute("SimPath", "Bash0.Needles")
  soft(I[258], "Brightness", 4.5)
  soft(I[258], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[258], "Drag", 5)
  soft(I[258], "Enabled", true)
  soft(I[258], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[258], "LightEmission", 0.5)
  soft(I[258], "LightInfluence", 0)
  soft(I[258], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[258], "Rate", 0)
  soft(I[258], "Rotation", NumberRange.new(90, 90))
  soft(I[258], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[258], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.5625, 0.2025), NumberSequenceKeypoint.new(0.6, 0.3825, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[258], "Speed", NumberRange.new(18.9, 37.8))
  soft(I[258], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[258].Texture = tex(assets, "sim:spark_needle")
  soft(I[258], "ZOffset", 2)
  I[258].Rate = 0
  I[258].Parent = I[253]
  I[259] = Instance.new("ParticleEmitter"); I[259].Name = "Slivers"
  I[259]:SetAttribute("SimPath", "Bash0.Slivers")
  soft(I[259], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[259], "Brightness", 6)
  soft(I[259], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[259], "Drag", 2.4)
  soft(I[259], "Enabled", true)
  soft(I[259], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[259], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[259], "FlipbookStartRandom", true)
  soft(I[259], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[259], "LightInfluence", 0)
  soft(I[259], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[259], "Rate", 0)
  soft(I[259], "Rotation", NumberRange.new(90, 90))
  soft(I[259], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[259], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1125, 0), NumberSequenceKeypoint.new(0.12, 0.3825, 0.1575), NumberSequenceKeypoint.new(0.7, 0.315, 0.1125), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[259], "Speed", NumberRange.new(9, 23.4))
  I[259].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[259], "ZOffset", 2.5)
  I[259].Rate = 0
  I[259].Parent = I[253]
  I[260] = Instance.new("ParticleEmitter"); I[260].Name = "Mist"
  I[260]:SetAttribute("SimPath", "Bash0.Mist")
  soft(I[260], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[260], "Brightness", 4)
  soft(I[260], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[260], "Drag", 3)
  soft(I[260], "Enabled", true)
  soft(I[260], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[260], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[260], "FlipbookBlendFrames", false)
  soft(I[260], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[260], "LightInfluence", 0.1)
  soft(I[260], "Rate", 0)
  soft(I[260], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[260], "Rotation", NumberRange.new(0, 360))
  soft(I[260], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[260], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.405, 0), NumberSequenceKeypoint.new(1, 1.35, 0.315)}))
  soft(I[260], "Speed", NumberRange.new(2.7, 7.2))
  I[260].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[260], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[260], "ZOffset", -1)
  I[260].Rate = 0
  I[260].Parent = I[253]
  I[261] = Instance.new("Part"); I[261].Name = "Bash0Sky"
  I[261]:SetAttribute("SimPath", "Bash0Sky")
  soft(I[261], "CFrame", CFrame.new(-3, 2.3, -1.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[261], "Size", Vector3.new(1, 1, 1))
  soft(I[261], "Transparency", 1)
  I[261].Anchored = true; I[261].CanCollide = false; I[261].CanQuery = false; I[261].CanTouch = false; I[261].CastShadow = false
  I[261].Parent = folder
  I[262] = Instance.new("Attachment"); I[262].Name = "A"
  I[262]:SetAttribute("SimPath", "Bash0Sky.A")
  soft(I[262], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[262].Parent = I[261]
  I[263] = Instance.new("ParticleEmitter"); I[263].Name = "Up"
  I[263]:SetAttribute("SimPath", "Bash0Sky.A.Up")
  soft(I[263], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[263], "Brightness", 6)
  soft(I[263], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[263], "Drag", 1.6)
  soft(I[263], "Enabled", true)
  soft(I[263], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[263], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[263], "FlipbookStartRandom", true)
  soft(I[263], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[263], "LightInfluence", 0)
  soft(I[263], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[263], "Rate", 0)
  soft(I[263], "Rotation", NumberRange.new(90, 90))
  soft(I[263], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.09, 0), NumberSequenceKeypoint.new(0.15, 0.3375, 0.135), NumberSequenceKeypoint.new(0.7, 0.2475, 0.09), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[263], "Speed", NumberRange.new(15.3, 31.5))
  soft(I[263], "SpreadAngle", Vector2.new(42, 42))
  I[263].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[263], "ZOffset", 1)
  I[263].Rate = 0
  I[263].Parent = I[262]
  I[264] = Instance.new("ParticleEmitter"); I[264].Name = "Glitter"
  I[264]:SetAttribute("SimPath", "Bash0Sky.A.Glitter")
  soft(I[264], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[264], "Brightness", 4)
  soft(I[264], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[264], "Drag", 1.6)
  soft(I[264], "Enabled", true)
  soft(I[264], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[264], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[264], "FlipbookStartRandom", true)
  soft(I[264], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[264], "LightEmission", 1)
  soft(I[264], "LightInfluence", 0)
  soft(I[264], "Rate", 0)
  soft(I[264], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[264], "Rotation", NumberRange.new(0, 360))
  soft(I[264], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.1575, 0.0563), NumberSequenceKeypoint.new(0.7, 0.09, 0.0338), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[264], "Speed", NumberRange.new(6.3, 18))
  soft(I[264], "SpreadAngle", Vector2.new(70, 70))
  I[264].Texture = tex(assets, "sim:impact_star4_2x2")
  I[264].Rate = 0
  I[264].Parent = I[262]
  I[265] = Instance.new("Part"); I[265].Name = "Punch1"
  I[265]:SetAttribute("SimPath", "Punch1")
  soft(I[265], "CFrame", CFrame.new(1, 2, -0.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[265], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[265], "Transparency", 1)
  I[265].Anchored = true; I[265].CanCollide = false; I[265].CanQuery = false; I[265].CanTouch = false; I[265].CastShadow = false
  I[265].Parent = folder
  I[266] = Instance.new("Attachment"); I[266].Name = "T0"
  I[266]:SetAttribute("SimPath", "Punch1.T0")
  soft(I[266], "CFrame", CFrame.new(0, 0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[266].Parent = I[265]
  I[267] = Instance.new("Attachment"); I[267].Name = "T1"
  I[267]:SetAttribute("SimPath", "Punch1.T1")
  soft(I[267], "CFrame", CFrame.new(0, -0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[267].Parent = I[265]
  I[268] = Instance.new("Trail"); I[268].Name = "Trail"
  I[268]:SetAttribute("SimPath", "Punch1.Trail")
  soft(I[268], "Brightness", 4)
  soft(I[268], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[268], "Enabled", true)
  soft(I[268], "FaceCamera", true)
  soft(I[268], "Lifetime", 0.22)
  soft(I[268], "LightEmission", 0.3)
  soft(I[268], "LightInfluence", 0)
  soft(I[268], "MinLength", 0.05)
  I[268].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[268], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[268], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[268].Parent = I[265]
  I[269] = Instance.new("Part"); I[269].Name = "Hit1"
  I[269]:SetAttribute("SimPath", "Hit1")
  soft(I[269], "CFrame", CFrame.new(3, 2.3, -1.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[269], "Size", Vector3.new(1, 1, 1))
  soft(I[269], "Transparency", 1)
  I[269].Anchored = true; I[269].CanCollide = false; I[269].CanQuery = false; I[269].CanTouch = false; I[269].CastShadow = false
  I[269].Parent = folder
  I[270] = Instance.new("Attachment"); I[270].Name = "A"
  I[270]:SetAttribute("SimPath", "Hit1.A")
  soft(I[270], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[270].Parent = I[269]
  I[271] = Instance.new("ParticleEmitter"); I[271].Name = "S0"
  I[271]:SetAttribute("SimPath", "Hit1.A.S0")
  soft(I[271], "Brightness", 9)
  soft(I[271], "Enabled", true)
  soft(I[271], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[271], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[271], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[271], "LightInfluence", 0)
  soft(I[271], "Rate", 0)
  soft(I[271], "RotSpeed", NumberRange.new(60, 60))
  soft(I[271], "Rotation", NumberRange.new(8, 8))
  soft(I[271], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.525, 0), NumberSequenceKeypoint.new(0.18, 2.0125, 0), NumberSequenceKeypoint.new(0.35, 1.75, 0), NumberSequenceKeypoint.new(0.8, 1.6625, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[271], "Speed", NumberRange.new(0, 0))
  I[271].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[271], "ZOffset", 5)
  I[271].Rate = 0
  I[271].Parent = I[270]
  I[272] = Instance.new("ParticleEmitter"); I[272].Name = "S1"
  I[272]:SetAttribute("SimPath", "Hit1.A.S1")
  soft(I[272], "Brightness", 7)
  soft(I[272], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[272], "Enabled", true)
  soft(I[272], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[272], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[272], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[272], "LightInfluence", 0)
  soft(I[272], "Rate", 0)
  soft(I[272], "RotSpeed", NumberRange.new(60, 60))
  soft(I[272], "Rotation", NumberRange.new(26, 26))
  soft(I[272], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.777, 0), NumberSequenceKeypoint.new(0.18, 2.9785, 0), NumberSequenceKeypoint.new(0.35, 2.59, 0), NumberSequenceKeypoint.new(0.8, 2.4605, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[272], "Speed", NumberRange.new(0, 0))
  I[272].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[272], "ZOffset", 4)
  I[272].Rate = 0
  I[272].Parent = I[270]
  I[273] = Instance.new("ParticleEmitter"); I[273].Name = "S2"
  I[273]:SetAttribute("SimPath", "Hit1.A.S2")
  soft(I[273], "Brightness", 4)
  soft(I[273], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.03, 0.09, 0.45))}))
  soft(I[273], "Enabled", true)
  soft(I[273], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[273], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[273], "Lifetime", NumberRange.new(0.38, 0.38))
  soft(I[273], "LightInfluence", 0)
  soft(I[273], "Rate", 0)
  soft(I[273], "RotSpeed", NumberRange.new(60, 60))
  soft(I[273], "Rotation", NumberRange.new(44, 44))
  soft(I[273], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.945, 0), NumberSequenceKeypoint.new(0.18, 3.6225, 0), NumberSequenceKeypoint.new(0.35, 3.15, 0), NumberSequenceKeypoint.new(0.8, 2.9925, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[273], "Speed", NumberRange.new(0, 0))
  I[273].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[273], "ZOffset", 3)
  I[273].Rate = 0
  I[273].Parent = I[270]
  I[274] = Instance.new("Part"); I[274].Name = "Snow1"
  I[274]:SetAttribute("SimPath", "Snow1")
  soft(I[274], "CFrame", CFrame.new(3, 2.3, -1.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[274], "Size", Vector3.new(0.96, 0.96, 0.96))
  soft(I[274], "Transparency", 1)
  soft(I[274], "Shape", Enum.PartType.Ball)
  I[274].Anchored = true; I[274].CanCollide = false; I[274].CanQuery = false; I[274].CanTouch = false; I[274].CastShadow = false
  I[274].Parent = folder
  I[275] = Instance.new("ParticleEmitter"); I[275].Name = "Puff"
  I[275]:SetAttribute("SimPath", "Snow1.Puff")
  soft(I[275], "Acceleration", Vector3.new(0, 1.8, 0))
  soft(I[275], "Brightness", 4.5)
  soft(I[275], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[275], "Drag", 4)
  soft(I[275], "Enabled", true)
  soft(I[275], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[275], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[275], "FlipbookBlendFrames", false)
  soft(I[275], "Lifetime", NumberRange.new(0.54, 0.96))
  soft(I[275], "LightInfluence", 0)
  soft(I[275], "Rate", 0)
  soft(I[275], "RotSpeed", NumberRange.new(-70, 70))
  soft(I[275], "Rotation", NumberRange.new(0, 360))
  soft(I[275], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[275], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.32, 0), NumberSequenceKeypoint.new(0.25, 1.2, 0.36), NumberSequenceKeypoint.new(0.6, 0.96, 0.24), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[275], "Speed", NumberRange.new(5.6, 13.6))
  I[275].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[275], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[275].Rate = 0
  I[275].Parent = I[274]
  I[276] = Instance.new("ParticleEmitter"); I[276].Name = "Ball"
  I[276]:SetAttribute("SimPath", "Snow1.Ball")
  soft(I[276], "Acceleration", Vector3.new(0, -45, 0))
  soft(I[276], "Brightness", 7)
  soft(I[276], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[276], "Drag", 1.5)
  soft(I[276], "Enabled", true)
  soft(I[276], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[276], "LightInfluence", 0)
  soft(I[276], "Rate", 0)
  soft(I[276], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[276], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.12), NumberSequenceKeypoint.new(0.8, 0.24, 0.08), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[276], "Speed", NumberRange.new(9.6, 24))
  I[276].Texture = tex(assets, "sim:glow_falloff")
  soft(I[276], "ZOffset", 1)
  I[276].Rate = 0
  I[276].Parent = I[274]
  I[277] = Instance.new("Part"); I[277].Name = "Bash1"
  I[277]:SetAttribute("SimPath", "Bash1")
  soft(I[277], "CFrame", CFrame.new(3, 2.3, -1.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[277], "Size", Vector3.new(0.72, 0.72, 0.72))
  soft(I[277], "Transparency", 1)
  soft(I[277], "Shape", Enum.PartType.Ball)
  I[277].Anchored = true; I[277].CanCollide = false; I[277].CanQuery = false; I[277].CanTouch = false; I[277].CastShadow = false
  I[277].Parent = folder
  I[278] = Instance.new("Attachment"); I[278].Name = "A"
  I[278]:SetAttribute("SimPath", "Bash1.A")
  soft(I[278], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[278].Parent = I[277]
  I[279] = Instance.new("ParticleEmitter"); I[279].Name = "Flash"
  I[279]:SetAttribute("SimPath", "Bash1.A.Flash")
  soft(I[279], "Brightness", 4)
  soft(I[279], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[279], "Enabled", true)
  soft(I[279], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[279], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[279], "FlipbookStartRandom", true)
  soft(I[279], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[279], "LightEmission", 1)
  soft(I[279], "LightInfluence", 0)
  soft(I[279], "Rate", 0)
  soft(I[279], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.125, 0), NumberSequenceKeypoint.new(1, 2.025, 0)}))
  soft(I[279], "Speed", NumberRange.new(0, 0))
  I[279].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[279], "ZOffset", 6)
  I[279].Rate = 0
  I[279].Parent = I[278]
  I[280] = Instance.new("ParticleEmitter"); I[280].Name = "Star"
  I[280]:SetAttribute("SimPath", "Bash1.A.Star")
  soft(I[280], "Brightness", 7)
  soft(I[280], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[280], "Enabled", true)
  soft(I[280], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[280], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[280], "FlipbookBlendFrames", false)
  soft(I[280], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[280], "LightInfluence", 0)
  soft(I[280], "Rate", 0)
  soft(I[280], "Rotation", NumberRange.new(0, 360))
  soft(I[280], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.35, 0), NumberSequenceKeypoint.new(1, 3.375, 0)}))
  soft(I[280], "Speed", NumberRange.new(0, 0))
  I[280].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[280], "ZOffset", 3)
  I[280].Rate = 0
  I[280].Parent = I[278]
  I[281] = Instance.new("ParticleEmitter"); I[281].Name = "Dark"
  I[281]:SetAttribute("SimPath", "Bash1.A.Dark")
  soft(I[281], "Brightness", 3)
  soft(I[281], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[281], "Enabled", true)
  soft(I[281], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[281], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[281], "FlipbookBlendFrames", false)
  soft(I[281], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[281], "LightInfluence", 0)
  soft(I[281], "Rate", 0)
  soft(I[281], "Rotation", NumberRange.new(0, 360))
  soft(I[281], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 3.9375, 0)}))
  soft(I[281], "Speed", NumberRange.new(0, 0))
  I[281].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[281], "ZOffset", 0.5)
  I[281].Rate = 0
  I[281].Parent = I[278]
  I[282] = Instance.new("ParticleEmitter"); I[282].Name = "Needles"
  I[282]:SetAttribute("SimPath", "Bash1.Needles")
  soft(I[282], "Brightness", 4.5)
  soft(I[282], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[282], "Drag", 5)
  soft(I[282], "Enabled", true)
  soft(I[282], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[282], "LightEmission", 0.5)
  soft(I[282], "LightInfluence", 0)
  soft(I[282], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[282], "Rate", 0)
  soft(I[282], "Rotation", NumberRange.new(90, 90))
  soft(I[282], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[282], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.5625, 0.2025), NumberSequenceKeypoint.new(0.6, 0.3825, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[282], "Speed", NumberRange.new(18.9, 37.8))
  soft(I[282], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[282].Texture = tex(assets, "sim:spark_needle")
  soft(I[282], "ZOffset", 2)
  I[282].Rate = 0
  I[282].Parent = I[277]
  I[283] = Instance.new("ParticleEmitter"); I[283].Name = "Slivers"
  I[283]:SetAttribute("SimPath", "Bash1.Slivers")
  soft(I[283], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[283], "Brightness", 6)
  soft(I[283], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[283], "Drag", 2.4)
  soft(I[283], "Enabled", true)
  soft(I[283], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[283], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[283], "FlipbookStartRandom", true)
  soft(I[283], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[283], "LightInfluence", 0)
  soft(I[283], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[283], "Rate", 0)
  soft(I[283], "Rotation", NumberRange.new(90, 90))
  soft(I[283], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[283], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1125, 0), NumberSequenceKeypoint.new(0.12, 0.3825, 0.1575), NumberSequenceKeypoint.new(0.7, 0.315, 0.1125), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[283], "Speed", NumberRange.new(9, 23.4))
  I[283].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[283], "ZOffset", 2.5)
  I[283].Rate = 0
  I[283].Parent = I[277]
  I[284] = Instance.new("ParticleEmitter"); I[284].Name = "Mist"
  I[284]:SetAttribute("SimPath", "Bash1.Mist")
  soft(I[284], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[284], "Brightness", 4)
  soft(I[284], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[284], "Drag", 3)
  soft(I[284], "Enabled", true)
  soft(I[284], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[284], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[284], "FlipbookBlendFrames", false)
  soft(I[284], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[284], "LightInfluence", 0.1)
  soft(I[284], "Rate", 0)
  soft(I[284], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[284], "Rotation", NumberRange.new(0, 360))
  soft(I[284], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[284], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.405, 0), NumberSequenceKeypoint.new(1, 1.35, 0.315)}))
  soft(I[284], "Speed", NumberRange.new(2.7, 7.2))
  I[284].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[284], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[284], "ZOffset", -1)
  I[284].Rate = 0
  I[284].Parent = I[277]
  I[285] = Instance.new("Part"); I[285].Name = "Bash1Sky"
  I[285]:SetAttribute("SimPath", "Bash1Sky")
  soft(I[285], "CFrame", CFrame.new(3, 2.3, -1.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[285], "Size", Vector3.new(1, 1, 1))
  soft(I[285], "Transparency", 1)
  I[285].Anchored = true; I[285].CanCollide = false; I[285].CanQuery = false; I[285].CanTouch = false; I[285].CastShadow = false
  I[285].Parent = folder
  I[286] = Instance.new("Attachment"); I[286].Name = "A"
  I[286]:SetAttribute("SimPath", "Bash1Sky.A")
  soft(I[286], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[286].Parent = I[285]
  I[287] = Instance.new("ParticleEmitter"); I[287].Name = "Up"
  I[287]:SetAttribute("SimPath", "Bash1Sky.A.Up")
  soft(I[287], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[287], "Brightness", 6)
  soft(I[287], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[287], "Drag", 1.6)
  soft(I[287], "Enabled", true)
  soft(I[287], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[287], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[287], "FlipbookStartRandom", true)
  soft(I[287], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[287], "LightInfluence", 0)
  soft(I[287], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[287], "Rate", 0)
  soft(I[287], "Rotation", NumberRange.new(90, 90))
  soft(I[287], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.09, 0), NumberSequenceKeypoint.new(0.15, 0.3375, 0.135), NumberSequenceKeypoint.new(0.7, 0.2475, 0.09), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[287], "Speed", NumberRange.new(15.3, 31.5))
  soft(I[287], "SpreadAngle", Vector2.new(42, 42))
  I[287].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[287], "ZOffset", 1)
  I[287].Rate = 0
  I[287].Parent = I[286]
  I[288] = Instance.new("ParticleEmitter"); I[288].Name = "Glitter"
  I[288]:SetAttribute("SimPath", "Bash1Sky.A.Glitter")
  soft(I[288], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[288], "Brightness", 4)
  soft(I[288], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[288], "Drag", 1.6)
  soft(I[288], "Enabled", true)
  soft(I[288], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[288], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[288], "FlipbookStartRandom", true)
  soft(I[288], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[288], "LightEmission", 1)
  soft(I[288], "LightInfluence", 0)
  soft(I[288], "Rate", 0)
  soft(I[288], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[288], "Rotation", NumberRange.new(0, 360))
  soft(I[288], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.1575, 0.0563), NumberSequenceKeypoint.new(0.7, 0.09, 0.0338), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[288], "Speed", NumberRange.new(6.3, 18))
  soft(I[288], "SpreadAngle", Vector2.new(70, 70))
  I[288].Texture = tex(assets, "sim:impact_star4_2x2")
  I[288].Rate = 0
  I[288].Parent = I[286]
  I[289] = Instance.new("Part"); I[289].Name = "Break"
  I[289]:SetAttribute("SimPath", "Break")
  soft(I[289], "CFrame", CFrame.new(0, 2.5, 2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[289], "Size", Vector3.new(6.8, 5, 6.8))
  soft(I[289], "Transparency", 1)
  I[289].Anchored = true; I[289].CanCollide = false; I[289].CanQuery = false; I[289].CanTouch = false; I[289].CastShadow = false
  I[289].Parent = folder
  I[290] = Instance.new("ParticleEmitter"); I[290].Name = "Slivers"
  I[290]:SetAttribute("SimPath", "Break.Slivers")
  soft(I[290], "Acceleration", Vector3.new(0, -46, 0))
  soft(I[290], "Brightness", 6)
  soft(I[290], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[290], "Drag", 1.8)
  soft(I[290], "Enabled", true)
  soft(I[290], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[290], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[290], "FlipbookStartRandom", true)
  soft(I[290], "Lifetime", NumberRange.new(0.5, 1))
  soft(I[290], "LightInfluence", 0)
  soft(I[290], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[290], "Rate", 0)
  soft(I[290], "Rotation", NumberRange.new(90, 90))
  soft(I[290], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[290], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0.36), NumberSequenceKeypoint.new(0.7, 0.66, 0.24), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[290], "Speed", NumberRange.new(16, 46))
  soft(I[290], "SpreadAngle", Vector2.new(60, 60))
  I[290].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[290], "ZOffset", 1)
  I[290].Rate = 0
  I[290].Parent = I[289]
  I[291] = Instance.new("ParticleEmitter"); I[291].Name = "Powder"
  I[291]:SetAttribute("SimPath", "Break.Powder")
  soft(I[291], "Brightness", 4.5)
  soft(I[291], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[291], "Drag", 2)
  soft(I[291], "Enabled", true)
  soft(I[291], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[291], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[291], "FlipbookBlendFrames", false)
  soft(I[291], "Lifetime", NumberRange.new(0.45, 0.8))
  soft(I[291], "LightInfluence", 0)
  soft(I[291], "Rate", 0)
  soft(I[291], "Rotation", NumberRange.new(0, 360))
  soft(I[291], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[291], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.3, 2.04, 0.6), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[291], "Speed", NumberRange.new(3, 9))
  I[291].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[291], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.1, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  I[291].Rate = 0
  I[291].Parent = I[289]
  I[292] = Instance.new("ParticleEmitter"); I[292].Name = "Glint"
  I[292]:SetAttribute("SimPath", "Break.Glint")
  soft(I[292], "Brightness", 4)
  soft(I[292], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[292], "Enabled", true)
  soft(I[292], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[292], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[292], "FlipbookStartRandom", true)
  soft(I[292], "Lifetime", NumberRange.new(0.12, 0.3))
  soft(I[292], "LightEmission", 1)
  soft(I[292], "LightInfluence", 0)
  soft(I[292], "Rate", 0)
  soft(I[292], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[292], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.56, 0.48), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[292], "Speed", NumberRange.new(0.1, 0.1))
  I[292].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[292], "ZOffset", 4)
  I[292].Rate = 0
  I[292].Parent = I[289]
  I[293] = meshPart(assets, "sim:cc_chunk_2"); I[293].Name = "BreakBit0"
  I[293]:SetAttribute("SimPath", "BreakBit0")
  soft(I[293], "CFrame", CFrame.new(0.5374, 2.0339, 1.7018, -0.088, 0, -0.9961, 0.8558, 0.5117, -0.0756, 0.5097, -0.8591, -0.0451))
  soft(I[293], "Size", Vector3.new(1.1841, 1.5955, 1.0948))
  soft(I[293], "Color", Color3.new(1, 1, 1))
  soft(I[293], "Material", Enum.Material.SmoothPlastic)
  soft(I[293], "Transparency", 1)
  pcall(function() I[293].DoubleSided = true end)
  I[293].Anchored = true; I[293].CanCollide = false; I[293].CanQuery = false; I[293].CanTouch = false; I[293].CastShadow = false
  I[293].Parent = folder
  I[294] = Instance.new("SurfaceAppearance"); I[294].Name = "Look"
  I[294]:SetAttribute("SimPath", "BreakBit0.Look")
  soft(I[294], "Color", Color3.new(1.0174, 0.927, 1.0015))
  I[294].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[294], tex(assets, "sim:cc_ice__em"))
  soft(I[294], "EmissiveStrength", 1.1)
  soft(I[294], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[294].Parent = I[293]
  I[295] = meshPart(assets, "sim:cc_chunk_0"); I[295].Name = "BreakBit1"
  I[295]:SetAttribute("SimPath", "BreakBit1")
  soft(I[295], "CFrame", CFrame.new(-0.0662, 2.1609, 1.6431, -0.9758, 0, 0.2188, 0.0375, 0.9852, 0.1674, -0.2155, 0.1716, -0.9613))
  soft(I[295], "Size", Vector3.new(0.7405, 1.1915, 0.6713))
  soft(I[295], "Color", Color3.new(1, 1, 1))
  soft(I[295], "Material", Enum.Material.SmoothPlastic)
  soft(I[295], "Transparency", 1)
  pcall(function() I[295].DoubleSided = true end)
  I[295].Anchored = true; I[295].CanCollide = false; I[295].CanQuery = false; I[295].CanTouch = false; I[295].CastShadow = false
  I[295].Parent = folder
  I[296] = Instance.new("SurfaceAppearance"); I[296].Name = "Look"
  I[296]:SetAttribute("SimPath", "BreakBit1.Look")
  soft(I[296], "Color", Color3.new(0.9296, 0.945, 1.0729))
  I[296].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[296], tex(assets, "sim:cc_ice__em"))
  soft(I[296], "EmissiveStrength", 1.1)
  soft(I[296], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[296].Parent = I[295]
  I[297] = meshPart(assets, "sim:cc_chunk_1"); I[297].Name = "BreakBit2"
  I[297]:SetAttribute("SimPath", "BreakBit2")
  soft(I[297], "CFrame", CFrame.new(-0.3818, 2.5361, 2.5561, 0.8327, 0, -0.5538, 0.5511, -0.0979, 0.8287, -0.0542, -0.9952, -0.0815))
  soft(I[297], "Size", Vector3.new(0.8497, 1.3207, 0.6536))
  soft(I[297], "Color", Color3.new(1, 1, 1))
  soft(I[297], "Material", Enum.Material.SmoothPlastic)
  soft(I[297], "Transparency", 1)
  pcall(function() I[297].DoubleSided = true end)
  I[297].Anchored = true; I[297].CanCollide = false; I[297].CanQuery = false; I[297].CanTouch = false; I[297].CastShadow = false
  I[297].Parent = folder
  I[298] = Instance.new("SurfaceAppearance"); I[298].Name = "Look"
  I[298]:SetAttribute("SimPath", "BreakBit2.Look")
  soft(I[298], "Color", Color3.new(1.0407, 1.0474, 0.9384))
  I[298].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[298], tex(assets, "sim:cc_ice__em"))
  soft(I[298], "EmissiveStrength", 1.1)
  soft(I[298], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[298].Parent = I[297]
  I[299] = meshPart(assets, "sim:cc_chunk_2"); I[299].Name = "BreakBit3"
  I[299]:SetAttribute("SimPath", "BreakBit3")
  soft(I[299], "CFrame", CFrame.new(0.001, 2.4989, 2.0247, 0.8079, 0, -0.5893, 0.3956, 0.7411, 0.5424, 0.4367, -0.6714, 0.5988))
  soft(I[299], "Size", Vector3.new(1.1617, 1.5652, 1.074))
  soft(I[299], "Color", Color3.new(1, 1, 1))
  soft(I[299], "Material", Enum.Material.SmoothPlastic)
  soft(I[299], "Transparency", 1)
  pcall(function() I[299].DoubleSided = true end)
  I[299].Anchored = true; I[299].CanCollide = false; I[299].CanQuery = false; I[299].CanTouch = false; I[299].CastShadow = false
  I[299].Parent = folder
  I[300] = Instance.new("SurfaceAppearance"); I[300].Name = "Look"
  I[300]:SetAttribute("SimPath", "BreakBit3.Look")
  soft(I[300], "Color", Color3.new(0.9653, 0.9919, 1.0801))
  I[300].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[300], tex(assets, "sim:cc_ice__em"))
  soft(I[300], "EmissiveStrength", 1.1)
  soft(I[300], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[300].Parent = I[299]
  I[301] = meshPart(assets, "sim:cc_chunk_0"); I[301].Name = "BreakBit4"
  I[301]:SetAttribute("SimPath", "BreakBit4")
  soft(I[301], "CFrame", CFrame.new(-0.2285, 2.5744, 2.4474, -0.9938, 0, -0.1113, 0.003, -0.9996, -0.0265, -0.1112, -0.0267, 0.9934))
  soft(I[301], "Size", Vector3.new(0.9613, 1.5467, 0.8714))
  soft(I[301], "Color", Color3.new(1, 1, 1))
  soft(I[301], "Material", Enum.Material.SmoothPlastic)
  soft(I[301], "Transparency", 1)
  pcall(function() I[301].DoubleSided = true end)
  I[301].Anchored = true; I[301].CanCollide = false; I[301].CanQuery = false; I[301].CanTouch = false; I[301].CastShadow = false
  I[301].Parent = folder
  I[302] = Instance.new("SurfaceAppearance"); I[302].Name = "Look"
  I[302]:SetAttribute("SimPath", "BreakBit4.Look")
  soft(I[302], "Color", Color3.new(1.0129, 0.997, 0.928))
  I[302].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[302], tex(assets, "sim:cc_ice__em"))
  soft(I[302], "EmissiveStrength", 1.1)
  soft(I[302], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[302].Parent = I[301]
  I[303] = meshPart(assets, "sim:cc_chunk_1"); I[303].Name = "BreakBit5"
  I[303]:SetAttribute("SimPath", "BreakBit5")
  soft(I[303], "CFrame", CFrame.new(0.2937, 2.0353, 2.3835, 0.1464, 0, 0.9892, 0.9788, -0.1446, -0.1449, 0.1431, 0.9895, -0.0212))
  soft(I[303], "Size", Vector3.new(0.5484, 0.8523, 0.4218))
  soft(I[303], "Color", Color3.new(1, 1, 1))
  soft(I[303], "Material", Enum.Material.SmoothPlastic)
  soft(I[303], "Transparency", 1)
  pcall(function() I[303].DoubleSided = true end)
  I[303].Anchored = true; I[303].CanCollide = false; I[303].CanQuery = false; I[303].CanTouch = false; I[303].CastShadow = false
  I[303].Parent = folder
  I[304] = Instance.new("SurfaceAppearance"); I[304].Name = "Look"
  I[304]:SetAttribute("SimPath", "BreakBit5.Look")
  soft(I[304], "Color", Color3.new(1.0689, 0.8766, 0.9806))
  I[304].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[304], tex(assets, "sim:cc_ice__em"))
  soft(I[304], "EmissiveStrength", 1.1)
  soft(I[304], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[304].Parent = I[303]
  I[305] = meshPart(assets, "sim:cc_chunk_2"); I[305].Name = "BreakBit6"
  I[305]:SetAttribute("SimPath", "BreakBit6")
  soft(I[305], "CFrame", CFrame.new(0.2073, 2.0497, 2.7455, -0.1289, 0, -0.9917, -0.1572, 0.9873, 0.0204, 0.9791, 0.1586, -0.1273))
  soft(I[305], "Size", Vector3.new(0.6192, 0.8342, 0.5725))
  soft(I[305], "Color", Color3.new(1, 1, 1))
  soft(I[305], "Material", Enum.Material.SmoothPlastic)
  soft(I[305], "Transparency", 1)
  pcall(function() I[305].DoubleSided = true end)
  I[305].Anchored = true; I[305].CanCollide = false; I[305].CanQuery = false; I[305].CanTouch = false; I[305].CastShadow = false
  I[305].Parent = folder
  I[306] = Instance.new("SurfaceAppearance"); I[306].Name = "Look"
  I[306]:SetAttribute("SimPath", "BreakBit6.Look")
  soft(I[306], "Color", Color3.new(0.8553, 0.9139, 1.0533))
  I[306].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[306], tex(assets, "sim:cc_ice__em"))
  soft(I[306], "EmissiveStrength", 1.1)
  soft(I[306], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[306].Parent = I[305]
  I[307] = meshPart(assets, "sim:cc_chunk_0"); I[307].Name = "BreakBit7"
  I[307]:SetAttribute("SimPath", "BreakBit7")
  soft(I[307], "CFrame", CFrame.new(0.1383, 2.4455, 1.7357, 0.9813, 0, 0.1924, 0.1642, -0.521, -0.8376, 0.1002, 0.8536, -0.5112))
  soft(I[307], "Size", Vector3.new(0.6203, 0.9981, 0.5623))
  soft(I[307], "Color", Color3.new(1, 1, 1))
  soft(I[307], "Material", Enum.Material.SmoothPlastic)
  soft(I[307], "Transparency", 1)
  pcall(function() I[307].DoubleSided = true end)
  I[307].Anchored = true; I[307].CanCollide = false; I[307].CanQuery = false; I[307].CanTouch = false; I[307].CastShadow = false
  I[307].Parent = folder
  I[308] = Instance.new("SurfaceAppearance"); I[308].Name = "Look"
  I[308]:SetAttribute("SimPath", "BreakBit7.Look")
  soft(I[308], "Color", Color3.new(0.9622, 1.0415, 1.035))
  I[308].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[308], tex(assets, "sim:cc_ice__em"))
  soft(I[308], "EmissiveStrength", 1.1)
  soft(I[308], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[308].Parent = I[307]
  I[309] = meshPart(assets, "sim:cc_chunk_1"); I[309].Name = "BreakBit8"
  I[309]:SetAttribute("SimPath", "BreakBit8")
  soft(I[309], "CFrame", CFrame.new(-0.0626, 2.5249, 1.753, -0.7822, 0, 0.623, -0.317, -0.8609, -0.398, 0.5363, -0.5088, 0.6734))
  soft(I[309], "Size", Vector3.new(0.4926, 0.7656, 0.3789))
  soft(I[309], "Color", Color3.new(1, 1, 1))
  soft(I[309], "Material", Enum.Material.SmoothPlastic)
  soft(I[309], "Transparency", 1)
  pcall(function() I[309].DoubleSided = true end)
  I[309].Anchored = true; I[309].CanCollide = false; I[309].CanQuery = false; I[309].CanTouch = false; I[309].CastShadow = false
  I[309].Parent = folder
  I[310] = Instance.new("SurfaceAppearance"); I[310].Name = "Look"
  I[310]:SetAttribute("SimPath", "BreakBit8.Look")
  soft(I[310], "Color", Color3.new(0.9787, 0.886, 1.0899))
  I[310].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[310], tex(assets, "sim:cc_ice__em"))
  soft(I[310], "EmissiveStrength", 1.1)
  soft(I[310], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[310].Parent = I[309]
  I[311] = meshPart(assets, "sim:cc_chunk_2"); I[311].Name = "BreakBit9"
  I[311]:SetAttribute("SimPath", "BreakBit9")
  soft(I[311], "CFrame", CFrame.new(-0.485, 2.381, 2.2099, 0.9156, 0, -0.4022, 0.0417, 0.9946, 0.0949, 0.4, -0.1037, 0.9106))
  soft(I[311], "Size", Vector3.new(0.6114, 0.8238, 0.5653))
  soft(I[311], "Color", Color3.new(1, 1, 1))
  soft(I[311], "Material", Enum.Material.SmoothPlastic)
  soft(I[311], "Transparency", 1)
  pcall(function() I[311].DoubleSided = true end)
  I[311].Anchored = true; I[311].CanCollide = false; I[311].CanQuery = false; I[311].CanTouch = false; I[311].CastShadow = false
  I[311].Parent = folder
  I[312] = Instance.new("SurfaceAppearance"); I[312].Name = "Look"
  I[312]:SetAttribute("SimPath", "BreakBit9.Look")
  soft(I[312], "Color", Color3.new(1.0986, 0.9081, 0.9612))
  I[312].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[312], tex(assets, "sim:cc_ice__em"))
  soft(I[312], "EmissiveStrength", 1.1)
  soft(I[312], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[312].Parent = I[311]
  I[313] = meshPart(assets, "sim:cc_chunk_0"); I[313].Name = "BreakBit10"
  I[313]:SetAttribute("SimPath", "BreakBit10")
  soft(I[313], "CFrame", CFrame.new(-0.5574, 2.2452, 1.7334, 0.0574, 0, 0.9984, -0.9848, -0.1641, 0.0566, 0.1638, -0.9864, -0.0094))
  soft(I[313], "Size", Vector3.new(0.4163, 0.6697, 0.3773))
  soft(I[313], "Color", Color3.new(1, 1, 1))
  soft(I[313], "Material", Enum.Material.SmoothPlastic)
  soft(I[313], "Transparency", 1)
  pcall(function() I[313].DoubleSided = true end)
  I[313].Anchored = true; I[313].CanCollide = false; I[313].CanQuery = false; I[313].CanTouch = false; I[313].CastShadow = false
  I[313].Parent = folder
  I[314] = Instance.new("SurfaceAppearance"); I[314].Name = "Look"
  I[314]:SetAttribute("SimPath", "BreakBit10.Look")
  soft(I[314], "Color", Color3.new(0.8749, 0.8954, 0.9079))
  I[314].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[314], tex(assets, "sim:cc_ice__em"))
  soft(I[314], "EmissiveStrength", 1.1)
  soft(I[314], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[314].Parent = I[313]
  I[315] = meshPart(assets, "sim:cc_chunk_1"); I[315].Name = "BreakBit11"
  I[315]:SetAttribute("SimPath", "BreakBit11")
  soft(I[315], "CFrame", CFrame.new(-0.0795, 2.3069, 2.2973, -0.8702, 0, 0.4926, 0.1559, 0.9486, 0.2753, -0.4673, 0.3164, -0.8255))
  soft(I[315], "Size", Vector3.new(0.8837, 1.3735, 0.6798))
  soft(I[315], "Color", Color3.new(1, 1, 1))
  soft(I[315], "Material", Enum.Material.SmoothPlastic)
  soft(I[315], "Transparency", 1)
  pcall(function() I[315].DoubleSided = true end)
  I[315].Anchored = true; I[315].CanCollide = false; I[315].CanQuery = false; I[315].CanTouch = false; I[315].CastShadow = false
  I[315].Parent = folder
  I[316] = Instance.new("SurfaceAppearance"); I[316].Name = "Look"
  I[316]:SetAttribute("SimPath", "BreakBit11.Look")
  soft(I[316], "Color", Color3.new(0.9813, 0.8953, 0.8734))
  I[316].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[316], tex(assets, "sim:cc_ice__em"))
  soft(I[316], "EmissiveStrength", 1.1)
  soft(I[316], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[316].Parent = I[315]
  I[317] = Instance.new("Part"); I[317].Name = "Snow"
  I[317]:SetAttribute("SimPath", "Snow")
  soft(I[317], "CFrame", CFrame.new(0, 9, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[317], "Size", Vector3.new(14, 0.4, 13))
  soft(I[317], "Transparency", 1)
  I[317].Anchored = true; I[317].CanCollide = false; I[317].CanQuery = false; I[317].CanTouch = false; I[317].CastShadow = false
  I[317].Parent = folder
  I[318] = Instance.new("ParticleEmitter"); I[318].Name = "Snow"
  I[318]:SetAttribute("SimPath", "Snow.Snow")
  soft(I[318], "Acceleration", Vector3.new(1.5, -1, 0))
  soft(I[318], "Brightness", 6)
  soft(I[318], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[318], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[318], "Enabled", true)
  soft(I[318], "Lifetime", NumberRange.new(1, 1.7))
  soft(I[318], "LightEmission", 0.6)
  soft(I[318], "LightInfluence", 0)
  soft(I[318], "Rate", 0)
  soft(I[318], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.15, 0.18, 0.07), NumberSequenceKeypoint.new(0.8, 0.14, 0.05), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[318], "Speed", NumberRange.new(3, 7))
  soft(I[318], "SpreadAngle", Vector2.new(25, 25))
  I[318].Texture = tex(assets, "sim:glow_soft")
  I[318].Rate = 0
  I[318].Parent = I[317]
  I[319] = Instance.new("ParticleEmitter"); I[319].Name = "Flakes"
  I[319]:SetAttribute("SimPath", "Snow.Flakes")
  soft(I[319], "Brightness", 6)
  soft(I[319], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[319], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[319], "Enabled", true)
  soft(I[319], "Lifetime", NumberRange.new(1, 1.6))
  soft(I[319], "LightEmission", 0.6)
  soft(I[319], "LightInfluence", 0)
  soft(I[319], "Rate", 0)
  soft(I[319], "RotSpeed", NumberRange.new(-90, 90))
  soft(I[319], "Rotation", NumberRange.new(0, 360))
  soft(I[319], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.375, 0.15), NumberSequenceKeypoint.new(0.8, 0.3, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[319], "Speed", NumberRange.new(3, 6))
  soft(I[319], "SpreadAngle", Vector2.new(30, 30))
  I[319].Texture = tex(assets, "sim:cc_flake")
  I[319].Rate = 0
  I[319].Parent = I[317]
  I[320] = Instance.new("Part"); I[320].Name = "After"
  I[320]:SetAttribute("SimPath", "After")
  soft(I[320], "CFrame", CFrame.new(0, 3.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[320], "Size", Vector3.new(10, 7, 9))
  soft(I[320], "Transparency", 1)
  soft(I[320], "Shape", Enum.PartType.Ball)
  I[320].Anchored = true; I[320].CanCollide = false; I[320].CanQuery = false; I[320].CanTouch = false; I[320].CastShadow = false
  I[320].Parent = folder
  I[321] = Instance.new("ParticleEmitter"); I[321].Name = "Star"
  I[321]:SetAttribute("SimPath", "After.Star")
  soft(I[321], "Brightness", 4)
  soft(I[321], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[321], "Enabled", true)
  soft(I[321], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[321], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[321], "FlipbookStartRandom", true)
  soft(I[321], "Lifetime", NumberRange.new(0.3, 0.5))
  soft(I[321], "LightEmission", 0.9)
  soft(I[321], "LightInfluence", 0)
  soft(I[321], "Rate", 0)
  soft(I[321], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[321], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[321], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 0.85, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[321], "Speed", NumberRange.new(0.1, 0.1))
  I[321].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[321], "ZOffset", 3)
  I[321].Rate = 0
  I[321].Parent = I[320]
  I[322] = Instance.new("Part"); I[322].Name = "Lamp"
  I[322]:SetAttribute("SimPath", "Lamp")
  soft(I[322], "CFrame", CFrame.new(0, 4, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[322], "Size", Vector3.new(1, 1, 1))
  soft(I[322], "Transparency", 1)
  I[322].Anchored = true; I[322].CanCollide = false; I[322].CanQuery = false; I[322].CanTouch = false; I[322].CastShadow = false
  I[322].Parent = folder
  I[323] = Instance.new("PointLight"); I[323].Name = "L"
  I[323]:SetAttribute("SimPath", "Lamp.L")
  soft(I[323], "Brightness", 0)
  soft(I[323], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[323], "Enabled", true)
  soft(I[323], "Range", 32)
  I[323].Parent = I[322]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin00.T0" then I[12].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin00.T1" then I[12].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin01.T0" then I[16].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin01.T1" then I[16].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin02.T0" then I[20].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin02.T1" then I[20].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin03.T0" then I[24].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin03.T1" then I[24].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin10.T0" then I[28].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin10.T1" then I[28].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin11.T0" then I[32].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin11.T1" then I[32].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin12.T0" then I[36].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin12.T1" then I[36].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin13.T0" then I[40].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin13.T1" then I[40].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin20.T0" then I[44].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin20.T1" then I[44].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin21.T0" then I[48].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin21.T1" then I[48].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin22.T0" then I[52].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin22.T1" then I[52].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin23.T0" then I[56].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin23.T1" then I[56].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin30.T0" then I[60].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin30.T1" then I[60].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin31.T0" then I[64].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin31.T1" then I[64].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin32.T0" then I[68].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin32.T1" then I[68].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin33.T0" then I[72].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin33.T1" then I[72].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin40.T0" then I[76].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin40.T1" then I[76].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin41.T0" then I[80].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin41.T1" then I[80].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin42.T0" then I[84].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin42.T1" then I[84].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin43.T0" then I[88].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Spin43.T1" then I[88].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Punch0.T0" then I[244].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Punch0.T1" then I[244].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Punch1.T0" then I[268].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Punch1.T1" then I[268].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(9.6, 6.6, -17.6), Vector3.new(0, 3.5, 0)); cam.FieldOfView = 50 end
  task.delay(0.1000, function() local x = find(h, "Spin00"); local P = {Vector3.new(4.323, 0.3, 1.573), Vector3.new(3.867, 0.367, 2.416), Vector3.new(3.251, 0.433, 3.14), Vector3.new(2.505, 0.5, 3.714), Vector3.new(1.663, 0.567, 4.117), Vector3.new(0.764, 0.633, 4.333), Vector3.new(-0.152, 0.7, 4.357), Vector3.new(-1.045, 0.767, 4.192), Vector3.new(-1.876, 0.833, 3.847), Vector3.new(-2.61, 0.9, 3.341), Vector3.new(-3.217, 0.967, 2.7), Vector3.new(-3.673, 1.033, 1.953), Vector3.new(-3.96, 1.1, 1.136), Vector3.new(-4.07, 1.167, 0.285), Vector3.new(-4.001, 1.233, -0.562), Vector3.new(-3.759, 1.3, -1.368), Vector3.new(-3.358, 1.367, -2.098), Vector3.new(-2.82, 1.433, -2.723), Vector3.new(-2.17, 1.5, -3.217), Vector3.new(-1.438, 1.567, -3.56), Vector3.new(-0.66, 1.633, -3.742), Vector3.new(0.131, 1.7, -3.758), Vector3.new(0.9, 1.767, -3.61), Vector3.new(1.613, 1.833, -3.308), Vector3.new(2.241, 1.9, -2.868), Vector3.new(2.758, 1.967, -2.314), Vector3.new(3.143, 2.033, -1.671), Vector3.new(3.384, 2.1, -0.97), Vector3.new(3.472, 2.167, -0.243), Vector3.new(3.407, 2.233, 0.479), Vector3.new(3.195, 2.3, 1.163)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.62, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1000, function() local x = find(h, "Spin00.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1000, function() local x = find(h, "Spin02"); local P = {Vector3.new(-4.323, 0.3, -1.573), Vector3.new(-3.867, 0.367, -2.416), Vector3.new(-3.251, 0.433, -3.14), Vector3.new(-2.505, 0.5, -3.714), Vector3.new(-1.663, 0.567, -4.117), Vector3.new(-0.764, 0.633, -4.333), Vector3.new(0.152, 0.7, -4.357), Vector3.new(1.045, 0.767, -4.192), Vector3.new(1.876, 0.833, -3.847), Vector3.new(2.61, 0.9, -3.341), Vector3.new(3.217, 0.967, -2.7), Vector3.new(3.673, 1.033, -1.953), Vector3.new(3.96, 1.1, -1.136), Vector3.new(4.07, 1.167, -0.285), Vector3.new(4.001, 1.233, 0.562), Vector3.new(3.759, 1.3, 1.368), Vector3.new(3.358, 1.367, 2.098), Vector3.new(2.82, 1.433, 2.723), Vector3.new(2.17, 1.5, 3.217), Vector3.new(1.438, 1.567, 3.56), Vector3.new(0.66, 1.633, 3.742), Vector3.new(-0.131, 1.7, 3.758), Vector3.new(-0.9, 1.767, 3.61), Vector3.new(-1.613, 1.833, 3.308), Vector3.new(-2.241, 1.9, 2.868), Vector3.new(-2.758, 1.967, 2.314), Vector3.new(-3.143, 2.033, 1.671), Vector3.new(-3.384, 2.1, 0.97), Vector3.new(-3.472, 2.167, 0.243), Vector3.new(-3.407, 2.233, -0.479), Vector3.new(-3.195, 2.3, -1.163)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.62, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1000, function() local x = find(h, "Spin02.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1000, function() if h.screen == false then return end; camfx("shake", {amp = 0.06, freq = 24, time = 0.3}) end)
  task.delay(0.1500, function() local x = find(h, "Floor0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.1500, function() local x = find(h, "Floor0"); TweenService:Create(x, TweenInfo.new(1.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(13, 0.05, 13)}):Play() end)
  task.delay(0.1500, function() local x = find(h, "Floor1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.1500, function() local x = find(h, "Floor1"); TweenService:Create(x, TweenInfo.new(1.6500000000000001, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(9.62, 0.05, 9.62)}):Play() end)
  task.delay(0.1500, function() local x = find(h, "Floor2"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.1500, function() local x = find(h, "Floor2"); TweenService:Create(x, TweenInfo.new(1.7000000000000002, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(6.24, 0.05, 6.24)}):Play() end)
  task.delay(0.1500, function() local x = find(h, "Floor3"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.1500, function() local x = find(h, "Floor3"); TweenService:Create(x, TweenInfo.new(1.75, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(14.95, 0.05, 14.95)}):Play() end)
  task.delay(0.1500, function() local x = find(h, "Spin01"); local P = {Vector3.new(-1.573, 0.3, 4.323), Vector3.new(-2.416, 0.367, 3.867), Vector3.new(-3.14, 0.433, 3.251), Vector3.new(-3.714, 0.5, 2.505), Vector3.new(-4.117, 0.567, 1.663), Vector3.new(-4.333, 0.633, 0.764), Vector3.new(-4.357, 0.7, -0.152), Vector3.new(-4.192, 0.767, -1.045), Vector3.new(-3.847, 0.833, -1.876), Vector3.new(-3.341, 0.9, -2.61), Vector3.new(-2.7, 0.967, -3.217), Vector3.new(-1.953, 1.033, -3.673), Vector3.new(-1.136, 1.1, -3.96), Vector3.new(-0.285, 1.167, -4.07), Vector3.new(0.562, 1.233, -4.001), Vector3.new(1.368, 1.3, -3.759), Vector3.new(2.098, 1.367, -3.358), Vector3.new(2.723, 1.433, -2.82), Vector3.new(3.217, 1.5, -2.17), Vector3.new(3.56, 1.567, -1.438), Vector3.new(3.742, 1.633, -0.66), Vector3.new(3.758, 1.7, 0.131), Vector3.new(3.61, 1.767, 0.9), Vector3.new(3.308, 1.833, 1.613), Vector3.new(2.868, 1.9, 2.241), Vector3.new(2.314, 1.967, 2.758), Vector3.new(1.671, 2.033, 3.143), Vector3.new(0.97, 2.1, 3.384), Vector3.new(0.243, 2.167, 3.472), Vector3.new(-0.479, 2.233, 3.407), Vector3.new(-1.163, 2.3, 3.195)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.62, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1500, function() local x = find(h, "Spin01.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1500, function() local x = find(h, "Spin03"); local P = {Vector3.new(1.573, 0.3, -4.323), Vector3.new(2.416, 0.367, -3.867), Vector3.new(3.14, 0.433, -3.251), Vector3.new(3.714, 0.5, -2.505), Vector3.new(4.117, 0.567, -1.663), Vector3.new(4.333, 0.633, -0.764), Vector3.new(4.357, 0.7, 0.152), Vector3.new(4.192, 0.767, 1.045), Vector3.new(3.847, 0.833, 1.876), Vector3.new(3.341, 0.9, 2.61), Vector3.new(2.7, 0.967, 3.217), Vector3.new(1.953, 1.033, 3.673), Vector3.new(1.136, 1.1, 3.96), Vector3.new(0.285, 1.167, 4.07), Vector3.new(-0.562, 1.233, 4.001), Vector3.new(-1.368, 1.3, 3.759), Vector3.new(-2.098, 1.367, 3.358), Vector3.new(-2.723, 1.433, 2.82), Vector3.new(-3.217, 1.5, 2.17), Vector3.new(-3.56, 1.567, 1.438), Vector3.new(-3.742, 1.633, 0.66), Vector3.new(-3.758, 1.7, -0.131), Vector3.new(-3.61, 1.767, -0.9), Vector3.new(-3.308, 1.833, -1.613), Vector3.new(-2.868, 1.9, -2.241), Vector3.new(-2.314, 1.967, -2.758), Vector3.new(-1.671, 2.033, -3.143), Vector3.new(-0.97, 2.1, -3.384), Vector3.new(-0.243, 2.167, -3.472), Vector3.new(0.479, 2.233, -3.407), Vector3.new(1.163, 2.3, -3.195)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.62, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1500, function() local x = find(h, "Spin03.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.2000, function() local x = find(h, "Drift0"); local P = {Vector3.new(4.2, 0.8, 0), Vector3.new(4.043, 0.824, 1.083), Vector3.new(3.613, 0.847, 2.086), Vector3.new(2.94, 0.871, 2.94), Vector3.new(2.072, 0.894, 3.589), Vector3.new(1.069, 0.918, 3.99), Vector3.new(0, 0.942, 4.117), Vector3.new(-1.062, 0.965, 3.963), Vector3.new(-2.044, 0.989, 3.541), Vector3.new(-2.881, 1.012, 2.881), Vector3.new(-3.517, 1.036, 2.031), Vector3.new(-3.909, 1.06, 1.047), Vector3.new(-4.033, 1.083, 0), Vector3.new(-3.882, 1.107, -1.04), Vector3.new(-3.469, 1.131, -2.003), Vector3.new(-2.823, 1.154, -2.823), Vector3.new(-1.989, 1.178, -3.445), Vector3.new(-1.026, 1.201, -3.829), Vector3.new(0, 1.225, -3.95), Vector3.new(1.019, 1.249, -3.802), Vector3.new(1.961, 1.272, -3.397), Vector3.new(2.764, 1.296, -2.764), Vector3.new(3.373, 1.319, -1.947), Vector3.new(3.748, 1.343, -1.004), Vector3.new(3.867, 1.367, 0), Vector3.new(3.721, 1.39, 0.997), Vector3.new(3.325, 1.414, 1.919), Vector3.new(2.705, 1.438, 2.705), Vector3.new(1.906, 1.461, 3.301), Vector3.new(0.983, 1.485, 3.668), Vector3.new(0, 1.508, 3.783), Vector3.new(-0.976, 1.532, 3.641), Vector3.new(-1.878, 1.556, 3.252), Vector3.new(-2.646, 1.579, 2.646), Vector3.new(-3.228, 1.603, 1.864), Vector3.new(-3.587, 1.626, 0.961), Vector3.new(-3.7, 1.65, 0), Vector3.new(-3.561, 1.674, -0.954), Vector3.new(-3.18, 1.697, -1.836), Vector3.new(-2.587, 1.721, -2.587), Vector3.new(-1.822, 1.744, -3.156), Vector3.new(-0.94, 1.768, -3.507), Vector3.new(0, 1.792, -3.617), Vector3.new(0.932, 1.815, -3.48), Vector3.new(1.794, 1.839, -3.108), Vector3.new(2.528, 1.863, -2.528), Vector3.new(3.084, 1.886, -1.781), Vector3.new(3.426, 1.91, -0.918), Vector3.new(3.533, 1.933, 0), Vector3.new(3.4, 1.957, 0.911), Vector3.new(3.036, 1.981, 1.753), Vector3.new(2.469, 2.004, 2.469), Vector3.new(1.739, 2.028, 3.012), Vector3.new(0.897, 2.051, 3.346), Vector3.new(0, 2.075, 3.45), Vector3.new(-0.889, 2.099, 3.319), Vector3.new(-1.711, 2.122, 2.964), Vector3.new(-2.41, 2.146, 2.41), Vector3.new(-2.94, 2.169, 1.697), Vector3.new(-3.265, 2.193, 0.875), Vector3.new(-3.367, 2.217, 0), Vector3.new(-3.239, 2.24, -0.868), Vector3.new(-2.892, 2.264, -1.669), Vector3.new(-2.351, 2.288, -2.351), Vector3.new(-1.656, 2.311, -2.868), Vector3.new(-0.853, 2.335, -3.185), Vector3.new(0, 2.358, -3.283), Vector3.new(0.846, 2.382, -3.158), Vector3.new(1.628, 2.406, -2.819), Vector3.new(2.292, 2.429, -2.292), Vector3.new(2.795, 2.453, -1.614), Vector3.new(3.104, 2.476, -0.832), Vector3.new(3.2, 2.5, 0), Vector3.new(3.078, 2.524, 0.825), Vector3.new(2.747, 2.547, 1.586), Vector3.new(2.233, 2.571, 2.233), Vector3.new(1.572, 2.594, 2.723), Vector3.new(0.81, 2.618, 3.024), Vector3.new(0, 2.642, 3.117), Vector3.new(-0.803, 2.665, 2.997), Vector3.new(-1.544, 2.689, 2.675), Vector3.new(-2.174, 2.712, 2.174), Vector3.new(-2.651, 2.736, 1.531), Vector3.new(-2.943, 2.76, 0.789), Vector3.new(-3.033, 2.783, 0), Vector3.new(-2.917, 2.807, -0.781), Vector3.new(-2.603, 2.831, -1.503), Vector3.new(-2.115, 2.854, -2.115), Vector3.new(-1.489, 2.878, -2.579), Vector3.new(-0.767, 2.901, -2.863), Vector3.new(0, 2.925, -2.95), Vector3.new(0.76, 2.949, -2.836), Vector3.new(1.461, 2.972, -2.531), Vector3.new(2.057, 2.996, -2.057), Vector3.new(2.507, 3.019, -1.447), Vector3.new(2.782, 3.043, -0.746), Vector3.new(2.867, 3.067, 0), Vector3.new(2.756, 3.09, 0.738), Vector3.new(2.459, 3.114, 1.419), Vector3.new(1.998, 3.138, 1.998), Vector3.new(1.406, 3.161, 2.434), Vector3.new(0.724, 3.185, 2.702), Vector3.new(0, 3.208, 2.783), Vector3.new(-0.717, 3.232, 2.675), Vector3.new(-1.378, 3.256, 2.386), Vector3.new(-1.939, 3.279, 1.939), Vector3.new(-2.362, 3.303, 1.364), Vector3.new(-2.621, 3.326, 0.702), Vector3.new(-2.7, 3.35, 0), Vector3.new(-2.595, 3.374, -0.695), Vector3.new(-2.314, 3.397, -1.336), Vector3.new(-1.88, 3.421, -1.88), Vector3.new(-1.322, 3.444, -2.29), Vector3.new(-0.681, 3.468, -2.541), Vector3.new(0, 3.492, -2.617), Vector3.new(0.674, 3.515, -2.514), Vector3.new(1.294, 3.539, -2.242), Vector3.new(1.821, 3.562, -1.821), Vector3.new(2.218, 3.586, -1.281), Vector3.new(2.46, 3.61, -0.659), Vector3.new(2.533, 3.633, 0), Vector3.new(2.434, 3.657, 0.652), Vector3.new(2.17, 3.681, 1.253), Vector3.new(1.762, 3.704, 1.762), Vector3.new(1.239, 3.728, 2.146), Vector3.new(0.638, 3.751, 2.38), Vector3.new(0, 3.775, 2.45), Vector3.new(-0.631, 3.799, 2.353), Vector3.new(-1.211, 3.822, 2.098), Vector3.new(-1.703, 3.846, 1.703), Vector3.new(-2.074, 3.869, 1.197), Vector3.new(-2.299, 3.893, 0.616), Vector3.new(-2.367, 3.917, 0), Vector3.new(-2.273, 3.94, -0.609), Vector3.new(-2.026, 3.964, -1.169), Vector3.new(-1.644, 3.987, -1.644), Vector3.new(-1.156, 4.011, -2.001), Vector3.new(-0.595, 4.035, -2.219), Vector3.new(0, 4.058, -2.283), Vector3.new(0.587, 4.082, -2.192), Vector3.new(1.128, 4.106, -1.953), Vector3.new(1.585, 4.129, -1.585), Vector3.new(1.929, 4.153, -1.114), Vector3.new(2.138, 4.176, -0.573), Vector3.new(2.2, 4.2, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.9500000000000002, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.2000, function() local x = find(h, "Drift0.Snow"); if not x then return end; x.Rate = 26 end)
  task.delay(0.2000, function() local x = find(h, "Drift0.Snow"); if not x then return end; x.Enabled = true task.delay(1.9000000000000001, function() local x = find(h, "Drift0.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.2000, function() local x = find(h, "Drift0.Flake"); if not x then return end; x.Rate = 10 end)
  task.delay(0.2000, function() local x = find(h, "Drift0.Flake"); if not x then return end; x.Enabled = true task.delay(1.9000000000000001, function() local x = find(h, "Drift0.Flake"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.2000, function() local x = find(h, "Drift1"); local P = {Vector3.new(-2.1, 0.8, 3.637), Vector3.new(-2.96, 0.824, 2.96), Vector3.new(-3.613, 0.847, 2.086), Vector3.new(-4.017, 0.871, 1.076), Vector3.new(-4.144, 0.894, 0), Vector3.new(-3.99, 0.918, -1.069), Vector3.new(-3.565, 0.942, -2.058), Vector3.new(-2.901, 0.965, -2.901), Vector3.new(-2.044, 0.989, -3.541), Vector3.new(-1.055, 1.012, -3.936), Vector3.new(0, 1.036, -4.061), Vector3.new(1.047, 1.06, -3.909), Vector3.new(2.017, 1.083, -3.493), Vector3.new(2.842, 1.107, -2.842), Vector3.new(3.469, 1.131, -2.003), Vector3.new(3.856, 1.154, -1.033), Vector3.new(3.978, 1.178, 0), Vector3.new(3.829, 1.201, 1.026), Vector3.new(3.421, 1.225, 1.975), Vector3.new(2.783, 1.249, 2.783), Vector3.new(1.961, 1.272, 3.397), Vector3.new(1.012, 1.296, 3.775), Vector3.new(0, 1.319, 3.894), Vector3.new(-1.004, 1.343, 3.748), Vector3.new(-1.933, 1.367, 3.349), Vector3.new(-2.724, 1.39, 2.724), Vector3.new(-3.325, 1.414, 1.919), Vector3.new(-3.695, 1.438, 0.99), Vector3.new(-3.811, 1.461, 0), Vector3.new(-3.668, 1.485, -0.983), Vector3.new(-3.276, 1.508, -1.892), Vector3.new(-2.665, 1.532, -2.665), Vector3.new(-1.878, 1.556, -3.252), Vector3.new(-0.968, 1.579, -3.614), Vector3.new(0, 1.603, -3.728), Vector3.new(0.961, 1.626, -3.587), Vector3.new(1.85, 1.65, -3.204), Vector3.new(2.606, 1.674, -2.606), Vector3.new(3.18, 1.697, -1.836), Vector3.new(3.534, 1.721, -0.947), Vector3.new(3.644, 1.744, 0), Vector3.new(3.507, 1.768, 0.94), Vector3.new(3.132, 1.792, 1.808), Vector3.new(2.548, 1.815, 2.548), Vector3.new(1.794, 1.839, 3.108), Vector3.new(0.925, 1.863, 3.453), Vector3.new(0, 1.886, 3.561), Vector3.new(-0.918, 1.91, 3.426), Vector3.new(-1.767, 1.933, 3.06), Vector3.new(-2.489, 1.957, 2.489), Vector3.new(-3.036, 1.981, 1.753), Vector3.new(-3.373, 2.004, 0.904), Vector3.new(-3.478, 2.028, 0), Vector3.new(-3.346, 2.051, -0.897), Vector3.new(-2.988, 2.075, -1.725), Vector3.new(-2.43, 2.099, -2.43), Vector3.new(-1.711, 2.122, -2.964), Vector3.new(-0.882, 2.146, -3.292), Vector3.new(0, 2.169, -3.394), Vector3.new(0.875, 2.193, -3.265), Vector3.new(1.683, 2.217, -2.916), Vector3.new(2.371, 2.24, -2.371), Vector3.new(2.892, 2.264, -1.669), Vector3.new(3.212, 2.288, -0.861), Vector3.new(3.311, 2.311, 0), Vector3.new(3.185, 2.335, 0.853), Vector3.new(2.843, 2.358, 1.642), Vector3.new(2.312, 2.382, 2.312), Vector3.new(1.628, 2.406, 2.819), Vector3.new(0.839, 2.429, 3.131), Vector3.new(0, 2.453, 3.228), Vector3.new(-0.832, 2.476, 3.104), Vector3.new(-1.6, 2.5, 2.771), Vector3.new(-2.253, 2.524, 2.253), Vector3.new(-2.747, 2.547, 1.586), Vector3.new(-3.051, 2.571, 0.817), Vector3.new(-3.144, 2.594, 0), Vector3.new(-3.024, 2.618, -0.81), Vector3.new(-2.699, 2.642, -1.558), Vector3.new(-2.194, 2.665, -2.194), Vector3.new(-1.544, 2.689, -2.675), Vector3.new(-0.796, 2.712, -2.97), Vector3.new(0, 2.736, -3.061), Vector3.new(0.789, 2.76, -2.943), Vector3.new(1.517, 2.783, -2.627), Vector3.new(2.135, 2.807, -2.135), Vector3.new(2.603, 2.831, -1.503), Vector3.new(2.89, 2.854, -0.774), Vector3.new(2.978, 2.878, 0), Vector3.new(2.863, 2.901, 0.767), Vector3.new(2.555, 2.925, 1.475), Vector3.new(2.076, 2.949, 2.076), Vector3.new(1.461, 2.972, 2.531), Vector3.new(0.753, 2.996, 2.809), Vector3.new(0, 3.019, 2.894), Vector3.new(-0.746, 3.043, 2.782), Vector3.new(-1.433, 3.067, 2.483), Vector3.new(-2.017, 3.09, 2.017), Vector3.new(-2.459, 3.114, 1.419), Vector3.new(-2.729, 3.138, 0.731), Vector3.new(-2.811, 3.161, 0), Vector3.new(-2.702, 3.185, -0.724), Vector3.new(-2.41, 3.208, -1.392), Vector3.new(-1.958, 3.232, -1.958), Vector3.new(-1.378, 3.256, -2.386), Vector3.new(-0.71, 3.279, -2.648), Vector3.new(0, 3.303, -2.728), Vector3.new(0.702, 3.326, -2.621), Vector3.new(1.35, 3.35, -2.338), Vector3.new(1.899, 3.374, -1.899), Vector3.new(2.314, 3.397, -1.336), Vector3.new(2.568, 3.421, -0.688), Vector3.new(2.644, 3.444, 0), Vector3.new(2.541, 3.468, 0.681), Vector3.new(2.266, 3.492, 1.308), Vector3.new(1.84, 3.515, 1.84), Vector3.new(1.294, 3.539, 2.242), Vector3.new(0.666, 3.562, 2.487), Vector3.new(0, 3.586, 2.561), Vector3.new(-0.659, 3.61, 2.46), Vector3.new(-1.267, 3.633, 2.194), Vector3.new(-1.782, 3.657, 1.782), Vector3.new(-2.17, 3.681, 1.253), Vector3.new(-2.407, 3.704, 0.645), Vector3.new(-2.478, 3.728, 0), Vector3.new(-2.38, 3.751, -0.638), Vector3.new(-2.122, 3.775, -1.225), Vector3.new(-1.723, 3.799, -1.723), Vector3.new(-1.211, 3.822, -2.098), Vector3.new(-0.623, 3.846, -2.326), Vector3.new(0, 3.869, -2.394), Vector3.new(0.616, 3.893, -2.299), Vector3.new(1.183, 3.917, -2.05), Vector3.new(1.664, 3.94, -1.664), Vector3.new(2.026, 3.964, -1.169), Vector3.new(2.246, 3.987, -0.602), Vector3.new(2.311, 4.011, 0), Vector3.new(2.219, 4.035, 0.595), Vector3.new(1.977, 4.058, 1.142), Vector3.new(1.605, 4.082, 1.605), Vector3.new(1.128, 4.106, 1.953), Vector3.new(0.58, 4.129, 2.165), Vector3.new(0, 4.153, 2.228), Vector3.new(-0.573, 4.176, 2.138), Vector3.new(-1.1, 4.2, 1.905)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.9500000000000002, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.2000, function() local x = find(h, "Drift1.Snow"); if not x then return end; x.Rate = 26 end)
  task.delay(0.2000, function() local x = find(h, "Drift1.Snow"); if not x then return end; x.Enabled = true task.delay(1.9000000000000001, function() local x = find(h, "Drift1.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.2000, function() local x = find(h, "Drift1.Flake"); if not x then return end; x.Rate = 10 end)
  task.delay(0.2000, function() local x = find(h, "Drift1.Flake"); if not x then return end; x.Enabled = true task.delay(1.9000000000000001, function() local x = find(h, "Drift1.Flake"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.2000, function() local x = find(h, "Drift2"); local P = {Vector3.new(-2.1, 0.8, -3.637), Vector3.new(-1.083, 0.824, -4.043), Vector3.new(0, 0.847, -4.172), Vector3.new(1.076, 0.871, -4.017), Vector3.new(2.072, 0.894, -3.589), Vector3.new(2.921, 0.918, -2.921), Vector3.new(3.565, 0.942, -2.058), Vector3.new(3.963, 0.965, -1.062), Vector3.new(4.089, 0.989, 0), Vector3.new(3.936, 1.012, 1.055), Vector3.new(3.517, 1.036, 2.031), Vector3.new(2.862, 1.06, 2.862), Vector3.new(2.017, 1.083, 3.493), Vector3.new(1.04, 1.107, 3.882), Vector3.new(0, 1.131, 4.006), Vector3.new(-1.033, 1.154, 3.856), Vector3.new(-1.989, 1.178, 3.445), Vector3.new(-2.803, 1.201, 2.803), Vector3.new(-3.421, 1.225, 1.975), Vector3.new(-3.802, 1.249, 1.019), Vector3.new(-3.922, 1.272, 0), Vector3.new(-3.775, 1.296, -1.012), Vector3.new(-3.373, 1.319, -1.947), Vector3.new(-2.744, 1.343, -2.744), Vector3.new(-1.933, 1.367, -3.349), Vector3.new(-0.997, 1.39, -3.721), Vector3.new(0, 1.414, -3.839), Vector3.new(0.99, 1.438, -3.695), Vector3.new(1.906, 1.461, -3.301), Vector3.new(2.685, 1.485, -2.685), Vector3.new(3.276, 1.508, -1.892), Vector3.new(3.641, 1.532, -0.976), Vector3.new(3.756, 1.556, 0), Vector3.new(3.614, 1.579, 0.968), Vector3.new(3.228, 1.603, 1.864), Vector3.new(2.626, 1.626, 2.626), Vector3.new(1.85, 1.65, 3.204), Vector3.new(0.954, 1.674, 3.561), Vector3.new(0, 1.697, 3.672), Vector3.new(-0.947, 1.721, 3.534), Vector3.new(-1.822, 1.744, 3.156), Vector3.new(-2.567, 1.768, 2.567), Vector3.new(-3.132, 1.792, 1.808), Vector3.new(-3.48, 1.815, 0.932), Vector3.new(-3.589, 1.839, 0), Vector3.new(-3.453, 1.863, -0.925), Vector3.new(-3.084, 1.886, -1.781), Vector3.new(-2.508, 1.91, -2.508), Vector3.new(-1.767, 1.933, -3.06), Vector3.new(-0.911, 1.957, -3.4), Vector3.new(0, 1.981, -3.506), Vector3.new(0.904, 2.004, -3.373), Vector3.new(1.739, 2.028, -3.012), Vector3.new(2.449, 2.051, -2.449), Vector3.new(2.988, 2.075, -1.725), Vector3.new(3.319, 2.099, -0.889), Vector3.new(3.422, 2.122, 0), Vector3.new(3.292, 2.146, 0.882), Vector3.new(2.94, 2.169, 1.697), Vector3.new(2.39, 2.193, 2.39), Vector3.new(1.683, 2.217, 2.916), Vector3.new(0.868, 2.24, 3.239), Vector3.new(0, 2.264, 3.339), Vector3.new(-0.861, 2.288, 3.212), Vector3.new(-1.656, 2.311, 2.868), Vector3.new(-2.331, 2.335, 2.331), Vector3.new(-2.843, 2.358, 1.642), Vector3.new(-3.158, 2.382, 0.846), Vector3.new(-3.256, 2.406, 0), Vector3.new(-3.131, 2.429, -0.839), Vector3.new(-2.795, 2.453, -1.614), Vector3.new(-2.273, 2.476, -2.273), Vector3.new(-1.6, 2.5, -2.771), Vector3.new(-0.825, 2.524, -3.078), Vector3.new(0, 2.547, -3.172), Vector3.new(0.817, 2.571, -3.051), Vector3.new(1.572, 2.594, -2.723), Vector3.new(2.214, 2.618, -2.214), Vector3.new(2.699, 2.642, -1.558), Vector3.new(2.997, 2.665, -0.803), Vector3.new(3.089, 2.689, 0), Vector3.new(2.97, 2.712, 0.796), Vector3.new(2.651, 2.736, 1.531), Vector3.new(2.155, 2.76, 2.155), Vector3.new(1.517, 2.783, 2.627), Vector3.new(0.781, 2.807, 2.917), Vector3.new(0, 2.831, 3.006), Vector3.new(-0.774, 2.854, 2.89), Vector3.new(-1.489, 2.878, 2.579), Vector3.new(-2.096, 2.901, 2.096), Vector3.new(-2.555, 2.925, 1.475), Vector3.new(-2.836, 2.949, 0.76), Vector3.new(-2.922, 2.972, 0), Vector3.new(-2.809, 2.996, -0.753), Vector3.new(-2.507, 3.019, -1.447), Vector3.new(-2.037, 3.043, -2.037), Vector3.new(-1.433, 3.067, -2.483), Vector3.new(-0.738, 3.09, -2.756), Vector3.new(0, 3.114, -2.839), Vector3.new(0.731, 3.138, -2.729), Vector3.new(1.406, 3.161, -2.434), Vector3.new(1.978, 3.185, -1.978), Vector3.new(2.41, 3.208, -1.392), Vector3.new(2.675, 3.232, -0.717), Vector3.new(2.756, 3.256, 0), Vector3.new(2.648, 3.279, 0.71), Vector3.new(2.362, 3.303, 1.364), Vector3.new(1.919, 3.326, 1.919), Vector3.new(1.35, 3.35, 2.338), Vector3.new(0.695, 3.374, 2.595), Vector3.new(0, 3.397, 2.672), Vector3.new(-0.688, 3.421, 2.568), Vector3.new(-1.322, 3.444, 2.29), Vector3.new(-1.86, 3.468, 1.86), Vector3.new(-2.266, 3.492, 1.308), Vector3.new(-2.514, 3.515, 0.674), Vector3.new(-2.589, 3.539, 0), Vector3.new(-2.487, 3.562, -0.666), Vector3.new(-2.218, 3.586, -1.281), Vector3.new(-1.801, 3.61, -1.801), Vector3.new(-1.267, 3.633, -2.194), Vector3.new(-0.652, 3.657, -2.434), Vector3.new(0, 3.681, -2.506), Vector3.new(0.645, 3.704, -2.407), Vector3.new(1.239, 3.728, -2.146), Vector3.new(1.742, 3.751, -1.742), Vector3.new(2.122, 3.775, -1.225), Vector3.new(2.353, 3.799, -0.631), Vector3.new(2.422, 3.822, 0), Vector3.new(2.326, 3.846, 0.623), Vector3.new(2.074, 3.869, 1.197), Vector3.new(1.683, 3.893, 1.683), Vector3.new(1.183, 3.917, 2.05), Vector3.new(0.609, 3.94, 2.273), Vector3.new(0, 3.964, 2.339), Vector3.new(-0.602, 3.987, 2.246), Vector3.new(-1.156, 4.011, 2.001), Vector3.new(-1.624, 4.035, 1.624), Vector3.new(-1.977, 4.058, 1.142), Vector3.new(-2.192, 4.082, 0.587), Vector3.new(-2.256, 4.106, 0), Vector3.new(-2.165, 4.129, -0.58), Vector3.new(-1.929, 4.153, -1.114), Vector3.new(-1.565, 4.176, -1.565), Vector3.new(-1.1, 4.2, -1.905)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.9500000000000002, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.2000, function() local x = find(h, "Drift2.Snow"); if not x then return end; x.Rate = 26 end)
  task.delay(0.2000, function() local x = find(h, "Drift2.Snow"); if not x then return end; x.Enabled = true task.delay(1.9000000000000001, function() local x = find(h, "Drift2.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.2000, function() local x = find(h, "Drift2.Flake"); if not x then return end; x.Rate = 10 end)
  task.delay(0.2000, function() local x = find(h, "Drift2.Flake"); if not x then return end; x.Enabled = true task.delay(1.9000000000000001, function() local x = find(h, "Drift2.Flake"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6000, function() local x = find(h, "Spin10"); local P = {Vector3.new(3.994, 0.45, 1.454), Vector3.new(3.569, 0.534, 2.244), Vector3.new(2.992, 0.618, 2.922), Vector3.new(2.291, 0.701, 3.459), Vector3.new(1.498, 0.785, 3.832), Vector3.new(0.652, 0.869, 4.029), Vector3.new(-0.21, 0.953, 4.042), Vector3.new(-1.048, 1.036, 3.874), Vector3.new(-1.825, 1.12, 3.537), Vector3.new(-2.508, 1.204, 3.047), Vector3.new(-3.067, 1.288, 2.429), Vector3.new(-3.479, 1.372, 1.713), Vector3.new(-3.73, 1.455, 0.934), Vector3.new(-3.809, 1.539, 0.126), Vector3.new(-3.717, 1.623, -0.673), Vector3.new(-3.46, 1.707, -1.428), Vector3.new(-3.054, 1.791, -2.106), Vector3.new(-2.518, 1.874, -2.678), Vector3.new(-1.88, 1.958, -3.119), Vector3.new(-1.17, 2.042, -3.413), Vector3.new(-0.421, 2.126, -3.549), Vector3.new(0.334, 2.209, -3.525), Vector3.new(1.058, 2.293, -3.343), Vector3.new(1.722, 2.377, -3.016), Vector3.new(2.296, 2.461, -2.56), Vector3.new(2.757, 2.545, -1.999), Vector3.new(3.085, 2.628, -1.36), Vector3.new(3.269, 2.712, -0.672), Vector3.new(3.304, 2.796, 0.031), Vector3.new(3.19, 2.88, 0.719), Vector3.new(2.936, 2.964, 1.361), Vector3.new(2.557, 3.047, 1.929), Vector3.new(2.071, 3.131, 2.398), Vector3.new(1.503, 3.215, 2.751), Vector3.new(0.88, 3.299, 2.974), Vector3.new(0.231, 3.382, 3.059), Vector3.new(-0.414, 3.466, 3.005), Vector3.new(-1.026, 3.55, 2.819)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.57, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6000, function() local x = find(h, "Spin10.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.6000, function() local x = find(h, "Spin12"); local P = {Vector3.new(-3.994, 0.45, -1.454), Vector3.new(-3.569, 0.534, -2.244), Vector3.new(-2.992, 0.618, -2.922), Vector3.new(-2.291, 0.701, -3.459), Vector3.new(-1.498, 0.785, -3.832), Vector3.new(-0.652, 0.869, -4.029), Vector3.new(0.21, 0.953, -4.042), Vector3.new(1.048, 1.036, -3.874), Vector3.new(1.825, 1.12, -3.537), Vector3.new(2.508, 1.204, -3.047), Vector3.new(3.067, 1.288, -2.429), Vector3.new(3.479, 1.372, -1.713), Vector3.new(3.73, 1.455, -0.934), Vector3.new(3.809, 1.539, -0.126), Vector3.new(3.717, 1.623, 0.673), Vector3.new(3.46, 1.707, 1.428), Vector3.new(3.054, 1.791, 2.106), Vector3.new(2.518, 1.874, 2.678), Vector3.new(1.88, 1.958, 3.119), Vector3.new(1.17, 2.042, 3.413), Vector3.new(0.421, 2.126, 3.549), Vector3.new(-0.334, 2.209, 3.525), Vector3.new(-1.058, 2.293, 3.343), Vector3.new(-1.722, 2.377, 3.016), Vector3.new(-2.296, 2.461, 2.56), Vector3.new(-2.757, 2.545, 1.999), Vector3.new(-3.085, 2.628, 1.36), Vector3.new(-3.269, 2.712, 0.672), Vector3.new(-3.304, 2.796, -0.031), Vector3.new(-3.19, 2.88, -0.719), Vector3.new(-2.936, 2.964, -1.361), Vector3.new(-2.557, 3.047, -1.929), Vector3.new(-2.071, 3.131, -2.398), Vector3.new(-1.503, 3.215, -2.751), Vector3.new(-0.88, 3.299, -2.974), Vector3.new(-0.231, 3.382, -3.059), Vector3.new(0.414, 3.466, -3.005), Vector3.new(1.026, 3.55, -2.819)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.57, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6000, function() local x = find(h, "Spin12.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.6000, function() if h.screen == false then return end; camfx("shake", {amp = 0.1, freq = 24, time = 0.3}) end)
  task.delay(0.6500, function() local x = find(h, "Spin11"); local P = {Vector3.new(-1.454, 0.45, 3.994), Vector3.new(-2.244, 0.534, 3.569), Vector3.new(-2.922, 0.618, 2.992), Vector3.new(-3.459, 0.701, 2.291), Vector3.new(-3.832, 0.785, 1.498), Vector3.new(-4.029, 0.869, 0.652), Vector3.new(-4.042, 0.953, -0.21), Vector3.new(-3.874, 1.036, -1.048), Vector3.new(-3.537, 1.12, -1.825), Vector3.new(-3.047, 1.204, -2.508), Vector3.new(-2.429, 1.288, -3.067), Vector3.new(-1.713, 1.372, -3.479), Vector3.new(-0.934, 1.455, -3.73), Vector3.new(-0.126, 1.539, -3.809), Vector3.new(0.673, 1.623, -3.717), Vector3.new(1.428, 1.707, -3.46), Vector3.new(2.106, 1.791, -3.054), Vector3.new(2.678, 1.874, -2.518), Vector3.new(3.119, 1.958, -1.88), Vector3.new(3.413, 2.042, -1.17), Vector3.new(3.549, 2.126, -0.421), Vector3.new(3.525, 2.209, 0.334), Vector3.new(3.343, 2.293, 1.058), Vector3.new(3.016, 2.377, 1.722), Vector3.new(2.56, 2.461, 2.296), Vector3.new(1.999, 2.545, 2.757), Vector3.new(1.36, 2.628, 3.085), Vector3.new(0.672, 2.712, 3.269), Vector3.new(-0.031, 2.796, 3.304), Vector3.new(-0.719, 2.88, 3.19), Vector3.new(-1.361, 2.964, 2.936), Vector3.new(-1.929, 3.047, 2.557), Vector3.new(-2.398, 3.131, 2.071), Vector3.new(-2.751, 3.215, 1.503), Vector3.new(-2.974, 3.299, 0.88), Vector3.new(-3.059, 3.382, 0.231), Vector3.new(-3.005, 3.466, -0.414), Vector3.new(-2.819, 3.55, -1.026)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.57, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6500, function() local x = find(h, "Spin11.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.6500, function() local x = find(h, "Spin13"); local P = {Vector3.new(1.454, 0.45, -3.994), Vector3.new(2.244, 0.534, -3.569), Vector3.new(2.922, 0.618, -2.992), Vector3.new(3.459, 0.701, -2.291), Vector3.new(3.832, 0.785, -1.498), Vector3.new(4.029, 0.869, -0.652), Vector3.new(4.042, 0.953, 0.21), Vector3.new(3.874, 1.036, 1.048), Vector3.new(3.537, 1.12, 1.825), Vector3.new(3.047, 1.204, 2.508), Vector3.new(2.429, 1.288, 3.067), Vector3.new(1.713, 1.372, 3.479), Vector3.new(0.934, 1.455, 3.73), Vector3.new(0.126, 1.539, 3.809), Vector3.new(-0.673, 1.623, 3.717), Vector3.new(-1.428, 1.707, 3.46), Vector3.new(-2.106, 1.791, 3.054), Vector3.new(-2.678, 1.874, 2.518), Vector3.new(-3.119, 1.958, 1.88), Vector3.new(-3.413, 2.042, 1.17), Vector3.new(-3.549, 2.126, 0.421), Vector3.new(-3.525, 2.209, -0.334), Vector3.new(-3.343, 2.293, -1.058), Vector3.new(-3.016, 2.377, -1.722), Vector3.new(-2.56, 2.461, -2.296), Vector3.new(-1.999, 2.545, -2.757), Vector3.new(-1.36, 2.628, -3.085), Vector3.new(-0.672, 2.712, -3.269), Vector3.new(0.031, 2.796, -3.304), Vector3.new(0.719, 2.88, -3.19), Vector3.new(1.361, 2.964, -2.936), Vector3.new(1.929, 3.047, -2.557), Vector3.new(2.398, 3.131, -2.071), Vector3.new(2.751, 3.215, -1.503), Vector3.new(2.974, 3.299, -0.88), Vector3.new(3.059, 3.382, -0.231), Vector3.new(3.005, 3.466, 0.414), Vector3.new(2.819, 3.55, 1.026)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.57, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6500, function() local x = find(h, "Spin13.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7200, function() local x = find(h, "Spin00.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.7200, function() local x = find(h, "Spin02.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.7700, function() local x = find(h, "Spin01.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.7700, function() local x = find(h, "Spin03.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.0000, function() local x = find(h, "Spin20"); local P = {Vector3.new(3.665, 0.6, 1.334), Vector3.new(3.283, 0.693, 2.051), Vector3.new(2.764, 0.787, 2.669), Vector3.new(2.132, 0.88, 3.161), Vector3.new(1.418, 0.973, 3.509), Vector3.new(0.652, 1.067, 3.699), Vector3.new(-0.13, 1.16, 3.724), Vector3.new(-0.895, 1.253, 3.588), Vector3.new(-1.608, 1.347, 3.298), Vector3.new(-2.241, 1.44, 2.868), Vector3.new(-2.766, 1.533, 2.321), Vector3.new(-3.163, 1.627, 1.682), Vector3.new(-3.416, 1.72, 0.979), Vector3.new(-3.516, 1.813, 0.246), Vector3.new(-3.462, 1.907, -0.486), Vector3.new(-3.258, 2, -1.186), Vector3.new(-2.915, 2.093, -1.822), Vector3.new(-2.452, 2.187, -2.368), Vector3.new(-1.89, 2.28, -2.802), Vector3.new(-1.255, 2.373, -3.107), Vector3.new(-0.577, 2.467, -3.272), Vector3.new(0.115, 2.56, -3.291), Vector3.new(0.79, 2.653, -3.167), Vector3.new(1.418, 2.747, -2.908), Vector3.new(1.974, 2.84, -2.527), Vector3.new(2.434, 2.933, -2.043), Vector3.new(2.78, 3.027, -1.478), Vector3.new(2.999, 3.12, -0.86), Vector3.new(3.084, 3.213, -0.216), Vector3.new(3.032, 3.307, 0.426), Vector3.new(2.85, 3.4, 1.037), Vector3.new(2.548, 3.493, 1.592), Vector3.new(2.14, 3.587, 2.067), Vector3.new(1.648, 3.68, 2.443), Vector3.new(1.093, 3.773, 2.705), Vector3.new(0.502, 3.867, 2.845), Vector3.new(-0.1, 3.96, 2.858), Vector3.new(-0.685, 4.053, 2.747), Vector3.new(-1.228, 4.147, 2.519), Vector3.new(-1.707, 4.24, 2.185), Vector3.new(-2.102, 4.333, 1.764), Vector3.new(-2.398, 4.427, 1.275), Vector3.new(-2.583, 4.52, 0.741), Vector3.new(-2.651, 4.613, 0.185), Vector3.new(-2.603, 4.707, -0.366), Vector3.new(-2.443, 4.8, -0.889)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.52, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.0000, function() local x = find(h, "Spin20.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.0000, function() local x = find(h, "Spin22"); local P = {Vector3.new(-3.665, 0.6, -1.334), Vector3.new(-3.283, 0.693, -2.051), Vector3.new(-2.764, 0.787, -2.669), Vector3.new(-2.132, 0.88, -3.161), Vector3.new(-1.418, 0.973, -3.509), Vector3.new(-0.652, 1.067, -3.699), Vector3.new(0.13, 1.16, -3.724), Vector3.new(0.895, 1.253, -3.588), Vector3.new(1.608, 1.347, -3.298), Vector3.new(2.241, 1.44, -2.868), Vector3.new(2.766, 1.533, -2.321), Vector3.new(3.163, 1.627, -1.682), Vector3.new(3.416, 1.72, -0.979), Vector3.new(3.516, 1.813, -0.246), Vector3.new(3.462, 1.907, 0.486), Vector3.new(3.258, 2, 1.186), Vector3.new(2.915, 2.093, 1.822), Vector3.new(2.452, 2.187, 2.368), Vector3.new(1.89, 2.28, 2.802), Vector3.new(1.255, 2.373, 3.107), Vector3.new(0.577, 2.467, 3.272), Vector3.new(-0.115, 2.56, 3.291), Vector3.new(-0.79, 2.653, 3.167), Vector3.new(-1.418, 2.747, 2.908), Vector3.new(-1.974, 2.84, 2.527), Vector3.new(-2.434, 2.933, 2.043), Vector3.new(-2.78, 3.027, 1.478), Vector3.new(-2.999, 3.12, 0.86), Vector3.new(-3.084, 3.213, 0.216), Vector3.new(-3.032, 3.307, -0.426), Vector3.new(-2.85, 3.4, -1.037), Vector3.new(-2.548, 3.493, -1.592), Vector3.new(-2.14, 3.587, -2.067), Vector3.new(-1.648, 3.68, -2.443), Vector3.new(-1.093, 3.773, -2.705), Vector3.new(-0.502, 3.867, -2.845), Vector3.new(0.1, 3.96, -2.858), Vector3.new(0.685, 4.053, -2.747), Vector3.new(1.228, 4.147, -2.519), Vector3.new(1.707, 4.24, -2.185), Vector3.new(2.102, 4.333, -1.764), Vector3.new(2.398, 4.427, -1.275), Vector3.new(2.583, 4.52, -0.741), Vector3.new(2.651, 4.613, -0.185), Vector3.new(2.603, 4.707, 0.366), Vector3.new(2.443, 4.8, 0.889)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.52, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.0000, function() local x = find(h, "Spin22.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.0000, function() if h.screen == false then return end; camfx("shake", {amp = 0.14, freq = 24, time = 0.3}) end)
  task.delay(1.0500, function() local x = find(h, "Spin21"); local P = {Vector3.new(-1.334, 0.6, 3.665), Vector3.new(-2.051, 0.693, 3.283), Vector3.new(-2.669, 0.787, 2.764), Vector3.new(-3.161, 0.88, 2.132), Vector3.new(-3.509, 0.973, 1.418), Vector3.new(-3.699, 1.067, 0.652), Vector3.new(-3.724, 1.16, -0.13), Vector3.new(-3.588, 1.253, -0.895), Vector3.new(-3.298, 1.347, -1.608), Vector3.new(-2.868, 1.44, -2.241), Vector3.new(-2.321, 1.533, -2.766), Vector3.new(-1.682, 1.627, -3.163), Vector3.new(-0.979, 1.72, -3.416), Vector3.new(-0.246, 1.813, -3.516), Vector3.new(0.486, 1.907, -3.462), Vector3.new(1.186, 2, -3.258), Vector3.new(1.822, 2.093, -2.915), Vector3.new(2.368, 2.187, -2.452), Vector3.new(2.802, 2.28, -1.89), Vector3.new(3.107, 2.373, -1.255), Vector3.new(3.272, 2.467, -0.577), Vector3.new(3.291, 2.56, 0.115), Vector3.new(3.167, 2.653, 0.79), Vector3.new(2.908, 2.747, 1.418), Vector3.new(2.527, 2.84, 1.974), Vector3.new(2.043, 2.933, 2.434), Vector3.new(1.478, 3.027, 2.78), Vector3.new(0.86, 3.12, 2.999), Vector3.new(0.216, 3.213, 3.084), Vector3.new(-0.426, 3.307, 3.032), Vector3.new(-1.037, 3.4, 2.85), Vector3.new(-1.592, 3.493, 2.548), Vector3.new(-2.067, 3.587, 2.14), Vector3.new(-2.443, 3.68, 1.648), Vector3.new(-2.705, 3.773, 1.093), Vector3.new(-2.845, 3.867, 0.502), Vector3.new(-2.858, 3.96, -0.1), Vector3.new(-2.747, 4.053, -0.685), Vector3.new(-2.519, 4.147, -1.228), Vector3.new(-2.185, 4.24, -1.707), Vector3.new(-1.764, 4.333, -2.102), Vector3.new(-1.275, 4.427, -2.398), Vector3.new(-0.741, 4.52, -2.583), Vector3.new(-0.185, 4.613, -2.651), Vector3.new(0.366, 4.707, -2.603), Vector3.new(0.889, 4.8, -2.443)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.52, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.0500, function() local x = find(h, "Spin21.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.0500, function() local x = find(h, "Spin23"); local P = {Vector3.new(1.334, 0.6, -3.665), Vector3.new(2.051, 0.693, -3.283), Vector3.new(2.669, 0.787, -2.764), Vector3.new(3.161, 0.88, -2.132), Vector3.new(3.509, 0.973, -1.418), Vector3.new(3.699, 1.067, -0.652), Vector3.new(3.724, 1.16, 0.13), Vector3.new(3.588, 1.253, 0.895), Vector3.new(3.298, 1.347, 1.608), Vector3.new(2.868, 1.44, 2.241), Vector3.new(2.321, 1.533, 2.766), Vector3.new(1.682, 1.627, 3.163), Vector3.new(0.979, 1.72, 3.416), Vector3.new(0.246, 1.813, 3.516), Vector3.new(-0.486, 1.907, 3.462), Vector3.new(-1.186, 2, 3.258), Vector3.new(-1.822, 2.093, 2.915), Vector3.new(-2.368, 2.187, 2.452), Vector3.new(-2.802, 2.28, 1.89), Vector3.new(-3.107, 2.373, 1.255), Vector3.new(-3.272, 2.467, 0.577), Vector3.new(-3.291, 2.56, -0.115), Vector3.new(-3.167, 2.653, -0.79), Vector3.new(-2.908, 2.747, -1.418), Vector3.new(-2.527, 2.84, -1.974), Vector3.new(-2.043, 2.933, -2.434), Vector3.new(-1.478, 3.027, -2.78), Vector3.new(-0.86, 3.12, -2.999), Vector3.new(-0.216, 3.213, -3.084), Vector3.new(0.426, 3.307, -3.032), Vector3.new(1.037, 3.4, -2.85), Vector3.new(1.592, 3.493, -2.548), Vector3.new(2.067, 3.587, -2.14), Vector3.new(2.443, 3.68, -1.648), Vector3.new(2.705, 3.773, -1.093), Vector3.new(2.845, 3.867, -0.502), Vector3.new(2.858, 3.96, 0.1), Vector3.new(2.747, 4.053, 0.685), Vector3.new(2.519, 4.147, 1.228), Vector3.new(2.185, 4.24, 1.707), Vector3.new(1.764, 4.333, 2.102), Vector3.new(1.275, 4.427, 2.398), Vector3.new(0.741, 4.52, 2.583), Vector3.new(0.185, 4.613, 2.651), Vector3.new(-0.366, 4.707, 2.603), Vector3.new(-0.889, 4.8, 2.443)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.52, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.0500, function() local x = find(h, "Spin23.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.1700, function() local x = find(h, "Spin10.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.1700, function() local x = find(h, "Spin12.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.2200, function() local x = find(h, "Spin11.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.2200, function() local x = find(h, "Spin13.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.3500, function() local x = find(h, "Spin30"); local P = {Vector3.new(3.336, 0.75, 1.214), Vector3.new(2.985, 0.852, 1.873), Vector3.new(2.506, 0.954, 2.44), Vector3.new(1.924, 1.056, 2.89), Vector3.new(1.265, 1.158, 3.206), Vector3.new(0.56, 1.26, 3.374), Vector3.new(-0.159, 1.362, 3.39), Vector3.new(-0.861, 1.463, 3.256), Vector3.new(-1.513, 1.565, 2.98), Vector3.new(-2.089, 1.667, 2.576), Vector3.new(-2.563, 1.769, 2.064), Vector3.new(-2.916, 1.871, 1.468), Vector3.new(-3.134, 1.973, 0.817), Vector3.new(-3.209, 2.075, 0.14), Vector3.new(-3.142, 2.177, -0.532), Vector3.new(-2.936, 2.279, -1.17), Vector3.new(-2.603, 2.381, -1.746), Vector3.new(-2.161, 2.483, -2.235), Vector3.new(-1.63, 2.585, -2.616), Vector3.new(-1.036, 2.687, -2.876), Vector3.new(-0.406, 2.788, -3.003), Vector3.new(0.232, 2.89, -2.996), Vector3.new(0.848, 2.992, -2.856), Vector3.new(1.416, 3.094, -2.591), Vector3.new(1.911, 3.196, -2.217), Vector3.new(2.313, 3.298, -1.751), Vector3.new(2.606, 3.4, -1.215), Vector3.new(2.777, 3.502, -0.635), Vector3.new(2.823, 3.604, -0.038), Vector3.new(2.742, 3.706, 0.55), Vector3.new(2.542, 3.808, 1.103), Vector3.new(2.233, 3.91, 1.597), Vector3.new(1.83, 4.012, 2.011), Vector3.new(1.354, 4.113, 2.328), Vector3.new(0.828, 4.215, 2.536), Vector3.new(0.274, 4.317, 2.627), Vector3.new(-0.28, 4.419, 2.6), Vector3.new(-0.812, 4.521, 2.459), Vector3.new(-1.297, 4.623, 2.211), Vector3.new(-1.714, 4.725, 1.871), Vector3.new(-2.048, 4.827, 1.454), Vector3.new(-2.283, 4.929, 0.982), Vector3.new(-2.413, 5.031, 0.476), Vector3.new(-2.433, 5.133, -0.041), Vector3.new(-2.345, 5.235, -0.545), Vector3.new(-2.155, 5.337, -1.014), Vector3.new(-1.874, 5.438, -1.428), Vector3.new(-1.515, 5.54, -1.77), Vector3.new(-1.098, 5.642, -2.025), Vector3.new(-0.641, 5.744, -2.186), Vector3.new(-0.166, 5.846, -2.246), Vector3.new(0.305, 5.948, -2.205), Vector3.new(0.752, 6.05, -2.067)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.47, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3500, function() local x = find(h, "Spin30.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.3500, function() local x = find(h, "Spin32"); local P = {Vector3.new(-3.336, 0.75, -1.214), Vector3.new(-2.985, 0.852, -1.873), Vector3.new(-2.506, 0.954, -2.44), Vector3.new(-1.924, 1.056, -2.89), Vector3.new(-1.265, 1.158, -3.206), Vector3.new(-0.56, 1.26, -3.374), Vector3.new(0.159, 1.362, -3.39), Vector3.new(0.861, 1.463, -3.256), Vector3.new(1.513, 1.565, -2.98), Vector3.new(2.089, 1.667, -2.576), Vector3.new(2.563, 1.769, -2.064), Vector3.new(2.916, 1.871, -1.468), Vector3.new(3.134, 1.973, -0.817), Vector3.new(3.209, 2.075, -0.14), Vector3.new(3.142, 2.177, 0.532), Vector3.new(2.936, 2.279, 1.17), Vector3.new(2.603, 2.381, 1.746), Vector3.new(2.161, 2.483, 2.235), Vector3.new(1.63, 2.585, 2.616), Vector3.new(1.036, 2.687, 2.876), Vector3.new(0.406, 2.788, 3.003), Vector3.new(-0.232, 2.89, 2.996), Vector3.new(-0.848, 2.992, 2.856), Vector3.new(-1.416, 3.094, 2.591), Vector3.new(-1.911, 3.196, 2.217), Vector3.new(-2.313, 3.298, 1.751), Vector3.new(-2.606, 3.4, 1.215), Vector3.new(-2.777, 3.502, 0.635), Vector3.new(-2.823, 3.604, 0.038), Vector3.new(-2.742, 3.706, -0.55), Vector3.new(-2.542, 3.808, -1.103), Vector3.new(-2.233, 3.91, -1.597), Vector3.new(-1.83, 4.012, -2.011), Vector3.new(-1.354, 4.113, -2.328), Vector3.new(-0.828, 4.215, -2.536), Vector3.new(-0.274, 4.317, -2.627), Vector3.new(0.28, 4.419, -2.6), Vector3.new(0.812, 4.521, -2.459), Vector3.new(1.297, 4.623, -2.211), Vector3.new(1.714, 4.725, -1.871), Vector3.new(2.048, 4.827, -1.454), Vector3.new(2.283, 4.929, -0.982), Vector3.new(2.413, 5.031, -0.476), Vector3.new(2.433, 5.133, 0.041), Vector3.new(2.345, 5.235, 0.545), Vector3.new(2.155, 5.337, 1.014), Vector3.new(1.874, 5.438, 1.428), Vector3.new(1.515, 5.54, 1.77), Vector3.new(1.098, 5.642, 2.025), Vector3.new(0.641, 5.744, 2.186), Vector3.new(0.166, 5.846, 2.246), Vector3.new(-0.305, 5.948, 2.205), Vector3.new(-0.752, 6.05, 2.067)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.47, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3500, function() local x = find(h, "Spin32.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.3500, function() if h.screen == false then return end; camfx("shake", {amp = 0.18, freq = 24, time = 0.3}) end)
  task.delay(1.4000, function() local x = find(h, "Spin31"); local P = {Vector3.new(-1.214, 0.75, 3.336), Vector3.new(-1.873, 0.852, 2.985), Vector3.new(-2.44, 0.954, 2.506), Vector3.new(-2.89, 1.056, 1.924), Vector3.new(-3.206, 1.158, 1.265), Vector3.new(-3.374, 1.26, 0.56), Vector3.new(-3.39, 1.362, -0.159), Vector3.new(-3.256, 1.463, -0.861), Vector3.new(-2.98, 1.565, -1.513), Vector3.new(-2.576, 1.667, -2.089), Vector3.new(-2.064, 1.769, -2.563), Vector3.new(-1.468, 1.871, -2.916), Vector3.new(-0.817, 1.973, -3.134), Vector3.new(-0.14, 2.075, -3.209), Vector3.new(0.532, 2.177, -3.142), Vector3.new(1.17, 2.279, -2.936), Vector3.new(1.746, 2.381, -2.603), Vector3.new(2.235, 2.483, -2.161), Vector3.new(2.616, 2.585, -1.63), Vector3.new(2.876, 2.687, -1.036), Vector3.new(3.003, 2.788, -0.406), Vector3.new(2.996, 2.89, 0.232), Vector3.new(2.856, 2.992, 0.848), Vector3.new(2.591, 3.094, 1.416), Vector3.new(2.217, 3.196, 1.911), Vector3.new(1.751, 3.298, 2.313), Vector3.new(1.215, 3.4, 2.606), Vector3.new(0.635, 3.502, 2.777), Vector3.new(0.038, 3.604, 2.823), Vector3.new(-0.55, 3.706, 2.742), Vector3.new(-1.103, 3.808, 2.542), Vector3.new(-1.597, 3.91, 2.233), Vector3.new(-2.011, 4.012, 1.83), Vector3.new(-2.328, 4.113, 1.354), Vector3.new(-2.536, 4.215, 0.828), Vector3.new(-2.627, 4.317, 0.274), Vector3.new(-2.6, 4.419, -0.28), Vector3.new(-2.459, 4.521, -0.812), Vector3.new(-2.211, 4.623, -1.297), Vector3.new(-1.871, 4.725, -1.714), Vector3.new(-1.454, 4.827, -2.048), Vector3.new(-0.982, 4.929, -2.283), Vector3.new(-0.476, 5.031, -2.413), Vector3.new(0.041, 5.133, -2.433), Vector3.new(0.545, 5.235, -2.345), Vector3.new(1.014, 5.337, -2.155), Vector3.new(1.428, 5.438, -1.874), Vector3.new(1.77, 5.54, -1.515), Vector3.new(2.025, 5.642, -1.098), Vector3.new(2.186, 5.744, -0.641), Vector3.new(2.246, 5.846, -0.166), Vector3.new(2.205, 5.948, 0.305), Vector3.new(2.067, 6.05, 0.752)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.47, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.4000, function() local x = find(h, "Spin31.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.4000, function() local x = find(h, "Spin33"); local P = {Vector3.new(1.214, 0.75, -3.336), Vector3.new(1.873, 0.852, -2.985), Vector3.new(2.44, 0.954, -2.506), Vector3.new(2.89, 1.056, -1.924), Vector3.new(3.206, 1.158, -1.265), Vector3.new(3.374, 1.26, -0.56), Vector3.new(3.39, 1.362, 0.159), Vector3.new(3.256, 1.463, 0.861), Vector3.new(2.98, 1.565, 1.513), Vector3.new(2.576, 1.667, 2.089), Vector3.new(2.064, 1.769, 2.563), Vector3.new(1.468, 1.871, 2.916), Vector3.new(0.817, 1.973, 3.134), Vector3.new(0.14, 2.075, 3.209), Vector3.new(-0.532, 2.177, 3.142), Vector3.new(-1.17, 2.279, 2.936), Vector3.new(-1.746, 2.381, 2.603), Vector3.new(-2.235, 2.483, 2.161), Vector3.new(-2.616, 2.585, 1.63), Vector3.new(-2.876, 2.687, 1.036), Vector3.new(-3.003, 2.788, 0.406), Vector3.new(-2.996, 2.89, -0.232), Vector3.new(-2.856, 2.992, -0.848), Vector3.new(-2.591, 3.094, -1.416), Vector3.new(-2.217, 3.196, -1.911), Vector3.new(-1.751, 3.298, -2.313), Vector3.new(-1.215, 3.4, -2.606), Vector3.new(-0.635, 3.502, -2.777), Vector3.new(-0.038, 3.604, -2.823), Vector3.new(0.55, 3.706, -2.742), Vector3.new(1.103, 3.808, -2.542), Vector3.new(1.597, 3.91, -2.233), Vector3.new(2.011, 4.012, -1.83), Vector3.new(2.328, 4.113, -1.354), Vector3.new(2.536, 4.215, -0.828), Vector3.new(2.627, 4.317, -0.274), Vector3.new(2.6, 4.419, 0.28), Vector3.new(2.459, 4.521, 0.812), Vector3.new(2.211, 4.623, 1.297), Vector3.new(1.871, 4.725, 1.714), Vector3.new(1.454, 4.827, 2.048), Vector3.new(0.982, 4.929, 2.283), Vector3.new(0.476, 5.031, 2.413), Vector3.new(-0.041, 5.133, 2.433), Vector3.new(-0.545, 5.235, 2.345), Vector3.new(-1.014, 5.337, 2.155), Vector3.new(-1.428, 5.438, 1.874), Vector3.new(-1.77, 5.54, 1.515), Vector3.new(-2.025, 5.642, 1.098), Vector3.new(-2.186, 5.744, 0.641), Vector3.new(-2.246, 5.846, 0.166), Vector3.new(-2.205, 5.948, -0.305), Vector3.new(-2.067, 6.05, -0.752)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.47, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.4000, function() local x = find(h, "Spin33.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.5000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 190 end)
  task.delay(1.5000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(0.6500000000000001, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.5200, function() local x = find(h, "Spin20.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.5200, function() local x = find(h, "Spin22.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.5200, function() local x = find(h, "White.A.Glow"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5700, function() local x = find(h, "Spin21.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.5700, function() local x = find(h, "Spin23.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.6500, function() local x = find(h, "Spin40"); local P = {Vector3.new(3.007, 0.9, 1.094), Vector3.new(2.694, 1.007, 1.683), Vector3.new(2.268, 1.113, 2.19), Vector3.new(1.75, 1.22, 2.595), Vector3.new(1.164, 1.327, 2.88), Vector3.new(0.535, 1.433, 3.036), Vector3.new(-0.107, 1.54, 3.058), Vector3.new(-0.735, 1.647, 2.946), Vector3.new(-1.321, 1.753, 2.708), Vector3.new(-1.841, 1.86, 2.356), Vector3.new(-2.273, 1.967, 1.907), Vector3.new(-2.599, 2.073, 1.382), Vector3.new(-2.807, 2.18, 0.805), Vector3.new(-2.89, 2.287, 0.202), Vector3.new(-2.845, 2.393, -0.4), Vector3.new(-2.678, 2.5, -0.975), Vector3.new(-2.397, 2.607, -1.498), Vector3.new(-2.017, 2.713, -1.947), Vector3.new(-1.555, 2.82, -2.305), Vector3.new(-1.033, 2.927, -2.556), Vector3.new(-0.475, 3.033, -2.692), Vector3.new(0.095, 3.14, -2.708), Vector3.new(0.65, 3.247, -2.607), Vector3.new(1.168, 3.353, -2.394), Vector3.new(1.625, 3.46, -2.08), Vector3.new(2.004, 3.567, -1.682), Vector3.new(2.29, 3.673, -1.217), Vector3.new(2.47, 3.78, -0.708), Vector3.new(2.54, 3.887, -0.178), Vector3.new(2.499, 3.993, 0.351), Vector3.new(2.349, 4.1, 0.855), Vector3.new(2.1, 4.207, 1.312), Vector3.new(1.765, 4.313, 1.704), Vector3.new(1.359, 4.42, 2.015), Vector3.new(0.902, 4.527, 2.231), Vector3.new(0.414, 4.633, 2.347), Vector3.new(-0.082, 4.74, 2.359), Vector3.new(-0.565, 4.847, 2.267), Vector3.new(-1.014, 4.953, 2.079), Vector3.new(-1.41, 5.06, 1.805), Vector3.new(-1.736, 5.167, 1.457), Vector3.new(-1.981, 5.273, 1.053), Vector3.new(-2.134, 5.38, 0.612), Vector3.new(-2.191, 5.487, 0.153), Vector3.new(-2.152, 5.593, -0.302), Vector3.new(-2.02, 5.7, -0.735), Vector3.new(-1.804, 5.807, -1.127), Vector3.new(-1.513, 5.913, -1.461), Vector3.new(-1.163, 6.02, -1.724), Vector3.new(-0.77, 6.127, -1.907), Vector3.new(-0.353, 6.233, -2.002), Vector3.new(0.07, 6.34, -2.009), Vector3.new(0.481, 6.447, -1.928), Vector3.new(0.861, 6.553, -1.765), Vector3.new(1.194, 6.66, -1.529), Vector3.new(1.468, 6.767, -1.232), Vector3.new(1.672, 6.873, -0.889), Vector3.new(1.798, 6.98, -0.515), Vector3.new(1.842, 7.087, -0.129), Vector3.new(1.806, 7.193, 0.254), Vector3.new(1.691, 7.3, 0.616)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.6500, function() local x = find(h, "Spin40.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.6500, function() local x = find(h, "Spin42"); local P = {Vector3.new(-3.007, 0.9, -1.094), Vector3.new(-2.694, 1.007, -1.683), Vector3.new(-2.268, 1.113, -2.19), Vector3.new(-1.75, 1.22, -2.595), Vector3.new(-1.164, 1.327, -2.88), Vector3.new(-0.535, 1.433, -3.036), Vector3.new(0.107, 1.54, -3.058), Vector3.new(0.735, 1.647, -2.946), Vector3.new(1.321, 1.753, -2.708), Vector3.new(1.841, 1.86, -2.356), Vector3.new(2.273, 1.967, -1.907), Vector3.new(2.599, 2.073, -1.382), Vector3.new(2.807, 2.18, -0.805), Vector3.new(2.89, 2.287, -0.202), Vector3.new(2.845, 2.393, 0.4), Vector3.new(2.678, 2.5, 0.975), Vector3.new(2.397, 2.607, 1.498), Vector3.new(2.017, 2.713, 1.947), Vector3.new(1.555, 2.82, 2.305), Vector3.new(1.033, 2.927, 2.556), Vector3.new(0.475, 3.033, 2.692), Vector3.new(-0.095, 3.14, 2.708), Vector3.new(-0.65, 3.247, 2.607), Vector3.new(-1.168, 3.353, 2.394), Vector3.new(-1.625, 3.46, 2.08), Vector3.new(-2.004, 3.567, 1.682), Vector3.new(-2.29, 3.673, 1.217), Vector3.new(-2.47, 3.78, 0.708), Vector3.new(-2.54, 3.887, 0.178), Vector3.new(-2.499, 3.993, -0.351), Vector3.new(-2.349, 4.1, -0.855), Vector3.new(-2.1, 4.207, -1.312), Vector3.new(-1.765, 4.313, -1.704), Vector3.new(-1.359, 4.42, -2.015), Vector3.new(-0.902, 4.527, -2.231), Vector3.new(-0.414, 4.633, -2.347), Vector3.new(0.082, 4.74, -2.359), Vector3.new(0.565, 4.847, -2.267), Vector3.new(1.014, 4.953, -2.079), Vector3.new(1.41, 5.06, -1.805), Vector3.new(1.736, 5.167, -1.457), Vector3.new(1.981, 5.273, -1.053), Vector3.new(2.134, 5.38, -0.612), Vector3.new(2.191, 5.487, -0.153), Vector3.new(2.152, 5.593, 0.302), Vector3.new(2.02, 5.7, 0.735), Vector3.new(1.804, 5.807, 1.127), Vector3.new(1.513, 5.913, 1.461), Vector3.new(1.163, 6.02, 1.724), Vector3.new(0.77, 6.127, 1.907), Vector3.new(0.353, 6.233, 2.002), Vector3.new(-0.07, 6.34, 2.009), Vector3.new(-0.481, 6.447, 1.928), Vector3.new(-0.861, 6.553, 1.765), Vector3.new(-1.194, 6.66, 1.529), Vector3.new(-1.468, 6.767, 1.232), Vector3.new(-1.672, 6.873, 0.889), Vector3.new(-1.798, 6.98, 0.515), Vector3.new(-1.842, 7.087, 0.129), Vector3.new(-1.806, 7.193, -0.254), Vector3.new(-1.691, 7.3, -0.616)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.6500, function() local x = find(h, "Spin42.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.6500, function() if h.screen == false then return end; camfx("shake", {amp = 0.22, freq = 24, time = 0.3}) end)
  task.delay(1.7000, function() local x = find(h, "Spin41"); local P = {Vector3.new(-1.094, 0.9, 3.007), Vector3.new(-1.683, 1.007, 2.694), Vector3.new(-2.19, 1.113, 2.268), Vector3.new(-2.595, 1.22, 1.75), Vector3.new(-2.88, 1.327, 1.164), Vector3.new(-3.036, 1.433, 0.535), Vector3.new(-3.058, 1.54, -0.107), Vector3.new(-2.946, 1.647, -0.735), Vector3.new(-2.708, 1.753, -1.321), Vector3.new(-2.356, 1.86, -1.841), Vector3.new(-1.907, 1.967, -2.273), Vector3.new(-1.382, 2.073, -2.599), Vector3.new(-0.805, 2.18, -2.807), Vector3.new(-0.202, 2.287, -2.89), Vector3.new(0.4, 2.393, -2.845), Vector3.new(0.975, 2.5, -2.678), Vector3.new(1.498, 2.607, -2.397), Vector3.new(1.947, 2.713, -2.017), Vector3.new(2.305, 2.82, -1.555), Vector3.new(2.556, 2.927, -1.033), Vector3.new(2.692, 3.033, -0.475), Vector3.new(2.708, 3.14, 0.095), Vector3.new(2.607, 3.247, 0.65), Vector3.new(2.394, 3.353, 1.168), Vector3.new(2.08, 3.46, 1.625), Vector3.new(1.682, 3.567, 2.004), Vector3.new(1.217, 3.673, 2.29), Vector3.new(0.708, 3.78, 2.47), Vector3.new(0.178, 3.887, 2.54), Vector3.new(-0.351, 3.993, 2.499), Vector3.new(-0.855, 4.1, 2.349), Vector3.new(-1.312, 4.207, 2.1), Vector3.new(-1.704, 4.313, 1.765), Vector3.new(-2.015, 4.42, 1.359), Vector3.new(-2.231, 4.527, 0.902), Vector3.new(-2.347, 4.633, 0.414), Vector3.new(-2.359, 4.74, -0.082), Vector3.new(-2.267, 4.847, -0.565), Vector3.new(-2.079, 4.953, -1.014), Vector3.new(-1.805, 5.06, -1.41), Vector3.new(-1.457, 5.167, -1.736), Vector3.new(-1.053, 5.273, -1.981), Vector3.new(-0.612, 5.38, -2.134), Vector3.new(-0.153, 5.487, -2.191), Vector3.new(0.302, 5.593, -2.152), Vector3.new(0.735, 5.7, -2.02), Vector3.new(1.127, 5.807, -1.804), Vector3.new(1.461, 5.913, -1.513), Vector3.new(1.724, 6.02, -1.163), Vector3.new(1.907, 6.127, -0.77), Vector3.new(2.002, 6.233, -0.353), Vector3.new(2.009, 6.34, 0.07), Vector3.new(1.928, 6.447, 0.481), Vector3.new(1.765, 6.553, 0.861), Vector3.new(1.529, 6.66, 1.194), Vector3.new(1.232, 6.767, 1.468), Vector3.new(0.889, 6.873, 1.672), Vector3.new(0.515, 6.98, 1.798), Vector3.new(0.129, 7.087, 1.842), Vector3.new(-0.254, 7.193, 1.806), Vector3.new(-0.616, 7.3, 1.691)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.7000, function() local x = find(h, "Spin41.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.7000, function() local x = find(h, "Spin43"); local P = {Vector3.new(1.094, 0.9, -3.007), Vector3.new(1.683, 1.007, -2.694), Vector3.new(2.19, 1.113, -2.268), Vector3.new(2.595, 1.22, -1.75), Vector3.new(2.88, 1.327, -1.164), Vector3.new(3.036, 1.433, -0.535), Vector3.new(3.058, 1.54, 0.107), Vector3.new(2.946, 1.647, 0.735), Vector3.new(2.708, 1.753, 1.321), Vector3.new(2.356, 1.86, 1.841), Vector3.new(1.907, 1.967, 2.273), Vector3.new(1.382, 2.073, 2.599), Vector3.new(0.805, 2.18, 2.807), Vector3.new(0.202, 2.287, 2.89), Vector3.new(-0.4, 2.393, 2.845), Vector3.new(-0.975, 2.5, 2.678), Vector3.new(-1.498, 2.607, 2.397), Vector3.new(-1.947, 2.713, 2.017), Vector3.new(-2.305, 2.82, 1.555), Vector3.new(-2.556, 2.927, 1.033), Vector3.new(-2.692, 3.033, 0.475), Vector3.new(-2.708, 3.14, -0.095), Vector3.new(-2.607, 3.247, -0.65), Vector3.new(-2.394, 3.353, -1.168), Vector3.new(-2.08, 3.46, -1.625), Vector3.new(-1.682, 3.567, -2.004), Vector3.new(-1.217, 3.673, -2.29), Vector3.new(-0.708, 3.78, -2.47), Vector3.new(-0.178, 3.887, -2.54), Vector3.new(0.351, 3.993, -2.499), Vector3.new(0.855, 4.1, -2.349), Vector3.new(1.312, 4.207, -2.1), Vector3.new(1.704, 4.313, -1.765), Vector3.new(2.015, 4.42, -1.359), Vector3.new(2.231, 4.527, -0.902), Vector3.new(2.347, 4.633, -0.414), Vector3.new(2.359, 4.74, 0.082), Vector3.new(2.267, 4.847, 0.565), Vector3.new(2.079, 4.953, 1.014), Vector3.new(1.805, 5.06, 1.41), Vector3.new(1.457, 5.167, 1.736), Vector3.new(1.053, 5.273, 1.981), Vector3.new(0.612, 5.38, 2.134), Vector3.new(0.153, 5.487, 2.191), Vector3.new(-0.302, 5.593, 2.152), Vector3.new(-0.735, 5.7, 2.02), Vector3.new(-1.127, 5.807, 1.804), Vector3.new(-1.461, 5.913, 1.513), Vector3.new(-1.724, 6.02, 1.163), Vector3.new(-1.907, 6.127, 0.77), Vector3.new(-2.002, 6.233, 0.353), Vector3.new(-2.009, 6.34, -0.07), Vector3.new(-1.928, 6.447, -0.481), Vector3.new(-1.765, 6.553, -0.861), Vector3.new(-1.529, 6.66, -1.194), Vector3.new(-1.232, 6.767, -1.468), Vector3.new(-0.889, 6.873, -1.672), Vector3.new(-0.515, 6.98, -1.798), Vector3.new(-0.129, 7.087, -1.842), Vector3.new(0.254, 7.193, -1.806), Vector3.new(0.616, 7.3, -1.691)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.7000, function() local x = find(h, "Spin43.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.8200, function() local x = find(h, "Spin30.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.8200, function() local x = find(h, "Spin32.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.8700, function() local x = find(h, "Spin31.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.8700, function() local x = find(h, "Spin33.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.0600, function() local x = find(h, "Shell.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0700, function() local x = find(h, "Spin40.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.0700, function() local x = find(h, "Spin42.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.1200, function() local x = find(h, "Spin41.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.1200, function() local x = find(h, "Spin43.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.2000, function() local x = find(h, "Pop.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Pop.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Pop.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Pop.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(32) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Pop.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(28) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "PopSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(36) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Wave.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Wave.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(40) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "WaveDome"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(2.2000, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(30, 10.8, 30)}):Play() end)
  task.delay(2.2000, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 5.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 5.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2000, function() local x = find(h, "Shell.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Shell.Powder"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 2 end)
  task.delay(2.2000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.22 end)
  task.delay(2.2000, function() if h.screen == false then return end; camfx("shake", {amp = 0.6, freq = 26, time = 0.45}) end)
  task.delay(2.2200, function() local x = find(h, "WaveSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2300, function() local x = find(h, "PopSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(36) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2500, function() local x = find(h, "Pop.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2500, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(2.2600, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.2600, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.3000, function() local x = find(h, "Wave.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3000, function() local x = find(h, "Sign0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(2.3000, function() local x = find(h, "Sign0"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(18, 0.05, 18)}):Play() end)
  task.delay(2.3000, function() local x = find(h, "Sign0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 3.1); local ang = math.rad(24 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 3.1 then c:Disconnect() end end) end)
  task.delay(2.3000, function() local x = find(h, "Sign1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 3.1); local ang = math.rad(-24 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 3.1 then c:Disconnect() end end) end)
  task.delay(2.3500, function() local x = find(h, "Sign1"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(2.3500, function() local x = find(h, "Sign1"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(10.8, 0.05, 10.8)}):Play() end)
  task.delay(2.3584, function() local x = find(h, "ShellBit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.3584, function() local x = find(h, "ShellBit0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(7.97, 16.89, -10.03); x.AssemblyAngularVelocity = Vector3.new(-1.487, 3.114, 6.909) end)
  task.delay(2.3612, function() local x = find(h, "ShellBit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.3612, function() local x = find(h, "ShellBit2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(1.98, 22.06, 16.5); x.AssemblyAngularVelocity = Vector3.new(3.004, -0.539, 0.424) end)
  task.delay(2.4000, function() local x = find(h, "Sign2"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(2.4000, function() local x = find(h, "Sign2"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(21.6, 0.05, 21.6)}):Play() end)
  task.delay(2.4105, function() local x = find(h, "ShellBit5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4105, function() local x = find(h, "ShellBit5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(7.5, 24.09, 5.74); x.AssemblyAngularVelocity = Vector3.new(-1.076, 3.029, -6.536) end)
  task.delay(2.4218, function() local x = find(h, "ShellBit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4218, function() local x = find(h, "ShellBit3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.71, 15.19, -1.95); x.AssemblyAngularVelocity = Vector3.new(2.787, -4.663, 5.696) end)
  task.delay(2.4361, function() local x = find(h, "ShellBit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4361, function() local x = find(h, "ShellBit1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(2.03, 10.38, -12.44); x.AssemblyAngularVelocity = Vector3.new(-2.441, -5.073, 0.143) end)
  task.delay(2.5000, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Rate = 36 end)
  task.delay(2.5000, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = true task.delay(2.5, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5000, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Rate = 9 end)
  task.delay(2.5000, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = true task.delay(2.5, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.6198, function() local x = find(h, "ShellBit8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.6198, function() local x = find(h, "ShellBit8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-13.04, 10.29, -0.75); x.AssemblyAngularVelocity = Vector3.new(0.809, -5.019, -6.189) end)
  task.delay(2.6644, function() local x = find(h, "ShellBit10"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.6644, function() local x = find(h, "ShellBit10"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-11.95, 14.96, 2.49); x.AssemblyAngularVelocity = Vector3.new(1.979, -4.015, 5.677) end)
  task.delay(2.7000, function() local x = find(h, "After.Star"); if not x then return end; x.Rate = 12 end)
  task.delay(2.7000, function() local x = find(h, "After.Star"); if not x then return end; x.Enabled = true task.delay(2.1, function() local x = find(h, "After.Star"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.7192, function() local x = find(h, "ShellBit11"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.7192, function() local x = find(h, "ShellBit11"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(10.08, 24.74, 3.46); x.AssemblyAngularVelocity = Vector3.new(1.543, -2.938, 6.751) end)
  task.delay(2.8000, function() local x = find(h, "Big0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.8000, function() local x = find(h, "Big0"); TweenService:Create(x, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.432, 2.4513, 1.7746, 0.5844, -0.2095, 0.7839, 0.0251, 0.9703, 0.2406, -0.8111, -0.121, 0.5723) or CFrame.new(-3.432, 2.4513, 1.7746, 0.5844, -0.2095, 0.7839, 0.0251, 0.9703, 0.2406, -0.8111, -0.121, 0.5723)}):Play() end)
  task.delay(2.8000, function() local x = find(h, "Big0Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(2.8000, function() local x = find(h, "Big0Glow"); TweenService:Create(x, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.432, 2.4513, 1.7746, 0.5844, -0.2095, 0.7839, 0.0251, 0.9703, 0.2406, -0.8111, -0.121, 0.5723) or CFrame.new(-3.432, 2.4513, 1.7746, 0.5844, -0.2095, 0.7839, 0.0251, 0.9703, 0.2406, -0.8111, -0.121, 0.5723)}):Play() end)
  task.delay(2.8242, function() local x = find(h, "ShellBit9"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.8242, function() local x = find(h, "ShellBit9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-12.91, 22.8, -0.06); x.AssemblyAngularVelocity = Vector3.new(2.925, -3.398, -1.075) end)
  task.delay(2.8800, function() local x = find(h, "Click0.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8800, function() local x = find(h, "Click0.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8800, function() local x = find(h, "Click0.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8800, function() local x = find(h, "Click0.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8800, function() local x = find(h, "Click0.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8800, function() local x = find(h, "Click0Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8800, function() local x = find(h, "Frost0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8800, function() local x = find(h, "Frost0.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8800, function() local x = find(h, "Halo0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8800, function() if h.screen == false then return end; camfx("shake", {amp = 0.22, freq = 28, time = 0.22}) end)
  task.delay(2.8800, function() local x = find(h, "Lamp0.L"); if not x then return end; x.Brightness = 1.2 end)
  task.delay(2.8915, function() local x = find(h, "ShellBit6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.8915, function() local x = find(h, "ShellBit6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-7.37, 16.17, 4.87); x.AssemblyAngularVelocity = Vector3.new(-6.379, 6.842, -4.867) end)
  task.delay(2.9000, function() local x = find(h, "Frost0Snow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9100, function() local x = find(h, "Click0Sky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9300, function() local x = find(h, "Click0.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9400, function() local x = find(h, "Lamp0.L"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.9600, function() local x = find(h, "Halo0.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0624, function() local x = find(h, "ShellBit7"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.0624, function() local x = find(h, "ShellBit7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(8.41, 21.29, 11.88); x.AssemblyAngularVelocity = Vector3.new(-0.380, -3.832, 2.246) end)
  task.delay(3.1342, function() local x = find(h, "ShellBit4"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.1342, function() local x = find(h, "ShellBit4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-11.7, 19.97, 3.17); x.AssemblyAngularVelocity = Vector3.new(-5.929, 4.474, 3.155) end)
  task.delay(3.2200, function() local x = find(h, "Big1"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.2200, function() local x = find(h, "Big1"); TweenService:Create(x, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.247, 2.4622, 1.5557, 0.969, 0.2095, -0.1307, -0.1895, 0.9703, 0.1504, 0.1583, -0.121, 0.9799) or CFrame.new(3.247, 2.4622, 1.5557, 0.969, 0.2095, -0.1307, -0.1895, 0.9703, 0.1504, 0.1583, -0.121, 0.9799)}):Play() end)
  task.delay(3.2200, function() local x = find(h, "Big1Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(3.2200, function() local x = find(h, "Big1Glow"); TweenService:Create(x, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.247, 2.4622, 1.5557, 0.969, 0.2095, -0.1307, -0.1895, 0.9703, 0.1504, 0.1583, -0.121, 0.9799) or CFrame.new(3.247, 2.4622, 1.5557, 0.969, 0.2095, -0.1307, -0.1895, 0.9703, 0.1504, 0.1583, -0.121, 0.9799)}):Play() end)
  task.delay(3.3000, function() local x = find(h, "Click1.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3000, function() local x = find(h, "Click1.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3000, function() local x = find(h, "Click1.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3000, function() local x = find(h, "Click1.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3000, function() local x = find(h, "Click1.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3000, function() local x = find(h, "Click1Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3000, function() local x = find(h, "Frost1.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3000, function() local x = find(h, "Frost1.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3000, function() local x = find(h, "Halo1.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3000, function() if h.screen == false then return end; camfx("shake", {amp = 0.32, freq = 28, time = 0.22}) end)
  task.delay(3.3000, function() local x = find(h, "Lamp1.L"); if not x then return end; x.Brightness = 1.2 end)
  task.delay(3.3200, function() local x = find(h, "Frost1Snow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(11) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3300, function() local x = find(h, "Click1Sky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3500, function() local x = find(h, "Click1.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3600, function() local x = find(h, "Lamp1.L"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(3.3800, function() local x = find(h, "Halo1.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6400, function() local x = find(h, "Big2"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.6400, function() local x = find(h, "Big2"); TweenService:Create(x, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.1291, 3.6755, 3.2705, -0.8907, 0, 0.4546, 0.0475, 0.9945, 0.0931, -0.4522, 0.1045, -0.8858) or CFrame.new(0.1291, 3.6755, 3.2705, -0.8907, 0, 0.4546, 0.0475, 0.9945, 0.0931, -0.4522, 0.1045, -0.8858)}):Play() end)
  task.delay(3.6400, function() local x = find(h, "Big2Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(3.6400, function() local x = find(h, "Big2Glow"); TweenService:Create(x, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.1291, 3.6755, 3.2705, -0.8907, 0, 0.4546, 0.0475, 0.9945, 0.0931, -0.4522, 0.1045, -0.8858) or CFrame.new(0.1291, 3.6755, 3.2705, -0.8907, 0, 0.4546, 0.0475, 0.9945, 0.0931, -0.4522, 0.1045, -0.8858)}):Play() end)
  task.delay(3.7134, function() local x = find(h, "ShellBit8"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0226, 0.0351, 0.0174)}):Play() end)
  task.delay(3.7145, function() local x = find(h, "ShellBit6"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0284, 0.0382, 0.0262)}):Play() end)
  task.delay(3.7200, function() local x = find(h, "Click2.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7200, function() local x = find(h, "Click2.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7200, function() local x = find(h, "Click2.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7200, function() local x = find(h, "Click2.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7200, function() local x = find(h, "Click2.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7200, function() local x = find(h, "Click2Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7200, function() local x = find(h, "Frost2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7200, function() local x = find(h, "Frost2.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(28) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7200, function() local x = find(h, "Frost2Dome"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(3.7200, function() local x = find(h, "Frost2Dome"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(27, 9.72, 27)}):Play() end)
  task.delay(3.7200, function() local x = find(h, "Frost2Dome"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.91, 0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 4.91, 0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(3.7200, function() local x = find(h, "Halo2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7200, function() if h.screen == false then return end; camfx("shake", {amp = 0.42000000000000004, freq = 28, time = 0.22}) end)
  task.delay(3.7200, function() local x = find(h, "Lamp2.L"); if not x then return end; x.Brightness = 1.2 end)
  task.delay(3.7400, function() local x = find(h, "Frost2Snow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7500, function() local x = find(h, "Click2Sky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7700, function() local x = find(h, "Click2.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7800, function() local x = find(h, "Frost2Dome"); TweenService:Create(x, TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.7800, function() local x = find(h, "Lamp2.L"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(3.8000, function() local x = find(h, "Halo2.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.8073, function() local x = find(h, "ShellBit3"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0532, 0.0717, 0.0492)}):Play() end)
  task.delay(3.8265, function() local x = find(h, "ShellBit7"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0284, 0.0457, 0.0258)}):Play() end)
  task.delay(3.8449, function() local x = find(h, "ShellBit5"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0251, 0.0391, 0.0193)}):Play() end)
  task.delay(3.8489, function() local x = find(h, "ShellBit11"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0405, 0.0629, 0.0312)}):Play() end)
  task.delay(3.8960, function() local x = find(h, "ShellBit2"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0389, 0.0605, 0.03)}):Play() end)
  task.delay(3.9105, function() local x = find(h, "ShellBit9"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.028, 0.0378, 0.0259)}):Play() end)
  task.delay(4.0500, function() local x = find(h, "Punch0"); local P = {Vector3.new(-1, 2, -0.4), Vector3.new(-2.2, 2.4, -1.2), Vector3.new(-3, 2.3, -1.6)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.1, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0500, function() local x = find(h, "Punch0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(4.0631, function() local x = find(h, "ShellBit4"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0441, 0.0709, 0.0399)}):Play() end)
  task.delay(4.0798, function() local x = find(h, "ShellBit0"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0543, 0.0731, 0.0502)}):Play() end)
  task.delay(4.0852, function() local x = find(h, "ShellBit10"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0191, 0.0307, 0.0173)}):Play() end)
  task.delay(4.0995, function() local x = find(h, "ShellBit1"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0339, 0.0546, 0.0308)}):Play() end)
  task.delay(4.1500, function() local x = find(h, "Punch0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(4.1500, function() local x = find(h, "Hit0.A.S0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.1500, function() local x = find(h, "Hit0.A.S1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.1500, function() local x = find(h, "Hit0.A.S2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.1500, function() local x = find(h, "Snow0.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.1500, function() local x = find(h, "Snow0.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.1500, function() local x = find(h, "Bash0.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.1500, function() local x = find(h, "Bash0.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.1500, function() local x = find(h, "Bash0.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.1500, function() local x = find(h, "Bash0.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.1500, function() local x = find(h, "Bash0Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.1500, function() if h.screen == false then return end; camfx("shake", {amp = 0.25, freq = 30, time = 0.16}) end)
  task.delay(4.1800, function() local x = find(h, "Bash0Sky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.3100, function() local x = find(h, "Punch1"); local P = {Vector3.new(1, 2, -0.4), Vector3.new(2.2, 2.4, -1.2), Vector3.new(3, 2.3, -1.6)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.1, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3100, function() local x = find(h, "Punch1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(4.4100, function() local x = find(h, "Punch1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(4.4100, function() local x = find(h, "Hit1.A.S0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.4100, function() local x = find(h, "Hit1.A.S1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.4100, function() local x = find(h, "Hit1.A.S2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.4100, function() local x = find(h, "Snow1.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.4100, function() local x = find(h, "Snow1.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.4100, function() local x = find(h, "Bash1.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.4100, function() local x = find(h, "Bash1.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.4100, function() local x = find(h, "Bash1.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.4100, function() local x = find(h, "Bash1.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.4100, function() local x = find(h, "Bash1Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.4100, function() if h.screen == false then return end; camfx("shake", {amp = 0.25, freq = 30, time = 0.16}) end)
  task.delay(4.4400, function() local x = find(h, "Bash1Sky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.8000, function() local x = find(h, "Floor0"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.8000, function() local x = find(h, "Floor1"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.8000, function() local x = find(h, "Floor2"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.8000, function() local x = find(h, "Floor3"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.8000, function() local x = find(h, "ShellBit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8000, function() local x = find(h, "ShellBit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8000, function() local x = find(h, "ShellBit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8000, function() local x = find(h, "ShellBit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8000, function() local x = find(h, "ShellBit4"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8000, function() local x = find(h, "ShellBit5"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8000, function() local x = find(h, "ShellBit6"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8000, function() local x = find(h, "ShellBit7"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8000, function() local x = find(h, "ShellBit8"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8000, function() local x = find(h, "ShellBit9"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8000, function() local x = find(h, "ShellBit10"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8000, function() local x = find(h, "ShellBit11"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8400, function() local x = find(h, "Break.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.9000, function() local x = find(h, "Sign0"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.9000, function() local x = find(h, "Sign1"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.9000, function() local x = find(h, "Sign2"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.9500, function() local x = find(h, "Big0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9500, function() local x = find(h, "Big0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9800, function() local x = find(h, "Break.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(44) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.9800, function() local x = find(h, "Break.Powder"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.9900, function() local x = find(h, "Big1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9900, function() local x = find(h, "Big1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0300, function() local x = find(h, "Big2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0300, function() local x = find(h, "Big2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2493, function() local x = find(h, "BreakBit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.2493, function() local x = find(h, "BreakBit0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(7.97, 16.89, -10.03); x.AssemblyAngularVelocity = Vector3.new(-1.487, 3.114, 6.909) end)
  task.delay(5.2540, function() local x = find(h, "BreakBit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.2540, function() local x = find(h, "BreakBit2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(1.98, 22.06, 16.5); x.AssemblyAngularVelocity = Vector3.new(3.004, -0.539, 0.424) end)
  task.delay(5.3378, function() local x = find(h, "BreakBit5"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.3378, function() local x = find(h, "BreakBit5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(7.5, 24.09, 5.74); x.AssemblyAngularVelocity = Vector3.new(-1.076, 3.029, -6.536) end)
  task.delay(5.3571, function() local x = find(h, "BreakBit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.3571, function() local x = find(h, "BreakBit3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.71, 15.19, -1.95); x.AssemblyAngularVelocity = Vector3.new(2.787, -4.663, 5.696) end)
  task.delay(5.3814, function() local x = find(h, "BreakBit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.3814, function() local x = find(h, "BreakBit1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(2.03, 10.38, -12.44); x.AssemblyAngularVelocity = Vector3.new(-2.441, -5.073, 0.143) end)
  task.delay(5.5134, function() local x = find(h, "BreakBit8"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0246, 0.0383, 0.0189)}):Play() end)
  task.delay(5.5145, function() local x = find(h, "BreakBit6"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.031, 0.0417, 0.0286)}):Play() end)
  task.delay(5.6073, function() local x = find(h, "BreakBit3"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0581, 0.0783, 0.0537)}):Play() end)
  task.delay(5.6265, function() local x = find(h, "BreakBit7"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.031, 0.0499, 0.0281)}):Play() end)
  task.delay(5.6449, function() local x = find(h, "BreakBit5"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0274, 0.0426, 0.0211)}):Play() end)
  task.delay(5.6489, function() local x = find(h, "BreakBit11"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0442, 0.0687, 0.034)}):Play() end)
  task.delay(5.6936, function() local x = find(h, "BreakBit8"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.6936, function() local x = find(h, "BreakBit8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-13.04, 10.29, -0.75); x.AssemblyAngularVelocity = Vector3.new(0.809, -5.019, -6.189) end)
  task.delay(5.6960, function() local x = find(h, "BreakBit2"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0425, 0.066, 0.0327)}):Play() end)
  task.delay(5.7105, function() local x = find(h, "BreakBit9"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0306, 0.0412, 0.0283)}):Play() end)
  task.delay(5.7695, function() local x = find(h, "BreakBit10"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.7695, function() local x = find(h, "BreakBit10"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-11.95, 14.96, 2.49); x.AssemblyAngularVelocity = Vector3.new(1.979, -4.015, 5.677) end)
  task.delay(5.8627, function() local x = find(h, "BreakBit11"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.8627, function() local x = find(h, "BreakBit11"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(10.08, 24.74, 3.46); x.AssemblyAngularVelocity = Vector3.new(1.543, -2.938, 6.751) end)
  task.delay(5.8631, function() local x = find(h, "BreakBit4"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0481, 0.0773, 0.0436)}):Play() end)
  task.delay(5.8798, function() local x = find(h, "BreakBit0"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0592, 0.0798, 0.0547)}):Play() end)
  task.delay(5.8852, function() local x = find(h, "BreakBit10"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0208, 0.0335, 0.0189)}):Play() end)
  task.delay(5.8995, function() local x = find(h, "BreakBit1"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.037, 0.0596, 0.0336)}):Play() end)
  task.delay(6.0411, function() local x = find(h, "BreakBit9"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.0411, function() local x = find(h, "BreakBit9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-12.91, 22.8, -0.06); x.AssemblyAngularVelocity = Vector3.new(2.925, -3.398, -1.075) end)
  task.delay(6.1555, function() local x = find(h, "BreakBit6"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.1555, function() local x = find(h, "BreakBit6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-7.37, 16.17, 4.87); x.AssemblyAngularVelocity = Vector3.new(-6.379, 6.842, -4.867) end)
  task.delay(6.4462, function() local x = find(h, "BreakBit7"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.4462, function() local x = find(h, "BreakBit7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(8.41, 21.29, 11.88); x.AssemblyAngularVelocity = Vector3.new(-0.380, -3.832, 2.246) end)
  task.delay(6.5681, function() local x = find(h, "BreakBit4"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.5681, function() local x = find(h, "BreakBit4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-11.7, 19.97, 3.17); x.AssemblyAngularVelocity = Vector3.new(-5.929, 4.474, 3.155) end)
  task.delay(6.6000, function() local x = find(h, "BreakBit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6000, function() local x = find(h, "BreakBit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6000, function() local x = find(h, "BreakBit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6000, function() local x = find(h, "BreakBit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6000, function() local x = find(h, "BreakBit4"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6000, function() local x = find(h, "BreakBit5"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6000, function() local x = find(h, "BreakBit6"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6000, function() local x = find(h, "BreakBit7"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6000, function() local x = find(h, "BreakBit8"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6000, function() local x = find(h, "BreakBit9"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6000, function() local x = find(h, "BreakBit10"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6000, function() local x = find(h, "BreakBit11"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.40 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M