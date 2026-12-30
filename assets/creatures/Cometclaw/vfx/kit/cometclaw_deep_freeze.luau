-- DeepFreeze: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "DeepFreeze", DURATION = 5.387}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:cc_flake", "sim:cc_frost", "sim:cc_frost__em", "sim:cc_ice", "sim:cc_ice__em", "sim:cc_sign", "sim:cc_sign__em", "sim:cc_splinter_2x2", "sim:crack_glow", "sim:crack_glow__em", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_paint_4x4", "sim:smoke_cel_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:cc_block", "sim:cc_chunk_0", "sim:cc_chunk_1", "sim:cc_chunk_2", "sim:cc_spike_0", "sim:cc_spike_1", "sim:cc_spike_2", "sim:cc_spike_3", "sim:dome", "sim:plane"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[DeepFreeze] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[DeepFreeze] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[DeepFreeze] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[DeepFreeze] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[DeepFreeze] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = Instance.new("Part"); I[1].Name = "LeftCold"
  I[1]:SetAttribute("SimPath", "LeftCold")
  soft(I[1], "CFrame", CFrame.new(0, 5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(1.2, 1.2, 1.2))
  soft(I[1], "Transparency", 1)
  soft(I[1], "Shape", Enum.PartType.Ball)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("Attachment"); I[2].Name = "T0"
  I[2]:SetAttribute("SimPath", "LeftCold.T0")
  soft(I[2], "CFrame", CFrame.new(0, 0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[2].Parent = I[1]
  I[3] = Instance.new("Attachment"); I[3].Name = "T1"
  I[3]:SetAttribute("SimPath", "LeftCold.T1")
  soft(I[3], "CFrame", CFrame.new(0, -0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[3].Parent = I[1]
  I[4] = Instance.new("Trail"); I[4].Name = "Trail"
  I[4]:SetAttribute("SimPath", "LeftCold.Trail")
  soft(I[4], "Brightness", 5)
  soft(I[4], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[4], "Enabled", true)
  soft(I[4], "FaceCamera", true)
  soft(I[4], "Lifetime", 0.345)
  soft(I[4], "LightEmission", 0.2)
  soft(I[4], "LightInfluence", 0)
  soft(I[4], "MinLength", 0.05)
  I[4].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[4], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[4], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[4].Parent = I[1]
  I[5] = Instance.new("ParticleEmitter"); I[5].Name = "Breath"
  I[5]:SetAttribute("SimPath", "LeftCold.Breath")
  soft(I[5], "Brightness", 5)
  soft(I[5], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[5], "Enabled", true)
  soft(I[5], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[5], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[5], "FlipbookBlendFrames", false)
  soft(I[5], "Lifetime", NumberRange.new(0.45, 0.825))
  soft(I[5], "LightEmission", 0.1)
  soft(I[5], "LightInfluence", 0)
  soft(I[5], "Rate", 0)
  soft(I[5], "Rotation", NumberRange.new(0, 360))
  soft(I[5], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[5], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(1, 1.3, 0.25)}))
  soft(I[5], "Speed", NumberRange.new(0.3689, 1.4756))
  I[5].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[5], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[5].Rate = 0
  I[5].Parent = I[1]
  I[6] = Instance.new("ParticleEmitter"); I[6].Name = "Glint"
  I[6]:SetAttribute("SimPath", "LeftCold.Glint")
  soft(I[6], "Brightness", 4)
  soft(I[6], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[6], "Enabled", true)
  soft(I[6], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[6], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[6], "FlipbookStartRandom", true)
  soft(I[6], "Lifetime", NumberRange.new(0.18, 0.3))
  soft(I[6], "LightEmission", 1)
  soft(I[6], "LightInfluence", 0)
  soft(I[6], "Rate", 0)
  soft(I[6], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[6], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2, 0), NumberSequenceKeypoint.new(0.5, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[6], "Speed", NumberRange.new(0.0738, 0.0738))
  I[6].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[6], "ZOffset", 2)
  I[6].Rate = 0
  I[6].Parent = I[1]
  I[7] = Instance.new("Part"); I[7].Name = "RightCold"
  I[7]:SetAttribute("SimPath", "RightCold")
  soft(I[7], "CFrame", CFrame.new(0, 5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[7], "Size", Vector3.new(1.2, 1.2, 1.2))
  soft(I[7], "Transparency", 1)
  soft(I[7], "Shape", Enum.PartType.Ball)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("Attachment"); I[8].Name = "T0"
  I[8]:SetAttribute("SimPath", "RightCold.T0")
  soft(I[8], "CFrame", CFrame.new(0, 0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[8].Parent = I[7]
  I[9] = Instance.new("Attachment"); I[9].Name = "T1"
  I[9]:SetAttribute("SimPath", "RightCold.T1")
  soft(I[9], "CFrame", CFrame.new(0, -0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[9].Parent = I[7]
  I[10] = Instance.new("Trail"); I[10].Name = "Trail"
  I[10]:SetAttribute("SimPath", "RightCold.Trail")
  soft(I[10], "Brightness", 5)
  soft(I[10], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[10], "Enabled", true)
  soft(I[10], "FaceCamera", true)
  soft(I[10], "Lifetime", 0.345)
  soft(I[10], "LightEmission", 0.2)
  soft(I[10], "LightInfluence", 0)
  soft(I[10], "MinLength", 0.05)
  I[10].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[10], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[10], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[10].Parent = I[7]
  I[11] = Instance.new("ParticleEmitter"); I[11].Name = "Breath"
  I[11]:SetAttribute("SimPath", "RightCold.Breath")
  soft(I[11], "Brightness", 5)
  soft(I[11], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[11], "Enabled", true)
  soft(I[11], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[11], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[11], "FlipbookBlendFrames", false)
  soft(I[11], "Lifetime", NumberRange.new(0.45, 0.825))
  soft(I[11], "LightEmission", 0.1)
  soft(I[11], "LightInfluence", 0)
  soft(I[11], "Rate", 0)
  soft(I[11], "Rotation", NumberRange.new(0, 360))
  soft(I[11], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[11], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(1, 1.3, 0.25)}))
  soft(I[11], "Speed", NumberRange.new(0.3689, 1.4756))
  I[11].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[11], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[11].Rate = 0
  I[11].Parent = I[7]
  I[12] = Instance.new("ParticleEmitter"); I[12].Name = "Glint"
  I[12]:SetAttribute("SimPath", "RightCold.Glint")
  soft(I[12], "Brightness", 4)
  soft(I[12], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[12], "Enabled", true)
  soft(I[12], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[12], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[12], "FlipbookStartRandom", true)
  soft(I[12], "Lifetime", NumberRange.new(0.18, 0.3))
  soft(I[12], "LightEmission", 1)
  soft(I[12], "LightInfluence", 0)
  soft(I[12], "Rate", 0)
  soft(I[12], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[12], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2, 0), NumberSequenceKeypoint.new(0.5, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[12], "Speed", NumberRange.new(0.0738, 0.0738))
  I[12].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[12], "ZOffset", 2)
  I[12].Rate = 0
  I[12].Parent = I[7]
  I[13] = Instance.new("Part"); I[13].Name = "Rise0"
  I[13]:SetAttribute("SimPath", "Rise0")
  soft(I[13], "CFrame", CFrame.new(3.383, 0.3, 1.231, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[13], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[13], "Transparency", 1)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("Attachment"); I[14].Name = "T0"
  I[14]:SetAttribute("SimPath", "Rise0.T0")
  soft(I[14], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[14].Parent = I[13]
  I[15] = Instance.new("Attachment"); I[15].Name = "T1"
  I[15]:SetAttribute("SimPath", "Rise0.T1")
  soft(I[15], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[15].Parent = I[13]
  I[16] = Instance.new("Trail"); I[16].Name = "Trail"
  I[16]:SetAttribute("SimPath", "Rise0.Trail")
  soft(I[16], "Brightness", 4)
  soft(I[16], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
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
  I[17] = Instance.new("Part"); I[17].Name = "Rise1"
  I[17]:SetAttribute("SimPath", "Rise1")
  soft(I[17], "CFrame", CFrame.new(-1.231, 0.3, 3.383, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[17], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[17], "Transparency", 1)
  I[17].Anchored = true; I[17].CanCollide = false; I[17].CanQuery = false; I[17].CanTouch = false; I[17].CastShadow = false
  I[17].Parent = folder
  I[18] = Instance.new("Attachment"); I[18].Name = "T0"
  I[18]:SetAttribute("SimPath", "Rise1.T0")
  soft(I[18], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[18].Parent = I[17]
  I[19] = Instance.new("Attachment"); I[19].Name = "T1"
  I[19]:SetAttribute("SimPath", "Rise1.T1")
  soft(I[19], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[19].Parent = I[17]
  I[20] = Instance.new("Trail"); I[20].Name = "Trail"
  I[20]:SetAttribute("SimPath", "Rise1.Trail")
  soft(I[20], "Brightness", 4)
  soft(I[20], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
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
  I[21] = Instance.new("Part"); I[21].Name = "Rise2"
  I[21]:SetAttribute("SimPath", "Rise2")
  soft(I[21], "CFrame", CFrame.new(-3.383, 0.3, -1.231, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[21], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[21], "Transparency", 1)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = Instance.new("Attachment"); I[22].Name = "T0"
  I[22]:SetAttribute("SimPath", "Rise2.T0")
  soft(I[22], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[22].Parent = I[21]
  I[23] = Instance.new("Attachment"); I[23].Name = "T1"
  I[23]:SetAttribute("SimPath", "Rise2.T1")
  soft(I[23], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[23].Parent = I[21]
  I[24] = Instance.new("Trail"); I[24].Name = "Trail"
  I[24]:SetAttribute("SimPath", "Rise2.Trail")
  soft(I[24], "Brightness", 4)
  soft(I[24], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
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
  I[25] = Instance.new("Part"); I[25].Name = "Rise3"
  I[25]:SetAttribute("SimPath", "Rise3")
  soft(I[25], "CFrame", CFrame.new(1.231, 0.3, -3.383, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[25], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[25], "Transparency", 1)
  I[25].Anchored = true; I[25].CanCollide = false; I[25].CanQuery = false; I[25].CanTouch = false; I[25].CastShadow = false
  I[25].Parent = folder
  I[26] = Instance.new("Attachment"); I[26].Name = "T0"
  I[26]:SetAttribute("SimPath", "Rise3.T0")
  soft(I[26], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[26].Parent = I[25]
  I[27] = Instance.new("Attachment"); I[27].Name = "T1"
  I[27]:SetAttribute("SimPath", "Rise3.T1")
  soft(I[27], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[27].Parent = I[25]
  I[28] = Instance.new("Trail"); I[28].Name = "Trail"
  I[28]:SetAttribute("SimPath", "Rise3.Trail")
  soft(I[28], "Brightness", 4)
  soft(I[28], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[28], "Enabled", true)
  soft(I[28], "FaceCamera", true)
  soft(I[28], "Lifetime", 0.465)
  soft(I[28], "LightEmission", 0.3)
  soft(I[28], "LightInfluence", 0)
  soft(I[28], "MinLength", 0.05)
  I[28].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[28], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[28], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[28].Parent = I[25]
  I[29] = Instance.new("Part"); I[29].Name = "Slam"
  I[29]:SetAttribute("SimPath", "Slam")
  soft(I[29], "CFrame", CFrame.new(0, 0.9, -1.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[29], "Size", Vector3.new(1.52, 1.52, 1.52))
  soft(I[29], "Transparency", 1)
  soft(I[29], "Shape", Enum.PartType.Ball)
  I[29].Anchored = true; I[29].CanCollide = false; I[29].CanQuery = false; I[29].CanTouch = false; I[29].CastShadow = false
  I[29].Parent = folder
  I[30] = Instance.new("Attachment"); I[30].Name = "A"
  I[30]:SetAttribute("SimPath", "Slam.A")
  soft(I[30], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[30].Parent = I[29]
  I[31] = Instance.new("ParticleEmitter"); I[31].Name = "Flash"
  I[31]:SetAttribute("SimPath", "Slam.A.Flash")
  soft(I[31], "Brightness", 4)
  soft(I[31], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[31], "Enabled", true)
  soft(I[31], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[31], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[31], "FlipbookStartRandom", true)
  soft(I[31], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[31], "LightEmission", 1)
  soft(I[31], "LightInfluence", 0)
  soft(I[31], "Rate", 0)
  soft(I[31], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.375, 0), NumberSequenceKeypoint.new(1, 4.275, 0)}))
  soft(I[31], "Speed", NumberRange.new(0, 0))
  I[31].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[31], "ZOffset", 6)
  I[31].Rate = 0
  I[31].Parent = I[30]
  I[32] = Instance.new("ParticleEmitter"); I[32].Name = "Star"
  I[32]:SetAttribute("SimPath", "Slam.A.Star")
  soft(I[32], "Brightness", 7)
  soft(I[32], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[32], "Enabled", true)
  soft(I[32], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[32], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[32], "FlipbookBlendFrames", false)
  soft(I[32], "Lifetime", NumberRange.new(0.51, 0.51))
  soft(I[32], "LightInfluence", 0)
  soft(I[32], "Rate", 0)
  soft(I[32], "Rotation", NumberRange.new(0, 360))
  soft(I[32], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.85, 0), NumberSequenceKeypoint.new(1, 7.125, 0)}))
  soft(I[32], "Speed", NumberRange.new(0, 0))
  I[32].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[32], "ZOffset", 3)
  I[32].Rate = 0
  I[32].Parent = I[30]
  I[33] = Instance.new("ParticleEmitter"); I[33].Name = "Dark"
  I[33]:SetAttribute("SimPath", "Slam.A.Dark")
  soft(I[33], "Brightness", 3)
  soft(I[33], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[33], "Enabled", true)
  soft(I[33], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[33], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[33], "FlipbookBlendFrames", false)
  soft(I[33], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[33], "LightInfluence", 0)
  soft(I[33], "Rate", 0)
  soft(I[33], "Rotation", NumberRange.new(0, 360))
  soft(I[33], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.8, 0), NumberSequenceKeypoint.new(1, 8.3125, 0)}))
  soft(I[33], "Speed", NumberRange.new(0, 0))
  I[33].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[33], "ZOffset", 0.5)
  I[33].Rate = 0
  I[33].Parent = I[30]
  I[34] = Instance.new("ParticleEmitter"); I[34].Name = "Needles"
  I[34]:SetAttribute("SimPath", "Slam.Needles")
  soft(I[34], "Brightness", 4.5)
  soft(I[34], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[34], "Drag", 3.689)
  soft(I[34], "Enabled", true)
  soft(I[34], "Lifetime", NumberRange.new(0.3, 0.675))
  soft(I[34], "LightEmission", 0.5)
  soft(I[34], "LightInfluence", 0)
  soft(I[34], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[34], "Rate", 0)
  soft(I[34], "Rotation", NumberRange.new(90, 90))
  soft(I[34], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[34], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.1875, 0.4275), NumberSequenceKeypoint.new(0.6, 0.8075, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[34], "Speed", NumberRange.new(29.4377, 58.8755))
  soft(I[34], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[34].Texture = tex(assets, "sim:spark_needle")
  soft(I[34], "ZOffset", 2)
  I[34].Rate = 0
  I[34].Parent = I[29]
  I[35] = Instance.new("ParticleEmitter"); I[35].Name = "Slivers"
  I[35]:SetAttribute("SimPath", "Slam.Slivers")
  soft(I[35], "Acceleration", Vector3.new(0, -19.863, 0))
  soft(I[35], "Brightness", 6)
  soft(I[35], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[35], "Drag", 1.771)
  soft(I[35], "Enabled", true)
  soft(I[35], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[35], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[35], "FlipbookStartRandom", true)
  soft(I[35], "Lifetime", NumberRange.new(0.675, 1.35))
  soft(I[35], "LightInfluence", 0)
  soft(I[35], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[35], "Rate", 0)
  soft(I[35], "Rotation", NumberRange.new(90, 90))
  soft(I[35], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[35], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2375, 0), NumberSequenceKeypoint.new(0.12, 0.8075, 0.3325), NumberSequenceKeypoint.new(0.7, 0.665, 0.2375), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[35], "Speed", NumberRange.new(14.018, 36.4467))
  I[35].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[35], "ZOffset", 2.5)
  I[35].Rate = 0
  I[35].Parent = I[29]
  I[36] = Instance.new("ParticleEmitter"); I[36].Name = "Mist"
  I[36]:SetAttribute("SimPath", "Slam.Mist")
  soft(I[36], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[36], "Brightness", 4)
  soft(I[36], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[36], "Drag", 2.213)
  soft(I[36], "Enabled", true)
  soft(I[36], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[36], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[36], "FlipbookBlendFrames", false)
  soft(I[36], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[36], "LightInfluence", 0.1)
  soft(I[36], "Rate", 0)
  soft(I[36], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[36], "Rotation", NumberRange.new(0, 360))
  soft(I[36], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[36], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.855, 0), NumberSequenceKeypoint.new(1, 2.85, 0.665)}))
  soft(I[36], "Speed", NumberRange.new(4.2054, 11.2144))
  I[36].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[36], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[36], "ZOffset", -1)
  I[36].Rate = 0
  I[36].Parent = I[29]
  I[37] = Instance.new("Part"); I[37].Name = "SlamSky"
  I[37]:SetAttribute("SimPath", "SlamSky")
  soft(I[37], "CFrame", CFrame.new(0, 0.9, -1.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[37], "Size", Vector3.new(1, 1, 1))
  soft(I[37], "Transparency", 1)
  I[37].Anchored = true; I[37].CanCollide = false; I[37].CanQuery = false; I[37].CanTouch = false; I[37].CastShadow = false
  I[37].Parent = folder
  I[38] = Instance.new("Attachment"); I[38].Name = "A"
  I[38]:SetAttribute("SimPath", "SlamSky.A")
  soft(I[38], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[38].Parent = I[37]
  I[39] = Instance.new("ParticleEmitter"); I[39].Name = "Up"
  I[39]:SetAttribute("SimPath", "SlamSky.A.Up")
  soft(I[39], "Acceleration", Vector3.new(0, -31.362, 0))
  soft(I[39], "Brightness", 6)
  soft(I[39], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[39], "Drag", 1.18)
  soft(I[39], "Enabled", true)
  soft(I[39], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[39], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[39], "FlipbookStartRandom", true)
  soft(I[39], "Lifetime", NumberRange.new(0.9, 1.725))
  soft(I[39], "LightInfluence", 0)
  soft(I[39], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[39], "Rate", 0)
  soft(I[39], "Rotation", NumberRange.new(90, 90))
  soft(I[39], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.19, 0), NumberSequenceKeypoint.new(0.15, 0.7125, 0.285), NumberSequenceKeypoint.new(0.7, 0.5225, 0.19), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[39], "Speed", NumberRange.new(23.8306, 49.0629))
  soft(I[39], "SpreadAngle", Vector2.new(42, 42))
  I[39].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[39], "ZOffset", 1)
  I[39].Rate = 0
  I[39].Parent = I[38]
  I[40] = Instance.new("ParticleEmitter"); I[40].Name = "Glitter"
  I[40]:SetAttribute("SimPath", "SlamSky.A.Glitter")
  soft(I[40], "Acceleration", Vector3.new(0, -13.59, 0))
  soft(I[40], "Brightness", 4)
  soft(I[40], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[40], "Drag", 1.18)
  soft(I[40], "Enabled", true)
  soft(I[40], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[40], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[40], "FlipbookStartRandom", true)
  soft(I[40], "Lifetime", NumberRange.new(1.05, 2.25))
  soft(I[40], "LightEmission", 1)
  soft(I[40], "LightInfluence", 0)
  soft(I[40], "Rate", 0)
  soft(I[40], "RotSpeed", NumberRange.new(-133.3333, 133.3333))
  soft(I[40], "Rotation", NumberRange.new(0, 360))
  soft(I[40], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.3325, 0.1188), NumberSequenceKeypoint.new(0.7, 0.19, 0.0712), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[40], "Speed", NumberRange.new(9.8126, 28.0359))
  soft(I[40], "SpreadAngle", Vector2.new(70, 70))
  I[40].Texture = tex(assets, "sim:impact_star4_2x2")
  I[40].Rate = 0
  I[40].Parent = I[38]
  I[41] = Instance.new("Part"); I[41].Name = "Floor"
  I[41]:SetAttribute("SimPath", "Floor")
  soft(I[41], "CFrame", CFrame.new(0, 0.45, -1.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[41], "Size", Vector3.new(3, 0.1, 3))
  soft(I[41], "Transparency", 1)
  I[41].Anchored = true; I[41].CanCollide = false; I[41].CanQuery = false; I[41].CanTouch = false; I[41].CastShadow = false
  I[41].Parent = folder
  I[42] = Instance.new("Attachment"); I[42].Name = "A"
  I[42]:SetAttribute("SimPath", "Floor.A")
  soft(I[42], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[42].Parent = I[41]
  I[43] = Instance.new("ParticleEmitter"); I[43].Name = "Ring0"
  I[43]:SetAttribute("SimPath", "Floor.A.Ring0")
  soft(I[43], "Brightness", 5)
  soft(I[43], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[43], "Enabled", true)
  soft(I[43], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[43], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[43], "FlipbookBlendFrames", false)
  soft(I[43], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[43], "LightEmission", 0.2)
  soft(I[43], "LightInfluence", 0)
  soft(I[43], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[43], "Rate", 0)
  soft(I[43], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(1, 12.5, 0)}))
  soft(I[43], "Speed", NumberRange.new(0.0074, 0.0074))
  I[43].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[43], "ZOffset", 0.3)
  I[43].Rate = 0
  I[43].Parent = I[42]
  I[44] = Instance.new("ParticleEmitter"); I[44].Name = "Ring1"
  I[44]:SetAttribute("SimPath", "Floor.A.Ring1")
  soft(I[44], "Brightness", 5)
  soft(I[44], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[44], "Enabled", true)
  soft(I[44], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[44], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[44], "FlipbookBlendFrames", false)
  soft(I[44], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[44], "LightEmission", 0.2)
  soft(I[44], "LightInfluence", 0)
  soft(I[44], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[44], "Rate", 0)
  soft(I[44], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(1, 9.75, 0)}))
  soft(I[44], "Speed", NumberRange.new(0.0074, 0.0074))
  I[44].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[44], "ZOffset", 0.25)
  I[44].Rate = 0
  I[44].Parent = I[42]
  I[45] = Instance.new("ParticleEmitter"); I[45].Name = "Race"
  I[45]:SetAttribute("SimPath", "Floor.Race")
  soft(I[45], "Brightness", 4)
  soft(I[45], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[45], "Drag", 3.689)
  soft(I[45], "Enabled", true)
  soft(I[45], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[45], "LightEmission", 0.6)
  soft(I[45], "LightInfluence", 0)
  soft(I[45], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[45], "Rate", 0)
  soft(I[45], "Rotation", NumberRange.new(90, 90))
  soft(I[45], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[45], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[45], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.6, 0.6), NumberSequenceKeypoint.new(0.5, 1.2, 0.4), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[45], "Speed", NumberRange.new(22.1336, 48.694))
  soft(I[45], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[45].Texture = tex(assets, "sim:spark_needle")
  I[45].Rate = 0
  I[45].Parent = I[41]
  I[46] = Instance.new("Part"); I[46].Name = "FloorSnow"
  I[46]:SetAttribute("SimPath", "FloorSnow")
  soft(I[46], "CFrame", CFrame.new(0, 2.3, -1.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[46], "Size", Vector3.new(5, 0.5, 5))
  soft(I[46], "Transparency", 1)
  I[46].Anchored = true; I[46].CanCollide = false; I[46].CanQuery = false; I[46].CanTouch = false; I[46].CastShadow = false
  I[46].Parent = folder
  I[47] = Instance.new("ParticleEmitter"); I[47].Name = "Puffs"
  I[47]:SetAttribute("SimPath", "FloorSnow.Puffs")
  soft(I[47], "Acceleration", Vector3.new(0, 1.568, 0))
  soft(I[47], "Brightness", 4.5)
  soft(I[47], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[47], "Drag", 2.213)
  soft(I[47], "Enabled", true)
  soft(I[47], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[47], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[47], "FlipbookBlendFrames", false)
  soft(I[47], "Lifetime", NumberRange.new(0.825, 1.5))
  soft(I[47], "LightInfluence", 0)
  soft(I[47], "Rate", 0)
  soft(I[47], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[47], "Rotation", NumberRange.new(0, 360))
  soft(I[47], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[47], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[47], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0.2), NumberSequenceKeypoint.new(0.3, 1.7, 0.5), NumberSequenceKeypoint.new(0.6, 1.4, 0.4), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[47], "Speed", NumberRange.new(13.2802, 23.6092))
  I[47].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[47], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[47].Rate = 0
  I[47].Parent = I[46]
  I[48] = meshPart(assets, "sim:dome"); I[48].Name = "FloorDome"
  I[48]:SetAttribute("SimPath", "FloorDome")
  soft(I[48], "CFrame", CFrame.new(0, 0.1, -1.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[48], "Size", Vector3.new(2, 1, 2))
  soft(I[48], "Color", Color3.new(1, 1, 1))
  soft(I[48], "Material", Enum.Material.SmoothPlastic)
  soft(I[48], "Transparency", 1)
  pcall(function() I[48].DoubleSided = true end)
  I[48].Anchored = true; I[48].CanCollide = false; I[48].CanQuery = false; I[48].CanTouch = false; I[48].CastShadow = false
  I[48].Parent = folder
  I[49] = Instance.new("SurfaceAppearance"); I[49].Name = "Look"
  I[49]:SetAttribute("SimPath", "FloorDome.Look")
  soft(I[49], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[49], "Color", Color3.new(0.16, 0.68, 1))
  I[49].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[49], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[49], "EmissiveStrength", 2.2)
  soft(I[49], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[49].Parent = I[48]
  I[50] = meshPart(assets, "sim:plane"); I[50].Name = "Stand0"
  I[50]:SetAttribute("SimPath", "Stand0")
  soft(I[50], "CFrame", CFrame.new(0, 0.22, -1.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[50], "Size", Vector3.new(1.8, 0.05, 1.8))
  soft(I[50], "Color", Color3.new(1, 1, 1))
  soft(I[50], "Material", Enum.Material.SmoothPlastic)
  soft(I[50], "Transparency", 1)
  pcall(function() I[50].DoubleSided = true end)
  I[50].Anchored = true; I[50].CanCollide = false; I[50].CanQuery = false; I[50].CanTouch = false; I[50].CastShadow = false
  I[50].Parent = folder
  I[51] = Instance.new("SurfaceAppearance"); I[51].Name = "Look"
  I[51]:SetAttribute("SimPath", "Stand0.Look")
  soft(I[51], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[51], "Color", Color3.new(0.16, 0.68, 1))
  I[51].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[51], tex(assets, "sim:cc_frost__em"))
  soft(I[51], "EmissiveStrength", 1.6)
  soft(I[51], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[51].Parent = I[50]
  I[52] = meshPart(assets, "sim:plane"); I[52].Name = "Stand1"
  I[52]:SetAttribute("SimPath", "Stand1")
  soft(I[52], "CFrame", CFrame.new(0, 0.245, -1.9, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[52], "Size", Vector3.new(1.332, 0.05, 1.332))
  soft(I[52], "Color", Color3.new(1, 1, 1))
  soft(I[52], "Material", Enum.Material.SmoothPlastic)
  soft(I[52], "Transparency", 1)
  pcall(function() I[52].DoubleSided = true end)
  I[52].Anchored = true; I[52].CanCollide = false; I[52].CanQuery = false; I[52].CanTouch = false; I[52].CastShadow = false
  I[52].Parent = folder
  I[53] = Instance.new("SurfaceAppearance"); I[53].Name = "Look"
  I[53]:SetAttribute("SimPath", "Stand1.Look")
  soft(I[53], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[53], "Color", Color3.new(0.68, 0.93, 1))
  I[53].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[53], tex(assets, "sim:cc_frost__em"))
  soft(I[53], "EmissiveStrength", 2.1)
  soft(I[53], "EmissiveTint", Color3.new(0.68, 0.93, 1))
  I[53].Parent = I[52]
  I[54] = meshPart(assets, "sim:plane"); I[54].Name = "Stand2"
  I[54]:SetAttribute("SimPath", "Stand2")
  soft(I[54], "CFrame", CFrame.new(0, 0.27, -1.9, -0.6947, 0, 0.7193, 0, 1, 0, -0.7193, 0, -0.6947))
  soft(I[54], "Size", Vector3.new(2.07, 0.05, 2.07))
  soft(I[54], "Color", Color3.new(1, 1, 1))
  soft(I[54], "Material", Enum.Material.SmoothPlastic)
  soft(I[54], "Transparency", 1)
  pcall(function() I[54].DoubleSided = true end)
  I[54].Anchored = true; I[54].CanCollide = false; I[54].CanQuery = false; I[54].CanTouch = false; I[54].CastShadow = false
  I[54].Parent = folder
  I[55] = Instance.new("SurfaceAppearance"); I[55].Name = "Look"
  I[55]:SetAttribute("SimPath", "Stand2.Look")
  soft(I[55], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[55], "Color", Color3.new(0.05, 0.3, 1))
  I[55].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[55], tex(assets, "sim:glow_falloff__em"))
  soft(I[55], "EmissiveStrength", 1.5)
  soft(I[55], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[55].Parent = I[54]
  I[56] = meshPart(assets, "sim:cc_spike_0"); I[56].Name = "Ring0"
  I[56]:SetAttribute("SimPath", "Ring0")
  soft(I[56], "CFrame", CFrame.new(0.3607, -1.4574, -5.3045, -0.8728, 0.0533, 0.4852, -0.2322, 0.829, -0.5087, -0.4293, -0.5567, -0.7112))
  soft(I[56], "Size", Vector3.new(1.268, 3.064, 1.376))
  soft(I[56], "Color", Color3.new(1, 1, 1))
  soft(I[56], "Material", Enum.Material.SmoothPlastic)
  soft(I[56], "Transparency", 1)
  pcall(function() I[56].DoubleSided = true end)
  I[56].Anchored = true; I[56].CanCollide = false; I[56].CanQuery = false; I[56].CanTouch = false; I[56].CastShadow = false
  I[56].Parent = folder
  I[57] = Instance.new("SurfaceAppearance"); I[57].Name = "Look"
  I[57]:SetAttribute("SimPath", "Ring0.Look")
  soft(I[57], "Color", Color3.new(0.86, 0.93, 1))
  I[57].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[57], tex(assets, "sim:cc_ice__em"))
  soft(I[57], "EmissiveStrength", 0.22)
  soft(I[57], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[57].Parent = I[56]
  I[58] = meshPart(assets, "sim:cc_spike_0"); I[58].Name = "Ring0Glow"
  I[58]:SetAttribute("SimPath", "Ring0Glow")
  soft(I[58], "CFrame", CFrame.new(0.3607, -1.4574, -5.3045, -0.8728, 0.0533, 0.4852, -0.2322, 0.829, -0.5087, -0.4293, -0.5567, -0.7112))
  soft(I[58], "Size", Vector3.new(1.3314, 3.2172, 1.4448))
  soft(I[58], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[58], "Material", Enum.Material.Neon)
  soft(I[58], "Transparency", 1)
  pcall(function() I[58].DoubleSided = true end)
  I[58].Anchored = true; I[58].CanCollide = false; I[58].CanQuery = false; I[58].CanTouch = false; I[58].CastShadow = false
  I[58].Parent = folder
  I[59] = meshPart(assets, "sim:cc_spike_1"); I[59].Name = "Ring1"
  I[59]:SetAttribute("SimPath", "Ring1")
  soft(I[59], "CFrame", CFrame.new(-3.0315, -0.5999, -5.8405, -0.7018, -0.4527, 0.5501, -0.6751, 0.6691, -0.3106, -0.2275, -0.5894, -0.7752))
  soft(I[59], "Size", Vector3.new(0.521, 1.666, 0.534))
  soft(I[59], "Color", Color3.new(1, 1, 1))
  soft(I[59], "Material", Enum.Material.SmoothPlastic)
  soft(I[59], "Transparency", 1)
  pcall(function() I[59].DoubleSided = true end)
  I[59].Anchored = true; I[59].CanCollide = false; I[59].CanQuery = false; I[59].CanTouch = false; I[59].CastShadow = false
  I[59].Parent = folder
  I[60] = Instance.new("SurfaceAppearance"); I[60].Name = "Look"
  I[60]:SetAttribute("SimPath", "Ring1.Look")
  soft(I[60], "Color", Color3.new(0.86, 0.93, 1))
  I[60].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[60], tex(assets, "sim:cc_ice__em"))
  soft(I[60], "EmissiveStrength", 0.22)
  soft(I[60], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[60].Parent = I[59]
  I[61] = meshPart(assets, "sim:cc_spike_2"); I[61].Name = "Ring2"
  I[61]:SetAttribute("SimPath", "Ring2")
  soft(I[61], "CFrame", CFrame.new(-3.5654, -1.2053, -2.3887, 0.7305, -0.5533, 0.4002, 0.4365, 0.829, 0.3496, -0.5252, -0.0807, 0.8471))
  soft(I[61], "Size", Vector3.new(0.827, 2.524, 1.068))
  soft(I[61], "Color", Color3.new(1, 1, 1))
  soft(I[61], "Material", Enum.Material.SmoothPlastic)
  soft(I[61], "Transparency", 1)
  pcall(function() I[61].DoubleSided = true end)
  I[61].Anchored = true; I[61].CanCollide = false; I[61].CanQuery = false; I[61].CanTouch = false; I[61].CastShadow = false
  I[61].Parent = folder
  I[62] = Instance.new("SurfaceAppearance"); I[62].Name = "Look"
  I[62]:SetAttribute("SimPath", "Ring2.Look")
  soft(I[62], "Color", Color3.new(0.86, 0.93, 1))
  I[62].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[62], tex(assets, "sim:cc_ice__em"))
  soft(I[62], "EmissiveStrength", 0.22)
  soft(I[62], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[62].Parent = I[61]
  I[63] = meshPart(assets, "sim:cc_spike_2"); I[63].Name = "Ring2Glow"
  I[63]:SetAttribute("SimPath", "Ring2Glow")
  soft(I[63], "CFrame", CFrame.new(-3.5654, -1.2053, -2.3887, 0.7305, -0.5533, 0.4002, 0.4365, 0.829, 0.3496, -0.5252, -0.0807, 0.8471))
  soft(I[63], "Size", Vector3.new(0.8684, 2.6502, 1.1214))
  soft(I[63], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[63], "Material", Enum.Material.Neon)
  soft(I[63], "Transparency", 1)
  pcall(function() I[63].DoubleSided = true end)
  I[63].Anchored = true; I[63].CanCollide = false; I[63].CanQuery = false; I[63].CanTouch = false; I[63].CastShadow = false
  I[63].Parent = folder
  I[64] = meshPart(assets, "sim:cc_spike_0"); I[64].Name = "Ring3"
  I[64]:SetAttribute("SimPath", "Ring3")
  soft(I[64], "CFrame", CFrame.new(-2.9181, -0.541, 2.2822, -0.8998, -0.4264, 0.0918, -0.2455, 0.6691, 0.7014, -0.3605, 0.6086, -0.7068))
  soft(I[64], "Size", Vector3.new(0.595, 1.437, 0.645))
  soft(I[64], "Color", Color3.new(1, 1, 1))
  soft(I[64], "Material", Enum.Material.SmoothPlastic)
  soft(I[64], "Transparency", 1)
  pcall(function() I[64].DoubleSided = true end)
  I[64].Anchored = true; I[64].CanCollide = false; I[64].CanQuery = false; I[64].CanTouch = false; I[64].CastShadow = false
  I[64].Parent = folder
  I[65] = Instance.new("SurfaceAppearance"); I[65].Name = "Look"
  I[65]:SetAttribute("SimPath", "Ring3.Look")
  soft(I[65], "Color", Color3.new(0.86, 0.93, 1))
  I[65].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[65], tex(assets, "sim:cc_ice__em"))
  soft(I[65], "EmissiveStrength", 0.22)
  soft(I[65], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[65].Parent = I[64]
  I[66] = meshPart(assets, "sim:cc_spike_1"); I[66].Name = "Ring4"
  I[66]:SetAttribute("SimPath", "Ring4")
  soft(I[66], "CFrame", CFrame.new(0.1067, -1.3071, 1.6818, 0.3718, 0.0277, 0.9279, 0.5101, 0.829, -0.2291, -0.7756, 0.5585, 0.2941))
  soft(I[66], "Size", Vector3.new(0.838, 2.681, 0.859))
  soft(I[66], "Color", Color3.new(1, 1, 1))
  soft(I[66], "Material", Enum.Material.SmoothPlastic)
  soft(I[66], "Transparency", 1)
  pcall(function() I[66].DoubleSided = true end)
  I[66].Anchored = true; I[66].CanCollide = false; I[66].CanQuery = false; I[66].CanTouch = false; I[66].CastShadow = false
  I[66].Parent = folder
  I[67] = Instance.new("SurfaceAppearance"); I[67].Name = "Look"
  I[67]:SetAttribute("SimPath", "Ring4.Look")
  soft(I[67], "Color", Color3.new(0.86, 0.93, 1))
  I[67].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[67], tex(assets, "sim:cc_ice__em"))
  soft(I[67], "EmissiveStrength", 0.22)
  soft(I[67], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[67].Parent = I[66]
  I[68] = meshPart(assets, "sim:cc_spike_1"); I[68].Name = "Ring4Glow"
  I[68]:SetAttribute("SimPath", "Ring4Glow")
  soft(I[68], "CFrame", CFrame.new(0.1067, -1.3071, 1.6818, 0.3718, 0.0277, 0.9279, 0.5101, 0.829, -0.2291, -0.7756, 0.5585, 0.2941))
  soft(I[68], "Size", Vector3.new(0.8799, 2.8151, 0.902))
  soft(I[68], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[68], "Material", Enum.Material.Neon)
  soft(I[68], "Transparency", 1)
  pcall(function() I[68].DoubleSided = true end)
  I[68].Anchored = true; I[68].CanCollide = false; I[68].CanQuery = false; I[68].CanTouch = false; I[68].CastShadow = false
  I[68].Parent = folder
  I[69] = meshPart(assets, "sim:cc_spike_2"); I[69].Name = "Ring5"
  I[69]:SetAttribute("SimPath", "Ring5")
  soft(I[69], "CFrame", CFrame.new(3.5271, -0.6155, 1.7346, -0.2749, 0.5168, 0.8108, 0.7204, 0.6691, -0.1823, -0.6367, 0.534, -0.5563))
  soft(I[69], "Size", Vector3.new(0.514, 1.568, 0.663))
  soft(I[69], "Color", Color3.new(1, 1, 1))
  soft(I[69], "Material", Enum.Material.SmoothPlastic)
  soft(I[69], "Transparency", 1)
  pcall(function() I[69].DoubleSided = true end)
  I[69].Anchored = true; I[69].CanCollide = false; I[69].CanQuery = false; I[69].CanTouch = false; I[69].CastShadow = false
  I[69].Parent = folder
  I[70] = Instance.new("SurfaceAppearance"); I[70].Name = "Look"
  I[70]:SetAttribute("SimPath", "Ring5.Look")
  soft(I[70], "Color", Color3.new(0.86, 0.93, 1))
  I[70].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[70], tex(assets, "sim:cc_ice__em"))
  soft(I[70], "EmissiveStrength", 0.22)
  soft(I[70], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[70].Parent = I[69]
  I[71] = meshPart(assets, "sim:cc_spike_0"); I[71].Name = "Ring6"
  I[71]:SetAttribute("SimPath", "Ring6")
  soft(I[71], "CFrame", CFrame.new(3.4022, -1.389, -1.5287, 0.6949, 0.556, -0.456, -0.5032, 0.829, 0.2439, 0.5137, 0.06, 0.8559))
  soft(I[71], "Size", Vector3.new(1.227, 2.966, 1.332))
  soft(I[71], "Color", Color3.new(1, 1, 1))
  soft(I[71], "Material", Enum.Material.SmoothPlastic)
  soft(I[71], "Transparency", 1)
  pcall(function() I[71].DoubleSided = true end)
  I[71].Anchored = true; I[71].CanCollide = false; I[71].CanQuery = false; I[71].CanTouch = false; I[71].CastShadow = false
  I[71].Parent = folder
  I[72] = Instance.new("SurfaceAppearance"); I[72].Name = "Look"
  I[72]:SetAttribute("SimPath", "Ring6.Look")
  soft(I[72], "Color", Color3.new(0.86, 0.93, 1))
  I[72].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[72], tex(assets, "sim:cc_ice__em"))
  soft(I[72], "EmissiveStrength", 0.22)
  soft(I[72], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[72].Parent = I[71]
  I[73] = meshPart(assets, "sim:cc_spike_0"); I[73].Name = "Ring6Glow"
  I[73]:SetAttribute("SimPath", "Ring6Glow")
  soft(I[73], "CFrame", CFrame.new(3.4022, -1.389, -1.5287, 0.6949, 0.556, -0.456, -0.5032, 0.829, 0.2439, 0.5137, 0.06, 0.8559))
  soft(I[73], "Size", Vector3.new(1.2884, 3.1143, 1.3986))
  soft(I[73], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[73], "Material", Enum.Material.Neon)
  soft(I[73], "Transparency", 1)
  pcall(function() I[73].DoubleSided = true end)
  I[73].Anchored = true; I[73].CanCollide = false; I[73].CanQuery = false; I[73].CanTouch = false; I[73].CastShadow = false
  I[73].Parent = folder
  I[74] = meshPart(assets, "sim:cc_spike_1"); I[74].Name = "Ring7"
  I[74]:SetAttribute("SimPath", "Ring7")
  soft(I[74], "CFrame", CFrame.new(4.1182, -0.5598, -4.9206, -0.7992, 0.5951, 0.084, 0.4349, 0.6691, -0.6026, -0.4148, -0.4451, -0.7936))
  soft(I[74], "Size", Vector3.new(0.452, 1.445, 0.463))
  soft(I[74], "Color", Color3.new(1, 1, 1))
  soft(I[74], "Material", Enum.Material.SmoothPlastic)
  soft(I[74], "Transparency", 1)
  pcall(function() I[74].DoubleSided = true end)
  I[74].Anchored = true; I[74].CanCollide = false; I[74].CanQuery = false; I[74].CanTouch = false; I[74].CastShadow = false
  I[74].Parent = folder
  I[75] = Instance.new("SurfaceAppearance"); I[75].Name = "Look"
  I[75]:SetAttribute("SimPath", "Ring7.Look")
  soft(I[75], "Color", Color3.new(0.86, 0.93, 1))
  I[75].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[75], tex(assets, "sim:cc_ice__em"))
  soft(I[75], "EmissiveStrength", 0.22)
  soft(I[75], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[75].Parent = I[74]
  I[76] = meshPart(assets, "sim:plane"); I[76].Name = "Crack0"
  I[76]:SetAttribute("SimPath", "Crack0")
  soft(I[76], "CFrame", CFrame.new(0, 0.33, -3.5, 0.9795, 0, -0.2013, 0, 1, 0, 0.2013, 0, 0.9795))
  soft(I[76], "Size", Vector3.new(0.4, 0.05, 0.4))
  soft(I[76], "Color", Color3.new(1, 1, 1))
  soft(I[76], "Material", Enum.Material.SmoothPlastic)
  soft(I[76], "Transparency", 1)
  pcall(function() I[76].DoubleSided = true end)
  I[76].Anchored = true; I[76].CanCollide = false; I[76].CanQuery = false; I[76].CanTouch = false; I[76].CastShadow = false
  I[76].Parent = folder
  I[77] = Instance.new("SurfaceAppearance"); I[77].Name = "Look"
  I[77]:SetAttribute("SimPath", "Crack0.Look")
  soft(I[77], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[77], "Color", Color3.new(0.16, 0.68, 1))
  I[77].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[77], tex(assets, "sim:crack_glow__em"))
  soft(I[77], "EmissiveStrength", 3)
  soft(I[77], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[77].Parent = I[76]
  I[78] = meshPart(assets, "sim:plane"); I[78].Name = "Crack1"
  I[78]:SetAttribute("SimPath", "Crack1")
  soft(I[78], "CFrame", CFrame.new(0.4952, 0.34, -4.375, -0.9539, 0, 0.3001, 0, 1, 0, -0.3001, 0, -0.9539))
  soft(I[78], "Size", Vector3.new(0.4, 0.05, 0.4))
  soft(I[78], "Color", Color3.new(1, 1, 1))
  soft(I[78], "Material", Enum.Material.SmoothPlastic)
  soft(I[78], "Transparency", 1)
  pcall(function() I[78].DoubleSided = true end)
  I[78].Anchored = true; I[78].CanCollide = false; I[78].CanQuery = false; I[78].CanTouch = false; I[78].CastShadow = false
  I[78].Parent = folder
  I[79] = Instance.new("SurfaceAppearance"); I[79].Name = "Look"
  I[79]:SetAttribute("SimPath", "Crack1.Look")
  soft(I[79], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[79], "Color", Color3.new(0.16, 0.68, 1))
  I[79].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[79], tex(assets, "sim:crack_glow__em"))
  soft(I[79], "EmissiveStrength", 3)
  soft(I[79], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[79].Parent = I[78]
  I[80] = meshPart(assets, "sim:cc_spike_1"); I[80].Name = "Edge1L"
  I[80]:SetAttribute("SimPath", "Edge1L")
  soft(I[80], "CFrame", CFrame.new(0.0654, -0.651, -4.3171, 0.592, -0.547, 0.5919, 0.2849, 0.829, 0.4812, -0.7539, -0.1163, 0.6467))
  soft(I[80], "Size", Vector3.new(0.975, 1.262, 1))
  soft(I[80], "Color", Color3.new(1, 1, 1))
  soft(I[80], "Material", Enum.Material.SmoothPlastic)
  soft(I[80], "Transparency", 1)
  pcall(function() I[80].DoubleSided = true end)
  I[80].Anchored = true; I[80].CanCollide = false; I[80].CanQuery = false; I[80].CanTouch = false; I[80].CastShadow = false
  I[80].Parent = folder
  I[81] = Instance.new("SurfaceAppearance"); I[81].Name = "Look"
  I[81]:SetAttribute("SimPath", "Edge1L.Look")
  soft(I[81], "Color", Color3.new(0.86, 0.93, 1))
  I[81].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[81], tex(assets, "sim:cc_ice__em"))
  soft(I[81], "EmissiveStrength", 0.22)
  soft(I[81], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[81].Parent = I[80]
  I[82] = meshPart(assets, "sim:cc_spike_2"); I[82].Name = "Edge1R"
  I[82]:SetAttribute("SimPath", "Edge1R")
  soft(I[82], "CFrame", CFrame.new(0.8415, -0.6047, -4.5375, -0.4366, 0.547, -0.7143, 0.401, 0.829, 0.3898, 0.8054, -0.1163, -0.5813))
  soft(I[82], "Size", Vector3.new(1.022, 1.263, 1.32))
  soft(I[82], "Color", Color3.new(1, 1, 1))
  soft(I[82], "Material", Enum.Material.SmoothPlastic)
  soft(I[82], "Transparency", 1)
  pcall(function() I[82].DoubleSided = true end)
  I[82].Anchored = true; I[82].CanCollide = false; I[82].CanQuery = false; I[82].CanTouch = false; I[82].CastShadow = false
  I[82].Parent = folder
  I[83] = Instance.new("SurfaceAppearance"); I[83].Name = "Look"
  I[83]:SetAttribute("SimPath", "Edge1R.Look")
  soft(I[83], "Color", Color3.new(0.86, 0.93, 1))
  I[83].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[83], tex(assets, "sim:cc_ice__em"))
  soft(I[83], "EmissiveStrength", 0.22)
  soft(I[83], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[83].Parent = I[82]
  I[84] = meshPart(assets, "sim:plane"); I[84].Name = "Crack2"
  I[84]:SetAttribute("SimPath", "Crack2")
  soft(I[84], "CFrame", CFrame.new(-0.4996, 0.35, -5.25, 0.9451, 0, -0.3268, 0, 1, 0, 0.3268, 0, 0.9451))
  soft(I[84], "Size", Vector3.new(0.4, 0.05, 0.4))
  soft(I[84], "Color", Color3.new(1, 1, 1))
  soft(I[84], "Material", Enum.Material.SmoothPlastic)
  soft(I[84], "Transparency", 1)
  pcall(function() I[84].DoubleSided = true end)
  I[84].Anchored = true; I[84].CanCollide = false; I[84].CanQuery = false; I[84].CanTouch = false; I[84].CastShadow = false
  I[84].Parent = folder
  I[85] = Instance.new("SurfaceAppearance"); I[85].Name = "Look"
  I[85]:SetAttribute("SimPath", "Crack2.Look")
  soft(I[85], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[85], "Color", Color3.new(0.16, 0.68, 1))
  I[85].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[85], tex(assets, "sim:crack_glow__em"))
  soft(I[85], "EmissiveStrength", 3)
  soft(I[85], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[85].Parent = I[84]
  I[86] = meshPart(assets, "sim:cc_spike_2"); I[86].Name = "Edge2L"
  I[86]:SetAttribute("SimPath", "Edge2L")
  soft(I[86], "CFrame", CFrame.new(-0.8409, -0.6736, -5.1727, 0.4958, -0.547, 0.6746, 0.2089, 0.829, 0.5187, -0.843, -0.1163, 0.5253))
  soft(I[86], "Size", Vector3.new(1.063, 1.427, 1.372))
  soft(I[86], "Color", Color3.new(1, 1, 1))
  soft(I[86], "Material", Enum.Material.SmoothPlastic)
  soft(I[86], "Transparency", 1)
  pcall(function() I[86].DoubleSided = true end)
  I[86].Anchored = true; I[86].CanCollide = false; I[86].CanQuery = false; I[86].CanTouch = false; I[86].CastShadow = false
  I[86].Parent = folder
  I[87] = Instance.new("SurfaceAppearance"); I[87].Name = "Look"
  I[87]:SetAttribute("SimPath", "Edge2L.Look")
  soft(I[87], "Color", Color3.new(0.86, 0.93, 1))
  I[87].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[87], tex(assets, "sim:cc_ice__em"))
  soft(I[87], "EmissiveStrength", 0.22)
  soft(I[87], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[87].Parent = I[86]
  I[88] = meshPart(assets, "sim:cc_spike_3"); I[88].Name = "Edge2R"
  I[88]:SetAttribute("SimPath", "Edge2R")
  soft(I[88], "CFrame", CFrame.new(-0.0831, -0.726, -4.989, -0.7011, 0.547, -0.4575, 0.5295, 0.829, 0.1798, 0.4776, -0.1163, -0.8708))
  soft(I[88], "Size", Vector3.new(0.756, 1.404, 0.346))
  soft(I[88], "Color", Color3.new(1, 1, 1))
  soft(I[88], "Material", Enum.Material.SmoothPlastic)
  soft(I[88], "Transparency", 1)
  pcall(function() I[88].DoubleSided = true end)
  I[88].Anchored = true; I[88].CanCollide = false; I[88].CanQuery = false; I[88].CanTouch = false; I[88].CastShadow = false
  I[88].Parent = folder
  I[89] = Instance.new("SurfaceAppearance"); I[89].Name = "Look"
  I[89]:SetAttribute("SimPath", "Edge2R.Look")
  soft(I[89], "Color", Color3.new(0.86, 0.93, 1))
  I[89].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[89], tex(assets, "sim:cc_ice__em"))
  soft(I[89], "EmissiveStrength", 0.22)
  soft(I[89], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[89].Parent = I[88]
  I[90] = meshPart(assets, "sim:plane"); I[90].Name = "Crack3"
  I[90]:SetAttribute("SimPath", "Crack3")
  soft(I[90], "CFrame", CFrame.new(0.1363, 0.36, -6.125, -0.9735, 0, -0.2287, 0, 1, 0, 0.2287, 0, -0.9735))
  soft(I[90], "Size", Vector3.new(0.4, 0.05, 0.4))
  soft(I[90], "Color", Color3.new(1, 1, 1))
  soft(I[90], "Material", Enum.Material.SmoothPlastic)
  soft(I[90], "Transparency", 1)
  pcall(function() I[90].DoubleSided = true end)
  I[90].Anchored = true; I[90].CanCollide = false; I[90].CanQuery = false; I[90].CanTouch = false; I[90].CastShadow = false
  I[90].Parent = folder
  I[91] = Instance.new("SurfaceAppearance"); I[91].Name = "Look"
  I[91]:SetAttribute("SimPath", "Crack3.Look")
  soft(I[91], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[91], "Color", Color3.new(0.16, 0.68, 1))
  I[91].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[91], tex(assets, "sim:crack_glow__em"))
  soft(I[91], "EmissiveStrength", 3)
  soft(I[91], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[91].Parent = I[90]
  I[92] = meshPart(assets, "sim:cc_spike_3"); I[92].Name = "Edge3L"
  I[92]:SetAttribute("SimPath", "Edge3L")
  soft(I[92], "CFrame", CFrame.new(-0.2613, -0.7679, -5.7496, 0.6132, -0.547, 0.5699, 0.3022, 0.829, 0.4705, -0.7298, -0.1163, 0.6737))
  soft(I[92], "Size", Vector3.new(0.785, 1.566, 0.359))
  soft(I[92], "Color", Color3.new(1, 1, 1))
  soft(I[92], "Material", Enum.Material.SmoothPlastic)
  soft(I[92], "Transparency", 1)
  pcall(function() I[92].DoubleSided = true end)
  I[92].Anchored = true; I[92].CanCollide = false; I[92].CanQuery = false; I[92].CanTouch = false; I[92].CastShadow = false
  I[92].Parent = folder
  I[93] = Instance.new("SurfaceAppearance"); I[93].Name = "Look"
  I[93]:SetAttribute("SimPath", "Edge3L.Look")
  soft(I[93], "Color", Color3.new(0.86, 0.93, 1))
  I[93].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[93], tex(assets, "sim:cc_ice__em"))
  soft(I[93], "EmissiveStrength", 0.22)
  soft(I[93], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[93].Parent = I[92]
  I[94] = meshPart(assets, "sim:cc_spike_0"); I[94].Name = "Edge3R"
  I[94]:SetAttribute("SimPath", "Edge3R")
  soft(I[94], "CFrame", CFrame.new(0.4363, -0.7392, -6.1988, 0.5493, 0.547, -0.6317, -0.2506, 0.829, 0.4999, 0.7971, -0.1163, 0.5925))
  soft(I[94], "Size", Vector3.new(1.398, 1.597, 1.517))
  soft(I[94], "Color", Color3.new(1, 1, 1))
  soft(I[94], "Material", Enum.Material.SmoothPlastic)
  soft(I[94], "Transparency", 1)
  pcall(function() I[94].DoubleSided = true end)
  I[94].Anchored = true; I[94].CanCollide = false; I[94].CanQuery = false; I[94].CanTouch = false; I[94].CastShadow = false
  I[94].Parent = folder
  I[95] = Instance.new("SurfaceAppearance"); I[95].Name = "Look"
  I[95]:SetAttribute("SimPath", "Edge3R.Look")
  soft(I[95], "Color", Color3.new(0.86, 0.93, 1))
  I[95].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[95], tex(assets, "sim:cc_ice__em"))
  soft(I[95], "EmissiveStrength", 0.22)
  soft(I[95], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[95].Parent = I[94]
  I[96] = meshPart(assets, "sim:plane"); I[96].Name = "Crack4"
  I[96]:SetAttribute("SimPath", "Crack4")
  soft(I[96], "CFrame", CFrame.new(0.2047, 0.37, -7, 0.9996, 0, 0.0282, 0, 1, 0, -0.0282, 0, 0.9996))
  soft(I[96], "Size", Vector3.new(0.4, 0.05, 0.4))
  soft(I[96], "Color", Color3.new(1, 1, 1))
  soft(I[96], "Material", Enum.Material.SmoothPlastic)
  soft(I[96], "Transparency", 1)
  pcall(function() I[96].DoubleSided = true end)
  I[96].Anchored = true; I[96].CanCollide = false; I[96].CanQuery = false; I[96].CanTouch = false; I[96].CastShadow = false
  I[96].Parent = folder
  I[97] = Instance.new("SurfaceAppearance"); I[97].Name = "Look"
  I[97]:SetAttribute("SimPath", "Crack4.Look")
  soft(I[97], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[97], "Color", Color3.new(0.16, 0.68, 1))
  I[97].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[97], tex(assets, "sim:crack_glow__em"))
  soft(I[97], "EmissiveStrength", 3)
  soft(I[97], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[97].Parent = I[96]
  I[98] = meshPart(assets, "sim:cc_spike_0"); I[98].Name = "Edge4L"
  I[98]:SetAttribute("SimPath", "Edge4L")
  soft(I[98], "CFrame", CFrame.new(-0.1088, -0.8354, -7.0557, -0.6416, -0.547, -0.5378, -0.3259, 0.829, -0.4544, 0.6944, -0.1163, -0.7101))
  soft(I[98], "Size", Vector3.new(1.45, 1.762, 1.573))
  soft(I[98], "Color", Color3.new(1, 1, 1))
  soft(I[98], "Material", Enum.Material.SmoothPlastic)
  soft(I[98], "Transparency", 1)
  pcall(function() I[98].DoubleSided = true end)
  I[98].Anchored = true; I[98].CanCollide = false; I[98].CanQuery = false; I[98].CanTouch = false; I[98].CastShadow = false
  I[98].Parent = folder
  I[99] = Instance.new("SurfaceAppearance"); I[99].Name = "Look"
  I[99]:SetAttribute("SimPath", "Edge4L.Look")
  soft(I[99], "Color", Color3.new(0.86, 0.93, 1))
  I[99].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[99], tex(assets, "sim:cc_ice__em"))
  soft(I[99], "EmissiveStrength", 0.22)
  soft(I[99], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[99].Parent = I[98]
  I[100] = meshPart(assets, "sim:cc_spike_1"); I[100].Name = "Edge4R"
  I[100]:SetAttribute("SimPath", "Edge4R")
  soft(I[100], "CFrame", CFrame.new(0.4311, -0.7748, -7.0921, 0.748, 0.547, 0.376, -0.5463, 0.829, -0.1192, -0.3769, -0.1163, 0.9189))
  soft(I[100], "Size", Vector3.new(1.092, 1.756, 1.119))
  soft(I[100], "Color", Color3.new(1, 1, 1))
  soft(I[100], "Material", Enum.Material.SmoothPlastic)
  soft(I[100], "Transparency", 1)
  pcall(function() I[100].DoubleSided = true end)
  I[100].Anchored = true; I[100].CanCollide = false; I[100].CanQuery = false; I[100].CanTouch = false; I[100].CastShadow = false
  I[100].Parent = folder
  I[101] = Instance.new("SurfaceAppearance"); I[101].Name = "Look"
  I[101]:SetAttribute("SimPath", "Edge4R.Look")
  soft(I[101], "Color", Color3.new(0.86, 0.93, 1))
  I[101].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[101], tex(assets, "sim:cc_ice__em"))
  soft(I[101], "EmissiveStrength", 0.22)
  soft(I[101], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[101].Parent = I[100]
  I[102] = meshPart(assets, "sim:plane"); I[102].Name = "Crack5"
  I[102]:SetAttribute("SimPath", "Crack5")
  soft(I[102], "CFrame", CFrame.new(-0.2625, 0.38, -7.875, -0.9546, 0, 0.2978, 0, 1, 0, -0.2978, 0, -0.9546))
  soft(I[102], "Size", Vector3.new(0.4, 0.05, 0.4))
  soft(I[102], "Color", Color3.new(1, 1, 1))
  soft(I[102], "Material", Enum.Material.SmoothPlastic)
  soft(I[102], "Transparency", 1)
  pcall(function() I[102].DoubleSided = true end)
  I[102].Anchored = true; I[102].CanCollide = false; I[102].CanQuery = false; I[102].CanTouch = false; I[102].CastShadow = false
  I[102].Parent = folder
  I[103] = Instance.new("SurfaceAppearance"); I[103].Name = "Look"
  I[103]:SetAttribute("SimPath", "Crack5.Look")
  soft(I[103], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[103], "Color", Color3.new(0.16, 0.68, 1))
  I[103].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[103], tex(assets, "sim:crack_glow__em"))
  soft(I[103], "EmissiveStrength", 3)
  soft(I[103], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[103].Parent = I[102]
  I[104] = meshPart(assets, "sim:cc_spike_1"); I[104].Name = "Edge5L"
  I[104]:SetAttribute("SimPath", "Edge5L")
  soft(I[104], "CFrame", CFrame.new(-0.6745, -0.9739, -7.8801, 0.6117, -0.547, 0.5715, 0.301, 0.829, 0.4713, -0.7316, -0.1163, 0.6717))
  soft(I[104], "Size", Vector3.new(1.131, 1.921, 1.159))
  soft(I[104], "Color", Color3.new(1, 1, 1))
  soft(I[104], "Material", Enum.Material.SmoothPlastic)
  soft(I[104], "Transparency", 1)
  pcall(function() I[104].DoubleSided = true end)
  I[104].Anchored = true; I[104].CanCollide = false; I[104].CanQuery = false; I[104].CanTouch = false; I[104].CastShadow = false
  I[104].Parent = folder
  I[105] = Instance.new("SurfaceAppearance"); I[105].Name = "Look"
  I[105]:SetAttribute("SimPath", "Edge5L.Look")
  soft(I[105], "Color", Color3.new(0.86, 0.93, 1))
  I[105].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[105], tex(assets, "sim:cc_ice__em"))
  soft(I[105], "EmissiveStrength", 0.22)
  soft(I[105], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[105].Parent = I[104]
  I[106] = meshPart(assets, "sim:cc_spike_2"); I[106].Name = "Edge5R"
  I[106]:SetAttribute("SimPath", "Edge5R")
  soft(I[106], "CFrame", CFrame.new(0.0154, -0.8895, -7.5011, 0.6123, 0.547, -0.5709, -0.3015, 0.829, 0.471, 0.7309, -0.1163, 0.6725))
  soft(I[106], "Size", Vector3.new(1.185, 1.921, 1.531))
  soft(I[106], "Color", Color3.new(1, 1, 1))
  soft(I[106], "Material", Enum.Material.SmoothPlastic)
  soft(I[106], "Transparency", 1)
  pcall(function() I[106].DoubleSided = true end)
  I[106].Anchored = true; I[106].CanCollide = false; I[106].CanQuery = false; I[106].CanTouch = false; I[106].CastShadow = false
  I[106].Parent = folder
  I[107] = Instance.new("SurfaceAppearance"); I[107].Name = "Look"
  I[107]:SetAttribute("SimPath", "Edge5R.Look")
  soft(I[107], "Color", Color3.new(0.86, 0.93, 1))
  I[107].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[107], tex(assets, "sim:cc_ice__em"))
  soft(I[107], "EmissiveStrength", 0.22)
  soft(I[107], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[107].Parent = I[106]
  I[108] = meshPart(assets, "sim:plane"); I[108].Name = "Crack6"
  I[108]:SetAttribute("SimPath", "Crack6")
  soft(I[108], "CFrame", CFrame.new(0.1036, 0.39, -8.75, 0.9683, 0, 0.2499, 0, 1, 0, -0.2499, 0, 0.9683))
  soft(I[108], "Size", Vector3.new(0.4, 0.05, 0.4))
  soft(I[108], "Color", Color3.new(1, 1, 1))
  soft(I[108], "Material", Enum.Material.SmoothPlastic)
  soft(I[108], "Transparency", 1)
  pcall(function() I[108].DoubleSided = true end)
  I[108].Anchored = true; I[108].CanCollide = false; I[108].CanQuery = false; I[108].CanTouch = false; I[108].CastShadow = false
  I[108].Parent = folder
  I[109] = Instance.new("SurfaceAppearance"); I[109].Name = "Look"
  I[109]:SetAttribute("SimPath", "Crack6.Look")
  soft(I[109], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[109], "Color", Color3.new(0.16, 0.68, 1))
  I[109].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[109], tex(assets, "sim:crack_glow__em"))
  soft(I[109], "EmissiveStrength", 3)
  soft(I[109], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[109].Parent = I[108]
  I[110] = meshPart(assets, "sim:cc_spike_2"); I[110].Name = "Edge6L"
  I[110]:SetAttribute("SimPath", "Edge6L")
  soft(I[110], "CFrame", CFrame.new(-0.2143, -0.9913, -8.38, 0.6209, -0.547, 0.5615, 0.3086, 0.829, 0.4663, -0.7206, -0.1163, 0.6835))
  soft(I[110], "Size", Vector3.new(1.226, 2.086, 1.584))
  soft(I[110], "Color", Color3.new(1, 1, 1))
  soft(I[110], "Material", Enum.Material.SmoothPlastic)
  soft(I[110], "Transparency", 1)
  pcall(function() I[110].DoubleSided = true end)
  I[110].Anchored = true; I[110].CanCollide = false; I[110].CanQuery = false; I[110].CanTouch = false; I[110].CastShadow = false
  I[110].Parent = folder
  I[111] = Instance.new("SurfaceAppearance"); I[111].Name = "Look"
  I[111]:SetAttribute("SimPath", "Edge6L.Look")
  soft(I[111], "Color", Color3.new(0.86, 0.93, 1))
  I[111].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[111], tex(assets, "sim:cc_ice__em"))
  soft(I[111], "EmissiveStrength", 0.22)
  soft(I[111], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[111].Parent = I[110]
  I[112] = meshPart(assets, "sim:cc_spike_3"); I[112].Name = "Edge6R"
  I[112]:SetAttribute("SimPath", "Edge6R")
  soft(I[112], "CFrame", CFrame.new(0.5158, -1.0496, -8.5105, -0.7676, 0.547, -0.3341, 0.5521, 0.829, 0.0889, 0.3256, -0.1163, -0.9383))
  soft(I[112], "Size", Vector3.new(0.872, 2.052, 0.399))
  soft(I[112], "Color", Color3.new(1, 1, 1))
  soft(I[112], "Material", Enum.Material.SmoothPlastic)
  soft(I[112], "Transparency", 1)
  pcall(function() I[112].DoubleSided = true end)
  I[112].Anchored = true; I[112].CanCollide = false; I[112].CanQuery = false; I[112].CanTouch = false; I[112].CastShadow = false
  I[112].Parent = folder
  I[113] = Instance.new("SurfaceAppearance"); I[113].Name = "Look"
  I[113]:SetAttribute("SimPath", "Edge6R.Look")
  soft(I[113], "Color", Color3.new(0.86, 0.93, 1))
  I[113].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[113], tex(assets, "sim:cc_ice__em"))
  soft(I[113], "EmissiveStrength", 0.22)
  soft(I[113], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[113].Parent = I[112]
  I[114] = meshPart(assets, "sim:plane"); I[114].Name = "Crack7"
  I[114]:SetAttribute("SimPath", "Crack7")
  soft(I[114], "CFrame", CFrame.new(0.0265, 0.4, -9.625, -0.9724, 0, 0.2333, 0, 1, 0, -0.2333, 0, -0.9724))
  soft(I[114], "Size", Vector3.new(0.4, 0.05, 0.4))
  soft(I[114], "Color", Color3.new(1, 1, 1))
  soft(I[114], "Material", Enum.Material.SmoothPlastic)
  soft(I[114], "Transparency", 1)
  pcall(function() I[114].DoubleSided = true end)
  I[114].Anchored = true; I[114].CanCollide = false; I[114].CanQuery = false; I[114].CanTouch = false; I[114].CastShadow = false
  I[114].Parent = folder
  I[115] = Instance.new("SurfaceAppearance"); I[115].Name = "Look"
  I[115]:SetAttribute("SimPath", "Crack7.Look")
  soft(I[115], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[115], "Color", Color3.new(0.16, 0.68, 1))
  I[115].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[115], tex(assets, "sim:crack_glow__em"))
  soft(I[115], "EmissiveStrength", 3)
  soft(I[115], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[115].Parent = I[114]
  I[116] = meshPart(assets, "sim:cc_spike_3"); I[116].Name = "Edge7L"
  I[116]:SetAttribute("SimPath", "Edge7L")
  soft(I[116], "CFrame", CFrame.new(-0.2646, -1.0609, -9.7367, -0.3354, -0.547, -0.767, -0.0898, 0.829, -0.5519, 0.9378, -0.1163, -0.3271))
  soft(I[116], "Size", Vector3.new(0.901, 2.214, 0.412))
  soft(I[116], "Color", Color3.new(1, 1, 1))
  soft(I[116], "Material", Enum.Material.SmoothPlastic)
  soft(I[116], "Transparency", 1)
  pcall(function() I[116].DoubleSided = true end)
  I[116].Anchored = true; I[116].CanCollide = false; I[116].CanQuery = false; I[116].CanTouch = false; I[116].CastShadow = false
  I[116].Parent = folder
  I[117] = Instance.new("SurfaceAppearance"); I[117].Name = "Look"
  I[117]:SetAttribute("SimPath", "Edge7L.Look")
  soft(I[117], "Color", Color3.new(0.86, 0.93, 1))
  I[117].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[117], tex(assets, "sim:cc_ice__em"))
  soft(I[117], "EmissiveStrength", 0.22)
  soft(I[117], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[117].Parent = I[116]
  I[118] = meshPart(assets, "sim:cc_spike_0"); I[118].Name = "Edge7R"
  I[118]:SetAttribute("SimPath", "Edge7R")
  soft(I[118], "CFrame", CFrame.new(0.3627, -1.0963, -9.4016, -0.7594, 0.547, 0.3523, 0.4329, 0.829, -0.354, -0.4857, -0.1163, -0.8663))
  soft(I[118], "Size", Vector3.new(1.605, 2.257, 1.742))
  soft(I[118], "Color", Color3.new(1, 1, 1))
  soft(I[118], "Material", Enum.Material.SmoothPlastic)
  soft(I[118], "Transparency", 1)
  pcall(function() I[118].DoubleSided = true end)
  I[118].Anchored = true; I[118].CanCollide = false; I[118].CanQuery = false; I[118].CanTouch = false; I[118].CastShadow = false
  I[118].Parent = folder
  I[119] = Instance.new("SurfaceAppearance"); I[119].Name = "Look"
  I[119]:SetAttribute("SimPath", "Edge7R.Look")
  soft(I[119], "Color", Color3.new(0.86, 0.93, 1))
  I[119].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[119], tex(assets, "sim:cc_ice__em"))
  soft(I[119], "EmissiveStrength", 0.22)
  soft(I[119], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[119].Parent = I[118]
  I[120] = meshPart(assets, "sim:plane"); I[120].Name = "Crack8"
  I[120]:SetAttribute("SimPath", "Crack8")
  soft(I[120], "CFrame", CFrame.new(0, 0.41, -10.5, 0.9842, 0, 0.1771, 0, 1, 0, -0.1771, 0, 0.9842))
  soft(I[120], "Size", Vector3.new(0.4, 0.05, 0.4))
  soft(I[120], "Color", Color3.new(1, 1, 1))
  soft(I[120], "Material", Enum.Material.SmoothPlastic)
  soft(I[120], "Transparency", 1)
  pcall(function() I[120].DoubleSided = true end)
  I[120].Anchored = true; I[120].CanCollide = false; I[120].CanQuery = false; I[120].CanTouch = false; I[120].CastShadow = false
  I[120].Parent = folder
  I[121] = Instance.new("SurfaceAppearance"); I[121].Name = "Look"
  I[121]:SetAttribute("SimPath", "Crack8.Look")
  soft(I[121], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[121], "Color", Color3.new(0.16, 0.68, 1))
  I[121].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[121], tex(assets, "sim:crack_glow__em"))
  soft(I[121], "EmissiveStrength", 3)
  soft(I[121], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[121].Parent = I[120]
  I[122] = meshPart(assets, "sim:cc_spike_0"); I[122].Name = "Edge8L"
  I[122]:SetAttribute("SimPath", "Edge8L")
  soft(I[122], "CFrame", CFrame.new(-0.2917, -1.1566, -10.1714, -0.4526, -0.547, -0.7042, -0.176, 0.829, -0.5308, 0.8742, -0.1163, -0.4715))
  soft(I[122], "Size", Vector3.new(1.657, 2.423, 1.798))
  soft(I[122], "Color", Color3.new(1, 1, 1))
  soft(I[122], "Material", Enum.Material.SmoothPlastic)
  soft(I[122], "Transparency", 1)
  pcall(function() I[122].DoubleSided = true end)
  I[122].Anchored = true; I[122].CanCollide = false; I[122].CanQuery = false; I[122].CanTouch = false; I[122].CastShadow = false
  I[122].Parent = folder
  I[123] = Instance.new("SurfaceAppearance"); I[123].Name = "Look"
  I[123]:SetAttribute("SimPath", "Edge8L.Look")
  soft(I[123], "Color", Color3.new(0.86, 0.93, 1))
  I[123].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[123], tex(assets, "sim:cc_ice__em"))
  soft(I[123], "EmissiveStrength", 0.22)
  soft(I[123], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[123].Parent = I[122]
  I[124] = meshPart(assets, "sim:cc_spike_1"); I[124].Name = "Edge8R"
  I[124]:SetAttribute("SimPath", "Edge8R")
  soft(I[124], "CFrame", CFrame.new(0.3386, -1.1979, -10.2241, 0.0471, 0.547, -0.8358, 0.1082, 0.829, 0.5486, 0.993, -0.1163, -0.0202))
  soft(I[124], "Size", Vector3.new(1.248, 2.415, 1.279))
  soft(I[124], "Color", Color3.new(1, 1, 1))
  soft(I[124], "Material", Enum.Material.SmoothPlastic)
  soft(I[124], "Transparency", 1)
  pcall(function() I[124].DoubleSided = true end)
  I[124].Anchored = true; I[124].CanCollide = false; I[124].CanQuery = false; I[124].CanTouch = false; I[124].CastShadow = false
  I[124].Parent = folder
  I[125] = Instance.new("SurfaceAppearance"); I[125].Name = "Look"
  I[125]:SetAttribute("SimPath", "Edge8R.Look")
  soft(I[125], "Color", Color3.new(0.86, 0.93, 1))
  I[125].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[125], tex(assets, "sim:cc_ice__em"))
  soft(I[125], "EmissiveStrength", 0.22)
  soft(I[125], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[125].Parent = I[124]
  I[126] = Instance.new("Part"); I[126].Name = "Bolt"
  I[126]:SetAttribute("SimPath", "Bolt")
  soft(I[126], "CFrame", CFrame.new(0, 0.6, -1.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[126], "Size", Vector3.new(1.2, 0.4, 1.2))
  soft(I[126], "Transparency", 1)
  I[126].Anchored = true; I[126].CanCollide = false; I[126].CanQuery = false; I[126].CanTouch = false; I[126].CastShadow = false
  I[126].Parent = folder
  I[127] = Instance.new("ParticleEmitter"); I[127].Name = "Snow"
  I[127]:SetAttribute("SimPath", "Bolt.Snow")
  soft(I[127], "Acceleration", Vector3.new(0, 3.136, 0))
  soft(I[127], "Brightness", 4.5)
  soft(I[127], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[127], "Drag", 1.476)
  soft(I[127], "Enabled", true)
  soft(I[127], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[127], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[127], "FlipbookBlendFrames", false)
  soft(I[127], "Lifetime", NumberRange.new(0.525, 0.9))
  soft(I[127], "LightInfluence", 0)
  soft(I[127], "Rate", 0)
  soft(I[127], "Rotation", NumberRange.new(0, 360))
  soft(I[127], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[127], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(0.35, 1, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[127], "Speed", NumberRange.new(2.9512, 7.3779))
  I[127].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[127], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[127].Rate = 0
  I[127].Parent = I[126]
  I[128] = Instance.new("ParticleEmitter"); I[128].Name = "Spit"
  I[128]:SetAttribute("SimPath", "Bolt.Spit")
  soft(I[128], "Acceleration", Vector3.new(0, -15.681, 0))
  soft(I[128], "Brightness", 5)
  soft(I[128], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[128], "Enabled", true)
  soft(I[128], "Lifetime", NumberRange.new(0.3, 0.6))
  soft(I[128], "LightEmission", 0.8)
  soft(I[128], "LightInfluence", 0)
  soft(I[128], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[128], "Rate", 0)
  soft(I[128], "Rotation", NumberRange.new(90, 90))
  soft(I[128], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[128], "Speed", NumberRange.new(10.329, 23.6092))
  soft(I[128], "SpreadAngle", Vector2.new(50, 50))
  soft(I[128], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(1, 1.4, 0)}))
  I[128].Texture = tex(assets, "sim:spark_needle")
  I[128].Rate = 0
  I[128].Parent = I[126]
  I[129] = meshPart(assets, "sim:cc_block"); I[129].Name = "Block"
  I[129]:SetAttribute("SimPath", "Block")
  soft(I[129], "CFrame", CFrame.new(0, -3.4284, -11.5, 0.9135, 0, 0.4067, 0, 1, 0, -0.4067, 0, 0.9135))
  soft(I[129], "Size", Vector3.new(5.7224, 7.9535, 5.1813))
  soft(I[129], "Color", Color3.new(1, 1, 1))
  soft(I[129], "Material", Enum.Material.SmoothPlastic)
  soft(I[129], "Transparency", 1)
  pcall(function() I[129].DoubleSided = true end)
  I[129].Anchored = true; I[129].CanCollide = false; I[129].CanQuery = false; I[129].CanTouch = false; I[129].CastShadow = false
  I[129].Parent = folder
  I[130] = Instance.new("SurfaceAppearance"); I[130].Name = "Look"
  I[130]:SetAttribute("SimPath", "Block.Look")
  soft(I[130], "Color", Color3.new(0.86, 0.93, 1))
  I[130].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[130], tex(assets, "sim:cc_ice__em"))
  soft(I[130], "EmissiveStrength", 0.3)
  soft(I[130], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[130].Parent = I[129]
  I[131] = Instance.new("Part"); I[131].Name = "Shut"
  I[131]:SetAttribute("SimPath", "Shut")
  soft(I[131], "CFrame", CFrame.new(0, 3, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[131], "Size", Vector3.new(1.76, 1.76, 1.76))
  soft(I[131], "Transparency", 1)
  soft(I[131], "Shape", Enum.PartType.Ball)
  I[131].Anchored = true; I[131].CanCollide = false; I[131].CanQuery = false; I[131].CanTouch = false; I[131].CastShadow = false
  I[131].Parent = folder
  I[132] = Instance.new("Attachment"); I[132].Name = "A"
  I[132]:SetAttribute("SimPath", "Shut.A")
  soft(I[132], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[132].Parent = I[131]
  I[133] = Instance.new("ParticleEmitter"); I[133].Name = "Flash"
  I[133]:SetAttribute("SimPath", "Shut.A.Flash")
  soft(I[133], "Brightness", 4)
  soft(I[133], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[133], "Enabled", true)
  soft(I[133], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[133], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[133], "FlipbookStartRandom", true)
  soft(I[133], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[133], "LightEmission", 1)
  soft(I[133], "LightInfluence", 0)
  soft(I[133], "Rate", 0)
  soft(I[133], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.75, 0), NumberSequenceKeypoint.new(1, 4.95, 0)}))
  soft(I[133], "Speed", NumberRange.new(0, 0))
  I[133].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[133], "ZOffset", 6)
  I[133].Rate = 0
  I[133].Parent = I[132]
  I[134] = Instance.new("ParticleEmitter"); I[134].Name = "Star"
  I[134]:SetAttribute("SimPath", "Shut.A.Star")
  soft(I[134], "Brightness", 7)
  soft(I[134], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[134], "Enabled", true)
  soft(I[134], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[134], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[134], "FlipbookBlendFrames", false)
  soft(I[134], "Lifetime", NumberRange.new(0.51, 0.51))
  soft(I[134], "LightInfluence", 0)
  soft(I[134], "Rate", 0)
  soft(I[134], "Rotation", NumberRange.new(0, 360))
  soft(I[134], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.3, 0), NumberSequenceKeypoint.new(1, 8.25, 0)}))
  soft(I[134], "Speed", NumberRange.new(0, 0))
  I[134].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[134], "ZOffset", 3)
  I[134].Rate = 0
  I[134].Parent = I[132]
  I[135] = Instance.new("ParticleEmitter"); I[135].Name = "Dark"
  I[135]:SetAttribute("SimPath", "Shut.A.Dark")
  soft(I[135], "Brightness", 3)
  soft(I[135], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[135], "Enabled", true)
  soft(I[135], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[135], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[135], "FlipbookBlendFrames", false)
  soft(I[135], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[135], "LightInfluence", 0)
  soft(I[135], "Rate", 0)
  soft(I[135], "Rotation", NumberRange.new(0, 360))
  soft(I[135], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.4, 0), NumberSequenceKeypoint.new(1, 9.625, 0)}))
  soft(I[135], "Speed", NumberRange.new(0, 0))
  I[135].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[135], "ZOffset", 0.5)
  I[135].Rate = 0
  I[135].Parent = I[132]
  I[136] = Instance.new("ParticleEmitter"); I[136].Name = "Needles"
  I[136]:SetAttribute("SimPath", "Shut.Needles")
  soft(I[136], "Brightness", 4.5)
  soft(I[136], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[136], "Drag", 3.689)
  soft(I[136], "Enabled", true)
  soft(I[136], "Lifetime", NumberRange.new(0.3, 0.675))
  soft(I[136], "LightEmission", 0.5)
  soft(I[136], "LightInfluence", 0)
  soft(I[136], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[136], "Rate", 0)
  soft(I[136], "Rotation", NumberRange.new(90, 90))
  soft(I[136], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[136], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.375, 0.495), NumberSequenceKeypoint.new(0.6, 0.935, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[136], "Speed", NumberRange.new(34.0858, 68.1716))
  soft(I[136], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[136].Texture = tex(assets, "sim:spark_needle")
  soft(I[136], "ZOffset", 2)
  I[136].Rate = 0
  I[136].Parent = I[131]
  I[137] = Instance.new("ParticleEmitter"); I[137].Name = "Slivers"
  I[137]:SetAttribute("SimPath", "Shut.Slivers")
  soft(I[137], "Acceleration", Vector3.new(0, -19.863, 0))
  soft(I[137], "Brightness", 6)
  soft(I[137], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[137], "Drag", 1.771)
  soft(I[137], "Enabled", true)
  soft(I[137], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[137], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[137], "FlipbookStartRandom", true)
  soft(I[137], "Lifetime", NumberRange.new(0.675, 1.35))
  soft(I[137], "LightInfluence", 0)
  soft(I[137], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[137], "Rate", 0)
  soft(I[137], "Rotation", NumberRange.new(90, 90))
  soft(I[137], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[137], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.275, 0), NumberSequenceKeypoint.new(0.12, 0.935, 0.385), NumberSequenceKeypoint.new(0.7, 0.77, 0.275), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[137], "Speed", NumberRange.new(16.2313, 42.2015))
  I[137].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[137], "ZOffset", 2.5)
  I[137].Rate = 0
  I[137].Parent = I[131]
  I[138] = Instance.new("ParticleEmitter"); I[138].Name = "Mist"
  I[138]:SetAttribute("SimPath", "Shut.Mist")
  soft(I[138], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[138], "Brightness", 4)
  soft(I[138], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[138], "Drag", 2.213)
  soft(I[138], "Enabled", true)
  soft(I[138], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[138], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[138], "FlipbookBlendFrames", false)
  soft(I[138], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[138], "LightInfluence", 0.1)
  soft(I[138], "Rate", 0)
  soft(I[138], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[138], "Rotation", NumberRange.new(0, 360))
  soft(I[138], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[138], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.99, 0), NumberSequenceKeypoint.new(1, 3.3, 0.77)}))
  soft(I[138], "Speed", NumberRange.new(4.8694, 12.9851))
  I[138].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[138], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[138], "ZOffset", -1)
  I[138].Rate = 0
  I[138].Parent = I[131]
  I[139] = Instance.new("Part"); I[139].Name = "ShutSky"
  I[139]:SetAttribute("SimPath", "ShutSky")
  soft(I[139], "CFrame", CFrame.new(0, 3, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[139], "Size", Vector3.new(1, 1, 1))
  soft(I[139], "Transparency", 1)
  I[139].Anchored = true; I[139].CanCollide = false; I[139].CanQuery = false; I[139].CanTouch = false; I[139].CastShadow = false
  I[139].Parent = folder
  I[140] = Instance.new("Attachment"); I[140].Name = "A"
  I[140]:SetAttribute("SimPath", "ShutSky.A")
  soft(I[140], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[140].Parent = I[139]
  I[141] = Instance.new("ParticleEmitter"); I[141].Name = "Up"
  I[141]:SetAttribute("SimPath", "ShutSky.A.Up")
  soft(I[141], "Acceleration", Vector3.new(0, -31.362, 0))
  soft(I[141], "Brightness", 6)
  soft(I[141], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[141], "Drag", 1.18)
  soft(I[141], "Enabled", true)
  soft(I[141], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[141], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[141], "FlipbookStartRandom", true)
  soft(I[141], "Lifetime", NumberRange.new(0.9, 1.725))
  soft(I[141], "LightInfluence", 0)
  soft(I[141], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[141], "Rate", 0)
  soft(I[141], "Rotation", NumberRange.new(90, 90))
  soft(I[141], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.22, 0), NumberSequenceKeypoint.new(0.15, 0.825, 0.33), NumberSequenceKeypoint.new(0.7, 0.605, 0.22), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[141], "Speed", NumberRange.new(27.5933, 56.8097))
  soft(I[141], "SpreadAngle", Vector2.new(42, 42))
  I[141].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[141], "ZOffset", 1)
  I[141].Rate = 0
  I[141].Parent = I[140]
  I[142] = Instance.new("ParticleEmitter"); I[142].Name = "Glitter"
  I[142]:SetAttribute("SimPath", "ShutSky.A.Glitter")
  soft(I[142], "Acceleration", Vector3.new(0, -13.59, 0))
  soft(I[142], "Brightness", 4)
  soft(I[142], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[142], "Drag", 1.18)
  soft(I[142], "Enabled", true)
  soft(I[142], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[142], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[142], "FlipbookStartRandom", true)
  soft(I[142], "Lifetime", NumberRange.new(1.05, 2.25))
  soft(I[142], "LightEmission", 1)
  soft(I[142], "LightInfluence", 0)
  soft(I[142], "Rate", 0)
  soft(I[142], "RotSpeed", NumberRange.new(-133.3333, 133.3333))
  soft(I[142], "Rotation", NumberRange.new(0, 360))
  soft(I[142], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.385, 0.1375), NumberSequenceKeypoint.new(0.7, 0.22, 0.0825), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[142], "Speed", NumberRange.new(11.3619, 32.4627))
  soft(I[142], "SpreadAngle", Vector2.new(70, 70))
  I[142].Texture = tex(assets, "sim:impact_star4_2x2")
  I[142].Rate = 0
  I[142].Parent = I[140]
  I[143] = Instance.new("Part"); I[143].Name = "Wave"
  I[143]:SetAttribute("SimPath", "Wave")
  soft(I[143], "CFrame", CFrame.new(0, 0.45, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[143], "Size", Vector3.new(3.24, 0.1, 3.24))
  soft(I[143], "Transparency", 1)
  I[143].Anchored = true; I[143].CanCollide = false; I[143].CanQuery = false; I[143].CanTouch = false; I[143].CastShadow = false
  I[143].Parent = folder
  I[144] = Instance.new("Attachment"); I[144].Name = "A"
  I[144]:SetAttribute("SimPath", "Wave.A")
  soft(I[144], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[144].Parent = I[143]
  I[145] = Instance.new("ParticleEmitter"); I[145].Name = "Ring0"
  I[145]:SetAttribute("SimPath", "Wave.A.Ring0")
  soft(I[145], "Brightness", 5)
  soft(I[145], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[145], "Enabled", true)
  soft(I[145], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[145], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[145], "FlipbookBlendFrames", false)
  soft(I[145], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[145], "LightEmission", 0.2)
  soft(I[145], "LightInfluence", 0)
  soft(I[145], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[145], "Rate", 0)
  soft(I[145], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.7, 0), NumberSequenceKeypoint.new(1, 13.5, 0)}))
  soft(I[145], "Speed", NumberRange.new(0.0074, 0.0074))
  I[145].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[145], "ZOffset", 0.3)
  I[145].Rate = 0
  I[145].Parent = I[144]
  I[146] = Instance.new("ParticleEmitter"); I[146].Name = "Ring1"
  I[146]:SetAttribute("SimPath", "Wave.A.Ring1")
  soft(I[146], "Brightness", 5)
  soft(I[146], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[146], "Enabled", true)
  soft(I[146], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[146], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[146], "FlipbookBlendFrames", false)
  soft(I[146], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[146], "LightEmission", 0.2)
  soft(I[146], "LightInfluence", 0)
  soft(I[146], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[146], "Rate", 0)
  soft(I[146], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.7, 0), NumberSequenceKeypoint.new(1, 10.53, 0)}))
  soft(I[146], "Speed", NumberRange.new(0.0074, 0.0074))
  I[146].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[146], "ZOffset", 0.25)
  I[146].Rate = 0
  I[146].Parent = I[144]
  I[147] = Instance.new("ParticleEmitter"); I[147].Name = "Race"
  I[147]:SetAttribute("SimPath", "Wave.Race")
  soft(I[147], "Brightness", 4)
  soft(I[147], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[147], "Drag", 3.689)
  soft(I[147], "Enabled", true)
  soft(I[147], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[147], "LightEmission", 0.6)
  soft(I[147], "LightInfluence", 0)
  soft(I[147], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[147], "Rate", 0)
  soft(I[147], "Rotation", NumberRange.new(90, 90))
  soft(I[147], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[147], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[147], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.728, 0.648), NumberSequenceKeypoint.new(0.5, 1.296, 0.432), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[147], "Speed", NumberRange.new(23.9043, 52.5895))
  soft(I[147], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[147].Texture = tex(assets, "sim:spark_needle")
  I[147].Rate = 0
  I[147].Parent = I[143]
  I[148] = Instance.new("Part"); I[148].Name = "WaveSnow"
  I[148]:SetAttribute("SimPath", "WaveSnow")
  soft(I[148], "CFrame", CFrame.new(0, 2.484, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[148], "Size", Vector3.new(5.4, 0.5, 5.4))
  soft(I[148], "Transparency", 1)
  I[148].Anchored = true; I[148].CanCollide = false; I[148].CanQuery = false; I[148].CanTouch = false; I[148].CastShadow = false
  I[148].Parent = folder
  I[149] = Instance.new("ParticleEmitter"); I[149].Name = "Puffs"
  I[149]:SetAttribute("SimPath", "WaveSnow.Puffs")
  soft(I[149], "Acceleration", Vector3.new(0, 1.568, 0))
  soft(I[149], "Brightness", 4.5)
  soft(I[149], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[149], "Drag", 2.213)
  soft(I[149], "Enabled", true)
  soft(I[149], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[149], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[149], "FlipbookBlendFrames", false)
  soft(I[149], "Lifetime", NumberRange.new(0.825, 1.5))
  soft(I[149], "LightInfluence", 0)
  soft(I[149], "Rate", 0)
  soft(I[149], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[149], "Rotation", NumberRange.new(0, 360))
  soft(I[149], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[149], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[149], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.54, 0.216), NumberSequenceKeypoint.new(0.3, 1.836, 0.54), NumberSequenceKeypoint.new(0.6, 1.512, 0.432), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[149], "Speed", NumberRange.new(14.3426, 25.498))
  I[149].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[149], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[149].Rate = 0
  I[149].Parent = I[148]
  I[150] = meshPart(assets, "sim:dome"); I[150].Name = "WaveDome"
  I[150]:SetAttribute("SimPath", "WaveDome")
  soft(I[150], "CFrame", CFrame.new(0, 0.1, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[150], "Size", Vector3.new(2, 1, 2))
  soft(I[150], "Color", Color3.new(1, 1, 1))
  soft(I[150], "Material", Enum.Material.SmoothPlastic)
  soft(I[150], "Transparency", 1)
  pcall(function() I[150].DoubleSided = true end)
  I[150].Anchored = true; I[150].CanCollide = false; I[150].CanQuery = false; I[150].CanTouch = false; I[150].CastShadow = false
  I[150].Parent = folder
  I[151] = Instance.new("SurfaceAppearance"); I[151].Name = "Look"
  I[151]:SetAttribute("SimPath", "WaveDome.Look")
  soft(I[151], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[151], "Color", Color3.new(0.16, 0.68, 1))
  I[151].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[151], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[151], "EmissiveStrength", 2.2)
  soft(I[151], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[151].Parent = I[150]
  I[152] = meshPart(assets, "sim:plane"); I[152].Name = "Sign0"
  I[152]:SetAttribute("SimPath", "Sign0")
  soft(I[152], "CFrame", CFrame.new(0, 0.3, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[152], "Size", Vector3.new(1.36, 0.05, 1.36))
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
  soft(I[154], "CFrame", CFrame.new(0, 0.33, -11.5, 0.866, 0, 0.5, 0, 1, 0, -0.5, 0, 0.866))
  soft(I[154], "Size", Vector3.new(0.816, 0.05, 0.816))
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
  soft(I[156], "CFrame", CFrame.new(0, 0.36, -11.5, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5))
  soft(I[156], "Size", Vector3.new(1.632, 0.05, 1.632))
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
  I[158] = meshPart(assets, "sim:cc_spike_0"); I[158].Name = "Jaw0"
  I[158]:SetAttribute("SimPath", "Jaw0")
  soft(I[158], "CFrame", CFrame.new(-0.0347, -2.5036, -13.1886, 0.4366, 0.0044, -0.8996, 0.4481, 0.866, 0.2218, 0.7801, -0.5, 0.3761))
  soft(I[158], "Size", Vector3.new(2.077, 5.02, 2.254))
  soft(I[158], "Color", Color3.new(1, 1, 1))
  soft(I[158], "Material", Enum.Material.SmoothPlastic)
  soft(I[158], "Transparency", 1)
  pcall(function() I[158].DoubleSided = true end)
  I[158].Anchored = true; I[158].CanCollide = false; I[158].CanQuery = false; I[158].CanTouch = false; I[158].CastShadow = false
  I[158].Parent = folder
  I[159] = Instance.new("SurfaceAppearance"); I[159].Name = "Look"
  I[159]:SetAttribute("SimPath", "Jaw0.Look")
  soft(I[159], "Color", Color3.new(0.86, 0.93, 1))
  I[159].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[159], tex(assets, "sim:cc_ice__em"))
  soft(I[159], "EmissiveStrength", 0.22)
  soft(I[159], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[159].Parent = I[158]
  I[160] = meshPart(assets, "sim:cc_spike_0"); I[160].Name = "Jaw0Glow"
  I[160]:SetAttribute("SimPath", "Jaw0Glow")
  soft(I[160], "CFrame", CFrame.new(-0.0347, -2.5036, -13.1886, 0.4366, 0.0044, -0.8996, 0.4481, 0.866, 0.2218, 0.7801, -0.5, 0.3761))
  soft(I[160], "Size", Vector3.new(2.1809, 5.271, 2.3667))
  soft(I[160], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[160], "Material", Enum.Material.Neon)
  soft(I[160], "Transparency", 1)
  pcall(function() I[160].DoubleSided = true end)
  I[160].Anchored = true; I[160].CanCollide = false; I[160].CanQuery = false; I[160].CanTouch = false; I[160].CastShadow = false
  I[160].Parent = folder
  I[161] = meshPart(assets, "sim:cc_spike_1"); I[161].Name = "Jaw1"
  I[161]:SetAttribute("SimPath", "Jaw1")
  soft(I[161], "CFrame", CFrame.new(-2.048, -0.968, -13.6666, -0.7671, -0.4767, 0.4293, -0.6211, 0.7193, -0.3112, -0.1605, -0.5053, -0.8479))
  soft(I[161], "Size", Vector3.new(0.775, 2.48, 0.795))
  soft(I[161], "Color", Color3.new(1, 1, 1))
  soft(I[161], "Material", Enum.Material.SmoothPlastic)
  soft(I[161], "Transparency", 1)
  pcall(function() I[161].DoubleSided = true end)
  I[161].Anchored = true; I[161].CanCollide = false; I[161].CanQuery = false; I[161].CanTouch = false; I[161].CastShadow = false
  I[161].Parent = folder
  I[162] = Instance.new("SurfaceAppearance"); I[162].Name = "Look"
  I[162]:SetAttribute("SimPath", "Jaw1.Look")
  soft(I[162], "Color", Color3.new(0.86, 0.93, 1))
  I[162].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[162], tex(assets, "sim:cc_ice__em"))
  soft(I[162], "EmissiveStrength", 0.22)
  soft(I[162], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[162].Parent = I[161]
  I[163] = meshPart(assets, "sim:cc_spike_2"); I[163].Name = "Jaw2"
  I[163]:SetAttribute("SimPath", "Jaw2")
  soft(I[163], "CFrame", CFrame.new(-1.6593, -2.2853, -12.0429, 0.3777, -0.4705, 0.7975, 0.0244, 0.866, 0.4994, -0.9256, -0.1692, 0.3386))
  soft(I[163], "Size", Vector3.new(1.518, 4.633, 1.96))
  soft(I[163], "Color", Color3.new(1, 1, 1))
  soft(I[163], "Material", Enum.Material.SmoothPlastic)
  soft(I[163], "Transparency", 1)
  pcall(function() I[163].DoubleSided = true end)
  I[163].Anchored = true; I[163].CanCollide = false; I[163].CanQuery = false; I[163].CanTouch = false; I[163].CastShadow = false
  I[163].Parent = folder
  I[164] = Instance.new("SurfaceAppearance"); I[164].Name = "Look"
  I[164]:SetAttribute("SimPath", "Jaw2.Look")
  soft(I[164], "Color", Color3.new(0.86, 0.93, 1))
  I[164].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[164], tex(assets, "sim:cc_ice__em"))
  soft(I[164], "EmissiveStrength", 0.22)
  soft(I[164], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[164].Parent = I[163]
  I[165] = meshPart(assets, "sim:cc_spike_2"); I[165].Name = "Jaw2Glow"
  I[165]:SetAttribute("SimPath", "Jaw2Glow")
  soft(I[165], "CFrame", CFrame.new(-1.6593, -2.2853, -12.0429, 0.3777, -0.4705, 0.7975, 0.0244, 0.866, 0.4994, -0.9256, -0.1692, 0.3386))
  soft(I[165], "Size", Vector3.new(1.5939, 4.8647, 2.058))
  soft(I[165], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[165], "Material", Enum.Material.Neon)
  soft(I[165], "Transparency", 1)
  pcall(function() I[165].DoubleSided = true end)
  I[165].Anchored = true; I[165].CanCollide = false; I[165].CanQuery = false; I[165].CanTouch = false; I[165].CastShadow = false
  I[165].Parent = folder
  I[166] = meshPart(assets, "sim:cc_spike_0"); I[166].Name = "Jaw3"
  I[166]:SetAttribute("SimPath", "Jaw3")
  soft(I[166], "CFrame", CFrame.new(-2.5295, -1.2543, -10.2558, -0.0045, -0.6271, 0.7789, 0.3803, 0.7193, 0.5813, -0.9249, 0.2989, 0.2352))
  soft(I[166], "Size", Vector3.new(1.26, 3.045, 1.368))
  soft(I[166], "Color", Color3.new(1, 1, 1))
  soft(I[166], "Material", Enum.Material.SmoothPlastic)
  soft(I[166], "Transparency", 1)
  pcall(function() I[166].DoubleSided = true end)
  I[166].Anchored = true; I[166].CanCollide = false; I[166].CanQuery = false; I[166].CanTouch = false; I[166].CastShadow = false
  I[166].Parent = folder
  I[167] = Instance.new("SurfaceAppearance"); I[167].Name = "Look"
  I[167]:SetAttribute("SimPath", "Jaw3.Look")
  soft(I[167], "Color", Color3.new(0.86, 0.93, 1))
  I[167].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[167], tex(assets, "sim:cc_ice__em"))
  soft(I[167], "EmissiveStrength", 0.22)
  soft(I[167], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[167].Parent = I[166]
  I[168] = meshPart(assets, "sim:cc_spike_1"); I[168].Name = "Jaw4"
  I[168]:SetAttribute("SimPath", "Jaw4")
  soft(I[168], "CFrame", CFrame.new(-0.6268, -2.4558, -9.925, 0.9505, -0.1394, 0.2778, 0.253, 0.866, -0.4312, -0.1804, 0.4802, 0.8584))
  soft(I[168], "Size", Vector3.new(1.542, 4.931, 1.58))
  soft(I[168], "Color", Color3.new(1, 1, 1))
  soft(I[168], "Material", Enum.Material.SmoothPlastic)
  soft(I[168], "Transparency", 1)
  pcall(function() I[168].DoubleSided = true end)
  I[168].Anchored = true; I[168].CanCollide = false; I[168].CanQuery = false; I[168].CanTouch = false; I[168].CastShadow = false
  I[168].Parent = folder
  I[169] = Instance.new("SurfaceAppearance"); I[169].Name = "Look"
  I[169]:SetAttribute("SimPath", "Jaw4.Look")
  soft(I[169], "Color", Color3.new(0.86, 0.93, 1))
  I[169].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[169], tex(assets, "sim:cc_ice__em"))
  soft(I[169], "EmissiveStrength", 0.22)
  soft(I[169], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[169].Parent = I[168]
  I[170] = meshPart(assets, "sim:cc_spike_1"); I[170].Name = "Jaw4Glow"
  I[170]:SetAttribute("SimPath", "Jaw4Glow")
  soft(I[170], "CFrame", CFrame.new(-0.6268, -2.4558, -9.925, 0.9505, -0.1394, 0.2778, 0.253, 0.866, -0.4312, -0.1804, 0.4802, 0.8584))
  soft(I[170], "Size", Vector3.new(1.6191, 5.1776, 1.659))
  soft(I[170], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[170], "Material", Enum.Material.Neon)
  soft(I[170], "Transparency", 1)
  pcall(function() I[170].DoubleSided = true end)
  I[170].Anchored = true; I[170].CanCollide = false; I[170].CanQuery = false; I[170].CanTouch = false; I[170].CastShadow = false
  I[170].Parent = folder
  I[171] = meshPart(assets, "sim:cc_spike_2"); I[171].Name = "Jaw5"
  I[171]:SetAttribute("SimPath", "Jaw5")
  soft(I[171], "CFrame", CFrame.new(1.0621, -1.2235, -8.8086, -0.1961, 0.2508, 0.948, 0.6931, 0.7194, -0.047, -0.6937, 0.6478, -0.3148))
  soft(I[171], "Size", Vector3.new(0.954, 2.912, 1.232))
  soft(I[171], "Color", Color3.new(1, 1, 1))
  soft(I[171], "Material", Enum.Material.SmoothPlastic)
  soft(I[171], "Transparency", 1)
  pcall(function() I[171].DoubleSided = true end)
  I[171].Anchored = true; I[171].CanCollide = false; I[171].CanQuery = false; I[171].CanTouch = false; I[171].CastShadow = false
  I[171].Parent = folder
  I[172] = Instance.new("SurfaceAppearance"); I[172].Name = "Look"
  I[172]:SetAttribute("SimPath", "Jaw5.Look")
  soft(I[172], "Color", Color3.new(0.86, 0.93, 1))
  I[172].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[172], tex(assets, "sim:cc_ice__em"))
  soft(I[172], "EmissiveStrength", 0.22)
  soft(I[172], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[172].Parent = I[171]
  I[173] = meshPart(assets, "sim:cc_spike_0"); I[173].Name = "Jaw6"
  I[173]:SetAttribute("SimPath", "Jaw6")
  soft(I[173], "CFrame", CFrame.new(1.4378, -2.3727, -10.4344, -0.5142, 0.3988, 0.7593, 0.4835, 0.866, -0.1275, -0.7084, 0.3016, -0.6382))
  soft(I[173], "Size", Vector3.new(1.959, 4.733, 2.126))
  soft(I[173], "Color", Color3.new(1, 1, 1))
  soft(I[173], "Material", Enum.Material.SmoothPlastic)
  soft(I[173], "Transparency", 1)
  pcall(function() I[173].DoubleSided = true end)
  I[173].Anchored = true; I[173].CanCollide = false; I[173].CanQuery = false; I[173].CanTouch = false; I[173].CastShadow = false
  I[173].Parent = folder
  I[174] = Instance.new("SurfaceAppearance"); I[174].Name = "Look"
  I[174]:SetAttribute("SimPath", "Jaw6.Look")
  soft(I[174], "Color", Color3.new(0.86, 0.93, 1))
  I[174].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[174], tex(assets, "sim:cc_ice__em"))
  soft(I[174], "EmissiveStrength", 0.22)
  soft(I[174], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[174].Parent = I[173]
  I[175] = meshPart(assets, "sim:cc_spike_0"); I[175].Name = "Jaw6Glow"
  I[175]:SetAttribute("SimPath", "Jaw6Glow")
  soft(I[175], "CFrame", CFrame.new(1.4378, -2.3727, -10.4344, -0.5142, 0.3988, 0.7593, 0.4835, 0.866, -0.1275, -0.7084, 0.3016, -0.6382))
  soft(I[175], "Size", Vector3.new(2.057, 4.9697, 2.2323))
  soft(I[175], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[175], "Material", Enum.Material.Neon)
  soft(I[175], "Transparency", 1)
  pcall(function() I[175].DoubleSided = true end)
  I[175].Anchored = true; I[175].CanCollide = false; I[175].CanQuery = false; I[175].CanTouch = false; I[175].CastShadow = false
  I[175].Parent = folder
  I[176] = meshPart(assets, "sim:cc_spike_1"); I[176].Name = "Jaw7"
  I[176]:SetAttribute("SimPath", "Jaw7")
  soft(I[176], "CFrame", CFrame.new(2.7424, -1.2451, -11.5727, 0.0416, 0.6935, 0.7192, -0.0945, 0.7193, -0.6882, -0.9947, -0.0393, 0.0954))
  soft(I[176], "Size", Vector3.new(0.974, 3.116, 0.999))
  soft(I[176], "Color", Color3.new(1, 1, 1))
  soft(I[176], "Material", Enum.Material.SmoothPlastic)
  soft(I[176], "Transparency", 1)
  pcall(function() I[176].DoubleSided = true end)
  I[176].Anchored = true; I[176].CanCollide = false; I[176].CanQuery = false; I[176].CanTouch = false; I[176].CastShadow = false
  I[176].Parent = folder
  I[177] = Instance.new("SurfaceAppearance"); I[177].Name = "Look"
  I[177]:SetAttribute("SimPath", "Jaw7.Look")
  soft(I[177], "Color", Color3.new(0.86, 0.93, 1))
  I[177].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[177], tex(assets, "sim:cc_ice__em"))
  soft(I[177], "EmissiveStrength", 0.22)
  soft(I[177], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[177].Parent = I[176]
  I[178] = meshPart(assets, "sim:cc_spike_2"); I[178].Name = "Jaw8"
  I[178]:SetAttribute("SimPath", "Jaw8")
  soft(I[178], "CFrame", CFrame.new(1.2318, -2.6213, -12.6104, -0.7766, 0.3763, -0.5053, 0.4886, 0.866, -0.106, 0.3977, -0.3292, -0.8564))
  soft(I[178], "Size", Vector3.new(1.709, 5.216, 2.207))
  soft(I[178], "Color", Color3.new(1, 1, 1))
  soft(I[178], "Material", Enum.Material.SmoothPlastic)
  soft(I[178], "Transparency", 1)
  pcall(function() I[178].DoubleSided = true end)
  I[178].Anchored = true; I[178].CanCollide = false; I[178].CanQuery = false; I[178].CanTouch = false; I[178].CastShadow = false
  I[178].Parent = folder
  I[179] = Instance.new("SurfaceAppearance"); I[179].Name = "Look"
  I[179]:SetAttribute("SimPath", "Jaw8.Look")
  soft(I[179], "Color", Color3.new(0.86, 0.93, 1))
  I[179].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[179], tex(assets, "sim:cc_ice__em"))
  soft(I[179], "EmissiveStrength", 0.22)
  soft(I[179], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[179].Parent = I[178]
  I[180] = meshPart(assets, "sim:cc_spike_2"); I[180].Name = "Jaw8Glow"
  I[180]:SetAttribute("SimPath", "Jaw8Glow")
  soft(I[180], "CFrame", CFrame.new(1.2318, -2.6213, -12.6104, -0.7766, 0.3763, -0.5053, 0.4886, 0.866, -0.106, 0.3977, -0.3292, -0.8564))
  soft(I[180], "Size", Vector3.new(1.7945, 5.4768, 2.3173))
  soft(I[180], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[180], "Material", Enum.Material.Neon)
  soft(I[180], "Transparency", 1)
  pcall(function() I[180].DoubleSided = true end)
  I[180].Anchored = true; I[180].CanCollide = false; I[180].CanQuery = false; I[180].CanTouch = false; I[180].CastShadow = false
  I[180].Parent = folder
  I[181] = Instance.new("Part"); I[181].Name = "Twist0"
  I[181]:SetAttribute("SimPath", "Twist0")
  soft(I[181], "CFrame", CFrame.new(3.571, 0.4, -10.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[181], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[181], "Transparency", 1)
  I[181].Anchored = true; I[181].CanCollide = false; I[181].CanQuery = false; I[181].CanTouch = false; I[181].CastShadow = false
  I[181].Parent = folder
  I[182] = Instance.new("Attachment"); I[182].Name = "T0"
  I[182]:SetAttribute("SimPath", "Twist0.T0")
  soft(I[182], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[182].Parent = I[181]
  I[183] = Instance.new("Attachment"); I[183].Name = "T1"
  I[183]:SetAttribute("SimPath", "Twist0.T1")
  soft(I[183], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[183].Parent = I[181]
  I[184] = Instance.new("Trail"); I[184].Name = "Trail"
  I[184]:SetAttribute("SimPath", "Twist0.Trail")
  soft(I[184], "Brightness", 4)
  soft(I[184], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[184], "Enabled", true)
  soft(I[184], "FaceCamera", true)
  soft(I[184], "Lifetime", 0.465)
  soft(I[184], "LightEmission", 0.3)
  soft(I[184], "LightInfluence", 0)
  soft(I[184], "MinLength", 0.05)
  I[184].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[184], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[184], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[184].Parent = I[181]
  I[185] = Instance.new("Part"); I[185].Name = "Twist1"
  I[185]:SetAttribute("SimPath", "Twist1")
  soft(I[185], "CFrame", CFrame.new(-1.3, 0.4, -7.929, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[185], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[185], "Transparency", 1)
  I[185].Anchored = true; I[185].CanCollide = false; I[185].CanQuery = false; I[185].CanTouch = false; I[185].CastShadow = false
  I[185].Parent = folder
  I[186] = Instance.new("Attachment"); I[186].Name = "T0"
  I[186]:SetAttribute("SimPath", "Twist1.T0")
  soft(I[186], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[186].Parent = I[185]
  I[187] = Instance.new("Attachment"); I[187].Name = "T1"
  I[187]:SetAttribute("SimPath", "Twist1.T1")
  soft(I[187], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[187].Parent = I[185]
  I[188] = Instance.new("Trail"); I[188].Name = "Trail"
  I[188]:SetAttribute("SimPath", "Twist1.Trail")
  soft(I[188], "Brightness", 4)
  soft(I[188], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[188], "Enabled", true)
  soft(I[188], "FaceCamera", true)
  soft(I[188], "Lifetime", 0.465)
  soft(I[188], "LightEmission", 0.3)
  soft(I[188], "LightInfluence", 0)
  soft(I[188], "MinLength", 0.05)
  I[188].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[188], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[188], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[188].Parent = I[185]
  I[189] = Instance.new("Part"); I[189].Name = "Twist2"
  I[189]:SetAttribute("SimPath", "Twist2")
  soft(I[189], "CFrame", CFrame.new(-3.571, 0.4, -12.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[189], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[189], "Transparency", 1)
  I[189].Anchored = true; I[189].CanCollide = false; I[189].CanQuery = false; I[189].CanTouch = false; I[189].CastShadow = false
  I[189].Parent = folder
  I[190] = Instance.new("Attachment"); I[190].Name = "T0"
  I[190]:SetAttribute("SimPath", "Twist2.T0")
  soft(I[190], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[190].Parent = I[189]
  I[191] = Instance.new("Attachment"); I[191].Name = "T1"
  I[191]:SetAttribute("SimPath", "Twist2.T1")
  soft(I[191], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[191].Parent = I[189]
  I[192] = Instance.new("Trail"); I[192].Name = "Trail"
  I[192]:SetAttribute("SimPath", "Twist2.Trail")
  soft(I[192], "Brightness", 4)
  soft(I[192], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[192], "Enabled", true)
  soft(I[192], "FaceCamera", true)
  soft(I[192], "Lifetime", 0.465)
  soft(I[192], "LightEmission", 0.3)
  soft(I[192], "LightInfluence", 0)
  soft(I[192], "MinLength", 0.05)
  I[192].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[192], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[192], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[192].Parent = I[189]
  I[193] = Instance.new("Part"); I[193].Name = "Twist3"
  I[193]:SetAttribute("SimPath", "Twist3")
  soft(I[193], "CFrame", CFrame.new(1.3, 0.4, -15.071, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[193], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[193], "Transparency", 1)
  I[193].Anchored = true; I[193].CanCollide = false; I[193].CanQuery = false; I[193].CanTouch = false; I[193].CastShadow = false
  I[193].Parent = folder
  I[194] = Instance.new("Attachment"); I[194].Name = "T0"
  I[194]:SetAttribute("SimPath", "Twist3.T0")
  soft(I[194], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[194].Parent = I[193]
  I[195] = Instance.new("Attachment"); I[195].Name = "T1"
  I[195]:SetAttribute("SimPath", "Twist3.T1")
  soft(I[195], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[195].Parent = I[193]
  I[196] = Instance.new("Trail"); I[196].Name = "Trail"
  I[196]:SetAttribute("SimPath", "Twist3.Trail")
  soft(I[196], "Brightness", 4)
  soft(I[196], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[196], "Enabled", true)
  soft(I[196], "FaceCamera", true)
  soft(I[196], "Lifetime", 0.465)
  soft(I[196], "LightEmission", 0.3)
  soft(I[196], "LightInfluence", 0)
  soft(I[196], "MinLength", 0.05)
  I[196].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[196], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[196], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[196].Parent = I[193]
  I[197] = Instance.new("Part"); I[197].Name = "Snow"
  I[197]:SetAttribute("SimPath", "Snow")
  soft(I[197], "CFrame", CFrame.new(0, 9.5, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[197], "Size", Vector3.new(13, 0.5, 13))
  soft(I[197], "Transparency", 1)
  I[197].Anchored = true; I[197].CanCollide = false; I[197].CanQuery = false; I[197].CanTouch = false; I[197].CastShadow = false
  I[197].Parent = folder
  I[198] = Instance.new("ParticleEmitter"); I[198].Name = "Snow"
  I[198]:SetAttribute("SimPath", "Snow.Snow")
  soft(I[198], "Acceleration", Vector3.new(0.784, -0.523, 0))
  soft(I[198], "Brightness", 6)
  soft(I[198], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[198], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[198], "Enabled", true)
  soft(I[198], "Lifetime", NumberRange.new(1.5, 2.55))
  soft(I[198], "LightEmission", 0.6)
  soft(I[198], "LightInfluence", 0)
  soft(I[198], "Rate", 0)
  soft(I[198], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.15, 0.18, 0.07), NumberSequenceKeypoint.new(0.8, 0.14, 0.05), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[198], "Speed", NumberRange.new(2.2134, 5.1645))
  soft(I[198], "SpreadAngle", Vector2.new(25, 25))
  I[198].Texture = tex(assets, "sim:glow_soft")
  I[198].Rate = 0
  I[198].Parent = I[197]
  I[199] = Instance.new("ParticleEmitter"); I[199].Name = "Flakes"
  I[199]:SetAttribute("SimPath", "Snow.Flakes")
  soft(I[199], "Brightness", 6)
  soft(I[199], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[199], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[199], "Enabled", true)
  soft(I[199], "Lifetime", NumberRange.new(1.5, 2.4))
  soft(I[199], "LightEmission", 0.6)
  soft(I[199], "LightInfluence", 0)
  soft(I[199], "Rate", 0)
  soft(I[199], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[199], "Rotation", NumberRange.new(0, 360))
  soft(I[199], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.375, 0.15), NumberSequenceKeypoint.new(0.8, 0.3, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[199], "Speed", NumberRange.new(2.2134, 4.4267))
  soft(I[199], "SpreadAngle", Vector2.new(30, 30))
  I[199].Texture = tex(assets, "sim:cc_flake")
  I[199].Rate = 0
  I[199].Parent = I[197]
  I[200] = Instance.new("Part"); I[200].Name = "Fog"
  I[200]:SetAttribute("SimPath", "Fog")
  soft(I[200], "CFrame", CFrame.new(0, 1.9, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[200], "Size", Vector3.new(10, 0.4, 10))
  soft(I[200], "Transparency", 1)
  I[200].Anchored = true; I[200].CanCollide = false; I[200].CanQuery = false; I[200].CanTouch = false; I[200].CastShadow = false
  I[200].Parent = folder
  I[201] = Instance.new("ParticleEmitter"); I[201].Name = "Fog"
  I[201]:SetAttribute("SimPath", "Fog.Fog")
  soft(I[201], "Brightness", 4)
  soft(I[201], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[201], "Enabled", true)
  soft(I[201], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[201], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[201], "FlipbookBlendFrames", false)
  soft(I[201], "Lifetime", NumberRange.new(1.5, 2.55))
  soft(I[201], "LightInfluence", 0)
  soft(I[201], "Rate", 0)
  soft(I[201], "RotSpeed", NumberRange.new(-13.3333, 13.3333))
  soft(I[201], "Rotation", NumberRange.new(0, 360))
  soft(I[201], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[201], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0), NumberSequenceKeypoint.new(1, 1.9, 0.4)}))
  soft(I[201], "Speed", NumberRange.new(0.2951, 1.1805))
  I[201].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[201], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.25, 0.7, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[201].Rate = 0
  I[201].Parent = I[200]
  I[202] = Instance.new("Part"); I[202].Name = "Shine"
  I[202]:SetAttribute("SimPath", "Shine")
  soft(I[202], "CFrame", CFrame.new(0, 4, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[202], "Size", Vector3.new(6, 7, 6))
  soft(I[202], "Transparency", 1)
  soft(I[202], "Shape", Enum.PartType.Ball)
  I[202].Anchored = true; I[202].CanCollide = false; I[202].CanQuery = false; I[202].CanTouch = false; I[202].CastShadow = false
  I[202].Parent = folder
  I[203] = Instance.new("ParticleEmitter"); I[203].Name = "Star"
  I[203]:SetAttribute("SimPath", "Shine.Star")
  soft(I[203], "Brightness", 4)
  soft(I[203], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[203], "Enabled", true)
  soft(I[203], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[203], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[203], "FlipbookStartRandom", true)
  soft(I[203], "Lifetime", NumberRange.new(0.45, 0.75))
  soft(I[203], "LightEmission", 0.9)
  soft(I[203], "LightInfluence", 0)
  soft(I[203], "Rate", 0)
  soft(I[203], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[203], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[203], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.02, 0.36), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[203], "Speed", NumberRange.new(0.0738, 0.0738))
  I[203].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[203], "ZOffset", 3)
  I[203].Rate = 0
  I[203].Parent = I[202]
  I[204] = Instance.new("Part"); I[204].Name = "Crumb"
  I[204]:SetAttribute("SimPath", "Crumb")
  soft(I[204], "CFrame", CFrame.new(0, 4, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[204], "Size", Vector3.new(4, 5, 4))
  soft(I[204], "Transparency", 1)
  I[204].Anchored = true; I[204].CanCollide = false; I[204].CanQuery = false; I[204].CanTouch = false; I[204].CastShadow = false
  I[204].Parent = folder
  I[205] = Instance.new("ParticleEmitter"); I[205].Name = "Bit"
  I[205]:SetAttribute("SimPath", "Crumb.Bit")
  soft(I[205], "Acceleration", Vector3.new(0, -20.908, 0))
  soft(I[205], "Brightness", 6)
  soft(I[205], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[205], "Enabled", true)
  soft(I[205], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[205], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[205], "FlipbookStartRandom", true)
  soft(I[205], "Lifetime", NumberRange.new(0.6, 1.05))
  soft(I[205], "LightInfluence", 0)
  soft(I[205], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[205], "Rate", 0)
  soft(I[205], "Rotation", NumberRange.new(90, 90))
  soft(I[205], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[205], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[205], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0.15), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[205], "Speed", NumberRange.new(2.9512, 8.8535))
  I[205].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[205], "ZOffset", 2)
  I[205].Rate = 0
  I[205].Parent = I[204]
  I[206] = Instance.new("Part"); I[206].Name = "Free"
  I[206]:SetAttribute("SimPath", "Free")
  soft(I[206], "CFrame", CFrame.new(0, 3.4, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[206], "Size", Vector3.new(1.6, 1.6, 1.6))
  soft(I[206], "Transparency", 1)
  soft(I[206], "Shape", Enum.PartType.Ball)
  I[206].Anchored = true; I[206].CanCollide = false; I[206].CanQuery = false; I[206].CanTouch = false; I[206].CastShadow = false
  I[206].Parent = folder
  I[207] = Instance.new("Attachment"); I[207].Name = "A"
  I[207]:SetAttribute("SimPath", "Free.A")
  soft(I[207], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[207].Parent = I[206]
  I[208] = Instance.new("ParticleEmitter"); I[208].Name = "Flash"
  I[208]:SetAttribute("SimPath", "Free.A.Flash")
  soft(I[208], "Brightness", 4)
  soft(I[208], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[208], "Enabled", true)
  soft(I[208], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[208], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[208], "FlipbookStartRandom", true)
  soft(I[208], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[208], "LightEmission", 1)
  soft(I[208], "LightInfluence", 0)
  soft(I[208], "Rate", 0)
  soft(I[208], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[208], "Speed", NumberRange.new(0, 0))
  I[208].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[208], "ZOffset", 6)
  I[208].Rate = 0
  I[208].Parent = I[207]
  I[209] = Instance.new("ParticleEmitter"); I[209].Name = "Star"
  I[209]:SetAttribute("SimPath", "Free.A.Star")
  soft(I[209], "Brightness", 7)
  soft(I[209], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[209], "Enabled", true)
  soft(I[209], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[209], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[209], "FlipbookBlendFrames", false)
  soft(I[209], "Lifetime", NumberRange.new(0.51, 0.51))
  soft(I[209], "LightInfluence", 0)
  soft(I[209], "Rate", 0)
  soft(I[209], "Rotation", NumberRange.new(0, 360))
  soft(I[209], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(1, 7.5, 0)}))
  soft(I[209], "Speed", NumberRange.new(0, 0))
  I[209].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[209], "ZOffset", 3)
  I[209].Rate = 0
  I[209].Parent = I[207]
  I[210] = Instance.new("ParticleEmitter"); I[210].Name = "Dark"
  I[210]:SetAttribute("SimPath", "Free.A.Dark")
  soft(I[210], "Brightness", 3)
  soft(I[210], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[210], "Enabled", true)
  soft(I[210], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[210], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[210], "FlipbookBlendFrames", false)
  soft(I[210], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[210], "LightInfluence", 0)
  soft(I[210], "Rate", 0)
  soft(I[210], "Rotation", NumberRange.new(0, 360))
  soft(I[210], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4, 0), NumberSequenceKeypoint.new(1, 8.75, 0)}))
  soft(I[210], "Speed", NumberRange.new(0, 0))
  I[210].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[210], "ZOffset", 0.5)
  I[210].Rate = 0
  I[210].Parent = I[207]
  I[211] = Instance.new("ParticleEmitter"); I[211].Name = "Needles"
  I[211]:SetAttribute("SimPath", "Free.Needles")
  soft(I[211], "Brightness", 4.5)
  soft(I[211], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[211], "Drag", 3.689)
  soft(I[211], "Enabled", true)
  soft(I[211], "Lifetime", NumberRange.new(0.3, 0.675))
  soft(I[211], "LightEmission", 0.5)
  soft(I[211], "LightInfluence", 0)
  soft(I[211], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[211], "Rate", 0)
  soft(I[211], "Rotation", NumberRange.new(90, 90))
  soft(I[211], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[211], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.25, 0.45), NumberSequenceKeypoint.new(0.6, 0.85, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[211], "Speed", NumberRange.new(30.9871, 61.9742))
  soft(I[211], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[211].Texture = tex(assets, "sim:spark_needle")
  soft(I[211], "ZOffset", 2)
  I[211].Rate = 0
  I[211].Parent = I[206]
  I[212] = Instance.new("ParticleEmitter"); I[212].Name = "Slivers"
  I[212]:SetAttribute("SimPath", "Free.Slivers")
  soft(I[212], "Acceleration", Vector3.new(0, -19.863, 0))
  soft(I[212], "Brightness", 6)
  soft(I[212], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[212], "Drag", 1.771)
  soft(I[212], "Enabled", true)
  soft(I[212], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[212], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[212], "FlipbookStartRandom", true)
  soft(I[212], "Lifetime", NumberRange.new(0.675, 1.35))
  soft(I[212], "LightInfluence", 0)
  soft(I[212], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[212], "Rate", 0)
  soft(I[212], "Rotation", NumberRange.new(90, 90))
  soft(I[212], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[212], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.12, 0.85, 0.35), NumberSequenceKeypoint.new(0.7, 0.7, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[212], "Speed", NumberRange.new(14.7558, 38.365))
  I[212].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[212], "ZOffset", 2.5)
  I[212].Rate = 0
  I[212].Parent = I[206]
  I[213] = Instance.new("ParticleEmitter"); I[213].Name = "Mist"
  I[213]:SetAttribute("SimPath", "Free.Mist")
  soft(I[213], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[213], "Brightness", 4)
  soft(I[213], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[213], "Drag", 2.213)
  soft(I[213], "Enabled", true)
  soft(I[213], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[213], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[213], "FlipbookBlendFrames", false)
  soft(I[213], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[213], "LightInfluence", 0.1)
  soft(I[213], "Rate", 0)
  soft(I[213], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[213], "Rotation", NumberRange.new(0, 360))
  soft(I[213], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[213], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(1, 3, 0.7)}))
  soft(I[213], "Speed", NumberRange.new(4.4267, 11.8046))
  I[213].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[213], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[213], "ZOffset", -1)
  I[213].Rate = 0
  I[213].Parent = I[206]
  I[214] = Instance.new("Part"); I[214].Name = "FreeSky"
  I[214]:SetAttribute("SimPath", "FreeSky")
  soft(I[214], "CFrame", CFrame.new(0, 3.4, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[214], "Size", Vector3.new(1, 1, 1))
  soft(I[214], "Transparency", 1)
  I[214].Anchored = true; I[214].CanCollide = false; I[214].CanQuery = false; I[214].CanTouch = false; I[214].CastShadow = false
  I[214].Parent = folder
  I[215] = Instance.new("Attachment"); I[215].Name = "A"
  I[215]:SetAttribute("SimPath", "FreeSky.A")
  soft(I[215], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[215].Parent = I[214]
  I[216] = Instance.new("ParticleEmitter"); I[216].Name = "Up"
  I[216]:SetAttribute("SimPath", "FreeSky.A.Up")
  soft(I[216], "Acceleration", Vector3.new(0, -31.362, 0))
  soft(I[216], "Brightness", 6)
  soft(I[216], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[216], "Drag", 1.18)
  soft(I[216], "Enabled", true)
  soft(I[216], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[216], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[216], "FlipbookStartRandom", true)
  soft(I[216], "Lifetime", NumberRange.new(0.9, 1.725))
  soft(I[216], "LightInfluence", 0)
  soft(I[216], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[216], "Rate", 0)
  soft(I[216], "Rotation", NumberRange.new(90, 90))
  soft(I[216], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2, 0), NumberSequenceKeypoint.new(0.15, 0.75, 0.3), NumberSequenceKeypoint.new(0.7, 0.55, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[216], "Speed", NumberRange.new(25.0848, 51.6452))
  soft(I[216], "SpreadAngle", Vector2.new(42, 42))
  I[216].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[216], "ZOffset", 1)
  I[216].Rate = 0
  I[216].Parent = I[215]
  I[217] = Instance.new("ParticleEmitter"); I[217].Name = "Glitter"
  I[217]:SetAttribute("SimPath", "FreeSky.A.Glitter")
  soft(I[217], "Acceleration", Vector3.new(0, -13.59, 0))
  soft(I[217], "Brightness", 4)
  soft(I[217], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[217], "Drag", 1.18)
  soft(I[217], "Enabled", true)
  soft(I[217], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[217], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[217], "FlipbookStartRandom", true)
  soft(I[217], "Lifetime", NumberRange.new(1.05, 2.25))
  soft(I[217], "LightEmission", 1)
  soft(I[217], "LightInfluence", 0)
  soft(I[217], "Rate", 0)
  soft(I[217], "RotSpeed", NumberRange.new(-133.3333, 133.3333))
  soft(I[217], "Rotation", NumberRange.new(0, 360))
  soft(I[217], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.35, 0.125), NumberSequenceKeypoint.new(0.7, 0.2, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[217], "Speed", NumberRange.new(10.329, 29.5115))
  soft(I[217], "SpreadAngle", Vector2.new(70, 70))
  I[217].Texture = tex(assets, "sim:impact_star4_2x2")
  I[217].Rate = 0
  I[217].Parent = I[215]
  I[218] = Instance.new("Part"); I[218].Name = "Break"
  I[218]:SetAttribute("SimPath", "Break")
  soft(I[218], "CFrame", CFrame.new(0, 3, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[218], "Size", Vector3.new(6, 6, 6))
  soft(I[218], "Transparency", 1)
  I[218].Anchored = true; I[218].CanCollide = false; I[218].CanQuery = false; I[218].CanTouch = false; I[218].CastShadow = false
  I[218].Parent = folder
  I[219] = Instance.new("ParticleEmitter"); I[219].Name = "Slivers"
  I[219]:SetAttribute("SimPath", "Break.Slivers")
  soft(I[219], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[219], "Brightness", 6)
  soft(I[219], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[219], "Drag", 1.328)
  soft(I[219], "Enabled", true)
  soft(I[219], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[219], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[219], "FlipbookStartRandom", true)
  soft(I[219], "Lifetime", NumberRange.new(0.75, 1.5))
  soft(I[219], "LightInfluence", 0)
  soft(I[219], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[219], "Rate", 0)
  soft(I[219], "Rotation", NumberRange.new(90, 90))
  soft(I[219], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[219], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.125, 0.45), NumberSequenceKeypoint.new(0.7, 0.825, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[219], "Speed", NumberRange.new(11.8046, 33.9382))
  soft(I[219], "SpreadAngle", Vector2.new(60, 60))
  I[219].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[219], "ZOffset", 1)
  I[219].Rate = 0
  I[219].Parent = I[218]
  I[220] = Instance.new("ParticleEmitter"); I[220].Name = "Powder"
  I[220]:SetAttribute("SimPath", "Break.Powder")
  soft(I[220], "Brightness", 4.5)
  soft(I[220], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[220], "Drag", 1.476)
  soft(I[220], "Enabled", true)
  soft(I[220], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[220], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[220], "FlipbookBlendFrames", false)
  soft(I[220], "Lifetime", NumberRange.new(0.675, 1.2))
  soft(I[220], "LightInfluence", 0)
  soft(I[220], "Rate", 0)
  soft(I[220], "Rotation", NumberRange.new(0, 360))
  soft(I[220], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[220], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(0.3, 2.55, 0.75), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[220], "Speed", NumberRange.new(2.2134, 6.6401))
  I[220].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[220], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.1, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  I[220].Rate = 0
  I[220].Parent = I[218]
  I[221] = Instance.new("ParticleEmitter"); I[221].Name = "Glint"
  I[221]:SetAttribute("SimPath", "Break.Glint")
  soft(I[221], "Brightness", 4)
  soft(I[221], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[221], "Enabled", true)
  soft(I[221], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[221], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[221], "FlipbookStartRandom", true)
  soft(I[221], "Lifetime", NumberRange.new(0.18, 0.45))
  soft(I[221], "LightEmission", 1)
  soft(I[221], "LightInfluence", 0)
  soft(I[221], "Rate", 0)
  soft(I[221], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[221], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.95, 0.6), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[221], "Speed", NumberRange.new(0.0738, 0.0738))
  I[221].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[221], "ZOffset", 4)
  I[221].Rate = 0
  I[221].Parent = I[218]
  I[222] = meshPart(assets, "sim:cc_chunk_2"); I[222].Name = "BreakBit0"
  I[222]:SetAttribute("SimPath", "BreakBit0")
  soft(I[222], "CFrame", CFrame.new(0.5374, 2.4339, -11.9982, -0.088, 0, -0.9961, 0.8558, 0.5117, -0.0756, 0.5097, -0.8591, -0.0451))
  soft(I[222], "Size", Vector3.new(1.4802, 1.9943, 1.3685))
  soft(I[222], "Color", Color3.new(1, 1, 1))
  soft(I[222], "Material", Enum.Material.SmoothPlastic)
  soft(I[222], "Transparency", 1)
  pcall(function() I[222].DoubleSided = true end)
  I[222].Anchored = true; I[222].CanCollide = false; I[222].CanQuery = false; I[222].CanTouch = false; I[222].CastShadow = false
  I[222].Parent = folder
  I[223] = Instance.new("SurfaceAppearance"); I[223].Name = "Look"
  I[223]:SetAttribute("SimPath", "BreakBit0.Look")
  soft(I[223], "Color", Color3.new(1.0174, 0.927, 1.0015))
  I[223].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[223], tex(assets, "sim:cc_ice__em"))
  soft(I[223], "EmissiveStrength", 1.1)
  soft(I[223], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[223].Parent = I[222]
  I[224] = meshPart(assets, "sim:cc_chunk_0"); I[224].Name = "BreakBit1"
  I[224]:SetAttribute("SimPath", "BreakBit1")
  soft(I[224], "CFrame", CFrame.new(-0.0662, 2.5609, -12.0569, -0.9758, 0, 0.2188, 0.0375, 0.9852, 0.1674, -0.2155, 0.1716, -0.9613))
  soft(I[224], "Size", Vector3.new(0.9257, 1.4894, 0.8391))
  soft(I[224], "Color", Color3.new(1, 1, 1))
  soft(I[224], "Material", Enum.Material.SmoothPlastic)
  soft(I[224], "Transparency", 1)
  pcall(function() I[224].DoubleSided = true end)
  I[224].Anchored = true; I[224].CanCollide = false; I[224].CanQuery = false; I[224].CanTouch = false; I[224].CastShadow = false
  I[224].Parent = folder
  I[225] = Instance.new("SurfaceAppearance"); I[225].Name = "Look"
  I[225]:SetAttribute("SimPath", "BreakBit1.Look")
  soft(I[225], "Color", Color3.new(0.9296, 0.945, 1.0729))
  I[225].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[225], tex(assets, "sim:cc_ice__em"))
  soft(I[225], "EmissiveStrength", 1.1)
  soft(I[225], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[225].Parent = I[224]
  I[226] = meshPart(assets, "sim:cc_chunk_1"); I[226].Name = "BreakBit2"
  I[226]:SetAttribute("SimPath", "BreakBit2")
  soft(I[226], "CFrame", CFrame.new(-0.3818, 2.9361, -11.1439, 0.8327, 0, -0.5538, 0.5511, -0.0979, 0.8287, -0.0542, -0.9952, -0.0815))
  soft(I[226], "Size", Vector3.new(1.0622, 1.6509, 0.817))
  soft(I[226], "Color", Color3.new(1, 1, 1))
  soft(I[226], "Material", Enum.Material.SmoothPlastic)
  soft(I[226], "Transparency", 1)
  pcall(function() I[226].DoubleSided = true end)
  I[226].Anchored = true; I[226].CanCollide = false; I[226].CanQuery = false; I[226].CanTouch = false; I[226].CastShadow = false
  I[226].Parent = folder
  I[227] = Instance.new("SurfaceAppearance"); I[227].Name = "Look"
  I[227]:SetAttribute("SimPath", "BreakBit2.Look")
  soft(I[227], "Color", Color3.new(1.0407, 1.0474, 0.9384))
  I[227].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[227], tex(assets, "sim:cc_ice__em"))
  soft(I[227], "EmissiveStrength", 1.1)
  soft(I[227], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[227].Parent = I[226]
  I[228] = meshPart(assets, "sim:cc_chunk_2"); I[228].Name = "BreakBit3"
  I[228]:SetAttribute("SimPath", "BreakBit3")
  soft(I[228], "CFrame", CFrame.new(0.001, 2.8989, -11.6753, 0.8079, 0, -0.5893, 0.3956, 0.7411, 0.5424, 0.4367, -0.6714, 0.5988))
  soft(I[228], "Size", Vector3.new(1.4521, 1.9565, 1.3426))
  soft(I[228], "Color", Color3.new(1, 1, 1))
  soft(I[228], "Material", Enum.Material.SmoothPlastic)
  soft(I[228], "Transparency", 1)
  pcall(function() I[228].DoubleSided = true end)
  I[228].Anchored = true; I[228].CanCollide = false; I[228].CanQuery = false; I[228].CanTouch = false; I[228].CastShadow = false
  I[228].Parent = folder
  I[229] = Instance.new("SurfaceAppearance"); I[229].Name = "Look"
  I[229]:SetAttribute("SimPath", "BreakBit3.Look")
  soft(I[229], "Color", Color3.new(0.9653, 0.9919, 1.0801))
  I[229].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[229], tex(assets, "sim:cc_ice__em"))
  soft(I[229], "EmissiveStrength", 1.1)
  soft(I[229], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[229].Parent = I[228]
  I[230] = meshPart(assets, "sim:cc_chunk_0"); I[230].Name = "BreakBit4"
  I[230]:SetAttribute("SimPath", "BreakBit4")
  soft(I[230], "CFrame", CFrame.new(-0.2285, 2.9744, -11.2526, -0.9938, 0, -0.1113, 0.003, -0.9996, -0.0265, -0.1112, -0.0267, 0.9934))
  soft(I[230], "Size", Vector3.new(1.2017, 1.9334, 1.0892))
  soft(I[230], "Color", Color3.new(1, 1, 1))
  soft(I[230], "Material", Enum.Material.SmoothPlastic)
  soft(I[230], "Transparency", 1)
  pcall(function() I[230].DoubleSided = true end)
  I[230].Anchored = true; I[230].CanCollide = false; I[230].CanQuery = false; I[230].CanTouch = false; I[230].CastShadow = false
  I[230].Parent = folder
  I[231] = Instance.new("SurfaceAppearance"); I[231].Name = "Look"
  I[231]:SetAttribute("SimPath", "BreakBit4.Look")
  soft(I[231], "Color", Color3.new(1.0129, 0.997, 0.928))
  I[231].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[231], tex(assets, "sim:cc_ice__em"))
  soft(I[231], "EmissiveStrength", 1.1)
  soft(I[231], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[231].Parent = I[230]
  I[232] = meshPart(assets, "sim:cc_chunk_1"); I[232].Name = "BreakBit5"
  I[232]:SetAttribute("SimPath", "BreakBit5")
  soft(I[232], "CFrame", CFrame.new(0.2937, 2.4353, -11.3165, 0.1464, 0, 0.9892, 0.9788, -0.1446, -0.1449, 0.1431, 0.9895, -0.0212))
  soft(I[232], "Size", Vector3.new(0.6854, 1.0653, 0.5272))
  soft(I[232], "Color", Color3.new(1, 1, 1))
  soft(I[232], "Material", Enum.Material.SmoothPlastic)
  soft(I[232], "Transparency", 1)
  pcall(function() I[232].DoubleSided = true end)
  I[232].Anchored = true; I[232].CanCollide = false; I[232].CanQuery = false; I[232].CanTouch = false; I[232].CastShadow = false
  I[232].Parent = folder
  I[233] = Instance.new("SurfaceAppearance"); I[233].Name = "Look"
  I[233]:SetAttribute("SimPath", "BreakBit5.Look")
  soft(I[233], "Color", Color3.new(1.0689, 0.8766, 0.9806))
  I[233].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[233], tex(assets, "sim:cc_ice__em"))
  soft(I[233], "EmissiveStrength", 1.1)
  soft(I[233], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[233].Parent = I[232]
  I[234] = meshPart(assets, "sim:cc_chunk_2"); I[234].Name = "BreakBit6"
  I[234]:SetAttribute("SimPath", "BreakBit6")
  soft(I[234], "CFrame", CFrame.new(0.2073, 2.4497, -10.9545, -0.1289, 0, -0.9917, -0.1572, 0.9873, 0.0204, 0.9791, 0.1586, -0.1273))
  soft(I[234], "Size", Vector3.new(0.774, 1.0428, 0.7156))
  soft(I[234], "Color", Color3.new(1, 1, 1))
  soft(I[234], "Material", Enum.Material.SmoothPlastic)
  soft(I[234], "Transparency", 1)
  pcall(function() I[234].DoubleSided = true end)
  I[234].Anchored = true; I[234].CanCollide = false; I[234].CanQuery = false; I[234].CanTouch = false; I[234].CastShadow = false
  I[234].Parent = folder
  I[235] = Instance.new("SurfaceAppearance"); I[235].Name = "Look"
  I[235]:SetAttribute("SimPath", "BreakBit6.Look")
  soft(I[235], "Color", Color3.new(0.8553, 0.9139, 1.0533))
  I[235].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[235], tex(assets, "sim:cc_ice__em"))
  soft(I[235], "EmissiveStrength", 1.1)
  soft(I[235], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[235].Parent = I[234]
  I[236] = meshPart(assets, "sim:cc_chunk_0"); I[236].Name = "BreakBit7"
  I[236]:SetAttribute("SimPath", "BreakBit7")
  soft(I[236], "CFrame", CFrame.new(0.1383, 2.8455, -11.9643, 0.9813, 0, 0.1924, 0.1642, -0.521, -0.8376, 0.1002, 0.8536, -0.5112))
  soft(I[236], "Size", Vector3.new(0.7754, 1.2476, 0.7028))
  soft(I[236], "Color", Color3.new(1, 1, 1))
  soft(I[236], "Material", Enum.Material.SmoothPlastic)
  soft(I[236], "Transparency", 1)
  pcall(function() I[236].DoubleSided = true end)
  I[236].Anchored = true; I[236].CanCollide = false; I[236].CanQuery = false; I[236].CanTouch = false; I[236].CastShadow = false
  I[236].Parent = folder
  I[237] = Instance.new("SurfaceAppearance"); I[237].Name = "Look"
  I[237]:SetAttribute("SimPath", "BreakBit7.Look")
  soft(I[237], "Color", Color3.new(0.9622, 1.0415, 1.035))
  I[237].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[237], tex(assets, "sim:cc_ice__em"))
  soft(I[237], "EmissiveStrength", 1.1)
  soft(I[237], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[237].Parent = I[236]
  I[238] = meshPart(assets, "sim:cc_chunk_1"); I[238].Name = "BreakBit8"
  I[238]:SetAttribute("SimPath", "BreakBit8")
  soft(I[238], "CFrame", CFrame.new(-0.0626, 2.9249, -11.947, -0.7822, 0, 0.623, -0.317, -0.8609, -0.398, 0.5363, -0.5088, 0.6734))
  soft(I[238], "Size", Vector3.new(0.6158, 0.957, 0.4736))
  soft(I[238], "Color", Color3.new(1, 1, 1))
  soft(I[238], "Material", Enum.Material.SmoothPlastic)
  soft(I[238], "Transparency", 1)
  pcall(function() I[238].DoubleSided = true end)
  I[238].Anchored = true; I[238].CanCollide = false; I[238].CanQuery = false; I[238].CanTouch = false; I[238].CastShadow = false
  I[238].Parent = folder
  I[239] = Instance.new("SurfaceAppearance"); I[239].Name = "Look"
  I[239]:SetAttribute("SimPath", "BreakBit8.Look")
  soft(I[239], "Color", Color3.new(0.9787, 0.886, 1.0899))
  I[239].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[239], tex(assets, "sim:cc_ice__em"))
  soft(I[239], "EmissiveStrength", 1.1)
  soft(I[239], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[239].Parent = I[238]
  I[240] = meshPart(assets, "sim:cc_chunk_2"); I[240].Name = "BreakBit9"
  I[240]:SetAttribute("SimPath", "BreakBit9")
  soft(I[240], "CFrame", CFrame.new(-0.485, 2.781, -11.4901, 0.9156, 0, -0.4022, 0.0417, 0.9946, 0.0949, 0.4, -0.1037, 0.9106))
  soft(I[240], "Size", Vector3.new(0.7643, 1.0298, 0.7067))
  soft(I[240], "Color", Color3.new(1, 1, 1))
  soft(I[240], "Material", Enum.Material.SmoothPlastic)
  soft(I[240], "Transparency", 1)
  pcall(function() I[240].DoubleSided = true end)
  I[240].Anchored = true; I[240].CanCollide = false; I[240].CanQuery = false; I[240].CanTouch = false; I[240].CastShadow = false
  I[240].Parent = folder
  I[241] = Instance.new("SurfaceAppearance"); I[241].Name = "Look"
  I[241]:SetAttribute("SimPath", "BreakBit9.Look")
  soft(I[241], "Color", Color3.new(1.0986, 0.9081, 0.9612))
  I[241].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[241], tex(assets, "sim:cc_ice__em"))
  soft(I[241], "EmissiveStrength", 1.1)
  soft(I[241], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[241].Parent = I[240]
  I[242] = meshPart(assets, "sim:cc_chunk_0"); I[242].Name = "BreakBit10"
  I[242]:SetAttribute("SimPath", "BreakBit10")
  soft(I[242], "CFrame", CFrame.new(-0.5574, 2.6452, -11.9666, 0.0574, 0, 0.9984, -0.9848, -0.1641, 0.0566, 0.1638, -0.9864, -0.0094))
  soft(I[242], "Size", Vector3.new(0.5203, 0.8372, 0.4716))
  soft(I[242], "Color", Color3.new(1, 1, 1))
  soft(I[242], "Material", Enum.Material.SmoothPlastic)
  soft(I[242], "Transparency", 1)
  pcall(function() I[242].DoubleSided = true end)
  I[242].Anchored = true; I[242].CanCollide = false; I[242].CanQuery = false; I[242].CanTouch = false; I[242].CastShadow = false
  I[242].Parent = folder
  I[243] = Instance.new("SurfaceAppearance"); I[243].Name = "Look"
  I[243]:SetAttribute("SimPath", "BreakBit10.Look")
  soft(I[243], "Color", Color3.new(0.8749, 0.8954, 0.9079))
  I[243].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[243], tex(assets, "sim:cc_ice__em"))
  soft(I[243], "EmissiveStrength", 1.1)
  soft(I[243], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[243].Parent = I[242]
  I[244] = meshPart(assets, "sim:cc_chunk_1"); I[244].Name = "BreakBit11"
  I[244]:SetAttribute("SimPath", "BreakBit11")
  soft(I[244], "CFrame", CFrame.new(-0.0795, 2.7069, -11.4027, -0.8702, 0, 0.4926, 0.1559, 0.9486, 0.2753, -0.4673, 0.3164, -0.8255))
  soft(I[244], "Size", Vector3.new(1.1046, 1.7169, 0.8497))
  soft(I[244], "Color", Color3.new(1, 1, 1))
  soft(I[244], "Material", Enum.Material.SmoothPlastic)
  soft(I[244], "Transparency", 1)
  pcall(function() I[244].DoubleSided = true end)
  I[244].Anchored = true; I[244].CanCollide = false; I[244].CanQuery = false; I[244].CanTouch = false; I[244].CastShadow = false
  I[244].Parent = folder
  I[245] = Instance.new("SurfaceAppearance"); I[245].Name = "Look"
  I[245]:SetAttribute("SimPath", "BreakBit11.Look")
  soft(I[245], "Color", Color3.new(0.9813, 0.8953, 0.8734))
  I[245].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[245], tex(assets, "sim:cc_ice__em"))
  soft(I[245], "EmissiveStrength", 1.1)
  soft(I[245], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[245].Parent = I[244]
  I[246] = meshPart(assets, "sim:cc_chunk_2"); I[246].Name = "BreakBit12"
  I[246]:SetAttribute("SimPath", "BreakBit12")
  soft(I[246], "CFrame", CFrame.new(0.2224, 2.4607, -11.7329, -0.4675, 0, -0.884, 0.7445, 0.5391, -0.3938, 0.4765, -0.8423, -0.252))
  soft(I[246], "Size", Vector3.new(0.6363, 0.8574, 0.5883))
  soft(I[246], "Color", Color3.new(1, 1, 1))
  soft(I[246], "Material", Enum.Material.SmoothPlastic)
  soft(I[246], "Transparency", 1)
  pcall(function() I[246].DoubleSided = true end)
  I[246].Anchored = true; I[246].CanCollide = false; I[246].CanQuery = false; I[246].CanTouch = false; I[246].CastShadow = false
  I[246].Parent = folder
  I[247] = Instance.new("SurfaceAppearance"); I[247].Name = "Look"
  I[247]:SetAttribute("SimPath", "BreakBit12.Look")
  soft(I[247], "Color", Color3.new(0.8539, 0.9629, 0.9527))
  I[247].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[247], tex(assets, "sim:cc_ice__em"))
  soft(I[247], "EmissiveStrength", 1.1)
  soft(I[247], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[247].Parent = I[246]
  I[248] = meshPart(assets, "sim:cc_chunk_0"); I[248].Name = "BreakBit13"
  I[248]:SetAttribute("SimPath", "BreakBit13")
  soft(I[248], "CFrame", CFrame.new(-0.3692, 2.7429, -11.6299, 0.0225, 0, -0.9997, -0.229, -0.9734, -0.0052, -0.9732, 0.229, -0.0219))
  soft(I[248], "Size", Vector3.new(1.0841, 1.7443, 0.9827))
  soft(I[248], "Color", Color3.new(1, 1, 1))
  soft(I[248], "Material", Enum.Material.SmoothPlastic)
  soft(I[248], "Transparency", 1)
  pcall(function() I[248].DoubleSided = true end)
  I[248].Anchored = true; I[248].CanCollide = false; I[248].CanQuery = false; I[248].CanTouch = false; I[248].CastShadow = false
  I[248].Parent = folder
  I[249] = Instance.new("SurfaceAppearance"); I[249].Name = "Look"
  I[249]:SetAttribute("SimPath", "BreakBit13.Look")
  soft(I[249], "Color", Color3.new(0.9488, 0.8804, 0.8804))
  I[249].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[249], tex(assets, "sim:cc_ice__em"))
  soft(I[249], "EmissiveStrength", 1.1)
  soft(I[249], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[249].Parent = I[248]
  I[250] = Instance.new("Part"); I[250].Name = "Last"
  I[250]:SetAttribute("SimPath", "Last")
  soft(I[250], "CFrame", CFrame.new(0, 0.45, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[250], "Size", Vector3.new(2.52, 0.1, 2.52))
  soft(I[250], "Transparency", 1)
  I[250].Anchored = true; I[250].CanCollide = false; I[250].CanQuery = false; I[250].CanTouch = false; I[250].CastShadow = false
  I[250].Parent = folder
  I[251] = Instance.new("Attachment"); I[251].Name = "A"
  I[251]:SetAttribute("SimPath", "Last.A")
  soft(I[251], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[251].Parent = I[250]
  I[252] = Instance.new("ParticleEmitter"); I[252].Name = "Ring0"
  I[252]:SetAttribute("SimPath", "Last.A.Ring0")
  soft(I[252], "Brightness", 5)
  soft(I[252], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[252], "Enabled", true)
  soft(I[252], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[252], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[252], "FlipbookBlendFrames", false)
  soft(I[252], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[252], "LightEmission", 0.2)
  soft(I[252], "LightInfluence", 0)
  soft(I[252], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[252], "Rate", 0)
  soft(I[252], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.1, 0), NumberSequenceKeypoint.new(1, 10.5, 0)}))
  soft(I[252], "Speed", NumberRange.new(0.0074, 0.0074))
  I[252].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[252], "ZOffset", 0.3)
  I[252].Rate = 0
  I[252].Parent = I[251]
  I[253] = Instance.new("ParticleEmitter"); I[253].Name = "Race"
  I[253]:SetAttribute("SimPath", "Last.Race")
  soft(I[253], "Brightness", 4)
  soft(I[253], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[253], "Drag", 3.689)
  soft(I[253], "Enabled", true)
  soft(I[253], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[253], "LightEmission", 0.6)
  soft(I[253], "LightInfluence", 0)
  soft(I[253], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[253], "Rate", 0)
  soft(I[253], "Rotation", NumberRange.new(90, 90))
  soft(I[253], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[253], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[253], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.344, 0.504), NumberSequenceKeypoint.new(0.5, 1.008, 0.336), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[253], "Speed", NumberRange.new(18.5923, 40.903))
  soft(I[253], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[253].Texture = tex(assets, "sim:spark_needle")
  I[253].Rate = 0
  I[253].Parent = I[250]
  I[254] = Instance.new("Part"); I[254].Name = "LastSnow"
  I[254]:SetAttribute("SimPath", "LastSnow")
  soft(I[254], "CFrame", CFrame.new(0, 1.932, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[254], "Size", Vector3.new(4.2, 0.5, 4.2))
  soft(I[254], "Transparency", 1)
  I[254].Anchored = true; I[254].CanCollide = false; I[254].CanQuery = false; I[254].CanTouch = false; I[254].CastShadow = false
  I[254].Parent = folder
  I[255] = Instance.new("ParticleEmitter"); I[255].Name = "Puffs"
  I[255]:SetAttribute("SimPath", "LastSnow.Puffs")
  soft(I[255], "Acceleration", Vector3.new(0, 1.568, 0))
  soft(I[255], "Brightness", 4.5)
  soft(I[255], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[255], "Drag", 2.213)
  soft(I[255], "Enabled", true)
  soft(I[255], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[255], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[255], "FlipbookBlendFrames", false)
  soft(I[255], "Lifetime", NumberRange.new(0.825, 1.5))
  soft(I[255], "LightInfluence", 0)
  soft(I[255], "Rate", 0)
  soft(I[255], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[255], "Rotation", NumberRange.new(0, 360))
  soft(I[255], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[255], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[255], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0.168), NumberSequenceKeypoint.new(0.3, 1.428, 0.42), NumberSequenceKeypoint.new(0.6, 1.176, 0.336), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[255], "Speed", NumberRange.new(11.1554, 19.8317))
  I[255].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[255], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[255].Rate = 0
  I[255].Parent = I[254]
  I[256] = Instance.new("Part"); I[256].Name = "Lamp"
  I[256]:SetAttribute("SimPath", "Lamp")
  soft(I[256], "CFrame", CFrame.new(0, 3, -1.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[256], "Size", Vector3.new(1, 1, 1))
  soft(I[256], "Transparency", 1)
  I[256].Anchored = true; I[256].CanCollide = false; I[256].CanQuery = false; I[256].CanTouch = false; I[256].CastShadow = false
  I[256].Parent = folder
  I[257] = Instance.new("PointLight"); I[257].Name = "L"
  I[257]:SetAttribute("SimPath", "Lamp.L")
  soft(I[257], "Brightness", 0)
  soft(I[257], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[257], "Enabled", true)
  soft(I[257], "Range", 26)
  I[257].Parent = I[256]
  I[258] = Instance.new("Part"); I[258].Name = "Lamp2"
  I[258]:SetAttribute("SimPath", "Lamp2")
  soft(I[258], "CFrame", CFrame.new(0, 4, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[258], "Size", Vector3.new(1, 1, 1))
  soft(I[258], "Transparency", 1)
  I[258].Anchored = true; I[258].CanCollide = false; I[258].CanQuery = false; I[258].CanTouch = false; I[258].CastShadow = false
  I[258].Parent = folder
  I[259] = Instance.new("PointLight"); I[259].Name = "L"
  I[259]:SetAttribute("SimPath", "Lamp2.L")
  soft(I[259], "Brightness", 0)
  soft(I[259], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[259], "Enabled", true)
  soft(I[259], "Range", 30)
  I[259].Parent = I[258]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "LeftCold.T0" then I[4].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "LeftCold.T1" then I[4].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "RightCold.T0" then I[10].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "RightCold.T1" then I[10].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rise0.T0" then I[16].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rise0.T1" then I[16].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rise1.T0" then I[20].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rise1.T1" then I[20].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rise2.T0" then I[24].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rise2.T1" then I[24].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rise3.T0" then I[28].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Rise3.T1" then I[28].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T0" then I[184].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T1" then I[184].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T0" then I[188].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T1" then I[188].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T0" then I[192].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T1" then I[192].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T0" then I[196].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T1" then I[196].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(18.5, 9.5, 5.5), Vector3.new(0, 3.4, -6.4)); cam.FieldOfView = 58 end
  task.delay(0.0597, function() local x = find(h, "Rise0"); local P = {Vector3.new(3.383, 0.3, 1.231), Vector3.new(2.996, 0.55, 1.872), Vector3.new(2.494, 0.8, 2.408), Vector3.new(1.901, 1.05, 2.819), Vector3.new(1.249, 1.3, 3.091), Vector3.new(0.567, 1.55, 3.217), Vector3.new(-0.112, 1.8, 3.198), Vector3.new(-0.758, 2.05, 3.04), Vector3.new(-1.344, 2.3, 2.756), Vector3.new(-1.847, 2.55, 2.364), Vector3.new(-2.247, 2.8, 1.886), Vector3.new(-2.531, 3.05, 1.346), Vector3.new(-2.692, 3.3, 0.772), Vector3.new(-2.727, 3.55, 0.191), Vector3.new(-2.641, 3.8, -0.371), Vector3.new(-2.443, 4.05, -0.889), Vector3.new(-2.148, 4.3, -1.342), Vector3.new(-1.774, 4.55, -1.713), Vector3.new(-1.342, 4.8, -1.99), Vector3.new(-0.874, 5.05, -2.163), Vector3.new(-0.394, 5.3, -2.232), Vector3.new(0.077, 5.55, -2.199), Vector3.new(0.516, 5.8, -2.07), Vector3.new(0.906, 6.05, -1.858), Vector3.new(1.231, 6.3, -1.576), Vector3.new(1.481, 6.55, -1.243), Vector3.new(1.648, 6.8, -0.876), Vector3.new(1.73, 7.05, -0.496), Vector3.new(1.729, 7.3, -0.121), Vector3.new(1.65, 7.55, 0.232), Vector3.new(1.504, 7.8, 0.547)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.6545, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0597, function() local x = find(h, "Rise0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0597, function() local x = find(h, "Rise2"); local P = {Vector3.new(-3.383, 0.3, -1.231), Vector3.new(-2.996, 0.55, -1.872), Vector3.new(-2.494, 0.8, -2.408), Vector3.new(-1.901, 1.05, -2.819), Vector3.new(-1.249, 1.3, -3.091), Vector3.new(-0.567, 1.55, -3.217), Vector3.new(0.112, 1.8, -3.198), Vector3.new(0.758, 2.05, -3.04), Vector3.new(1.344, 2.3, -2.756), Vector3.new(1.847, 2.55, -2.364), Vector3.new(2.247, 2.8, -1.886), Vector3.new(2.531, 3.05, -1.346), Vector3.new(2.692, 3.3, -0.772), Vector3.new(2.727, 3.55, -0.191), Vector3.new(2.641, 3.8, 0.371), Vector3.new(2.443, 4.05, 0.889), Vector3.new(2.148, 4.3, 1.342), Vector3.new(1.774, 4.55, 1.713), Vector3.new(1.342, 4.8, 1.99), Vector3.new(0.874, 5.05, 2.163), Vector3.new(0.394, 5.3, 2.232), Vector3.new(-0.077, 5.55, 2.199), Vector3.new(-0.516, 5.8, 2.07), Vector3.new(-0.906, 6.05, 1.858), Vector3.new(-1.231, 6.3, 1.576), Vector3.new(-1.481, 6.55, 1.243), Vector3.new(-1.648, 6.8, 0.876), Vector3.new(-1.73, 7.05, 0.496), Vector3.new(-1.729, 7.3, 0.121), Vector3.new(-1.65, 7.55, -0.232), Vector3.new(-1.504, 7.8, -0.547)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.6545, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0597, function() local x = find(h, "Rise2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0667, function() local x = find(h, "LeftCold"); if not x then return end; x.CFrame = h.origin * CFrame.new(-1.521, 0.833, -0.993, 1, 0, 0, 0, 1, 0, 0, 0, 1) end)
  task.delay(0.0667, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.525, 1.05, -1.338, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.525, 1.05, -1.338, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.0667, function() local x = find(h, "RightCold"); if not x then return end; x.CFrame = h.origin * CFrame.new(1.521, 0.833, -0.993, 1, 0, 0, 0, 1, 0, 0, 0, 1) end)
  task.delay(0.0667, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.525, 1.05, -1.338, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.525, 1.05, -1.338, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.0979, function() local x = find(h, "LeftCold.Breath"); if not x then return end; x.Rate = 30.12 end)
  task.delay(0.0979, function() local x = find(h, "LeftCold.Breath"); if not x then return end; x.Enabled = true task.delay(0.7021, function() local x = find(h, "LeftCold.Breath"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0979, function() local x = find(h, "LeftCold.Glint"); if not x then return end; x.Rate = 19.58 end)
  task.delay(0.0979, function() local x = find(h, "LeftCold.Glint"); if not x then return end; x.Enabled = true task.delay(0.7021, function() local x = find(h, "LeftCold.Glint"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0979, function() local x = find(h, "RightCold.Breath"); if not x then return end; x.Rate = 30.12 end)
  task.delay(0.0979, function() local x = find(h, "RightCold.Breath"); if not x then return end; x.Enabled = true task.delay(0.7021, function() local x = find(h, "RightCold.Breath"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0979, function() local x = find(h, "RightCold.Glint"); if not x then return end; x.Rate = 19.58 end)
  task.delay(0.0979, function() local x = find(h, "RightCold.Glint"); if not x then return end; x.Enabled = true task.delay(0.7021, function() local x = find(h, "RightCold.Glint"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.1000, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.516, 1.427, -1.716, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.516, 1.427, -1.716, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.1000, function() local x = find(h, "LeftCold.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1000, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.516, 1.427, -1.716, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.516, 1.427, -1.716, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.1000, function() local x = find(h, "RightCold.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1333, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.484, 1.994, -2.038, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.484, 1.994, -2.038, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.1333, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.484, 1.994, -2.038, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.484, 1.994, -2.038, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.1541, function() local x = find(h, "Rise1"); local P = {Vector3.new(-1.231, 0.3, 3.383), Vector3.new(-1.872, 0.55, 2.996), Vector3.new(-2.408, 0.8, 2.494), Vector3.new(-2.819, 1.05, 1.901), Vector3.new(-3.091, 1.3, 1.249), Vector3.new(-3.217, 1.55, 0.567), Vector3.new(-3.198, 1.8, -0.112), Vector3.new(-3.04, 2.05, -0.758), Vector3.new(-2.756, 2.3, -1.344), Vector3.new(-2.364, 2.55, -1.847), Vector3.new(-1.886, 2.8, -2.247), Vector3.new(-1.346, 3.05, -2.531), Vector3.new(-0.772, 3.3, -2.692), Vector3.new(-0.191, 3.55, -2.727), Vector3.new(0.371, 3.8, -2.641), Vector3.new(0.889, 4.05, -2.443), Vector3.new(1.342, 4.3, -2.148), Vector3.new(1.713, 4.55, -1.774), Vector3.new(1.99, 4.8, -1.342), Vector3.new(2.163, 5.05, -0.874), Vector3.new(2.232, 5.3, -0.394), Vector3.new(2.199, 5.55, 0.077), Vector3.new(2.07, 5.8, 0.516), Vector3.new(1.858, 6.05, 0.906), Vector3.new(1.576, 6.3, 1.231), Vector3.new(1.243, 6.55, 1.481), Vector3.new(0.876, 6.8, 1.648), Vector3.new(0.496, 7.05, 1.73), Vector3.new(0.121, 7.3, 1.729), Vector3.new(-0.232, 7.55, 1.65), Vector3.new(-0.547, 7.8, 1.504)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.6729, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1541, function() local x = find(h, "Rise1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1541, function() local x = find(h, "Rise3"); local P = {Vector3.new(1.231, 0.3, -3.383), Vector3.new(1.872, 0.55, -2.996), Vector3.new(2.408, 0.8, -2.494), Vector3.new(2.819, 1.05, -1.901), Vector3.new(3.091, 1.3, -1.249), Vector3.new(3.217, 1.55, -0.567), Vector3.new(3.198, 1.8, 0.112), Vector3.new(3.04, 2.05, 0.758), Vector3.new(2.756, 2.3, 1.344), Vector3.new(2.364, 2.55, 1.847), Vector3.new(1.886, 2.8, 2.247), Vector3.new(1.346, 3.05, 2.531), Vector3.new(0.772, 3.3, 2.692), Vector3.new(0.191, 3.55, 2.727), Vector3.new(-0.371, 3.8, 2.641), Vector3.new(-0.889, 4.05, 2.443), Vector3.new(-1.342, 4.3, 2.148), Vector3.new(-1.713, 4.55, 1.774), Vector3.new(-1.99, 4.8, 1.342), Vector3.new(-2.163, 5.05, 0.874), Vector3.new(-2.232, 5.3, 0.394), Vector3.new(-2.199, 5.55, -0.077), Vector3.new(-2.07, 5.8, -0.516), Vector3.new(-1.858, 6.05, -0.906), Vector3.new(-1.576, 6.3, -1.231), Vector3.new(-1.243, 6.55, -1.481), Vector3.new(-0.876, 6.8, -1.648), Vector3.new(-0.496, 7.05, -1.73), Vector3.new(-0.121, 7.3, -1.729), Vector3.new(0.232, 7.55, -1.65), Vector3.new(0.547, 7.8, -1.504)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.6729, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1541, function() local x = find(h, "Rise3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1667, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.427, 2.688, -2.191, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.427, 2.688, -2.191, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.1667, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.427, 2.688, -2.191, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.427, 2.688, -2.191, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.2000, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.349, 3.446, -2.122, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.349, 3.446, -2.122, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.2000, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.349, 3.446, -2.122, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.349, 3.446, -2.122, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.2333, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.269, 4.125, -1.838, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.269, 4.125, -1.838, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.2333, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.269, 4.125, -1.838, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.269, 4.125, -1.838, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.2667, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.197, 4.674, -1.398, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.197, 4.674, -1.398, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.2667, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.197, 4.674, -1.398, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.197, 4.674, -1.398, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.3000, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.148, 5.034, -0.92, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.148, 5.034, -0.92, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.3000, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.148, 5.034, -0.92, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.148, 5.034, -0.92, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.3333, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.118, 5.247, -0.47, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.118, 5.247, -0.47, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.3333, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.118, 5.247, -0.47, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.118, 5.247, -0.47, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.3667, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.105, 5.347, -0.13, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.105, 5.347, -0.13, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.3667, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.105, 5.347, -0.13, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.105, 5.347, -0.13, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4000, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.101, 5.383, 0.065, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.101, 5.383, 0.065, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4000, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.101, 5.383, 0.065, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.101, 5.383, 0.065, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4333, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.1, 5.397, 0.172, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.1, 5.397, 0.172, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4333, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.1, 5.397, 0.172, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.1, 5.397, 0.172, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4667, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.1, 5.409, 0.288, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.1, 5.409, 0.288, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4667, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.1, 5.409, 0.288, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.1, 5.409, 0.288, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5000, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.099, 5.422, 0.478, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.099, 5.422, 0.478, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5000, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.099, 5.422, 0.478, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.099, 5.422, 0.478, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5333, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.099, 5.424, 0.527, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.099, 5.424, 0.527, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5333, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.099, 5.424, 0.527, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.099, 5.424, 0.527, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5667, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.1, 5.4, 0.201, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.1, 5.4, 0.201, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5667, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.1, 5.4, 0.201, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.1, 5.4, 0.201, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6000, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.139, 5.065, -0.86, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.139, 5.065, -0.86, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6000, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.139, 5.064, -0.86, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.139, 5.064, -0.86, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6333, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.251, 3.915, -2.074, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.251, 3.915, -2.074, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6333, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.251, 3.915, -2.075, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.251, 3.915, -2.075, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6667, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.366, 2.435, -2.49, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.366, 2.435, -2.49, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6667, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.366, 2.435, -2.49, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.366, 2.435, -2.49, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7000, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.402, 1.339, -2.259, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.402, 1.339, -2.259, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7000, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.401, 1.341, -2.258, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.401, 1.341, -2.258, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7141, function() local x = find(h, "Rise0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.7141, function() local x = find(h, "Rise2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.7333, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.406, 0.609, -1.712, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.406, 0.609, -1.712, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7333, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.406, 0.613, -1.711, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.406, 0.613, -1.711, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7667, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.419, 0.323, -1.23, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.419, 0.323, -1.23, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7667, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.419, 0.328, -1.23, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.419, 0.328, -1.23, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7999, function() local x = find(h, "Slam.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7999, function() local x = find(h, "Slam.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7999, function() local x = find(h, "Slam.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7999, function() local x = find(h, "Slam.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7999, function() local x = find(h, "Slam.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7999, function() local x = find(h, "SlamSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7999, function() local x = find(h, "Floor.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7999, function() local x = find(h, "Floor.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7999, function() local x = find(h, "FloorDome"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(0.7999, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(25, 9, 25)}):Play() end)
  task.delay(0.7999, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.55, -1.9, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 4.55, -1.9, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7999, function() local x = find(h, "Stand0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.7999, function() local x = find(h, "Stand0"); TweenService:Create(x, TweenInfo.new(0.216, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(15, 0.05, 15)}):Play() end)
  task.delay(0.7999, function() local x = find(h, "Stand1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.7999, function() local x = find(h, "Stand1"); TweenService:Create(x, TweenInfo.new(0.2875, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(11.1, 0.05, 11.1)}):Play() end)
  task.delay(0.7999, function() local x = find(h, "Stand2"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.7999, function() local x = find(h, "Stand2"); TweenService:Create(x, TweenInfo.new(0.375, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(17.25, 0.05, 17.25)}):Play() end)
  task.delay(0.7999, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 1.6 end)
  task.delay(0.7999, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.12 end)
  task.delay(0.7999, function() if h.screen == false then return end; camfx("shake", {amp = 0.5, freq = 26, time = 0.35}) end)
  task.delay(0.8200, function() local x = find(h, "LeftCold.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.8200, function() local x = find(h, "RightCold.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.8225, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(0.8270, function() local x = find(h, "Rise1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.8270, function() local x = find(h, "Rise3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.8270, function() local x = find(h, "FloorSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(15) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8270, function() local x = find(h, "Bolt"); local P = {Vector3.new(0, 0.6, -2.9), Vector3.new(0, 0.6, -11.5)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.243, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8270, function() local x = find(h, "Bolt.Snow"); if not x then return end; x.Rate = 97.88 end)
  task.delay(0.8270, function() local x = find(h, "Bolt.Snow"); if not x then return end; x.Enabled = true task.delay(0.243, function() local x = find(h, "Bolt.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8270, function() local x = find(h, "Bolt.Spit"); if not x then return end; x.Rate = 112.93 end)
  task.delay(0.8270, function() local x = find(h, "Bolt.Spit"); if not x then return end; x.Enabled = true task.delay(0.243, function() local x = find(h, "Bolt.Spit"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8405, function() local x = find(h, "SlamSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8405, function() local x = find(h, "Ring0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8405, function() local x = find(h, "Ring0"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.5207, 1.0339, -6.9773, -0.8728, 0.0533, 0.4852, -0.2322, 0.829, -0.5087, -0.4293, -0.5567, -0.7112) or CFrame.new(0.5207, 1.0339, -6.9773, -0.8728, 0.0533, 0.4852, -0.2322, 0.829, -0.5087, -0.4293, -0.5567, -0.7112)}):Play() end)
  task.delay(0.8405, function() local x = find(h, "Ring0Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(0.8405, function() local x = find(h, "Ring0Glow"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.5207, 1.0339, -6.9773, -0.8728, 0.0533, 0.4852, -0.2322, 0.829, -0.5087, -0.4293, -0.5567, -0.7112) or CFrame.new(0.5207, 1.0339, -6.9773, -0.8728, 0.0533, 0.4852, -0.2322, 0.829, -0.5087, -0.4293, -0.5567, -0.7112)}):Play() end)
  task.delay(0.8405, function() local x = find(h, "Ring3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8405, function() local x = find(h, "Ring3"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.5193, 0.4023, 3.1402, -0.8998, -0.4264, 0.0918, -0.2455, 0.6691, 0.7014, -0.3605, 0.6086, -0.7068) or CFrame.new(-3.5193, 0.4023, 3.1402, -0.8998, -0.4264, 0.0918, -0.2455, 0.6691, 0.7014, -0.3605, 0.6086, -0.7068)}):Play() end)
  task.delay(0.8405, function() local x = find(h, "Ring6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8405, function() local x = find(h, "Ring6"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.0195, 1.0226, -1.3542, 0.6949, 0.556, -0.456, -0.5032, 0.829, 0.2439, 0.5137, 0.06, 0.8559) or CFrame.new(5.0195, 1.0226, -1.3542, 0.6949, 0.556, -0.456, -0.5032, 0.829, 0.2439, 0.5137, 0.06, 0.8559)}):Play() end)
  task.delay(0.8405, function() local x = find(h, "Ring6Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(0.8405, function() local x = find(h, "Ring6Glow"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.0195, 1.0226, -1.3542, 0.6949, 0.556, -0.456, -0.5032, 0.829, 0.2439, 0.5137, 0.06, 0.8559) or CFrame.new(5.0195, 1.0226, -1.3542, 0.6949, 0.556, -0.456, -0.5032, 0.829, 0.2439, 0.5137, 0.06, 0.8559)}):Play() end)
  task.delay(0.8405, function() local x = find(h, "Crack0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8405, function() local x = find(h, "Crack0"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3, 0.05, 3.8)}):Play() end)
  task.delay(0.8594, function() local x = find(h, "Ring1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8594, function() local x = find(h, "Ring1"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.7736, 0.497, -6.8067, -0.7018, -0.4527, 0.5501, -0.6751, 0.6691, -0.3106, -0.2275, -0.5894, -0.7752) or CFrame.new(-3.7736, 0.497, -6.8067, -0.7018, -0.4527, 0.5501, -0.6751, 0.6691, -0.3106, -0.2275, -0.5894, -0.7752)}):Play() end)
  task.delay(0.8594, function() local x = find(h, "Ring4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8594, function() local x = find(h, "Ring4"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.1797, 0.8797, 3.155, 0.3718, 0.0277, 0.9279, 0.5101, 0.829, -0.2291, -0.7756, 0.5585, 0.2941) or CFrame.new(0.1797, 0.8797, 3.155, 0.3718, 0.0277, 0.9279, 0.5101, 0.829, -0.2291, -0.7756, 0.5585, 0.2941)}):Play() end)
  task.delay(0.8594, function() local x = find(h, "Ring4Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(0.8594, function() local x = find(h, "Ring4Glow"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.1797, 0.8797, 3.155, 0.3718, 0.0277, 0.9279, 0.5101, 0.829, -0.2291, -0.7756, 0.5585, 0.2941) or CFrame.new(0.1797, 0.8797, 3.155, 0.3718, 0.0277, 0.9279, 0.5101, 0.829, -0.2291, -0.7756, 0.5585, 0.2941)}):Play() end)
  task.delay(0.8594, function() local x = find(h, "Ring7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8594, function() local x = find(h, "Ring7"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(4.964, 0.3912, -5.5532, -0.7992, 0.5951, 0.084, 0.4349, 0.6691, -0.6026, -0.4148, -0.4451, -0.7936) or CFrame.new(4.964, 0.3912, -5.5532, -0.7992, 0.5951, 0.084, 0.4349, 0.6691, -0.6026, -0.4148, -0.4451, -0.7936)}):Play() end)
  task.delay(0.8675, function() local x = find(h, "Slam.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8675, function() local x = find(h, "Crack1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8675, function() local x = find(h, "Crack1"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3.2, 0.05, 3.95)}):Play() end)
  task.delay(0.8783, function() local x = find(h, "Ring2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8783, function() local x = find(h, "Ring2"); TweenService:Create(x, TweenInfo.new(0.2057, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-4.9395, 0.8534, -2.5891, 0.7305, -0.5533, 0.4002, 0.4365, 0.829, 0.3496, -0.5252, -0.0807, 0.8471) or CFrame.new(-4.9395, 0.8534, -2.5891, 0.7305, -0.5533, 0.4002, 0.4365, 0.829, 0.3496, -0.5252, -0.0807, 0.8471)}):Play() end)
  task.delay(0.8783, function() local x = find(h, "Ring2Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(0.8783, function() local x = find(h, "Ring2Glow"); TweenService:Create(x, TweenInfo.new(0.2057, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-4.9395, 0.8534, -2.5891, 0.7305, -0.5533, 0.4002, 0.4365, 0.829, 0.3496, -0.5252, -0.0807, 0.8471) or CFrame.new(-4.9395, 0.8534, -2.5891, 0.7305, -0.5533, 0.4002, 0.4365, 0.829, 0.3496, -0.5252, -0.0807, 0.8471)}):Play() end)
  task.delay(0.8783, function() local x = find(h, "Ring5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8783, function() local x = find(h, "Ring5"); TweenService:Create(x, TweenInfo.new(0.2057, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(4.3241, 0.4164, 2.5581, -0.2749, 0.5168, 0.8108, 0.7204, 0.6691, -0.1823, -0.6367, 0.534, -0.5563) or CFrame.new(4.3241, 0.4164, 2.5581, -0.2749, 0.5168, 0.8108, 0.7204, 0.6691, -0.1823, -0.6367, 0.534, -0.5563)}):Play() end)
  task.delay(0.8810, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.8810, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(1.169, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(0.8945, function() local x = find(h, "Crack2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8945, function() local x = find(h, "Crack2"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3.4, 0.05, 4.1)}):Play() end)
  task.delay(0.9080, function() local x = find(h, "Edge1L"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9080, function() local x = find(h, "Edge1L"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.614, 0.3786, -4.4615, 0.592, -0.547, 0.5919, 0.2849, 0.829, 0.4812, -0.7539, -0.1163, 0.6467) or CFrame.new(-0.614, 0.3786, -4.4615, 0.592, -0.547, 0.5919, 0.2849, 0.829, 0.4812, -0.7539, -0.1163, 0.6467)}):Play() end)
  task.delay(0.9080, function() local x = find(h, "Edge1R"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9080, function() local x = find(h, "Edge1R"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.5208, 0.4249, -4.6819, -0.4366, 0.547, -0.7143, 0.401, 0.829, 0.3898, 0.8054, -0.1163, -0.5813) or CFrame.new(1.5208, 0.4249, -4.6819, -0.4366, 0.547, -0.7143, 0.401, 0.829, 0.3898, 0.8054, -0.1163, -0.5813)}):Play() end)
  task.delay(0.9215, function() local x = find(h, "Crack3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9215, function() local x = find(h, "Crack3"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3.6, 0.05, 4.25)}):Play() end)
  task.delay(0.9350, function() local x = find(h, "Floor.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9350, function() local x = find(h, "Edge2L"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9350, function() local x = find(h, "Edge2L"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.6088, 0.4904, -5.3359, 0.4958, -0.547, 0.6746, 0.2089, 0.829, 0.5187, -0.843, -0.1163, 0.5253) or CFrame.new(-1.6088, 0.4904, -5.3359, 0.4958, -0.547, 0.6746, 0.2089, 0.829, 0.5187, -0.843, -0.1163, 0.5253)}):Play() end)
  task.delay(0.9350, function() local x = find(h, "Edge2R"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9350, function() local x = find(h, "Edge2R"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.6848, 0.438, -5.1523, -0.7011, 0.547, -0.4575, 0.5295, 0.829, 0.1798, 0.4776, -0.1163, -0.8708) or CFrame.new(0.6848, 0.438, -5.1523, -0.7011, 0.547, -0.4575, 0.5295, 0.829, 0.1798, 0.4776, -0.1163, -0.8708)}):Play() end)
  task.delay(0.9485, function() local x = find(h, "Crack4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9485, function() local x = find(h, "Crack4"); TweenService:Create(x, TweenInfo.new(0.139, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3.8, 0.05, 4.4)}):Play() end)
  task.delay(0.9620, function() local x = find(h, "Edge3L"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9620, function() local x = find(h, "Edge3L"); TweenService:Create(x, TweenInfo.new(0.143, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.1179, 0.5303, -5.9317, 0.6132, -0.547, 0.5699, 0.3022, 0.829, 0.4705, -0.7298, -0.1163, 0.6737) or CFrame.new(-1.1179, 0.5303, -5.9317, 0.6132, -0.547, 0.5699, 0.3022, 0.829, 0.4705, -0.7298, -0.1163, 0.6737)}):Play() end)
  task.delay(0.9620, function() local x = find(h, "Edge3R"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9620, function() local x = find(h, "Edge3R"); TweenService:Create(x, TweenInfo.new(0.143, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.2928, 0.5591, -6.3808, 0.5493, 0.547, -0.6317, -0.2506, 0.829, 0.4999, 0.7971, -0.1163, 0.5925) or CFrame.new(1.2928, 0.5591, -6.3808, 0.5493, 0.547, -0.6317, -0.2506, 0.829, 0.4999, 0.7971, -0.1163, 0.5925)}):Play() end)
  task.delay(0.9755, function() local x = find(h, "Crack5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9755, function() local x = find(h, "Crack5"); TweenService:Create(x, TweenInfo.new(0.147, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4, 0.05, 4.55)}):Play() end)
  task.delay(0.9890, function() local x = find(h, "Edge4L"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9890, function() local x = find(h, "Edge4L"); TweenService:Create(x, TweenInfo.new(0.151, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.054, 0.5972, -7.2566, -0.6416, -0.547, -0.5378, -0.3259, 0.829, -0.4544, 0.6944, -0.1163, -0.7101) or CFrame.new(-1.054, 0.5972, -7.2566, -0.6416, -0.547, -0.5378, -0.3259, 0.829, -0.4544, 0.6944, -0.1163, -0.7101)}):Play() end)
  task.delay(0.9890, function() local x = find(h, "Edge4R"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9890, function() local x = find(h, "Edge4R"); TweenService:Create(x, TweenInfo.new(0.151, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.3763, 0.6577, -7.293, 0.748, 0.547, 0.376, -0.5463, 0.829, -0.1192, -0.3769, -0.1163, 0.9189) or CFrame.new(1.3763, 0.6577, -7.293, 0.748, 0.547, 0.376, -0.5463, 0.829, -0.1192, -0.3769, -0.1163, 0.9189)}):Play() end)
  task.delay(1.0025, function() local x = find(h, "Crack6"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0025, function() local x = find(h, "Crack6"); TweenService:Create(x, TweenInfo.new(0.155, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.2, 0.05, 4.7)}):Play() end)
  task.delay(1.0160, function() local x = find(h, "Edge5L"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0160, function() local x = find(h, "Edge5L"); TweenService:Create(x, TweenInfo.new(0.159, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.7082, 0.593, -8.0998, 0.6117, -0.547, 0.5715, 0.301, 0.829, 0.4713, -0.7316, -0.1163, 0.6717) or CFrame.new(-1.7082, 0.593, -8.0998, 0.6117, -0.547, 0.5715, 0.301, 0.829, 0.4713, -0.7316, -0.1163, 0.6717)}):Play() end)
  task.delay(1.0160, function() local x = find(h, "Edge5R"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0160, function() local x = find(h, "Edge5R"); TweenService:Create(x, TweenInfo.new(0.159, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.0491, 0.6774, -7.7208, 0.6123, 0.547, -0.5709, -0.3015, 0.829, 0.471, 0.7309, -0.1163, 0.6725) or CFrame.new(1.0491, 0.6774, -7.7208, 0.6123, 0.547, -0.5709, -0.3015, 0.829, 0.471, 0.7309, -0.1163, 0.6725)}):Play() end)
  task.delay(1.0295, function() local x = find(h, "Crack7"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0295, function() local x = find(h, "Crack7"); TweenService:Create(x, TweenInfo.new(0.163, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.4, 0.05, 4.85)}):Play() end)
  task.delay(1.0430, function() local x = find(h, "Edge6L"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0430, function() local x = find(h, "Edge6L"); TweenService:Create(x, TweenInfo.new(0.167, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.3367, 0.7099, -8.6185, 0.6209, -0.547, 0.5615, 0.3086, 0.829, 0.4663, -0.7206, -0.1163, 0.6835) or CFrame.new(-1.3367, 0.7099, -8.6185, 0.6209, -0.547, 0.5615, 0.3086, 0.829, 0.4663, -0.7206, -0.1163, 0.6835)}):Play() end)
  task.delay(1.0430, function() local x = find(h, "Edge6R"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0430, function() local x = find(h, "Edge6R"); TweenService:Create(x, TweenInfo.new(0.167, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.6382, 0.6516, -8.7491, -0.7676, 0.547, -0.3341, 0.5521, 0.829, 0.0889, 0.3256, -0.1163, -0.9383) or CFrame.new(1.6382, 0.6516, -8.7491, -0.7676, 0.547, -0.3341, 0.5521, 0.829, 0.0889, 0.3256, -0.1163, -0.9383)}):Play() end)
  task.delay(1.0565, function() local x = find(h, "Crack8"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0565, function() local x = find(h, "Crack8"); TweenService:Create(x, TweenInfo.new(0.171, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.6, 0.05, 5)}):Play() end)
  task.delay(1.0700, function() local x = find(h, "Edge7L"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0700, function() local x = find(h, "Edge7L"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.4756, 0.7746, -9.9941, -0.3354, -0.547, -0.767, -0.0898, 0.829, -0.5519, 0.9378, -0.1163, -0.3271) or CFrame.new(-1.4756, 0.7746, -9.9941, -0.3354, -0.547, -0.767, -0.0898, 0.829, -0.5519, 0.9378, -0.1163, -0.3271)}):Play() end)
  task.delay(1.0700, function() local x = find(h, "Edge7R"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0700, function() local x = find(h, "Edge7R"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.5737, 0.7392, -9.659, -0.7594, 0.547, 0.3523, 0.4329, 0.829, -0.354, -0.4857, -0.1163, -0.8663) or CFrame.new(1.5737, 0.7392, -9.659, -0.7594, 0.547, 0.3523, 0.4329, 0.829, -0.354, -0.4857, -0.1163, -0.8663)}):Play() end)
  task.delay(1.1049, function() local x = find(h, "Edge8L"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1049, function() local x = find(h, "Edge8L"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.5913, 0.8132, -10.4476, -0.4526, -0.547, -0.7042, -0.176, 0.829, -0.5308, 0.8742, -0.1163, -0.4715) or CFrame.new(-1.5913, 0.8132, -10.4476, -0.4526, -0.547, -0.7042, -0.176, 0.829, -0.5308, 0.8742, -0.1163, -0.4715)}):Play() end)
  task.delay(1.1049, function() local x = find(h, "Edge8R"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1049, function() local x = find(h, "Edge8R"); TweenService:Create(x, TweenInfo.new(0.175, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.6383, 0.7719, -10.5004, 0.0471, 0.547, -0.8358, 0.1082, 0.829, 0.5486, 0.993, -0.1163, -0.0202) or CFrame.new(1.6383, 0.7719, -10.5004, 0.0471, 0.547, -0.8358, 0.1082, 0.829, 0.5486, 0.993, -0.1163, -0.0202)}):Play() end)
  task.delay(1.1049, function() local x = find(h, "Block"); if not x then return end; x.Transparency = 0.36 end)
  task.delay(1.1049, function() local x = find(h, "Block"); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3.4284, -11.5, 0.9135, 0, 0.4067, 0, 1, 0, -0.4067, 0, 0.9135) or CFrame.new(0, 3.4284, -11.5, 0.9135, 0, 0.4067, 0, 1, 0, -0.4067, 0, 0.9135)}):Play() end)
  task.delay(1.1749, function() local x = find(h, "Shut.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1749, function() local x = find(h, "Shut.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1749, function() local x = find(h, "Shut.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1749, function() local x = find(h, "Shut.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1749, function() local x = find(h, "Shut.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1749, function() local x = find(h, "ShutSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1749, function() local x = find(h, "Wave.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1749, function() local x = find(h, "Wave.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(34) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1749, function() local x = find(h, "WaveDome"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(1.1749, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(27, 9.72, 27)}):Play() end)
  task.delay(1.1749, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.91, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 4.91, -11.5, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.1749, function() local x = find(h, "Lamp2.L"); if not x then return end; x.Brightness = 2 end)
  task.delay(1.1749, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.18 end)
  task.delay(1.1749, function() if h.screen == false then return end; camfx("shake", {amp = 0.6, freq = 26, time = 0.49}) end)
  task.delay(1.1924, function() local x = find(h, "Twist0"); local P = {Vector3.new(3.571, 0.4, -10.2), Vector3.new(3.21, 0.602, -9.494), Vector3.new(2.713, 0.805, -8.88), Vector3.new(2.101, 1.007, -8.385), Vector3.new(1.402, 1.21, -8.03), Vector3.new(0.647, 1.412, -7.828), Vector3.new(-0.13, 1.614, -7.788), Vector3.new(-0.895, 1.817, -7.91), Vector3.new(-1.616, 2.019, -8.187), Vector3.new(-2.26, 2.221, -8.607), Vector3.new(-2.802, 2.424, -9.149), Vector3.new(-3.216, 2.626, -9.79), Vector3.new(-3.488, 2.829, -10.5), Vector3.new(-3.605, 3.031, -11.248), Vector3.new(-3.565, 3.233, -12.001), Vector3.new(-3.369, 3.436, -12.726), Vector3.new(-3.029, 3.638, -13.393), Vector3.new(-2.559, 3.84, -13.971), Vector3.new(-1.981, 4.043, -14.437), Vector3.new(-1.322, 4.245, -14.772), Vector3.new(-0.61, 4.448, -14.961), Vector3.new(0.122, 4.65, -14.998), Vector3.new(0.843, 4.852, -14.882), Vector3.new(1.522, 5.055, -14.62), Vector3.new(2.128, 5.257, -14.224), Vector3.new(2.637, 5.46, -13.713), Vector3.new(3.027, 5.662, -13.11), Vector3.new(3.282, 5.864, -12.441), Vector3.new(3.392, 6.067, -11.737), Vector3.new(3.353, 6.269, -11.029), Vector3.new(3.168, 6.471, -10.347), Vector3.new(2.847, 6.674, -9.721), Vector3.new(2.405, 6.876, -9.178), Vector3.new(1.861, 7.079, -8.74), Vector3.new(1.242, 7.281, -8.427), Vector3.new(0.573, 7.483, -8.25), Vector3.new(-0.115, 7.686, -8.216), Vector3.new(-0.791, 7.888, -8.326), Vector3.new(-1.428, 8.09, -8.572), Vector3.new(-1.997, 8.293, -8.945), Vector3.new(-2.473, 8.495, -9.425), Vector3.new(-2.838, 8.698, -9.991), Vector3.new(-3.076, 8.9, -10.618)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.05, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.1924, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.1924, function() local x = find(h, "Twist2"); local P = {Vector3.new(-3.571, 0.4, -12.8), Vector3.new(-3.21, 0.602, -13.506), Vector3.new(-2.713, 0.805, -14.12), Vector3.new(-2.101, 1.007, -14.615), Vector3.new(-1.402, 1.21, -14.97), Vector3.new(-0.647, 1.412, -15.172), Vector3.new(0.13, 1.614, -15.212), Vector3.new(0.895, 1.817, -15.09), Vector3.new(1.616, 2.019, -14.813), Vector3.new(2.26, 2.221, -14.393), Vector3.new(2.802, 2.424, -13.851), Vector3.new(3.216, 2.626, -13.21), Vector3.new(3.488, 2.829, -12.5), Vector3.new(3.605, 3.031, -11.752), Vector3.new(3.565, 3.233, -10.999), Vector3.new(3.369, 3.436, -10.274), Vector3.new(3.029, 3.638, -9.607), Vector3.new(2.559, 3.84, -9.029), Vector3.new(1.981, 4.043, -8.563), Vector3.new(1.322, 4.245, -8.228), Vector3.new(0.61, 4.448, -8.039), Vector3.new(-0.122, 4.65, -8.002), Vector3.new(-0.843, 4.852, -8.118), Vector3.new(-1.522, 5.055, -8.38), Vector3.new(-2.128, 5.257, -8.776), Vector3.new(-2.637, 5.46, -9.287), Vector3.new(-3.027, 5.662, -9.89), Vector3.new(-3.282, 5.864, -10.559), Vector3.new(-3.392, 6.067, -11.263), Vector3.new(-3.353, 6.269, -11.971), Vector3.new(-3.168, 6.471, -12.653), Vector3.new(-2.847, 6.674, -13.279), Vector3.new(-2.405, 6.876, -13.822), Vector3.new(-1.861, 7.079, -14.26), Vector3.new(-1.242, 7.281, -14.573), Vector3.new(-0.573, 7.483, -14.75), Vector3.new(0.115, 7.686, -14.784), Vector3.new(0.791, 7.888, -14.674), Vector3.new(1.428, 8.09, -14.428), Vector3.new(1.997, 8.293, -14.055), Vector3.new(2.473, 8.495, -13.575), Vector3.new(2.838, 8.698, -13.009), Vector3.new(3.076, 8.9, -12.382)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.05, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.1924, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.2099, function() local x = find(h, "WaveSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(17) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2099, function() local x = find(h, "Sign0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(1.2099, function() local x = find(h, "Sign0"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(17, 0.05, 17)}):Play() end)
  task.delay(1.2099, function() local x = find(h, "Sign0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 3.885); local ang = math.rad(22.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 3.885 then c:Disconnect() end end) end)
  task.delay(1.2099, function() local x = find(h, "Sign1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 3.885); local ang = math.rad(-22.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 3.885 then c:Disconnect() end end) end)
  task.delay(1.2274, function() local x = find(h, "ShutSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2274, function() local x = find(h, "Jaw0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2274, function() local x = find(h, "Jaw0"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.0128, 1.7599, -15.65, 0.4366, 0.0044, -0.8996, 0.4481, 0.866, 0.2218, 0.7801, -0.5, 0.3761) or CFrame.new(-0.0128, 1.7599, -15.65, 0.4366, 0.0044, -0.8996, 0.4481, 0.866, 0.2218, 0.7801, -0.5, 0.3761)}):Play() end)
  task.delay(1.2274, function() local x = find(h, "Jaw0Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(1.2274, function() local x = find(h, "Jaw0Glow"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.0128, 1.7599, -15.65, 0.4366, 0.0044, -0.8996, 0.4481, 0.866, 0.2218, 0.7801, -0.5, 0.3761) or CFrame.new(-0.0128, 1.7599, -15.65, 0.4366, 0.0044, -0.8996, 0.4481, 0.866, 0.2218, 0.7801, -0.5, 0.3761)}):Play() end)
  task.delay(1.2274, function() local x = find(h, "Jaw3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2274, function() local x = find(h, "Jaw3"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-4.4025, 0.8943, -9.3632, -0.0045, -0.6271, 0.7789, 0.3803, 0.7193, 0.5813, -0.9249, 0.2989, 0.2352) or CFrame.new(-4.4025, 0.8943, -9.3632, -0.0045, -0.6271, 0.7789, 0.3803, 0.7193, 0.5813, -0.9249, 0.2989, 0.2352)}):Play() end)
  task.delay(1.2274, function() local x = find(h, "Jaw6"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2274, function() local x = find(h, "Jaw6"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.2892, 1.6475, -9.0345, -0.5142, 0.3988, 0.7593, 0.4835, 0.866, -0.1275, -0.7084, 0.3016, -0.6382) or CFrame.new(3.2892, 1.6475, -9.0345, -0.5142, 0.3988, 0.7593, 0.4835, 0.866, -0.1275, -0.7084, 0.3016, -0.6382)}):Play() end)
  task.delay(1.2274, function() local x = find(h, "Jaw6Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(1.2274, function() local x = find(h, "Jaw6Glow"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.2892, 1.6475, -9.0345, -0.5142, 0.3988, 0.7593, 0.4835, 0.866, -0.1275, -0.7084, 0.3016, -0.6382) or CFrame.new(3.2892, 1.6475, -9.0345, -0.5142, 0.3988, 0.7593, 0.4835, 0.866, -0.1275, -0.7084, 0.3016, -0.6382)}):Play() end)
  task.delay(1.2334, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(1.2519, function() local x = find(h, "Jaw1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2519, function() local x = find(h, "Jaw1"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.2108, 0.7868, -14.8993, -0.7671, -0.4767, 0.4293, -0.6211, 0.7193, -0.3112, -0.1605, -0.5053, -0.8479) or CFrame.new(-3.2108, 0.7868, -14.8993, -0.7671, -0.4767, 0.4293, -0.6211, 0.7193, -0.3112, -0.1605, -0.5053, -0.8479)}):Play() end)
  task.delay(1.2519, function() local x = find(h, "Jaw4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2519, function() local x = find(h, "Jaw4"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.303, 1.745, -7.5958, 0.9505, -0.1394, 0.2778, 0.253, 0.866, -0.4312, -0.1804, 0.4802, 0.8584) or CFrame.new(-1.303, 1.745, -7.5958, 0.9505, -0.1394, 0.2778, 0.253, 0.866, -0.4312, -0.1804, 0.4802, 0.8584)}):Play() end)
  task.delay(1.2519, function() local x = find(h, "Jaw4Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(1.2519, function() local x = find(h, "Jaw4Glow"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.303, 1.745, -7.5958, 0.9505, -0.1394, 0.2778, 0.253, 0.866, -0.4312, -0.1804, 0.4802, 0.8584) or CFrame.new(-1.303, 1.745, -7.5958, 0.9505, -0.1394, 0.2778, 0.253, 0.866, -0.4312, -0.1804, 0.4802, 0.8584)}):Play() end)
  task.delay(1.2519, function() local x = find(h, "Jaw7"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2519, function() local x = find(h, "Jaw7"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(4.8683, 0.9598, -11.6933, 0.0416, 0.6935, 0.7192, -0.0945, 0.7193, -0.6882, -0.9947, -0.0393, 0.0954) or CFrame.new(4.8683, 0.9598, -11.6933, 0.0416, 0.6935, 0.7192, -0.0945, 0.7193, -0.6882, -0.9947, -0.0393, 0.0954)}):Play() end)
  task.delay(1.2624, function() local x = find(h, "Shut.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2764, function() local x = find(h, "Jaw2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2764, function() local x = find(h, "Jaw2"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.8037, 1.6619, -12.8142, 0.3777, -0.4705, 0.7975, 0.0244, 0.866, 0.4994, -0.9256, -0.1692, 0.3386) or CFrame.new(-3.8037, 1.6619, -12.8142, 0.3777, -0.4705, 0.7975, 0.0244, 0.866, 0.4994, -0.9256, -0.1692, 0.3386)}):Play() end)
  task.delay(1.2764, function() local x = find(h, "Jaw2Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(1.2764, function() local x = find(h, "Jaw2Glow"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.8037, 1.6619, -12.8142, 0.3777, -0.4705, 0.7975, 0.0244, 0.866, 0.4994, -0.9256, -0.1692, 0.3386) or CFrame.new(-3.8037, 1.6619, -12.8142, 0.3777, -0.4705, 0.7975, 0.0244, 0.866, 0.4994, -0.9256, -0.1692, 0.3386)}):Play() end)
  task.delay(1.2764, function() local x = find(h, "Jaw5"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2764, function() local x = find(h, "Jaw5"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.7805, 0.8372, -6.9529, -0.1961, 0.2508, 0.948, 0.6931, 0.7194, -0.047, -0.6937, 0.6478, -0.3148) or CFrame.new(1.7805, 0.8372, -6.9529, -0.1961, 0.2508, 0.948, 0.6931, 0.7194, -0.047, -0.6937, 0.6478, -0.3148)}):Play() end)
  task.delay(1.2764, function() local x = find(h, "Jaw8"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2764, function() local x = find(h, "Jaw8"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.163, 1.8227, -14.2997, -0.7766, 0.3763, -0.5053, 0.4886, 0.866, -0.106, 0.3977, -0.3292, -0.8564) or CFrame.new(3.163, 1.8227, -14.2997, -0.7766, 0.3763, -0.5053, 0.4886, 0.866, -0.106, 0.3977, -0.3292, -0.8564)}):Play() end)
  task.delay(1.2764, function() local x = find(h, "Jaw8Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(1.2764, function() local x = find(h, "Jaw8Glow"); TweenService:Create(x, TweenInfo.new(0.2625, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.163, 1.8227, -14.2997, -0.7766, 0.3763, -0.5053, 0.4886, 0.866, -0.106, 0.3977, -0.3292, -0.8564) or CFrame.new(3.163, 1.8227, -14.2997, -0.7766, 0.3763, -0.5053, 0.4886, 0.866, -0.106, 0.3977, -0.3292, -0.8564)}):Play() end)
  task.delay(1.2799, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.2799, function() local x = find(h, "Twist1"); local P = {Vector3.new(-1.3, 0.4, -7.929), Vector3.new(-2.006, 0.602, -8.29), Vector3.new(-2.62, 0.805, -8.787), Vector3.new(-3.115, 1.007, -9.399), Vector3.new(-3.47, 1.21, -10.098), Vector3.new(-3.672, 1.412, -10.853), Vector3.new(-3.712, 1.614, -11.63), Vector3.new(-3.59, 1.817, -12.395), Vector3.new(-3.313, 2.019, -13.116), Vector3.new(-2.893, 2.221, -13.76), Vector3.new(-2.351, 2.424, -14.302), Vector3.new(-1.71, 2.626, -14.716), Vector3.new(-1, 2.829, -14.988), Vector3.new(-0.252, 3.031, -15.105), Vector3.new(0.501, 3.233, -15.065), Vector3.new(1.226, 3.436, -14.869), Vector3.new(1.893, 3.638, -14.529), Vector3.new(2.471, 3.84, -14.059), Vector3.new(2.937, 4.043, -13.481), Vector3.new(3.272, 4.245, -12.822), Vector3.new(3.461, 4.448, -12.11), Vector3.new(3.498, 4.65, -11.378), Vector3.new(3.382, 4.852, -10.657), Vector3.new(3.12, 5.055, -9.978), Vector3.new(2.724, 5.257, -9.372), Vector3.new(2.213, 5.46, -8.863), Vector3.new(1.61, 5.662, -8.473), Vector3.new(0.941, 5.864, -8.218), Vector3.new(0.237, 6.067, -8.108), Vector3.new(-0.471, 6.269, -8.147), Vector3.new(-1.153, 6.471, -8.332), Vector3.new(-1.779, 6.674, -8.653), Vector3.new(-2.322, 6.876, -9.095), Vector3.new(-2.76, 7.079, -9.639), Vector3.new(-3.073, 7.281, -10.258), Vector3.new(-3.25, 7.483, -10.927), Vector3.new(-3.284, 7.686, -11.615), Vector3.new(-3.174, 7.888, -12.291), Vector3.new(-2.928, 8.09, -12.928), Vector3.new(-2.555, 8.293, -13.497), Vector3.new(-2.075, 8.495, -13.973), Vector3.new(-1.509, 8.698, -14.338), Vector3.new(-0.882, 8.9, -14.576)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.05, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.2799, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.2799, function() local x = find(h, "Twist3"); local P = {Vector3.new(1.3, 0.4, -15.071), Vector3.new(2.006, 0.602, -14.71), Vector3.new(2.62, 0.805, -14.213), Vector3.new(3.115, 1.007, -13.601), Vector3.new(3.47, 1.21, -12.902), Vector3.new(3.672, 1.412, -12.147), Vector3.new(3.712, 1.614, -11.37), Vector3.new(3.59, 1.817, -10.605), Vector3.new(3.313, 2.019, -9.884), Vector3.new(2.893, 2.221, -9.24), Vector3.new(2.351, 2.424, -8.698), Vector3.new(1.71, 2.626, -8.284), Vector3.new(1, 2.829, -8.012), Vector3.new(0.252, 3.031, -7.895), Vector3.new(-0.501, 3.233, -7.935), Vector3.new(-1.226, 3.436, -8.131), Vector3.new(-1.893, 3.638, -8.471), Vector3.new(-2.471, 3.84, -8.941), Vector3.new(-2.937, 4.043, -9.519), Vector3.new(-3.272, 4.245, -10.178), Vector3.new(-3.461, 4.448, -10.89), Vector3.new(-3.498, 4.65, -11.622), Vector3.new(-3.382, 4.852, -12.343), Vector3.new(-3.12, 5.055, -13.022), Vector3.new(-2.724, 5.257, -13.628), Vector3.new(-2.213, 5.46, -14.137), Vector3.new(-1.61, 5.662, -14.527), Vector3.new(-0.941, 5.864, -14.782), Vector3.new(-0.237, 6.067, -14.892), Vector3.new(0.471, 6.269, -14.853), Vector3.new(1.153, 6.471, -14.668), Vector3.new(1.779, 6.674, -14.347), Vector3.new(2.322, 6.876, -13.905), Vector3.new(2.76, 7.079, -13.361), Vector3.new(3.073, 7.281, -12.742), Vector3.new(3.25, 7.483, -12.073), Vector3.new(3.284, 7.686, -11.385), Vector3.new(3.174, 7.888, -10.709), Vector3.new(2.928, 8.09, -10.072), Vector3.new(2.555, 8.293, -9.503), Vector3.new(2.075, 8.495, -9.027), Vector3.new(1.509, 8.698, -8.662), Vector3.new(0.882, 8.9, -8.424)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.05, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.2799, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.2799, function() local x = find(h, "Fog.Fog"); if not x then return end; x.Rate = 12.05 end)
  task.delay(1.2799, function() local x = find(h, "Fog.Fog"); if not x then return end; x.Enabled = true task.delay(2.5025, function() local x = find(h, "Fog.Fog"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2799, function() local x = find(h, "Lamp2.L"); TweenService:Create(x, TweenInfo.new(2.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.2974, function() local x = find(h, "Sign1"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(1.2974, function() local x = find(h, "Sign1"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(10.2, 0.05, 10.2)}):Play() end)
  task.delay(1.3499, function() local x = find(h, "Wave.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3849, function() local x = find(h, "Sign2"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(1.3849, function() local x = find(h, "Sign2"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(20.4, 0.05, 20.4)}):Play() end)
  task.delay(1.4549, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Rate = 24.09 end)
  task.delay(1.4549, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = true task.delay(2.6775, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.4549, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Rate = 6.02 end)
  task.delay(1.4549, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = true task.delay(2.6775, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.4549, function() local x = find(h, "Shine.Star"); if not x then return end; x.Rate = 9.79 end)
  task.delay(1.4549, function() local x = find(h, "Shine.Star"); if not x then return end; x.Enabled = true task.delay(2.1525, function() local x = find(h, "Shine.Star"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2424, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.2424, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.3299, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.3299, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.3824, function() local x = find(h, "Ring0"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.3824, function() local x = find(h, "Ring0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.3824, function() local x = find(h, "Ring3"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.3824, function() local x = find(h, "Ring6"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.3824, function() local x = find(h, "Ring6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4174, function() local x = find(h, "Block"); TweenService:Create(x, TweenInfo.new(0.0525, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.05, 3.4284, -11.5, 0.9131, -0.0287, 0.4067, 0.0413, 0.9989, -0.0223, -0.4056, 0.0372, 0.9133) or CFrame.new(0.05, 3.4284, -11.5, 0.9131, -0.0287, 0.4067, 0.0413, 0.9989, -0.0223, -0.4056, 0.0372, 0.9133)}):Play() end)
  task.delay(2.4174, function() local x = find(h, "Crumb.Bit"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4174, function() if h.screen == false then return end; camfx("shake", {amp = 0.08, freq = 30, time = 0.112}) end)
  task.delay(2.4174, function() local x = find(h, "Block.Look"); TweenService:Create(x, TweenInfo.new(0.105, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {EmissiveStrength = 0.6}):Play() end)
  task.delay(2.4262, function() local x = find(h, "Ring1"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4262, function() local x = find(h, "Ring4"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4262, function() local x = find(h, "Ring4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4262, function() local x = find(h, "Ring7"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4699, function() local x = find(h, "Ring2"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4699, function() local x = find(h, "Ring2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4699, function() local x = find(h, "Ring5"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4699, function() local x = find(h, "Block"); TweenService:Create(x, TweenInfo.new(0.0525, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.05, 3.4284, -11.5, 0.9131, 0.0287, 0.4067, -0.0413, 0.9989, 0.0223, -0.4056, -0.0372, 0.9133) or CFrame.new(-0.05, 3.4284, -11.5, 0.9131, 0.0287, 0.4067, -0.0413, 0.9989, 0.0223, -0.4056, -0.0372, 0.9133)}):Play() end)
  task.delay(2.5224, function() local x = find(h, "Block"); TweenService:Create(x, TweenInfo.new(0.0525, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.03, 3.4284, -11.5, 0.9134, -0.0172, 0.4067, 0.0248, 0.9996, -0.0134, -0.4063, 0.0223, 0.9134) or CFrame.new(0.03, 3.4284, -11.5, 0.9134, -0.0172, 0.4067, 0.0248, 0.9996, -0.0134, -0.4063, 0.0223, 0.9134)}):Play() end)
  task.delay(2.5749, function() local x = find(h, "Block"); TweenService:Create(x, TweenInfo.new(0.0525, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3.4284, -11.5, 0.9135, 0, 0.4067, 0, 1, 0, -0.4067, 0, 0.9135) or CFrame.new(0, 3.4284, -11.5, 0.9135, 0, 0.4067, 0, 1, 0, -0.4067, 0, 0.9135)}):Play() end)
  task.delay(2.9424, function() local x = find(h, "Block"); TweenService:Create(x, TweenInfo.new(0.0525, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.1, 3.4284, -11.5, 0.9117, -0.0574, 0.4067, 0.0825, 0.9956, -0.0446, -0.4024, 0.0743, 0.9125) or CFrame.new(0.1, 3.4284, -11.5, 0.9117, -0.0574, 0.4067, 0.0825, 0.9956, -0.0446, -0.4024, 0.0743, 0.9125)}):Play() end)
  task.delay(2.9424, function() local x = find(h, "Crumb.Bit"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9424, function() if h.screen == false then return end; camfx("shake", {amp = 0.13, freq = 30, time = 0.112}) end)
  task.delay(2.9424, function() local x = find(h, "Block.Look"); TweenService:Create(x, TweenInfo.new(0.105, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {EmissiveStrength = 1.1}):Play() end)
  task.delay(2.9949, function() local x = find(h, "Block"); TweenService:Create(x, TweenInfo.new(0.0525, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.1, 3.4284, -11.5, 0.9117, 0.0574, 0.4067, -0.0825, 0.9956, 0.0446, -0.4024, -0.0743, 0.9125) or CFrame.new(-0.1, 3.4284, -11.5, 0.9117, 0.0574, 0.4067, -0.0825, 0.9956, 0.0446, -0.4024, -0.0743, 0.9125)}):Play() end)
  task.delay(3.0474, function() local x = find(h, "Block"); TweenService:Create(x, TweenInfo.new(0.0525, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.06, 3.4284, -11.5, 0.9129, -0.0344, 0.4067, 0.0496, 0.9984, -0.0268, -0.4052, 0.0446, 0.9132) or CFrame.new(0.06, 3.4284, -11.5, 0.9129, -0.0344, 0.4067, 0.0496, 0.9984, -0.0268, -0.4052, 0.0446, 0.9132)}):Play() end)
  task.delay(3.0999, function() local x = find(h, "Block"); TweenService:Create(x, TweenInfo.new(0.0525, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3.4284, -11.5, 0.9135, 0, 0.4067, 0, 1, 0, -0.4067, 0, 0.9135) or CFrame.new(0, 3.4284, -11.5, 0.9135, 0, 0.4067, 0, 1, 0, -0.4067, 0, 0.9135)}):Play() end)
  task.delay(3.2574, function() local x = find(h, "Crack0"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.3449, function() local x = find(h, "Crack1"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.3974, function() local x = find(h, "Edge1L"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.3974, function() local x = find(h, "Edge1R"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.3974, function() local x = find(h, "Block"); TweenService:Create(x, TweenInfo.new(0.0525, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.15, 3.4284, -11.5, 0.9095, -0.086, 0.4067, 0.1235, 0.9901, -0.0669, -0.397, 0.1111, 0.9111) or CFrame.new(0.15, 3.4284, -11.5, 0.9095, -0.086, 0.4067, 0.1235, 0.9901, -0.0669, -0.397, 0.1111, 0.9111)}):Play() end)
  task.delay(3.3974, function() local x = find(h, "Crumb.Bit"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3974, function() if h.screen == false then return end; camfx("shake", {amp = 0.18, freq = 30, time = 0.112}) end)
  task.delay(3.3974, function() local x = find(h, "Block.Look"); TweenService:Create(x, TweenInfo.new(0.105, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {EmissiveStrength = 1.6}):Play() end)
  task.delay(3.4324, function() local x = find(h, "Crack2"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.4499, function() local x = find(h, "Edge2L"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.4499, function() local x = find(h, "Edge2R"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.4499, function() local x = find(h, "Block"); TweenService:Create(x, TweenInfo.new(0.0525, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.15, 3.4284, -11.5, 0.9095, 0.086, 0.4067, -0.1235, 0.9901, 0.0669, -0.397, -0.1111, 0.9111) or CFrame.new(-0.15, 3.4284, -11.5, 0.9095, 0.086, 0.4067, -0.1235, 0.9901, 0.0669, -0.397, -0.1111, 0.9111)}):Play() end)
  task.delay(3.5024, function() local x = find(h, "Edge3L"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.5024, function() local x = find(h, "Edge3R"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.5024, function() local x = find(h, "Block"); TweenService:Create(x, TweenInfo.new(0.0525, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.09, 3.4284, -11.5, 0.9121, -0.0516, 0.4067, 0.0743, 0.9964, -0.0402, -0.4032, 0.0669, 0.9127) or CFrame.new(0.09, 3.4284, -11.5, 0.9121, -0.0516, 0.4067, 0.0743, 0.9964, -0.0402, -0.4032, 0.0669, 0.9127)}):Play() end)
  task.delay(3.5199, function() local x = find(h, "Crack3"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.5374, function() local x = find(h, "Break.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.5549, function() local x = find(h, "Edge4L"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.5549, function() local x = find(h, "Edge4R"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.5549, function() local x = find(h, "Block"); TweenService:Create(x, TweenInfo.new(0.0525, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3.4284, -11.5, 0.9135, 0, 0.4067, 0, 1, 0, -0.4067, 0, 0.9135) or CFrame.new(0, 3.4284, -11.5, 0.9135, 0, 0.4067, 0, 1, 0, -0.4067, 0, 0.9135)}):Play() end)
  task.delay(3.6074, function() local x = find(h, "Crack4"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.6074, function() local x = find(h, "Edge5L"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.6074, function() local x = find(h, "Edge5R"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.6599, function() local x = find(h, "Edge6L"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.6599, function() local x = find(h, "Edge6R"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.6949, function() local x = find(h, "Crack5"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.7124, function() local x = find(h, "Edge7L"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.7124, function() local x = find(h, "Edge7R"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.7649, function() local x = find(h, "Edge8L"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.7649, function() local x = find(h, "Edge8R"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.7824, function() local x = find(h, "Crack6"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.7824, function() local x = find(h, "Jaw0"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.7824, function() local x = find(h, "Jaw0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.7824, function() local x = find(h, "Jaw3"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.7824, function() local x = find(h, "Jaw6"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.7824, function() local x = find(h, "Jaw6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.7824, function() local x = find(h, "Block"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.7824, function() local x = find(h, "Free.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7824, function() local x = find(h, "Free.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7824, function() local x = find(h, "Free.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7824, function() local x = find(h, "Free.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7824, function() local x = find(h, "Free.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(24) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7824, function() local x = find(h, "FreeSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(24) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7824, function() local x = find(h, "Break.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(60) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7824, function() local x = find(h, "Break.Powder"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7824, function() local x = find(h, "Last.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7824, function() local x = find(h, "Last.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7824, function() if h.screen == false then return end; camfx("shake", {amp = 0.3, freq = 24, time = 0.35}) end)
  task.delay(3.8174, function() local x = find(h, "LastSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.8262, function() local x = find(h, "Jaw1"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8262, function() local x = find(h, "Jaw4"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8262, function() local x = find(h, "Jaw4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8262, function() local x = find(h, "Jaw7"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8349, function() local x = find(h, "FreeSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(24) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.8699, function() local x = find(h, "Crack7"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.8699, function() local x = find(h, "Jaw2"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8699, function() local x = find(h, "Jaw2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8699, function() local x = find(h, "Jaw5"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8699, function() local x = find(h, "Jaw8"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8699, function() local x = find(h, "Jaw8Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8699, function() local x = find(h, "Free.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9574, function() local x = find(h, "Stand0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.9574, function() local x = find(h, "Stand1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.9574, function() local x = find(h, "Stand2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.9574, function() local x = find(h, "Crack8"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.1982, function() local x = find(h, "BreakBit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.1982, function() toss(h, "BreakBit0", Vector3.new(7.97, 16.89, -10.03), Vector3.new(-1.487, 3.114, 6.909)) end)
  task.delay(4.2056, function() local x = find(h, "BreakBit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.2056, function() toss(h, "BreakBit2", Vector3.new(1.98, 22.06, 16.5), Vector3.new(3.004, -0.539, 0.424)) end)
  task.delay(4.2199, function() local x = find(h, "Sign0"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.2199, function() local x = find(h, "Sign1"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.2199, function() local x = find(h, "Sign2"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.3351, function() local x = find(h, "BreakBit5"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.3351, function() toss(h, "BreakBit5", Vector3.new(7.5, 24.09, 5.74), Vector3.new(-1.076, 3.029, -6.536)) end)
  task.delay(4.3647, function() local x = find(h, "BreakBit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.3647, function() toss(h, "BreakBit3", Vector3.new(11.71, 15.19, -1.95), Vector3.new(2.787, -4.663, 5.696)) end)
  task.delay(4.4023, function() local x = find(h, "BreakBit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.4023, function() toss(h, "BreakBit1", Vector3.new(2.03, 10.38, -12.44), Vector3.new(-2.441, -5.073, 0.143)) end)
  task.delay(4.8561, function() local x = find(h, "BreakBit8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0308, 0.0479, 0.0237)}):Play() end)
  task.delay(4.8578, function() local x = find(h, "BreakBit6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0387, 0.0521, 0.0358)}):Play() end)
  task.delay(4.8844, function() local x = find(h, "BreakBit8"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.8844, function() toss(h, "BreakBit8", Vector3.new(-13.04, 10.29, -0.75), Vector3.new(0.809, -5.019, -6.189)) end)
  task.delay(4.8862, function() local x = find(h, "BreakBit12"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0318, 0.0429, 0.0294)}):Play() end)
  task.delay(5.0015, function() local x = find(h, "BreakBit10"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.0015, function() toss(h, "BreakBit10", Vector3.new(-11.95, 14.96, 2.49), Vector3.new(1.979, -4.015, 5.677)) end)
  task.delay(5.0202, function() local x = find(h, "BreakBit3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0726, 0.0978, 0.0671)}):Play() end)
  task.delay(5.0540, function() local x = find(h, "BreakBit7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0388, 0.0624, 0.0351)}):Play() end)
  task.delay(5.0862, function() local x = find(h, "BreakBit5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0343, 0.0533, 0.0264)}):Play() end)
  task.delay(5.0930, function() local x = find(h, "BreakBit11"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0552, 0.0858, 0.0425)}):Play() end)
  task.delay(5.1453, function() local x = find(h, "BreakBit11"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.1453, function() toss(h, "BreakBit11", Vector3.new(10.08, 24.74, 3.46), Vector3.new(1.543, -2.938, 6.751)) end)
  task.delay(5.1754, function() local x = find(h, "BreakBit2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0531, 0.0825, 0.0409)}):Play() end)
  task.delay(5.2008, function() local x = find(h, "BreakBit9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0382, 0.0515, 0.0353)}):Play() end)
  task.delay(5.3280, function() local x = find(h, "BreakBit12"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.3280, function() toss(h, "BreakBit12", Vector3.new(-0.81, 11.18, -9.05), Vector3.new(-3.011, -1.775, 6.078)) end)
  task.delay(5.3765, function() local x = find(h, "BreakBit13"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0542, 0.0872, 0.0491)}):Play() end)
  task.delay(5.4210, function() local x = find(h, "BreakBit9"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.4210, function() toss(h, "BreakBit9", Vector3.new(-12.91, 22.8, -0.06), Vector3.new(2.925, -3.398, -1.075)) end)
  task.delay(5.4651, function() local x = find(h, "BreakBit13"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.4651, function() toss(h, "BreakBit13", Vector3.new(-7.51, 25.35, 13.56), Vector3.new(2.690, -6.637, 2.222)) end)
  task.delay(5.4679, function() local x = find(h, "BreakBit4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0601, 0.0967, 0.0545)}):Play() end)
  task.delay(5.4971, function() local x = find(h, "BreakBit0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.074, 0.0997, 0.0684)}):Play() end)
  task.delay(5.5067, function() local x = find(h, "BreakBit10"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.026, 0.0419, 0.0236)}):Play() end)
  task.delay(5.5316, function() local x = find(h, "BreakBit1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0463, 0.0745, 0.042)}):Play() end)
  task.delay(5.5977, function() local x = find(h, "BreakBit6"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.5977, function() toss(h, "BreakBit6", Vector3.new(-7.37, 16.17, 4.87), Vector3.new(-6.379, 6.842, -4.867)) end)
  task.delay(6.0464, function() local x = find(h, "BreakBit7"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.0464, function() toss(h, "BreakBit7", Vector3.new(8.41, 21.29, 11.88), Vector3.new(-0.380, -3.832, 2.246)) end)
  task.delay(6.2347, function() local x = find(h, "BreakBit4"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.2347, function() toss(h, "BreakBit4", Vector3.new(-11.7, 19.97, 3.17), Vector3.new(-5.929, 4.474, 3.155)) end)
  task.delay(6.7574, function() local x = find(h, "BreakBit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7574, function() local x = find(h, "BreakBit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7574, function() local x = find(h, "BreakBit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7574, function() local x = find(h, "BreakBit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7574, function() local x = find(h, "BreakBit4"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7574, function() local x = find(h, "BreakBit5"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7574, function() local x = find(h, "BreakBit6"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7574, function() local x = find(h, "BreakBit7"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7574, function() local x = find(h, "BreakBit8"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7574, function() local x = find(h, "BreakBit9"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7574, function() local x = find(h, "BreakBit10"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7574, function() local x = find(h, "BreakBit11"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7574, function() local x = find(h, "BreakBit12"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7574, function() local x = find(h, "BreakBit13"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.39 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M