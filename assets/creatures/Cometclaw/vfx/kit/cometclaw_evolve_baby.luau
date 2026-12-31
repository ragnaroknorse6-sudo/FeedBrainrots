-- EvolveEggToBaby: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "EvolveEggToBaby", DURATION = 5.800000000000001}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:cc_flake", "sim:cc_frost", "sim:cc_frost__em", "sim:cc_ice", "sim:cc_ice__em", "sim:cc_sign", "sim:cc_sign__em", "sim:cc_splinter_2x2", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_paint_4x4", "sim:smoke_cel_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:cc_chunk_0", "sim:cc_chunk_1", "sim:cc_chunk_2", "sim:cc_spike_0", "sim:cc_spike_1", "sim:cc_spike_2", "sim:cc_spike_3", "sim:dome", "sim:plane"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[EvolveEggToBaby] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[EvolveEggToBaby] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[EvolveEggToBaby] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[EvolveEggToBaby] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[EvolveEggToBaby] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  soft(I[1], "Size", Vector3.new(1.2, 0.05, 1.2))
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
  soft(I[3], "Size", Vector3.new(0.888, 0.05, 0.888))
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
  soft(I[5], "Size", Vector3.new(0.576, 0.05, 0.576))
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
  soft(I[7], "Size", Vector3.new(1.38, 0.05, 1.38))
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
  I[9] = Instance.new("Part"); I[9].Name = "Knock0"
  I[9]:SetAttribute("SimPath", "Knock0")
  soft(I[9], "CFrame", CFrame.new(0.7, 1.7, -1.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[9], "Size", Vector3.new(0.66, 0.66, 0.66))
  soft(I[9], "Transparency", 1)
  soft(I[9], "Shape", Enum.PartType.Ball)
  I[9].Anchored = true; I[9].CanCollide = false; I[9].CanQuery = false; I[9].CanTouch = false; I[9].CastShadow = false
  I[9].Parent = folder
  I[10] = Instance.new("ParticleEmitter"); I[10].Name = "Puff"
  I[10]:SetAttribute("SimPath", "Knock0.Puff")
  soft(I[10], "Acceleration", Vector3.new(0, 1.8, 0))
  soft(I[10], "Brightness", 4.5)
  soft(I[10], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[10], "Drag", 4)
  soft(I[10], "Enabled", true)
  soft(I[10], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[10], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[10], "FlipbookBlendFrames", false)
  soft(I[10], "Lifetime", NumberRange.new(0.45, 0.8))
  soft(I[10], "LightInfluence", 0)
  soft(I[10], "Rate", 0)
  soft(I[10], "RotSpeed", NumberRange.new(-70, 70))
  soft(I[10], "Rotation", NumberRange.new(0, 360))
  soft(I[10], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[10], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.22, 0), NumberSequenceKeypoint.new(0.25, 0.825, 0.2475), NumberSequenceKeypoint.new(0.6, 0.66, 0.165), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[10], "Speed", NumberRange.new(3.85, 9.35))
  I[10].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[10], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[10].Rate = 0
  I[10].Parent = I[9]
  I[11] = Instance.new("ParticleEmitter"); I[11].Name = "Ball"
  I[11]:SetAttribute("SimPath", "Knock0.Ball")
  soft(I[11], "Acceleration", Vector3.new(0, -45, 0))
  soft(I[11], "Brightness", 7)
  soft(I[11], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[11], "Drag", 1.5)
  soft(I[11], "Enabled", true)
  soft(I[11], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[11], "LightInfluence", 0)
  soft(I[11], "Rate", 0)
  soft(I[11], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[11], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2063, 0.0825), NumberSequenceKeypoint.new(0.8, 0.165, 0.055), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[11], "Speed", NumberRange.new(6.6, 16.5))
  I[11].Texture = tex(assets, "sim:glow_falloff")
  soft(I[11], "ZOffset", 1)
  I[11].Rate = 0
  I[11].Parent = I[9]
  I[12] = Instance.new("Part"); I[12].Name = "Bang0"
  I[12]:SetAttribute("SimPath", "Bang0")
  soft(I[12], "CFrame", CFrame.new(0.8, 1.8, -1.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[12], "Size", Vector3.new(1, 1, 1))
  soft(I[12], "Transparency", 1)
  I[12].Anchored = true; I[12].CanCollide = false; I[12].CanQuery = false; I[12].CanTouch = false; I[12].CastShadow = false
  I[12].Parent = folder
  I[13] = Instance.new("Attachment"); I[13].Name = "A"
  I[13]:SetAttribute("SimPath", "Bang0.A")
  soft(I[13], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[13].Parent = I[12]
  I[14] = Instance.new("ParticleEmitter"); I[14].Name = "S0"
  I[14]:SetAttribute("SimPath", "Bang0.A.S0")
  soft(I[14], "Brightness", 9)
  soft(I[14], "Enabled", true)
  soft(I[14], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[14], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[14], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[14], "LightInfluence", 0)
  soft(I[14], "Rate", 0)
  soft(I[14], "RotSpeed", NumberRange.new(60, 60))
  soft(I[14], "Rotation", NumberRange.new(8, 8))
  soft(I[14], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.315, 0), NumberSequenceKeypoint.new(0.18, 1.2075, 0), NumberSequenceKeypoint.new(0.35, 1.05, 0), NumberSequenceKeypoint.new(0.8, 0.9975, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[14], "Speed", NumberRange.new(0, 0))
  I[14].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[14], "ZOffset", 5)
  I[14].Rate = 0
  I[14].Parent = I[13]
  I[15] = Instance.new("ParticleEmitter"); I[15].Name = "S1"
  I[15]:SetAttribute("SimPath", "Bang0.A.S1")
  soft(I[15], "Brightness", 7)
  soft(I[15], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[15], "Enabled", true)
  soft(I[15], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[15], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[15], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[15], "LightInfluence", 0)
  soft(I[15], "Rate", 0)
  soft(I[15], "RotSpeed", NumberRange.new(60, 60))
  soft(I[15], "Rotation", NumberRange.new(26, 26))
  soft(I[15], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4662, 0), NumberSequenceKeypoint.new(0.18, 1.7871, 0), NumberSequenceKeypoint.new(0.35, 1.554, 0), NumberSequenceKeypoint.new(0.8, 1.4763, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[15], "Speed", NumberRange.new(0, 0))
  I[15].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[15], "ZOffset", 4)
  I[15].Rate = 0
  I[15].Parent = I[13]
  I[16] = Instance.new("ParticleEmitter"); I[16].Name = "S2"
  I[16]:SetAttribute("SimPath", "Bang0.A.S2")
  soft(I[16], "Brightness", 4)
  soft(I[16], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.03, 0.09, 0.45))}))
  soft(I[16], "Enabled", true)
  soft(I[16], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[16], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[16], "Lifetime", NumberRange.new(0.38, 0.38))
  soft(I[16], "LightInfluence", 0)
  soft(I[16], "Rate", 0)
  soft(I[16], "RotSpeed", NumberRange.new(60, 60))
  soft(I[16], "Rotation", NumberRange.new(44, 44))
  soft(I[16], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.567, 0), NumberSequenceKeypoint.new(0.18, 2.1735, 0), NumberSequenceKeypoint.new(0.35, 1.89, 0), NumberSequenceKeypoint.new(0.8, 1.7955, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[16], "Speed", NumberRange.new(0, 0))
  I[16].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[16], "ZOffset", 3)
  I[16].Rate = 0
  I[16].Parent = I[13]
  I[17] = Instance.new("Part"); I[17].Name = "Ring0"
  I[17]:SetAttribute("SimPath", "Ring0")
  soft(I[17], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[17], "Size", Vector3.new(1.08, 0.1, 1.08))
  soft(I[17], "Transparency", 1)
  I[17].Anchored = true; I[17].CanCollide = false; I[17].CanQuery = false; I[17].CanTouch = false; I[17].CastShadow = false
  I[17].Parent = folder
  I[18] = Instance.new("Attachment"); I[18].Name = "A"
  I[18]:SetAttribute("SimPath", "Ring0.A")
  soft(I[18], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[18].Parent = I[17]
  I[19] = Instance.new("ParticleEmitter"); I[19].Name = "Ring0"
  I[19]:SetAttribute("SimPath", "Ring0.A.Ring0")
  soft(I[19], "Brightness", 5)
  soft(I[19], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[19], "Enabled", true)
  soft(I[19], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[19], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[19], "FlipbookBlendFrames", false)
  soft(I[19], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[19], "LightEmission", 0.2)
  soft(I[19], "LightInfluence", 0)
  soft(I[19], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[19], "Rate", 0)
  soft(I[19], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[19], "Speed", NumberRange.new(0.01, 0.01))
  I[19].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[19], "ZOffset", 0.3)
  I[19].Rate = 0
  I[19].Parent = I[18]
  I[20] = Instance.new("ParticleEmitter"); I[20].Name = "Race"
  I[20]:SetAttribute("SimPath", "Ring0.Race")
  soft(I[20], "Brightness", 4)
  soft(I[20], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[20], "Drag", 5)
  soft(I[20], "Enabled", true)
  soft(I[20], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[20], "LightEmission", 0.6)
  soft(I[20], "LightInfluence", 0)
  soft(I[20], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[20], "Rate", 0)
  soft(I[20], "Rotation", NumberRange.new(90, 90))
  soft(I[20], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[20], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[20], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.576, 0.216), NumberSequenceKeypoint.new(0.5, 0.432, 0.144), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[20], "Speed", NumberRange.new(10.8, 23.76))
  soft(I[20], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[20].Texture = tex(assets, "sim:spark_needle")
  I[20].Rate = 0
  I[20].Parent = I[17]
  I[21] = Instance.new("Part"); I[21].Name = "Climb00"
  I[21]:SetAttribute("SimPath", "Climb00")
  soft(I[21], "CFrame", CFrame.new(1.879, 0.2, 0.684, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[21], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[21], "Transparency", 1)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = Instance.new("Attachment"); I[22].Name = "T0"
  I[22]:SetAttribute("SimPath", "Climb00.T0")
  soft(I[22], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[22].Parent = I[21]
  I[23] = Instance.new("Attachment"); I[23].Name = "T1"
  I[23]:SetAttribute("SimPath", "Climb00.T1")
  soft(I[23], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[23].Parent = I[21]
  I[24] = Instance.new("Trail"); I[24].Name = "Trail"
  I[24]:SetAttribute("SimPath", "Climb00.Trail")
  soft(I[24], "Brightness", 4)
  soft(I[24], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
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
  I[25] = Instance.new("Part"); I[25].Name = "Climb01"
  I[25]:SetAttribute("SimPath", "Climb01")
  soft(I[25], "CFrame", CFrame.new(-1.532, 0.2, 1.286, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[25], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[25], "Transparency", 1)
  I[25].Anchored = true; I[25].CanCollide = false; I[25].CanQuery = false; I[25].CanTouch = false; I[25].CastShadow = false
  I[25].Parent = folder
  I[26] = Instance.new("Attachment"); I[26].Name = "T0"
  I[26]:SetAttribute("SimPath", "Climb01.T0")
  soft(I[26], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[26].Parent = I[25]
  I[27] = Instance.new("Attachment"); I[27].Name = "T1"
  I[27]:SetAttribute("SimPath", "Climb01.T1")
  soft(I[27], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[27].Parent = I[25]
  I[28] = Instance.new("Trail"); I[28].Name = "Trail"
  I[28]:SetAttribute("SimPath", "Climb01.Trail")
  soft(I[28], "Brightness", 4)
  soft(I[28], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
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
  I[29] = Instance.new("Part"); I[29].Name = "Climb02"
  I[29]:SetAttribute("SimPath", "Climb02")
  soft(I[29], "CFrame", CFrame.new(-0.347, 0.2, -1.97, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[29], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[29], "Transparency", 1)
  I[29].Anchored = true; I[29].CanCollide = false; I[29].CanQuery = false; I[29].CanTouch = false; I[29].CastShadow = false
  I[29].Parent = folder
  I[30] = Instance.new("Attachment"); I[30].Name = "T0"
  I[30]:SetAttribute("SimPath", "Climb02.T0")
  soft(I[30], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[30].Parent = I[29]
  I[31] = Instance.new("Attachment"); I[31].Name = "T1"
  I[31]:SetAttribute("SimPath", "Climb02.T1")
  soft(I[31], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[31].Parent = I[29]
  I[32] = Instance.new("Trail"); I[32].Name = "Trail"
  I[32]:SetAttribute("SimPath", "Climb02.Trail")
  soft(I[32], "Brightness", 4)
  soft(I[32], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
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
  I[33] = meshPart(assets, "sim:cc_spike_0"); I[33].Name = "Sprout00"
  I[33]:SetAttribute("SimPath", "Sprout00")
  soft(I[33], "CFrame", CFrame.new(0.0288, -0.5792, -1.1508, -0.9516, 0, 0.3074, -0.125, 0.9135, -0.387, -0.2808, -0.4067, -0.8693))
  soft(I[33], "Size", Vector3.new(1.077, 1.101, 1.169))
  soft(I[33], "Color", Color3.new(1, 1, 1))
  soft(I[33], "Material", Enum.Material.SmoothPlastic)
  soft(I[33], "Transparency", 1)
  pcall(function() I[33].DoubleSided = true end)
  I[33].Anchored = true; I[33].CanCollide = false; I[33].CanQuery = false; I[33].CanTouch = false; I[33].CastShadow = false
  I[33].Parent = folder
  I[34] = Instance.new("SurfaceAppearance"); I[34].Name = "Look"
  I[34]:SetAttribute("SimPath", "Sprout00.Look")
  soft(I[34], "Color", Color3.new(0.86, 0.93, 1))
  I[34].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[34], tex(assets, "sim:cc_ice__em"))
  soft(I[34], "EmissiveStrength", 0.22)
  soft(I[34], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[34].Parent = I[33]
  I[35] = meshPart(assets, "sim:cc_spike_1"); I[35].Name = "Sprout01"
  I[35]:SetAttribute("SimPath", "Sprout01")
  soft(I[35], "CFrame", CFrame.new(-0.9871, -0.6565, -0.4724, -0.1098, -0.3522, 0.9294, -0.2561, 0.9135, 0.316, -0.9604, -0.2034, -0.1906))
  soft(I[35], "Size", Vector3.new(0.811, 1.262, 0.832))
  soft(I[35], "Color", Color3.new(1, 1, 1))
  soft(I[35], "Material", Enum.Material.SmoothPlastic)
  soft(I[35], "Transparency", 1)
  pcall(function() I[35].DoubleSided = true end)
  I[35].Anchored = true; I[35].CanCollide = false; I[35].CanQuery = false; I[35].CanTouch = false; I[35].CastShadow = false
  I[35].Parent = folder
  I[36] = Instance.new("SurfaceAppearance"); I[36].Name = "Look"
  I[36]:SetAttribute("SimPath", "Sprout01.Look")
  soft(I[36], "Color", Color3.new(0.86, 0.93, 1))
  I[36].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[36], tex(assets, "sim:cc_ice__em"))
  soft(I[36], "EmissiveStrength", 0.22)
  soft(I[36], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[36].Parent = I[35]
  I[37] = meshPart(assets, "sim:cc_spike_2"); I[37].Name = "Sprout02"
  I[37]:SetAttribute("SimPath", "Sprout02")
  soft(I[37], "CFrame", CFrame.new(-0.8966, -0.7408, 0.5508, -0.4466, -0.3522, 0.8225, 0.0269, 0.9135, 0.4058, -0.8943, 0.2034, -0.3985))
  soft(I[37], "Size", Vector3.new(0.85, 1.427, 1.098))
  soft(I[37], "Color", Color3.new(1, 1, 1))
  soft(I[37], "Material", Enum.Material.SmoothPlastic)
  soft(I[37], "Transparency", 1)
  pcall(function() I[37].DoubleSided = true end)
  I[37].Anchored = true; I[37].CanCollide = false; I[37].CanQuery = false; I[37].CanTouch = false; I[37].CastShadow = false
  I[37].Parent = folder
  I[38] = Instance.new("SurfaceAppearance"); I[38].Name = "Look"
  I[38]:SetAttribute("SimPath", "Sprout02.Look")
  soft(I[38], "Color", Color3.new(0.86, 0.93, 1))
  I[38].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[38], tex(assets, "sim:cc_ice__em"))
  soft(I[38], "EmissiveStrength", 0.22)
  soft(I[38], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[38].Parent = I[37]
  I[39] = meshPart(assets, "sim:cc_spike_3"); I[39].Name = "Sprout03"
  I[39]:SetAttribute("SimPath", "Sprout03")
  soft(I[39], "CFrame", CFrame.new(0.0529, -0.5326, 1.0718, -0.7284, 0, -0.6851, -0.2787, 0.9135, 0.2963, 0.6259, 0.4067, -0.6655))
  soft(I[39], "Size", Vector3.new(0.605, 1.08, 0.277))
  soft(I[39], "Color", Color3.new(1, 1, 1))
  soft(I[39], "Material", Enum.Material.SmoothPlastic)
  soft(I[39], "Transparency", 1)
  pcall(function() I[39].DoubleSided = true end)
  I[39].Anchored = true; I[39].CanCollide = false; I[39].CanQuery = false; I[39].CanTouch = false; I[39].CastShadow = false
  I[39].Parent = folder
  I[40] = Instance.new("SurfaceAppearance"); I[40].Name = "Look"
  I[40]:SetAttribute("SimPath", "Sprout03.Look")
  soft(I[40], "Color", Color3.new(0.86, 0.93, 1))
  I[40].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[40], tex(assets, "sim:cc_ice__em"))
  soft(I[40], "EmissiveStrength", 0.22)
  soft(I[40], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[40].Parent = I[39]
  I[41] = meshPart(assets, "sim:cc_spike_0"); I[41].Name = "Sprout04"
  I[41]:SetAttribute("SimPath", "Sprout04")
  soft(I[41], "CFrame", CFrame.new(0.9776, -0.6656, 0.5311, -0.9236, 0.3522, -0.1513, 0.3042, 0.9135, 0.27, 0.2333, 0.2034, -0.9509))
  soft(I[41], "Size", Vector3.new(1.077, 1.266, 1.169))
  soft(I[41], "Color", Color3.new(1, 1, 1))
  soft(I[41], "Material", Enum.Material.SmoothPlastic)
  soft(I[41], "Transparency", 1)
  pcall(function() I[41].DoubleSided = true end)
  I[41].Anchored = true; I[41].CanCollide = false; I[41].CanQuery = false; I[41].CanTouch = false; I[41].CastShadow = false
  I[41].Parent = folder
  I[42] = Instance.new("SurfaceAppearance"); I[42].Name = "Look"
  I[42]:SetAttribute("SimPath", "Sprout04.Look")
  soft(I[42], "Color", Color3.new(0.86, 0.93, 1))
  I[42].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[42], tex(assets, "sim:cc_ice__em"))
  soft(I[42], "EmissiveStrength", 0.22)
  soft(I[42], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[42].Parent = I[41]
  I[43] = meshPart(assets, "sim:cc_spike_1"); I[43].Name = "Sprout05"
  I[43]:SetAttribute("SimPath", "Sprout05")
  soft(I[43], "CFrame", CFrame.new(0.9925, -0.7649, -0.4846, -0.9353, 0.3522, 0.0335, 0.3358, 0.9135, -0.2295, -0.1115, -0.2034, -0.9727))
  soft(I[43], "Size", Vector3.new(0.811, 1.427, 0.832))
  soft(I[43], "Color", Color3.new(1, 1, 1))
  soft(I[43], "Material", Enum.Material.SmoothPlastic)
  soft(I[43], "Transparency", 1)
  pcall(function() I[43].DoubleSided = true end)
  I[43].Anchored = true; I[43].CanCollide = false; I[43].CanQuery = false; I[43].CanTouch = false; I[43].CastShadow = false
  I[43].Parent = folder
  I[44] = Instance.new("SurfaceAppearance"); I[44].Name = "Look"
  I[44]:SetAttribute("SimPath", "Sprout05.Look")
  soft(I[44], "Color", Color3.new(0.86, 0.93, 1))
  I[44].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[44], tex(assets, "sim:cc_ice__em"))
  soft(I[44], "EmissiveStrength", 0.22)
  soft(I[44], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[44].Parent = I[43]
  I[45] = Instance.new("Part"); I[45].Name = "Knock1"
  I[45]:SetAttribute("SimPath", "Knock1")
  soft(I[45], "CFrame", CFrame.new(0, 1.7, -1.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[45], "Size", Vector3.new(0.84, 0.84, 0.84))
  soft(I[45], "Transparency", 1)
  soft(I[45], "Shape", Enum.PartType.Ball)
  I[45].Anchored = true; I[45].CanCollide = false; I[45].CanQuery = false; I[45].CanTouch = false; I[45].CastShadow = false
  I[45].Parent = folder
  I[46] = Instance.new("ParticleEmitter"); I[46].Name = "Puff"
  I[46]:SetAttribute("SimPath", "Knock1.Puff")
  soft(I[46], "Acceleration", Vector3.new(0, 1.8, 0))
  soft(I[46], "Brightness", 4.5)
  soft(I[46], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[46], "Drag", 4)
  soft(I[46], "Enabled", true)
  soft(I[46], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[46], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[46], "FlipbookBlendFrames", false)
  soft(I[46], "Lifetime", NumberRange.new(0.45, 0.8))
  soft(I[46], "LightInfluence", 0)
  soft(I[46], "Rate", 0)
  soft(I[46], "RotSpeed", NumberRange.new(-70, 70))
  soft(I[46], "Rotation", NumberRange.new(0, 360))
  soft(I[46], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[46], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.28, 0), NumberSequenceKeypoint.new(0.25, 1.05, 0.315), NumberSequenceKeypoint.new(0.6, 0.84, 0.21), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[46], "Speed", NumberRange.new(4.9, 11.9))
  I[46].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[46], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[46].Rate = 0
  I[46].Parent = I[45]
  I[47] = Instance.new("ParticleEmitter"); I[47].Name = "Ball"
  I[47]:SetAttribute("SimPath", "Knock1.Ball")
  soft(I[47], "Acceleration", Vector3.new(0, -45, 0))
  soft(I[47], "Brightness", 7)
  soft(I[47], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[47], "Drag", 1.5)
  soft(I[47], "Enabled", true)
  soft(I[47], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[47], "LightInfluence", 0)
  soft(I[47], "Rate", 0)
  soft(I[47], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[47], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2625, 0.105), NumberSequenceKeypoint.new(0.8, 0.21, 0.07), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[47], "Speed", NumberRange.new(8.4, 21))
  I[47].Texture = tex(assets, "sim:glow_falloff")
  soft(I[47], "ZOffset", 1)
  I[47].Rate = 0
  I[47].Parent = I[45]
  I[48] = Instance.new("Part"); I[48].Name = "Bang1"
  I[48]:SetAttribute("SimPath", "Bang1")
  soft(I[48], "CFrame", CFrame.new(0, 1.8, -1.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[48], "Size", Vector3.new(1, 1, 1))
  soft(I[48], "Transparency", 1)
  I[48].Anchored = true; I[48].CanCollide = false; I[48].CanQuery = false; I[48].CanTouch = false; I[48].CastShadow = false
  I[48].Parent = folder
  I[49] = Instance.new("Attachment"); I[49].Name = "A"
  I[49]:SetAttribute("SimPath", "Bang1.A")
  soft(I[49], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[49].Parent = I[48]
  I[50] = Instance.new("ParticleEmitter"); I[50].Name = "S0"
  I[50]:SetAttribute("SimPath", "Bang1.A.S0")
  soft(I[50], "Brightness", 9)
  soft(I[50], "Enabled", true)
  soft(I[50], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[50], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[50], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[50], "LightInfluence", 0)
  soft(I[50], "Rate", 0)
  soft(I[50], "RotSpeed", NumberRange.new(60, 60))
  soft(I[50], "Rotation", NumberRange.new(8, 8))
  soft(I[50], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.405, 0), NumberSequenceKeypoint.new(0.18, 1.5525, 0), NumberSequenceKeypoint.new(0.35, 1.35, 0), NumberSequenceKeypoint.new(0.8, 1.2825, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[50], "Speed", NumberRange.new(0, 0))
  I[50].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[50], "ZOffset", 5)
  I[50].Rate = 0
  I[50].Parent = I[49]
  I[51] = Instance.new("ParticleEmitter"); I[51].Name = "S1"
  I[51]:SetAttribute("SimPath", "Bang1.A.S1")
  soft(I[51], "Brightness", 7)
  soft(I[51], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[51], "Enabled", true)
  soft(I[51], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[51], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[51], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[51], "LightInfluence", 0)
  soft(I[51], "Rate", 0)
  soft(I[51], "RotSpeed", NumberRange.new(60, 60))
  soft(I[51], "Rotation", NumberRange.new(26, 26))
  soft(I[51], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5994, 0), NumberSequenceKeypoint.new(0.18, 2.2977, 0), NumberSequenceKeypoint.new(0.35, 1.998, 0), NumberSequenceKeypoint.new(0.8, 1.8981, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[51], "Speed", NumberRange.new(0, 0))
  I[51].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[51], "ZOffset", 4)
  I[51].Rate = 0
  I[51].Parent = I[49]
  I[52] = Instance.new("ParticleEmitter"); I[52].Name = "S2"
  I[52]:SetAttribute("SimPath", "Bang1.A.S2")
  soft(I[52], "Brightness", 4)
  soft(I[52], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.03, 0.09, 0.45))}))
  soft(I[52], "Enabled", true)
  soft(I[52], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[52], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[52], "Lifetime", NumberRange.new(0.38, 0.38))
  soft(I[52], "LightInfluence", 0)
  soft(I[52], "Rate", 0)
  soft(I[52], "RotSpeed", NumberRange.new(60, 60))
  soft(I[52], "Rotation", NumberRange.new(44, 44))
  soft(I[52], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.729, 0), NumberSequenceKeypoint.new(0.18, 2.7945, 0), NumberSequenceKeypoint.new(0.35, 2.43, 0), NumberSequenceKeypoint.new(0.8, 2.3085, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[52], "Speed", NumberRange.new(0, 0))
  I[52].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[52], "ZOffset", 3)
  I[52].Rate = 0
  I[52].Parent = I[49]
  I[53] = Instance.new("Part"); I[53].Name = "Ring1"
  I[53]:SetAttribute("SimPath", "Ring1")
  soft(I[53], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[53], "Size", Vector3.new(1.44, 0.1, 1.44))
  soft(I[53], "Transparency", 1)
  I[53].Anchored = true; I[53].CanCollide = false; I[53].CanQuery = false; I[53].CanTouch = false; I[53].CastShadow = false
  I[53].Parent = folder
  I[54] = Instance.new("Attachment"); I[54].Name = "A"
  I[54]:SetAttribute("SimPath", "Ring1.A")
  soft(I[54], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[54].Parent = I[53]
  I[55] = Instance.new("ParticleEmitter"); I[55].Name = "Ring0"
  I[55]:SetAttribute("SimPath", "Ring1.A.Ring0")
  soft(I[55], "Brightness", 5)
  soft(I[55], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[55], "Enabled", true)
  soft(I[55], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[55], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[55], "FlipbookBlendFrames", false)
  soft(I[55], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[55], "LightEmission", 0.2)
  soft(I[55], "LightInfluence", 0)
  soft(I[55], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[55], "Rate", 0)
  soft(I[55], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 6, 0)}))
  soft(I[55], "Speed", NumberRange.new(0.01, 0.01))
  I[55].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[55], "ZOffset", 0.3)
  I[55].Rate = 0
  I[55].Parent = I[54]
  I[56] = Instance.new("ParticleEmitter"); I[56].Name = "Race"
  I[56]:SetAttribute("SimPath", "Ring1.Race")
  soft(I[56], "Brightness", 4)
  soft(I[56], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[56], "Drag", 5)
  soft(I[56], "Enabled", true)
  soft(I[56], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[56], "LightEmission", 0.6)
  soft(I[56], "LightInfluence", 0)
  soft(I[56], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[56], "Rate", 0)
  soft(I[56], "Rotation", NumberRange.new(90, 90))
  soft(I[56], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[56], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[56], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.768, 0.288), NumberSequenceKeypoint.new(0.5, 0.576, 0.192), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[56], "Speed", NumberRange.new(14.4, 31.68))
  soft(I[56], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[56].Texture = tex(assets, "sim:spark_needle")
  I[56].Rate = 0
  I[56].Parent = I[53]
  I[57] = Instance.new("Part"); I[57].Name = "Climb10"
  I[57]:SetAttribute("SimPath", "Climb10")
  soft(I[57], "CFrame", CFrame.new(1.879, 0.2, 0.684, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[57], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[57], "Transparency", 1)
  I[57].Anchored = true; I[57].CanCollide = false; I[57].CanQuery = false; I[57].CanTouch = false; I[57].CastShadow = false
  I[57].Parent = folder
  I[58] = Instance.new("Attachment"); I[58].Name = "T0"
  I[58]:SetAttribute("SimPath", "Climb10.T0")
  soft(I[58], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[58].Parent = I[57]
  I[59] = Instance.new("Attachment"); I[59].Name = "T1"
  I[59]:SetAttribute("SimPath", "Climb10.T1")
  soft(I[59], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[59].Parent = I[57]
  I[60] = Instance.new("Trail"); I[60].Name = "Trail"
  I[60]:SetAttribute("SimPath", "Climb10.Trail")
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
  I[61] = Instance.new("Part"); I[61].Name = "Climb11"
  I[61]:SetAttribute("SimPath", "Climb11")
  soft(I[61], "CFrame", CFrame.new(-1.532, 0.2, 1.286, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[61], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[61], "Transparency", 1)
  I[61].Anchored = true; I[61].CanCollide = false; I[61].CanQuery = false; I[61].CanTouch = false; I[61].CastShadow = false
  I[61].Parent = folder
  I[62] = Instance.new("Attachment"); I[62].Name = "T0"
  I[62]:SetAttribute("SimPath", "Climb11.T0")
  soft(I[62], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[62].Parent = I[61]
  I[63] = Instance.new("Attachment"); I[63].Name = "T1"
  I[63]:SetAttribute("SimPath", "Climb11.T1")
  soft(I[63], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[63].Parent = I[61]
  I[64] = Instance.new("Trail"); I[64].Name = "Trail"
  I[64]:SetAttribute("SimPath", "Climb11.Trail")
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
  I[65] = Instance.new("Part"); I[65].Name = "Climb12"
  I[65]:SetAttribute("SimPath", "Climb12")
  soft(I[65], "CFrame", CFrame.new(-0.347, 0.2, -1.97, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[65], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[65], "Transparency", 1)
  I[65].Anchored = true; I[65].CanCollide = false; I[65].CanQuery = false; I[65].CanTouch = false; I[65].CastShadow = false
  I[65].Parent = folder
  I[66] = Instance.new("Attachment"); I[66].Name = "T0"
  I[66]:SetAttribute("SimPath", "Climb12.T0")
  soft(I[66], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[66].Parent = I[65]
  I[67] = Instance.new("Attachment"); I[67].Name = "T1"
  I[67]:SetAttribute("SimPath", "Climb12.T1")
  soft(I[67], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[67].Parent = I[65]
  I[68] = Instance.new("Trail"); I[68].Name = "Trail"
  I[68]:SetAttribute("SimPath", "Climb12.Trail")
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
  I[69] = meshPart(assets, "sim:cc_spike_1"); I[69].Name = "Sprout10"
  I[69]:SetAttribute("SimPath", "Sprout10")
  soft(I[69], "CFrame", CFrame.new(-0.5729, -0.8251, -1.2673, 0.7537, -0.171, 0.6346, -0.1922, 0.866, 0.4616, -0.6285, -0.4698, 0.6198))
  soft(I[69], "Size", Vector3.new(0.999, 1.647, 1.024))
  soft(I[69], "Color", Color3.new(1, 1, 1))
  soft(I[69], "Material", Enum.Material.SmoothPlastic)
  soft(I[69], "Transparency", 1)
  pcall(function() I[69].DoubleSided = true end)
  I[69].Anchored = true; I[69].CanCollide = false; I[69].CanQuery = false; I[69].CanTouch = false; I[69].CastShadow = false
  I[69].Parent = folder
  I[70] = Instance.new("SurfaceAppearance"); I[70].Name = "Look"
  I[70]:SetAttribute("SimPath", "Sprout10.Look")
  soft(I[70], "Color", Color3.new(0.86, 0.93, 1))
  I[70].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[70], tex(assets, "sim:cc_ice__em"))
  soft(I[70], "EmissiveStrength", 0.22)
  soft(I[70], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[70].Parent = I[69]
  I[71] = meshPart(assets, "sim:cc_spike_2"); I[71].Name = "Sprout11"
  I[71]:SetAttribute("SimPath", "Sprout11")
  soft(I[71], "CFrame", CFrame.new(-1.3269, -0.9124, -0.2662, -0.0977, -0.4924, -0.8649, 0.0441, 0.866, -0.4981, 0.9942, -0.0868, -0.0629))
  soft(I[71], "Size", Vector3.new(1.046, 1.812, 1.351))
  soft(I[71], "Color", Color3.new(1, 1, 1))
  soft(I[71], "Material", Enum.Material.SmoothPlastic)
  soft(I[71], "Transparency", 1)
  pcall(function() I[71].DoubleSided = true end)
  I[71].Anchored = true; I[71].CanCollide = false; I[71].CanQuery = false; I[71].CanTouch = false; I[71].CastShadow = false
  I[71].Parent = folder
  I[72] = Instance.new("SurfaceAppearance"); I[72].Name = "Look"
  I[72]:SetAttribute("SimPath", "Sprout11.Look")
  soft(I[72], "Color", Color3.new(0.86, 0.93, 1))
  I[72].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[72], tex(assets, "sim:cc_ice__em"))
  soft(I[72], "EmissiveStrength", 0.22)
  soft(I[72], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[72].Parent = I[71]
  I[73] = meshPart(assets, "sim:cc_spike_3"); I[73].Name = "Sprout12"
  I[73]:SetAttribute("SimPath", "Sprout12")
  soft(I[73], "CFrame", CFrame.new(-0.7339, -0.9631, 1.0632, -0.6443, -0.3214, 0.694, 0.0964, 0.866, 0.4906, -0.7587, 0.383, -0.527))
  soft(I[73], "Size", Vector3.new(0.744, 1.944, 0.341))
  soft(I[73], "Color", Color3.new(1, 1, 1))
  soft(I[73], "Material", Enum.Material.SmoothPlastic)
  soft(I[73], "Transparency", 1)
  pcall(function() I[73].DoubleSided = true end)
  I[73].Anchored = true; I[73].CanCollide = false; I[73].CanQuery = false; I[73].CanTouch = false; I[73].CastShadow = false
  I[73].Parent = folder
  I[74] = Instance.new("SurfaceAppearance"); I[74].Name = "Look"
  I[74]:SetAttribute("SimPath", "Sprout12.Look")
  soft(I[74], "Color", Color3.new(0.86, 0.93, 1))
  I[74].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[74], tex(assets, "sim:cc_ice__em"))
  soft(I[74], "EmissiveStrength", 0.22)
  soft(I[74], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[74].Parent = I[73]
  I[75] = meshPart(assets, "sim:cc_spike_0"); I[75].Name = "Sprout13"
  I[75]:SetAttribute("SimPath", "Sprout13")
  soft(I[75], "CFrame", CFrame.new(0.4773, -0.8028, 1.2618, -0.676, 0.171, -0.7168, -0.2438, 0.866, 0.4365, 0.6954, 0.4699, -0.5437))
  soft(I[75], "Size", Vector3.new(1.326, 1.652, 1.439))
  soft(I[75], "Color", Color3.new(1, 1, 1))
  soft(I[75], "Material", Enum.Material.SmoothPlastic)
  soft(I[75], "Transparency", 1)
  pcall(function() I[75].DoubleSided = true end)
  I[75].Anchored = true; I[75].CanCollide = false; I[75].CanQuery = false; I[75].CanTouch = false; I[75].CastShadow = false
  I[75].Parent = folder
  I[76] = Instance.new("SurfaceAppearance"); I[76].Name = "Look"
  I[76]:SetAttribute("SimPath", "Sprout13.Look")
  soft(I[76], "Color", Color3.new(0.86, 0.93, 1))
  I[76].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[76], tex(assets, "sim:cc_ice__em"))
  soft(I[76], "EmissiveStrength", 0.22)
  soft(I[76], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[76].Parent = I[75]
  I[77] = meshPart(assets, "sim:cc_spike_1"); I[77].Name = "Sprout14"
  I[77]:SetAttribute("SimPath", "Sprout14")
  soft(I[77], "CFrame", CFrame.new(1.2786, -0.894, 0.3316, -0.1402, 0.4924, 0.859, 0.1773, 0.866, -0.4675, -0.9741, 0.0868, -0.2087))
  soft(I[77], "Size", Vector3.new(0.999, 1.811, 1.024))
  soft(I[77], "Color", Color3.new(1, 1, 1))
  soft(I[77], "Material", Enum.Material.SmoothPlastic)
  soft(I[77], "Transparency", 1)
  pcall(function() I[77].DoubleSided = true end)
  I[77].Anchored = true; I[77].CanCollide = false; I[77].CanQuery = false; I[77].CanTouch = false; I[77].CastShadow = false
  I[77].Parent = folder
  I[78] = Instance.new("SurfaceAppearance"); I[78].Name = "Look"
  I[78]:SetAttribute("SimPath", "Sprout14.Look")
  soft(I[78], "Color", Color3.new(0.86, 0.93, 1))
  I[78].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[78], tex(assets, "sim:cc_ice__em"))
  soft(I[78], "EmissiveStrength", 0.22)
  soft(I[78], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[78].Parent = I[77]
  I[79] = meshPart(assets, "sim:cc_spike_2"); I[79].Name = "Sprout15"
  I[79]:SetAttribute("SimPath", "Sprout15")
  soft(I[79], "CFrame", CFrame.new(0.8331, -1, -1.0186, -0.6827, 0.3214, -0.6562, 0.4922, 0.866, -0.0879, 0.54, -0.383, -0.7494))
  soft(I[79], "Size", Vector3.new(1.046, 1.976, 1.351))
  soft(I[79], "Color", Color3.new(1, 1, 1))
  soft(I[79], "Material", Enum.Material.SmoothPlastic)
  soft(I[79], "Transparency", 1)
  pcall(function() I[79].DoubleSided = true end)
  I[79].Anchored = true; I[79].CanCollide = false; I[79].CanQuery = false; I[79].CanTouch = false; I[79].CastShadow = false
  I[79].Parent = folder
  I[80] = Instance.new("SurfaceAppearance"); I[80].Name = "Look"
  I[80]:SetAttribute("SimPath", "Sprout15.Look")
  soft(I[80], "Color", Color3.new(0.86, 0.93, 1))
  I[80].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[80], tex(assets, "sim:cc_ice__em"))
  soft(I[80], "EmissiveStrength", 0.22)
  soft(I[80], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[80].Parent = I[79]
  I[81] = Instance.new("Part"); I[81].Name = "Knock2"
  I[81]:SetAttribute("SimPath", "Knock2")
  soft(I[81], "CFrame", CFrame.new(-0.7, 1.7, -1.1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[81], "Size", Vector3.new(1.02, 1.02, 1.02))
  soft(I[81], "Transparency", 1)
  soft(I[81], "Shape", Enum.PartType.Ball)
  I[81].Anchored = true; I[81].CanCollide = false; I[81].CanQuery = false; I[81].CanTouch = false; I[81].CastShadow = false
  I[81].Parent = folder
  I[82] = Instance.new("ParticleEmitter"); I[82].Name = "Puff"
  I[82]:SetAttribute("SimPath", "Knock2.Puff")
  soft(I[82], "Acceleration", Vector3.new(0, 1.8, 0))
  soft(I[82], "Brightness", 4.5)
  soft(I[82], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[82], "Drag", 4)
  soft(I[82], "Enabled", true)
  soft(I[82], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[82], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[82], "FlipbookBlendFrames", false)
  soft(I[82], "Lifetime", NumberRange.new(0.45, 0.8))
  soft(I[82], "LightInfluence", 0)
  soft(I[82], "Rate", 0)
  soft(I[82], "RotSpeed", NumberRange.new(-70, 70))
  soft(I[82], "Rotation", NumberRange.new(0, 360))
  soft(I[82], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[82], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.34, 0), NumberSequenceKeypoint.new(0.25, 1.275, 0.3825), NumberSequenceKeypoint.new(0.6, 1.02, 0.255), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[82], "Speed", NumberRange.new(5.95, 14.45))
  I[82].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[82], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[82].Rate = 0
  I[82].Parent = I[81]
  I[83] = Instance.new("ParticleEmitter"); I[83].Name = "Ball"
  I[83]:SetAttribute("SimPath", "Knock2.Ball")
  soft(I[83], "Acceleration", Vector3.new(0, -45, 0))
  soft(I[83], "Brightness", 7)
  soft(I[83], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[83], "Drag", 1.5)
  soft(I[83], "Enabled", true)
  soft(I[83], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[83], "LightInfluence", 0)
  soft(I[83], "Rate", 0)
  soft(I[83], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[83], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3188, 0.1275), NumberSequenceKeypoint.new(0.8, 0.255, 0.085), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[83], "Speed", NumberRange.new(10.2, 25.5))
  I[83].Texture = tex(assets, "sim:glow_falloff")
  soft(I[83], "ZOffset", 1)
  I[83].Rate = 0
  I[83].Parent = I[81]
  I[84] = Instance.new("Part"); I[84].Name = "Bang2"
  I[84]:SetAttribute("SimPath", "Bang2")
  soft(I[84], "CFrame", CFrame.new(-0.8, 1.8, -1.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[84], "Size", Vector3.new(1, 1, 1))
  soft(I[84], "Transparency", 1)
  I[84].Anchored = true; I[84].CanCollide = false; I[84].CanQuery = false; I[84].CanTouch = false; I[84].CastShadow = false
  I[84].Parent = folder
  I[85] = Instance.new("Attachment"); I[85].Name = "A"
  I[85]:SetAttribute("SimPath", "Bang2.A")
  soft(I[85], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[85].Parent = I[84]
  I[86] = Instance.new("ParticleEmitter"); I[86].Name = "S0"
  I[86]:SetAttribute("SimPath", "Bang2.A.S0")
  soft(I[86], "Brightness", 9)
  soft(I[86], "Enabled", true)
  soft(I[86], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[86], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[86], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[86], "LightInfluence", 0)
  soft(I[86], "Rate", 0)
  soft(I[86], "RotSpeed", NumberRange.new(60, 60))
  soft(I[86], "Rotation", NumberRange.new(8, 8))
  soft(I[86], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.495, 0), NumberSequenceKeypoint.new(0.18, 1.8975, 0), NumberSequenceKeypoint.new(0.35, 1.65, 0), NumberSequenceKeypoint.new(0.8, 1.5675, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[86], "Speed", NumberRange.new(0, 0))
  I[86].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[86], "ZOffset", 5)
  I[86].Rate = 0
  I[86].Parent = I[85]
  I[87] = Instance.new("ParticleEmitter"); I[87].Name = "S1"
  I[87]:SetAttribute("SimPath", "Bang2.A.S1")
  soft(I[87], "Brightness", 7)
  soft(I[87], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[87], "Enabled", true)
  soft(I[87], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[87], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[87], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[87], "LightInfluence", 0)
  soft(I[87], "Rate", 0)
  soft(I[87], "RotSpeed", NumberRange.new(60, 60))
  soft(I[87], "Rotation", NumberRange.new(26, 26))
  soft(I[87], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7326, 0), NumberSequenceKeypoint.new(0.18, 2.8083, 0), NumberSequenceKeypoint.new(0.35, 2.442, 0), NumberSequenceKeypoint.new(0.8, 2.3199, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[87], "Speed", NumberRange.new(0, 0))
  I[87].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[87], "ZOffset", 4)
  I[87].Rate = 0
  I[87].Parent = I[85]
  I[88] = Instance.new("ParticleEmitter"); I[88].Name = "S2"
  I[88]:SetAttribute("SimPath", "Bang2.A.S2")
  soft(I[88], "Brightness", 4)
  soft(I[88], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.03, 0.09, 0.45))}))
  soft(I[88], "Enabled", true)
  soft(I[88], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[88], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[88], "Lifetime", NumberRange.new(0.38, 0.38))
  soft(I[88], "LightInfluence", 0)
  soft(I[88], "Rate", 0)
  soft(I[88], "RotSpeed", NumberRange.new(60, 60))
  soft(I[88], "Rotation", NumberRange.new(44, 44))
  soft(I[88], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.891, 0), NumberSequenceKeypoint.new(0.18, 3.4155, 0), NumberSequenceKeypoint.new(0.35, 2.97, 0), NumberSequenceKeypoint.new(0.8, 2.8215, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[88], "Speed", NumberRange.new(0, 0))
  I[88].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[88], "ZOffset", 3)
  I[88].Rate = 0
  I[88].Parent = I[85]
  I[89] = Instance.new("Part"); I[89].Name = "Ring2"
  I[89]:SetAttribute("SimPath", "Ring2")
  soft(I[89], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[89], "Size", Vector3.new(1.8, 0.1, 1.8))
  soft(I[89], "Transparency", 1)
  I[89].Anchored = true; I[89].CanCollide = false; I[89].CanQuery = false; I[89].CanTouch = false; I[89].CastShadow = false
  I[89].Parent = folder
  I[90] = Instance.new("Attachment"); I[90].Name = "A"
  I[90]:SetAttribute("SimPath", "Ring2.A")
  soft(I[90], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[90].Parent = I[89]
  I[91] = Instance.new("ParticleEmitter"); I[91].Name = "Ring0"
  I[91]:SetAttribute("SimPath", "Ring2.A.Ring0")
  soft(I[91], "Brightness", 5)
  soft(I[91], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[91], "Enabled", true)
  soft(I[91], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[91], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[91], "FlipbookBlendFrames", false)
  soft(I[91], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[91], "LightEmission", 0.2)
  soft(I[91], "LightInfluence", 0)
  soft(I[91], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[91], "Rate", 0)
  soft(I[91], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 7.5, 0)}))
  soft(I[91], "Speed", NumberRange.new(0.01, 0.01))
  I[91].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[91], "ZOffset", 0.3)
  I[91].Rate = 0
  I[91].Parent = I[90]
  I[92] = Instance.new("ParticleEmitter"); I[92].Name = "Race"
  I[92]:SetAttribute("SimPath", "Ring2.Race")
  soft(I[92], "Brightness", 4)
  soft(I[92], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[92], "Drag", 5)
  soft(I[92], "Enabled", true)
  soft(I[92], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[92], "LightEmission", 0.6)
  soft(I[92], "LightInfluence", 0)
  soft(I[92], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[92], "Rate", 0)
  soft(I[92], "Rotation", NumberRange.new(90, 90))
  soft(I[92], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[92], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[92], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.96, 0.36), NumberSequenceKeypoint.new(0.5, 0.72, 0.24), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[92], "Speed", NumberRange.new(18, 39.6))
  soft(I[92], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[92].Texture = tex(assets, "sim:spark_needle")
  I[92].Rate = 0
  I[92].Parent = I[89]
  I[93] = Instance.new("Part"); I[93].Name = "Climb20"
  I[93]:SetAttribute("SimPath", "Climb20")
  soft(I[93], "CFrame", CFrame.new(1.879, 0.2, 0.684, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[93], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[93], "Transparency", 1)
  I[93].Anchored = true; I[93].CanCollide = false; I[93].CanQuery = false; I[93].CanTouch = false; I[93].CastShadow = false
  I[93].Parent = folder
  I[94] = Instance.new("Attachment"); I[94].Name = "T0"
  I[94]:SetAttribute("SimPath", "Climb20.T0")
  soft(I[94], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[94].Parent = I[93]
  I[95] = Instance.new("Attachment"); I[95].Name = "T1"
  I[95]:SetAttribute("SimPath", "Climb20.T1")
  soft(I[95], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[95].Parent = I[93]
  I[96] = Instance.new("Trail"); I[96].Name = "Trail"
  I[96]:SetAttribute("SimPath", "Climb20.Trail")
  soft(I[96], "Brightness", 4)
  soft(I[96], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[96], "Enabled", true)
  soft(I[96], "FaceCamera", true)
  soft(I[96], "Lifetime", 0.35)
  soft(I[96], "LightEmission", 0.3)
  soft(I[96], "LightInfluence", 0)
  soft(I[96], "MinLength", 0.05)
  I[96].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[96], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[96], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[96].Parent = I[93]
  I[97] = Instance.new("Part"); I[97].Name = "Climb21"
  I[97]:SetAttribute("SimPath", "Climb21")
  soft(I[97], "CFrame", CFrame.new(-1.532, 0.2, 1.286, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[97], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[97], "Transparency", 1)
  I[97].Anchored = true; I[97].CanCollide = false; I[97].CanQuery = false; I[97].CanTouch = false; I[97].CastShadow = false
  I[97].Parent = folder
  I[98] = Instance.new("Attachment"); I[98].Name = "T0"
  I[98]:SetAttribute("SimPath", "Climb21.T0")
  soft(I[98], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[98].Parent = I[97]
  I[99] = Instance.new("Attachment"); I[99].Name = "T1"
  I[99]:SetAttribute("SimPath", "Climb21.T1")
  soft(I[99], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[99].Parent = I[97]
  I[100] = Instance.new("Trail"); I[100].Name = "Trail"
  I[100]:SetAttribute("SimPath", "Climb21.Trail")
  soft(I[100], "Brightness", 4)
  soft(I[100], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[100], "Enabled", true)
  soft(I[100], "FaceCamera", true)
  soft(I[100], "Lifetime", 0.35)
  soft(I[100], "LightEmission", 0.3)
  soft(I[100], "LightInfluence", 0)
  soft(I[100], "MinLength", 0.05)
  I[100].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[100], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[100], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[100].Parent = I[97]
  I[101] = Instance.new("Part"); I[101].Name = "Climb22"
  I[101]:SetAttribute("SimPath", "Climb22")
  soft(I[101], "CFrame", CFrame.new(-0.347, 0.2, -1.97, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[101], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[101], "Transparency", 1)
  I[101].Anchored = true; I[101].CanCollide = false; I[101].CanQuery = false; I[101].CanTouch = false; I[101].CastShadow = false
  I[101].Parent = folder
  I[102] = Instance.new("Attachment"); I[102].Name = "T0"
  I[102]:SetAttribute("SimPath", "Climb22.T0")
  soft(I[102], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[102].Parent = I[101]
  I[103] = Instance.new("Attachment"); I[103].Name = "T1"
  I[103]:SetAttribute("SimPath", "Climb22.T1")
  soft(I[103], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[103].Parent = I[101]
  I[104] = Instance.new("Trail"); I[104].Name = "Trail"
  I[104]:SetAttribute("SimPath", "Climb22.Trail")
  soft(I[104], "Brightness", 4)
  soft(I[104], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[104], "Enabled", true)
  soft(I[104], "FaceCamera", true)
  soft(I[104], "Lifetime", 0.35)
  soft(I[104], "LightEmission", 0.3)
  soft(I[104], "LightInfluence", 0)
  soft(I[104], "MinLength", 0.05)
  I[104].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[104], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[104], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[104].Parent = I[101]
  I[105] = meshPart(assets, "sim:cc_spike_2"); I[105].Name = "Sprout20"
  I[105]:SetAttribute("SimPath", "Sprout20")
  soft(I[105], "CFrame", CFrame.new(-1.0438, -1.0429, -1.2043, 0.4878, -0.3778, -0.7869, 0.5873, 0.809, -0.0244, 0.6459, -0.4503, 0.6165))
  soft(I[105], "Size", Vector3.new(1.243, 2.196, 1.605))
  soft(I[105], "Color", Color3.new(1, 1, 1))
  soft(I[105], "Material", Enum.Material.SmoothPlastic)
  soft(I[105], "Transparency", 1)
  pcall(function() I[105].DoubleSided = true end)
  I[105].Anchored = true; I[105].CanCollide = false; I[105].CanQuery = false; I[105].CanTouch = false; I[105].CastShadow = false
  I[105].Parent = folder
  I[106] = Instance.new("SurfaceAppearance"); I[106].Name = "Look"
  I[106]:SetAttribute("SimPath", "Sprout20.Look")
  soft(I[106], "Color", Color3.new(0.86, 0.93, 1))
  I[106].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[106], tex(assets, "sim:cc_ice__em"))
  soft(I[106], "EmissiveStrength", 0.22)
  soft(I[106], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[106].Parent = I[105]
  I[107] = meshPart(assets, "sim:cc_spike_3"); I[107].Name = "Sprout21"
  I[107]:SetAttribute("SimPath", "Sprout21")
  soft(I[107], "CFrame", CFrame.new(-1.6061, -1.1527, 0.2128, 0.7009, -0.5789, -0.4168, 0.4296, 0.809, -0.4011, 0.5694, 0.1021, 0.8157))
  soft(I[107], "Size", Vector3.new(0.884, 2.322, 0.405))
  soft(I[107], "Color", Color3.new(1, 1, 1))
  soft(I[107], "Material", Enum.Material.SmoothPlastic)
  soft(I[107], "Transparency", 1)
  pcall(function() I[107].DoubleSided = true end)
  I[107].Anchored = true; I[107].CanCollide = false; I[107].CanQuery = false; I[107].CanTouch = false; I[107].CastShadow = false
  I[107].Parent = folder
  I[108] = Instance.new("SurfaceAppearance"); I[108].Name = "Look"
  I[108]:SetAttribute("SimPath", "Sprout21.Look")
  soft(I[108], "Color", Color3.new(0.86, 0.93, 1))
  I[108].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[108], tex(assets, "sim:cc_ice__em"))
  soft(I[108], "EmissiveStrength", 0.22)
  soft(I[108], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[108].Parent = I[107]
  I[109] = meshPart(assets, "sim:cc_spike_0"); I[109].Name = "Sprout22"
  I[109]:SetAttribute("SimPath", "Sprout22")
  soft(I[109], "CFrame", CFrame.new(-0.5354, -1.1718, 1.3437, 0.5933, -0.201, -0.7794, -0.3481, 0.809, -0.4736, 0.7258, 0.5523, 0.41))
  soft(I[109], "Size", Vector3.new(1.574, 2.533, 1.708))
  soft(I[109], "Color", Color3.new(1, 1, 1))
  soft(I[109], "Material", Enum.Material.SmoothPlastic)
  soft(I[109], "Transparency", 1)
  pcall(function() I[109].DoubleSided = true end)
  I[109].Anchored = true; I[109].CanCollide = false; I[109].CanQuery = false; I[109].CanTouch = false; I[109].CastShadow = false
  I[109].Parent = folder
  I[110] = Instance.new("SurfaceAppearance"); I[110].Name = "Look"
  I[110]:SetAttribute("SimPath", "Sprout22.Look")
  soft(I[110], "Color", Color3.new(0.86, 0.93, 1))
  I[110].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[110], tex(assets, "sim:cc_ice__em"))
  soft(I[110], "EmissiveStrength", 0.22)
  soft(I[110], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[110].Parent = I[109]
  I[111] = meshPart(assets, "sim:cc_spike_1"); I[111].Name = "Sprout23"
  I[111]:SetAttribute("SimPath", "Sprout23")
  soft(I[111], "CFrame", CFrame.new(1.0727, -0.9977, 1.0931, -0.143, 0.3778, -0.9148, -0.4295, 0.809, 0.4013, 0.8917, 0.4503, 0.0466))
  soft(I[111], "Size", Vector3.new(1.186, 2.196, 1.215))
  soft(I[111], "Color", Color3.new(1, 1, 1))
  soft(I[111], "Material", Enum.Material.SmoothPlastic)
  soft(I[111], "Transparency", 1)
  pcall(function() I[111].DoubleSided = true end)
  I[111].Anchored = true; I[111].CanCollide = false; I[111].CanQuery = false; I[111].CanTouch = false; I[111].CastShadow = false
  I[111].Parent = folder
  I[112] = Instance.new("SurfaceAppearance"); I[112].Name = "Look"
  I[112]:SetAttribute("SimPath", "Sprout23.Look")
  soft(I[112], "Color", Color3.new(0.86, 0.93, 1))
  I[112].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[112], tex(assets, "sim:cc_ice__em"))
  soft(I[112], "EmissiveStrength", 0.22)
  soft(I[112], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[112].Parent = I[111]
  I[113] = meshPart(assets, "sim:cc_spike_2"); I[113].Name = "Sprout24"
  I[113]:SetAttribute("SimPath", "Sprout24")
  soft(I[113], "CFrame", CFrame.new(1.4563, -1.0725, -0.2264, 0.7824, 0.5789, 0.2297, -0.5863, 0.809, -0.0417, -0.2099, -0.1021, 0.9724))
  soft(I[113], "Size", Vector3.new(1.243, 2.36, 1.605))
  soft(I[113], "Color", Color3.new(1, 1, 1))
  soft(I[113], "Material", Enum.Material.SmoothPlastic)
  soft(I[113], "Transparency", 1)
  pcall(function() I[113].DoubleSided = true end)
  I[113].Anchored = true; I[113].CanCollide = false; I[113].CanQuery = false; I[113].CanTouch = false; I[113].CastShadow = false
  I[113].Parent = folder
  I[114] = Instance.new("SurfaceAppearance"); I[114].Name = "Look"
  I[114]:SetAttribute("SimPath", "Sprout24.Look")
  soft(I[114], "Color", Color3.new(0.86, 0.93, 1))
  I[114].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[114], tex(assets, "sim:cc_ice__em"))
  soft(I[114], "EmissiveStrength", 0.22)
  soft(I[114], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[114].Parent = I[113]
  I[115] = meshPart(assets, "sim:cc_spike_3"); I[115].Name = "Sprout25"
  I[115]:SetAttribute("SimPath", "Sprout25")
  soft(I[115], "CFrame", CFrame.new(0.506, -1.2359, -1.4919, -0.2819, 0.201, -0.9381, 0.5878, 0.809, -0.0033, 0.7583, -0.5523, -0.3462))
  soft(I[115], "Size", Vector3.new(0.884, 2.484, 0.405))
  soft(I[115], "Color", Color3.new(1, 1, 1))
  soft(I[115], "Material", Enum.Material.SmoothPlastic)
  soft(I[115], "Transparency", 1)
  pcall(function() I[115].DoubleSided = true end)
  I[115].Anchored = true; I[115].CanCollide = false; I[115].CanQuery = false; I[115].CanTouch = false; I[115].CastShadow = false
  I[115].Parent = folder
  I[116] = Instance.new("SurfaceAppearance"); I[116].Name = "Look"
  I[116]:SetAttribute("SimPath", "Sprout25.Look")
  soft(I[116], "Color", Color3.new(0.86, 0.93, 1))
  I[116].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[116], tex(assets, "sim:cc_ice__em"))
  soft(I[116], "EmissiveStrength", 0.22)
  soft(I[116], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[116].Parent = I[115]
  I[117] = Instance.new("Part"); I[117].Name = "Pull"
  I[117]:SetAttribute("SimPath", "Pull")
  soft(I[117], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[117], "Size", Vector3.new(10, 10, 10))
  soft(I[117], "Transparency", 1)
  soft(I[117], "Shape", Enum.PartType.Ball)
  I[117].Anchored = true; I[117].CanCollide = false; I[117].CanQuery = false; I[117].CanTouch = false; I[117].CastShadow = false
  I[117].Parent = folder
  I[118] = Instance.new("ParticleEmitter"); I[118].Name = "Pull"
  I[118]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[118], "Brightness", 4)
  soft(I[118], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[118], "Enabled", true)
  soft(I[118], "Lifetime", NumberRange.new(0.14, 0.2))
  soft(I[118], "LightEmission", 1)
  soft(I[118], "LightInfluence", 0)
  soft(I[118], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[118], "Rate", 0)
  soft(I[118], "Rotation", NumberRange.new(90, 90))
  soft(I[118], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[118], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[118], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[118], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[118], "Speed", NumberRange.new(20, 27))
  soft(I[118], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[118].Texture = tex(assets, "sim:spark_needle")
  I[118].Rate = 0
  I[118].Parent = I[117]
  I[119] = Instance.new("Part"); I[119].Name = "White"
  I[119]:SetAttribute("SimPath", "White")
  soft(I[119], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[119], "Size", Vector3.new(1, 1, 1))
  soft(I[119], "Transparency", 1)
  I[119].Anchored = true; I[119].CanCollide = false; I[119].CanQuery = false; I[119].CanTouch = false; I[119].CastShadow = false
  I[119].Parent = folder
  I[120] = Instance.new("Attachment"); I[120].Name = "A"
  I[120]:SetAttribute("SimPath", "White.A")
  soft(I[120], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[120].Parent = I[119]
  I[121] = Instance.new("ParticleEmitter"); I[121].Name = "Glow"
  I[121]:SetAttribute("SimPath", "White.A.Glow")
  soft(I[121], "Brightness", 1.6)
  soft(I[121], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))}))
  soft(I[121], "Enabled", true)
  soft(I[121], "Lifetime", NumberRange.new(0.75, 0.75))
  soft(I[121], "LightEmission", 1)
  soft(I[121], "LightInfluence", 0)
  soft(I[121], "Rate", 0)
  soft(I[121], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.9, 3.75, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[121], "Speed", NumberRange.new(0, 0))
  I[121].Texture = tex(assets, "sim:glow_soft")
  soft(I[121], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.8, 0.05, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[121], "ZOffset", 2)
  I[121].Rate = 0
  I[121].Parent = I[120]
  I[122] = Instance.new("Part"); I[122].Name = "Pop"
  I[122]:SetAttribute("SimPath", "Pop")
  soft(I[122], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[122], "Size", Vector3.new(1.84, 1.84, 1.84))
  soft(I[122], "Transparency", 1)
  soft(I[122], "Shape", Enum.PartType.Ball)
  I[122].Anchored = true; I[122].CanCollide = false; I[122].CanQuery = false; I[122].CanTouch = false; I[122].CastShadow = false
  I[122].Parent = folder
  I[123] = Instance.new("Attachment"); I[123].Name = "A"
  I[123]:SetAttribute("SimPath", "Pop.A")
  soft(I[123], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[123].Parent = I[122]
  I[124] = Instance.new("ParticleEmitter"); I[124].Name = "Flash"
  I[124]:SetAttribute("SimPath", "Pop.A.Flash")
  soft(I[124], "Brightness", 4)
  soft(I[124], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[124], "Enabled", true)
  soft(I[124], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[124], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[124], "FlipbookStartRandom", true)
  soft(I[124], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[124], "LightEmission", 1)
  soft(I[124], "LightInfluence", 0)
  soft(I[124], "Rate", 0)
  soft(I[124], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.875, 0), NumberSequenceKeypoint.new(1, 5.175, 0)}))
  soft(I[124], "Speed", NumberRange.new(0, 0))
  I[124].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[124], "ZOffset", 6)
  I[124].Rate = 0
  I[124].Parent = I[123]
  I[125] = Instance.new("ParticleEmitter"); I[125].Name = "Star"
  I[125]:SetAttribute("SimPath", "Pop.A.Star")
  soft(I[125], "Brightness", 7)
  soft(I[125], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[125], "Enabled", true)
  soft(I[125], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[125], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[125], "FlipbookBlendFrames", false)
  soft(I[125], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[125], "LightInfluence", 0)
  soft(I[125], "Rate", 0)
  soft(I[125], "Rotation", NumberRange.new(0, 360))
  soft(I[125], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.45, 0), NumberSequenceKeypoint.new(1, 8.625, 0)}))
  soft(I[125], "Speed", NumberRange.new(0, 0))
  I[125].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[125], "ZOffset", 3)
  I[125].Rate = 0
  I[125].Parent = I[123]
  I[126] = Instance.new("ParticleEmitter"); I[126].Name = "Dark"
  I[126]:SetAttribute("SimPath", "Pop.A.Dark")
  soft(I[126], "Brightness", 3)
  soft(I[126], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[126], "Enabled", true)
  soft(I[126], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[126], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[126], "FlipbookBlendFrames", false)
  soft(I[126], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[126], "LightInfluence", 0)
  soft(I[126], "Rate", 0)
  soft(I[126], "Rotation", NumberRange.new(0, 360))
  soft(I[126], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.6, 0), NumberSequenceKeypoint.new(1, 10.0625, 0)}))
  soft(I[126], "Speed", NumberRange.new(0, 0))
  I[126].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[126], "ZOffset", 0.5)
  I[126].Rate = 0
  I[126].Parent = I[123]
  I[127] = Instance.new("ParticleEmitter"); I[127].Name = "Needles"
  I[127]:SetAttribute("SimPath", "Pop.Needles")
  soft(I[127], "Brightness", 4.5)
  soft(I[127], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[127], "Drag", 5)
  soft(I[127], "Enabled", true)
  soft(I[127], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[127], "LightEmission", 0.5)
  soft(I[127], "LightInfluence", 0)
  soft(I[127], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[127], "Rate", 0)
  soft(I[127], "Rotation", NumberRange.new(90, 90))
  soft(I[127], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[127], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.4375, 0.5175), NumberSequenceKeypoint.new(0.6, 0.9775, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[127], "Speed", NumberRange.new(48.3, 96.6))
  soft(I[127], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[127].Texture = tex(assets, "sim:spark_needle")
  soft(I[127], "ZOffset", 2)
  I[127].Rate = 0
  I[127].Parent = I[122]
  I[128] = Instance.new("ParticleEmitter"); I[128].Name = "Slivers"
  I[128]:SetAttribute("SimPath", "Pop.Slivers")
  soft(I[128], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[128], "Brightness", 6)
  soft(I[128], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[128], "Drag", 2.4)
  soft(I[128], "Enabled", true)
  soft(I[128], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[128], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[128], "FlipbookStartRandom", true)
  soft(I[128], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[128], "LightInfluence", 0)
  soft(I[128], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[128], "Rate", 0)
  soft(I[128], "Rotation", NumberRange.new(90, 90))
  soft(I[128], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[128], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2875, 0), NumberSequenceKeypoint.new(0.12, 0.9775, 0.4025), NumberSequenceKeypoint.new(0.7, 0.805, 0.2875), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[128], "Speed", NumberRange.new(23, 59.8))
  I[128].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[128], "ZOffset", 2.5)
  I[128].Rate = 0
  I[128].Parent = I[122]
  I[129] = Instance.new("ParticleEmitter"); I[129].Name = "Mist"
  I[129]:SetAttribute("SimPath", "Pop.Mist")
  soft(I[129], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[129], "Brightness", 4)
  soft(I[129], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[129], "Drag", 3)
  soft(I[129], "Enabled", true)
  soft(I[129], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[129], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[129], "FlipbookBlendFrames", false)
  soft(I[129], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[129], "LightInfluence", 0.1)
  soft(I[129], "Rate", 0)
  soft(I[129], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[129], "Rotation", NumberRange.new(0, 360))
  soft(I[129], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[129], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.035, 0), NumberSequenceKeypoint.new(1, 3.45, 0.805)}))
  soft(I[129], "Speed", NumberRange.new(6.9, 18.4))
  I[129].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[129], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[129], "ZOffset", -1)
  I[129].Rate = 0
  I[129].Parent = I[122]
  I[130] = Instance.new("Part"); I[130].Name = "PopSky"
  I[130]:SetAttribute("SimPath", "PopSky")
  soft(I[130], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[130], "Size", Vector3.new(1, 1, 1))
  soft(I[130], "Transparency", 1)
  I[130].Anchored = true; I[130].CanCollide = false; I[130].CanQuery = false; I[130].CanTouch = false; I[130].CastShadow = false
  I[130].Parent = folder
  I[131] = Instance.new("Attachment"); I[131].Name = "A"
  I[131]:SetAttribute("SimPath", "PopSky.A")
  soft(I[131], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[131].Parent = I[130]
  I[132] = Instance.new("ParticleEmitter"); I[132].Name = "Up"
  I[132]:SetAttribute("SimPath", "PopSky.A.Up")
  soft(I[132], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[132], "Brightness", 6)
  soft(I[132], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[132], "Drag", 1.6)
  soft(I[132], "Enabled", true)
  soft(I[132], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[132], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[132], "FlipbookStartRandom", true)
  soft(I[132], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[132], "LightInfluence", 0)
  soft(I[132], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[132], "Rate", 0)
  soft(I[132], "Rotation", NumberRange.new(90, 90))
  soft(I[132], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.23, 0), NumberSequenceKeypoint.new(0.15, 0.8625, 0.345), NumberSequenceKeypoint.new(0.7, 0.6325, 0.23), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[132], "Speed", NumberRange.new(39.1, 80.5))
  soft(I[132], "SpreadAngle", Vector2.new(42, 42))
  I[132].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[132], "ZOffset", 1)
  I[132].Rate = 0
  I[132].Parent = I[131]
  I[133] = Instance.new("ParticleEmitter"); I[133].Name = "Glitter"
  I[133]:SetAttribute("SimPath", "PopSky.A.Glitter")
  soft(I[133], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[133], "Brightness", 4)
  soft(I[133], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[133], "Drag", 1.6)
  soft(I[133], "Enabled", true)
  soft(I[133], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[133], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[133], "FlipbookStartRandom", true)
  soft(I[133], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[133], "LightEmission", 1)
  soft(I[133], "LightInfluence", 0)
  soft(I[133], "Rate", 0)
  soft(I[133], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[133], "Rotation", NumberRange.new(0, 360))
  soft(I[133], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.4025, 0.1438), NumberSequenceKeypoint.new(0.7, 0.23, 0.0862), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[133], "Speed", NumberRange.new(16.1, 46))
  soft(I[133], "SpreadAngle", Vector2.new(70, 70))
  I[133].Texture = tex(assets, "sim:impact_star4_2x2")
  I[133].Rate = 0
  I[133].Parent = I[131]
  I[134] = Instance.new("Part"); I[134].Name = "Wave"
  I[134]:SetAttribute("SimPath", "Wave")
  soft(I[134], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[134], "Size", Vector3.new(3.12, 0.1, 3.12))
  soft(I[134], "Transparency", 1)
  I[134].Anchored = true; I[134].CanCollide = false; I[134].CanQuery = false; I[134].CanTouch = false; I[134].CastShadow = false
  I[134].Parent = folder
  I[135] = Instance.new("Attachment"); I[135].Name = "A"
  I[135]:SetAttribute("SimPath", "Wave.A")
  soft(I[135], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[135].Parent = I[134]
  I[136] = Instance.new("ParticleEmitter"); I[136].Name = "Ring0"
  I[136]:SetAttribute("SimPath", "Wave.A.Ring0")
  soft(I[136], "Brightness", 5)
  soft(I[136], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[136], "Enabled", true)
  soft(I[136], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[136], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[136], "FlipbookBlendFrames", false)
  soft(I[136], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[136], "LightEmission", 0.2)
  soft(I[136], "LightInfluence", 0)
  soft(I[136], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[136], "Rate", 0)
  soft(I[136], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.6, 0), NumberSequenceKeypoint.new(1, 13, 0)}))
  soft(I[136], "Speed", NumberRange.new(0.01, 0.01))
  I[136].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[136], "ZOffset", 0.3)
  I[136].Rate = 0
  I[136].Parent = I[135]
  I[137] = Instance.new("ParticleEmitter"); I[137].Name = "Ring1"
  I[137]:SetAttribute("SimPath", "Wave.A.Ring1")
  soft(I[137], "Brightness", 5)
  soft(I[137], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[137], "Enabled", true)
  soft(I[137], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[137], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[137], "FlipbookBlendFrames", false)
  soft(I[137], "Lifetime", NumberRange.new(0.52, 0.52))
  soft(I[137], "LightEmission", 0.2)
  soft(I[137], "LightInfluence", 0)
  soft(I[137], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[137], "Rate", 0)
  soft(I[137], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.6, 0), NumberSequenceKeypoint.new(1, 10.14, 0)}))
  soft(I[137], "Speed", NumberRange.new(0.01, 0.01))
  I[137].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[137], "ZOffset", 0.25)
  I[137].Rate = 0
  I[137].Parent = I[135]
  I[138] = Instance.new("ParticleEmitter"); I[138].Name = "Race"
  I[138]:SetAttribute("SimPath", "Wave.Race")
  soft(I[138], "Brightness", 4)
  soft(I[138], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[138], "Drag", 5)
  soft(I[138], "Enabled", true)
  soft(I[138], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[138], "LightEmission", 0.6)
  soft(I[138], "LightInfluence", 0)
  soft(I[138], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[138], "Rate", 0)
  soft(I[138], "Rotation", NumberRange.new(90, 90))
  soft(I[138], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[138], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[138], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.664, 0.624), NumberSequenceKeypoint.new(0.5, 1.248, 0.416), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[138], "Speed", NumberRange.new(31.2, 68.64))
  soft(I[138], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[138].Texture = tex(assets, "sim:spark_needle")
  I[138].Rate = 0
  I[138].Parent = I[134]
  I[139] = Instance.new("Part"); I[139].Name = "WaveSnow"
  I[139]:SetAttribute("SimPath", "WaveSnow")
  soft(I[139], "CFrame", CFrame.new(0, 2.392, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[139], "Size", Vector3.new(5.2, 0.5, 5.2))
  soft(I[139], "Transparency", 1)
  I[139].Anchored = true; I[139].CanCollide = false; I[139].CanQuery = false; I[139].CanTouch = false; I[139].CastShadow = false
  I[139].Parent = folder
  I[140] = Instance.new("ParticleEmitter"); I[140].Name = "Puffs"
  I[140]:SetAttribute("SimPath", "WaveSnow.Puffs")
  soft(I[140], "Acceleration", Vector3.new(0, 3, 0))
  soft(I[140], "Brightness", 4.5)
  soft(I[140], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[140], "Drag", 3)
  soft(I[140], "Enabled", true)
  soft(I[140], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[140], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[140], "FlipbookBlendFrames", false)
  soft(I[140], "Lifetime", NumberRange.new(0.55, 1))
  soft(I[140], "LightInfluence", 0)
  soft(I[140], "Rate", 0)
  soft(I[140], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[140], "Rotation", NumberRange.new(0, 360))
  soft(I[140], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[140], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[140], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.52, 0.208), NumberSequenceKeypoint.new(0.3, 1.768, 0.52), NumberSequenceKeypoint.new(0.6, 1.456, 0.416), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[140], "Speed", NumberRange.new(18.72, 33.28))
  I[140].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[140], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[140].Rate = 0
  I[140].Parent = I[139]
  I[141] = meshPart(assets, "sim:dome"); I[141].Name = "WaveDome"
  I[141]:SetAttribute("SimPath", "WaveDome")
  soft(I[141], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[141], "Size", Vector3.new(2, 1, 2))
  soft(I[141], "Color", Color3.new(1, 1, 1))
  soft(I[141], "Material", Enum.Material.SmoothPlastic)
  soft(I[141], "Transparency", 1)
  pcall(function() I[141].DoubleSided = true end)
  I[141].Anchored = true; I[141].CanCollide = false; I[141].CanQuery = false; I[141].CanTouch = false; I[141].CastShadow = false
  I[141].Parent = folder
  I[142] = Instance.new("SurfaceAppearance"); I[142].Name = "Look"
  I[142]:SetAttribute("SimPath", "WaveDome.Look")
  soft(I[142], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[142], "Color", Color3.new(0.16, 0.68, 1))
  I[142].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[142], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[142], "EmissiveStrength", 2.2)
  soft(I[142], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[142].Parent = I[141]
  I[143] = Instance.new("Part"); I[143].Name = "Halo"
  I[143]:SetAttribute("SimPath", "Halo")
  soft(I[143], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[143], "Size", Vector3.new(1, 1, 1))
  soft(I[143], "Transparency", 1)
  I[143].Anchored = true; I[143].CanCollide = false; I[143].CanQuery = false; I[143].CanTouch = false; I[143].CastShadow = false
  I[143].Parent = folder
  I[144] = Instance.new("Attachment"); I[144].Name = "A"
  I[144]:SetAttribute("SimPath", "Halo.A")
  soft(I[144], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[144].Parent = I[143]
  I[145] = Instance.new("ParticleEmitter"); I[145].Name = "Ring0"
  I[145]:SetAttribute("SimPath", "Halo.A.Ring0")
  soft(I[145], "Brightness", 5)
  soft(I[145], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[145], "EmissionDirection", Enum.NormalId.Front)
  soft(I[145], "Enabled", true)
  soft(I[145], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[145], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[145], "FlipbookBlendFrames", false)
  soft(I[145], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[145], "LightEmission", 0.2)
  soft(I[145], "LightInfluence", 0)
  soft(I[145], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[145], "Rate", 0)
  soft(I[145], "Rotation", NumberRange.new(0, 360))
  soft(I[145], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.1, 0), NumberSequenceKeypoint.new(0.5, 4.675, 0), NumberSequenceKeypoint.new(1, 5.5, 0)}))
  soft(I[145], "Speed", NumberRange.new(0.01, 0.01))
  I[145].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[145], "ZOffset", 0.5)
  I[145].Rate = 0
  I[145].Parent = I[144]
  I[146] = Instance.new("ParticleEmitter"); I[146].Name = "Ring1"
  I[146]:SetAttribute("SimPath", "Halo.A.Ring1")
  soft(I[146], "Brightness", 5)
  soft(I[146], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[146], "EmissionDirection", Enum.NormalId.Front)
  soft(I[146], "Enabled", true)
  soft(I[146], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[146], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[146], "FlipbookBlendFrames", false)
  soft(I[146], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[146], "LightEmission", 0.2)
  soft(I[146], "LightInfluence", 0)
  soft(I[146], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[146], "Rate", 0)
  soft(I[146], "Rotation", NumberRange.new(0, 360))
  soft(I[146], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(0.5, 6.375, 0), NumberSequenceKeypoint.new(1, 7.5, 0)}))
  soft(I[146], "Speed", NumberRange.new(0.01, 0.01))
  I[146].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[146], "ZOffset", 0.5)
  I[146].Rate = 0
  I[146].Parent = I[144]
  I[147] = meshPart(assets, "sim:plane"); I[147].Name = "Sign0"
  I[147]:SetAttribute("SimPath", "Sign0")
  soft(I[147], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[147], "Size", Vector3.new(1.2, 0.05, 1.2))
  soft(I[147], "Color", Color3.new(1, 1, 1))
  soft(I[147], "Material", Enum.Material.SmoothPlastic)
  soft(I[147], "Transparency", 1)
  pcall(function() I[147].DoubleSided = true end)
  I[147].Anchored = true; I[147].CanCollide = false; I[147].CanQuery = false; I[147].CanTouch = false; I[147].CastShadow = false
  I[147].Parent = folder
  I[148] = Instance.new("SurfaceAppearance"); I[148].Name = "Look"
  I[148]:SetAttribute("SimPath", "Sign0.Look")
  soft(I[148], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[148], "Color", Color3.new(0.16, 0.68, 1))
  I[148].ColorMap = tex(assets, "sim:cc_sign")
  emissiveMask(I[148], tex(assets, "sim:cc_sign__em"))
  soft(I[148], "EmissiveStrength", 2)
  soft(I[148], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[148].Parent = I[147]
  I[149] = meshPart(assets, "sim:plane"); I[149].Name = "Sign1"
  I[149]:SetAttribute("SimPath", "Sign1")
  soft(I[149], "CFrame", CFrame.new(0, 0.33, 0, 0.866, 0, 0.5, 0, 1, 0, -0.5, 0, 0.866))
  soft(I[149], "Size", Vector3.new(0.72, 0.05, 0.72))
  soft(I[149], "Color", Color3.new(1, 1, 1))
  soft(I[149], "Material", Enum.Material.SmoothPlastic)
  soft(I[149], "Transparency", 1)
  pcall(function() I[149].DoubleSided = true end)
  I[149].Anchored = true; I[149].CanCollide = false; I[149].CanQuery = false; I[149].CanTouch = false; I[149].CastShadow = false
  I[149].Parent = folder
  I[150] = Instance.new("SurfaceAppearance"); I[150].Name = "Look"
  I[150]:SetAttribute("SimPath", "Sign1.Look")
  soft(I[150], "AlphaMode", Enum.AlphaMode.Transparency)
  I[150].ColorMap = tex(assets, "sim:cc_sign")
  emissiveMask(I[150], tex(assets, "sim:cc_sign__em"))
  soft(I[150], "EmissiveStrength", 2.4)
  I[150].Parent = I[149]
  I[151] = meshPart(assets, "sim:plane"); I[151].Name = "Sign2"
  I[151]:SetAttribute("SimPath", "Sign2")
  soft(I[151], "CFrame", CFrame.new(0, 0.36, 0, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5))
  soft(I[151], "Size", Vector3.new(1.44, 0.05, 1.44))
  soft(I[151], "Color", Color3.new(1, 1, 1))
  soft(I[151], "Material", Enum.Material.SmoothPlastic)
  soft(I[151], "Transparency", 1)
  pcall(function() I[151].DoubleSided = true end)
  I[151].Anchored = true; I[151].CanCollide = false; I[151].CanQuery = false; I[151].CanTouch = false; I[151].CastShadow = false
  I[151].Parent = folder
  I[152] = Instance.new("SurfaceAppearance"); I[152].Name = "Look"
  I[152]:SetAttribute("SimPath", "Sign2.Look")
  soft(I[152], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[152], "Color", Color3.new(0.05, 0.3, 1))
  I[152].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[152], tex(assets, "sim:glow_falloff__em"))
  soft(I[152], "EmissiveStrength", 1.6)
  soft(I[152], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[152].Parent = I[151]
  I[153] = meshPart(assets, "sim:cc_chunk_0"); I[153].Name = "Hang0"
  I[153]:SetAttribute("SimPath", "Hang0")
  soft(I[153], "CFrame", CFrame.new(0, 1.6, 0, -0.8741, -0.4767, 0.0939, -0.3225, 0.7139, 0.6216, -0.3633, 0.513, -0.7777))
  soft(I[153], "Size", Vector3.new(0.6987, 1.1243, 0.6334))
  soft(I[153], "Color", Color3.new(1, 1, 1))
  soft(I[153], "Material", Enum.Material.SmoothPlastic)
  soft(I[153], "Transparency", 1)
  pcall(function() I[153].DoubleSided = true end)
  I[153].Anchored = true; I[153].CanCollide = false; I[153].CanQuery = false; I[153].CanTouch = false; I[153].CastShadow = false
  I[153].Parent = folder
  I[154] = Instance.new("SurfaceAppearance"); I[154].Name = "Look"
  I[154]:SetAttribute("SimPath", "Hang0.Look")
  soft(I[154], "Color", Color3.new(0.86, 0.93, 1))
  I[154].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[154], tex(assets, "sim:cc_ice__em"))
  soft(I[154], "EmissiveStrength", 1.2)
  soft(I[154], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[154].Parent = I[153]
  I[155] = Instance.new("Attachment"); I[155].Name = "A"
  I[155]:SetAttribute("SimPath", "Hang0.A")
  soft(I[155], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[155].Parent = I[153]
  I[156] = Instance.new("ParticleEmitter"); I[156].Name = "Tiny"
  I[156]:SetAttribute("SimPath", "Hang0.A.Tiny")
  soft(I[156], "Brightness", 4)
  soft(I[156], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[156], "Enabled", true)
  soft(I[156], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[156], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[156], "FlipbookStartRandom", true)
  soft(I[156], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[156], "LightEmission", 1)
  soft(I[156], "LightInfluence", 0)
  soft(I[156], "LockedToPart", true)
  soft(I[156], "Rate", 0)
  soft(I[156], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 1.0041, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[156], "Speed", NumberRange.new(0, 0))
  I[156].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[156], "ZOffset", 2)
  I[156].Rate = 0
  I[156].Parent = I[155]
  I[157] = Instance.new("Part"); I[157].Name = "Ting0"
  I[157]:SetAttribute("SimPath", "Ting0")
  soft(I[157], "CFrame", CFrame.new(2.52, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[157], "Size", Vector3.new(1, 1, 1))
  soft(I[157], "Transparency", 1)
  I[157].Anchored = true; I[157].CanCollide = false; I[157].CanQuery = false; I[157].CanTouch = false; I[157].CastShadow = false
  I[157].Parent = folder
  I[158] = Instance.new("Attachment"); I[158].Name = "A"
  I[158]:SetAttribute("SimPath", "Ting0.A")
  soft(I[158], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[158].Parent = I[157]
  I[159] = Instance.new("ParticleEmitter"); I[159].Name = "Ring"
  I[159]:SetAttribute("SimPath", "Ting0.A.Ring")
  soft(I[159], "Brightness", 5)
  soft(I[159], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[159], "Enabled", true)
  soft(I[159], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[159], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[159], "FlipbookBlendFrames", false)
  soft(I[159], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[159], "LightEmission", 0.3)
  soft(I[159], "LightInfluence", 0)
  soft(I[159], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[159], "Rate", 0)
  soft(I[159], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(1, 2.1, 0)}))
  soft(I[159], "Speed", NumberRange.new(0.01, 0.01))
  I[159].Texture = tex(assets, "sim:ring_paint_4x4")
  I[159].Rate = 0
  I[159].Parent = I[158]
  I[160] = Instance.new("ParticleEmitter"); I[160].Name = "Star"
  I[160]:SetAttribute("SimPath", "Ting0.A.Star")
  soft(I[160], "Brightness", 4)
  soft(I[160], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[160], "Enabled", true)
  soft(I[160], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[160], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[160], "FlipbookStartRandom", true)
  soft(I[160], "Lifetime", NumberRange.new(0.2, 0.2))
  soft(I[160], "LightEmission", 1)
  soft(I[160], "LightInfluence", 0)
  soft(I[160], "Rate", 0)
  soft(I[160], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.3, 1.4, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[160], "Speed", NumberRange.new(0, 0))
  I[160].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[160], "ZOffset", 2)
  I[160].Rate = 0
  I[160].Parent = I[158]
  I[161] = meshPart(assets, "sim:cc_chunk_1"); I[161].Name = "Hang1"
  I[161]:SetAttribute("SimPath", "Hang1")
  soft(I[161], "CFrame", CFrame.new(0, 1.6, 0, -0.8408, 0.5085, 0.1858, 0.5409, 0.7742, 0.3286, 0.0232, 0.3768, -0.926))
  soft(I[161], "Size", Vector3.new(0.3901, 0.6064, 0.3001))
  soft(I[161], "Color", Color3.new(1, 1, 1))
  soft(I[161], "Material", Enum.Material.SmoothPlastic)
  soft(I[161], "Transparency", 1)
  pcall(function() I[161].DoubleSided = true end)
  I[161].Anchored = true; I[161].CanCollide = false; I[161].CanQuery = false; I[161].CanTouch = false; I[161].CastShadow = false
  I[161].Parent = folder
  I[162] = Instance.new("SurfaceAppearance"); I[162].Name = "Look"
  I[162]:SetAttribute("SimPath", "Hang1.Look")
  soft(I[162], "Color", Color3.new(0.86, 0.93, 1))
  I[162].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[162], tex(assets, "sim:cc_ice__em"))
  soft(I[162], "EmissiveStrength", 1.2)
  soft(I[162], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[162].Parent = I[161]
  I[163] = Instance.new("Attachment"); I[163].Name = "A"
  I[163]:SetAttribute("SimPath", "Hang1.A")
  soft(I[163], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[163].Parent = I[161]
  I[164] = Instance.new("ParticleEmitter"); I[164].Name = "Tiny"
  I[164]:SetAttribute("SimPath", "Hang1.A.Tiny")
  soft(I[164], "Brightness", 4)
  soft(I[164], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[164], "Enabled", true)
  soft(I[164], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[164], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[164], "FlipbookStartRandom", true)
  soft(I[164], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[164], "LightEmission", 1)
  soft(I[164], "LightInfluence", 0)
  soft(I[164], "LockedToPart", true)
  soft(I[164], "Rate", 0)
  soft(I[164], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 0.5403, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[164], "Speed", NumberRange.new(0, 0))
  I[164].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[164], "ZOffset", 2)
  I[164].Rate = 0
  I[164].Parent = I[163]
  I[165] = meshPart(assets, "sim:cc_chunk_2"); I[165].Name = "Hang2"
  I[165]:SetAttribute("SimPath", "Hang2")
  soft(I[165], "CFrame", CFrame.new(0, 1.6, 0, -0.1147, 0.084, 0.9898, 0.927, 0.3673, 0.0762, -0.3572, 0.9263, -0.12))
  soft(I[165], "Size", Vector3.new(0.6323, 0.852, 0.5846))
  soft(I[165], "Color", Color3.new(1, 1, 1))
  soft(I[165], "Material", Enum.Material.SmoothPlastic)
  soft(I[165], "Transparency", 1)
  pcall(function() I[165].DoubleSided = true end)
  I[165].Anchored = true; I[165].CanCollide = false; I[165].CanQuery = false; I[165].CanTouch = false; I[165].CastShadow = false
  I[165].Parent = folder
  I[166] = Instance.new("SurfaceAppearance"); I[166].Name = "Look"
  I[166]:SetAttribute("SimPath", "Hang2.Look")
  soft(I[166], "Color", Color3.new(0.86, 0.93, 1))
  I[166].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[166], tex(assets, "sim:cc_ice__em"))
  soft(I[166], "EmissiveStrength", 1.2)
  soft(I[166], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[166].Parent = I[165]
  I[167] = Instance.new("Attachment"); I[167].Name = "A"
  I[167]:SetAttribute("SimPath", "Hang2.A")
  soft(I[167], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[167].Parent = I[165]
  I[168] = Instance.new("ParticleEmitter"); I[168].Name = "Tiny"
  I[168]:SetAttribute("SimPath", "Hang2.A.Tiny")
  soft(I[168], "Brightness", 4)
  soft(I[168], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[168], "Enabled", true)
  soft(I[168], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[168], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[168], "FlipbookStartRandom", true)
  soft(I[168], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[168], "LightEmission", 1)
  soft(I[168], "LightInfluence", 0)
  soft(I[168], "LockedToPart", true)
  soft(I[168], "Rate", 0)
  soft(I[168], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 0.7583, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[168], "Speed", NumberRange.new(0, 0))
  I[168].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[168], "ZOffset", 2)
  I[168].Rate = 0
  I[168].Parent = I[167]
  I[169] = Instance.new("Part"); I[169].Name = "Ting2"
  I[169]:SetAttribute("SimPath", "Ting2")
  soft(I[169], "CFrame", CFrame.new(0.4043, 0.45, -4.6021, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[169], "Size", Vector3.new(1, 1, 1))
  soft(I[169], "Transparency", 1)
  I[169].Anchored = true; I[169].CanCollide = false; I[169].CanQuery = false; I[169].CanTouch = false; I[169].CastShadow = false
  I[169].Parent = folder
  I[170] = Instance.new("Attachment"); I[170].Name = "A"
  I[170]:SetAttribute("SimPath", "Ting2.A")
  soft(I[170], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[170].Parent = I[169]
  I[171] = Instance.new("ParticleEmitter"); I[171].Name = "Ring"
  I[171]:SetAttribute("SimPath", "Ting2.A.Ring")
  soft(I[171], "Brightness", 5)
  soft(I[171], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[171], "Enabled", true)
  soft(I[171], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[171], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[171], "FlipbookBlendFrames", false)
  soft(I[171], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[171], "LightEmission", 0.3)
  soft(I[171], "LightInfluence", 0)
  soft(I[171], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[171], "Rate", 0)
  soft(I[171], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(1, 2.1, 0)}))
  soft(I[171], "Speed", NumberRange.new(0.01, 0.01))
  I[171].Texture = tex(assets, "sim:ring_paint_4x4")
  I[171].Rate = 0
  I[171].Parent = I[170]
  I[172] = Instance.new("ParticleEmitter"); I[172].Name = "Star"
  I[172]:SetAttribute("SimPath", "Ting2.A.Star")
  soft(I[172], "Brightness", 4)
  soft(I[172], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[172], "Enabled", true)
  soft(I[172], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[172], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[172], "FlipbookStartRandom", true)
  soft(I[172], "Lifetime", NumberRange.new(0.2, 0.2))
  soft(I[172], "LightEmission", 1)
  soft(I[172], "LightInfluence", 0)
  soft(I[172], "Rate", 0)
  soft(I[172], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.3, 1.4, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[172], "Speed", NumberRange.new(0, 0))
  I[172].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[172], "ZOffset", 2)
  I[172].Rate = 0
  I[172].Parent = I[170]
  I[173] = meshPart(assets, "sim:cc_chunk_0"); I[173].Name = "Hang3"
  I[173]:SetAttribute("SimPath", "Hang3")
  soft(I[173], "CFrame", CFrame.new(0, 1.6, 0, -0.9014, 0.3614, -0.2384, 0.4057, 0.8973, -0.174, 0.151, -0.2535, -0.9555))
  soft(I[173], "Size", Vector3.new(0.6729, 1.0827, 0.6099))
  soft(I[173], "Color", Color3.new(1, 1, 1))
  soft(I[173], "Material", Enum.Material.SmoothPlastic)
  soft(I[173], "Transparency", 1)
  pcall(function() I[173].DoubleSided = true end)
  I[173].Anchored = true; I[173].CanCollide = false; I[173].CanQuery = false; I[173].CanTouch = false; I[173].CastShadow = false
  I[173].Parent = folder
  I[174] = Instance.new("SurfaceAppearance"); I[174].Name = "Look"
  I[174]:SetAttribute("SimPath", "Hang3.Look")
  soft(I[174], "Color", Color3.new(0.86, 0.93, 1))
  I[174].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[174], tex(assets, "sim:cc_ice__em"))
  soft(I[174], "EmissiveStrength", 1.2)
  soft(I[174], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[174].Parent = I[173]
  I[175] = Instance.new("Attachment"); I[175].Name = "A"
  I[175]:SetAttribute("SimPath", "Hang3.A")
  soft(I[175], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[175].Parent = I[173]
  I[176] = Instance.new("ParticleEmitter"); I[176].Name = "Tiny"
  I[176]:SetAttribute("SimPath", "Hang3.A.Tiny")
  soft(I[176], "Brightness", 4)
  soft(I[176], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[176], "Enabled", true)
  soft(I[176], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[176], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[176], "FlipbookStartRandom", true)
  soft(I[176], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[176], "LightEmission", 1)
  soft(I[176], "LightInfluence", 0)
  soft(I[176], "LockedToPart", true)
  soft(I[176], "Rate", 0)
  soft(I[176], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 0.9669, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[176], "Speed", NumberRange.new(0, 0))
  I[176].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[176], "ZOffset", 2)
  I[176].Rate = 0
  I[176].Parent = I[175]
  I[177] = meshPart(assets, "sim:cc_chunk_1"); I[177].Name = "Hang4"
  I[177]:SetAttribute("SimPath", "Hang4")
  soft(I[177], "CFrame", CFrame.new(0, 1.6, 0, 0.2994, 0.1601, -0.9406, -0.5616, 0.8266, -0.038, 0.7714, 0.5396, 0.3373))
  soft(I[177], "Size", Vector3.new(0.4715, 0.7328, 0.3626))
  soft(I[177], "Color", Color3.new(1, 1, 1))
  soft(I[177], "Material", Enum.Material.SmoothPlastic)
  soft(I[177], "Transparency", 1)
  pcall(function() I[177].DoubleSided = true end)
  I[177].Anchored = true; I[177].CanCollide = false; I[177].CanQuery = false; I[177].CanTouch = false; I[177].CastShadow = false
  I[177].Parent = folder
  I[178] = Instance.new("SurfaceAppearance"); I[178].Name = "Look"
  I[178]:SetAttribute("SimPath", "Hang4.Look")
  soft(I[178], "Color", Color3.new(0.86, 0.93, 1))
  I[178].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[178], tex(assets, "sim:cc_ice__em"))
  soft(I[178], "EmissiveStrength", 1.2)
  soft(I[178], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[178].Parent = I[177]
  I[179] = Instance.new("Attachment"); I[179].Name = "A"
  I[179]:SetAttribute("SimPath", "Hang4.A")
  soft(I[179], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[179].Parent = I[177]
  I[180] = Instance.new("ParticleEmitter"); I[180].Name = "Tiny"
  I[180]:SetAttribute("SimPath", "Hang4.A.Tiny")
  soft(I[180], "Brightness", 4)
  soft(I[180], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[180], "Enabled", true)
  soft(I[180], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[180], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[180], "FlipbookStartRandom", true)
  soft(I[180], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[180], "LightEmission", 1)
  soft(I[180], "LightInfluence", 0)
  soft(I[180], "LockedToPart", true)
  soft(I[180], "Rate", 0)
  soft(I[180], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 0.6529, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[180], "Speed", NumberRange.new(0, 0))
  I[180].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[180], "ZOffset", 2)
  I[180].Rate = 0
  I[180].Parent = I[179]
  I[181] = Instance.new("Part"); I[181].Name = "Ting4"
  I[181]:SetAttribute("SimPath", "Ting4")
  soft(I[181], "CFrame", CFrame.new(-2.8949, 0.45, -0.5124, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[181], "Size", Vector3.new(1, 1, 1))
  soft(I[181], "Transparency", 1)
  I[181].Anchored = true; I[181].CanCollide = false; I[181].CanQuery = false; I[181].CanTouch = false; I[181].CastShadow = false
  I[181].Parent = folder
  I[182] = Instance.new("Attachment"); I[182].Name = "A"
  I[182]:SetAttribute("SimPath", "Ting4.A")
  soft(I[182], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[182].Parent = I[181]
  I[183] = Instance.new("ParticleEmitter"); I[183].Name = "Ring"
  I[183]:SetAttribute("SimPath", "Ting4.A.Ring")
  soft(I[183], "Brightness", 5)
  soft(I[183], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[183], "Enabled", true)
  soft(I[183], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[183], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[183], "FlipbookBlendFrames", false)
  soft(I[183], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[183], "LightEmission", 0.3)
  soft(I[183], "LightInfluence", 0)
  soft(I[183], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[183], "Rate", 0)
  soft(I[183], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(1, 2.1, 0)}))
  soft(I[183], "Speed", NumberRange.new(0.01, 0.01))
  I[183].Texture = tex(assets, "sim:ring_paint_4x4")
  I[183].Rate = 0
  I[183].Parent = I[182]
  I[184] = Instance.new("ParticleEmitter"); I[184].Name = "Star"
  I[184]:SetAttribute("SimPath", "Ting4.A.Star")
  soft(I[184], "Brightness", 4)
  soft(I[184], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[184], "Enabled", true)
  soft(I[184], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[184], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[184], "FlipbookStartRandom", true)
  soft(I[184], "Lifetime", NumberRange.new(0.2, 0.2))
  soft(I[184], "LightEmission", 1)
  soft(I[184], "LightInfluence", 0)
  soft(I[184], "Rate", 0)
  soft(I[184], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.3, 1.4, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[184], "Speed", NumberRange.new(0, 0))
  I[184].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[184], "ZOffset", 2)
  I[184].Rate = 0
  I[184].Parent = I[182]
  I[185] = meshPart(assets, "sim:cc_chunk_2"); I[185].Name = "Hang5"
  I[185]:SetAttribute("SimPath", "Hang5")
  soft(I[185], "CFrame", CFrame.new(0, 1.6, 0, 0.5256, 0.1885, -0.8296, -0.6085, 0.7648, -0.2117, 0.5946, 0.6161, 0.5167))
  soft(I[185], "Size", Vector3.new(0.8422, 1.1348, 0.7787))
  soft(I[185], "Color", Color3.new(1, 1, 1))
  soft(I[185], "Material", Enum.Material.SmoothPlastic)
  soft(I[185], "Transparency", 1)
  pcall(function() I[185].DoubleSided = true end)
  I[185].Anchored = true; I[185].CanCollide = false; I[185].CanQuery = false; I[185].CanTouch = false; I[185].CastShadow = false
  I[185].Parent = folder
  I[186] = Instance.new("SurfaceAppearance"); I[186].Name = "Look"
  I[186]:SetAttribute("SimPath", "Hang5.Look")
  soft(I[186], "Color", Color3.new(0.86, 0.93, 1))
  I[186].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[186], tex(assets, "sim:cc_ice__em"))
  soft(I[186], "EmissiveStrength", 1.2)
  soft(I[186], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[186].Parent = I[185]
  I[187] = Instance.new("Attachment"); I[187].Name = "A"
  I[187]:SetAttribute("SimPath", "Hang5.A")
  soft(I[187], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[187].Parent = I[185]
  I[188] = Instance.new("ParticleEmitter"); I[188].Name = "Tiny"
  I[188]:SetAttribute("SimPath", "Hang5.A.Tiny")
  soft(I[188], "Brightness", 4)
  soft(I[188], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[188], "Enabled", true)
  soft(I[188], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[188], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[188], "FlipbookStartRandom", true)
  soft(I[188], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[188], "LightEmission", 1)
  soft(I[188], "LightInfluence", 0)
  soft(I[188], "LockedToPart", true)
  soft(I[188], "Rate", 0)
  soft(I[188], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 1.01, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[188], "Speed", NumberRange.new(0, 0))
  I[188].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[188], "ZOffset", 2)
  I[188].Rate = 0
  I[188].Parent = I[187]
  I[189] = meshPart(assets, "sim:cc_chunk_0"); I[189].Name = "Hang6"
  I[189]:SetAttribute("SimPath", "Hang6")
  soft(I[189], "CFrame", CFrame.new(0, 1.6, 0, 0.3352, 0.0386, -0.9413, -0.6427, 0.7399, -0.1985, 0.6889, 0.6716, 0.2729))
  soft(I[189], "Size", Vector3.new(0.4137, 0.6656, 0.375))
  soft(I[189], "Color", Color3.new(1, 1, 1))
  soft(I[189], "Material", Enum.Material.SmoothPlastic)
  soft(I[189], "Transparency", 1)
  pcall(function() I[189].DoubleSided = true end)
  I[189].Anchored = true; I[189].CanCollide = false; I[189].CanQuery = false; I[189].CanTouch = false; I[189].CastShadow = false
  I[189].Parent = folder
  I[190] = Instance.new("SurfaceAppearance"); I[190].Name = "Look"
  I[190]:SetAttribute("SimPath", "Hang6.Look")
  soft(I[190], "Color", Color3.new(0.86, 0.93, 1))
  I[190].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[190], tex(assets, "sim:cc_ice__em"))
  soft(I[190], "EmissiveStrength", 1.2)
  soft(I[190], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[190].Parent = I[189]
  I[191] = Instance.new("Attachment"); I[191].Name = "A"
  I[191]:SetAttribute("SimPath", "Hang6.A")
  soft(I[191], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[191].Parent = I[189]
  I[192] = Instance.new("ParticleEmitter"); I[192].Name = "Tiny"
  I[192]:SetAttribute("SimPath", "Hang6.A.Tiny")
  soft(I[192], "Brightness", 4)
  soft(I[192], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[192], "Enabled", true)
  soft(I[192], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[192], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[192], "FlipbookStartRandom", true)
  soft(I[192], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[192], "LightEmission", 1)
  soft(I[192], "LightInfluence", 0)
  soft(I[192], "LockedToPart", true)
  soft(I[192], "Rate", 0)
  soft(I[192], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 0.5945, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[192], "Speed", NumberRange.new(0, 0))
  I[192].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[192], "ZOffset", 2)
  I[192].Rate = 0
  I[192].Parent = I[191]
  I[193] = Instance.new("Part"); I[193].Name = "Ting6"
  I[193]:SetAttribute("SimPath", "Ting6")
  soft(I[193], "CFrame", CFrame.new(-1.3083, 0.45, 4.8668, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[193], "Size", Vector3.new(1, 1, 1))
  soft(I[193], "Transparency", 1)
  I[193].Anchored = true; I[193].CanCollide = false; I[193].CanQuery = false; I[193].CanTouch = false; I[193].CastShadow = false
  I[193].Parent = folder
  I[194] = Instance.new("Attachment"); I[194].Name = "A"
  I[194]:SetAttribute("SimPath", "Ting6.A")
  soft(I[194], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[194].Parent = I[193]
  I[195] = Instance.new("ParticleEmitter"); I[195].Name = "Ring"
  I[195]:SetAttribute("SimPath", "Ting6.A.Ring")
  soft(I[195], "Brightness", 5)
  soft(I[195], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[195], "Enabled", true)
  soft(I[195], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[195], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[195], "FlipbookBlendFrames", false)
  soft(I[195], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[195], "LightEmission", 0.3)
  soft(I[195], "LightInfluence", 0)
  soft(I[195], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[195], "Rate", 0)
  soft(I[195], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(1, 2.1, 0)}))
  soft(I[195], "Speed", NumberRange.new(0.01, 0.01))
  I[195].Texture = tex(assets, "sim:ring_paint_4x4")
  I[195].Rate = 0
  I[195].Parent = I[194]
  I[196] = Instance.new("ParticleEmitter"); I[196].Name = "Star"
  I[196]:SetAttribute("SimPath", "Ting6.A.Star")
  soft(I[196], "Brightness", 4)
  soft(I[196], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[196], "Enabled", true)
  soft(I[196], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[196], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[196], "FlipbookStartRandom", true)
  soft(I[196], "Lifetime", NumberRange.new(0.2, 0.2))
  soft(I[196], "LightEmission", 1)
  soft(I[196], "LightInfluence", 0)
  soft(I[196], "Rate", 0)
  soft(I[196], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.3, 1.4, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[196], "Speed", NumberRange.new(0, 0))
  I[196].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[196], "ZOffset", 2)
  I[196].Rate = 0
  I[196].Parent = I[194]
  I[197] = meshPart(assets, "sim:cc_chunk_1"); I[197].Name = "Hang7"
  I[197]:SetAttribute("SimPath", "Hang7")
  soft(I[197], "CFrame", CFrame.new(0, 1.6, 0, -0.5994, -0.2803, -0.7498, 0.0613, 0.9179, -0.3921, 0.7981, -0.281, -0.533))
  soft(I[197], "Size", Vector3.new(0.4296, 0.6676, 0.3304))
  soft(I[197], "Color", Color3.new(1, 1, 1))
  soft(I[197], "Material", Enum.Material.SmoothPlastic)
  soft(I[197], "Transparency", 1)
  pcall(function() I[197].DoubleSided = true end)
  I[197].Anchored = true; I[197].CanCollide = false; I[197].CanQuery = false; I[197].CanTouch = false; I[197].CastShadow = false
  I[197].Parent = folder
  I[198] = Instance.new("SurfaceAppearance"); I[198].Name = "Look"
  I[198]:SetAttribute("SimPath", "Hang7.Look")
  soft(I[198], "Color", Color3.new(0.86, 0.93, 1))
  I[198].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[198], tex(assets, "sim:cc_ice__em"))
  soft(I[198], "EmissiveStrength", 1.2)
  soft(I[198], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[198].Parent = I[197]
  I[199] = Instance.new("Attachment"); I[199].Name = "A"
  I[199]:SetAttribute("SimPath", "Hang7.A")
  soft(I[199], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[199].Parent = I[197]
  I[200] = Instance.new("ParticleEmitter"); I[200].Name = "Tiny"
  I[200]:SetAttribute("SimPath", "Hang7.A.Tiny")
  soft(I[200], "Brightness", 4)
  soft(I[200], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[200], "Enabled", true)
  soft(I[200], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[200], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[200], "FlipbookStartRandom", true)
  soft(I[200], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[200], "LightEmission", 1)
  soft(I[200], "LightInfluence", 0)
  soft(I[200], "LockedToPart", true)
  soft(I[200], "Rate", 0)
  soft(I[200], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 0.5949, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[200], "Speed", NumberRange.new(0, 0))
  I[200].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[200], "ZOffset", 2)
  I[200].Rate = 0
  I[200].Parent = I[199]
  I[201] = meshPart(assets, "sim:cc_chunk_2"); I[201].Name = "Hang8"
  I[201]:SetAttribute("SimPath", "Hang8")
  soft(I[201], "CFrame", CFrame.new(0, 1.6, 0, 0.2878, -0.0971, 0.9527, 0.4808, 0.8751, -0.056, -0.8283, 0.4742, 0.2986))
  soft(I[201], "Size", Vector3.new(0.9144, 1.232, 0.8454))
  soft(I[201], "Color", Color3.new(1, 1, 1))
  soft(I[201], "Material", Enum.Material.SmoothPlastic)
  soft(I[201], "Transparency", 1)
  pcall(function() I[201].DoubleSided = true end)
  I[201].Anchored = true; I[201].CanCollide = false; I[201].CanQuery = false; I[201].CanTouch = false; I[201].CastShadow = false
  I[201].Parent = folder
  I[202] = Instance.new("SurfaceAppearance"); I[202].Name = "Look"
  I[202]:SetAttribute("SimPath", "Hang8.Look")
  soft(I[202], "Color", Color3.new(0.86, 0.93, 1))
  I[202].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[202], tex(assets, "sim:cc_ice__em"))
  soft(I[202], "EmissiveStrength", 1.2)
  soft(I[202], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[202].Parent = I[201]
  I[203] = Instance.new("Attachment"); I[203].Name = "A"
  I[203]:SetAttribute("SimPath", "Hang8.A")
  soft(I[203], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[203].Parent = I[201]
  I[204] = Instance.new("ParticleEmitter"); I[204].Name = "Tiny"
  I[204]:SetAttribute("SimPath", "Hang8.A.Tiny")
  soft(I[204], "Brightness", 4)
  soft(I[204], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[204], "Enabled", true)
  soft(I[204], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[204], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[204], "FlipbookStartRandom", true)
  soft(I[204], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[204], "LightEmission", 1)
  soft(I[204], "LightInfluence", 0)
  soft(I[204], "LockedToPart", true)
  soft(I[204], "Rate", 0)
  soft(I[204], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 1.0966, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[204], "Speed", NumberRange.new(0, 0))
  I[204].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[204], "ZOffset", 2)
  I[204].Rate = 0
  I[204].Parent = I[203]
  I[205] = Instance.new("Part"); I[205].Name = "Ting8"
  I[205]:SetAttribute("SimPath", "Ting8")
  soft(I[205], "CFrame", CFrame.new(3.1563, 0.45, 1.1529, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[205], "Size", Vector3.new(1, 1, 1))
  soft(I[205], "Transparency", 1)
  I[205].Anchored = true; I[205].CanCollide = false; I[205].CanQuery = false; I[205].CanTouch = false; I[205].CastShadow = false
  I[205].Parent = folder
  I[206] = Instance.new("Attachment"); I[206].Name = "A"
  I[206]:SetAttribute("SimPath", "Ting8.A")
  soft(I[206], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[206].Parent = I[205]
  I[207] = Instance.new("ParticleEmitter"); I[207].Name = "Ring"
  I[207]:SetAttribute("SimPath", "Ting8.A.Ring")
  soft(I[207], "Brightness", 5)
  soft(I[207], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[207], "Enabled", true)
  soft(I[207], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[207], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[207], "FlipbookBlendFrames", false)
  soft(I[207], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[207], "LightEmission", 0.3)
  soft(I[207], "LightInfluence", 0)
  soft(I[207], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[207], "Rate", 0)
  soft(I[207], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(1, 2.1, 0)}))
  soft(I[207], "Speed", NumberRange.new(0.01, 0.01))
  I[207].Texture = tex(assets, "sim:ring_paint_4x4")
  I[207].Rate = 0
  I[207].Parent = I[206]
  I[208] = Instance.new("ParticleEmitter"); I[208].Name = "Star"
  I[208]:SetAttribute("SimPath", "Ting8.A.Star")
  soft(I[208], "Brightness", 4)
  soft(I[208], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[208], "Enabled", true)
  soft(I[208], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[208], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[208], "FlipbookStartRandom", true)
  soft(I[208], "Lifetime", NumberRange.new(0.2, 0.2))
  soft(I[208], "LightEmission", 1)
  soft(I[208], "LightInfluence", 0)
  soft(I[208], "Rate", 0)
  soft(I[208], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.3, 1.4, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[208], "Speed", NumberRange.new(0, 0))
  I[208].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[208], "ZOffset", 2)
  I[208].Rate = 0
  I[208].Parent = I[206]
  I[209] = meshPart(assets, "sim:cc_chunk_0"); I[209].Name = "Hang9"
  I[209]:SetAttribute("SimPath", "Hang9")
  soft(I[209], "CFrame", CFrame.new(0, 1.6, 0, 0.8423, -0.0259, -0.5384, -0.4047, 0.6294, -0.6634, 0.356, 0.7767, 0.5196))
  soft(I[209], "Size", Vector3.new(0.5225, 0.8407, 0.4736))
  soft(I[209], "Color", Color3.new(1, 1, 1))
  soft(I[209], "Material", Enum.Material.SmoothPlastic)
  soft(I[209], "Transparency", 1)
  pcall(function() I[209].DoubleSided = true end)
  I[209].Anchored = true; I[209].CanCollide = false; I[209].CanQuery = false; I[209].CanTouch = false; I[209].CastShadow = false
  I[209].Parent = folder
  I[210] = Instance.new("SurfaceAppearance"); I[210].Name = "Look"
  I[210]:SetAttribute("SimPath", "Hang9.Look")
  soft(I[210], "Color", Color3.new(0.86, 0.93, 1))
  I[210].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[210], tex(assets, "sim:cc_ice__em"))
  soft(I[210], "EmissiveStrength", 1.2)
  soft(I[210], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[210].Parent = I[209]
  I[211] = Instance.new("Attachment"); I[211].Name = "A"
  I[211]:SetAttribute("SimPath", "Hang9.A")
  soft(I[211], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[211].Parent = I[209]
  I[212] = Instance.new("ParticleEmitter"); I[212].Name = "Tiny"
  I[212]:SetAttribute("SimPath", "Hang9.A.Tiny")
  soft(I[212], "Brightness", 4)
  soft(I[212], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[212], "Enabled", true)
  soft(I[212], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[212], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[212], "FlipbookStartRandom", true)
  soft(I[212], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[212], "LightEmission", 1)
  soft(I[212], "LightInfluence", 0)
  soft(I[212], "LockedToPart", true)
  soft(I[212], "Rate", 0)
  soft(I[212], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 0.7508, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[212], "Speed", NumberRange.new(0, 0))
  I[212].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[212], "ZOffset", 2)
  I[212].Rate = 0
  I[212].Parent = I[211]
  I[213] = meshPart(assets, "sim:cc_chunk_1"); I[213].Name = "Hang10"
  I[213]:SetAttribute("SimPath", "Hang10")
  soft(I[213], "CFrame", CFrame.new(0, 1.6, 0, 0.1853, -0.2871, -0.9398, 0.5639, 0.8143, -0.1376, 0.8048, -0.5044, 0.3128))
  soft(I[213], "Size", Vector3.new(0.6622, 1.0293, 0.5094))
  soft(I[213], "Color", Color3.new(1, 1, 1))
  soft(I[213], "Material", Enum.Material.SmoothPlastic)
  soft(I[213], "Transparency", 1)
  pcall(function() I[213].DoubleSided = true end)
  I[213].Anchored = true; I[213].CanCollide = false; I[213].CanQuery = false; I[213].CanTouch = false; I[213].CastShadow = false
  I[213].Parent = folder
  I[214] = Instance.new("SurfaceAppearance"); I[214].Name = "Look"
  I[214]:SetAttribute("SimPath", "Hang10.Look")
  soft(I[214], "Color", Color3.new(0.86, 0.93, 1))
  I[214].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[214], tex(assets, "sim:cc_ice__em"))
  soft(I[214], "EmissiveStrength", 1.2)
  soft(I[214], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[214].Parent = I[213]
  I[215] = Instance.new("Attachment"); I[215].Name = "A"
  I[215]:SetAttribute("SimPath", "Hang10.A")
  soft(I[215], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[215].Parent = I[213]
  I[216] = Instance.new("ParticleEmitter"); I[216].Name = "Tiny"
  I[216]:SetAttribute("SimPath", "Hang10.A.Tiny")
  soft(I[216], "Brightness", 4)
  soft(I[216], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[216], "Enabled", true)
  soft(I[216], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[216], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[216], "FlipbookStartRandom", true)
  soft(I[216], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[216], "LightEmission", 1)
  soft(I[216], "LightInfluence", 0)
  soft(I[216], "LockedToPart", true)
  soft(I[216], "Rate", 0)
  soft(I[216], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 0.9171, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[216], "Speed", NumberRange.new(0, 0))
  I[216].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[216], "ZOffset", 2)
  I[216].Rate = 0
  I[216].Parent = I[215]
  I[217] = Instance.new("Part"); I[217].Name = "Ting10"
  I[217]:SetAttribute("SimPath", "Ting10")
  soft(I[217], "CFrame", CFrame.new(2.3142, 0.45, -4.9455, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[217], "Size", Vector3.new(1, 1, 1))
  soft(I[217], "Transparency", 1)
  I[217].Anchored = true; I[217].CanCollide = false; I[217].CanQuery = false; I[217].CanTouch = false; I[217].CastShadow = false
  I[217].Parent = folder
  I[218] = Instance.new("Attachment"); I[218].Name = "A"
  I[218]:SetAttribute("SimPath", "Ting10.A")
  soft(I[218], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[218].Parent = I[217]
  I[219] = Instance.new("ParticleEmitter"); I[219].Name = "Ring"
  I[219]:SetAttribute("SimPath", "Ting10.A.Ring")
  soft(I[219], "Brightness", 5)
  soft(I[219], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[219], "Enabled", true)
  soft(I[219], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[219], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[219], "FlipbookBlendFrames", false)
  soft(I[219], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[219], "LightEmission", 0.3)
  soft(I[219], "LightInfluence", 0)
  soft(I[219], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[219], "Rate", 0)
  soft(I[219], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(1, 2.1, 0)}))
  soft(I[219], "Speed", NumberRange.new(0.01, 0.01))
  I[219].Texture = tex(assets, "sim:ring_paint_4x4")
  I[219].Rate = 0
  I[219].Parent = I[218]
  I[220] = Instance.new("ParticleEmitter"); I[220].Name = "Star"
  I[220]:SetAttribute("SimPath", "Ting10.A.Star")
  soft(I[220], "Brightness", 4)
  soft(I[220], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[220], "Enabled", true)
  soft(I[220], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[220], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[220], "FlipbookStartRandom", true)
  soft(I[220], "Lifetime", NumberRange.new(0.2, 0.2))
  soft(I[220], "LightEmission", 1)
  soft(I[220], "LightInfluence", 0)
  soft(I[220], "Rate", 0)
  soft(I[220], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.3, 1.4, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[220], "Speed", NumberRange.new(0, 0))
  I[220].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[220], "ZOffset", 2)
  I[220].Rate = 0
  I[220].Parent = I[218]
  I[221] = meshPart(assets, "sim:cc_chunk_2"); I[221].Name = "Hang11"
  I[221]:SetAttribute("SimPath", "Hang11")
  soft(I[221], "CFrame", CFrame.new(0, 1.6, 0, -0.7361, -0.3198, -0.5966, -0.2251, 0.9469, -0.2297, 0.6384, -0.0348, -0.7689))
  soft(I[221], "Size", Vector3.new(0.4642, 0.6254, 0.4292))
  soft(I[221], "Color", Color3.new(1, 1, 1))
  soft(I[221], "Material", Enum.Material.SmoothPlastic)
  soft(I[221], "Transparency", 1)
  pcall(function() I[221].DoubleSided = true end)
  I[221].Anchored = true; I[221].CanCollide = false; I[221].CanQuery = false; I[221].CanTouch = false; I[221].CastShadow = false
  I[221].Parent = folder
  I[222] = Instance.new("SurfaceAppearance"); I[222].Name = "Look"
  I[222]:SetAttribute("SimPath", "Hang11.Look")
  soft(I[222], "Color", Color3.new(0.86, 0.93, 1))
  I[222].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[222], tex(assets, "sim:cc_ice__em"))
  soft(I[222], "EmissiveStrength", 1.2)
  soft(I[222], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[222].Parent = I[221]
  I[223] = Instance.new("Attachment"); I[223].Name = "A"
  I[223]:SetAttribute("SimPath", "Hang11.A")
  soft(I[223], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[223].Parent = I[221]
  I[224] = Instance.new("ParticleEmitter"); I[224].Name = "Tiny"
  I[224]:SetAttribute("SimPath", "Hang11.A.Tiny")
  soft(I[224], "Brightness", 4)
  soft(I[224], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[224], "Enabled", true)
  soft(I[224], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[224], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[224], "FlipbookStartRandom", true)
  soft(I[224], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[224], "LightEmission", 1)
  soft(I[224], "LightInfluence", 0)
  soft(I[224], "LockedToPart", true)
  soft(I[224], "Rate", 0)
  soft(I[224], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 0.5566, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[224], "Speed", NumberRange.new(0, 0))
  I[224].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[224], "ZOffset", 2)
  I[224].Rate = 0
  I[224].Parent = I[223]
  I[225] = meshPart(assets, "sim:cc_chunk_0"); I[225].Name = "Hang12"
  I[225]:SetAttribute("SimPath", "Hang12")
  soft(I[225], "CFrame", CFrame.new(0, 1.6, 0, 0.7283, -0.0386, -0.6842, 0.552, 0.6246, 0.5524, 0.406, -0.78, 0.4762))
  soft(I[225], "Size", Vector3.new(0.6156, 0.9905, 0.558))
  soft(I[225], "Color", Color3.new(1, 1, 1))
  soft(I[225], "Material", Enum.Material.SmoothPlastic)
  soft(I[225], "Transparency", 1)
  pcall(function() I[225].DoubleSided = true end)
  I[225].Anchored = true; I[225].CanCollide = false; I[225].CanQuery = false; I[225].CanTouch = false; I[225].CastShadow = false
  I[225].Parent = folder
  I[226] = Instance.new("SurfaceAppearance"); I[226].Name = "Look"
  I[226]:SetAttribute("SimPath", "Hang12.Look")
  soft(I[226], "Color", Color3.new(0.86, 0.93, 1))
  I[226].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[226], tex(assets, "sim:cc_ice__em"))
  soft(I[226], "EmissiveStrength", 1.2)
  soft(I[226], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[226].Parent = I[225]
  I[227] = Instance.new("Attachment"); I[227].Name = "A"
  I[227]:SetAttribute("SimPath", "Hang12.A")
  soft(I[227], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[227].Parent = I[225]
  I[228] = Instance.new("ParticleEmitter"); I[228].Name = "Tiny"
  I[228]:SetAttribute("SimPath", "Hang12.A.Tiny")
  soft(I[228], "Brightness", 4)
  soft(I[228], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[228], "Enabled", true)
  soft(I[228], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[228], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[228], "FlipbookStartRandom", true)
  soft(I[228], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[228], "LightEmission", 1)
  soft(I[228], "LightInfluence", 0)
  soft(I[228], "LockedToPart", true)
  soft(I[228], "Rate", 0)
  soft(I[228], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 0.8847, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[228], "Speed", NumberRange.new(0, 0))
  I[228].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[228], "ZOffset", 2)
  I[228].Rate = 0
  I[228].Parent = I[227]
  I[229] = Instance.new("Part"); I[229].Name = "Ting12"
  I[229]:SetAttribute("SimPath", "Ting12")
  soft(I[229], "CFrame", CFrame.new(-3.2708, 0.45, -1.8952, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[229], "Size", Vector3.new(1, 1, 1))
  soft(I[229], "Transparency", 1)
  I[229].Anchored = true; I[229].CanCollide = false; I[229].CanQuery = false; I[229].CanTouch = false; I[229].CastShadow = false
  I[229].Parent = folder
  I[230] = Instance.new("Attachment"); I[230].Name = "A"
  I[230]:SetAttribute("SimPath", "Ting12.A")
  soft(I[230], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[230].Parent = I[229]
  I[231] = Instance.new("ParticleEmitter"); I[231].Name = "Ring"
  I[231]:SetAttribute("SimPath", "Ting12.A.Ring")
  soft(I[231], "Brightness", 5)
  soft(I[231], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[231], "Enabled", true)
  soft(I[231], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[231], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[231], "FlipbookBlendFrames", false)
  soft(I[231], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[231], "LightEmission", 0.3)
  soft(I[231], "LightInfluence", 0)
  soft(I[231], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[231], "Rate", 0)
  soft(I[231], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(1, 2.1, 0)}))
  soft(I[231], "Speed", NumberRange.new(0.01, 0.01))
  I[231].Texture = tex(assets, "sim:ring_paint_4x4")
  I[231].Rate = 0
  I[231].Parent = I[230]
  I[232] = Instance.new("ParticleEmitter"); I[232].Name = "Star"
  I[232]:SetAttribute("SimPath", "Ting12.A.Star")
  soft(I[232], "Brightness", 4)
  soft(I[232], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[232], "Enabled", true)
  soft(I[232], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[232], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[232], "FlipbookStartRandom", true)
  soft(I[232], "Lifetime", NumberRange.new(0.2, 0.2))
  soft(I[232], "LightEmission", 1)
  soft(I[232], "LightInfluence", 0)
  soft(I[232], "Rate", 0)
  soft(I[232], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.3, 1.4, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[232], "Speed", NumberRange.new(0, 0))
  I[232].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[232], "ZOffset", 2)
  I[232].Rate = 0
  I[232].Parent = I[230]
  I[233] = meshPart(assets, "sim:cc_chunk_1"); I[233].Name = "Hang13"
  I[233]:SetAttribute("SimPath", "Hang13")
  soft(I[233], "CFrame", CFrame.new(0, 1.6, 0, -0.3068, -0.2266, 0.9244, -0.3114, 0.9417, 0.1275, -0.8994, -0.2488, -0.3595))
  soft(I[233], "Size", Vector3.new(0.4393, 0.6828, 0.3379))
  soft(I[233], "Color", Color3.new(1, 1, 1))
  soft(I[233], "Material", Enum.Material.SmoothPlastic)
  soft(I[233], "Transparency", 1)
  pcall(function() I[233].DoubleSided = true end)
  I[233].Anchored = true; I[233].CanCollide = false; I[233].CanQuery = false; I[233].CanTouch = false; I[233].CastShadow = false
  I[233].Parent = folder
  I[234] = Instance.new("SurfaceAppearance"); I[234].Name = "Look"
  I[234]:SetAttribute("SimPath", "Hang13.Look")
  soft(I[234], "Color", Color3.new(0.86, 0.93, 1))
  I[234].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[234], tex(assets, "sim:cc_ice__em"))
  soft(I[234], "EmissiveStrength", 1.2)
  soft(I[234], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[234].Parent = I[233]
  I[235] = Instance.new("Attachment"); I[235].Name = "A"
  I[235]:SetAttribute("SimPath", "Hang13.A")
  soft(I[235], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[235].Parent = I[233]
  I[236] = Instance.new("ParticleEmitter"); I[236].Name = "Tiny"
  I[236]:SetAttribute("SimPath", "Hang13.A.Tiny")
  soft(I[236], "Brightness", 4)
  soft(I[236], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[236], "Enabled", true)
  soft(I[236], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[236], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[236], "FlipbookStartRandom", true)
  soft(I[236], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[236], "LightEmission", 1)
  soft(I[236], "LightInfluence", 0)
  soft(I[236], "LockedToPart", true)
  soft(I[236], "Rate", 0)
  soft(I[236], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 0.6083, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[236], "Speed", NumberRange.new(0, 0))
  I[236].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[236], "ZOffset", 2)
  I[236].Rate = 0
  I[236].Parent = I[235]
  I[237] = meshPart(assets, "sim:cc_chunk_2"); I[237].Name = "Hang14"
  I[237]:SetAttribute("SimPath", "Hang14")
  soft(I[237], "CFrame", CFrame.new(0, 1.6, 0, 0.1798, -0.1728, 0.9684, 0.0233, 0.9849, 0.1714, -0.9834, -0.0083, 0.1811))
  soft(I[237], "Size", Vector3.new(0.6863, 0.9247, 0.6345))
  soft(I[237], "Color", Color3.new(1, 1, 1))
  soft(I[237], "Material", Enum.Material.SmoothPlastic)
  soft(I[237], "Transparency", 1)
  pcall(function() I[237].DoubleSided = true end)
  I[237].Anchored = true; I[237].CanCollide = false; I[237].CanQuery = false; I[237].CanTouch = false; I[237].CastShadow = false
  I[237].Parent = folder
  I[238] = Instance.new("SurfaceAppearance"); I[238].Name = "Look"
  I[238]:SetAttribute("SimPath", "Hang14.Look")
  soft(I[238], "Color", Color3.new(0.86, 0.93, 1))
  I[238].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[238], tex(assets, "sim:cc_ice__em"))
  soft(I[238], "EmissiveStrength", 1.2)
  soft(I[238], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[238].Parent = I[237]
  I[239] = Instance.new("Attachment"); I[239].Name = "A"
  I[239]:SetAttribute("SimPath", "Hang14.A")
  soft(I[239], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[239].Parent = I[237]
  I[240] = Instance.new("ParticleEmitter"); I[240].Name = "Tiny"
  I[240]:SetAttribute("SimPath", "Hang14.A.Tiny")
  soft(I[240], "Brightness", 4)
  soft(I[240], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[240], "Enabled", true)
  soft(I[240], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[240], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[240], "FlipbookStartRandom", true)
  soft(I[240], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[240], "LightEmission", 1)
  soft(I[240], "LightInfluence", 0)
  soft(I[240], "LockedToPart", true)
  soft(I[240], "Rate", 0)
  soft(I[240], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 0.823, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[240], "Speed", NumberRange.new(0, 0))
  I[240].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[240], "ZOffset", 2)
  I[240].Rate = 0
  I[240].Parent = I[239]
  I[241] = Instance.new("Part"); I[241].Name = "Ting14"
  I[241]:SetAttribute("SimPath", "Ting14")
  soft(I[241], "CFrame", CFrame.new(-3.3821, 0.45, 4.8101, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[241], "Size", Vector3.new(1, 1, 1))
  soft(I[241], "Transparency", 1)
  I[241].Anchored = true; I[241].CanCollide = false; I[241].CanQuery = false; I[241].CanTouch = false; I[241].CastShadow = false
  I[241].Parent = folder
  I[242] = Instance.new("Attachment"); I[242].Name = "A"
  I[242]:SetAttribute("SimPath", "Ting14.A")
  soft(I[242], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[242].Parent = I[241]
  I[243] = Instance.new("ParticleEmitter"); I[243].Name = "Ring"
  I[243]:SetAttribute("SimPath", "Ting14.A.Ring")
  soft(I[243], "Brightness", 5)
  soft(I[243], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[243], "Enabled", true)
  soft(I[243], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[243], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[243], "FlipbookBlendFrames", false)
  soft(I[243], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[243], "LightEmission", 0.3)
  soft(I[243], "LightInfluence", 0)
  soft(I[243], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[243], "Rate", 0)
  soft(I[243], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(1, 2.1, 0)}))
  soft(I[243], "Speed", NumberRange.new(0.01, 0.01))
  I[243].Texture = tex(assets, "sim:ring_paint_4x4")
  I[243].Rate = 0
  I[243].Parent = I[242]
  I[244] = Instance.new("ParticleEmitter"); I[244].Name = "Star"
  I[244]:SetAttribute("SimPath", "Ting14.A.Star")
  soft(I[244], "Brightness", 4)
  soft(I[244], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[244], "Enabled", true)
  soft(I[244], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[244], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[244], "FlipbookStartRandom", true)
  soft(I[244], "Lifetime", NumberRange.new(0.2, 0.2))
  soft(I[244], "LightEmission", 1)
  soft(I[244], "LightInfluence", 0)
  soft(I[244], "Rate", 0)
  soft(I[244], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.3, 1.4, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[244], "Speed", NumberRange.new(0, 0))
  I[244].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[244], "ZOffset", 2)
  I[244].Rate = 0
  I[244].Parent = I[242]
  I[245] = meshPart(assets, "sim:cc_chunk_0"); I[245].Name = "Hang15"
  I[245]:SetAttribute("SimPath", "Hang15")
  soft(I[245], "CFrame", CFrame.new(0, 1.6, 0, 0.0931, 0.1487, -0.9845, 0.0025, 0.9888, 0.1495, 0.9957, -0.0164, 0.0916))
  soft(I[245], "Size", Vector3.new(0.66, 1.062, 0.5983))
  soft(I[245], "Color", Color3.new(1, 1, 1))
  soft(I[245], "Material", Enum.Material.SmoothPlastic)
  soft(I[245], "Transparency", 1)
  pcall(function() I[245].DoubleSided = true end)
  I[245].Anchored = true; I[245].CanCollide = false; I[245].CanQuery = false; I[245].CanTouch = false; I[245].CastShadow = false
  I[245].Parent = folder
  I[246] = Instance.new("SurfaceAppearance"); I[246].Name = "Look"
  I[246]:SetAttribute("SimPath", "Hang15.Look")
  soft(I[246], "Color", Color3.new(0.86, 0.93, 1))
  I[246].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[246], tex(assets, "sim:cc_ice__em"))
  soft(I[246], "EmissiveStrength", 1.2)
  soft(I[246], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[246].Parent = I[245]
  I[247] = Instance.new("Attachment"); I[247].Name = "A"
  I[247]:SetAttribute("SimPath", "Hang15.A")
  soft(I[247], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[247].Parent = I[245]
  I[248] = Instance.new("ParticleEmitter"); I[248].Name = "Tiny"
  I[248]:SetAttribute("SimPath", "Hang15.A.Tiny")
  soft(I[248], "Brightness", 4)
  soft(I[248], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[248], "Enabled", true)
  soft(I[248], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[248], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[248], "FlipbookStartRandom", true)
  soft(I[248], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[248], "LightEmission", 1)
  soft(I[248], "LightInfluence", 0)
  soft(I[248], "LockedToPart", true)
  soft(I[248], "Rate", 0)
  soft(I[248], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 0.9485, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[248], "Speed", NumberRange.new(0, 0))
  I[248].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[248], "ZOffset", 2)
  I[248].Rate = 0
  I[248].Parent = I[247]
  I[249] = meshPart(assets, "sim:cc_chunk_1"); I[249].Name = "Hang16"
  I[249]:SetAttribute("SimPath", "Hang16")
  soft(I[249], "CFrame", CFrame.new(0, 1.6, 0, -0.6686, -0.2875, -0.6858, -0.7336, 0.4054, 0.5454, 0.1212, 0.8678, -0.482))
  soft(I[249], "Size", Vector3.new(0.5306, 0.8246, 0.4081))
  soft(I[249], "Color", Color3.new(1, 1, 1))
  soft(I[249], "Material", Enum.Material.SmoothPlastic)
  soft(I[249], "Transparency", 1)
  pcall(function() I[249].DoubleSided = true end)
  I[249].Anchored = true; I[249].CanCollide = false; I[249].CanQuery = false; I[249].CanTouch = false; I[249].CastShadow = false
  I[249].Parent = folder
  I[250] = Instance.new("SurfaceAppearance"); I[250].Name = "Look"
  I[250]:SetAttribute("SimPath", "Hang16.Look")
  soft(I[250], "Color", Color3.new(0.86, 0.93, 1))
  I[250].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[250], tex(assets, "sim:cc_ice__em"))
  soft(I[250], "EmissiveStrength", 1.2)
  soft(I[250], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[250].Parent = I[249]
  I[251] = Instance.new("Attachment"); I[251].Name = "A"
  I[251]:SetAttribute("SimPath", "Hang16.A")
  soft(I[251], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[251].Parent = I[249]
  I[252] = Instance.new("ParticleEmitter"); I[252].Name = "Tiny"
  I[252]:SetAttribute("SimPath", "Hang16.A.Tiny")
  soft(I[252], "Brightness", 4)
  soft(I[252], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[252], "Enabled", true)
  soft(I[252], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[252], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[252], "FlipbookStartRandom", true)
  soft(I[252], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[252], "LightEmission", 1)
  soft(I[252], "LightInfluence", 0)
  soft(I[252], "LockedToPart", true)
  soft(I[252], "Rate", 0)
  soft(I[252], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 0.7348, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[252], "Speed", NumberRange.new(0, 0))
  I[252].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[252], "ZOffset", 2)
  I[252].Rate = 0
  I[252].Parent = I[251]
  I[253] = Instance.new("Part"); I[253].Name = "Ting16"
  I[253]:SetAttribute("SimPath", "Ting16")
  soft(I[253], "CFrame", CFrame.new(3.212, 0.45, 2.7069, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[253], "Size", Vector3.new(1, 1, 1))
  soft(I[253], "Transparency", 1)
  I[253].Anchored = true; I[253].CanCollide = false; I[253].CanQuery = false; I[253].CanTouch = false; I[253].CastShadow = false
  I[253].Parent = folder
  I[254] = Instance.new("Attachment"); I[254].Name = "A"
  I[254]:SetAttribute("SimPath", "Ting16.A")
  soft(I[254], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[254].Parent = I[253]
  I[255] = Instance.new("ParticleEmitter"); I[255].Name = "Ring"
  I[255]:SetAttribute("SimPath", "Ting16.A.Ring")
  soft(I[255], "Brightness", 5)
  soft(I[255], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[255], "Enabled", true)
  soft(I[255], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[255], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[255], "FlipbookBlendFrames", false)
  soft(I[255], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[255], "LightEmission", 0.3)
  soft(I[255], "LightInfluence", 0)
  soft(I[255], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[255], "Rate", 0)
  soft(I[255], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(1, 2.1, 0)}))
  soft(I[255], "Speed", NumberRange.new(0.01, 0.01))
  I[255].Texture = tex(assets, "sim:ring_paint_4x4")
  I[255].Rate = 0
  I[255].Parent = I[254]
  I[256] = Instance.new("ParticleEmitter"); I[256].Name = "Star"
  I[256]:SetAttribute("SimPath", "Ting16.A.Star")
  soft(I[256], "Brightness", 4)
  soft(I[256], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[256], "Enabled", true)
  soft(I[256], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[256], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[256], "FlipbookStartRandom", true)
  soft(I[256], "Lifetime", NumberRange.new(0.2, 0.2))
  soft(I[256], "LightEmission", 1)
  soft(I[256], "LightInfluence", 0)
  soft(I[256], "Rate", 0)
  soft(I[256], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.3, 1.4, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[256], "Speed", NumberRange.new(0, 0))
  I[256].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[256], "ZOffset", 2)
  I[256].Rate = 0
  I[256].Parent = I[254]
  I[257] = meshPart(assets, "sim:cc_chunk_2"); I[257].Name = "Hang17"
  I[257]:SetAttribute("SimPath", "Hang17")
  soft(I[257], "CFrame", CFrame.new(0, 1.6, 0, 0.3496, -0.6052, 0.7152, 0.7604, 0.6293, 0.1608, -0.5474, 0.4876, 0.6802))
  soft(I[257], "Size", Vector3.new(0.6344, 0.8548, 0.5866))
  soft(I[257], "Color", Color3.new(1, 1, 1))
  soft(I[257], "Material", Enum.Material.SmoothPlastic)
  soft(I[257], "Transparency", 1)
  pcall(function() I[257].DoubleSided = true end)
  I[257].Anchored = true; I[257].CanCollide = false; I[257].CanQuery = false; I[257].CanTouch = false; I[257].CastShadow = false
  I[257].Parent = folder
  I[258] = Instance.new("SurfaceAppearance"); I[258].Name = "Look"
  I[258]:SetAttribute("SimPath", "Hang17.Look")
  soft(I[258], "Color", Color3.new(0.86, 0.93, 1))
  I[258].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[258], tex(assets, "sim:cc_ice__em"))
  soft(I[258], "EmissiveStrength", 1.2)
  soft(I[258], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[258].Parent = I[257]
  I[259] = Instance.new("Attachment"); I[259].Name = "A"
  I[259]:SetAttribute("SimPath", "Hang17.A")
  soft(I[259], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[259].Parent = I[257]
  I[260] = Instance.new("ParticleEmitter"); I[260].Name = "Tiny"
  I[260]:SetAttribute("SimPath", "Hang17.A.Tiny")
  soft(I[260], "Brightness", 4)
  soft(I[260], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[260], "Enabled", true)
  soft(I[260], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[260], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[260], "FlipbookStartRandom", true)
  soft(I[260], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[260], "LightEmission", 1)
  soft(I[260], "LightInfluence", 0)
  soft(I[260], "LockedToPart", true)
  soft(I[260], "Rate", 0)
  soft(I[260], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.5, 0.7608, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[260], "Speed", NumberRange.new(0, 0))
  I[260].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[260], "ZOffset", 2)
  I[260].Rate = 0
  I[260].Parent = I[259]
  I[261] = Instance.new("Part"); I[261].Name = "Snow"
  I[261]:SetAttribute("SimPath", "Snow")
  soft(I[261], "CFrame", CFrame.new(0, 7.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[261], "Size", Vector3.new(11, 0.4, 11))
  soft(I[261], "Transparency", 1)
  I[261].Anchored = true; I[261].CanCollide = false; I[261].CanQuery = false; I[261].CanTouch = false; I[261].CastShadow = false
  I[261].Parent = folder
  I[262] = Instance.new("ParticleEmitter"); I[262].Name = "Snow"
  I[262]:SetAttribute("SimPath", "Snow.Snow")
  soft(I[262], "Acceleration", Vector3.new(1.5, -1, 0))
  soft(I[262], "Brightness", 6)
  soft(I[262], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[262], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[262], "Enabled", true)
  soft(I[262], "Lifetime", NumberRange.new(1, 1.7))
  soft(I[262], "LightEmission", 0.6)
  soft(I[262], "LightInfluence", 0)
  soft(I[262], "Rate", 0)
  soft(I[262], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.15, 0.18, 0.07), NumberSequenceKeypoint.new(0.8, 0.14, 0.05), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[262], "Speed", NumberRange.new(3, 7))
  soft(I[262], "SpreadAngle", Vector2.new(25, 25))
  I[262].Texture = tex(assets, "sim:glow_soft")
  I[262].Rate = 0
  I[262].Parent = I[261]
  I[263] = Instance.new("ParticleEmitter"); I[263].Name = "Flakes"
  I[263]:SetAttribute("SimPath", "Snow.Flakes")
  soft(I[263], "Brightness", 6)
  soft(I[263], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[263], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[263], "Enabled", true)
  soft(I[263], "Lifetime", NumberRange.new(1, 1.6))
  soft(I[263], "LightEmission", 0.6)
  soft(I[263], "LightInfluence", 0)
  soft(I[263], "Rate", 0)
  soft(I[263], "RotSpeed", NumberRange.new(-90, 90))
  soft(I[263], "Rotation", NumberRange.new(0, 360))
  soft(I[263], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.375, 0.15), NumberSequenceKeypoint.new(0.8, 0.3, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[263], "Speed", NumberRange.new(3, 6))
  soft(I[263], "SpreadAngle", Vector2.new(30, 30))
  I[263].Texture = tex(assets, "sim:cc_flake")
  I[263].Rate = 0
  I[263].Parent = I[261]
  I[264] = Instance.new("Part"); I[264].Name = "After"
  I[264]:SetAttribute("SimPath", "After")
  soft(I[264], "CFrame", CFrame.new(0, 3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[264], "Size", Vector3.new(9, 6, 9))
  soft(I[264], "Transparency", 1)
  soft(I[264], "Shape", Enum.PartType.Ball)
  I[264].Anchored = true; I[264].CanCollide = false; I[264].CanQuery = false; I[264].CanTouch = false; I[264].CastShadow = false
  I[264].Parent = folder
  I[265] = Instance.new("ParticleEmitter"); I[265].Name = "Star"
  I[265]:SetAttribute("SimPath", "After.Star")
  soft(I[265], "Brightness", 4)
  soft(I[265], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[265], "Enabled", true)
  soft(I[265], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[265], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[265], "FlipbookStartRandom", true)
  soft(I[265], "Lifetime", NumberRange.new(0.3, 0.5))
  soft(I[265], "LightEmission", 0.9)
  soft(I[265], "LightInfluence", 0)
  soft(I[265], "Rate", 0)
  soft(I[265], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[265], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[265], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 0.85, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[265], "Speed", NumberRange.new(0.1, 0.1))
  I[265].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[265], "ZOffset", 3)
  I[265].Rate = 0
  I[265].Parent = I[264]
  I[266] = Instance.new("Part"); I[266].Name = "Slide"
  I[266]:SetAttribute("SimPath", "Slide")
  soft(I[266], "CFrame", CFrame.new(0, 0.6, -1.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[266], "Size", Vector3.new(0.84, 0.84, 0.84))
  soft(I[266], "Transparency", 1)
  soft(I[266], "Shape", Enum.PartType.Ball)
  I[266].Anchored = true; I[266].CanCollide = false; I[266].CanQuery = false; I[266].CanTouch = false; I[266].CastShadow = false
  I[266].Parent = folder
  I[267] = Instance.new("ParticleEmitter"); I[267].Name = "Puff"
  I[267]:SetAttribute("SimPath", "Slide.Puff")
  soft(I[267], "Acceleration", Vector3.new(0, 1.8, 0))
  soft(I[267], "Brightness", 4.5)
  soft(I[267], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[267], "Drag", 4)
  soft(I[267], "Enabled", true)
  soft(I[267], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[267], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[267], "FlipbookBlendFrames", false)
  soft(I[267], "Lifetime", NumberRange.new(0.585, 1.04))
  soft(I[267], "LightInfluence", 0)
  soft(I[267], "Rate", 0)
  soft(I[267], "RotSpeed", NumberRange.new(-70, 70))
  soft(I[267], "Rotation", NumberRange.new(0, 360))
  soft(I[267], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[267], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.28, 0), NumberSequenceKeypoint.new(0.25, 1.05, 0.315), NumberSequenceKeypoint.new(0.6, 0.84, 0.21), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[267], "Speed", NumberRange.new(4.9, 11.9))
  I[267].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[267], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[267].Rate = 0
  I[267].Parent = I[266]
  I[268] = Instance.new("ParticleEmitter"); I[268].Name = "Ball"
  I[268]:SetAttribute("SimPath", "Slide.Ball")
  soft(I[268], "Acceleration", Vector3.new(0, -45, 0))
  soft(I[268], "Brightness", 7)
  soft(I[268], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[268], "Drag", 1.5)
  soft(I[268], "Enabled", true)
  soft(I[268], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[268], "LightInfluence", 0)
  soft(I[268], "Rate", 0)
  soft(I[268], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[268], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2625, 0.105), NumberSequenceKeypoint.new(0.8, 0.21, 0.07), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[268], "Speed", NumberRange.new(8.4, 21))
  I[268].Texture = tex(assets, "sim:glow_falloff")
  soft(I[268], "ZOffset", 1)
  I[268].Rate = 0
  I[268].Parent = I[266]
  I[269] = Instance.new("Part"); I[269].Name = "Lamp"
  I[269]:SetAttribute("SimPath", "Lamp")
  soft(I[269], "CFrame", CFrame.new(0, 3, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[269], "Size", Vector3.new(1, 1, 1))
  soft(I[269], "Transparency", 1)
  I[269].Anchored = true; I[269].CanCollide = false; I[269].CanQuery = false; I[269].CanTouch = false; I[269].CastShadow = false
  I[269].Parent = folder
  I[270] = Instance.new("PointLight"); I[270].Name = "L"
  I[270]:SetAttribute("SimPath", "Lamp.L")
  soft(I[270], "Brightness", 0)
  soft(I[270], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[270], "Enabled", true)
  soft(I[270], "Range", 30)
  I[270].Parent = I[269]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb00.T0" then I[24].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb00.T1" then I[24].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb01.T0" then I[28].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb01.T1" then I[28].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb02.T0" then I[32].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb02.T1" then I[32].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb10.T0" then I[60].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb10.T1" then I[60].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb11.T0" then I[64].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb11.T1" then I[64].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb12.T0" then I[68].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb12.T1" then I[68].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb20.T0" then I[96].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb20.T1" then I[96].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb21.T0" then I[100].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb21.T1" then I[100].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb22.T0" then I[104].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Climb22.T1" then I[104].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(8.2, 5.8, -14.6), Vector3.new(0, 2.8, 0)); cam.FieldOfView = 50 end
  task.delay(0.3000, function() local x = find(h, "Floor0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.3000, function() local x = find(h, "Floor0"); TweenService:Create(x, TweenInfo.new(1.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(10, 0.05, 10)}):Play() end)
  task.delay(0.3000, function() local x = find(h, "Floor1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.3000, function() local x = find(h, "Floor1"); TweenService:Create(x, TweenInfo.new(1.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(7.4, 0.05, 7.4)}):Play() end)
  task.delay(0.3000, function() local x = find(h, "Floor2"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.3000, function() local x = find(h, "Floor2"); TweenService:Create(x, TweenInfo.new(1.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.8, 0.05, 4.8)}):Play() end)
  task.delay(0.3000, function() local x = find(h, "Floor3"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.3000, function() local x = find(h, "Floor3"); TweenService:Create(x, TweenInfo.new(1.5499999999999998, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(11.5, 0.05, 11.5)}):Play() end)
  task.delay(0.3500, function() local x = find(h, "Knock0.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.3500, function() local x = find(h, "Knock0.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.3500, function() local x = find(h, "Bang0.A.S0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.3500, function() local x = find(h, "Bang0.A.S1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.3500, function() local x = find(h, "Bang0.A.S2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.3500, function() local x = find(h, "Sprout00"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.3500, function() local x = find(h, "Sprout00"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0288, 0.4074, -1.5901, -0.9516, 0, 0.3074, -0.125, 0.9135, -0.387, -0.2808, -0.4067, -0.8693) or CFrame.new(0.0288, 0.4074, -1.5901, -0.9516, 0, 0.3074, -0.125, 0.9135, -0.387, -0.2808, -0.4067, -0.8693)}):Play() end)
  task.delay(0.3500, function() if h.screen == false then return end; camfx("shake", {amp = 0.1, freq = 28, time = 0.18}) end)
  task.delay(0.3700, function() local x = find(h, "Ring0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.3700, function() local x = find(h, "Ring0.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.3800, function() local x = find(h, "Sprout01"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.3800, function() local x = find(h, "Sprout01"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.4246, 0.4781, -0.725, -0.1098, -0.3522, 0.9294, -0.2561, 0.9135, 0.316, -0.9604, -0.2034, -0.1906) or CFrame.new(-1.4246, 0.4781, -0.725, -0.1098, -0.3522, 0.9294, -0.2561, 0.9135, 0.316, -0.9604, -0.2034, -0.1906)}):Play() end)
  task.delay(0.4000, function() local x = find(h, "Climb00"); local P = {Vector3.new(1.879, 0.2, 0.684), Vector3.new(1.671, 0.252, 1.044), Vector3.new(1.396, 0.304, 1.348), Vector3.new(1.069, 0.356, 1.584), Vector3.new(0.705, 0.407, 1.744), Vector3.new(0.322, 0.459, 1.824), Vector3.new(-0.064, 0.511, 1.821), Vector3.new(-0.434, 0.563, 1.739), Vector3.new(-0.773, 0.615, 1.585), Vector3.new(-1.067, 0.667, 1.366), Vector3.new(-1.305, 0.719, 1.095), Vector3.new(-1.478, 0.77, 0.786), Vector3.new(-1.581, 0.822, 0.453), Vector3.new(-1.611, 0.874, 0.113), Vector3.new(-1.57, 0.926, -0.221), Vector3.new(-1.462, 0.978, -0.532), Vector3.new(-1.294, 1.03, -0.809), Vector3.new(-1.076, 1.081, -1.039), Vector3.new(-0.82, 1.133, -1.216), Vector3.new(-0.538, 1.185, -1.332), Vector3.new(-0.244, 1.237, -1.386), Vector3.new(0.048, 1.289, -1.377), Vector3.new(0.326, 1.341, -1.308), Vector3.new(0.578, 1.393, -1.185), Vector3.new(0.794, 1.444, -1.016), Vector3.new(0.965, 1.496, -0.809), Vector3.new(1.086, 1.548, -0.577), Vector3.new(1.154, 1.6, -0.331)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.4000, function() local x = find(h, "Climb00.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.4000, function() local x = find(h, "Climb02"); local P = {Vector3.new(-0.347, 0.2, -1.97), Vector3.new(0.069, 0.252, -1.969), Vector3.new(0.47, 0.304, -1.883), Vector3.new(0.838, 0.356, -1.718), Vector3.new(1.158, 0.407, -1.483), Vector3.new(1.419, 0.459, -1.19), Vector3.new(1.609, 0.511, -0.855), Vector3.new(1.723, 0.563, -0.494), Vector3.new(1.759, 0.615, -0.123), Vector3.new(1.716, 0.667, 0.241), Vector3.new(1.601, 0.719, 0.583), Vector3.new(1.42, 0.77, 0.887), Vector3.new(1.183, 0.822, 1.142), Vector3.new(0.903, 0.874, 1.339), Vector3.new(0.594, 0.926, 1.47), Vector3.new(0.27, 0.978, 1.532), Vector3.new(-0.053, 1.03, 1.525), Vector3.new(-0.362, 1.081, 1.452), Vector3.new(-0.643, 1.133, 1.318), Vector3.new(-0.885, 1.185, 1.132), Vector3.new(-1.078, 1.237, 0.905), Vector3.new(-1.217, 1.289, 0.647), Vector3.new(-1.296, 1.341, 0.372), Vector3.new(-1.315, 1.393, 0.092), Vector3.new(-1.276, 1.444, -0.179), Vector3.new(-1.183, 1.496, -0.431), Vector3.new(-1.043, 1.548, -0.652), Vector3.new(-0.863, 1.6, -0.834)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.4000, function() local x = find(h, "Climb02.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.4100, function() local x = find(h, "Sprout02"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.4100, function() local x = find(h, "Sprout02"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.3911, 0.5418, 0.8363, -0.4466, -0.3522, 0.8225, 0.0269, 0.9135, 0.4058, -0.8943, 0.2034, -0.3985) or CFrame.new(-1.3911, 0.5418, 0.8363, -0.4466, -0.3522, 0.8225, 0.0269, 0.9135, 0.4058, -0.8943, 0.2034, -0.3985)}):Play() end)
  task.delay(0.4400, function() local x = find(h, "Sprout03"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.4400, function() local x = find(h, "Sprout03"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0529, 0.4541, 1.5111, -0.7284, 0, -0.6851, -0.2787, 0.9135, 0.2963, 0.6259, 0.4067, -0.6655) or CFrame.new(0.0529, 0.4541, 1.5111, -0.7284, 0, -0.6851, -0.2787, 0.9135, 0.2963, 0.6259, 0.4067, -0.6655)}):Play() end)
  task.delay(0.4500, function() local x = find(h, "Climb01"); local P = {Vector3.new(-1.532, 0.2, 1.286), Vector3.new(-1.74, 0.252, 0.925), Vector3.new(-1.866, 0.304, 0.535), Vector3.new(-1.906, 0.356, 0.133), Vector3.new(-1.863, 0.407, -0.262), Vector3.new(-1.74, 0.459, -0.633), Vector3.new(-1.545, 0.511, -0.966), Vector3.new(-1.289, 0.563, -1.245), Vector3.new(-0.986, 0.615, -1.462), Vector3.new(-0.649, 0.667, -1.607), Vector3.new(-0.296, 0.719, -1.678), Vector3.new(0.058, 0.77, -1.673), Vector3.new(0.398, 0.822, -1.596), Vector3.new(0.708, 0.874, -1.451), Vector3.new(0.976, 0.926, -1.249), Vector3.new(1.192, 0.978, -1), Vector3.new(1.347, 1.03, -0.716), Vector3.new(1.438, 1.081, -0.412), Vector3.new(1.463, 1.133, -0.102), Vector3.new(1.423, 1.185, 0.2), Vector3.new(1.323, 1.237, 0.481), Vector3.new(1.168, 1.289, 0.73), Vector3.new(0.97, 1.341, 0.937), Vector3.new(0.737, 1.393, 1.093), Vector3.new(0.483, 1.444, 1.195), Vector3.new(0.219, 1.496, 1.24), Vector3.new(-0.043, 1.548, 1.229), Vector3.new(-0.29, 1.6, 1.164)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.4500, function() local x = find(h, "Climb01.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.4700, function() local x = find(h, "Sprout04"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.4700, function() local x = find(h, "Sprout04"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.4151, 0.4691, 0.7837, -0.9236, 0.3522, -0.1513, 0.3042, 0.9135, 0.27, 0.2333, 0.2034, -0.9509) or CFrame.new(1.4151, 0.4691, 0.7837, -0.9236, 0.3522, -0.1513, 0.3042, 0.9135, 0.27, 0.2333, 0.2034, -0.9509)}):Play() end)
  task.delay(0.5000, function() local x = find(h, "Sprout05"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.5000, function() local x = find(h, "Sprout05"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.487, 0.5177, -0.7702, -0.9353, 0.3522, 0.0335, 0.3358, 0.9135, -0.2295, -0.1115, -0.2034, -0.9727) or CFrame.new(1.487, 0.5177, -0.7702, -0.9353, 0.3522, 0.0335, 0.3358, 0.9135, -0.2295, -0.1115, -0.2034, -0.9727)}):Play() end)
  task.delay(0.9000, function() local x = find(h, "Climb00.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.9000, function() local x = find(h, "Climb02.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.9000, function() local x = find(h, "Knock1.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9000, function() local x = find(h, "Knock1.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9000, function() local x = find(h, "Bang1.A.S0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9000, function() local x = find(h, "Bang1.A.S1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9000, function() local x = find(h, "Bang1.A.S2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9000, function() local x = find(h, "Sprout10"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9000, function() local x = find(h, "Sprout10"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.85, 0.5778, -2.0284, 0.7537, -0.171, 0.6346, -0.1922, 0.866, 0.4616, -0.6285, -0.4698, 0.6198) or CFrame.new(-0.85, 0.5778, -2.0284, 0.7537, -0.171, 0.6346, -0.1922, 0.866, 0.4616, -0.6285, -0.4698, 0.6198)}):Play() end)
  task.delay(0.9000, function() if h.screen == false then return end; camfx("shake", {amp = 0.16, freq = 28, time = 0.18}) end)
  task.delay(0.9200, function() local x = find(h, "Ring1.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9200, function() local x = find(h, "Ring1.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9300, function() local x = find(h, "Sprout11"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9300, function() local x = find(h, "Sprout11"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.2044, 0.6308, -0.4209, -0.0977, -0.4924, -0.8649, 0.0441, 0.866, -0.4981, 0.9942, -0.0868, -0.0629) or CFrame.new(-2.2044, 0.6308, -0.4209, -0.0977, -0.4924, -0.8649, 0.0441, 0.866, -0.4981, 0.9942, -0.0868, -0.0629)}):Play() end)
  task.delay(0.9500, function() local x = find(h, "Climb01.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.9500, function() local x = find(h, "Climb10"); local P = {Vector3.new(1.879, 0.2, 0.684), Vector3.new(1.671, 0.285, 1.044), Vector3.new(1.396, 0.37, 1.348), Vector3.new(1.069, 0.456, 1.584), Vector3.new(0.705, 0.541, 1.744), Vector3.new(0.322, 0.626, 1.824), Vector3.new(-0.064, 0.711, 1.821), Vector3.new(-0.434, 0.796, 1.739), Vector3.new(-0.773, 0.881, 1.585), Vector3.new(-1.067, 0.967, 1.366), Vector3.new(-1.305, 1.052, 1.095), Vector3.new(-1.478, 1.137, 0.786), Vector3.new(-1.581, 1.222, 0.453), Vector3.new(-1.611, 1.307, 0.113), Vector3.new(-1.57, 1.393, -0.221), Vector3.new(-1.462, 1.478, -0.532), Vector3.new(-1.294, 1.563, -0.809), Vector3.new(-1.076, 1.648, -1.039), Vector3.new(-0.82, 1.733, -1.216), Vector3.new(-0.538, 1.819, -1.332), Vector3.new(-0.244, 1.904, -1.386), Vector3.new(0.048, 1.989, -1.377), Vector3.new(0.326, 2.074, -1.308), Vector3.new(0.578, 2.159, -1.185), Vector3.new(0.794, 2.244, -1.016), Vector3.new(0.965, 2.33, -0.809), Vector3.new(1.086, 2.415, -0.577), Vector3.new(1.154, 2.5, -0.331)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9500, function() local x = find(h, "Climb10.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.9500, function() local x = find(h, "Climb12"); local P = {Vector3.new(-0.347, 0.2, -1.97), Vector3.new(0.069, 0.285, -1.969), Vector3.new(0.47, 0.37, -1.883), Vector3.new(0.838, 0.456, -1.718), Vector3.new(1.158, 0.541, -1.483), Vector3.new(1.419, 0.626, -1.19), Vector3.new(1.609, 0.711, -0.855), Vector3.new(1.723, 0.796, -0.494), Vector3.new(1.759, 0.881, -0.123), Vector3.new(1.716, 0.967, 0.241), Vector3.new(1.601, 1.052, 0.583), Vector3.new(1.42, 1.137, 0.887), Vector3.new(1.183, 1.222, 1.142), Vector3.new(0.903, 1.307, 1.339), Vector3.new(0.594, 1.393, 1.47), Vector3.new(0.27, 1.478, 1.532), Vector3.new(-0.053, 1.563, 1.525), Vector3.new(-0.362, 1.648, 1.452), Vector3.new(-0.643, 1.733, 1.318), Vector3.new(-0.885, 1.819, 1.132), Vector3.new(-1.078, 1.904, 0.905), Vector3.new(-1.217, 1.989, 0.647), Vector3.new(-1.296, 2.074, 0.372), Vector3.new(-1.315, 2.159, 0.092), Vector3.new(-1.276, 2.244, -0.179), Vector3.new(-1.183, 2.33, -0.431), Vector3.new(-1.043, 2.415, -0.652), Vector3.new(-0.863, 2.5, -0.834)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9500, function() local x = find(h, "Climb12.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.9600, function() local x = find(h, "Sprout12"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9600, function() local x = find(h, "Sprout12"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.3587, 0.7204, 1.8078, -0.6443, -0.3214, 0.694, 0.0964, 0.866, 0.4906, -0.7587, 0.383, -0.527) or CFrame.new(-1.3587, 0.7204, 1.8078, -0.6443, -0.3214, 0.694, 0.0964, 0.866, 0.4906, -0.7587, 0.383, -0.527)}):Play() end)
  task.delay(0.9900, function() local x = find(h, "Sprout13"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9900, function() local x = find(h, "Sprout13"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.7544, 0.6002, 2.0229, -0.676, 0.171, -0.7168, -0.2438, 0.866, 0.4365, 0.6954, 0.4699, -0.5437) or CFrame.new(0.7544, 0.6002, 2.0229, -0.676, 0.171, -0.7168, -0.2438, 0.866, 0.4365, 0.6954, 0.4699, -0.5437)}):Play() end)
  task.delay(1.0000, function() local x = find(h, "Climb11"); local P = {Vector3.new(-1.532, 0.2, 1.286), Vector3.new(-1.74, 0.285, 0.925), Vector3.new(-1.866, 0.37, 0.535), Vector3.new(-1.906, 0.456, 0.133), Vector3.new(-1.863, 0.541, -0.262), Vector3.new(-1.74, 0.626, -0.633), Vector3.new(-1.545, 0.711, -0.966), Vector3.new(-1.289, 0.796, -1.245), Vector3.new(-0.986, 0.881, -1.462), Vector3.new(-0.649, 0.967, -1.607), Vector3.new(-0.296, 1.052, -1.678), Vector3.new(0.058, 1.137, -1.673), Vector3.new(0.398, 1.222, -1.596), Vector3.new(0.708, 1.307, -1.451), Vector3.new(0.976, 1.393, -1.249), Vector3.new(1.192, 1.478, -1), Vector3.new(1.347, 1.563, -0.716), Vector3.new(1.438, 1.648, -0.412), Vector3.new(1.463, 1.733, -0.102), Vector3.new(1.423, 1.819, 0.2), Vector3.new(1.323, 1.904, 0.481), Vector3.new(1.168, 1.989, 0.73), Vector3.new(0.97, 2.074, 0.937), Vector3.new(0.737, 2.159, 1.093), Vector3.new(0.483, 2.244, 1.195), Vector3.new(0.219, 2.33, 1.24), Vector3.new(-0.043, 2.415, 1.229), Vector3.new(-0.29, 2.5, 1.164)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.0000, function() local x = find(h, "Climb11.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.0200, function() local x = find(h, "Sprout14"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0200, function() local x = find(h, "Sprout14"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.1561, 0.6493, 0.4863, -0.1402, 0.4924, 0.859, 0.1773, 0.866, -0.4675, -0.9741, 0.0868, -0.2087) or CFrame.new(2.1561, 0.6493, 0.4863, -0.1402, 0.4924, 0.859, 0.1773, 0.866, -0.4675, -0.9741, 0.0868, -0.2087)}):Play() end)
  task.delay(1.0500, function() local x = find(h, "Sprout15"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0500, function() local x = find(h, "Sprout15"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.4579, 0.6836, -1.7632, -0.6827, 0.3214, -0.6562, 0.4922, 0.866, -0.0879, 0.54, -0.383, -0.7494) or CFrame.new(1.4579, 0.6836, -1.7632, -0.6827, 0.3214, -0.6562, 0.4922, 0.866, -0.0879, 0.54, -0.383, -0.7494)}):Play() end)
  task.delay(1.3800, function() local x = find(h, "White.A.Glow"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4000, function() local x = find(h, "Knock2.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4000, function() local x = find(h, "Knock2.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4000, function() local x = find(h, "Bang2.A.S0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4000, function() local x = find(h, "Bang2.A.S1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4000, function() local x = find(h, "Bang2.A.S2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4000, function() local x = find(h, "Sprout20"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.4000, function() local x = find(h, "Sprout20"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.8599, 0.7046, -2.1769, 0.4878, -0.3778, -0.7869, 0.5873, 0.809, -0.0244, 0.6459, -0.4503, 0.6165) or CFrame.new(-1.8599, 0.7046, -2.1769, 0.4878, -0.3778, -0.7869, 0.5873, 0.809, -0.0244, 0.6459, -0.4503, 0.6165)}):Play() end)
  task.delay(1.4000, function() if h.screen == false then return end; camfx("shake", {amp = 0.22, freq = 28, time = 0.18}) end)
  task.delay(1.4200, function() local x = find(h, "Ring2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4200, function() local x = find(h, "Ring2.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4300, function() local x = find(h, "Sprout21"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.4300, function() local x = find(h, "Sprout21"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.9502, 0.7259, 0.4498, 0.7009, -0.5789, -0.4168, 0.4296, 0.809, -0.4011, 0.5694, 0.1021, 0.8157) or CFrame.new(-2.9502, 0.7259, 0.4498, 0.7009, -0.5789, -0.4168, 0.4296, 0.809, -0.4011, 0.5694, 0.1021, 0.8157)}):Play() end)
  task.delay(1.4500, function() local x = find(h, "Climb10.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.4500, function() local x = find(h, "Climb12.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.4500, function() local x = find(h, "Climb20"); local P = {Vector3.new(1.879, 0.2, 0.684), Vector3.new(1.671, 0.319, 1.044), Vector3.new(1.396, 0.437, 1.348), Vector3.new(1.069, 0.556, 1.584), Vector3.new(0.705, 0.674, 1.744), Vector3.new(0.322, 0.793, 1.824), Vector3.new(-0.064, 0.911, 1.821), Vector3.new(-0.434, 1.03, 1.739), Vector3.new(-0.773, 1.148, 1.585), Vector3.new(-1.067, 1.267, 1.366), Vector3.new(-1.305, 1.385, 1.095), Vector3.new(-1.478, 1.504, 0.786), Vector3.new(-1.581, 1.622, 0.453), Vector3.new(-1.611, 1.741, 0.113), Vector3.new(-1.57, 1.859, -0.221), Vector3.new(-1.462, 1.978, -0.532), Vector3.new(-1.294, 2.096, -0.809), Vector3.new(-1.076, 2.215, -1.039), Vector3.new(-0.82, 2.333, -1.216), Vector3.new(-0.538, 2.452, -1.332), Vector3.new(-0.244, 2.57, -1.386), Vector3.new(0.048, 2.689, -1.377), Vector3.new(0.326, 2.807, -1.308), Vector3.new(0.578, 2.926, -1.185), Vector3.new(0.794, 3.044, -1.016), Vector3.new(0.965, 3.163, -0.809), Vector3.new(1.086, 3.281, -0.577), Vector3.new(1.154, 3.4, -0.331)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.4500, function() local x = find(h, "Climb20.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.4500, function() local x = find(h, "Climb22"); local P = {Vector3.new(-0.347, 0.2, -1.97), Vector3.new(0.069, 0.319, -1.969), Vector3.new(0.47, 0.437, -1.883), Vector3.new(0.838, 0.556, -1.718), Vector3.new(1.158, 0.674, -1.483), Vector3.new(1.419, 0.793, -1.19), Vector3.new(1.609, 0.911, -0.855), Vector3.new(1.723, 1.03, -0.494), Vector3.new(1.759, 1.148, -0.123), Vector3.new(1.716, 1.267, 0.241), Vector3.new(1.601, 1.385, 0.583), Vector3.new(1.42, 1.504, 0.887), Vector3.new(1.183, 1.622, 1.142), Vector3.new(0.903, 1.741, 1.339), Vector3.new(0.594, 1.859, 1.47), Vector3.new(0.27, 1.978, 1.532), Vector3.new(-0.053, 2.096, 1.525), Vector3.new(-0.362, 2.215, 1.452), Vector3.new(-0.643, 2.333, 1.318), Vector3.new(-0.885, 2.452, 1.132), Vector3.new(-1.078, 2.57, 0.905), Vector3.new(-1.217, 2.689, 0.647), Vector3.new(-1.296, 2.807, 0.372), Vector3.new(-1.315, 2.926, 0.092), Vector3.new(-1.276, 3.044, -0.179), Vector3.new(-1.183, 3.163, -0.431), Vector3.new(-1.043, 3.281, -0.652), Vector3.new(-0.863, 3.4, -0.834)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.4500, function() local x = find(h, "Climb22.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.4500, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 170 end)
  task.delay(1.4500, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(0.55, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.4600, function() local x = find(h, "Sprout22"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.4600, function() local x = find(h, "Sprout22"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.0348, 0.8378, 2.7157, 0.5933, -0.201, -0.7794, -0.3481, 0.809, -0.4736, 0.7258, 0.5523, 0.41) or CFrame.new(-1.0348, 0.8378, 2.7157, 0.5933, -0.201, -0.7794, -0.3481, 0.809, -0.4736, 0.7258, 0.5523, 0.41)}):Play() end)
  task.delay(1.4900, function() local x = find(h, "Sprout23"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.4900, function() local x = find(h, "Sprout23"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.8888, 0.7497, 2.0657, -0.143, 0.3778, -0.9148, -0.4295, 0.809, 0.4013, 0.8917, 0.4503, 0.0466) or CFrame.new(1.8888, 0.7497, 2.0657, -0.143, 0.3778, -0.9148, -0.4295, 0.809, 0.4013, 0.8917, 0.4503, 0.0466)}):Play() end)
  task.delay(1.5000, function() local x = find(h, "Climb11.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.5000, function() local x = find(h, "Climb21"); local P = {Vector3.new(-1.532, 0.2, 1.286), Vector3.new(-1.74, 0.319, 0.925), Vector3.new(-1.866, 0.437, 0.535), Vector3.new(-1.906, 0.556, 0.133), Vector3.new(-1.863, 0.674, -0.262), Vector3.new(-1.74, 0.793, -0.633), Vector3.new(-1.545, 0.911, -0.966), Vector3.new(-1.289, 1.03, -1.245), Vector3.new(-0.986, 1.148, -1.462), Vector3.new(-0.649, 1.267, -1.607), Vector3.new(-0.296, 1.385, -1.678), Vector3.new(0.058, 1.504, -1.673), Vector3.new(0.398, 1.622, -1.596), Vector3.new(0.708, 1.741, -1.451), Vector3.new(0.976, 1.859, -1.249), Vector3.new(1.192, 1.978, -1), Vector3.new(1.347, 2.096, -0.716), Vector3.new(1.438, 2.215, -0.412), Vector3.new(1.463, 2.333, -0.102), Vector3.new(1.423, 2.452, 0.2), Vector3.new(1.323, 2.57, 0.481), Vector3.new(1.168, 2.689, 0.73), Vector3.new(0.97, 2.807, 0.937), Vector3.new(0.737, 2.926, 1.093), Vector3.new(0.483, 3.044, 1.195), Vector3.new(0.219, 3.163, 1.24), Vector3.new(-0.043, 3.281, 1.229), Vector3.new(-0.29, 3.4, 1.164)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.5, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.5000, function() local x = find(h, "Climb21.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.5200, function() local x = find(h, "Sprout24"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.5200, function() local x = find(h, "Sprout24"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.8004, 0.8061, -0.4634, 0.7824, 0.5789, 0.2297, -0.5863, 0.809, -0.0417, -0.2099, -0.1021, 0.9724) or CFrame.new(2.8004, 0.8061, -0.4634, 0.7824, 0.5789, 0.2297, -0.5863, 0.809, -0.0417, -0.2099, -0.1021, 0.9724)}):Play() end)
  task.delay(1.5500, function() local x = find(h, "Sprout25"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.5500, function() local x = find(h, "Sprout25"); TweenService:Create(x, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.0054, 0.7737, -2.8639, -0.2819, 0.201, -0.9381, 0.5878, 0.809, -0.0033, 0.7583, -0.5523, -0.3462) or CFrame.new(1.0054, 0.7737, -2.8639, -0.2819, 0.201, -0.9381, 0.5878, 0.809, -0.0033, 0.7583, -0.5523, -0.3462)}):Play() end)
  task.delay(1.9500, function() local x = find(h, "Climb20.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9500, function() local x = find(h, "Climb22.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.0000, function() local x = find(h, "Climb21.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.1000, function() local x = find(h, "Sprout00"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout01"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout02"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout03"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout04"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout05"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout10"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout11"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout12"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout13"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout14"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout15"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout20"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout21"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout22"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout23"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout24"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Sprout25"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1000, function() local x = find(h, "Pop.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1000, function() local x = find(h, "Pop.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1000, function() local x = find(h, "Pop.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1000, function() local x = find(h, "Pop.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1000, function() local x = find(h, "Pop.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1000, function() local x = find(h, "PopSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1000, function() local x = find(h, "Wave.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1000, function() local x = find(h, "Wave.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(34) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1000, function() local x = find(h, "WaveDome"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(2.1000, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(26, 9.36, 26)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.73, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 4.73, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang0"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.4, 1.8, 0, -0.8068, 0.1626, -0.568, -0.507, 0.3032, 0.8069, 0.3034, 0.939, -0.1622) or CFrame.new(2.4, 1.8, 0, -0.8068, 0.1626, -0.568, -0.507, 0.3032, 0.8069, 0.3034, 0.939, -0.1622)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang1"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.507, 3.433, 2.297, -0.2815, 0.8255, -0.4893, 0.3437, 0.5628, 0.7518, 0.8959, 0.0435, -0.4421) or CFrame.new(-2.507, 3.433, 2.297, -0.2815, 0.8255, -0.4893, 0.3437, 0.5628, 0.7518, 0.8959, 0.0435, -0.4421)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang2"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.385, 5.067, -4.383, -0.1774, 0.7237, 0.6669, 0.4447, -0.5456, 0.7103, 0.8779, 0.4226, -0.2251) or CFrame.new(0.385, 5.067, -4.383, -0.1774, 0.7237, 0.6669, 0.4447, -0.5456, 0.7103, 0.8779, 0.4226, -0.2251)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang3"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.286, 2.5, 4.285, -0.2787, 0.5209, -0.8069, 0.5775, 0.7622, 0.2925, 0.7673, -0.3844, -0.5132) or CFrame.new(3.286, 2.5, 4.285, -0.2787, 0.5209, -0.8069, 0.5775, 0.7622, 0.2925, 0.7673, -0.3844, -0.5132)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang4"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.757, 4.133, -0.488, 0.8462, -0.1777, -0.5023, -0.2145, 0.7493, -0.6265, 0.4878, 0.6379, 0.5959) or CFrame.new(-2.757, 4.133, -0.488, 0.8462, -0.1777, -0.5023, -0.2145, 0.7493, -0.6265, 0.4878, 0.6379, 0.5959)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang5"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.206, 5.767, -2.04, 0.9015, -0.3329, -0.2766, -0.0686, 0.5211, -0.8507, 0.4274, 0.7859, 0.447) or CFrame.new(3.206, 5.767, -2.04, 0.9015, -0.3329, -0.2766, -0.0686, 0.5211, -0.8507, 0.4274, 0.7859, 0.447)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang6"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.246, 3.2, 4.635, 0.7207, -0.4757, -0.5042, -0.2754, 0.471, -0.8381, 0.6361, 0.7429, 0.2084) or CFrame.new(-1.246, 3.2, 4.635, 0.7207, -0.4757, -0.5042, -0.2754, 0.471, -0.8381, 0.6361, 0.7429, 0.2084)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang7"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.673, 4.833, -5.147, -0.0241, 0.0064, -0.9997, 0.1957, 0.9807, 0.0016, 0.9804, -0.1956, -0.0249) or CFrame.new(-2.673, 4.833, -5.147, -0.0241, 0.0064, -0.9997, 0.1957, 0.9807, 0.0016, 0.9804, -0.1956, -0.0249)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang8"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.006, 2.267, 1.098, -0.1976, 0.3243, 0.9251, 0.9138, -0.2807, 0.2935, 0.3548, 0.9034, -0.2409) or CFrame.new(3.006, 2.267, 1.098, -0.1976, 0.3243, 0.9251, 0.9138, -0.2807, 0.2935, 0.3548, 0.9034, -0.2409)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang9"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang9"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.882, 3.9, 1.603, 0.7397, -0.6604, 0.1292, 0.0739, -0.1111, -0.9911, 0.6689, 0.7426, -0.0334) or CFrame.new(-3.882, 3.9, 1.603, 0.7397, -0.6604, 0.1292, 0.0739, -0.1111, -0.9911, 0.6689, 0.7426, -0.0334)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang10"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang10"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.204, 5.533, -4.71, -0.108, -0.8591, -0.5003, 0.4948, 0.39, -0.7766, 0.8623, -0.3314, 0.383) or CFrame.new(2.204, 5.533, -4.71, -0.108, -0.8591, -0.5003, 0.4948, 0.39, -0.7766, 0.8623, -0.3314, 0.383)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang11"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang11"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.778, 2.967, 2.481, -0.2217, 0.0658, -0.9729, -0.1089, 0.9898, 0.0917, 0.969, 0.1263, -0.2123) or CFrame.new(0.778, 2.967, 2.481, -0.2217, 0.0658, -0.9729, -0.1089, 0.9898, 0.0917, 0.969, 0.1263, -0.2123)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang12"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang12"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.115, 4.6, -1.805, 0.7299, -0.6814, -0.0553, 0.68, 0.7154, 0.1603, -0.0696, -0.1546, 0.9855) or CFrame.new(-3.115, 4.6, -1.805, 0.7299, -0.6814, -0.0553, 0.68, 0.7154, 0.1603, -0.0696, -0.1546, 0.9855)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang13"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang13"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(4.493, 2.033, -0.988, -0.8847, 0.0548, 0.463, 0.4296, 0.4814, 0.764, -0.181, 0.8748, -0.4495) or CFrame.new(4.493, 2.033, -0.988, -0.8847, 0.0548, 0.463, 0.4296, 0.4814, 0.764, -0.181, 0.8748, -0.4495)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang14"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang14"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.221, 3.667, 4.581, -0.0461, 0.429, 0.9021, 0.9867, 0.1603, -0.0258, -0.1557, 0.889, -0.4307) or CFrame.new(-3.221, 3.667, 4.581, -0.0461, 0.429, 0.9021, 0.9867, 0.1603, -0.0258, -0.1557, 0.889, -0.4307)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang15"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang15"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.386, 5.3, -2.975, 0.7298, 0.2365, -0.6414, -0.0987, 0.9649, 0.2434, 0.6765, -0.1143, 0.7275) or CFrame.new(-0.386, 5.3, -2.975, 0.7298, 0.2365, -0.6414, -0.0987, 0.9649, 0.2434, 0.6765, -0.1143, 0.7275)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang16"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang16"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.059, 2.733, 2.578, -0.1118, 0.0336, -0.9932, -0.9434, 0.3104, 0.1167, 0.3122, 0.95, -0.003) or CFrame.new(3.059, 2.733, 2.578, -0.1118, 0.0336, -0.9932, -0.9434, 0.3104, 0.1167, 0.3122, 0.95, -0.003)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Hang17"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1000, function() local x = find(h, "Hang17"); TweenService:Create(x, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-4.996, 4.367, 0.207, -0.0131, -0.0745, 0.9971, 0.8022, -0.5962, -0.034, 0.597, 0.7994, 0.0676) or CFrame.new(-4.996, 4.367, 0.207, -0.0131, -0.0745, 0.9971, 0.8022, -0.5962, -0.034, 0.597, 0.7994, 0.0676)}):Play() end)
  task.delay(2.1000, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 2 end)
  task.delay(2.1000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.22 end)
  task.delay(2.1000, function() if h.screen == false then return end; camfx("shake", {amp = 0.55, freq = 26, time = 0.45}) end)
  task.delay(2.1200, function() local x = find(h, "WaveSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(17) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1200, function() local x = find(h, "Halo.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1300, function() local x = find(h, "PopSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1500, function() local x = find(h, "Pop.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1500, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(2.1600, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.1600, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(1.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.2000, function() local x = find(h, "Wave.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Halo.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Sign0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(2.2000, function() local x = find(h, "Sign0"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(15, 0.05, 15)}):Play() end)
  task.delay(2.2000, function() local x = find(h, "Sign0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 3.2); local ang = math.rad(24 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 3.2 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Sign1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 3.2); local ang = math.rad(-24 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 3.2 then c:Disconnect() end end) end)
  task.delay(2.2500, function() local x = find(h, "Sign1"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(2.2500, function() local x = find(h, "Sign1"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(9, 0.05, 9)}):Play() end)
  task.delay(2.3000, function() local x = find(h, "Sign2"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(2.3000, function() local x = find(h, "Sign2"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(18, 0.05, 18)}):Play() end)
  task.delay(2.4000, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Rate = 32 end)
  task.delay(2.4000, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = true task.delay(2.4, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.4000, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Rate = 8 end)
  task.delay(2.4000, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = true task.delay(2.4, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.4500, function() local x = find(h, "Hang0.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.4500, function() local x = find(h, "Hang0.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang0.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.4500, function() local x = find(h, "Slide.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4500, function() local x = find(h, "Slide.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4700, function() local x = find(h, "Hang1.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.4700, function() local x = find(h, "Hang1.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang1.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.4900, function() local x = find(h, "Hang2.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.4900, function() local x = find(h, "Hang2.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang2.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5000, function() local x = find(h, "After.Star"); if not x then return end; x.Rate = 10 end)
  task.delay(2.5000, function() local x = find(h, "After.Star"); if not x then return end; x.Enabled = true task.delay(2.2, function() local x = find(h, "After.Star"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5100, function() local x = find(h, "Hang3.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.5100, function() local x = find(h, "Hang3.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang3.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5300, function() local x = find(h, "Hang4.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.5300, function() local x = find(h, "Hang4.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang4.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5500, function() local x = find(h, "Hang0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.52, 2.15, 0, -0.0998, 0.1502, -0.9836, -0.9146, 0.3755, 0.1501, 0.3919, 0.9146, 0.0999) or CFrame.new(2.52, 2.15, 0, -0.0998, 0.1502, -0.9836, -0.9146, 0.3755, 0.1501, 0.3919, 0.9146, 0.0999)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang1"); TweenService:Create(x, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.6324, 3.783, 2.4119, 0.1194, 0.243, -0.9627, 0.1856, 0.947, 0.2621, 0.9753, -0.21, 0.068) or CFrame.new(-2.6324, 3.783, 2.4119, 0.1194, 0.243, -0.9627, 0.1856, 0.947, 0.2621, 0.9753, -0.21, 0.068)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang2"); TweenService:Create(x, TweenInfo.new(1.1500000000000001, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.4043, 5.417, -4.6021, 0.5177, 0.8538, -0.0553, -0.3683, 0.2807, 0.8863, 0.7723, -0.4385, 0.4598) or CFrame.new(0.4043, 5.417, -4.6021, 0.5177, 0.8538, -0.0553, -0.3683, 0.2807, 0.8863, 0.7723, -0.4385, 0.4598)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang3"); TweenService:Create(x, TweenInfo.new(1.2000000000000002, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.4503, 2.85, 4.4993, -0.0443, -0.1463, -0.9883, 0.5291, 0.8357, -0.1474, 0.8474, -0.5294, 0.0404) or CFrame.new(3.4503, 2.85, 4.4993, -0.0443, -0.1463, -0.9883, 0.5291, 0.8357, -0.1474, 0.8474, -0.5294, 0.0404)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang4"); TweenService:Create(x, TweenInfo.new(1.25, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.8949, 4.483, -0.5124, 0.5284, -0.8094, 0.2562, 0.1191, -0.2281, -0.9663, 0.8406, 0.5411, -0.0242) or CFrame.new(-2.8949, 4.483, -0.5124, 0.5284, -0.8094, 0.2562, 0.1191, -0.2281, -0.9663, 0.8406, 0.5411, -0.0242)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang5"); TweenService:Create(x, TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.3663, 6.117, -2.142, 0.3661, -0.7949, 0.4839, -0.0765, -0.544, -0.8356, 0.9274, 0.2689, -0.26) or CFrame.new(3.3663, 6.117, -2.142, 0.3661, -0.7949, 0.4839, -0.0765, -0.544, -0.8356, 0.9274, 0.2689, -0.26)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang5.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.5500, function() local x = find(h, "Hang5.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang5.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5500, function() local x = find(h, "Hang6"); TweenService:Create(x, TweenInfo.new(1.35, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.3083, 3.55, 4.8668, 0.1941, -0.9475, 0.2541, -0.4614, -0.3168, -0.8287, 0.8657, 0.0436, -0.4986) or CFrame.new(-1.3083, 3.55, 4.8668, 0.1941, -0.9475, 0.2541, -0.4614, -0.3168, -0.8287, 0.8657, 0.0436, -0.4986)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang7"); TweenService:Create(x, TweenInfo.new(1.4000000000000001, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.8067, 5.183, -5.4044, 0.3452, -0.5966, -0.7245, 0.2992, 0.8017, -0.5175, 0.8895, -0.0382, 0.4553) or CFrame.new(-2.8067, 5.183, -5.4044, 0.3452, -0.5966, -0.7245, 0.2992, 0.8017, -0.5175, 0.8895, -0.0382, 0.4553)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang8"); TweenService:Create(x, TweenInfo.new(1.4500000000000002, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.1563, 2.617, 1.1529, 0.2177, 0.8966, 0.3857, -0.1859, -0.3498, 0.9182, 0.9582, -0.2716, 0.0905) or CFrame.new(3.1563, 2.617, 1.1529, 0.2177, 0.8966, 0.3857, -0.1859, -0.3498, 0.9182, 0.9582, -0.2716, 0.0905)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang9"); TweenService:Create(x, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-4.0761, 4.25, 1.6832, 0.0345, -0.6088, 0.7925, -0.6987, -0.5817, -0.4164, 0.7146, -0.5394, -0.4455) or CFrame.new(-4.0761, 4.25, 1.6832, 0.0345, -0.6088, 0.7925, -0.6987, -0.5817, -0.4164, 0.7146, -0.5394, -0.4455)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang10"); TweenService:Create(x, TweenInfo.new(1.55, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.3142, 5.883, -4.9455, -0.7629, -0.5925, 0.2585, -0.3905, 0.1037, -0.9147, 0.5152, -0.7988, -0.3105) or CFrame.new(2.3142, 5.883, -4.9455, -0.7629, -0.5925, 0.2585, -0.3905, 0.1037, -0.9147, 0.5152, -0.7988, -0.3105)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang11"); TweenService:Create(x, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.8169, 3.317, 2.6051, 0.2501, -0.4609, -0.8515, -0.0534, 0.8715, -0.4875, 0.9668, 0.1673, 0.1933) or CFrame.new(0.8169, 3.317, 2.6051, 0.2501, -0.4609, -0.8515, -0.0534, 0.8715, -0.4875, 0.9668, 0.1673, 0.1933)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang12"); TweenService:Create(x, TweenInfo.new(1.6500000000000001, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.2708, 4.95, -1.8952, 0.0256, -0.7447, 0.6669, 0.8244, -0.3617, -0.4355, 0.5655, 0.5609, 0.6046) or CFrame.new(-3.2708, 4.95, -1.8952, 0.0256, -0.7447, 0.6669, 0.8244, -0.3617, -0.4355, 0.5655, 0.5609, 0.6046)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang13"); TweenService:Create(x, TweenInfo.new(1.7000000000000002, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(4.7177, 2.383, -1.0374, -0.6316, 0.7151, -0.2994, -0.3799, 0.0511, 0.9236, 0.6758, 0.6971, 0.2394) or CFrame.new(4.7177, 2.383, -1.0374, -0.6316, 0.7151, -0.2994, -0.3799, 0.0511, 0.9236, 0.6758, 0.6971, 0.2394)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang14"); TweenService:Create(x, TweenInfo.new(1.75, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.3821, 4.017, 4.8101, 0.5917, 0.7342, 0.3328, 0.4439, -0.6414, 0.6257, 0.6729, -0.2225, -0.7055) or CFrame.new(-3.3821, 4.017, 4.8101, 0.5917, 0.7342, 0.3328, 0.4439, -0.6414, 0.6257, 0.6729, -0.2225, -0.7055)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang15"); TweenService:Create(x, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.4053, 5.65, -3.1238, 0.8871, -0.4529, 0.0889, 0.4423, 0.779, -0.4445, 0.1321, 0.4336, 0.8914) or CFrame.new(-0.4053, 5.65, -3.1238, 0.8871, -0.4529, 0.0889, 0.4423, 0.779, -0.4445, 0.1321, 0.4336, 0.8914)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang16"); TweenService:Create(x, TweenInfo.new(1.85, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.212, 3.083, 2.7069, 0.2935, -0.5458, -0.7848, -0.8761, 0.175, -0.4493, 0.3826, 0.8194, -0.4268) or CFrame.new(3.212, 3.083, 2.7069, 0.2935, -0.5458, -0.7848, -0.8761, 0.175, -0.4493, 0.3826, 0.8194, -0.4268)}):Play() end)
  task.delay(2.5500, function() local x = find(h, "Hang17"); TweenService:Create(x, TweenInfo.new(1.9000000000000001, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-5.2458, 4.717, 0.2174, 0.5336, 0.3739, 0.7586, -0.4097, -0.6704, 0.6186, 0.7398, -0.6409, -0.2046) or CFrame.new(-5.2458, 4.717, 0.2174, 0.5336, 0.3739, 0.7586, -0.4097, -0.6704, 0.6186, 0.7398, -0.6409, -0.2046)}):Play() end)
  task.delay(2.5700, function() local x = find(h, "Hang6.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.5700, function() local x = find(h, "Hang6.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang6.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5900, function() local x = find(h, "Hang7.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.5900, function() local x = find(h, "Hang7.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang7.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.6100, function() local x = find(h, "Hang8.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.6100, function() local x = find(h, "Hang8.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang8.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.6300, function() local x = find(h, "Hang9.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.6300, function() local x = find(h, "Hang9.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang9.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.6500, function() local x = find(h, "Hang10.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.6500, function() local x = find(h, "Hang10.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang10.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.6700, function() local x = find(h, "Hang11.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.6700, function() local x = find(h, "Hang11.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang11.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.6900, function() local x = find(h, "Hang12.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.6900, function() local x = find(h, "Hang12.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang12.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.7100, function() local x = find(h, "Hang13.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.7100, function() local x = find(h, "Hang13.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang13.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.7300, function() local x = find(h, "Hang14.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.7300, function() local x = find(h, "Hang14.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang14.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.7500, function() local x = find(h, "Hang15.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.7500, function() local x = find(h, "Hang15.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang15.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.7700, function() local x = find(h, "Hang16.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.7700, function() local x = find(h, "Hang16.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang16.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.7900, function() local x = find(h, "Hang17.A.Tiny"); if not x then return end; x.Rate = 3 end)
  task.delay(2.7900, function() local x = find(h, "Hang17.A.Tiny"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Hang17.A.Tiny"); if not x then return end; x.Enabled = false end) end)
  task.delay(3.6000, function() local x = find(h, "Hang0"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.52, 0.2789, 0, -0.4247, -0.6959, -0.5791, -0.8892, 0.4408, 0.1224, 0.1701, 0.5669, -0.806) or CFrame.new(2.52, 0.2789, 0, -0.4247, -0.6959, -0.5791, -0.8892, 0.4408, 0.1224, 0.1701, 0.5669, -0.806)}):Play() end)
  task.delay(3.6500, function() local x = find(h, "Hang1"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.6324, 0.1501, 2.4119, -0.7579, 0.0154, -0.6522, 0.1384, 0.9808, -0.1376, 0.6375, -0.1946, -0.7454) or CFrame.new(-2.6324, 0.1501, 2.4119, -0.7579, 0.0154, -0.6522, 0.1384, 0.9808, -0.1376, 0.6375, -0.1946, -0.7454)}):Play() end)
  task.delay(3.7000, function() local x = find(h, "Hang2"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.4043, 0.2106, -4.6021, 0.3696, -0.0404, -0.9283, 0.0695, 0.9975, -0.0157, 0.9266, -0.0587, 0.3715) or CFrame.new(0.4043, 0.2106, -4.6021, 0.3696, -0.0404, -0.9283, 0.0695, 0.9975, -0.0157, 0.9266, -0.0587, 0.3715)}):Play() end)
  task.delay(3.7500, function() local x = find(h, "Hang3"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.4503, 0.2686, 4.4993, -0.9505, -0.1362, -0.2792, 0.0707, 0.7804, -0.6213, 0.3025, -0.6103, -0.7321) or CFrame.new(3.4503, 0.2686, 4.4993, -0.9505, -0.1362, -0.2792, 0.0707, 0.7804, -0.6213, 0.3025, -0.6103, -0.7321)}):Play() end)
  task.delay(3.8000, function() local x = find(h, "Hang4"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.8949, 0.1814, -0.5124, -0.0931, -0.1497, 0.9843, -0.9862, 0.1496, -0.0705, -0.1367, -0.9773, -0.1616) or CFrame.new(-2.8949, 0.1814, -0.5124, -0.0931, -0.1497, 0.9843, -0.9862, 0.1496, -0.0705, -0.1367, -0.9773, -0.1616)}):Play() end)
  task.delay(3.8500, function() local x = find(h, "Hang5"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.3663, 0.2805, -2.142, 0.0444, 0.0524, 0.9976, -0.8427, 0.5383, 0.0092, -0.5366, -0.8411, 0.0681) or CFrame.new(3.3663, 0.2805, -2.142, 0.0444, 0.0524, 0.9976, -0.8427, 0.5383, 0.0092, -0.5366, -0.8411, 0.0681)}):Play() end)
  task.delay(3.9000, function() local x = find(h, "Ting0.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9000, function() local x = find(h, "Ting0.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9000, function() local x = find(h, "Hang6"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.3083, 0.1651, 4.8668, -0.1433, -0.1063, 0.984, -0.5095, 0.8603, 0.0188, -0.8485, -0.4986, -0.1774) or CFrame.new(-1.3083, 0.1651, 4.8668, -0.1433, -0.1063, 0.984, -0.5095, 0.8603, 0.0188, -0.8485, -0.4986, -0.1774)}):Play() end)
  task.delay(3.9500, function() local x = find(h, "Hang7"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.8067, 0.1652, -5.4044, -0.5429, -0.777, 0.3185, -0.496, -0.0093, -0.8683, 0.6776, -0.6294, -0.3804) or CFrame.new(-2.8067, 0.1652, -5.4044, -0.5429, -0.777, 0.3185, -0.496, -0.0093, -0.8683, 0.6776, -0.6294, -0.3804)}):Play() end)
  task.delay(4.0000, function() local x = find(h, "Ting2.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.0000, function() local x = find(h, "Ting2.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.0000, function() local x = find(h, "Hang8"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.1563, 0.3046, 1.1529, 0.725, 0.1455, -0.6732, 0.0332, 0.9689, 0.2453, 0.688, -0.2002, 0.6976) or CFrame.new(3.1563, 0.3046, 1.1529, 0.725, 0.1455, -0.6732, 0.0332, 0.9689, 0.2453, 0.688, -0.2002, 0.6976)}):Play() end)
  task.delay(4.0500, function() local x = find(h, "Hang9"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-4.0761, 0.2086, 1.6832, 0.4057, 0.2179, 0.8876, -0.1469, 0.9741, -0.172, -0.9021, -0.0606, 0.4273) or CFrame.new(-4.0761, 0.2086, 1.6832, 0.4057, 0.2179, 0.8876, -0.1469, 0.9741, -0.172, -0.9021, -0.0606, 0.4273)}):Play() end)
  task.delay(4.1000, function() local x = find(h, "Ting4.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.1000, function() local x = find(h, "Ting4.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.1000, function() local x = find(h, "Hang10"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.3142, 0.2547, -4.9455, -0.1548, 0.0794, 0.9848, 0.3584, 0.9334, -0.0189, -0.9206, 0.3501, -0.1729) or CFrame.new(2.3142, 0.2547, -4.9455, -0.1548, 0.0794, 0.9848, 0.3584, 0.9334, -0.0189, -0.9206, 0.3501, -0.1729)}):Play() end)
  task.delay(4.1500, function() local x = find(h, "Hang11"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.8169, 0.1546, 2.6051, -0.5911, -0.7983, 0.1154, -0.6018, 0.3412, -0.7221, 0.5371, -0.4963, -0.6821) or CFrame.new(0.8169, 0.1546, 2.6051, -0.5911, -0.7983, 0.1154, -0.6018, 0.3412, -0.7221, 0.5371, -0.4963, -0.6821)}):Play() end)
  task.delay(4.2000, function() local x = find(h, "Ting6.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.2000, function() local x = find(h, "Ting6.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.2000, function() local x = find(h, "Hang12"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.2708, 0.2457, -1.8952, 0.258, 0.1313, 0.9572, -0.9228, -0.26, 0.2844, 0.2862, -0.9566, 0.0541) or CFrame.new(-3.2708, 0.2457, -1.8952, 0.258, 0.1313, 0.9572, -0.9228, -0.26, 0.2844, 0.2862, -0.9566, 0.0541)}):Play() end)
  task.delay(4.2500, function() local x = find(h, "Hang13"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(4.7177, 0.169, -1.0374, 0.0527, 0.1209, -0.9913, -0.8295, 0.558, 0.024, 0.556, 0.821, 0.1297) or CFrame.new(4.7177, 0.169, -1.0374, 0.0527, 0.1209, -0.9913, -0.8295, 0.558, 0.024, 0.556, 0.821, 0.1297)}):Play() end)
  task.delay(4.3000, function() local x = find(h, "Ting8.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.3000, function() local x = find(h, "Ting8.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.3000, function() local x = find(h, "Hang14"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.3821, 0.2286, 4.8101, 0.6798, -0.1678, -0.714, 0.7327, 0.1129, 0.6711, -0.032, -0.9793, 0.1997) or CFrame.new(-3.3821, 0.2286, 4.8101, 0.6798, -0.1678, -0.714, 0.7327, 0.1129, 0.6711, -0.032, -0.9793, 0.1997)}):Play() end)
  task.delay(4.3500, function() local x = find(h, "Hang15"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.4053, 0.2635, -3.1238, -0.0122, -0.3402, 0.9403, -0.0598, -0.9384, -0.3403, 0.9981, -0.0604, -0.0089) or CFrame.new(-0.4053, 0.2635, -3.1238, -0.0122, -0.3402, 0.9403, -0.0598, -0.9384, -0.3403, 0.9981, -0.0604, -0.0089)}):Play() end)
  task.delay(4.4000, function() local x = find(h, "Hang0"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0313, 0.0504, 0.0284)}):Play() end)
  task.delay(4.4000, function() local x = find(h, "Ting10.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.4000, function() local x = find(h, "Ting10.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.4000, function() local x = find(h, "Hang16"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.212, 0.2041, 2.7069, -0.5821, -0.7799, 0.23, -0.7161, 0.6257, 0.3093, -0.3851, 0.0154, -0.9227) or CFrame.new(3.212, 0.2041, 2.7069, -0.5821, -0.7799, 0.23, -0.7161, 0.6257, 0.3093, -0.3851, 0.0154, -0.9227)}):Play() end)
  task.delay(4.4500, function() local x = find(h, "Hang1"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0325, 0.0505, 0.025)}):Play() end)
  task.delay(4.4500, function() local x = find(h, "Hang17"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-5.2458, 0.2113, 0.2174, 0.834, -0.4812, -0.2699, 0.5241, 0.5378, 0.6604, -0.1726, -0.6922, 0.7008) or CFrame.new(-5.2458, 0.2113, 0.2174, 0.834, -0.4812, -0.2699, 0.5241, 0.5378, 0.6604, -0.1726, -0.6922, 0.7008)}):Play() end)
  task.delay(4.5000, function() local x = find(h, "Hang2"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0375, 0.0506, 0.0347)}):Play() end)
  task.delay(4.5000, function() local x = find(h, "Ting12.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.5000, function() local x = find(h, "Ting12.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.5500, function() local x = find(h, "Hang3"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0313, 0.0504, 0.0284)}):Play() end)
  task.delay(4.6000, function() local x = find(h, "Hang4"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0325, 0.0505, 0.025)}):Play() end)
  task.delay(4.6000, function() local x = find(h, "Ting14.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6000, function() local x = find(h, "Ting14.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6500, function() local x = find(h, "Hang5"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0375, 0.0506, 0.0347)}):Play() end)
  task.delay(4.7000, function() local x = find(h, "Hang6"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0313, 0.0504, 0.0284)}):Play() end)
  task.delay(4.7000, function() local x = find(h, "Ting16.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.7000, function() local x = find(h, "Ting16.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.7500, function() local x = find(h, "Hang7"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0325, 0.0505, 0.025)}):Play() end)
  task.delay(4.8000, function() local x = find(h, "Floor0"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.8000, function() local x = find(h, "Floor1"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.8000, function() local x = find(h, "Floor2"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.8000, function() local x = find(h, "Floor3"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.8000, function() local x = find(h, "Hang8"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0375, 0.0506, 0.0347)}):Play() end)
  task.delay(4.8500, function() local x = find(h, "Hang9"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0313, 0.0504, 0.0284)}):Play() end)
  task.delay(4.9000, function() local x = find(h, "Sign0"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.9000, function() local x = find(h, "Sign1"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.9000, function() local x = find(h, "Sign2"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.9000, function() local x = find(h, "Hang0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9000, function() local x = find(h, "Hang10"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0325, 0.0505, 0.025)}):Play() end)
  task.delay(4.9500, function() local x = find(h, "Hang1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9500, function() local x = find(h, "Hang11"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0375, 0.0506, 0.0347)}):Play() end)
  task.delay(5.0000, function() local x = find(h, "Hang2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0000, function() local x = find(h, "Hang12"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0313, 0.0504, 0.0284)}):Play() end)
  task.delay(5.0500, function() local x = find(h, "Hang3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0500, function() local x = find(h, "Hang13"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0325, 0.0505, 0.025)}):Play() end)
  task.delay(5.1000, function() local x = find(h, "Hang4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1000, function() local x = find(h, "Hang14"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0375, 0.0506, 0.0347)}):Play() end)
  task.delay(5.1500, function() local x = find(h, "Hang5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1500, function() local x = find(h, "Hang15"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0313, 0.0504, 0.0284)}):Play() end)
  task.delay(5.2000, function() local x = find(h, "Hang6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2000, function() local x = find(h, "Hang16"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0325, 0.0505, 0.025)}):Play() end)
  task.delay(5.2500, function() local x = find(h, "Hang7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2500, function() local x = find(h, "Hang17"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0375, 0.0506, 0.0347)}):Play() end)
  task.delay(5.3000, function() local x = find(h, "Hang8"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.3500, function() local x = find(h, "Hang9"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.4000, function() local x = find(h, "Hang10"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.4500, function() local x = find(h, "Hang11"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.5000, function() local x = find(h, "Hang12"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.5500, function() local x = find(h, "Hang13"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.6000, function() local x = find(h, "Hang14"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.6500, function() local x = find(h, "Hang15"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7000, function() local x = find(h, "Hang16"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7500, function() local x = find(h, "Hang17"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.80 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M