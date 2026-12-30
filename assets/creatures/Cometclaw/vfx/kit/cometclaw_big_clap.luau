-- BigClap: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "BigClap", DURATION = 5.637}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:cc_flake", "sim:cc_frost", "sim:cc_frost__em", "sim:cc_ice", "sim:cc_ice__em", "sim:cc_splinter_2x2", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_paint_4x4", "sim:smoke_cel_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:cc_chunk_0", "sim:cc_chunk_1", "sim:cc_chunk_2", "sim:cc_crown_0", "sim:cc_crown_1", "sim:cc_spike_0", "sim:cc_spike_1", "sim:cc_spike_2", "sim:cc_spike_3", "sim:dome", "sim:plane"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[BigClap] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[BigClap] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[BigClap] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[BigClap] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[BigClap] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  soft(I[1], "CFrame", CFrame.new(0, 2.2, -3.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(10, 10, 10))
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
  soft(I[2], "Rate", 173.17)
  soft(I[2], "Rotation", NumberRange.new(90, 90))
  soft(I[2], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[2], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[2], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[2], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[2], "Speed", NumberRange.new(14.7558, 19.9203))
  soft(I[2], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[2].Texture = tex(assets, "sim:spark_needle")
  I[2].Rate = 173.17
  I[2].Parent = I[1]
  I[3] = Instance.new("Part"); I[3].Name = "LeftCold"
  I[3]:SetAttribute("SimPath", "LeftCold")
  soft(I[3], "CFrame", CFrame.new(-1.51, 0.707, -0.68, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[3], "Size", Vector3.new(1.2, 1.2, 1.2))
  soft(I[3], "Transparency", 1)
  soft(I[3], "Shape", Enum.PartType.Ball)
  I[3].Anchored = true; I[3].CanCollide = false; I[3].CanQuery = false; I[3].CanTouch = false; I[3].CastShadow = false
  I[3].Parent = folder
  I[4] = Instance.new("Attachment"); I[4].Name = "T0"
  I[4]:SetAttribute("SimPath", "LeftCold.T0")
  soft(I[4], "CFrame", CFrame.new(0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[4].Parent = I[3]
  I[5] = Instance.new("Attachment"); I[5].Name = "T1"
  I[5]:SetAttribute("SimPath", "LeftCold.T1")
  soft(I[5], "CFrame", CFrame.new(0, -1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[5].Parent = I[3]
  I[6] = Instance.new("Trail"); I[6].Name = "Trail"
  I[6]:SetAttribute("SimPath", "LeftCold.Trail")
  soft(I[6], "Brightness", 5)
  soft(I[6], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[6], "Enabled", true)
  soft(I[6], "FaceCamera", true)
  soft(I[6], "Lifetime", 0.319)
  soft(I[6], "LightEmission", 0.3)
  soft(I[6], "LightInfluence", 0)
  soft(I[6], "MinLength", 0.05)
  I[6].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[6], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[6], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[6].Parent = I[3]
  I[7] = Instance.new("ParticleEmitter"); I[7].Name = "Breath"
  I[7]:SetAttribute("SimPath", "LeftCold.Breath")
  soft(I[7], "Brightness", 5)
  soft(I[7], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[7], "Enabled", true)
  soft(I[7], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[7], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[7], "FlipbookBlendFrames", false)
  soft(I[7], "Lifetime", NumberRange.new(0.45, 0.75))
  soft(I[7], "LightEmission", 0.1)
  soft(I[7], "LightInfluence", 0)
  soft(I[7], "Rate", 33.88)
  soft(I[7], "Rotation", NumberRange.new(0, 360))
  soft(I[7], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[7], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(1, 1, 0.25)}))
  soft(I[7], "Speed", NumberRange.new(0.3689, 1.4756))
  I[7].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[7], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[7].Rate = 33.88
  I[7].Parent = I[3]
  I[8] = Instance.new("ParticleEmitter"); I[8].Name = "Glint"
  I[8]:SetAttribute("SimPath", "LeftCold.Glint")
  soft(I[8], "Brightness", 4)
  soft(I[8], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[8], "Enabled", true)
  soft(I[8], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[8], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[8], "FlipbookStartRandom", true)
  soft(I[8], "Lifetime", NumberRange.new(0.15, 0.27))
  soft(I[8], "LightEmission", 1)
  soft(I[8], "LightInfluence", 0)
  soft(I[8], "Rate", 19.58)
  soft(I[8], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[8], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[8], "Speed", NumberRange.new(0.0738, 0.0738))
  I[8].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[8], "ZOffset", 2)
  I[8].Rate = 19.58
  I[8].Parent = I[3]
  I[9] = Instance.new("Part"); I[9].Name = "RightCold"
  I[9]:SetAttribute("SimPath", "RightCold")
  soft(I[9], "CFrame", CFrame.new(1.51, 0.707, -0.68, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[9], "Size", Vector3.new(1.2, 1.2, 1.2))
  soft(I[9], "Transparency", 1)
  soft(I[9], "Shape", Enum.PartType.Ball)
  I[9].Anchored = true; I[9].CanCollide = false; I[9].CanQuery = false; I[9].CanTouch = false; I[9].CastShadow = false
  I[9].Parent = folder
  I[10] = Instance.new("Attachment"); I[10].Name = "T0"
  I[10]:SetAttribute("SimPath", "RightCold.T0")
  soft(I[10], "CFrame", CFrame.new(0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[10].Parent = I[9]
  I[11] = Instance.new("Attachment"); I[11].Name = "T1"
  I[11]:SetAttribute("SimPath", "RightCold.T1")
  soft(I[11], "CFrame", CFrame.new(0, -1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[11].Parent = I[9]
  I[12] = Instance.new("Trail"); I[12].Name = "Trail"
  I[12]:SetAttribute("SimPath", "RightCold.Trail")
  soft(I[12], "Brightness", 5)
  soft(I[12], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[12], "Enabled", true)
  soft(I[12], "FaceCamera", true)
  soft(I[12], "Lifetime", 0.319)
  soft(I[12], "LightEmission", 0.3)
  soft(I[12], "LightInfluence", 0)
  soft(I[12], "MinLength", 0.05)
  I[12].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[12], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[12], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[12].Parent = I[9]
  I[13] = Instance.new("ParticleEmitter"); I[13].Name = "Breath"
  I[13]:SetAttribute("SimPath", "RightCold.Breath")
  soft(I[13], "Brightness", 5)
  soft(I[13], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[13], "Enabled", true)
  soft(I[13], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[13], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[13], "FlipbookBlendFrames", false)
  soft(I[13], "Lifetime", NumberRange.new(0.45, 0.75))
  soft(I[13], "LightEmission", 0.1)
  soft(I[13], "LightInfluence", 0)
  soft(I[13], "Rate", 33.88)
  soft(I[13], "Rotation", NumberRange.new(0, 360))
  soft(I[13], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[13], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(1, 1, 0.25)}))
  soft(I[13], "Speed", NumberRange.new(0.3689, 1.4756))
  I[13].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[13], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[13].Rate = 33.88
  I[13].Parent = I[9]
  I[14] = Instance.new("ParticleEmitter"); I[14].Name = "Glint"
  I[14]:SetAttribute("SimPath", "RightCold.Glint")
  soft(I[14], "Brightness", 4)
  soft(I[14], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[14], "Enabled", true)
  soft(I[14], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[14], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[14], "FlipbookStartRandom", true)
  soft(I[14], "Lifetime", NumberRange.new(0.15, 0.27))
  soft(I[14], "LightEmission", 1)
  soft(I[14], "LightInfluence", 0)
  soft(I[14], "Rate", 19.58)
  soft(I[14], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[14], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[14], "Speed", NumberRange.new(0.0738, 0.0738))
  I[14].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[14], "ZOffset", 2)
  I[14].Rate = 19.58
  I[14].Parent = I[9]
  I[15] = Instance.new("Part"); I[15].Name = "Seed"
  I[15]:SetAttribute("SimPath", "Seed")
  soft(I[15], "CFrame", CFrame.new(0, 2.2, -3.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[15], "Size", Vector3.new(1, 1, 1))
  soft(I[15], "Transparency", 1)
  I[15].Anchored = true; I[15].CanCollide = false; I[15].CanQuery = false; I[15].CanTouch = false; I[15].CastShadow = false
  I[15].Parent = folder
  I[16] = Instance.new("Attachment"); I[16].Name = "A"
  I[16]:SetAttribute("SimPath", "Seed.A")
  soft(I[16], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[16].Parent = I[15]
  I[17] = Instance.new("ParticleEmitter"); I[17].Name = "Core"
  I[17]:SetAttribute("SimPath", "Seed.A.Core")
  soft(I[17], "Brightness", 1.6)
  soft(I[17], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[17], "Enabled", true)
  soft(I[17], "Lifetime", NumberRange.new(0.1, 0.1))
  soft(I[17], "LightEmission", 1)
  soft(I[17], "LightInfluence", 0)
  soft(I[17], "Rate", 0)
  soft(I[17], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  soft(I[17], "Speed", NumberRange.new(0, 0))
  I[17].Texture = tex(assets, "sim:glow_soft")
  I[17].Rate = 0
  I[17].Parent = I[16]
  I[18] = Instance.new("ParticleEmitter"); I[18].Name = "Flake"
  I[18]:SetAttribute("SimPath", "Seed.A.Flake")
  soft(I[18], "Brightness", 6)
  soft(I[18], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))}))
  soft(I[18], "Enabled", true)
  soft(I[18], "Lifetime", NumberRange.new(0.36, 0.36))
  soft(I[18], "LightEmission", 0.5)
  soft(I[18], "LightInfluence", 0)
  soft(I[18], "Rate", 0)
  soft(I[18], "RotSpeed", NumberRange.new(333.3333, 333.3333))
  soft(I[18], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.75, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  soft(I[18], "Speed", NumberRange.new(0, 0))
  I[18].Texture = tex(assets, "sim:cc_flake")
  soft(I[18], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.3, 0.1, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[18], "ZOffset", 1)
  I[18].Rate = 0
  I[18].Parent = I[16]
  I[19] = meshPart(assets, "sim:plane"); I[19].Name = "Stand0"
  I[19]:SetAttribute("SimPath", "Stand0")
  soft(I[19], "CFrame", CFrame.new(0, 0.22, -0.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[19], "Size", Vector3.new(1.32, 0.05, 1.32))
  soft(I[19], "Color", Color3.new(1, 1, 1))
  soft(I[19], "Material", Enum.Material.SmoothPlastic)
  soft(I[19], "Transparency", 1)
  pcall(function() I[19].DoubleSided = true end)
  I[19].Anchored = true; I[19].CanCollide = false; I[19].CanQuery = false; I[19].CanTouch = false; I[19].CastShadow = false
  I[19].Parent = folder
  I[20] = Instance.new("SurfaceAppearance"); I[20].Name = "Look"
  I[20]:SetAttribute("SimPath", "Stand0.Look")
  soft(I[20], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[20], "Color", Color3.new(0.16, 0.68, 1))
  I[20].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[20], tex(assets, "sim:cc_frost__em"))
  soft(I[20], "EmissiveStrength", 1.6)
  soft(I[20], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[20].Parent = I[19]
  I[21] = meshPart(assets, "sim:plane"); I[21].Name = "Stand1"
  I[21]:SetAttribute("SimPath", "Stand1")
  soft(I[21], "CFrame", CFrame.new(0, 0.245, -0.6, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[21], "Size", Vector3.new(0.9768, 0.05, 0.9768))
  soft(I[21], "Color", Color3.new(1, 1, 1))
  soft(I[21], "Material", Enum.Material.SmoothPlastic)
  soft(I[21], "Transparency", 1)
  pcall(function() I[21].DoubleSided = true end)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = Instance.new("SurfaceAppearance"); I[22].Name = "Look"
  I[22]:SetAttribute("SimPath", "Stand1.Look")
  soft(I[22], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[22], "Color", Color3.new(0.68, 0.93, 1))
  I[22].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[22], tex(assets, "sim:cc_frost__em"))
  soft(I[22], "EmissiveStrength", 2.1)
  soft(I[22], "EmissiveTint", Color3.new(0.68, 0.93, 1))
  I[22].Parent = I[21]
  I[23] = meshPart(assets, "sim:plane"); I[23].Name = "Stand2"
  I[23]:SetAttribute("SimPath", "Stand2")
  soft(I[23], "CFrame", CFrame.new(0, 0.27, -0.6, -0.6947, 0, 0.7193, 0, 1, 0, -0.7193, 0, -0.6947))
  soft(I[23], "Size", Vector3.new(1.518, 0.05, 1.518))
  soft(I[23], "Color", Color3.new(1, 1, 1))
  soft(I[23], "Material", Enum.Material.SmoothPlastic)
  soft(I[23], "Transparency", 1)
  pcall(function() I[23].DoubleSided = true end)
  I[23].Anchored = true; I[23].CanCollide = false; I[23].CanQuery = false; I[23].CanTouch = false; I[23].CastShadow = false
  I[23].Parent = folder
  I[24] = Instance.new("SurfaceAppearance"); I[24].Name = "Look"
  I[24]:SetAttribute("SimPath", "Stand2.Look")
  soft(I[24], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[24], "Color", Color3.new(0.05, 0.3, 1))
  I[24].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[24], tex(assets, "sim:glow_falloff__em"))
  soft(I[24], "EmissiveStrength", 1.5)
  soft(I[24], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[24].Parent = I[23]
  I[25] = Instance.new("Part"); I[25].Name = "Clap"
  I[25]:SetAttribute("SimPath", "Clap")
  soft(I[25], "CFrame", CFrame.new(0, 2.2, -3.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[25], "Size", Vector3.new(1.36, 1.36, 1.36))
  soft(I[25], "Transparency", 1)
  soft(I[25], "Shape", Enum.PartType.Ball)
  I[25].Anchored = true; I[25].CanCollide = false; I[25].CanQuery = false; I[25].CanTouch = false; I[25].CastShadow = false
  I[25].Parent = folder
  I[26] = Instance.new("Attachment"); I[26].Name = "A"
  I[26]:SetAttribute("SimPath", "Clap.A")
  soft(I[26], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[26].Parent = I[25]
  I[27] = Instance.new("ParticleEmitter"); I[27].Name = "Flash"
  I[27]:SetAttribute("SimPath", "Clap.A.Flash")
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
  soft(I[27], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.125, 0), NumberSequenceKeypoint.new(1, 3.825, 0)}))
  soft(I[27], "Speed", NumberRange.new(0, 0))
  I[27].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[27], "ZOffset", 6)
  I[27].Rate = 0
  I[27].Parent = I[26]
  I[28] = Instance.new("ParticleEmitter"); I[28].Name = "Star"
  I[28]:SetAttribute("SimPath", "Clap.A.Star")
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
  soft(I[28], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.55, 0), NumberSequenceKeypoint.new(1, 6.375, 0)}))
  soft(I[28], "Speed", NumberRange.new(0, 0))
  I[28].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[28], "ZOffset", 3)
  I[28].Rate = 0
  I[28].Parent = I[26]
  I[29] = Instance.new("ParticleEmitter"); I[29].Name = "Dark"
  I[29]:SetAttribute("SimPath", "Clap.A.Dark")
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
  soft(I[29], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.4, 0), NumberSequenceKeypoint.new(1, 7.4375, 0)}))
  soft(I[29], "Speed", NumberRange.new(0, 0))
  I[29].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[29], "ZOffset", 0.5)
  I[29].Rate = 0
  I[29].Parent = I[26]
  I[30] = Instance.new("ParticleEmitter"); I[30].Name = "Needles"
  I[30]:SetAttribute("SimPath", "Clap.Needles")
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
  soft(I[30], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.0625, 0.3825), NumberSequenceKeypoint.new(0.6, 0.7225, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[30], "Speed", NumberRange.new(26.339, 52.6781))
  soft(I[30], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[30].Texture = tex(assets, "sim:spark_needle")
  soft(I[30], "ZOffset", 2)
  I[30].Rate = 0
  I[30].Parent = I[25]
  I[31] = Instance.new("ParticleEmitter"); I[31].Name = "Slivers"
  I[31]:SetAttribute("SimPath", "Clap.Slivers")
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
  soft(I[31], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2125, 0), NumberSequenceKeypoint.new(0.12, 0.7225, 0.2975), NumberSequenceKeypoint.new(0.7, 0.595, 0.2125), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[31], "Speed", NumberRange.new(12.5424, 32.6102))
  I[31].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[31], "ZOffset", 2.5)
  I[31].Rate = 0
  I[31].Parent = I[25]
  I[32] = Instance.new("ParticleEmitter"); I[32].Name = "Mist"
  I[32]:SetAttribute("SimPath", "Clap.Mist")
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
  soft(I[32], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.765, 0), NumberSequenceKeypoint.new(1, 2.55, 0.595)}))
  soft(I[32], "Speed", NumberRange.new(3.7627, 10.0339))
  I[32].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[32], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[32], "ZOffset", -1)
  I[32].Rate = 0
  I[32].Parent = I[25]
  I[33] = Instance.new("Part"); I[33].Name = "ClapSky"
  I[33]:SetAttribute("SimPath", "ClapSky")
  soft(I[33], "CFrame", CFrame.new(0, 2.2, -3.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[33], "Size", Vector3.new(1, 1, 1))
  soft(I[33], "Transparency", 1)
  I[33].Anchored = true; I[33].CanCollide = false; I[33].CanQuery = false; I[33].CanTouch = false; I[33].CastShadow = false
  I[33].Parent = folder
  I[34] = Instance.new("Attachment"); I[34].Name = "A"
  I[34]:SetAttribute("SimPath", "ClapSky.A")
  soft(I[34], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[34].Parent = I[33]
  I[35] = Instance.new("ParticleEmitter"); I[35].Name = "Up"
  I[35]:SetAttribute("SimPath", "ClapSky.A.Up")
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
  soft(I[35], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.17, 0), NumberSequenceKeypoint.new(0.15, 0.6375, 0.255), NumberSequenceKeypoint.new(0.7, 0.4675, 0.17), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[35], "Speed", NumberRange.new(21.3221, 43.8984))
  soft(I[35], "SpreadAngle", Vector2.new(42, 42))
  I[35].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[35], "ZOffset", 1)
  I[35].Rate = 0
  I[35].Parent = I[34]
  I[36] = Instance.new("ParticleEmitter"); I[36].Name = "Glitter"
  I[36]:SetAttribute("SimPath", "ClapSky.A.Glitter")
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
  soft(I[36], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.2975, 0.1063), NumberSequenceKeypoint.new(0.7, 0.17, 0.0638), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[36], "Speed", NumberRange.new(8.7797, 25.0848))
  soft(I[36], "SpreadAngle", Vector2.new(70, 70))
  I[36].Texture = tex(assets, "sim:impact_star4_2x2")
  I[36].Rate = 0
  I[36].Parent = I[34]
  I[37] = Instance.new("Part"); I[37].Name = "Halo"
  I[37]:SetAttribute("SimPath", "Halo")
  soft(I[37], "CFrame", CFrame.new(0, 2.2, -4.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[37], "Size", Vector3.new(1, 1, 1))
  soft(I[37], "Transparency", 1)
  I[37].Anchored = true; I[37].CanCollide = false; I[37].CanQuery = false; I[37].CanTouch = false; I[37].CastShadow = false
  I[37].Parent = folder
  I[38] = Instance.new("Attachment"); I[38].Name = "A"
  I[38]:SetAttribute("SimPath", "Halo.A")
  soft(I[38], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[38].Parent = I[37]
  I[39] = Instance.new("ParticleEmitter"); I[39].Name = "Ring0"
  I[39]:SetAttribute("SimPath", "Halo.A.Ring0")
  soft(I[39], "Brightness", 5)
  soft(I[39], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[39], "EmissionDirection", Enum.NormalId.Front)
  soft(I[39], "Enabled", true)
  soft(I[39], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[39], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[39], "FlipbookBlendFrames", false)
  soft(I[39], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[39], "LightEmission", 0.2)
  soft(I[39], "LightInfluence", 0)
  soft(I[39], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[39], "Rate", 0)
  soft(I[39], "Rotation", NumberRange.new(0, 360))
  soft(I[39], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(0.5, 3.825, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[39], "Speed", NumberRange.new(0.0074, 0.0074))
  I[39].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[39], "ZOffset", 0.5)
  I[39].Rate = 0
  I[39].Parent = I[38]
  I[40] = Instance.new("ParticleEmitter"); I[40].Name = "Ring1"
  I[40]:SetAttribute("SimPath", "Halo.A.Ring1")
  soft(I[40], "Brightness", 5)
  soft(I[40], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[40], "EmissionDirection", Enum.NormalId.Front)
  soft(I[40], "Enabled", true)
  soft(I[40], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[40], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[40], "FlipbookBlendFrames", false)
  soft(I[40], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[40], "LightEmission", 0.2)
  soft(I[40], "LightInfluence", 0)
  soft(I[40], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[40], "Rate", 0)
  soft(I[40], "Rotation", NumberRange.new(0, 360))
  soft(I[40], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(0.5, 5.1, 0), NumberSequenceKeypoint.new(1, 6, 0)}))
  soft(I[40], "Speed", NumberRange.new(0.0074, 0.0074))
  I[40].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[40], "ZOffset", 0.5)
  I[40].Rate = 0
  I[40].Parent = I[38]
  I[41] = Instance.new("Part"); I[41].Name = "Floor"
  I[41]:SetAttribute("SimPath", "Floor")
  soft(I[41], "CFrame", CFrame.new(0, 0.45, -3.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[41], "Size", Vector3.new(2.4, 0.1, 2.4))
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
  soft(I[43], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(1, 10, 0)}))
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
  soft(I[44], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(1, 7.8, 0)}))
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
  soft(I[45], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.28, 0.48), NumberSequenceKeypoint.new(0.5, 0.96, 0.32), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[45], "Speed", NumberRange.new(17.7069, 38.9552))
  soft(I[45], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[45].Texture = tex(assets, "sim:spark_needle")
  I[45].Rate = 0
  I[45].Parent = I[41]
  I[46] = Instance.new("Part"); I[46].Name = "FloorSnow"
  I[46]:SetAttribute("SimPath", "FloorSnow")
  soft(I[46], "CFrame", CFrame.new(0, 1.84, -3.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[46], "Size", Vector3.new(4, 0.5, 4))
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
  soft(I[47], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0.16), NumberSequenceKeypoint.new(0.3, 1.36, 0.4), NumberSequenceKeypoint.new(0.6, 1.12, 0.32), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[47], "Speed", NumberRange.new(10.6241, 18.8874))
  I[47].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[47], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[47].Rate = 0
  I[47].Parent = I[46]
  I[48] = meshPart(assets, "sim:dome"); I[48].Name = "FloorDome"
  I[48]:SetAttribute("SimPath", "FloorDome")
  soft(I[48], "CFrame", CFrame.new(0, 0.1, -3.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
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
  I[50] = meshPart(assets, "sim:cc_spike_3"); I[50].Name = "Run00"
  I[50]:SetAttribute("SimPath", "Run00")
  soft(I[50], "CFrame", CFrame.new(-0.2702, -1.0235, -4.7412, -0.312, -0.2136, 0.9258, -0.1779, 0.9703, 0.1639, -0.9333, -0.1136, -0.3407))
  soft(I[50], "Size", Vector3.new(0.791, 1.887, 0.362))
  soft(I[50], "Color", Color3.new(1, 1, 1))
  soft(I[50], "Material", Enum.Material.SmoothPlastic)
  soft(I[50], "Transparency", 1)
  pcall(function() I[50].DoubleSided = true end)
  I[50].Anchored = true; I[50].CanCollide = false; I[50].CanQuery = false; I[50].CanTouch = false; I[50].CastShadow = false
  I[50].Parent = folder
  I[51] = Instance.new("SurfaceAppearance"); I[51].Name = "Look"
  I[51]:SetAttribute("SimPath", "Run00.Look")
  soft(I[51], "Color", Color3.new(0.86, 0.93, 1))
  I[51].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[51], tex(assets, "sim:cc_ice__em"))
  soft(I[51], "EmissiveStrength", 0.22)
  soft(I[51], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[51].Parent = I[50]
  I[52] = meshPart(assets, "sim:cc_spike_1"); I[52].Name = "Run01"
  I[52]:SetAttribute("SimPath", "Run01")
  soft(I[52], "CFrame", CFrame.new(0.4012, -0.9507, -4.9712, -0.2401, 0.2136, -0.947, 0.1648, 0.9703, 0.1771, 0.9567, -0.1136, -0.2681))
  soft(I[52], "Size", Vector3.new(1.061, 1.659, 1.087))
  soft(I[52], "Color", Color3.new(1, 1, 1))
  soft(I[52], "Material", Enum.Material.SmoothPlastic)
  soft(I[52], "Transparency", 1)
  pcall(function() I[52].DoubleSided = true end)
  I[52].Anchored = true; I[52].CanCollide = false; I[52].CanQuery = false; I[52].CanTouch = false; I[52].CastShadow = false
  I[52].Parent = folder
  I[53] = Instance.new("SurfaceAppearance"); I[53].Name = "Look"
  I[53]:SetAttribute("SimPath", "Run01.Look")
  soft(I[53], "Color", Color3.new(0.86, 0.93, 1))
  I[53].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[53], tex(assets, "sim:cc_ice__em"))
  soft(I[53], "EmissiveStrength", 0.22)
  soft(I[53], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[53].Parent = I[52]
  I[54] = meshPart(assets, "sim:plane"); I[54].Name = "Track00"
  I[54]:SetAttribute("SimPath", "Track00")
  soft(I[54], "CFrame", CFrame.new(0, 0.22, -5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[54], "Size", Vector3.new(0.54, 0.05, 0.54))
  soft(I[54], "Color", Color3.new(1, 1, 1))
  soft(I[54], "Material", Enum.Material.SmoothPlastic)
  soft(I[54], "Transparency", 1)
  pcall(function() I[54].DoubleSided = true end)
  I[54].Anchored = true; I[54].CanCollide = false; I[54].CanQuery = false; I[54].CanTouch = false; I[54].CastShadow = false
  I[54].Parent = folder
  I[55] = Instance.new("SurfaceAppearance"); I[55].Name = "Look"
  I[55]:SetAttribute("SimPath", "Track00.Look")
  soft(I[55], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[55], "Color", Color3.new(0.16, 0.68, 1))
  I[55].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[55], tex(assets, "sim:cc_frost__em"))
  soft(I[55], "EmissiveStrength", 1.6)
  soft(I[55], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[55].Parent = I[54]
  I[56] = meshPart(assets, "sim:plane"); I[56].Name = "Track01"
  I[56]:SetAttribute("SimPath", "Track01")
  soft(I[56], "CFrame", CFrame.new(0, 0.245, -5, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[56], "Size", Vector3.new(0.3996, 0.05, 0.3996))
  soft(I[56], "Color", Color3.new(1, 1, 1))
  soft(I[56], "Material", Enum.Material.SmoothPlastic)
  soft(I[56], "Transparency", 1)
  pcall(function() I[56].DoubleSided = true end)
  I[56].Anchored = true; I[56].CanCollide = false; I[56].CanQuery = false; I[56].CanTouch = false; I[56].CastShadow = false
  I[56].Parent = folder
  I[57] = Instance.new("SurfaceAppearance"); I[57].Name = "Look"
  I[57]:SetAttribute("SimPath", "Track01.Look")
  soft(I[57], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[57], "Color", Color3.new(0.68, 0.93, 1))
  I[57].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[57], tex(assets, "sim:cc_frost__em"))
  soft(I[57], "EmissiveStrength", 2.1)
  soft(I[57], "EmissiveTint", Color3.new(0.68, 0.93, 1))
  I[57].Parent = I[56]
  I[58] = meshPart(assets, "sim:plane"); I[58].Name = "Track02"
  I[58]:SetAttribute("SimPath", "Track02")
  soft(I[58], "CFrame", CFrame.new(0, 0.27, -5, -0.6947, 0, 0.7193, 0, 1, 0, -0.7193, 0, -0.6947))
  soft(I[58], "Size", Vector3.new(0.621, 0.05, 0.621))
  soft(I[58], "Color", Color3.new(1, 1, 1))
  soft(I[58], "Material", Enum.Material.SmoothPlastic)
  soft(I[58], "Transparency", 1)
  pcall(function() I[58].DoubleSided = true end)
  I[58].Anchored = true; I[58].CanCollide = false; I[58].CanQuery = false; I[58].CanTouch = false; I[58].CastShadow = false
  I[58].Parent = folder
  I[59] = Instance.new("SurfaceAppearance"); I[59].Name = "Look"
  I[59]:SetAttribute("SimPath", "Track02.Look")
  soft(I[59], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[59], "Color", Color3.new(0.05, 0.3, 1))
  I[59].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[59], tex(assets, "sim:glow_falloff__em"))
  soft(I[59], "EmissiveStrength", 1.5)
  soft(I[59], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[59].Parent = I[58]
  I[60] = meshPart(assets, "sim:cc_spike_1"); I[60].Name = "Run10"
  I[60]:SetAttribute("SimPath", "Run10")
  soft(I[60], "CFrame", CFrame.new(-0.511, -1.141, -5.4436, -0.8711, -0.2493, 0.4231, -0.2819, 0.9593, -0.0152, -0.4021, -0.1325, -0.9059))
  soft(I[60], "Size", Vector3.new(1.248, 2.131, 1.279))
  soft(I[60], "Color", Color3.new(1, 1, 1))
  soft(I[60], "Material", Enum.Material.SmoothPlastic)
  soft(I[60], "Transparency", 1)
  pcall(function() I[60].DoubleSided = true end)
  I[60].Anchored = true; I[60].CanCollide = false; I[60].CanQuery = false; I[60].CanTouch = false; I[60].CastShadow = false
  I[60].Parent = folder
  I[61] = Instance.new("SurfaceAppearance"); I[61].Name = "Look"
  I[61]:SetAttribute("SimPath", "Run10.Look")
  soft(I[61], "Color", Color3.new(0.86, 0.93, 1))
  I[61].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[61], tex(assets, "sim:cc_ice__em"))
  soft(I[61], "EmissiveStrength", 0.22)
  soft(I[61], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[61].Parent = I[60]
  I[62] = meshPart(assets, "sim:cc_spike_3"); I[62].Name = "Run11"
  I[62]:SetAttribute("SimPath", "Run11")
  soft(I[62], "CFrame", CFrame.new(0.4835, -0.9757, -5.7176, 0.9476, 0.2493, 0.1999, -0.2699, 0.9593, 0.0829, -0.1711, -0.1326, 0.9763))
  soft(I[62], "Size", Vector3.new(0.93, 1.849, 0.426))
  soft(I[62], "Color", Color3.new(1, 1, 1))
  soft(I[62], "Material", Enum.Material.SmoothPlastic)
  soft(I[62], "Transparency", 1)
  pcall(function() I[62].DoubleSided = true end)
  I[62].Anchored = true; I[62].CanCollide = false; I[62].CanQuery = false; I[62].CanTouch = false; I[62].CastShadow = false
  I[62].Parent = folder
  I[63] = Instance.new("SurfaceAppearance"); I[63].Name = "Look"
  I[63]:SetAttribute("SimPath", "Run11.Look")
  soft(I[63], "Color", Color3.new(0.86, 0.93, 1))
  I[63].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[63], tex(assets, "sim:cc_ice__em"))
  soft(I[63], "EmissiveStrength", 0.22)
  soft(I[63], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[63].Parent = I[62]
  I[64] = meshPart(assets, "sim:cc_spike_3"); I[64].Name = "Run20"
  I[64]:SetAttribute("SimPath", "Run20")
  soft(I[64], "CFrame", CFrame.new(-0.6149, -1.3536, -5.9154, -0.2011, -0.2845, 0.9373, -0.2132, 0.9466, 0.2416, -0.9561, -0.1513, -0.251))
  soft(I[64], "Size", Vector3.new(1.07, 2.576, 0.49))
  soft(I[64], "Color", Color3.new(1, 1, 1))
  soft(I[64], "Material", Enum.Material.SmoothPlastic)
  soft(I[64], "Transparency", 1)
  pcall(function() I[64].DoubleSided = true end)
  I[64].Anchored = true; I[64].CanCollide = false; I[64].CanQuery = false; I[64].CanTouch = false; I[64].CastShadow = false
  I[64].Parent = folder
  I[65] = Instance.new("SurfaceAppearance"); I[65].Name = "Look"
  I[65]:SetAttribute("SimPath", "Run20.Look")
  soft(I[65], "Color", Color3.new(0.86, 0.93, 1))
  I[65].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[65], tex(assets, "sim:cc_ice__em"))
  soft(I[65], "EmissiveStrength", 0.22)
  soft(I[65], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[65].Parent = I[64]
  I[66] = meshPart(assets, "sim:cc_spike_1"); I[66].Name = "Run21"
  I[66]:SetAttribute("SimPath", "Run21")
  soft(I[66], "CFrame", CFrame.new(0.2729, -1.5762, -6.0903, 0.1092, 0.2845, -0.9524, 0.1248, 0.9466, 0.2971, 0.9862, -0.1513, 0.0679))
  soft(I[66], "Size", Vector3.new(1.435, 2.827, 1.471))
  soft(I[66], "Color", Color3.new(1, 1, 1))
  soft(I[66], "Material", Enum.Material.SmoothPlastic)
  soft(I[66], "Transparency", 1)
  pcall(function() I[66].DoubleSided = true end)
  I[66].Anchored = true; I[66].CanCollide = false; I[66].CanQuery = false; I[66].CanTouch = false; I[66].CastShadow = false
  I[66].Parent = folder
  I[67] = Instance.new("SurfaceAppearance"); I[67].Name = "Look"
  I[67]:SetAttribute("SimPath", "Run21.Look")
  soft(I[67], "Color", Color3.new(0.86, 0.93, 1))
  I[67].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[67], tex(assets, "sim:cc_ice__em"))
  soft(I[67], "EmissiveStrength", 0.22)
  soft(I[67], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[67].Parent = I[66]
  I[68] = meshPart(assets, "sim:plane"); I[68].Name = "Track20"
  I[68]:SetAttribute("SimPath", "Track20")
  soft(I[68], "CFrame", CFrame.new(0, 0.24, -6.44, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[68], "Size", Vector3.new(0.684, 0.05, 0.684))
  soft(I[68], "Color", Color3.new(1, 1, 1))
  soft(I[68], "Material", Enum.Material.SmoothPlastic)
  soft(I[68], "Transparency", 1)
  pcall(function() I[68].DoubleSided = true end)
  I[68].Anchored = true; I[68].CanCollide = false; I[68].CanQuery = false; I[68].CanTouch = false; I[68].CastShadow = false
  I[68].Parent = folder
  I[69] = Instance.new("SurfaceAppearance"); I[69].Name = "Look"
  I[69]:SetAttribute("SimPath", "Track20.Look")
  soft(I[69], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[69], "Color", Color3.new(0.16, 0.68, 1))
  I[69].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[69], tex(assets, "sim:cc_frost__em"))
  soft(I[69], "EmissiveStrength", 1.6)
  soft(I[69], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[69].Parent = I[68]
  I[70] = meshPart(assets, "sim:plane"); I[70].Name = "Track21"
  I[70]:SetAttribute("SimPath", "Track21")
  soft(I[70], "CFrame", CFrame.new(0, 0.265, -6.44, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[70], "Size", Vector3.new(0.5062, 0.05, 0.5062))
  soft(I[70], "Color", Color3.new(1, 1, 1))
  soft(I[70], "Material", Enum.Material.SmoothPlastic)
  soft(I[70], "Transparency", 1)
  pcall(function() I[70].DoubleSided = true end)
  I[70].Anchored = true; I[70].CanCollide = false; I[70].CanQuery = false; I[70].CanTouch = false; I[70].CastShadow = false
  I[70].Parent = folder
  I[71] = Instance.new("SurfaceAppearance"); I[71].Name = "Look"
  I[71]:SetAttribute("SimPath", "Track21.Look")
  soft(I[71], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[71], "Color", Color3.new(0.68, 0.93, 1))
  I[71].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[71], tex(assets, "sim:cc_frost__em"))
  soft(I[71], "EmissiveStrength", 2.1)
  soft(I[71], "EmissiveTint", Color3.new(0.68, 0.93, 1))
  I[71].Parent = I[70]
  I[72] = meshPart(assets, "sim:plane"); I[72].Name = "Track22"
  I[72]:SetAttribute("SimPath", "Track22")
  soft(I[72], "CFrame", CFrame.new(0, 0.29, -6.44, -0.6947, 0, 0.7193, 0, 1, 0, -0.7193, 0, -0.6947))
  soft(I[72], "Size", Vector3.new(0.7866, 0.05, 0.7866))
  soft(I[72], "Color", Color3.new(1, 1, 1))
  soft(I[72], "Material", Enum.Material.SmoothPlastic)
  soft(I[72], "Transparency", 1)
  pcall(function() I[72].DoubleSided = true end)
  I[72].Anchored = true; I[72].CanCollide = false; I[72].CanQuery = false; I[72].CanTouch = false; I[72].CastShadow = false
  I[72].Parent = folder
  I[73] = Instance.new("SurfaceAppearance"); I[73].Name = "Look"
  I[73]:SetAttribute("SimPath", "Track22.Look")
  soft(I[73], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[73], "Color", Color3.new(0.05, 0.3, 1))
  I[73].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[73], tex(assets, "sim:glow_falloff__em"))
  soft(I[73], "EmissiveStrength", 1.5)
  soft(I[73], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[73].Parent = I[72]
  I[74] = meshPart(assets, "sim:cc_spike_1"); I[74].Name = "Run30"
  I[74]:SetAttribute("SimPath", "Run30")
  soft(I[74], "CFrame", CFrame.new(-0.505, -1.4415, -7.0106, 0.3536, -0.3193, -0.8792, 0.2834, 0.9323, -0.2246, 0.8914, -0.1698, 0.4201))
  soft(I[74], "Size", Vector3.new(1.623, 2.646, 1.663))
  soft(I[74], "Color", Color3.new(1, 1, 1))
  soft(I[74], "Material", Enum.Material.SmoothPlastic)
  soft(I[74], "Transparency", 1)
  pcall(function() I[74].DoubleSided = true end)
  I[74].Anchored = true; I[74].CanCollide = false; I[74].CanQuery = false; I[74].CanTouch = false; I[74].CastShadow = false
  I[74].Parent = folder
  I[75] = Instance.new("SurfaceAppearance"); I[75].Name = "Look"
  I[75]:SetAttribute("SimPath", "Run30.Look")
  soft(I[75], "Color", Color3.new(0.86, 0.93, 1))
  I[75].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[75], tex(assets, "sim:cc_ice__em"))
  soft(I[75], "EmissiveStrength", 0.22)
  soft(I[75], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[75].Parent = I[74]
  I[76] = meshPart(assets, "sim:cc_spike_3"); I[76].Name = "Run31"
  I[76]:SetAttribute("SimPath", "Run31")
  soft(I[76], "CFrame", CFrame.new(0.2062, -1.3032, -6.9658, 0.8237, 0.3193, -0.4685, -0.1845, 0.9323, 0.311, 0.5361, -0.1698, 0.8269))
  soft(I[76], "Size", Vector3.new(1.21, 2.529, 0.554))
  soft(I[76], "Color", Color3.new(1, 1, 1))
  soft(I[76], "Material", Enum.Material.SmoothPlastic)
  soft(I[76], "Transparency", 1)
  pcall(function() I[76].DoubleSided = true end)
  I[76].Anchored = true; I[76].CanCollide = false; I[76].CanQuery = false; I[76].CanTouch = false; I[76].CastShadow = false
  I[76].Parent = folder
  I[77] = Instance.new("SurfaceAppearance"); I[77].Name = "Look"
  I[77]:SetAttribute("SimPath", "Run31.Look")
  soft(I[77], "Color", Color3.new(0.86, 0.93, 1))
  I[77].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[77], tex(assets, "sim:cc_ice__em"))
  soft(I[77], "EmissiveStrength", 0.22)
  soft(I[77], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[77].Parent = I[76]
  I[78] = meshPart(assets, "sim:cc_spike_3"); I[78].Name = "Run40"
  I[78]:SetAttribute("SimPath", "Run40")
  soft(I[78], "CFrame", CFrame.new(-0.9239, -1.6217, -7.8734, 0.2404, -0.3535, -0.904, 0.2832, 0.9164, -0.283, 0.9284, -0.188, 0.3204))
  soft(I[78], "Size", Vector3.new(1.349, 2.939, 0.617))
  soft(I[78], "Color", Color3.new(1, 1, 1))
  soft(I[78], "Material", Enum.Material.SmoothPlastic)
  soft(I[78], "Transparency", 1)
  pcall(function() I[78].DoubleSided = true end)
  I[78].Anchored = true; I[78].CanCollide = false; I[78].CanQuery = false; I[78].CanTouch = false; I[78].CastShadow = false
  I[78].Parent = folder
  I[79] = Instance.new("SurfaceAppearance"); I[79].Name = "Look"
  I[79]:SetAttribute("SimPath", "Run40.Look")
  soft(I[79], "Color", Color3.new(0.86, 0.93, 1))
  I[79].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[79], tex(assets, "sim:cc_ice__em"))
  soft(I[79], "EmissiveStrength", 0.22)
  soft(I[79], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[79].Parent = I[78]
  I[80] = meshPart(assets, "sim:cc_spike_1"); I[80].Name = "Run41"
  I[80]:SetAttribute("SimPath", "Run41")
  soft(I[80], "CFrame", CFrame.new(0.4755, -1.9238, -7.7055, 0.6266, 0.3535, -0.6946, -0.0828, 0.9164, 0.3917, 0.775, -0.188, 0.6034))
  soft(I[80], "Size", Vector3.new(1.81, 3.611, 1.855))
  soft(I[80], "Color", Color3.new(1, 1, 1))
  soft(I[80], "Material", Enum.Material.SmoothPlastic)
  soft(I[80], "Transparency", 1)
  pcall(function() I[80].DoubleSided = true end)
  I[80].Anchored = true; I[80].CanCollide = false; I[80].CanQuery = false; I[80].CanTouch = false; I[80].CastShadow = false
  I[80].Parent = folder
  I[81] = Instance.new("SurfaceAppearance"); I[81].Name = "Look"
  I[81]:SetAttribute("SimPath", "Run41.Look")
  soft(I[81], "Color", Color3.new(0.86, 0.93, 1))
  I[81].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[81], tex(assets, "sim:cc_ice__em"))
  soft(I[81], "EmissiveStrength", 0.22)
  soft(I[81], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[81].Parent = I[80]
  I[82] = meshPart(assets, "sim:plane"); I[82].Name = "Track40"
  I[82]:SetAttribute("SimPath", "Track40")
  soft(I[82], "CFrame", CFrame.new(0, 0.26, -7.88, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[82], "Size", Vector3.new(0.828, 0.05, 0.828))
  soft(I[82], "Color", Color3.new(1, 1, 1))
  soft(I[82], "Material", Enum.Material.SmoothPlastic)
  soft(I[82], "Transparency", 1)
  pcall(function() I[82].DoubleSided = true end)
  I[82].Anchored = true; I[82].CanCollide = false; I[82].CanQuery = false; I[82].CanTouch = false; I[82].CastShadow = false
  I[82].Parent = folder
  I[83] = Instance.new("SurfaceAppearance"); I[83].Name = "Look"
  I[83]:SetAttribute("SimPath", "Track40.Look")
  soft(I[83], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[83], "Color", Color3.new(0.16, 0.68, 1))
  I[83].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[83], tex(assets, "sim:cc_frost__em"))
  soft(I[83], "EmissiveStrength", 1.6)
  soft(I[83], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[83].Parent = I[82]
  I[84] = meshPart(assets, "sim:plane"); I[84].Name = "Track41"
  I[84]:SetAttribute("SimPath", "Track41")
  soft(I[84], "CFrame", CFrame.new(0, 0.285, -7.88, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[84], "Size", Vector3.new(0.6127, 0.05, 0.6127))
  soft(I[84], "Color", Color3.new(1, 1, 1))
  soft(I[84], "Material", Enum.Material.SmoothPlastic)
  soft(I[84], "Transparency", 1)
  pcall(function() I[84].DoubleSided = true end)
  I[84].Anchored = true; I[84].CanCollide = false; I[84].CanQuery = false; I[84].CanTouch = false; I[84].CastShadow = false
  I[84].Parent = folder
  I[85] = Instance.new("SurfaceAppearance"); I[85].Name = "Look"
  I[85]:SetAttribute("SimPath", "Track41.Look")
  soft(I[85], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[85], "Color", Color3.new(0.68, 0.93, 1))
  I[85].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[85], tex(assets, "sim:cc_frost__em"))
  soft(I[85], "EmissiveStrength", 2.1)
  soft(I[85], "EmissiveTint", Color3.new(0.68, 0.93, 1))
  I[85].Parent = I[84]
  I[86] = meshPart(assets, "sim:plane"); I[86].Name = "Track42"
  I[86]:SetAttribute("SimPath", "Track42")
  soft(I[86], "CFrame", CFrame.new(0, 0.31, -7.88, -0.6947, 0, 0.7193, 0, 1, 0, -0.7193, 0, -0.6947))
  soft(I[86], "Size", Vector3.new(0.9522, 0.05, 0.9522))
  soft(I[86], "Color", Color3.new(1, 1, 1))
  soft(I[86], "Material", Enum.Material.SmoothPlastic)
  soft(I[86], "Transparency", 1)
  pcall(function() I[86].DoubleSided = true end)
  I[86].Anchored = true; I[86].CanCollide = false; I[86].CanQuery = false; I[86].CanTouch = false; I[86].CastShadow = false
  I[86].Parent = folder
  I[87] = Instance.new("SurfaceAppearance"); I[87].Name = "Look"
  I[87]:SetAttribute("SimPath", "Track42.Look")
  soft(I[87], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[87], "Color", Color3.new(0.05, 0.3, 1))
  I[87].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[87], tex(assets, "sim:glow_falloff__em"))
  soft(I[87], "EmissiveStrength", 1.5)
  soft(I[87], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[87].Parent = I[86]
  I[88] = meshPart(assets, "sim:cc_spike_1"); I[88].Name = "Run50"
  I[88]:SetAttribute("SimPath", "Run50")
  soft(I[88], "CFrame", CFrame.new(-0.6879, -2.0346, -8.2561, 0.7681, -0.3871, -0.5101, 0.4378, 0.8988, -0.0228, 0.4673, -0.2058, 0.8598))
  soft(I[88], "Size", Vector3.new(1.997, 3.787, 2.047))
  soft(I[88], "Color", Color3.new(1, 1, 1))
  soft(I[88], "Material", Enum.Material.SmoothPlastic)
  soft(I[88], "Transparency", 1)
  pcall(function() I[88].DoubleSided = true end)
  I[88].Anchored = true; I[88].CanCollide = false; I[88].CanQuery = false; I[88].CanTouch = false; I[88].CastShadow = false
  I[88].Parent = folder
  I[89] = Instance.new("SurfaceAppearance"); I[89].Name = "Look"
  I[89]:SetAttribute("SimPath", "Run50.Look")
  soft(I[89], "Color", Color3.new(0.86, 0.93, 1))
  I[89].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[89], tex(assets, "sim:cc_ice__em"))
  soft(I[89], "EmissiveStrength", 0.22)
  soft(I[89], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[89].Parent = I[88]
  I[90] = meshPart(assets, "sim:cc_spike_3"); I[90].Name = "Run51"
  I[90]:SetAttribute("SimPath", "Run51")
  soft(I[90], "CFrame", CFrame.new(0.7897, -1.8038, -7.9644, 0.0206, 0.3871, 0.9218, -0.2316, 0.8988, -0.3722, -0.9726, -0.2058, 0.1081))
  soft(I[90], "Size", Vector3.new(1.489, 3.558, 0.681))
  soft(I[90], "Color", Color3.new(1, 1, 1))
  soft(I[90], "Material", Enum.Material.SmoothPlastic)
  soft(I[90], "Transparency", 1)
  pcall(function() I[90].DoubleSided = true end)
  I[90].Anchored = true; I[90].CanCollide = false; I[90].CanQuery = false; I[90].CanTouch = false; I[90].CastShadow = false
  I[90].Parent = folder
  I[91] = Instance.new("SurfaceAppearance"); I[91].Name = "Look"
  I[91]:SetAttribute("SimPath", "Run51.Look")
  soft(I[91], "Color", Color3.new(0.86, 0.93, 1))
  I[91].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[91], tex(assets, "sim:cc_ice__em"))
  soft(I[91], "EmissiveStrength", 0.22)
  soft(I[91], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[91].Parent = I[90]
  I[92] = Instance.new("Part"); I[92].Name = "Spray"
  I[92]:SetAttribute("SimPath", "Spray")
  soft(I[92], "CFrame", CFrame.new(0, 0.6, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[92], "Size", Vector3.new(1.6, 0.6, 1.6))
  soft(I[92], "Transparency", 1)
  I[92].Anchored = true; I[92].CanCollide = false; I[92].CanQuery = false; I[92].CanTouch = false; I[92].CastShadow = false
  I[92].Parent = folder
  I[93] = Instance.new("ParticleEmitter"); I[93].Name = "Snow"
  I[93]:SetAttribute("SimPath", "Spray.Snow")
  soft(I[93], "Acceleration", Vector3.new(0, 3.136, 0))
  soft(I[93], "Brightness", 4.5)
  soft(I[93], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[93], "Drag", 1.476)
  soft(I[93], "Enabled", true)
  soft(I[93], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[93], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[93], "FlipbookBlendFrames", false)
  soft(I[93], "Lifetime", NumberRange.new(0.6, 1.05))
  soft(I[93], "LightInfluence", 0)
  soft(I[93], "Rate", 0)
  soft(I[93], "Rotation", NumberRange.new(0, 360))
  soft(I[93], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[93], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(0.4, 1, 0.3), NumberSequenceKeypoint.new(1, 0.3, 0)}))
  soft(I[93], "Speed", NumberRange.new(2.9512, 7.3779))
  I[93].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[93], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2, 0), NumberSequenceKeypoint.new(0.5, 0.45, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[93].Rate = 0
  I[93].Parent = I[92]
  I[94] = Instance.new("Part"); I[94].Name = "Boom"
  I[94]:SetAttribute("SimPath", "Boom")
  soft(I[94], "CFrame", CFrame.new(0, 2.6, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[94], "Size", Vector3.new(2, 2, 2))
  soft(I[94], "Transparency", 1)
  soft(I[94], "Shape", Enum.PartType.Ball)
  I[94].Anchored = true; I[94].CanCollide = false; I[94].CanQuery = false; I[94].CanTouch = false; I[94].CastShadow = false
  I[94].Parent = folder
  I[95] = Instance.new("Attachment"); I[95].Name = "A"
  I[95]:SetAttribute("SimPath", "Boom.A")
  soft(I[95], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[95].Parent = I[94]
  I[96] = Instance.new("ParticleEmitter"); I[96].Name = "Flash"
  I[96]:SetAttribute("SimPath", "Boom.A.Flash")
  soft(I[96], "Brightness", 4)
  soft(I[96], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[96], "Enabled", true)
  soft(I[96], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[96], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[96], "FlipbookStartRandom", true)
  soft(I[96], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[96], "LightEmission", 1)
  soft(I[96], "LightInfluence", 0)
  soft(I[96], "Rate", 0)
  soft(I[96], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.125, 0), NumberSequenceKeypoint.new(1, 5.625, 0)}))
  soft(I[96], "Speed", NumberRange.new(0, 0))
  I[96].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[96], "ZOffset", 6)
  I[96].Rate = 0
  I[96].Parent = I[95]
  I[97] = Instance.new("ParticleEmitter"); I[97].Name = "Star"
  I[97]:SetAttribute("SimPath", "Boom.A.Star")
  soft(I[97], "Brightness", 7)
  soft(I[97], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[97], "Enabled", true)
  soft(I[97], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[97], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[97], "FlipbookBlendFrames", false)
  soft(I[97], "Lifetime", NumberRange.new(0.51, 0.51))
  soft(I[97], "LightInfluence", 0)
  soft(I[97], "Rate", 0)
  soft(I[97], "Rotation", NumberRange.new(0, 360))
  soft(I[97], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.75, 0), NumberSequenceKeypoint.new(1, 9.375, 0)}))
  soft(I[97], "Speed", NumberRange.new(0, 0))
  I[97].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[97], "ZOffset", 3)
  I[97].Rate = 0
  I[97].Parent = I[95]
  I[98] = Instance.new("ParticleEmitter"); I[98].Name = "Dark"
  I[98]:SetAttribute("SimPath", "Boom.A.Dark")
  soft(I[98], "Brightness", 3)
  soft(I[98], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[98], "Enabled", true)
  soft(I[98], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[98], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[98], "FlipbookBlendFrames", false)
  soft(I[98], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[98], "LightInfluence", 0)
  soft(I[98], "Rate", 0)
  soft(I[98], "Rotation", NumberRange.new(0, 360))
  soft(I[98], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 5, 0), NumberSequenceKeypoint.new(1, 10.9375, 0)}))
  soft(I[98], "Speed", NumberRange.new(0, 0))
  I[98].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[98], "ZOffset", 0.5)
  I[98].Rate = 0
  I[98].Parent = I[95]
  I[99] = Instance.new("ParticleEmitter"); I[99].Name = "Needles"
  I[99]:SetAttribute("SimPath", "Boom.Needles")
  soft(I[99], "Brightness", 4.5)
  soft(I[99], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[99], "Drag", 3.689)
  soft(I[99], "Enabled", true)
  soft(I[99], "Lifetime", NumberRange.new(0.3, 0.675))
  soft(I[99], "LightEmission", 0.5)
  soft(I[99], "LightInfluence", 0)
  soft(I[99], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[99], "Rate", 0)
  soft(I[99], "Rotation", NumberRange.new(90, 90))
  soft(I[99], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[99], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.5625, 0.5625), NumberSequenceKeypoint.new(0.6, 1.0625, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[99], "Speed", NumberRange.new(38.7339, 77.4677))
  soft(I[99], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[99].Texture = tex(assets, "sim:spark_needle")
  soft(I[99], "ZOffset", 2)
  I[99].Rate = 0
  I[99].Parent = I[94]
  I[100] = Instance.new("ParticleEmitter"); I[100].Name = "Slivers"
  I[100]:SetAttribute("SimPath", "Boom.Slivers")
  soft(I[100], "Acceleration", Vector3.new(0, -19.863, 0))
  soft(I[100], "Brightness", 6)
  soft(I[100], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[100], "Drag", 1.771)
  soft(I[100], "Enabled", true)
  soft(I[100], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[100], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[100], "FlipbookStartRandom", true)
  soft(I[100], "Lifetime", NumberRange.new(0.675, 1.35))
  soft(I[100], "LightInfluence", 0)
  soft(I[100], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[100], "Rate", 0)
  soft(I[100], "Rotation", NumberRange.new(90, 90))
  soft(I[100], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[100], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3125, 0), NumberSequenceKeypoint.new(0.12, 1.0625, 0.4375), NumberSequenceKeypoint.new(0.7, 0.875, 0.3125), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[100], "Speed", NumberRange.new(18.4447, 47.9562))
  I[100].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[100], "ZOffset", 2.5)
  I[100].Rate = 0
  I[100].Parent = I[94]
  I[101] = Instance.new("ParticleEmitter"); I[101].Name = "Mist"
  I[101]:SetAttribute("SimPath", "Boom.Mist")
  soft(I[101], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[101], "Brightness", 4)
  soft(I[101], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[101], "Drag", 2.213)
  soft(I[101], "Enabled", true)
  soft(I[101], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[101], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[101], "FlipbookBlendFrames", false)
  soft(I[101], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[101], "LightInfluence", 0.1)
  soft(I[101], "Rate", 0)
  soft(I[101], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[101], "Rotation", NumberRange.new(0, 360))
  soft(I[101], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[101], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.125, 0), NumberSequenceKeypoint.new(1, 3.75, 0.875)}))
  soft(I[101], "Speed", NumberRange.new(5.5334, 14.7558))
  I[101].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[101], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[101], "ZOffset", -1)
  I[101].Rate = 0
  I[101].Parent = I[94]
  I[102] = Instance.new("Part"); I[102].Name = "BoomSky"
  I[102]:SetAttribute("SimPath", "BoomSky")
  soft(I[102], "CFrame", CFrame.new(0, 2.6, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[102], "Size", Vector3.new(1, 1, 1))
  soft(I[102], "Transparency", 1)
  I[102].Anchored = true; I[102].CanCollide = false; I[102].CanQuery = false; I[102].CanTouch = false; I[102].CastShadow = false
  I[102].Parent = folder
  I[103] = Instance.new("Attachment"); I[103].Name = "A"
  I[103]:SetAttribute("SimPath", "BoomSky.A")
  soft(I[103], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[103].Parent = I[102]
  I[104] = Instance.new("ParticleEmitter"); I[104].Name = "Up"
  I[104]:SetAttribute("SimPath", "BoomSky.A.Up")
  soft(I[104], "Acceleration", Vector3.new(0, -31.362, 0))
  soft(I[104], "Brightness", 6)
  soft(I[104], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[104], "Drag", 1.18)
  soft(I[104], "Enabled", true)
  soft(I[104], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[104], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[104], "FlipbookStartRandom", true)
  soft(I[104], "Lifetime", NumberRange.new(0.9, 1.725))
  soft(I[104], "LightInfluence", 0)
  soft(I[104], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[104], "Rate", 0)
  soft(I[104], "Rotation", NumberRange.new(90, 90))
  soft(I[104], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.15, 0.9375, 0.375), NumberSequenceKeypoint.new(0.7, 0.6875, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[104], "Speed", NumberRange.new(31.356, 64.5564))
  soft(I[104], "SpreadAngle", Vector2.new(42, 42))
  I[104].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[104], "ZOffset", 1)
  I[104].Rate = 0
  I[104].Parent = I[103]
  I[105] = Instance.new("ParticleEmitter"); I[105].Name = "Glitter"
  I[105]:SetAttribute("SimPath", "BoomSky.A.Glitter")
  soft(I[105], "Acceleration", Vector3.new(0, -13.59, 0))
  soft(I[105], "Brightness", 4)
  soft(I[105], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[105], "Drag", 1.18)
  soft(I[105], "Enabled", true)
  soft(I[105], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[105], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[105], "FlipbookStartRandom", true)
  soft(I[105], "Lifetime", NumberRange.new(1.05, 2.25))
  soft(I[105], "LightEmission", 1)
  soft(I[105], "LightInfluence", 0)
  soft(I[105], "Rate", 0)
  soft(I[105], "RotSpeed", NumberRange.new(-133.3333, 133.3333))
  soft(I[105], "Rotation", NumberRange.new(0, 360))
  soft(I[105], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.4375, 0.1563), NumberSequenceKeypoint.new(0.7, 0.25, 0.0938), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[105], "Speed", NumberRange.new(12.9113, 36.8894))
  soft(I[105], "SpreadAngle", Vector2.new(70, 70))
  I[105].Texture = tex(assets, "sim:impact_star4_2x2")
  I[105].Rate = 0
  I[105].Parent = I[103]
  I[106] = Instance.new("Part"); I[106].Name = "Wave"
  I[106]:SetAttribute("SimPath", "Wave")
  soft(I[106], "CFrame", CFrame.new(0, 0.45, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[106], "Size", Vector3.new(3.6, 0.1, 3.6))
  soft(I[106], "Transparency", 1)
  I[106].Anchored = true; I[106].CanCollide = false; I[106].CanQuery = false; I[106].CanTouch = false; I[106].CastShadow = false
  I[106].Parent = folder
  I[107] = Instance.new("Attachment"); I[107].Name = "A"
  I[107]:SetAttribute("SimPath", "Wave.A")
  soft(I[107], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[107].Parent = I[106]
  I[108] = Instance.new("ParticleEmitter"); I[108].Name = "Ring0"
  I[108]:SetAttribute("SimPath", "Wave.A.Ring0")
  soft(I[108], "Brightness", 5)
  soft(I[108], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[108], "Enabled", true)
  soft(I[108], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[108], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[108], "FlipbookBlendFrames", false)
  soft(I[108], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[108], "LightEmission", 0.2)
  soft(I[108], "LightInfluence", 0)
  soft(I[108], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[108], "Rate", 0)
  soft(I[108], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(1, 15, 0)}))
  soft(I[108], "Speed", NumberRange.new(0.0074, 0.0074))
  I[108].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[108], "ZOffset", 0.3)
  I[108].Rate = 0
  I[108].Parent = I[107]
  I[109] = Instance.new("ParticleEmitter"); I[109].Name = "Ring1"
  I[109]:SetAttribute("SimPath", "Wave.A.Ring1")
  soft(I[109], "Brightness", 5)
  soft(I[109], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[109], "Enabled", true)
  soft(I[109], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[109], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[109], "FlipbookBlendFrames", false)
  soft(I[109], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[109], "LightEmission", 0.2)
  soft(I[109], "LightInfluence", 0)
  soft(I[109], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[109], "Rate", 0)
  soft(I[109], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(1, 11.7, 0)}))
  soft(I[109], "Speed", NumberRange.new(0.0074, 0.0074))
  I[109].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[109], "ZOffset", 0.25)
  I[109].Rate = 0
  I[109].Parent = I[107]
  I[110] = Instance.new("ParticleEmitter"); I[110].Name = "Race"
  I[110]:SetAttribute("SimPath", "Wave.Race")
  soft(I[110], "Brightness", 4)
  soft(I[110], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[110], "Drag", 3.689)
  soft(I[110], "Enabled", true)
  soft(I[110], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[110], "LightEmission", 0.6)
  soft(I[110], "LightInfluence", 0)
  soft(I[110], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[110], "Rate", 0)
  soft(I[110], "Rotation", NumberRange.new(90, 90))
  soft(I[110], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[110], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[110], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.92, 0.72), NumberSequenceKeypoint.new(0.5, 1.44, 0.48), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[110], "Speed", NumberRange.new(26.5604, 58.4328))
  soft(I[110], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[110].Texture = tex(assets, "sim:spark_needle")
  I[110].Rate = 0
  I[110].Parent = I[106]
  I[111] = Instance.new("Part"); I[111].Name = "WaveSnow"
  I[111]:SetAttribute("SimPath", "WaveSnow")
  soft(I[111], "CFrame", CFrame.new(0, 2.76, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[111], "Size", Vector3.new(6, 0.5, 6))
  soft(I[111], "Transparency", 1)
  I[111].Anchored = true; I[111].CanCollide = false; I[111].CanQuery = false; I[111].CanTouch = false; I[111].CastShadow = false
  I[111].Parent = folder
  I[112] = Instance.new("ParticleEmitter"); I[112].Name = "Puffs"
  I[112]:SetAttribute("SimPath", "WaveSnow.Puffs")
  soft(I[112], "Acceleration", Vector3.new(0, 1.568, 0))
  soft(I[112], "Brightness", 4.5)
  soft(I[112], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[112], "Drag", 2.213)
  soft(I[112], "Enabled", true)
  soft(I[112], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[112], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[112], "FlipbookBlendFrames", false)
  soft(I[112], "Lifetime", NumberRange.new(0.825, 1.5))
  soft(I[112], "LightInfluence", 0)
  soft(I[112], "Rate", 0)
  soft(I[112], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[112], "Rotation", NumberRange.new(0, 360))
  soft(I[112], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[112], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[112], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0.24), NumberSequenceKeypoint.new(0.3, 2.04, 0.6), NumberSequenceKeypoint.new(0.6, 1.68, 0.48), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[112], "Speed", NumberRange.new(15.9362, 28.3311))
  I[112].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[112], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[112].Rate = 0
  I[112].Parent = I[111]
  I[113] = meshPart(assets, "sim:dome"); I[113].Name = "WaveDome"
  I[113]:SetAttribute("SimPath", "WaveDome")
  soft(I[113], "CFrame", CFrame.new(0, 0.1, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[113], "Size", Vector3.new(2, 1, 2))
  soft(I[113], "Color", Color3.new(1, 1, 1))
  soft(I[113], "Material", Enum.Material.SmoothPlastic)
  soft(I[113], "Transparency", 1)
  pcall(function() I[113].DoubleSided = true end)
  I[113].Anchored = true; I[113].CanCollide = false; I[113].CanQuery = false; I[113].CanTouch = false; I[113].CastShadow = false
  I[113].Parent = folder
  I[114] = Instance.new("SurfaceAppearance"); I[114].Name = "Look"
  I[114]:SetAttribute("SimPath", "WaveDome.Look")
  soft(I[114], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[114], "Color", Color3.new(0.16, 0.68, 1))
  I[114].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[114], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[114], "EmissiveStrength", 2.2)
  soft(I[114], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[114].Parent = I[113]
  I[115] = meshPart(assets, "sim:plane"); I[115].Name = "Frost0"
  I[115]:SetAttribute("SimPath", "Frost0")
  soft(I[115], "CFrame", CFrame.new(0, 0.22, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[115], "Size", Vector3.new(3, 0.05, 3))
  soft(I[115], "Color", Color3.new(1, 1, 1))
  soft(I[115], "Material", Enum.Material.SmoothPlastic)
  soft(I[115], "Transparency", 1)
  pcall(function() I[115].DoubleSided = true end)
  I[115].Anchored = true; I[115].CanCollide = false; I[115].CanQuery = false; I[115].CanTouch = false; I[115].CastShadow = false
  I[115].Parent = folder
  I[116] = Instance.new("SurfaceAppearance"); I[116].Name = "Look"
  I[116]:SetAttribute("SimPath", "Frost0.Look")
  soft(I[116], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[116], "Color", Color3.new(0.16, 0.68, 1))
  I[116].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[116], tex(assets, "sim:cc_frost__em"))
  soft(I[116], "EmissiveStrength", 1.6)
  soft(I[116], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[116].Parent = I[115]
  I[117] = meshPart(assets, "sim:plane"); I[117].Name = "Frost1"
  I[117]:SetAttribute("SimPath", "Frost1")
  soft(I[117], "CFrame", CFrame.new(0, 0.245, -10, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[117], "Size", Vector3.new(2.22, 0.05, 2.22))
  soft(I[117], "Color", Color3.new(1, 1, 1))
  soft(I[117], "Material", Enum.Material.SmoothPlastic)
  soft(I[117], "Transparency", 1)
  pcall(function() I[117].DoubleSided = true end)
  I[117].Anchored = true; I[117].CanCollide = false; I[117].CanQuery = false; I[117].CanTouch = false; I[117].CastShadow = false
  I[117].Parent = folder
  I[118] = Instance.new("SurfaceAppearance"); I[118].Name = "Look"
  I[118]:SetAttribute("SimPath", "Frost1.Look")
  soft(I[118], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[118], "Color", Color3.new(0.68, 0.93, 1))
  I[118].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[118], tex(assets, "sim:cc_frost__em"))
  soft(I[118], "EmissiveStrength", 2.1)
  soft(I[118], "EmissiveTint", Color3.new(0.68, 0.93, 1))
  I[118].Parent = I[117]
  I[119] = meshPart(assets, "sim:plane"); I[119].Name = "Frost2"
  I[119]:SetAttribute("SimPath", "Frost2")
  soft(I[119], "CFrame", CFrame.new(0, 0.27, -10, -0.6947, 0, 0.7193, 0, 1, 0, -0.7193, 0, -0.6947))
  soft(I[119], "Size", Vector3.new(1.44, 0.05, 1.44))
  soft(I[119], "Color", Color3.new(1, 1, 1))
  soft(I[119], "Material", Enum.Material.SmoothPlastic)
  soft(I[119], "Transparency", 1)
  pcall(function() I[119].DoubleSided = true end)
  I[119].Anchored = true; I[119].CanCollide = false; I[119].CanQuery = false; I[119].CanTouch = false; I[119].CastShadow = false
  I[119].Parent = folder
  I[120] = Instance.new("SurfaceAppearance"); I[120].Name = "Look"
  I[120]:SetAttribute("SimPath", "Frost2.Look")
  soft(I[120], "AlphaMode", Enum.AlphaMode.Transparency)
  I[120].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[120], tex(assets, "sim:cc_frost__em"))
  soft(I[120], "EmissiveStrength", 2.6)
  I[120].Parent = I[119]
  I[121] = meshPart(assets, "sim:plane"); I[121].Name = "Frost3"
  I[121]:SetAttribute("SimPath", "Frost3")
  soft(I[121], "CFrame", CFrame.new(0, 0.295, -10, -0.9336, 0, -0.3584, 0, 1, 0, 0.3584, 0, -0.9336))
  soft(I[121], "Size", Vector3.new(3.45, 0.05, 3.45))
  soft(I[121], "Color", Color3.new(1, 1, 1))
  soft(I[121], "Material", Enum.Material.SmoothPlastic)
  soft(I[121], "Transparency", 1)
  pcall(function() I[121].DoubleSided = true end)
  I[121].Anchored = true; I[121].CanCollide = false; I[121].CanQuery = false; I[121].CanTouch = false; I[121].CastShadow = false
  I[121].Parent = folder
  I[122] = Instance.new("SurfaceAppearance"); I[122].Name = "Look"
  I[122]:SetAttribute("SimPath", "Frost3.Look")
  soft(I[122], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[122], "Color", Color3.new(0.05, 0.3, 1))
  I[122].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[122], tex(assets, "sim:glow_falloff__em"))
  soft(I[122], "EmissiveStrength", 1.5)
  soft(I[122], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[122].Parent = I[121]
  I[123] = meshPart(assets, "sim:cc_spike_0"); I[123].Name = "Crown0"
  I[123]:SetAttribute("SimPath", "Crown0")
  soft(I[123], "CFrame", CFrame.new(0.054, -4.9399, -10.2909, -0.8085, -0.0703, 0.5842, -0.2874, 0.9135, -0.2878, -0.5135, -0.4006, -0.7588))
  soft(I[123], "Size", Vector3.new(3.811, 9.461, 4.136))
  soft(I[123], "Color", Color3.new(1, 1, 1))
  soft(I[123], "Material", Enum.Material.SmoothPlastic)
  soft(I[123], "Transparency", 1)
  pcall(function() I[123].DoubleSided = true end)
  I[123].Anchored = true; I[123].CanCollide = false; I[123].CanQuery = false; I[123].CanTouch = false; I[123].CastShadow = false
  I[123].Parent = folder
  I[124] = Instance.new("SurfaceAppearance"); I[124].Name = "Look"
  I[124]:SetAttribute("SimPath", "Crown0.Look")
  soft(I[124], "Color", Color3.new(0.86, 0.93, 1))
  I[124].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[124], tex(assets, "sim:cc_ice__em"))
  soft(I[124], "EmissiveStrength", 0.22)
  soft(I[124], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[124].Parent = I[123]
  I[125] = meshPart(assets, "sim:cc_spike_0"); I[125].Name = "Crown0Glow"
  I[125]:SetAttribute("SimPath", "Crown0Glow")
  soft(I[125], "CFrame", CFrame.new(0.054, -4.9399, -10.2909, -0.8085, -0.0703, 0.5842, -0.2874, 0.9135, -0.2878, -0.5135, -0.4006, -0.7588))
  soft(I[125], "Size", Vector3.new(4.0016, 9.9341, 4.3428))
  soft(I[125], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[125], "Material", Enum.Material.Neon)
  soft(I[125], "Transparency", 1)
  pcall(function() I[125].DoubleSided = true end)
  I[125].Anchored = true; I[125].CanCollide = false; I[125].CanQuery = false; I[125].CanTouch = false; I[125].CastShadow = false
  I[125].Parent = folder
  I[126] = meshPart(assets, "sim:cc_spike_1"); I[126].Name = "Crown1"
  I[126]:SetAttribute("SimPath", "Crown1")
  soft(I[126], "CFrame", CFrame.new(-0.996, -2.4662, -11.2006, 0.2201, -0.4488, -0.8661, 0.5545, 0.788, -0.2674, 0.8025, -0.4214, 0.4223))
  soft(I[126], "Size", Vector3.new(2.247, 5.259, 2.303))
  soft(I[126], "Color", Color3.new(1, 1, 1))
  soft(I[126], "Material", Enum.Material.SmoothPlastic)
  soft(I[126], "Transparency", 1)
  pcall(function() I[126].DoubleSided = true end)
  I[126].Anchored = true; I[126].CanCollide = false; I[126].CanQuery = false; I[126].CanTouch = false; I[126].CastShadow = false
  I[126].Parent = folder
  I[127] = Instance.new("SurfaceAppearance"); I[127].Name = "Look"
  I[127]:SetAttribute("SimPath", "Crown1.Look")
  soft(I[127], "Color", Color3.new(0.86, 0.93, 1))
  I[127].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[127], tex(assets, "sim:cc_ice__em"))
  soft(I[127], "EmissiveStrength", 0.22)
  soft(I[127], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[127].Parent = I[126]
  I[128] = meshPart(assets, "sim:cc_spike_2"); I[128].Name = "Crown2"
  I[128]:SetAttribute("SimPath", "Crown2")
  soft(I[128], "CFrame", CFrame.new(-0.7444, -4.081, -10.0731, 0.8893, -0.3952, 0.2302, 0.3542, 0.9135, 0.2, -0.2893, -0.0963, 0.9524))
  soft(I[128], "Size", Vector3.new(3.008, 7.75, 3.885))
  soft(I[128], "Color", Color3.new(1, 1, 1))
  soft(I[128], "Material", Enum.Material.SmoothPlastic)
  soft(I[128], "Transparency", 1)
  pcall(function() I[128].DoubleSided = true end)
  I[128].Anchored = true; I[128].CanCollide = false; I[128].CanQuery = false; I[128].CanTouch = false; I[128].CastShadow = false
  I[128].Parent = folder
  I[129] = Instance.new("SurfaceAppearance"); I[129].Name = "Look"
  I[129]:SetAttribute("SimPath", "Crown2.Look")
  soft(I[129], "Color", Color3.new(0.86, 0.93, 1))
  I[129].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[129], tex(assets, "sim:cc_ice__em"))
  soft(I[129], "EmissiveStrength", 0.22)
  soft(I[129], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[129].Parent = I[128]
  I[130] = meshPart(assets, "sim:cc_spike_2"); I[130].Name = "Crown2Glow"
  I[130]:SetAttribute("SimPath", "Crown2Glow")
  soft(I[130], "CFrame", CFrame.new(-0.7444, -4.081, -10.0731, 0.8893, -0.3952, 0.2302, 0.3542, 0.9135, 0.2, -0.2893, -0.0963, 0.9524))
  soft(I[130], "Size", Vector3.new(3.1584, 8.1375, 4.0793))
  soft(I[130], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[130], "Material", Enum.Material.Neon)
  soft(I[130], "Transparency", 1)
  pcall(function() I[130].DoubleSided = true end)
  I[130].Anchored = true; I[130].CanCollide = false; I[130].CanQuery = false; I[130].CanTouch = false; I[130].CastShadow = false
  I[130].Parent = folder
  I[131] = meshPart(assets, "sim:cc_spike_0"); I[131].Name = "Crown3"
  I[131]:SetAttribute("SimPath", "Crown3")
  soft(I[131], "CFrame", CFrame.new(-1.6179, -1.9161, -9.3024, -0.3619, -0.5544, -0.7494, -0.518, 0.788, -0.3328, 0.775, 0.2678, -0.5724))
  soft(I[131], "Size", Vector3.new(2.983, 4.293, 3.237))
  soft(I[131], "Color", Color3.new(1, 1, 1))
  soft(I[131], "Material", Enum.Material.SmoothPlastic)
  soft(I[131], "Transparency", 1)
  pcall(function() I[131].DoubleSided = true end)
  I[131].Anchored = true; I[131].CanCollide = false; I[131].CanQuery = false; I[131].CanTouch = false; I[131].CastShadow = false
  I[131].Parent = folder
  I[132] = Instance.new("SurfaceAppearance"); I[132].Name = "Look"
  I[132]:SetAttribute("SimPath", "Crown3.Look")
  soft(I[132], "Color", Color3.new(0.86, 0.93, 1))
  I[132].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[132], tex(assets, "sim:cc_ice__em"))
  soft(I[132], "EmissiveStrength", 0.22)
  soft(I[132], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[132].Parent = I[131]
  I[133] = meshPart(assets, "sim:cc_spike_1"); I[133].Name = "Crown4"
  I[133]:SetAttribute("SimPath", "Crown4")
  soft(I[133], "CFrame", CFrame.new(-0.3875, -2.4441, -8.9613, 0.5982, -0.103, -0.7947, -0.2592, 0.9135, -0.3135, 0.7583, 0.3935, 0.5197))
  soft(I[133], "Size", Vector3.new(2.871, 4.875, 2.943))
  soft(I[133], "Color", Color3.new(1, 1, 1))
  soft(I[133], "Material", Enum.Material.SmoothPlastic)
  soft(I[133], "Transparency", 1)
  pcall(function() I[133].DoubleSided = true end)
  I[133].Anchored = true; I[133].CanCollide = false; I[133].CanQuery = false; I[133].CanTouch = false; I[133].CastShadow = false
  I[133].Parent = folder
  I[134] = Instance.new("SurfaceAppearance"); I[134].Name = "Look"
  I[134]:SetAttribute("SimPath", "Crown4.Look")
  soft(I[134], "Color", Color3.new(0.86, 0.93, 1))
  I[134].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[134], tex(assets, "sim:cc_ice__em"))
  soft(I[134], "EmissiveStrength", 0.22)
  soft(I[134], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[134].Parent = I[133]
  I[135] = meshPart(assets, "sim:cc_spike_1"); I[135].Name = "Crown4Glow"
  I[135]:SetAttribute("SimPath", "Crown4Glow")
  soft(I[135], "CFrame", CFrame.new(-0.3875, -2.4441, -8.9613, 0.5982, -0.103, -0.7947, -0.2592, 0.9135, -0.3135, 0.7583, 0.3935, 0.5197))
  soft(I[135], "Size", Vector3.new(3.0146, 5.1188, 3.0902))
  soft(I[135], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[135], "Material", Enum.Material.Neon)
  soft(I[135], "Transparency", 1)
  pcall(function() I[135].DoubleSided = true end)
  I[135].Anchored = true; I[135].CanCollide = false; I[135].CanQuery = false; I[135].CanTouch = false; I[135].CastShadow = false
  I[135].Parent = folder
  I[136] = meshPart(assets, "sim:cc_spike_2"); I[136].Name = "Crown5"
  I[136]:SetAttribute("SimPath", "Crown5")
  soft(I[136], "CFrame", CFrame.new(0.9623, -1.3019, -7.9056, 0.9596, 0.2789, -0.0367, -0.2505, 0.788, -0.5624, -0.1279, 0.5489, 0.826))
  soft(I[136], "Size", Vector3.new(2.354, 2.86, 3.041))
  soft(I[136], "Color", Color3.new(1, 1, 1))
  soft(I[136], "Material", Enum.Material.SmoothPlastic)
  soft(I[136], "Transparency", 1)
  pcall(function() I[136].DoubleSided = true end)
  I[136].Anchored = true; I[136].CanCollide = false; I[136].CanQuery = false; I[136].CanTouch = false; I[136].CastShadow = false
  I[136].Parent = folder
  I[137] = Instance.new("SurfaceAppearance"); I[137].Name = "Look"
  I[137]:SetAttribute("SimPath", "Crown5.Look")
  soft(I[137], "Color", Color3.new(0.86, 0.93, 1))
  I[137].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[137], tex(assets, "sim:cc_ice__em"))
  soft(I[137], "EmissiveStrength", 0.22)
  soft(I[137], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[137].Parent = I[136]
  I[138] = meshPart(assets, "sim:cc_spike_0"); I[138].Name = "Crown6"
  I[138]:SetAttribute("SimPath", "Crown6")
  soft(I[138], "CFrame", CFrame.new(0.3079, -4.7762, -9.7698, 0.7825, 0.3801, 0.4932, -0.2342, 0.9135, -0.3325, -0.5769, 0.1447, 0.8039))
  soft(I[138], "Size", Vector3.new(3.811, 9.134, 4.136))
  soft(I[138], "Color", Color3.new(1, 1, 1))
  soft(I[138], "Material", Enum.Material.SmoothPlastic)
  soft(I[138], "Transparency", 1)
  pcall(function() I[138].DoubleSided = true end)
  I[138].Anchored = true; I[138].CanCollide = false; I[138].CanQuery = false; I[138].CanTouch = false; I[138].CastShadow = false
  I[138].Parent = folder
  I[139] = Instance.new("SurfaceAppearance"); I[139].Name = "Look"
  I[139]:SetAttribute("SimPath", "Crown6.Look")
  soft(I[139], "Color", Color3.new(0.86, 0.93, 1))
  I[139].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[139], tex(assets, "sim:cc_ice__em"))
  soft(I[139], "EmissiveStrength", 0.22)
  soft(I[139], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[139].Parent = I[138]
  I[140] = meshPart(assets, "sim:cc_spike_0"); I[140].Name = "Crown6Glow"
  I[140]:SetAttribute("SimPath", "Crown6Glow")
  soft(I[140], "CFrame", CFrame.new(0.3079, -4.7762, -9.7698, 0.7825, 0.3801, 0.4932, -0.2342, 0.9135, -0.3325, -0.5769, 0.1447, 0.8039))
  soft(I[140], "Size", Vector3.new(4.0016, 9.5907, 4.3428))
  soft(I[140], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[140], "Material", Enum.Material.Neon)
  soft(I[140], "Transparency", 1)
  pcall(function() I[140].DoubleSided = true end)
  I[140].Anchored = true; I[140].CanCollide = false; I[140].CanQuery = false; I[140].CanTouch = false; I[140].CastShadow = false
  I[140].Parent = folder
  I[141] = meshPart(assets, "sim:cc_spike_1"); I[141].Name = "Crown7"
  I[141]:SetAttribute("SimPath", "Crown7")
  soft(I[141], "CFrame", CFrame.new(1.8949, -2.1791, -10.0388, -0.6197, 0.6157, -0.4867, 0.4843, 0.788, 0.3801, 0.6176, -0.0001, -0.7865))
  soft(I[141], "Size", Vector3.new(2.247, 4.494, 2.303))
  soft(I[141], "Color", Color3.new(1, 1, 1))
  soft(I[141], "Material", Enum.Material.SmoothPlastic)
  soft(I[141], "Transparency", 1)
  pcall(function() I[141].DoubleSided = true end)
  I[141].Anchored = true; I[141].CanCollide = false; I[141].CanQuery = false; I[141].CanTouch = false; I[141].CastShadow = false
  I[141].Parent = folder
  I[142] = Instance.new("SurfaceAppearance"); I[142].Name = "Look"
  I[142]:SetAttribute("SimPath", "Crown7.Look")
  soft(I[142], "Color", Color3.new(0.86, 0.93, 1))
  I[142].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[142], tex(assets, "sim:cc_ice__em"))
  soft(I[142], "EmissiveStrength", 0.22)
  soft(I[142], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[142].Parent = I[141]
  I[143] = meshPart(assets, "sim:cc_spike_2"); I[143].Name = "Crown8"
  I[143]:SetAttribute("SimPath", "Crown8")
  soft(I[143], "CFrame", CFrame.new(0.1895, -4.3247, -10.5225, 0.6311, 0.2143, -0.7455, 0.1406, 0.9135, 0.3816, 0.7629, -0.3457, 0.5464))
  soft(I[143], "Size", Vector3.new(3.008, 8.278, 3.885))
  soft(I[143], "Color", Color3.new(1, 1, 1))
  soft(I[143], "Material", Enum.Material.SmoothPlastic)
  soft(I[143], "Transparency", 1)
  pcall(function() I[143].DoubleSided = true end)
  I[143].Anchored = true; I[143].CanCollide = false; I[143].CanQuery = false; I[143].CanTouch = false; I[143].CastShadow = false
  I[143].Parent = folder
  I[144] = Instance.new("SurfaceAppearance"); I[144].Name = "Look"
  I[144]:SetAttribute("SimPath", "Crown8.Look")
  soft(I[144], "Color", Color3.new(0.86, 0.93, 1))
  I[144].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[144], tex(assets, "sim:cc_ice__em"))
  soft(I[144], "EmissiveStrength", 0.22)
  soft(I[144], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[144].Parent = I[143]
  I[145] = meshPart(assets, "sim:cc_spike_2"); I[145].Name = "Crown8Glow"
  I[145]:SetAttribute("SimPath", "Crown8Glow")
  soft(I[145], "CFrame", CFrame.new(0.1895, -4.3247, -10.5225, 0.6311, 0.2143, -0.7455, 0.1406, 0.9135, 0.3816, 0.7629, -0.3457, 0.5464))
  soft(I[145], "Size", Vector3.new(3.1584, 8.6919, 4.0793))
  soft(I[145], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[145], "Material", Enum.Material.Neon)
  soft(I[145], "Transparency", 1)
  pcall(function() I[145].DoubleSided = true end)
  I[145].Anchored = true; I[145].CanCollide = false; I[145].CanQuery = false; I[145].CanTouch = false; I[145].CastShadow = false
  I[145].Parent = folder
  I[146] = meshPart(assets, "sim:cc_spike_0"); I[146].Name = "Spear0"
  I[146]:SetAttribute("SimPath", "Spear0")
  soft(I[146], "CFrame", CFrame.new(-0.8758, -7.1484, -12.2232, 0.89, -0.0535, 0.4527, -0.0196, 0.9877, 0.1552, -0.4555, -0.147, 0.878))
  soft(I[146], "Size", Vector3.new(4.64, 12.664, 5.035))
  soft(I[146], "Color", Color3.new(1, 1, 1))
  soft(I[146], "Material", Enum.Material.SmoothPlastic)
  soft(I[146], "Transparency", 1)
  pcall(function() I[146].DoubleSided = true end)
  I[146].Anchored = true; I[146].CanCollide = false; I[146].CanQuery = false; I[146].CanTouch = false; I[146].CastShadow = false
  I[146].Parent = folder
  I[147] = Instance.new("SurfaceAppearance"); I[147].Name = "Look"
  I[147]:SetAttribute("SimPath", "Spear0.Look")
  soft(I[147], "Color", Color3.new(0.86, 0.93, 1))
  I[147].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[147], tex(assets, "sim:cc_ice__em"))
  soft(I[147], "EmissiveStrength", 0.22)
  soft(I[147], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[147].Parent = I[146]
  I[148] = meshPart(assets, "sim:cc_spike_0"); I[148].Name = "Spear0Glow"
  I[148]:SetAttribute("SimPath", "Spear0Glow")
  soft(I[148], "CFrame", CFrame.new(-0.8758, -7.1484, -12.2232, 0.89, -0.0535, 0.4527, -0.0196, 0.9877, 0.1552, -0.4555, -0.147, 0.878))
  soft(I[148], "Size", Vector3.new(4.872, 13.2972, 5.2868))
  soft(I[148], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[148], "Material", Enum.Material.Neon)
  soft(I[148], "Transparency", 1)
  pcall(function() I[148].DoubleSided = true end)
  I[148].Anchored = true; I[148].CanCollide = false; I[148].CanQuery = false; I[148].CanTouch = false; I[148].CastShadow = false
  I[148].Parent = folder
  I[149] = meshPart(assets, "sim:cc_spike_2"); I[149].Name = "Spear1"
  I[149]:SetAttribute("SimPath", "Spear1")
  soft(I[149], "CFrame", CFrame.new(1.3058, -5.3331, -11.6907, -0.9835, 0.18, -0.0184, 0.1793, 0.9563, -0.2309, -0.024, -0.2304, -0.9728))
  soft(I[149], "Size", Vector3.new(3.27, 9.662, 4.223))
  soft(I[149], "Color", Color3.new(1, 1, 1))
  soft(I[149], "Material", Enum.Material.SmoothPlastic)
  soft(I[149], "Transparency", 1)
  pcall(function() I[149].DoubleSided = true end)
  I[149].Anchored = true; I[149].CanCollide = false; I[149].CanQuery = false; I[149].CanTouch = false; I[149].CastShadow = false
  I[149].Parent = folder
  I[150] = Instance.new("SurfaceAppearance"); I[150].Name = "Look"
  I[150]:SetAttribute("SimPath", "Spear1.Look")
  soft(I[150], "Color", Color3.new(0.86, 0.93, 1))
  I[150].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[150], tex(assets, "sim:cc_ice__em"))
  soft(I[150], "EmissiveStrength", 0.22)
  soft(I[150], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[150].Parent = I[149]
  I[151] = meshPart(assets, "sim:cc_spike_2"); I[151].Name = "Spear1Glow"
  I[151]:SetAttribute("SimPath", "Spear1Glow")
  soft(I[151], "CFrame", CFrame.new(1.3058, -5.3331, -11.6907, -0.9835, 0.18, -0.0184, 0.1793, 0.9563, -0.2309, -0.024, -0.2304, -0.9728))
  soft(I[151], "Size", Vector3.new(3.4335, 10.1451, 4.4342))
  soft(I[151], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[151], "Material", Enum.Material.Neon)
  soft(I[151], "Transparency", 1)
  pcall(function() I[151].DoubleSided = true end)
  I[151].Anchored = true; I[151].CanCollide = false; I[151].CanQuery = false; I[151].CanTouch = false; I[151].CastShadow = false
  I[151].Parent = folder
  I[152] = Instance.new("Part"); I[152].Name = "Shine"
  I[152]:SetAttribute("SimPath", "Shine")
  soft(I[152], "CFrame", CFrame.new(0, 4, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[152], "Size", Vector3.new(9, 8, 9))
  soft(I[152], "Transparency", 1)
  soft(I[152], "Shape", Enum.PartType.Ball)
  I[152].Anchored = true; I[152].CanCollide = false; I[152].CanQuery = false; I[152].CanTouch = false; I[152].CastShadow = false
  I[152].Parent = folder
  I[153] = Instance.new("ParticleEmitter"); I[153].Name = "Star"
  I[153]:SetAttribute("SimPath", "Shine.Star")
  soft(I[153], "Brightness", 4)
  soft(I[153], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[153], "Enabled", true)
  soft(I[153], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[153], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[153], "FlipbookStartRandom", true)
  soft(I[153], "Lifetime", NumberRange.new(0.375, 0.675))
  soft(I[153], "LightEmission", 0.9)
  soft(I[153], "LightInfluence", 0)
  soft(I[153], "Rate", 0)
  soft(I[153], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[153], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[153], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1, 0.4), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[153], "Speed", NumberRange.new(0.0738, 0.0738))
  I[153].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[153], "ZOffset", 3)
  I[153].Rate = 0
  I[153].Parent = I[152]
  I[154] = meshPart(assets, "sim:cc_crown_0"); I[154].Name = "Rim0"
  I[154]:SetAttribute("SimPath", "Rim0")
  soft(I[154], "CFrame", CFrame.new(0.1729, -3.5238, -9.5922, 0.5682, 0, 0.8229, 0, 1, 0, -0.8229, 0, 0.5682))
  soft(I[154], "Size", Vector3.new(9.037, 3.276, 9.985))
  soft(I[154], "Color", Color3.new(1, 1, 1))
  soft(I[154], "Material", Enum.Material.SmoothPlastic)
  soft(I[154], "Transparency", 1)
  pcall(function() I[154].DoubleSided = true end)
  I[154].Anchored = true; I[154].CanCollide = false; I[154].CanQuery = false; I[154].CanTouch = false; I[154].CastShadow = false
  I[154].Parent = folder
  I[155] = Instance.new("SurfaceAppearance"); I[155].Name = "Look"
  I[155]:SetAttribute("SimPath", "Rim0.Look")
  soft(I[155], "Color", Color3.new(0.86, 0.93, 1))
  I[155].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[155], tex(assets, "sim:cc_ice__em"))
  soft(I[155], "EmissiveStrength", 0.22)
  soft(I[155], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[155].Parent = I[154]
  I[156] = meshPart(assets, "sim:cc_crown_1"); I[156].Name = "Rim1"
  I[156]:SetAttribute("SimPath", "Rim1")
  soft(I[156], "CFrame", CFrame.new(0.1092, -3.3898, -9.6268, 0.9908, 0, 0.135, 0, 1, 0, -0.135, 0, 0.9908))
  soft(I[156], "Size", Vector3.new(14.709, 2.233, 16.349))
  soft(I[156], "Color", Color3.new(1, 1, 1))
  soft(I[156], "Material", Enum.Material.SmoothPlastic)
  soft(I[156], "Transparency", 1)
  pcall(function() I[156].DoubleSided = true end)
  I[156].Anchored = true; I[156].CanCollide = false; I[156].CanQuery = false; I[156].CanTouch = false; I[156].CastShadow = false
  I[156].Parent = folder
  I[157] = Instance.new("SurfaceAppearance"); I[157].Name = "Look"
  I[157]:SetAttribute("SimPath", "Rim1.Look")
  soft(I[157], "Color", Color3.new(0.86, 0.93, 1))
  I[157].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[157], tex(assets, "sim:cc_ice__em"))
  soft(I[157], "EmissiveStrength", 0.22)
  soft(I[157], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[157].Parent = I[156]
  I[158] = Instance.new("Part"); I[158].Name = "After"
  I[158]:SetAttribute("SimPath", "After")
  soft(I[158], "CFrame", CFrame.new(0, 0.45, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[158], "Size", Vector3.new(2.88, 0.1, 2.88))
  soft(I[158], "Transparency", 1)
  I[158].Anchored = true; I[158].CanCollide = false; I[158].CanQuery = false; I[158].CanTouch = false; I[158].CastShadow = false
  I[158].Parent = folder
  I[159] = Instance.new("Attachment"); I[159].Name = "A"
  I[159]:SetAttribute("SimPath", "After.A")
  soft(I[159], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[159].Parent = I[158]
  I[160] = Instance.new("ParticleEmitter"); I[160].Name = "Ring0"
  I[160]:SetAttribute("SimPath", "After.A.Ring0")
  soft(I[160], "Brightness", 5)
  soft(I[160], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[160], "Enabled", true)
  soft(I[160], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[160], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[160], "FlipbookBlendFrames", false)
  soft(I[160], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[160], "LightEmission", 0.2)
  soft(I[160], "LightInfluence", 0)
  soft(I[160], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[160], "Rate", 0)
  soft(I[160], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.4, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[160], "Speed", NumberRange.new(0.0074, 0.0074))
  I[160].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[160], "ZOffset", 0.3)
  I[160].Rate = 0
  I[160].Parent = I[159]
  I[161] = Instance.new("ParticleEmitter"); I[161].Name = "Race"
  I[161]:SetAttribute("SimPath", "After.Race")
  soft(I[161], "Brightness", 4)
  soft(I[161], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[161], "Drag", 3.689)
  soft(I[161], "Enabled", true)
  soft(I[161], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[161], "LightEmission", 0.6)
  soft(I[161], "LightInfluence", 0)
  soft(I[161], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[161], "Rate", 0)
  soft(I[161], "Rotation", NumberRange.new(90, 90))
  soft(I[161], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[161], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[161], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.536, 0.576), NumberSequenceKeypoint.new(0.5, 1.152, 0.384), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[161], "Speed", NumberRange.new(21.2483, 46.7462))
  soft(I[161], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[161].Texture = tex(assets, "sim:spark_needle")
  I[161].Rate = 0
  I[161].Parent = I[158]
  I[162] = Instance.new("Part"); I[162].Name = "AfterSnow"
  I[162]:SetAttribute("SimPath", "AfterSnow")
  soft(I[162], "CFrame", CFrame.new(0, 2.208, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[162], "Size", Vector3.new(4.8, 0.5, 4.8))
  soft(I[162], "Transparency", 1)
  I[162].Anchored = true; I[162].CanCollide = false; I[162].CanQuery = false; I[162].CanTouch = false; I[162].CastShadow = false
  I[162].Parent = folder
  I[163] = Instance.new("ParticleEmitter"); I[163].Name = "Puffs"
  I[163]:SetAttribute("SimPath", "AfterSnow.Puffs")
  soft(I[163], "Acceleration", Vector3.new(0, 1.568, 0))
  soft(I[163], "Brightness", 4.5)
  soft(I[163], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[163], "Drag", 2.213)
  soft(I[163], "Enabled", true)
  soft(I[163], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[163], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[163], "FlipbookBlendFrames", false)
  soft(I[163], "Lifetime", NumberRange.new(0.825, 1.5))
  soft(I[163], "LightInfluence", 0)
  soft(I[163], "Rate", 0)
  soft(I[163], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[163], "Rotation", NumberRange.new(0, 360))
  soft(I[163], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[163], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[163], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.48, 0.192), NumberSequenceKeypoint.new(0.3, 1.632, 0.48), NumberSequenceKeypoint.new(0.6, 1.344, 0.384), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[163], "Speed", NumberRange.new(12.749, 22.6648))
  I[163].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[163], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[163].Rate = 0
  I[163].Parent = I[162]
  I[164] = Instance.new("Part"); I[164].Name = "Twist0"
  I[164]:SetAttribute("SimPath", "Twist0")
  soft(I[164], "CFrame", CFrame.new(3.007, 0.4, -8.906, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[164], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[164], "Transparency", 1)
  I[164].Anchored = true; I[164].CanCollide = false; I[164].CanQuery = false; I[164].CanTouch = false; I[164].CastShadow = false
  I[164].Parent = folder
  I[165] = Instance.new("Attachment"); I[165].Name = "T0"
  I[165]:SetAttribute("SimPath", "Twist0.T0")
  soft(I[165], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[165].Parent = I[164]
  I[166] = Instance.new("Attachment"); I[166].Name = "T1"
  I[166]:SetAttribute("SimPath", "Twist0.T1")
  soft(I[166], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[166].Parent = I[164]
  I[167] = Instance.new("Trail"); I[167].Name = "Trail"
  I[167]:SetAttribute("SimPath", "Twist0.Trail")
  soft(I[167], "Brightness", 4)
  soft(I[167], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[167], "Enabled", true)
  soft(I[167], "FaceCamera", true)
  soft(I[167], "Lifetime", 0.465)
  soft(I[167], "LightEmission", 0.3)
  soft(I[167], "LightInfluence", 0)
  soft(I[167], "MinLength", 0.05)
  I[167].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[167], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[167], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[167].Parent = I[164]
  I[168] = Instance.new("Part"); I[168].Name = "Twist1"
  I[168]:SetAttribute("SimPath", "Twist1")
  soft(I[168], "CFrame", CFrame.new(-1.094, 0.4, -6.993, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[168], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[168], "Transparency", 1)
  I[168].Anchored = true; I[168].CanCollide = false; I[168].CanQuery = false; I[168].CanTouch = false; I[168].CastShadow = false
  I[168].Parent = folder
  I[169] = Instance.new("Attachment"); I[169].Name = "T0"
  I[169]:SetAttribute("SimPath", "Twist1.T0")
  soft(I[169], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[169].Parent = I[168]
  I[170] = Instance.new("Attachment"); I[170].Name = "T1"
  I[170]:SetAttribute("SimPath", "Twist1.T1")
  soft(I[170], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[170].Parent = I[168]
  I[171] = Instance.new("Trail"); I[171].Name = "Trail"
  I[171]:SetAttribute("SimPath", "Twist1.Trail")
  soft(I[171], "Brightness", 4)
  soft(I[171], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[171], "Enabled", true)
  soft(I[171], "FaceCamera", true)
  soft(I[171], "Lifetime", 0.465)
  soft(I[171], "LightEmission", 0.3)
  soft(I[171], "LightInfluence", 0)
  soft(I[171], "MinLength", 0.05)
  I[171].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[171], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[171], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[171].Parent = I[168]
  I[172] = Instance.new("Part"); I[172].Name = "Twist2"
  I[172]:SetAttribute("SimPath", "Twist2")
  soft(I[172], "CFrame", CFrame.new(-3.007, 0.4, -11.094, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[172], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[172], "Transparency", 1)
  I[172].Anchored = true; I[172].CanCollide = false; I[172].CanQuery = false; I[172].CanTouch = false; I[172].CastShadow = false
  I[172].Parent = folder
  I[173] = Instance.new("Attachment"); I[173].Name = "T0"
  I[173]:SetAttribute("SimPath", "Twist2.T0")
  soft(I[173], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[173].Parent = I[172]
  I[174] = Instance.new("Attachment"); I[174].Name = "T1"
  I[174]:SetAttribute("SimPath", "Twist2.T1")
  soft(I[174], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[174].Parent = I[172]
  I[175] = Instance.new("Trail"); I[175].Name = "Trail"
  I[175]:SetAttribute("SimPath", "Twist2.Trail")
  soft(I[175], "Brightness", 4)
  soft(I[175], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[175], "Enabled", true)
  soft(I[175], "FaceCamera", true)
  soft(I[175], "Lifetime", 0.465)
  soft(I[175], "LightEmission", 0.3)
  soft(I[175], "LightInfluence", 0)
  soft(I[175], "MinLength", 0.05)
  I[175].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[175], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[175], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[175].Parent = I[172]
  I[176] = Instance.new("Part"); I[176].Name = "Twist3"
  I[176]:SetAttribute("SimPath", "Twist3")
  soft(I[176], "CFrame", CFrame.new(1.094, 0.4, -13.007, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[176], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[176], "Transparency", 1)
  I[176].Anchored = true; I[176].CanCollide = false; I[176].CanQuery = false; I[176].CanTouch = false; I[176].CastShadow = false
  I[176].Parent = folder
  I[177] = Instance.new("Attachment"); I[177].Name = "T0"
  I[177]:SetAttribute("SimPath", "Twist3.T0")
  soft(I[177], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[177].Parent = I[176]
  I[178] = Instance.new("Attachment"); I[178].Name = "T1"
  I[178]:SetAttribute("SimPath", "Twist3.T1")
  soft(I[178], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[178].Parent = I[176]
  I[179] = Instance.new("Trail"); I[179].Name = "Trail"
  I[179]:SetAttribute("SimPath", "Twist3.Trail")
  soft(I[179], "Brightness", 4)
  soft(I[179], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[179], "Enabled", true)
  soft(I[179], "FaceCamera", true)
  soft(I[179], "Lifetime", 0.465)
  soft(I[179], "LightEmission", 0.3)
  soft(I[179], "LightInfluence", 0)
  soft(I[179], "MinLength", 0.05)
  I[179].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[179], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[179], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[179].Parent = I[176]
  I[180] = meshPart(assets, "sim:cc_chunk_1"); I[180].Name = "Bit0"
  I[180]:SetAttribute("SimPath", "Bit0")
  soft(I[180], "CFrame", CFrame.new(-0.4762, 1.7376, -10.414, -0.8149, 0, 0.5797, 0.2353, 0.9139, 0.3307, -0.5298, 0.4059, -0.7447))
  soft(I[180], "Size", Vector3.new(0.4973, 0.773, 0.3825))
  soft(I[180], "Color", Color3.new(1, 1, 1))
  soft(I[180], "Material", Enum.Material.SmoothPlastic)
  soft(I[180], "Transparency", 1)
  pcall(function() I[180].DoubleSided = true end)
  I[180].Anchored = true; I[180].CanCollide = false; I[180].CanQuery = false; I[180].CanTouch = false; I[180].CastShadow = false
  I[180].Parent = folder
  I[181] = Instance.new("SurfaceAppearance"); I[181].Name = "Look"
  I[181]:SetAttribute("SimPath", "Bit0.Look")
  soft(I[181], "Color", Color3.new(1.0795, 1.0501, 1.0413))
  I[181].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[181], tex(assets, "sim:cc_ice__em"))
  soft(I[181], "EmissiveStrength", 1.1)
  soft(I[181], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[181].Parent = I[180]
  I[182] = meshPart(assets, "sim:cc_chunk_2"); I[182].Name = "Bit1"
  I[182]:SetAttribute("SimPath", "Bit1")
  soft(I[182], "CFrame", CFrame.new(0.3605, 1.6161, -10.2282, -0.1135, 0, -0.9935, 0.7112, -0.6983, -0.0813, -0.6938, -0.7158, 0.0793))
  soft(I[182], "Size", Vector3.new(0.8741, 1.1777, 0.8082))
  soft(I[182], "Color", Color3.new(1, 1, 1))
  soft(I[182], "Material", Enum.Material.SmoothPlastic)
  soft(I[182], "Transparency", 1)
  pcall(function() I[182].DoubleSided = true end)
  I[182].Anchored = true; I[182].CanCollide = false; I[182].CanQuery = false; I[182].CanTouch = false; I[182].CastShadow = false
  I[182].Parent = folder
  I[183] = Instance.new("SurfaceAppearance"); I[183].Name = "Look"
  I[183]:SetAttribute("SimPath", "Bit1.Look")
  soft(I[183], "Color", Color3.new(1.0637, 1.07, 0.8717))
  I[183].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[183], tex(assets, "sim:cc_ice__em"))
  soft(I[183], "EmissiveStrength", 1.1)
  soft(I[183], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[183].Parent = I[182]
  I[184] = meshPart(assets, "sim:cc_chunk_0"); I[184].Name = "Bit2"
  I[184]:SetAttribute("SimPath", "Bit2")
  soft(I[184], "CFrame", CFrame.new(-0.2397, 2.0453, -9.9132, 0.5778, 0, -0.8162, 0.55, 0.7389, 0.3894, 0.603, -0.6739, 0.4269))
  soft(I[184], "Size", Vector3.new(0.6159, 0.9909, 0.5582))
  soft(I[184], "Color", Color3.new(1, 1, 1))
  soft(I[184], "Material", Enum.Material.SmoothPlastic)
  soft(I[184], "Transparency", 1)
  pcall(function() I[184].DoubleSided = true end)
  I[184].Anchored = true; I[184].CanCollide = false; I[184].CanQuery = false; I[184].CanTouch = false; I[184].CastShadow = false
  I[184].Parent = folder
  I[185] = Instance.new("SurfaceAppearance"); I[185].Name = "Look"
  I[185]:SetAttribute("SimPath", "Bit2.Look")
  soft(I[185], "Color", Color3.new(0.9771, 0.9535, 0.9997))
  I[185].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[185], tex(assets, "sim:cc_ice__em"))
  soft(I[185], "EmissiveStrength", 1.1)
  soft(I[185], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[185].Parent = I[184]
  I[186] = meshPart(assets, "sim:cc_chunk_1"); I[186].Name = "Bit3"
  I[186]:SetAttribute("SimPath", "Bit3")
  soft(I[186], "CFrame", CFrame.new(-0.0345, 1.7057, -9.4033, -0.8536, 0, 0.5209, 0.4908, 0.3353, 0.8042, -0.1747, 0.9421, -0.2863))
  soft(I[186], "Size", Vector3.new(0.6332, 0.9841, 0.487))
  soft(I[186], "Color", Color3.new(1, 1, 1))
  soft(I[186], "Material", Enum.Material.SmoothPlastic)
  soft(I[186], "Transparency", 1)
  pcall(function() I[186].DoubleSided = true end)
  I[186].Anchored = true; I[186].CanCollide = false; I[186].CanQuery = false; I[186].CanTouch = false; I[186].CastShadow = false
  I[186].Parent = folder
  I[187] = Instance.new("SurfaceAppearance"); I[187].Name = "Look"
  I[187]:SetAttribute("SimPath", "Bit3.Look")
  soft(I[187], "Color", Color3.new(0.9007, 1.0082, 0.9191))
  I[187].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[187], tex(assets, "sim:cc_ice__em"))
  soft(I[187], "EmissiveStrength", 1.1)
  soft(I[187], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[187].Parent = I[186]
  I[188] = meshPart(assets, "sim:cc_chunk_2"); I[188].Name = "Bit4"
  I[188]:SetAttribute("SimPath", "Bit4")
  soft(I[188], "CFrame", CFrame.new(0.1385, 1.6425, -10.2027, -0.967, 0, 0.2547, 0.2287, 0.4397, 0.8685, -0.112, 0.8981, -0.4252))
  soft(I[188], "Size", Vector3.new(0.8523, 1.1483, 0.788))
  soft(I[188], "Color", Color3.new(1, 1, 1))
  soft(I[188], "Material", Enum.Material.SmoothPlastic)
  soft(I[188], "Transparency", 1)
  pcall(function() I[188].DoubleSided = true end)
  I[188].Anchored = true; I[188].CanCollide = false; I[188].CanQuery = false; I[188].CanTouch = false; I[188].CastShadow = false
  I[188].Parent = folder
  I[189] = Instance.new("SurfaceAppearance"); I[189].Name = "Look"
  I[189]:SetAttribute("SimPath", "Bit4.Look")
  soft(I[189], "Color", Color3.new(0.8607, 1.0243, 1.074))
  I[189].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[189], tex(assets, "sim:cc_ice__em"))
  soft(I[189], "EmissiveStrength", 1.1)
  soft(I[189], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[189].Parent = I[188]
  I[190] = meshPart(assets, "sim:cc_chunk_0"); I[190].Name = "Bit5"
  I[190]:SetAttribute("SimPath", "Bit5")
  soft(I[190], "CFrame", CFrame.new(0.1446, 1.9908, -10.2479, -0.939, 0, 0.3438, 0.3208, 0.3598, 0.8761, -0.1237, 0.933, -0.3379))
  soft(I[190], "Size", Vector3.new(0.7893, 1.27, 0.7155))
  soft(I[190], "Color", Color3.new(1, 1, 1))
  soft(I[190], "Material", Enum.Material.SmoothPlastic)
  soft(I[190], "Transparency", 1)
  pcall(function() I[190].DoubleSided = true end)
  I[190].Anchored = true; I[190].CanCollide = false; I[190].CanQuery = false; I[190].CanTouch = false; I[190].CastShadow = false
  I[190].Parent = folder
  I[191] = Instance.new("SurfaceAppearance"); I[191].Name = "Look"
  I[191]:SetAttribute("SimPath", "Bit5.Look")
  soft(I[191], "Color", Color3.new(0.8841, 0.9454, 1.0905))
  I[191].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[191], tex(assets, "sim:cc_ice__em"))
  soft(I[191], "EmissiveStrength", 1.1)
  soft(I[191], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[191].Parent = I[190]
  I[192] = meshPart(assets, "sim:cc_chunk_1"); I[192].Name = "Bit6"
  I[192]:SetAttribute("SimPath", "Bit6")
  soft(I[192], "CFrame", CFrame.new(-0.0913, 1.6248, -10.5288, 0.4891, 0, 0.8723, 0.2969, 0.9403, -0.1664, -0.8202, 0.3403, 0.4599))
  soft(I[192], "Size", Vector3.new(0.8366, 1.3002, 0.6435))
  soft(I[192], "Color", Color3.new(1, 1, 1))
  soft(I[192], "Material", Enum.Material.SmoothPlastic)
  soft(I[192], "Transparency", 1)
  pcall(function() I[192].DoubleSided = true end)
  I[192].Anchored = true; I[192].CanCollide = false; I[192].CanQuery = false; I[192].CanTouch = false; I[192].CastShadow = false
  I[192].Parent = folder
  I[193] = Instance.new("SurfaceAppearance"); I[193].Name = "Look"
  I[193]:SetAttribute("SimPath", "Bit6.Look")
  soft(I[193], "Color", Color3.new(1.0192, 0.8874, 0.8602))
  I[193].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[193], tex(assets, "sim:cc_ice__em"))
  soft(I[193], "EmissiveStrength", 1.1)
  soft(I[193], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[193].Parent = I[192]
  I[194] = meshPart(assets, "sim:cc_chunk_2"); I[194].Name = "Bit7"
  I[194]:SetAttribute("SimPath", "Bit7")
  soft(I[194], "CFrame", CFrame.new(-0.3098, 1.7464, -10.5558, 0.0089, 0, 1, 0.475, -0.88, -0.0042, 0.8799, 0.475, -0.0078))
  soft(I[194], "Size", Vector3.new(0.7013, 0.9449, 0.6484))
  soft(I[194], "Color", Color3.new(1, 1, 1))
  soft(I[194], "Material", Enum.Material.SmoothPlastic)
  soft(I[194], "Transparency", 1)
  pcall(function() I[194].DoubleSided = true end)
  I[194].Anchored = true; I[194].CanCollide = false; I[194].CanQuery = false; I[194].CanTouch = false; I[194].CastShadow = false
  I[194].Parent = folder
  I[195] = Instance.new("SurfaceAppearance"); I[195].Name = "Look"
  I[195]:SetAttribute("SimPath", "Bit7.Look")
  soft(I[195], "Color", Color3.new(1.0723, 1.0578, 0.9746))
  I[195].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[195], tex(assets, "sim:cc_ice__em"))
  soft(I[195], "EmissiveStrength", 1.1)
  soft(I[195], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[195].Parent = I[194]
  I[196] = meshPart(assets, "sim:cc_chunk_0"); I[196].Name = "Bit8"
  I[196]:SetAttribute("SimPath", "Bit8")
  soft(I[196], "CFrame", CFrame.new(0.0784, 2.0943, -10.1164, -0.5674, 0, -0.8234, 0.48, 0.8125, -0.3308, 0.6691, -0.5829, -0.461))
  soft(I[196], "Size", Vector3.new(0.7826, 1.2592, 0.7094))
  soft(I[196], "Color", Color3.new(1, 1, 1))
  soft(I[196], "Material", Enum.Material.SmoothPlastic)
  soft(I[196], "Transparency", 1)
  pcall(function() I[196].DoubleSided = true end)
  I[196].Anchored = true; I[196].CanCollide = false; I[196].CanQuery = false; I[196].CanTouch = false; I[196].CastShadow = false
  I[196].Parent = folder
  I[197] = Instance.new("SurfaceAppearance"); I[197].Name = "Look"
  I[197]:SetAttribute("SimPath", "Bit8.Look")
  soft(I[197], "Color", Color3.new(1.0477, 1.0362, 0.9736))
  I[197].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[197], tex(assets, "sim:cc_ice__em"))
  soft(I[197], "EmissiveStrength", 1.1)
  soft(I[197], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[197].Parent = I[196]
  I[198] = Instance.new("Part"); I[198].Name = "Snow"
  I[198]:SetAttribute("SimPath", "Snow")
  soft(I[198], "CFrame", CFrame.new(0, 9.5, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[198], "Size", Vector3.new(15, 0.5, 13))
  soft(I[198], "Transparency", 1)
  I[198].Anchored = true; I[198].CanCollide = false; I[198].CanQuery = false; I[198].CanTouch = false; I[198].CastShadow = false
  I[198].Parent = folder
  I[199] = Instance.new("ParticleEmitter"); I[199].Name = "Snow"
  I[199]:SetAttribute("SimPath", "Snow.Snow")
  soft(I[199], "Acceleration", Vector3.new(0.784, -0.523, 0))
  soft(I[199], "Brightness", 6)
  soft(I[199], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[199], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[199], "Enabled", true)
  soft(I[199], "Lifetime", NumberRange.new(1.5, 2.55))
  soft(I[199], "LightEmission", 0.6)
  soft(I[199], "LightInfluence", 0)
  soft(I[199], "Rate", 0)
  soft(I[199], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.15, 0.18, 0.07), NumberSequenceKeypoint.new(0.8, 0.14, 0.05), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[199], "Speed", NumberRange.new(2.2134, 5.1645))
  soft(I[199], "SpreadAngle", Vector2.new(25, 25))
  I[199].Texture = tex(assets, "sim:glow_soft")
  I[199].Rate = 0
  I[199].Parent = I[198]
  I[200] = Instance.new("ParticleEmitter"); I[200].Name = "Flakes"
  I[200]:SetAttribute("SimPath", "Snow.Flakes")
  soft(I[200], "Brightness", 6)
  soft(I[200], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[200], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[200], "Enabled", true)
  soft(I[200], "Lifetime", NumberRange.new(1.5, 2.4))
  soft(I[200], "LightEmission", 0.6)
  soft(I[200], "LightInfluence", 0)
  soft(I[200], "Rate", 0)
  soft(I[200], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[200], "Rotation", NumberRange.new(0, 360))
  soft(I[200], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.375, 0.15), NumberSequenceKeypoint.new(0.8, 0.3, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[200], "Speed", NumberRange.new(2.2134, 4.4267))
  soft(I[200], "SpreadAngle", Vector2.new(30, 30))
  I[200].Texture = tex(assets, "sim:cc_flake")
  I[200].Rate = 0
  I[200].Parent = I[198]
  I[201] = Instance.new("Part"); I[201].Name = "Cold"
  I[201]:SetAttribute("SimPath", "Cold")
  soft(I[201], "CFrame", CFrame.new(0, 0.7, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[201], "Size", Vector3.new(10, 0.4, 10))
  soft(I[201], "Transparency", 1)
  I[201].Anchored = true; I[201].CanCollide = false; I[201].CanQuery = false; I[201].CanTouch = false; I[201].CastShadow = false
  I[201].Parent = folder
  I[202] = Instance.new("ParticleEmitter"); I[202].Name = "Fog"
  I[202]:SetAttribute("SimPath", "Cold.Fog")
  soft(I[202], "Brightness", 4)
  soft(I[202], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[202], "Enabled", true)
  soft(I[202], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[202], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[202], "FlipbookBlendFrames", false)
  soft(I[202], "Lifetime", NumberRange.new(1.35, 2.25))
  soft(I[202], "LightInfluence", 0)
  soft(I[202], "Rate", 0)
  soft(I[202], "RotSpeed", NumberRange.new(-13.3333, 13.3333))
  soft(I[202], "Rotation", NumberRange.new(0, 360))
  soft(I[202], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[202], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 2.5, 0.5)}))
  soft(I[202], "Speed", NumberRange.new(0.3689, 1.4756))
  I[202].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[202], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.25, 0.72, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[202].Rate = 0
  I[202].Parent = I[201]
  I[203] = Instance.new("Part"); I[203].Name = "Break"
  I[203]:SetAttribute("SimPath", "Break")
  soft(I[203], "CFrame", CFrame.new(0, 2.75, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[203], "Size", Vector3.new(7.2, 5.5, 7.2))
  soft(I[203], "Transparency", 1)
  I[203].Anchored = true; I[203].CanCollide = false; I[203].CanQuery = false; I[203].CanTouch = false; I[203].CastShadow = false
  I[203].Parent = folder
  I[204] = Instance.new("ParticleEmitter"); I[204].Name = "Slivers"
  I[204]:SetAttribute("SimPath", "Break.Slivers")
  soft(I[204], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[204], "Brightness", 6)
  soft(I[204], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[204], "Drag", 1.328)
  soft(I[204], "Enabled", true)
  soft(I[204], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[204], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[204], "FlipbookStartRandom", true)
  soft(I[204], "Lifetime", NumberRange.new(0.75, 1.5))
  soft(I[204], "LightInfluence", 0)
  soft(I[204], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[204], "Rate", 0)
  soft(I[204], "Rotation", NumberRange.new(90, 90))
  soft(I[204], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[204], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.125, 0.45), NumberSequenceKeypoint.new(0.7, 0.825, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[204], "Speed", NumberRange.new(11.8046, 33.9382))
  soft(I[204], "SpreadAngle", Vector2.new(60, 60))
  I[204].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[204], "ZOffset", 1)
  I[204].Rate = 0
  I[204].Parent = I[203]
  I[205] = Instance.new("ParticleEmitter"); I[205].Name = "Powder"
  I[205]:SetAttribute("SimPath", "Break.Powder")
  soft(I[205], "Brightness", 4.5)
  soft(I[205], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[205], "Drag", 1.476)
  soft(I[205], "Enabled", true)
  soft(I[205], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[205], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[205], "FlipbookBlendFrames", false)
  soft(I[205], "Lifetime", NumberRange.new(0.675, 1.2))
  soft(I[205], "LightInfluence", 0)
  soft(I[205], "Rate", 0)
  soft(I[205], "Rotation", NumberRange.new(0, 360))
  soft(I[205], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[205], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(0.3, 2.55, 0.75), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[205], "Speed", NumberRange.new(2.2134, 6.6401))
  I[205].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[205], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.1, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  I[205].Rate = 0
  I[205].Parent = I[203]
  I[206] = Instance.new("ParticleEmitter"); I[206].Name = "Glint"
  I[206]:SetAttribute("SimPath", "Break.Glint")
  soft(I[206], "Brightness", 4)
  soft(I[206], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[206], "Enabled", true)
  soft(I[206], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[206], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[206], "FlipbookStartRandom", true)
  soft(I[206], "Lifetime", NumberRange.new(0.18, 0.45))
  soft(I[206], "LightEmission", 1)
  soft(I[206], "LightInfluence", 0)
  soft(I[206], "Rate", 0)
  soft(I[206], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[206], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.95, 0.6), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[206], "Speed", NumberRange.new(0.0738, 0.0738))
  I[206].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[206], "ZOffset", 4)
  I[206].Rate = 0
  I[206].Parent = I[203]
  I[207] = meshPart(assets, "sim:cc_chunk_2"); I[207].Name = "BreakBit0"
  I[207]:SetAttribute("SimPath", "BreakBit0")
  soft(I[207], "CFrame", CFrame.new(0.5374, 2.2339, -10.4982, -0.088, 0, -0.9961, 0.8558, 0.5117, -0.0756, 0.5097, -0.8591, -0.0451))
  soft(I[207], "Size", Vector3.new(1.4802, 1.9943, 1.3685))
  soft(I[207], "Color", Color3.new(1, 1, 1))
  soft(I[207], "Material", Enum.Material.SmoothPlastic)
  soft(I[207], "Transparency", 1)
  pcall(function() I[207].DoubleSided = true end)
  I[207].Anchored = true; I[207].CanCollide = false; I[207].CanQuery = false; I[207].CanTouch = false; I[207].CastShadow = false
  I[207].Parent = folder
  I[208] = Instance.new("SurfaceAppearance"); I[208].Name = "Look"
  I[208]:SetAttribute("SimPath", "BreakBit0.Look")
  soft(I[208], "Color", Color3.new(1.0174, 0.927, 1.0015))
  I[208].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[208], tex(assets, "sim:cc_ice__em"))
  soft(I[208], "EmissiveStrength", 1.1)
  soft(I[208], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[208].Parent = I[207]
  I[209] = meshPart(assets, "sim:cc_chunk_0"); I[209].Name = "BreakBit1"
  I[209]:SetAttribute("SimPath", "BreakBit1")
  soft(I[209], "CFrame", CFrame.new(-0.0662, 2.3609, -10.5569, -0.9758, 0, 0.2188, 0.0375, 0.9852, 0.1674, -0.2155, 0.1716, -0.9613))
  soft(I[209], "Size", Vector3.new(0.9257, 1.4894, 0.8391))
  soft(I[209], "Color", Color3.new(1, 1, 1))
  soft(I[209], "Material", Enum.Material.SmoothPlastic)
  soft(I[209], "Transparency", 1)
  pcall(function() I[209].DoubleSided = true end)
  I[209].Anchored = true; I[209].CanCollide = false; I[209].CanQuery = false; I[209].CanTouch = false; I[209].CastShadow = false
  I[209].Parent = folder
  I[210] = Instance.new("SurfaceAppearance"); I[210].Name = "Look"
  I[210]:SetAttribute("SimPath", "BreakBit1.Look")
  soft(I[210], "Color", Color3.new(0.9296, 0.945, 1.0729))
  I[210].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[210], tex(assets, "sim:cc_ice__em"))
  soft(I[210], "EmissiveStrength", 1.1)
  soft(I[210], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[210].Parent = I[209]
  I[211] = meshPart(assets, "sim:cc_chunk_1"); I[211].Name = "BreakBit2"
  I[211]:SetAttribute("SimPath", "BreakBit2")
  soft(I[211], "CFrame", CFrame.new(-0.3818, 2.7361, -9.6439, 0.8327, 0, -0.5538, 0.5511, -0.0979, 0.8287, -0.0542, -0.9952, -0.0815))
  soft(I[211], "Size", Vector3.new(1.0622, 1.6509, 0.817))
  soft(I[211], "Color", Color3.new(1, 1, 1))
  soft(I[211], "Material", Enum.Material.SmoothPlastic)
  soft(I[211], "Transparency", 1)
  pcall(function() I[211].DoubleSided = true end)
  I[211].Anchored = true; I[211].CanCollide = false; I[211].CanQuery = false; I[211].CanTouch = false; I[211].CastShadow = false
  I[211].Parent = folder
  I[212] = Instance.new("SurfaceAppearance"); I[212].Name = "Look"
  I[212]:SetAttribute("SimPath", "BreakBit2.Look")
  soft(I[212], "Color", Color3.new(1.0407, 1.0474, 0.9384))
  I[212].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[212], tex(assets, "sim:cc_ice__em"))
  soft(I[212], "EmissiveStrength", 1.1)
  soft(I[212], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[212].Parent = I[211]
  I[213] = meshPart(assets, "sim:cc_chunk_2"); I[213].Name = "BreakBit3"
  I[213]:SetAttribute("SimPath", "BreakBit3")
  soft(I[213], "CFrame", CFrame.new(0.001, 2.6989, -10.1753, 0.8079, 0, -0.5893, 0.3956, 0.7411, 0.5424, 0.4367, -0.6714, 0.5988))
  soft(I[213], "Size", Vector3.new(1.4521, 1.9565, 1.3426))
  soft(I[213], "Color", Color3.new(1, 1, 1))
  soft(I[213], "Material", Enum.Material.SmoothPlastic)
  soft(I[213], "Transparency", 1)
  pcall(function() I[213].DoubleSided = true end)
  I[213].Anchored = true; I[213].CanCollide = false; I[213].CanQuery = false; I[213].CanTouch = false; I[213].CastShadow = false
  I[213].Parent = folder
  I[214] = Instance.new("SurfaceAppearance"); I[214].Name = "Look"
  I[214]:SetAttribute("SimPath", "BreakBit3.Look")
  soft(I[214], "Color", Color3.new(0.9653, 0.9919, 1.0801))
  I[214].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[214], tex(assets, "sim:cc_ice__em"))
  soft(I[214], "EmissiveStrength", 1.1)
  soft(I[214], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[214].Parent = I[213]
  I[215] = meshPart(assets, "sim:cc_chunk_0"); I[215].Name = "BreakBit4"
  I[215]:SetAttribute("SimPath", "BreakBit4")
  soft(I[215], "CFrame", CFrame.new(-0.2285, 2.7744, -9.7526, -0.9938, 0, -0.1113, 0.003, -0.9996, -0.0265, -0.1112, -0.0267, 0.9934))
  soft(I[215], "Size", Vector3.new(1.2017, 1.9334, 1.0892))
  soft(I[215], "Color", Color3.new(1, 1, 1))
  soft(I[215], "Material", Enum.Material.SmoothPlastic)
  soft(I[215], "Transparency", 1)
  pcall(function() I[215].DoubleSided = true end)
  I[215].Anchored = true; I[215].CanCollide = false; I[215].CanQuery = false; I[215].CanTouch = false; I[215].CastShadow = false
  I[215].Parent = folder
  I[216] = Instance.new("SurfaceAppearance"); I[216].Name = "Look"
  I[216]:SetAttribute("SimPath", "BreakBit4.Look")
  soft(I[216], "Color", Color3.new(1.0129, 0.997, 0.928))
  I[216].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[216], tex(assets, "sim:cc_ice__em"))
  soft(I[216], "EmissiveStrength", 1.1)
  soft(I[216], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[216].Parent = I[215]
  I[217] = meshPart(assets, "sim:cc_chunk_1"); I[217].Name = "BreakBit5"
  I[217]:SetAttribute("SimPath", "BreakBit5")
  soft(I[217], "CFrame", CFrame.new(0.2937, 2.2353, -9.8165, 0.1464, 0, 0.9892, 0.9788, -0.1446, -0.1449, 0.1431, 0.9895, -0.0212))
  soft(I[217], "Size", Vector3.new(0.6854, 1.0653, 0.5272))
  soft(I[217], "Color", Color3.new(1, 1, 1))
  soft(I[217], "Material", Enum.Material.SmoothPlastic)
  soft(I[217], "Transparency", 1)
  pcall(function() I[217].DoubleSided = true end)
  I[217].Anchored = true; I[217].CanCollide = false; I[217].CanQuery = false; I[217].CanTouch = false; I[217].CastShadow = false
  I[217].Parent = folder
  I[218] = Instance.new("SurfaceAppearance"); I[218].Name = "Look"
  I[218]:SetAttribute("SimPath", "BreakBit5.Look")
  soft(I[218], "Color", Color3.new(1.0689, 0.8766, 0.9806))
  I[218].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[218], tex(assets, "sim:cc_ice__em"))
  soft(I[218], "EmissiveStrength", 1.1)
  soft(I[218], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[218].Parent = I[217]
  I[219] = meshPart(assets, "sim:cc_chunk_2"); I[219].Name = "BreakBit6"
  I[219]:SetAttribute("SimPath", "BreakBit6")
  soft(I[219], "CFrame", CFrame.new(0.2073, 2.2497, -9.4545, -0.1289, 0, -0.9917, -0.1572, 0.9873, 0.0204, 0.9791, 0.1586, -0.1273))
  soft(I[219], "Size", Vector3.new(0.774, 1.0428, 0.7156))
  soft(I[219], "Color", Color3.new(1, 1, 1))
  soft(I[219], "Material", Enum.Material.SmoothPlastic)
  soft(I[219], "Transparency", 1)
  pcall(function() I[219].DoubleSided = true end)
  I[219].Anchored = true; I[219].CanCollide = false; I[219].CanQuery = false; I[219].CanTouch = false; I[219].CastShadow = false
  I[219].Parent = folder
  I[220] = Instance.new("SurfaceAppearance"); I[220].Name = "Look"
  I[220]:SetAttribute("SimPath", "BreakBit6.Look")
  soft(I[220], "Color", Color3.new(0.8553, 0.9139, 1.0533))
  I[220].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[220], tex(assets, "sim:cc_ice__em"))
  soft(I[220], "EmissiveStrength", 1.1)
  soft(I[220], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[220].Parent = I[219]
  I[221] = meshPart(assets, "sim:cc_chunk_0"); I[221].Name = "BreakBit7"
  I[221]:SetAttribute("SimPath", "BreakBit7")
  soft(I[221], "CFrame", CFrame.new(0.1383, 2.6455, -10.4643, 0.9813, 0, 0.1924, 0.1642, -0.521, -0.8376, 0.1002, 0.8536, -0.5112))
  soft(I[221], "Size", Vector3.new(0.7754, 1.2476, 0.7028))
  soft(I[221], "Color", Color3.new(1, 1, 1))
  soft(I[221], "Material", Enum.Material.SmoothPlastic)
  soft(I[221], "Transparency", 1)
  pcall(function() I[221].DoubleSided = true end)
  I[221].Anchored = true; I[221].CanCollide = false; I[221].CanQuery = false; I[221].CanTouch = false; I[221].CastShadow = false
  I[221].Parent = folder
  I[222] = Instance.new("SurfaceAppearance"); I[222].Name = "Look"
  I[222]:SetAttribute("SimPath", "BreakBit7.Look")
  soft(I[222], "Color", Color3.new(0.9622, 1.0415, 1.035))
  I[222].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[222], tex(assets, "sim:cc_ice__em"))
  soft(I[222], "EmissiveStrength", 1.1)
  soft(I[222], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[222].Parent = I[221]
  I[223] = meshPart(assets, "sim:cc_chunk_1"); I[223].Name = "BreakBit8"
  I[223]:SetAttribute("SimPath", "BreakBit8")
  soft(I[223], "CFrame", CFrame.new(-0.0626, 2.7249, -10.447, -0.7822, 0, 0.623, -0.317, -0.8609, -0.398, 0.5363, -0.5088, 0.6734))
  soft(I[223], "Size", Vector3.new(0.6158, 0.957, 0.4736))
  soft(I[223], "Color", Color3.new(1, 1, 1))
  soft(I[223], "Material", Enum.Material.SmoothPlastic)
  soft(I[223], "Transparency", 1)
  pcall(function() I[223].DoubleSided = true end)
  I[223].Anchored = true; I[223].CanCollide = false; I[223].CanQuery = false; I[223].CanTouch = false; I[223].CastShadow = false
  I[223].Parent = folder
  I[224] = Instance.new("SurfaceAppearance"); I[224].Name = "Look"
  I[224]:SetAttribute("SimPath", "BreakBit8.Look")
  soft(I[224], "Color", Color3.new(0.9787, 0.886, 1.0899))
  I[224].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[224], tex(assets, "sim:cc_ice__em"))
  soft(I[224], "EmissiveStrength", 1.1)
  soft(I[224], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[224].Parent = I[223]
  I[225] = meshPart(assets, "sim:cc_chunk_2"); I[225].Name = "BreakBit9"
  I[225]:SetAttribute("SimPath", "BreakBit9")
  soft(I[225], "CFrame", CFrame.new(-0.485, 2.581, -9.9901, 0.9156, 0, -0.4022, 0.0417, 0.9946, 0.0949, 0.4, -0.1037, 0.9106))
  soft(I[225], "Size", Vector3.new(0.7643, 1.0298, 0.7067))
  soft(I[225], "Color", Color3.new(1, 1, 1))
  soft(I[225], "Material", Enum.Material.SmoothPlastic)
  soft(I[225], "Transparency", 1)
  pcall(function() I[225].DoubleSided = true end)
  I[225].Anchored = true; I[225].CanCollide = false; I[225].CanQuery = false; I[225].CanTouch = false; I[225].CastShadow = false
  I[225].Parent = folder
  I[226] = Instance.new("SurfaceAppearance"); I[226].Name = "Look"
  I[226]:SetAttribute("SimPath", "BreakBit9.Look")
  soft(I[226], "Color", Color3.new(1.0986, 0.9081, 0.9612))
  I[226].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[226], tex(assets, "sim:cc_ice__em"))
  soft(I[226], "EmissiveStrength", 1.1)
  soft(I[226], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[226].Parent = I[225]
  I[227] = meshPart(assets, "sim:cc_chunk_0"); I[227].Name = "BreakBit10"
  I[227]:SetAttribute("SimPath", "BreakBit10")
  soft(I[227], "CFrame", CFrame.new(-0.5574, 2.4452, -10.4666, 0.0574, 0, 0.9984, -0.9848, -0.1641, 0.0566, 0.1638, -0.9864, -0.0094))
  soft(I[227], "Size", Vector3.new(0.5203, 0.8372, 0.4716))
  soft(I[227], "Color", Color3.new(1, 1, 1))
  soft(I[227], "Material", Enum.Material.SmoothPlastic)
  soft(I[227], "Transparency", 1)
  pcall(function() I[227].DoubleSided = true end)
  I[227].Anchored = true; I[227].CanCollide = false; I[227].CanQuery = false; I[227].CanTouch = false; I[227].CastShadow = false
  I[227].Parent = folder
  I[228] = Instance.new("SurfaceAppearance"); I[228].Name = "Look"
  I[228]:SetAttribute("SimPath", "BreakBit10.Look")
  soft(I[228], "Color", Color3.new(0.8749, 0.8954, 0.9079))
  I[228].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[228], tex(assets, "sim:cc_ice__em"))
  soft(I[228], "EmissiveStrength", 1.1)
  soft(I[228], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[228].Parent = I[227]
  I[229] = meshPart(assets, "sim:cc_chunk_1"); I[229].Name = "BreakBit11"
  I[229]:SetAttribute("SimPath", "BreakBit11")
  soft(I[229], "CFrame", CFrame.new(-0.0795, 2.5069, -9.9027, -0.8702, 0, 0.4926, 0.1559, 0.9486, 0.2753, -0.4673, 0.3164, -0.8255))
  soft(I[229], "Size", Vector3.new(1.1046, 1.7169, 0.8497))
  soft(I[229], "Color", Color3.new(1, 1, 1))
  soft(I[229], "Material", Enum.Material.SmoothPlastic)
  soft(I[229], "Transparency", 1)
  pcall(function() I[229].DoubleSided = true end)
  I[229].Anchored = true; I[229].CanCollide = false; I[229].CanQuery = false; I[229].CanTouch = false; I[229].CastShadow = false
  I[229].Parent = folder
  I[230] = Instance.new("SurfaceAppearance"); I[230].Name = "Look"
  I[230]:SetAttribute("SimPath", "BreakBit11.Look")
  soft(I[230], "Color", Color3.new(0.9813, 0.8953, 0.8734))
  I[230].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[230], tex(assets, "sim:cc_ice__em"))
  soft(I[230], "EmissiveStrength", 1.1)
  soft(I[230], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[230].Parent = I[229]
  I[231] = meshPart(assets, "sim:cc_chunk_2"); I[231].Name = "BreakBit12"
  I[231]:SetAttribute("SimPath", "BreakBit12")
  soft(I[231], "CFrame", CFrame.new(0.2224, 2.2607, -10.2329, -0.4675, 0, -0.884, 0.7445, 0.5391, -0.3938, 0.4765, -0.8423, -0.252))
  soft(I[231], "Size", Vector3.new(0.6363, 0.8574, 0.5883))
  soft(I[231], "Color", Color3.new(1, 1, 1))
  soft(I[231], "Material", Enum.Material.SmoothPlastic)
  soft(I[231], "Transparency", 1)
  pcall(function() I[231].DoubleSided = true end)
  I[231].Anchored = true; I[231].CanCollide = false; I[231].CanQuery = false; I[231].CanTouch = false; I[231].CastShadow = false
  I[231].Parent = folder
  I[232] = Instance.new("SurfaceAppearance"); I[232].Name = "Look"
  I[232]:SetAttribute("SimPath", "BreakBit12.Look")
  soft(I[232], "Color", Color3.new(0.8539, 0.9629, 0.9527))
  I[232].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[232], tex(assets, "sim:cc_ice__em"))
  soft(I[232], "EmissiveStrength", 1.1)
  soft(I[232], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[232].Parent = I[231]
  I[233] = meshPart(assets, "sim:cc_chunk_0"); I[233].Name = "BreakBit13"
  I[233]:SetAttribute("SimPath", "BreakBit13")
  soft(I[233], "CFrame", CFrame.new(-0.3692, 2.5429, -10.1299, 0.0225, 0, -0.9997, -0.229, -0.9734, -0.0052, -0.9732, 0.229, -0.0219))
  soft(I[233], "Size", Vector3.new(1.0841, 1.7443, 0.9827))
  soft(I[233], "Color", Color3.new(1, 1, 1))
  soft(I[233], "Material", Enum.Material.SmoothPlastic)
  soft(I[233], "Transparency", 1)
  pcall(function() I[233].DoubleSided = true end)
  I[233].Anchored = true; I[233].CanCollide = false; I[233].CanQuery = false; I[233].CanTouch = false; I[233].CastShadow = false
  I[233].Parent = folder
  I[234] = Instance.new("SurfaceAppearance"); I[234].Name = "Look"
  I[234]:SetAttribute("SimPath", "BreakBit13.Look")
  soft(I[234], "Color", Color3.new(0.9488, 0.8804, 0.8804))
  I[234].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[234], tex(assets, "sim:cc_ice__em"))
  soft(I[234], "EmissiveStrength", 1.1)
  soft(I[234], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[234].Parent = I[233]
  I[235] = Instance.new("Part"); I[235].Name = "BreakRun"
  I[235]:SetAttribute("SimPath", "BreakRun")
  soft(I[235], "CFrame", CFrame.new(0, 1.3, -6.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[235], "Size", Vector3.new(3.2, 2.6, 3.2))
  soft(I[235], "Transparency", 1)
  I[235].Anchored = true; I[235].CanCollide = false; I[235].CanQuery = false; I[235].CanTouch = false; I[235].CastShadow = false
  I[235].Parent = folder
  I[236] = Instance.new("ParticleEmitter"); I[236].Name = "Slivers"
  I[236]:SetAttribute("SimPath", "BreakRun.Slivers")
  soft(I[236], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[236], "Brightness", 6)
  soft(I[236], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[236], "Drag", 1.328)
  soft(I[236], "Enabled", true)
  soft(I[236], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[236], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[236], "FlipbookStartRandom", true)
  soft(I[236], "Lifetime", NumberRange.new(0.75, 1.5))
  soft(I[236], "LightInfluence", 0)
  soft(I[236], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[236], "Rate", 0)
  soft(I[236], "Rotation", NumberRange.new(90, 90))
  soft(I[236], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[236], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0.24), NumberSequenceKeypoint.new(0.7, 0.44, 0.16), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[236], "Speed", NumberRange.new(11.8046, 33.9382))
  soft(I[236], "SpreadAngle", Vector2.new(60, 60))
  I[236].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[236], "ZOffset", 1)
  I[236].Rate = 0
  I[236].Parent = I[235]
  I[237] = Instance.new("ParticleEmitter"); I[237].Name = "Powder"
  I[237]:SetAttribute("SimPath", "BreakRun.Powder")
  soft(I[237], "Brightness", 4.5)
  soft(I[237], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[237], "Drag", 1.476)
  soft(I[237], "Enabled", true)
  soft(I[237], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[237], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[237], "FlipbookBlendFrames", false)
  soft(I[237], "Lifetime", NumberRange.new(0.675, 1.2))
  soft(I[237], "LightInfluence", 0)
  soft(I[237], "Rate", 0)
  soft(I[237], "Rotation", NumberRange.new(0, 360))
  soft(I[237], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[237], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.3, 1.36, 0.4), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[237], "Speed", NumberRange.new(2.2134, 6.6401))
  I[237].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[237], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.1, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  I[237].Rate = 0
  I[237].Parent = I[235]
  I[238] = Instance.new("ParticleEmitter"); I[238].Name = "Glint"
  I[238]:SetAttribute("SimPath", "BreakRun.Glint")
  soft(I[238], "Brightness", 4)
  soft(I[238], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[238], "Enabled", true)
  soft(I[238], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[238], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[238], "FlipbookStartRandom", true)
  soft(I[238], "Lifetime", NumberRange.new(0.18, 0.45))
  soft(I[238], "LightEmission", 1)
  soft(I[238], "LightInfluence", 0)
  soft(I[238], "Rate", 0)
  soft(I[238], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[238], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.04, 0.32), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[238], "Speed", NumberRange.new(0.0738, 0.0738))
  I[238].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[238], "ZOffset", 4)
  I[238].Rate = 0
  I[238].Parent = I[235]
  I[239] = meshPart(assets, "sim:cc_chunk_0"); I[239].Name = "BreakRunBit0"
  I[239]:SetAttribute("SimPath", "BreakRunBit0")
  soft(I[239], "CFrame", CFrame.new(0.3863, 1.331, -6.8861, -0.5208, 0, -0.8537, -0.0024, 1, 0.0015, 0.8537, 0.0028, -0.5208))
  soft(I[239], "Size", Vector3.new(0.5936, 0.955, 0.538))
  soft(I[239], "Color", Color3.new(1, 1, 1))
  soft(I[239], "Material", Enum.Material.SmoothPlastic)
  soft(I[239], "Transparency", 1)
  pcall(function() I[239].DoubleSided = true end)
  I[239].Anchored = true; I[239].CanCollide = false; I[239].CanQuery = false; I[239].CanTouch = false; I[239].CastShadow = false
  I[239].Parent = folder
  I[240] = Instance.new("SurfaceAppearance"); I[240].Name = "Look"
  I[240]:SetAttribute("SimPath", "BreakRunBit0.Look")
  soft(I[240], "Color", Color3.new(0.9676, 1.0399, 0.9433))
  I[240].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[240], tex(assets, "sim:cc_ice__em"))
  soft(I[240], "EmissiveStrength", 1.1)
  soft(I[240], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[240].Parent = I[239]
  I[241] = meshPart(assets, "sim:cc_chunk_1"); I[241].Name = "BreakRunBit1"
  I[241]:SetAttribute("SimPath", "BreakRunBit1")
  soft(I[241], "CFrame", CFrame.new(0.3661, 1.1993, -6.236, 0.5583, 0, -0.8296, 0.7628, -0.3932, 0.5134, -0.3262, -0.9195, -0.2195))
  soft(I[241], "Size", Vector3.new(0.5162, 0.8023, 0.3971))
  soft(I[241], "Color", Color3.new(1, 1, 1))
  soft(I[241], "Material", Enum.Material.SmoothPlastic)
  soft(I[241], "Transparency", 1)
  pcall(function() I[241].DoubleSided = true end)
  I[241].Anchored = true; I[241].CanCollide = false; I[241].CanQuery = false; I[241].CanTouch = false; I[241].CastShadow = false
  I[241].Parent = folder
  I[242] = Instance.new("SurfaceAppearance"); I[242].Name = "Look"
  I[242]:SetAttribute("SimPath", "BreakRunBit1.Look")
  soft(I[242], "Color", Color3.new(0.9339, 0.8733, 1.0501))
  I[242].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[242], tex(assets, "sim:cc_ice__em"))
  soft(I[242], "EmissiveStrength", 1.1)
  soft(I[242], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[242].Parent = I[241]
  I[243] = meshPart(assets, "sim:cc_chunk_2"); I[243].Name = "BreakRunBit2"
  I[243]:SetAttribute("SimPath", "BreakRunBit2")
  soft(I[243], "CFrame", CFrame.new(0.1865, 1.2562, -6.0807, -0.9958, 0, -0.0919, 0.0495, 0.8427, -0.5361, 0.0775, -0.5384, -0.8391))
  soft(I[243], "Size", Vector3.new(0.4267, 0.5749, 0.3945))
  soft(I[243], "Color", Color3.new(1, 1, 1))
  soft(I[243], "Material", Enum.Material.SmoothPlastic)
  soft(I[243], "Transparency", 1)
  pcall(function() I[243].DoubleSided = true end)
  I[243].Anchored = true; I[243].CanCollide = false; I[243].CanQuery = false; I[243].CanTouch = false; I[243].CastShadow = false
  I[243].Parent = folder
  I[244] = Instance.new("SurfaceAppearance"); I[244].Name = "Look"
  I[244]:SetAttribute("SimPath", "BreakRunBit2.Look")
  soft(I[244], "Color", Color3.new(1.0111, 1.0245, 1.0514))
  I[244].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[244], tex(assets, "sim:cc_ice__em"))
  soft(I[244], "EmissiveStrength", 1.1)
  soft(I[244], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[244].Parent = I[243]
  I[245] = meshPart(assets, "sim:cc_chunk_0"); I[245].Name = "BreakRunBit3"
  I[245]:SetAttribute("SimPath", "BreakRunBit3")
  soft(I[245], "CFrame", CFrame.new(-0.4598, 1.4376, -6.8253, -0.9948, 0, 0.102, 0.0962, 0.3315, 0.9385, -0.0338, 0.9435, -0.3298))
  soft(I[245], "Size", Vector3.new(0.4861, 0.7821, 0.4406))
  soft(I[245], "Color", Color3.new(1, 1, 1))
  soft(I[245], "Material", Enum.Material.SmoothPlastic)
  soft(I[245], "Transparency", 1)
  pcall(function() I[245].DoubleSided = true end)
  I[245].Anchored = true; I[245].CanCollide = false; I[245].CanQuery = false; I[245].CanTouch = false; I[245].CastShadow = false
  I[245].Parent = folder
  I[246] = Instance.new("SurfaceAppearance"); I[246].Name = "Look"
  I[246]:SetAttribute("SimPath", "BreakRunBit3.Look")
  soft(I[246], "Color", Color3.new(0.8845, 0.9025, 1.0664))
  I[246].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[246], tex(assets, "sim:cc_ice__em"))
  soft(I[246], "EmissiveStrength", 1.1)
  soft(I[246], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[246].Parent = I[245]
  I[247] = Instance.new("Part"); I[247].Name = "Last"
  I[247]:SetAttribute("SimPath", "Last")
  soft(I[247], "CFrame", CFrame.new(0, 0.45, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[247], "Size", Vector3.new(2.64, 0.1, 2.64))
  soft(I[247], "Transparency", 1)
  I[247].Anchored = true; I[247].CanCollide = false; I[247].CanQuery = false; I[247].CanTouch = false; I[247].CastShadow = false
  I[247].Parent = folder
  I[248] = Instance.new("Attachment"); I[248].Name = "A"
  I[248]:SetAttribute("SimPath", "Last.A")
  soft(I[248], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[248].Parent = I[247]
  I[249] = Instance.new("ParticleEmitter"); I[249].Name = "Ring0"
  I[249]:SetAttribute("SimPath", "Last.A.Ring0")
  soft(I[249], "Brightness", 5)
  soft(I[249], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[249], "Enabled", true)
  soft(I[249], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[249], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[249], "FlipbookBlendFrames", false)
  soft(I[249], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[249], "LightEmission", 0.2)
  soft(I[249], "LightInfluence", 0)
  soft(I[249], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[249], "Rate", 0)
  soft(I[249], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.2, 0), NumberSequenceKeypoint.new(1, 11, 0)}))
  soft(I[249], "Speed", NumberRange.new(0.0074, 0.0074))
  I[249].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[249], "ZOffset", 0.3)
  I[249].Rate = 0
  I[249].Parent = I[248]
  I[250] = Instance.new("ParticleEmitter"); I[250].Name = "Race"
  I[250]:SetAttribute("SimPath", "Last.Race")
  soft(I[250], "Brightness", 4)
  soft(I[250], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[250], "Drag", 3.689)
  soft(I[250], "Enabled", true)
  soft(I[250], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[250], "LightEmission", 0.6)
  soft(I[250], "LightInfluence", 0)
  soft(I[250], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[250], "Rate", 0)
  soft(I[250], "Rotation", NumberRange.new(90, 90))
  soft(I[250], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[250], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[250], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.408, 0.528), NumberSequenceKeypoint.new(0.5, 1.056, 0.352), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[250], "Speed", NumberRange.new(19.4776, 42.8507))
  soft(I[250], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[250].Texture = tex(assets, "sim:spark_needle")
  I[250].Rate = 0
  I[250].Parent = I[247]
  I[251] = Instance.new("Part"); I[251].Name = "LastSnow"
  I[251]:SetAttribute("SimPath", "LastSnow")
  soft(I[251], "CFrame", CFrame.new(0, 2.024, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[251], "Size", Vector3.new(4.4, 0.5, 4.4))
  soft(I[251], "Transparency", 1)
  I[251].Anchored = true; I[251].CanCollide = false; I[251].CanQuery = false; I[251].CanTouch = false; I[251].CastShadow = false
  I[251].Parent = folder
  I[252] = Instance.new("ParticleEmitter"); I[252].Name = "Puffs"
  I[252]:SetAttribute("SimPath", "LastSnow.Puffs")
  soft(I[252], "Acceleration", Vector3.new(0, 1.568, 0))
  soft(I[252], "Brightness", 4.5)
  soft(I[252], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[252], "Drag", 2.213)
  soft(I[252], "Enabled", true)
  soft(I[252], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[252], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[252], "FlipbookBlendFrames", false)
  soft(I[252], "Lifetime", NumberRange.new(0.825, 1.5))
  soft(I[252], "LightInfluence", 0)
  soft(I[252], "Rate", 0)
  soft(I[252], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[252], "Rotation", NumberRange.new(0, 360))
  soft(I[252], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[252], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[252], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.44, 0.176), NumberSequenceKeypoint.new(0.3, 1.496, 0.44), NumberSequenceKeypoint.new(0.6, 1.232, 0.352), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[252], "Speed", NumberRange.new(11.6866, 20.7761))
  I[252].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[252], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[252].Rate = 0
  I[252].Parent = I[251]
  I[253] = Instance.new("Part"); I[253].Name = "Crack"
  I[253]:SetAttribute("SimPath", "Crack")
  soft(I[253], "CFrame", CFrame.new(0, 3.4, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[253], "Size", Vector3.new(1.12, 1.12, 1.12))
  soft(I[253], "Transparency", 1)
  soft(I[253], "Shape", Enum.PartType.Ball)
  I[253].Anchored = true; I[253].CanCollide = false; I[253].CanQuery = false; I[253].CanTouch = false; I[253].CastShadow = false
  I[253].Parent = folder
  I[254] = Instance.new("Attachment"); I[254].Name = "A"
  I[254]:SetAttribute("SimPath", "Crack.A")
  soft(I[254], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[254].Parent = I[253]
  I[255] = Instance.new("ParticleEmitter"); I[255].Name = "Flash"
  I[255]:SetAttribute("SimPath", "Crack.A.Flash")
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
  soft(I[255], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.75, 0), NumberSequenceKeypoint.new(1, 3.15, 0)}))
  soft(I[255], "Speed", NumberRange.new(0, 0))
  I[255].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[255], "ZOffset", 6)
  I[255].Rate = 0
  I[255].Parent = I[254]
  I[256] = Instance.new("ParticleEmitter"); I[256].Name = "Star"
  I[256]:SetAttribute("SimPath", "Crack.A.Star")
  soft(I[256], "Brightness", 7)
  soft(I[256], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[256], "Enabled", true)
  soft(I[256], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[256], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[256], "FlipbookBlendFrames", false)
  soft(I[256], "Lifetime", NumberRange.new(0.51, 0.51))
  soft(I[256], "LightInfluence", 0)
  soft(I[256], "Rate", 0)
  soft(I[256], "Rotation", NumberRange.new(0, 360))
  soft(I[256], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.1, 0), NumberSequenceKeypoint.new(1, 5.25, 0)}))
  soft(I[256], "Speed", NumberRange.new(0, 0))
  I[256].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[256], "ZOffset", 3)
  I[256].Rate = 0
  I[256].Parent = I[254]
  I[257] = Instance.new("ParticleEmitter"); I[257].Name = "Dark"
  I[257]:SetAttribute("SimPath", "Crack.A.Dark")
  soft(I[257], "Brightness", 3)
  soft(I[257], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[257], "Enabled", true)
  soft(I[257], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[257], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[257], "FlipbookBlendFrames", false)
  soft(I[257], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[257], "LightInfluence", 0)
  soft(I[257], "Rate", 0)
  soft(I[257], "Rotation", NumberRange.new(0, 360))
  soft(I[257], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.8, 0), NumberSequenceKeypoint.new(1, 6.125, 0)}))
  soft(I[257], "Speed", NumberRange.new(0, 0))
  I[257].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[257], "ZOffset", 0.5)
  I[257].Rate = 0
  I[257].Parent = I[254]
  I[258] = Instance.new("ParticleEmitter"); I[258].Name = "Needles"
  I[258]:SetAttribute("SimPath", "Crack.Needles")
  soft(I[258], "Brightness", 4.5)
  soft(I[258], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[258], "Drag", 3.689)
  soft(I[258], "Enabled", true)
  soft(I[258], "Lifetime", NumberRange.new(0.3, 0.675))
  soft(I[258], "LightEmission", 0.5)
  soft(I[258], "LightInfluence", 0)
  soft(I[258], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[258], "Rate", 0)
  soft(I[258], "Rotation", NumberRange.new(90, 90))
  soft(I[258], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[258], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.875, 0.315), NumberSequenceKeypoint.new(0.6, 0.595, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[258], "Speed", NumberRange.new(21.691, 43.3819))
  soft(I[258], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[258].Texture = tex(assets, "sim:spark_needle")
  soft(I[258], "ZOffset", 2)
  I[258].Rate = 0
  I[258].Parent = I[253]
  I[259] = Instance.new("ParticleEmitter"); I[259].Name = "Slivers"
  I[259]:SetAttribute("SimPath", "Crack.Slivers")
  soft(I[259], "Acceleration", Vector3.new(0, -19.863, 0))
  soft(I[259], "Brightness", 6)
  soft(I[259], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[259], "Drag", 1.771)
  soft(I[259], "Enabled", true)
  soft(I[259], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[259], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[259], "FlipbookStartRandom", true)
  soft(I[259], "Lifetime", NumberRange.new(0.675, 1.35))
  soft(I[259], "LightInfluence", 0)
  soft(I[259], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[259], "Rate", 0)
  soft(I[259], "Rotation", NumberRange.new(90, 90))
  soft(I[259], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[259], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.175, 0), NumberSequenceKeypoint.new(0.12, 0.595, 0.245), NumberSequenceKeypoint.new(0.7, 0.49, 0.175), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[259], "Speed", NumberRange.new(10.329, 26.8555))
  I[259].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[259], "ZOffset", 2.5)
  I[259].Rate = 0
  I[259].Parent = I[253]
  I[260] = Instance.new("ParticleEmitter"); I[260].Name = "Mist"
  I[260]:SetAttribute("SimPath", "Crack.Mist")
  soft(I[260], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[260], "Brightness", 4)
  soft(I[260], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[260], "Drag", 2.213)
  soft(I[260], "Enabled", true)
  soft(I[260], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[260], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[260], "FlipbookBlendFrames", false)
  soft(I[260], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[260], "LightInfluence", 0.1)
  soft(I[260], "Rate", 0)
  soft(I[260], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[260], "Rotation", NumberRange.new(0, 360))
  soft(I[260], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[260], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.63, 0), NumberSequenceKeypoint.new(1, 2.1, 0.49)}))
  soft(I[260], "Speed", NumberRange.new(3.0987, 8.2632))
  I[260].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[260], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[260], "ZOffset", -1)
  I[260].Rate = 0
  I[260].Parent = I[253]
  I[261] = Instance.new("Part"); I[261].Name = "CrackSky"
  I[261]:SetAttribute("SimPath", "CrackSky")
  soft(I[261], "CFrame", CFrame.new(0, 3.4, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[261], "Size", Vector3.new(1, 1, 1))
  soft(I[261], "Transparency", 1)
  I[261].Anchored = true; I[261].CanCollide = false; I[261].CanQuery = false; I[261].CanTouch = false; I[261].CastShadow = false
  I[261].Parent = folder
  I[262] = Instance.new("Attachment"); I[262].Name = "A"
  I[262]:SetAttribute("SimPath", "CrackSky.A")
  soft(I[262], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[262].Parent = I[261]
  I[263] = Instance.new("ParticleEmitter"); I[263].Name = "Up"
  I[263]:SetAttribute("SimPath", "CrackSky.A.Up")
  soft(I[263], "Acceleration", Vector3.new(0, -31.362, 0))
  soft(I[263], "Brightness", 6)
  soft(I[263], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[263], "Drag", 1.18)
  soft(I[263], "Enabled", true)
  soft(I[263], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[263], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[263], "FlipbookStartRandom", true)
  soft(I[263], "Lifetime", NumberRange.new(0.9, 1.725))
  soft(I[263], "LightInfluence", 0)
  soft(I[263], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[263], "Rate", 0)
  soft(I[263], "Rotation", NumberRange.new(90, 90))
  soft(I[263], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.14, 0), NumberSequenceKeypoint.new(0.15, 0.525, 0.21), NumberSequenceKeypoint.new(0.7, 0.385, 0.14), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[263], "Speed", NumberRange.new(17.5594, 36.1516))
  soft(I[263], "SpreadAngle", Vector2.new(42, 42))
  I[263].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[263], "ZOffset", 1)
  I[263].Rate = 0
  I[263].Parent = I[262]
  I[264] = Instance.new("ParticleEmitter"); I[264].Name = "Glitter"
  I[264]:SetAttribute("SimPath", "CrackSky.A.Glitter")
  soft(I[264], "Acceleration", Vector3.new(0, -13.59, 0))
  soft(I[264], "Brightness", 4)
  soft(I[264], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[264], "Drag", 1.18)
  soft(I[264], "Enabled", true)
  soft(I[264], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[264], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[264], "FlipbookStartRandom", true)
  soft(I[264], "Lifetime", NumberRange.new(1.05, 2.25))
  soft(I[264], "LightEmission", 1)
  soft(I[264], "LightInfluence", 0)
  soft(I[264], "Rate", 0)
  soft(I[264], "RotSpeed", NumberRange.new(-133.3333, 133.3333))
  soft(I[264], "Rotation", NumberRange.new(0, 360))
  soft(I[264], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.245, 0.0875), NumberSequenceKeypoint.new(0.7, 0.14, 0.0525), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[264], "Speed", NumberRange.new(7.2303, 20.6581))
  soft(I[264], "SpreadAngle", Vector2.new(70, 70))
  I[264].Texture = tex(assets, "sim:impact_star4_2x2")
  I[264].Rate = 0
  I[264].Parent = I[262]
  I[265] = Instance.new("Part"); I[265].Name = "Lamp"
  I[265]:SetAttribute("SimPath", "Lamp")
  soft(I[265], "CFrame", CFrame.new(0, 2.2, -3.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[265], "Size", Vector3.new(1, 1, 1))
  soft(I[265], "Transparency", 1)
  I[265].Anchored = true; I[265].CanCollide = false; I[265].CanQuery = false; I[265].CanTouch = false; I[265].CastShadow = false
  I[265].Parent = folder
  I[266] = Instance.new("PointLight"); I[266].Name = "L"
  I[266]:SetAttribute("SimPath", "Lamp.L")
  soft(I[266], "Brightness", 0)
  soft(I[266], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[266], "Enabled", true)
  soft(I[266], "Range", 20)
  I[266].Parent = I[265]
  I[267] = Instance.new("Part"); I[267].Name = "Lamp2"
  I[267]:SetAttribute("SimPath", "Lamp2")
  soft(I[267], "CFrame", CFrame.new(0, 4, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[267], "Size", Vector3.new(1, 1, 1))
  soft(I[267], "Transparency", 1)
  I[267].Anchored = true; I[267].CanCollide = false; I[267].CanQuery = false; I[267].CanTouch = false; I[267].CastShadow = false
  I[267].Parent = folder
  I[268] = Instance.new("PointLight"); I[268].Name = "L"
  I[268]:SetAttribute("SimPath", "Lamp2.L")
  soft(I[268], "Brightness", 0)
  soft(I[268], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[268], "Enabled", true)
  soft(I[268], "Range", 32)
  I[268].Parent = I[267]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "LeftCold.T0" then I[6].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "LeftCold.T1" then I[6].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "RightCold.T0" then I[12].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "RightCold.T1" then I[12].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T0" then I[167].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T1" then I[167].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T0" then I[171].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T1" then I[171].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T0" then I[175].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T1" then I[175].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T0" then I[179].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T1" then I[179].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(15, 7.6, 3.6), Vector3.new(0, 4, -6.4)); cam.FieldOfView = 58 end
  task.delay(0.0000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 173.17 end)
  task.delay(0.0000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(0.4598, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "LeftCold"); if not x then return end; x.CFrame = h.origin * CFrame.new(-1.51, 0.707, -0.68, 1, 0, 0, 0, 1, 0, 0, 0, 1) end)
  task.delay(0.0000, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.537, 0.735, -0.75, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.537, 0.735, -0.75, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "LeftCold.Breath"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.0000, function() local x = find(h, "LeftCold.Breath"); if not x then return end; x.Enabled = true task.delay(0.7, function() local x = find(h, "LeftCold.Breath"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "LeftCold.Glint"); if not x then return end; x.Rate = 19.58 end)
  task.delay(0.0000, function() local x = find(h, "LeftCold.Glint"); if not x then return end; x.Enabled = true task.delay(0.7, function() local x = find(h, "LeftCold.Glint"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "RightCold"); if not x then return end; x.CFrame = h.origin * CFrame.new(1.51, 0.707, -0.68, 1, 0, 0, 0, 1, 0, 0, 0, 1) end)
  task.delay(0.0000, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.537, 0.735, -0.75, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.537, 0.735, -0.75, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "RightCold.Breath"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.0000, function() local x = find(h, "RightCold.Breath"); if not x then return end; x.Enabled = true task.delay(0.7, function() local x = find(h, "RightCold.Breath"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "RightCold.Glint"); if not x then return end; x.Rate = 19.58 end)
  task.delay(0.0000, function() local x = find(h, "RightCold.Glint"); if not x then return end; x.Enabled = true task.delay(0.7, function() local x = find(h, "RightCold.Glint"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "Seed.A.Flake"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0333, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.603, 0.796, -0.865, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.603, 0.796, -0.865, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.0333, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.603, 0.796, -0.865, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.603, 0.796, -0.865, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.0667, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.757, 0.929, -1.027, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.757, 0.929, -1.027, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.0667, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.757, 0.929, -1.027, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.757, 0.929, -1.027, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.0693, function() local x = find(h, "Stand0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.0693, function() local x = find(h, "Stand0"); TweenService:Create(x, TweenInfo.new(0.5115, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(11, 0.05, 11)}):Play() end)
  task.delay(0.0693, function() local x = find(h, "Stand1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.0693, function() local x = find(h, "Stand1"); TweenService:Create(x, TweenInfo.new(0.6667, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.14, 0.05, 8.14)}):Play() end)
  task.delay(0.0693, function() local x = find(h, "Stand2"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.0693, function() local x = find(h, "Stand2"); TweenService:Create(x, TweenInfo.new(0.7342, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12.65, 0.05, 12.65)}):Play() end)
  task.delay(0.1000, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.999, 1.152, -1.178, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.999, 1.152, -1.178, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.1000, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.999, 1.152, -1.178, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.999, 1.152, -1.178, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.1138, function() local x = find(h, "Seed.A.Core"); if not x then return end; x.Rate = 30 end)
  task.delay(0.1138, function() local x = find(h, "Seed.A.Core"); if not x then return end; x.Enabled = true task.delay(0.5416, function() local x = find(h, "Seed.A.Core"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.1333, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.303, 1.438, -1.222, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-2.303, 1.438, -1.222, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.1333, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.303, 1.438, -1.222, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(2.303, 1.438, -1.222, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.1667, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.643, 1.785, -1.126, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-2.643, 1.785, -1.126, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.1667, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.643, 1.785, -1.126, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(2.643, 1.785, -1.126, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.2000, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.918, 2.11, -0.915, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-2.918, 2.11, -0.915, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.2000, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.918, 2.11, -0.915, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(2.918, 2.11, -0.915, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.2333, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.123, 2.405, -0.621, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-3.123, 2.405, -0.621, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.2333, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.123, 2.405, -0.621, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(3.123, 2.405, -0.621, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.2667, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.238, 2.633, -0.329, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-3.238, 2.633, -0.329, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.2667, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.238, 2.633, -0.329, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(3.238, 2.633, -0.329, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.3000, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.284, 2.774, -0.127, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-3.284, 2.774, -0.127, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.3000, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.284, 2.774, -0.127, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(3.284, 2.774, -0.127, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.3333, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.301, 2.864, 0.002, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-3.301, 2.864, 0.002, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.3333, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.301, 2.864, 0.002, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(3.301, 2.864, 0.002, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.3667, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.307, 2.893, 0.079, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-3.307, 2.893, 0.079, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.3667, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.307, 2.893, 0.079, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(3.307, 2.893, 0.079, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4000, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.315, 2.886, 0.246, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-3.315, 2.886, 0.246, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4000, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.315, 2.886, 0.246, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(3.315, 2.886, 0.246, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4333, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.317, 2.847, 0.415, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-3.317, 2.847, 0.415, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4333, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.317, 2.847, 0.414, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(3.317, 2.847, 0.414, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4667, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.318, 2.843, 0.384, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-3.318, 2.843, 0.384, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4667, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.317, 2.843, 0.384, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(3.317, 2.843, 0.384, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5000, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.302, 2.901, 0.023, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-3.302, 2.901, 0.023, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5000, function() local x = find(h, "LeftCold.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.5000, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.302, 2.901, 0.024, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(3.302, 2.901, 0.024, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5000, function() local x = find(h, "RightCold.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.5333, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.154, 2.973, -0.775, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-3.154, 2.973, -0.775, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5333, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.155, 2.973, -0.773, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(3.155, 2.973, -0.773, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5667, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.719, 2.874, -1.739, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-2.719, 2.874, -1.739, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5667, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.725, 2.875, -1.733, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(2.725, 2.875, -1.733, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6000, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.98, 2.572, -2.55, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.98, 2.572, -2.55, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6000, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.992, 2.573, -2.544, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.992, 2.573, -2.544, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6333, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.1, 2.177, -2.993, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.1, 2.177, -2.993, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6333, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.119, 2.178, -2.992, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.119, 2.178, -2.992, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6667, function() local x = find(h, "LeftCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.425, 1.885, -3.086, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-0.425, 1.885, -3.086, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6667, function() local x = find(h, "RightCold"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.446, 1.883, -3.091, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.446, 1.883, -3.091, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6999, function() local x = find(h, "Clap.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6999, function() local x = find(h, "Clap.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6999, function() local x = find(h, "Clap.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6999, function() local x = find(h, "Clap.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(24) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6999, function() local x = find(h, "Clap.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6999, function() local x = find(h, "ClapSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6999, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 1.4 end)
  task.delay(0.6999, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.12 end)
  task.delay(0.6999, function() if h.screen == false then return end; camfx("shake", {amp = 0.35, freq = 28, time = 0.21}) end)
  task.delay(0.7135, function() local x = find(h, "Halo.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7135, function() local x = find(h, "Floor.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7135, function() local x = find(h, "Floor.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7135, function() local x = find(h, "FloorDome"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(0.7135, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.659, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(20, 7.2, 20)}):Play() end)
  task.delay(0.7135, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.659, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3.65, -3.8, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3.65, -3.8, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7200, function() local x = find(h, "LeftCold.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.7200, function() local x = find(h, "RightCold.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.7225, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(0.7270, function() local x = find(h, "Run00"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "Run00"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.6732, 0.8072, -4.9555, -0.312, -0.2136, 0.9258, -0.1779, 0.9703, 0.1639, -0.9333, -0.1136, -0.3407) or CFrame.new(-0.6732, 0.8072, -4.9555, -0.312, -0.2136, 0.9258, -0.1779, 0.9703, 0.1639, -0.9333, -0.1136, -0.3407)}):Play() end)
  task.delay(0.7270, function() local x = find(h, "Run01"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "Run01"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.7498, 0.6329, -5.1566, -0.2401, 0.2136, -0.947, 0.1648, 0.9703, 0.1771, 0.9567, -0.1136, -0.2681) or CFrame.new(0.7498, 0.6329, -5.1566, -0.2401, 0.2136, -0.947, 0.1648, 0.9703, 0.1771, 0.9567, -0.1136, -0.2681)}):Play() end)
  task.delay(0.7270, function() local x = find(h, "Track00"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.7270, function() local x = find(h, "Track00"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.5, 0.05, 4.5)}):Play() end)
  task.delay(0.7270, function() local x = find(h, "Track01"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.7270, function() local x = find(h, "Track01"); TweenService:Create(x, TweenInfo.new(0.2025, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3.33, 0.05, 3.33)}):Play() end)
  task.delay(0.7270, function() local x = find(h, "Track02"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.7270, function() local x = find(h, "Track02"); TweenService:Create(x, TweenInfo.new(0.278, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.175, 0.05, 5.175)}):Play() end)
  task.delay(0.7270, function() local x = find(h, "Spray"); local P = {Vector3.new(0, 0.6, -4.6), Vector3.new(0, 0.6, -10)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.1485, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7270, function() local x = find(h, "Spray.Snow"); if not x then return end; x.Rate = 112.93 end)
  task.delay(0.7270, function() local x = find(h, "Spray.Snow"); if not x then return end; x.Enabled = true task.delay(0.162, function() local x = find(h, "Spray.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7405, function() local x = find(h, "ClapSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7405, function() local x = find(h, "FloorSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(11) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7540, function() local x = find(h, "Run10"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7540, function() local x = find(h, "Run10"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.0336, 0.8699, -5.7215, -0.8711, -0.2493, 0.4231, -0.2819, 0.9593, -0.0152, -0.4021, -0.1325, -0.9059) or CFrame.new(-1.0336, 0.8699, -5.7215, -0.8711, -0.2493, 0.4231, -0.2819, 0.9593, -0.0152, -0.4021, -0.1325, -0.9059)}):Play() end)
  task.delay(0.7540, function() local x = find(h, "Run11"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7540, function() local x = find(h, "Run11"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.9446, 0.7984, -5.9627, 0.9476, 0.2493, 0.1999, -0.2699, 0.9593, 0.0829, -0.1711, -0.1326, 0.9763) or CFrame.new(0.9446, 0.7984, -5.9627, 0.9476, 0.2493, 0.1999, -0.2699, 0.9593, 0.0829, -0.1711, -0.1326, 0.9763)}):Play() end)
  task.delay(0.7675, function() local x = find(h, "Clap.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7810, function() local x = find(h, "Run20"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7810, function() local x = find(h, "Run20"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.3479, 1.0852, -6.3052, -0.2011, -0.2845, 0.9373, -0.2132, 0.9466, 0.2416, -0.9561, -0.1513, -0.251) or CFrame.new(-1.3479, 1.0852, -6.3052, -0.2011, -0.2845, 0.9373, -0.2132, 0.9466, 0.2416, -0.9561, -0.1513, -0.251)}):Play() end)
  task.delay(0.7810, function() local x = find(h, "Run21"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7810, function() local x = find(h, "Run21"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.0643, 1.0568, -6.5111, 0.1092, 0.2845, -0.9524, 0.1248, 0.9466, 0.2971, 0.9862, -0.1513, 0.0679) or CFrame.new(1.0643, 1.0568, -6.5111, 0.1092, 0.2845, -0.9524, 0.1248, 0.9466, 0.2971, 0.9862, -0.1513, 0.0679)}):Play() end)
  task.delay(0.7810, function() local x = find(h, "Track20"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.7810, function() local x = find(h, "Track20"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.7, 0.05, 5.7)}):Play() end)
  task.delay(0.7810, function() local x = find(h, "Track21"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.7810, function() local x = find(h, "Track21"); TweenService:Create(x, TweenInfo.new(0.2065, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.218, 0.05, 4.218)}):Play() end)
  task.delay(0.7810, function() local x = find(h, "Track22"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.7810, function() local x = find(h, "Track22"); TweenService:Create(x, TweenInfo.new(0.294, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(6.555, 0.05, 6.555)}):Play() end)
  task.delay(0.7810, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(0.819, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(0.7945, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.508, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.8080, function() local x = find(h, "Run30"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8080, function() local x = find(h, "Run30"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.3361, 0.9854, -7.4525, 0.3536, -0.3193, -0.8792, 0.2834, 0.9323, -0.2246, 0.8914, -0.1698, 0.4201) or CFrame.new(-1.3361, 0.9854, -7.4525, 0.3536, -0.3193, -0.8792, 0.2834, 0.9323, -0.2246, 0.8914, -0.1698, 0.4201)}):Play() end)
  task.delay(0.8080, function() local x = find(h, "Run31"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8080, function() local x = find(h, "Run31"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.0137, 1.0547, -7.3951, 0.8237, 0.3193, -0.4685, -0.1845, 0.9323, 0.311, 0.5361, -0.1698, 0.8269) or CFrame.new(1.0137, 1.0547, -7.3951, 0.8237, 0.3193, -0.4685, -0.1845, 0.9323, 0.311, 0.5361, -0.1698, 0.8269)}):Play() end)
  task.delay(0.8215, function() local x = find(h, "Halo.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8350, function() local x = find(h, "Run40"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8350, function() local x = find(h, "Run40"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.9627, 1.0713, -8.4258, 0.2404, -0.3535, -0.904, 0.2832, 0.9164, -0.283, 0.9284, -0.188, 0.3204) or CFrame.new(-1.9627, 1.0713, -8.4258, 0.2404, -0.3535, -0.904, 0.2832, 0.9164, -0.283, 0.9284, -0.188, 0.3204)}):Play() end)
  task.delay(0.8350, function() local x = find(h, "Run41"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8350, function() local x = find(h, "Run41"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.7314, 1.3319, -8.3733, 0.6266, 0.3535, -0.6946, -0.0828, 0.9164, 0.3917, 0.775, -0.188, 0.6034) or CFrame.new(1.7314, 1.3319, -8.3733, 0.6266, 0.3535, -0.6946, -0.0828, 0.9164, 0.3917, 0.775, -0.188, 0.6034)}):Play() end)
  task.delay(0.8350, function() local x = find(h, "Track40"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.8350, function() local x = find(h, "Track40"); TweenService:Create(x, TweenInfo.new(0.135, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(6.9, 0.05, 6.9)}):Play() end)
  task.delay(0.8350, function() local x = find(h, "Track41"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.8350, function() local x = find(h, "Track41"); TweenService:Create(x, TweenInfo.new(0.2225, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.106, 0.05, 5.106)}):Play() end)
  task.delay(0.8350, function() local x = find(h, "Track42"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.8350, function() local x = find(h, "Track42"); TweenService:Create(x, TweenInfo.new(0.31, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(7.935, 0.05, 7.935)}):Play() end)
  task.delay(0.8485, function() local x = find(h, "Floor.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8620, function() local x = find(h, "Run50"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8620, function() local x = find(h, "Run50"); TweenService:Create(x, TweenInfo.new(0.143, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.13, 1.3142, -9.0228, 0.7681, -0.3871, -0.5101, 0.4378, 0.8988, -0.0228, 0.4673, -0.2058, 0.8598) or CFrame.new(-2.13, 1.3142, -9.0228, 0.7681, -0.3871, -0.5101, 0.4378, 0.8988, -0.0228, 0.4673, -0.2058, 0.8598)}):Play() end)
  task.delay(0.8620, function() local x = find(h, "Run51"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8620, function() local x = find(h, "Run51"); TweenService:Create(x, TweenInfo.new(0.143, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.1669, 1.3944, -8.6967, 0.0206, 0.3871, 0.9218, -0.2316, 0.8988, -0.3722, -0.9726, -0.2058, 0.1081) or CFrame.new(2.1669, 1.3944, -8.6967, 0.0206, 0.3871, 0.9218, -0.2316, 0.8988, -0.3722, -0.9726, -0.2058, 0.1081)}):Play() end)
  task.delay(0.8755, function() local x = find(h, "Boom.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8755, function() local x = find(h, "Boom.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8755, function() local x = find(h, "Boom.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8755, function() local x = find(h, "Boom.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8755, function() local x = find(h, "Boom.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8755, function() local x = find(h, "BoomSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(34) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8755, function() local x = find(h, "Frost0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.8755, function() local x = find(h, "Frost0"); TweenService:Create(x, TweenInfo.new(0.252, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(25, 0.05, 25)}):Play() end)
  task.delay(0.8755, function() local x = find(h, "Frost1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.8755, function() local x = find(h, "Frost1"); TweenService:Create(x, TweenInfo.new(0.3395, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(18.5, 0.05, 18.5)}):Play() end)
  task.delay(0.8755, function() local x = find(h, "Frost2"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.8755, function() local x = find(h, "Frost2"); TweenService:Create(x, TweenInfo.new(0.427, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12, 0.05, 12)}):Play() end)
  task.delay(0.8755, function() local x = find(h, "Frost3"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.8755, function() local x = find(h, "Frost3"); TweenService:Create(x, TweenInfo.new(0.5145, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(28.75, 0.05, 28.75)}):Play() end)
  task.delay(0.8755, function() local x = find(h, "Crown0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8755, function() local x = find(h, "Crown0"); TweenService:Create(x, TweenInfo.new(0.2345, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.5983, 3.5367, -14.0081, -0.8085, -0.0703, 0.5842, -0.2874, 0.9135, -0.2878, -0.5135, -0.4006, -0.7588) or CFrame.new(-0.5983, 3.5367, -14.0081, -0.8085, -0.0703, 0.5842, -0.2874, 0.9135, -0.2878, -0.5135, -0.4006, -0.7588)}):Play() end)
  task.delay(0.8755, function() local x = find(h, "Crown0Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(0.8755, function() local x = find(h, "Crown0Glow"); TweenService:Create(x, TweenInfo.new(0.2345, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.5983, 3.5367, -14.0081, -0.8085, -0.0703, 0.5842, -0.2874, 0.9135, -0.2878, -0.5135, -0.4006, -0.7588) or CFrame.new(-0.5983, 3.5367, -14.0081, -0.8085, -0.0703, 0.5842, -0.2874, 0.9135, -0.2878, -0.5135, -0.4006, -0.7588)}):Play() end)
  task.delay(0.8755, function() local x = find(h, "Crown3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8755, function() local x = find(h, "Crown3"); TweenService:Create(x, TweenInfo.new(0.2345, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.952, 1.4015, -8.1751, -0.3619, -0.5544, -0.7494, -0.518, 0.788, -0.3328, 0.775, 0.2678, -0.5724) or CFrame.new(-3.952, 1.4015, -8.1751, -0.3619, -0.5544, -0.7494, -0.518, 0.788, -0.3328, 0.775, 0.2678, -0.5724)}):Play() end)
  task.delay(0.8755, function() local x = find(h, "Crown6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8755, function() local x = find(h, "Crown6"); TweenService:Create(x, TweenInfo.new(0.2345, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.7132, 3.4075, -8.4736, 0.7825, 0.3801, 0.4932, -0.2342, 0.9135, -0.3325, -0.5769, 0.1447, 0.8039) or CFrame.new(3.7132, 3.4075, -8.4736, 0.7825, 0.3801, 0.4932, -0.2342, 0.9135, -0.3325, -0.5769, 0.1447, 0.8039)}):Play() end)
  task.delay(0.8755, function() local x = find(h, "Crown6Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(0.8755, function() local x = find(h, "Crown6Glow"); TweenService:Create(x, TweenInfo.new(0.2345, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.7132, 3.4075, -8.4736, 0.7825, 0.3801, 0.4932, -0.2342, 0.9135, -0.3325, -0.5769, 0.1447, 0.8039) or CFrame.new(3.7132, 3.4075, -8.4736, 0.7825, 0.3801, 0.4932, -0.2342, 0.9135, -0.3325, -0.5769, 0.1447, 0.8039)}):Play() end)
  task.delay(0.8755, function() local x = find(h, "Bit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8755, function() local x = find(h, "Bit0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-19.21, 27.45, 3.42); x.AssemblyAngularVelocity = Vector3.new(-5.499, -3.988, 5.969) end)
  task.delay(0.8755, function() local x = find(h, "Bit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8755, function() local x = find(h, "Bit1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(13.21, 27.56, -16.84); x.AssemblyAngularVelocity = Vector3.new(-0.369, -5.734, 6.068) end)
  task.delay(0.8755, function() local x = find(h, "Bit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8755, function() local x = find(h, "Bit2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-5.99, 40.25, -12.94); x.AssemblyAngularVelocity = Vector3.new(-6.378, -6.335, 1.764) end)
  task.delay(0.8755, function() local x = find(h, "Bit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8755, function() local x = find(h, "Bit3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-17.67, 35.17, -13.86); x.AssemblyAngularVelocity = Vector3.new(5.645, -5.571, -6.121) end)
  task.delay(0.8755, function() local x = find(h, "Bit4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8755, function() local x = find(h, "Bit4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(6.25, 24.36, 21.39); x.AssemblyAngularVelocity = Vector3.new(-2.946, 6.507, 3.843) end)
  task.delay(0.8755, function() local x = find(h, "Bit5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8755, function() local x = find(h, "Bit5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-10.58, 27.39, -5.93); x.AssemblyAngularVelocity = Vector3.new(3.962, -1.917, -2.927) end)
  task.delay(0.8755, function() local x = find(h, "Bit6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8755, function() local x = find(h, "Bit6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-0.91, 26.45, -15.46); x.AssemblyAngularVelocity = Vector3.new(0.408, 3.823, -1.266) end)
  task.delay(0.8755, function() local x = find(h, "Bit7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8755, function() local x = find(h, "Bit7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-3.07, 28.16, 15.25); x.AssemblyAngularVelocity = Vector3.new(-3.749, 5.162, -5.003) end)
  task.delay(0.8755, function() local x = find(h, "Bit8"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8755, function() local x = find(h, "Bit8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-8.24, 42, 12.48); x.AssemblyAngularVelocity = Vector3.new(5.928, -2.282, 2.191) end)
  task.delay(0.8755, function() local x = find(h, "Lamp2.L"); if not x then return end; x.Brightness = 2 end)
  task.delay(0.8755, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.18 end)
  task.delay(0.8755, function() if h.screen == false then return end; camfx("shake", {amp = 0.7, freq = 26, time = 0.56}) end)
  task.delay(0.8890, function() local x = find(h, "Wave.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8890, function() local x = find(h, "Wave.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(40) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8890, function() local x = find(h, "WaveDome"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(0.8890, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.711, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(30, 10.8, 30)}):Play() end)
  task.delay(0.8890, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.711, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 5.45, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 5.45, -10, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.8917, function() local x = find(h, "Crown1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8917, function() local x = find(h, "Crown1"); TweenService:Create(x, TweenInfo.new(0.2393, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.3183, 1.6111, -13.3811, 0.2201, -0.4488, -0.8661, 0.5545, 0.788, -0.2674, 0.8025, -0.4214, 0.4223) or CFrame.new(-3.3183, 1.6111, -13.3811, 0.2201, -0.4488, -0.8661, 0.5545, 0.788, -0.2674, 0.8025, -0.4214, 0.4223)}):Play() end)
  task.delay(0.8917, function() local x = find(h, "Crown4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8917, function() local x = find(h, "Crown4"); TweenService:Create(x, TweenInfo.new(0.2393, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.8816, 1.937, -7.0743, 0.5982, -0.103, -0.7947, -0.2592, 0.9135, -0.3135, 0.7583, 0.3935, 0.5197) or CFrame.new(-0.8816, 1.937, -7.0743, 0.5982, -0.103, -0.7947, -0.2592, 0.9135, -0.3135, 0.7583, 0.3935, 0.5197)}):Play() end)
  task.delay(0.8917, function() local x = find(h, "Crown4Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(0.8917, function() local x = find(h, "Crown4Glow"); TweenService:Create(x, TweenInfo.new(0.2393, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.8816, 1.937, -7.0743, 0.5982, -0.103, -0.7947, -0.2592, 0.9135, -0.3135, 0.7583, 0.3935, 0.5197) or CFrame.new(-0.8816, 1.937, -7.0743, 0.5982, -0.103, -0.7947, -0.2592, 0.9135, -0.3135, 0.7583, 0.3935, 0.5197)}):Play() end)
  task.delay(0.8917, function() local x = find(h, "Crown7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8917, function() local x = find(h, "Crown7"); TweenService:Create(x, TweenInfo.new(0.2393, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(4.6168, 1.3047, -10.0393, -0.6197, 0.6157, -0.4867, 0.4843, 0.788, 0.3801, 0.6176, -0.0001, -0.7865) or CFrame.new(4.6168, 1.3047, -10.0393, -0.6197, 0.6157, -0.4867, 0.4843, 0.788, 0.3801, 0.6176, -0.0001, -0.7865)}):Play() end)
  task.delay(0.9025, function() local x = find(h, "Twist0"); local P = {Vector3.new(3.007, 0.4, -8.906), Vector3.new(2.748, 0.644, -8.283), Vector3.new(2.359, 0.889, -7.722), Vector3.new(1.857, 1.133, -7.248), Vector3.new(1.259, 1.378, -6.885), Vector3.new(0.59, 1.622, -6.652), Vector3.new(-0.12, 1.867, -6.562), Vector3.new(-0.842, 2.111, -6.623), Vector3.new(-1.543, 2.356, -6.836), Vector3.new(-2.192, 2.6, -7.195), Vector3.new(-2.758, 2.844, -7.686), Vector3.new(-3.214, 3.089, -8.291), Vector3.new(-3.537, 3.333, -8.986), Vector3.new(-3.711, 3.578, -9.741), Vector3.new(-3.723, 3.822, -10.523), Vector3.new(-3.571, 4.067, -11.3), Vector3.new(-3.257, 4.311, -12.035), Vector3.new(-2.791, 4.556, -12.695), Vector3.new(-2.192, 4.8, -13.25), Vector3.new(-1.483, 5.044, -13.672), Vector3.new(-0.695, 5.289, -13.939), Vector3.new(0.141, 5.533, -14.038), Vector3.new(0.987, 5.778, -13.959), Vector3.new(1.806, 6.022, -13.703), Vector3.new(2.561, 6.267, -13.278), Vector3.new(3.217, 6.511, -12.7), Vector3.new(3.744, 6.756, -11.991), Vector3.new(4.114, 7, -11.18), Vector3.new(4.309, 7.244, -10.301), Vector3.new(4.318, 7.489, -9.393), Vector3.new(4.135, 7.733, -8.495), Vector3.new(3.765, 7.978, -7.647), Vector3.new(3.223, 8.222, -6.888), Vector3.new(2.528, 8.467, -6.253), Vector3.new(1.708, 8.711, -5.772), Vector3.new(0.799, 8.956, -5.47), Vector3.new(-0.162, 9.2, -5.363), Vector3.new(-1.132, 9.444, -5.459), Vector3.new(-2.069, 9.689, -5.758), Vector3.new(-2.931, 9.933, -6.249), Vector3.new(-3.677, 10.178, -6.915), Vector3.new(-4.273, 10.422, -7.728), Vector3.new(-4.691, 10.667, -8.655), Vector3.new(-4.908, 10.911, -9.657), Vector3.new(-4.912, 11.156, -10.69), Vector3.new(-4.698, 11.4, -11.71)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9425, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9025, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.9025, function() local x = find(h, "Twist2"); local P = {Vector3.new(-3.007, 0.4, -11.094), Vector3.new(-2.748, 0.644, -11.717), Vector3.new(-2.359, 0.889, -12.278), Vector3.new(-1.857, 1.133, -12.752), Vector3.new(-1.259, 1.378, -13.115), Vector3.new(-0.59, 1.622, -13.348), Vector3.new(0.12, 1.867, -13.438), Vector3.new(0.842, 2.111, -13.377), Vector3.new(1.543, 2.356, -13.164), Vector3.new(2.192, 2.6, -12.805), Vector3.new(2.758, 2.844, -12.314), Vector3.new(3.214, 3.089, -11.709), Vector3.new(3.537, 3.333, -11.014), Vector3.new(3.711, 3.578, -10.259), Vector3.new(3.723, 3.822, -9.477), Vector3.new(3.571, 4.067, -8.7), Vector3.new(3.257, 4.311, -7.965), Vector3.new(2.791, 4.556, -7.305), Vector3.new(2.192, 4.8, -6.75), Vector3.new(1.483, 5.044, -6.328), Vector3.new(0.695, 5.289, -6.061), Vector3.new(-0.141, 5.533, -5.962), Vector3.new(-0.987, 5.778, -6.041), Vector3.new(-1.806, 6.022, -6.297), Vector3.new(-2.561, 6.267, -6.722), Vector3.new(-3.217, 6.511, -7.3), Vector3.new(-3.744, 6.756, -8.009), Vector3.new(-4.114, 7, -8.82), Vector3.new(-4.309, 7.244, -9.699), Vector3.new(-4.318, 7.489, -10.607), Vector3.new(-4.135, 7.733, -11.505), Vector3.new(-3.765, 7.978, -12.353), Vector3.new(-3.223, 8.222, -13.112), Vector3.new(-2.528, 8.467, -13.747), Vector3.new(-1.708, 8.711, -14.228), Vector3.new(-0.799, 8.956, -14.53), Vector3.new(0.162, 9.2, -14.637), Vector3.new(1.132, 9.444, -14.541), Vector3.new(2.069, 9.689, -14.242), Vector3.new(2.931, 9.933, -13.751), Vector3.new(3.677, 10.178, -13.085), Vector3.new(4.273, 10.422, -12.272), Vector3.new(4.691, 10.667, -11.345), Vector3.new(4.908, 10.911, -10.343), Vector3.new(4.912, 11.156, -9.31), Vector3.new(4.698, 11.4, -8.29)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9425, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9025, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.9079, function() local x = find(h, "Crown2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9079, function() local x = find(h, "Crown2"); TweenService:Create(x, TweenInfo.new(0.2441, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.7573, 2.8839, -10.8072, 0.8893, -0.3952, 0.2302, 0.3542, 0.9135, 0.2, -0.2893, -0.0963, 0.9524) or CFrame.new(-3.7573, 2.8839, -10.8072, 0.8893, -0.3952, 0.2302, 0.3542, 0.9135, 0.2, -0.2893, -0.0963, 0.9524)}):Play() end)
  task.delay(0.9079, function() local x = find(h, "Crown2Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(0.9079, function() local x = find(h, "Crown2Glow"); TweenService:Create(x, TweenInfo.new(0.2441, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.7573, 2.8839, -10.8072, 0.8893, -0.3952, 0.2302, 0.3542, 0.9135, 0.2, -0.2893, -0.0963, 0.9524) or CFrame.new(-3.7573, 2.8839, -10.8072, 0.8893, -0.3952, 0.2302, 0.3542, 0.9135, 0.2, -0.2893, -0.0963, 0.9524)}):Play() end)
  task.delay(0.9079, function() local x = find(h, "Crown5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9079, function() local x = find(h, "Crown5"); TweenService:Create(x, TweenInfo.new(0.2441, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.7467, 0.9148, -6.3615, 0.9596, 0.2789, -0.0367, -0.2505, 0.788, -0.5624, -0.1279, 0.5489, 0.826) or CFrame.new(1.7467, 0.9148, -6.3615, 0.9596, 0.2789, -0.0367, -0.2505, 0.788, -0.5624, -0.1279, 0.5489, 0.826)}):Play() end)
  task.delay(0.9079, function() local x = find(h, "Crown8"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9079, function() local x = find(h, "Crown8"); TweenService:Create(x, TweenInfo.new(0.2441, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.9345, 3.1145, -13.3376, 0.6311, 0.2143, -0.7455, 0.1406, 0.9135, 0.3816, 0.7629, -0.3457, 0.5464) or CFrame.new(1.9345, 3.1145, -13.3376, 0.6311, 0.2143, -0.7455, 0.1406, 0.9135, 0.3816, 0.7629, -0.3457, 0.5464)}):Play() end)
  task.delay(0.9079, function() local x = find(h, "Crown8Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(0.9079, function() local x = find(h, "Crown8Glow"); TweenService:Create(x, TweenInfo.new(0.2441, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.9345, 3.1145, -13.3376, 0.6311, 0.2143, -0.7455, 0.1406, 0.9135, 0.3816, 0.7629, -0.3457, 0.5464) or CFrame.new(1.9345, 3.1145, -13.3376, 0.6311, 0.2143, -0.7455, 0.1406, 0.9135, 0.3816, 0.7629, -0.3457, 0.5464)}):Play() end)
  task.delay(0.9160, function() local x = find(h, "BoomSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(34) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9160, function() local x = find(h, "WaveSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9160, function() local x = find(h, "Rim0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9160, function() local x = find(h, "Rim0"); TweenService:Create(x, TweenInfo.new(0.264, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.1729, 1.0122, -9.5922, 0.5682, 0, 0.8229, 0, 1, 0, -0.8229, 0, 0.5682) or CFrame.new(0.1729, 1.0122, -9.5922, 0.5682, 0, 0.8229, 0, 1, 0, -0.8229, 0, 0.5682)}):Play() end)
  task.delay(0.9205, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(0.9430, function() local x = find(h, "Boom.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9430, function() local x = find(h, "Spear0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9430, function() local x = find(h, "Spear0"); TweenService:Create(x, TweenInfo.new(0.272, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.5403, 5.1187, -14.0489, 0.89, -0.0535, 0.4527, -0.0196, 0.9877, 0.1552, -0.4555, -0.147, 0.878) or CFrame.new(-1.5403, 5.1187, -14.0489, 0.89, -0.0535, 0.4527, -0.0196, 0.9877, 0.1552, -0.4555, -0.147, 0.878)}):Play() end)
  task.delay(0.9430, function() local x = find(h, "Spear0Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(0.9430, function() local x = find(h, "Spear0Glow"); TweenService:Create(x, TweenInfo.new(0.272, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.5403, 5.1187, -14.0489, 0.89, -0.0535, 0.4527, -0.0196, 0.9877, 0.1552, -0.4555, -0.147, 0.878) or CFrame.new(-1.5403, 5.1187, -14.0489, 0.89, -0.0535, 0.4527, -0.0196, 0.9877, 0.1552, -0.4555, -0.147, 0.878)}):Play() end)
  task.delay(0.9565, function() local x = find(h, "Lamp2.L"); TweenService:Create(x, TweenInfo.new(2.271, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(0.9700, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.9700, function() local x = find(h, "Twist1"); local P = {Vector3.new(-1.094, 0.4, -6.993), Vector3.new(-1.717, 0.644, -7.252), Vector3.new(-2.278, 0.889, -7.641), Vector3.new(-2.752, 1.133, -8.143), Vector3.new(-3.115, 1.378, -8.741), Vector3.new(-3.348, 1.622, -9.41), Vector3.new(-3.438, 1.867, -10.12), Vector3.new(-3.377, 2.111, -10.842), Vector3.new(-3.164, 2.356, -11.543), Vector3.new(-2.805, 2.6, -12.192), Vector3.new(-2.314, 2.844, -12.758), Vector3.new(-1.709, 3.089, -13.214), Vector3.new(-1.014, 3.333, -13.537), Vector3.new(-0.259, 3.578, -13.711), Vector3.new(0.523, 3.822, -13.723), Vector3.new(1.3, 4.067, -13.571), Vector3.new(2.035, 4.311, -13.257), Vector3.new(2.695, 4.556, -12.791), Vector3.new(3.25, 4.8, -12.192), Vector3.new(3.672, 5.044, -11.483), Vector3.new(3.939, 5.289, -10.695), Vector3.new(4.038, 5.533, -9.859), Vector3.new(3.959, 5.778, -9.013), Vector3.new(3.703, 6.022, -8.194), Vector3.new(3.278, 6.267, -7.439), Vector3.new(2.7, 6.511, -6.783), Vector3.new(1.991, 6.756, -6.256), Vector3.new(1.18, 7, -5.886), Vector3.new(0.301, 7.244, -5.691), Vector3.new(-0.607, 7.489, -5.682), Vector3.new(-1.505, 7.733, -5.865), Vector3.new(-2.353, 7.978, -6.235), Vector3.new(-3.112, 8.222, -6.777), Vector3.new(-3.747, 8.467, -7.472), Vector3.new(-4.228, 8.711, -8.292), Vector3.new(-4.53, 8.956, -9.201), Vector3.new(-4.637, 9.2, -10.162), Vector3.new(-4.541, 9.444, -11.132), Vector3.new(-4.242, 9.689, -12.069), Vector3.new(-3.751, 9.933, -12.931), Vector3.new(-3.085, 10.178, -13.677), Vector3.new(-2.272, 10.422, -14.273), Vector3.new(-1.345, 10.667, -14.691), Vector3.new(-0.343, 10.911, -14.908), Vector3.new(0.69, 11.156, -14.912), Vector3.new(1.71, 11.4, -14.698)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9625, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9700, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.9700, function() local x = find(h, "Twist3"); local P = {Vector3.new(1.094, 0.4, -13.007), Vector3.new(1.717, 0.644, -12.748), Vector3.new(2.278, 0.889, -12.359), Vector3.new(2.752, 1.133, -11.857), Vector3.new(3.115, 1.378, -11.259), Vector3.new(3.348, 1.622, -10.59), Vector3.new(3.438, 1.867, -9.88), Vector3.new(3.377, 2.111, -9.158), Vector3.new(3.164, 2.356, -8.457), Vector3.new(2.805, 2.6, -7.808), Vector3.new(2.314, 2.844, -7.242), Vector3.new(1.709, 3.089, -6.786), Vector3.new(1.014, 3.333, -6.463), Vector3.new(0.259, 3.578, -6.289), Vector3.new(-0.523, 3.822, -6.277), Vector3.new(-1.3, 4.067, -6.429), Vector3.new(-2.035, 4.311, -6.743), Vector3.new(-2.695, 4.556, -7.209), Vector3.new(-3.25, 4.8, -7.808), Vector3.new(-3.672, 5.044, -8.517), Vector3.new(-3.939, 5.289, -9.305), Vector3.new(-4.038, 5.533, -10.141), Vector3.new(-3.959, 5.778, -10.987), Vector3.new(-3.703, 6.022, -11.806), Vector3.new(-3.278, 6.267, -12.561), Vector3.new(-2.7, 6.511, -13.217), Vector3.new(-1.991, 6.756, -13.744), Vector3.new(-1.18, 7, -14.114), Vector3.new(-0.301, 7.244, -14.309), Vector3.new(0.607, 7.489, -14.318), Vector3.new(1.505, 7.733, -14.135), Vector3.new(2.353, 7.978, -13.765), Vector3.new(3.112, 8.222, -13.223), Vector3.new(3.747, 8.467, -12.528), Vector3.new(4.228, 8.711, -11.708), Vector3.new(4.53, 8.956, -10.799), Vector3.new(4.637, 9.2, -9.838), Vector3.new(4.541, 9.444, -8.868), Vector3.new(4.242, 9.689, -7.931), Vector3.new(3.751, 9.933, -7.069), Vector3.new(3.085, 10.178, -6.323), Vector3.new(2.272, 10.422, -5.727), Vector3.new(1.345, 10.667, -5.309), Vector3.new(0.343, 10.911, -5.092), Vector3.new(-0.69, 11.156, -5.088), Vector3.new(-1.71, 11.4, -5.302)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9625, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9700, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.0224, function() local x = find(h, "Spear1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0224, function() local x = find(h, "Spear1"); TweenService:Create(x, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.0166, 3.7556, -13.8804, -0.9835, 0.18, -0.0184, 0.1793, 0.9563, -0.2309, -0.024, -0.2304, -0.9728) or CFrame.new(3.0166, 3.7556, -13.8804, -0.9835, 0.18, -0.0184, 0.1793, 0.9563, -0.2309, -0.024, -0.2304, -0.9728)}):Play() end)
  task.delay(1.0224, function() local x = find(h, "Spear1Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(1.0224, function() local x = find(h, "Spear1Glow"); TweenService:Create(x, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.0166, 3.7556, -13.8804, -0.9835, 0.18, -0.0184, 0.1793, 0.9563, -0.2309, -0.024, -0.2304, -0.9728) or CFrame.new(3.0166, 3.7556, -13.8804, -0.9835, 0.18, -0.0184, 0.1793, 0.9563, -0.2309, -0.024, -0.2304, -0.9728)}):Play() end)
  task.delay(1.0399, function() local x = find(h, "Wave.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1099, function() local x = find(h, "Cold.Fog"); if not x then return end; x.Rate = 12.05 end)
  task.delay(1.1099, function() local x = find(h, "Cold.Fog"); if not x then return end; x.Enabled = true task.delay(2.625, function() local x = find(h, "Cold.Fog"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2674, function() local x = find(h, "Rim1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2674, function() local x = find(h, "Rim1"); TweenService:Create(x, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.1092, 0.4982, -9.6268, 0.9908, 0, 0.135, 0, 1, 0, -0.135, 0, 0.9908) or CFrame.new(0.1092, 0.4982, -9.6268, 0.9908, 0, 0.135, 0, 1, 0, -0.135, 0, 0.9908)}):Play() end)
  task.delay(1.2674, function() local x = find(h, "After.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2674, function() local x = find(h, "After.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2849, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Rate = 25.6 end)
  task.delay(1.2849, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = true task.delay(2.625, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2849, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Rate = 6.4 end)
  task.delay(1.2849, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = true task.delay(2.625, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3024, function() local x = find(h, "AfterSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4599, function() local x = find(h, "Shine.Star"); if not x then return end; x.Rate = 9.79 end)
  task.delay(1.4599, function() local x = find(h, "Shine.Star"); if not x then return end; x.Enabled = true task.delay(1.75, function() local x = find(h, "Shine.Star"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.8449, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.8449, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9324, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9324, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9617, function() local x = find(h, "Stand0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.9617, function() local x = find(h, "Stand1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.9617, function() local x = find(h, "Stand2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.8017, function() local x = find(h, "BreakRun.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9417, function() local x = find(h, "Break.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9767, function() local x = find(h, "Run00"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.9767, function() local x = find(h, "Run01"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.0117, function() local x = find(h, "Run10"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.0117, function() local x = find(h, "Run11"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.0467, function() local x = find(h, "Run20"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.0467, function() local x = find(h, "Run21"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.0467, function() local x = find(h, "BreakRun.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0467, function() local x = find(h, "BreakRun.Powder"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0817, function() local x = find(h, "Run30"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.0817, function() local x = find(h, "Run31"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1167, function() local x = find(h, "Run40"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1167, function() local x = find(h, "Run41"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1517, function() local x = find(h, "Run50"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1517, function() local x = find(h, "Run51"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1779, function() local x = find(h, "BreakRunBit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.1779, function() local x = find(h, "BreakRunBit1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(10.78, 13.15, 3.86); x.AssemblyAngularVelocity = Vector3.new(1.884, -2.916, 6.302) end)
  task.delay(3.1867, function() local x = find(h, "Crown0"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1867, function() local x = find(h, "Crown0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1867, function() local x = find(h, "Crown3"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1867, function() local x = find(h, "Crown6"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1867, function() local x = find(h, "Crown6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.1867, function() local x = find(h, "Break.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(64) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1867, function() local x = find(h, "Break.Powder"); if x then if x:IsA("ParticleEmitter") then x:Emit(21) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1867, function() local x = find(h, "Last.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1867, function() local x = find(h, "Last.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1867, function() local x = find(h, "Crack.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1867, function() local x = find(h, "Crack.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1867, function() local x = find(h, "Crack.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1867, function() local x = find(h, "Crack.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1867, function() local x = find(h, "CrackSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1867, function() if h.screen == false then return end; camfx("shake", {amp = 0.2, freq = 24, time = 0.28}) end)
  task.delay(3.2217, function() local x = find(h, "Crown1"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.2217, function() local x = find(h, "Crown4"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.2217, function() local x = find(h, "Crown4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.2217, function() local x = find(h, "Crown7"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.2217, function() local x = find(h, "LastSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2392, function() local x = find(h, "CrackSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2567, function() local x = find(h, "Crown2"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.2567, function() local x = find(h, "Crown2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.2567, function() local x = find(h, "Crown5"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.2567, function() local x = find(h, "Crown8"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.2567, function() local x = find(h, "Crown8Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.2567, function() local x = find(h, "Spear0"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.2567, function() local x = find(h, "Spear0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.2742, function() local x = find(h, "Rim0"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.2742, function() local x = find(h, "Crack.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3267, function() local x = find(h, "Spear1"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.3267, function() local x = find(h, "Spear1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.3617, function() local x = find(h, "Rim1"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.5367, function() local x = find(h, "Track00"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.5367, function() local x = find(h, "Track01"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.5367, function() local x = find(h, "Track02"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.5367, function() local x = find(h, "Track20"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.5367, function() local x = find(h, "Track21"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.5367, function() local x = find(h, "Track22"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.5367, function() local x = find(h, "Track40"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.5367, function() local x = find(h, "Track41"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.5367, function() local x = find(h, "Track42"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.5526, function() local x = find(h, "BreakRunBit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.5526, function() local x = find(h, "BreakRunBit2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(1.08, 19.63, 7.2); x.AssemblyAngularVelocity = Vector3.new(-2.732, 1.245, -5.729) end)
  task.delay(3.5725, function() local x = find(h, "Bit7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0351, 0.0472, 0.0324)}):Play() end)
  task.delay(3.6046, function() local x = find(h, "Bit5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0395, 0.0635, 0.0358)}):Play() end)
  task.delay(3.6856, function() local x = find(h, "BreakBit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.6856, function() local x = find(h, "BreakBit0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(7.97, 16.89, -10.03); x.AssemblyAngularVelocity = Vector3.new(-1.487, 3.114, 6.909) end)
  task.delay(3.6943, function() local x = find(h, "BreakBit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.6943, function() local x = find(h, "BreakBit2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(1.98, 22.06, 16.5); x.AssemblyAngularVelocity = Vector3.new(3.004, -0.539, 0.424) end)
  task.delay(3.6968, function() local x = find(h, "Bit3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0317, 0.0492, 0.0244)}):Play() end)
  task.delay(3.7330, function() local x = find(h, "Bit2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0308, 0.0495, 0.0279)}):Play() end)
  task.delay(3.8240, function() local x = find(h, "Bit4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0426, 0.0574, 0.0394)}):Play() end)
  task.delay(3.8497, function() local x = find(h, "BreakBit5"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.8497, function() local x = find(h, "BreakBit5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(7.5, 24.09, 5.74); x.AssemblyAngularVelocity = Vector3.new(-1.076, 3.029, -6.536) end)
  task.delay(3.8854, function() local x = find(h, "BreakBit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.8854, function() local x = find(h, "BreakBit3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.71, 15.19, -1.95); x.AssemblyAngularVelocity = Vector3.new(2.787, -4.663, 5.696) end)
  task.delay(3.9304, function() local x = find(h, "BreakBit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.9304, function() local x = find(h, "BreakBit1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(2.03, 10.38, -12.44); x.AssemblyAngularVelocity = Vector3.new(-2.441, -5.073, 0.143) end)
  task.delay(4.0963, function() local x = find(h, "Bit8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0391, 0.063, 0.0355)}):Play() end)
  task.delay(4.1170, function() local x = find(h, "Bit0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0249, 0.0387, 0.0191)}):Play() end)
  task.delay(4.1359, function() local x = find(h, "BreakRunBit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.1359, function() local x = find(h, "BreakRunBit3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(6.75, 10.27, -2.28); x.AssemblyAngularVelocity = Vector3.new(-2.333, 5.647, 1.679) end)
  task.delay(4.1425, function() local x = find(h, "Bit1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0437, 0.0589, 0.0404)}):Play() end)
  task.delay(4.1492, function() local x = find(h, "Frost0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.1492, function() local x = find(h, "Frost1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.1492, function() local x = find(h, "Frost2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.1492, function() local x = find(h, "Frost3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.1693, function() local x = find(h, "BreakRunBit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.1693, function() local x = find(h, "BreakRunBit0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(9.65, 21.68, 1.23); x.AssemblyAngularVelocity = Vector3.new(-1.201, 0.535, 2.542) end)
  task.delay(4.2281, function() local x = find(h, "Bit6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0418, 0.065, 0.0322)}):Play() end)
  task.delay(4.4351, function() local x = find(h, "BreakBit8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0308, 0.0479, 0.0237)}):Play() end)
  task.delay(4.4370, function() local x = find(h, "BreakBit6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0387, 0.0521, 0.0358)}):Play() end)
  task.delay(4.4593, function() local x = find(h, "BreakRunBit0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0297, 0.0478, 0.0269)}):Play() end)
  task.delay(4.4652, function() local x = find(h, "BreakBit12"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0318, 0.0429, 0.0294)}):Play() end)
  task.delay(4.5090, function() local x = find(h, "BreakBit8"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.5090, function() local x = find(h, "BreakBit8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-13.04, 10.29, -0.75); x.AssemblyAngularVelocity = Vector3.new(0.809, -5.019, -6.189) end)
  task.delay(4.5384, function() local x = find(h, "BreakRunBit3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0243, 0.0391, 0.022)}):Play() end)
  task.delay(4.5994, function() local x = find(h, "BreakBit3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0726, 0.0978, 0.0671)}):Play() end)
  task.delay(4.6330, function() local x = find(h, "BreakBit7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0388, 0.0624, 0.0351)}):Play() end)
  task.delay(4.6495, function() local x = find(h, "BreakBit10"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.6495, function() local x = find(h, "BreakBit10"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-11.95, 14.96, 2.49); x.AssemblyAngularVelocity = Vector3.new(1.979, -4.015, 5.677) end)
  task.delay(4.6652, function() local x = find(h, "BreakBit5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0343, 0.0533, 0.0264)}):Play() end)
  task.delay(4.6722, function() local x = find(h, "BreakBit11"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0552, 0.0858, 0.0425)}):Play() end)
  task.delay(4.7361, function() local x = find(h, "BreakRunBit1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0258, 0.0401, 0.0199)}):Play() end)
  task.delay(4.7547, function() local x = find(h, "BreakBit2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0531, 0.0825, 0.0409)}):Play() end)
  task.delay(4.7800, function() local x = find(h, "BreakBit9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0382, 0.0515, 0.0353)}):Play() end)
  task.delay(4.8222, function() local x = find(h, "BreakBit11"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.8222, function() local x = find(h, "BreakBit11"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(10.08, 24.74, 3.46); x.AssemblyAngularVelocity = Vector3.new(1.543, -2.938, 6.751) end)
  task.delay(4.9402, function() local x = find(h, "BreakRunBit2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0213, 0.0287, 0.0197)}):Play() end)
  task.delay(4.9557, function() local x = find(h, "BreakBit13"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0542, 0.0872, 0.0491)}):Play() end)
  task.delay(5.0411, function() local x = find(h, "BreakBit12"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.0411, function() local x = find(h, "BreakBit12"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-0.81, 11.18, -9.05); x.AssemblyAngularVelocity = Vector3.new(-3.011, -1.775, 6.078) end)
  task.delay(5.0471, function() local x = find(h, "BreakBit4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0601, 0.0967, 0.0545)}):Play() end)
  task.delay(5.0763, function() local x = find(h, "BreakBit0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.074, 0.0997, 0.0684)}):Play() end)
  task.delay(5.0858, function() local x = find(h, "BreakBit10"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.026, 0.0419, 0.0236)}):Play() end)
  task.delay(5.1108, function() local x = find(h, "BreakBit1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0463, 0.0745, 0.042)}):Play() end)
  task.delay(5.1528, function() local x = find(h, "BreakBit9"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.1528, function() local x = find(h, "BreakBit9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-12.91, 22.8, -0.06); x.AssemblyAngularVelocity = Vector3.new(2.925, -3.398, -1.075) end)
  task.delay(5.2058, function() local x = find(h, "BreakBit13"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.2058, function() local x = find(h, "BreakBit13"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-7.51, 25.35, 13.56); x.AssemblyAngularVelocity = Vector3.new(2.690, -6.637, 2.222) end)
  task.delay(5.3649, function() local x = find(h, "BreakBit6"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.3649, function() local x = find(h, "BreakBit6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-7.37, 16.17, 4.87); x.AssemblyAngularVelocity = Vector3.new(-6.379, 6.842, -4.867) end)
  task.delay(5.4617, function() local x = find(h, "Bit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.4617, function() local x = find(h, "Bit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.4617, function() local x = find(h, "Bit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.4617, function() local x = find(h, "Bit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.4617, function() local x = find(h, "Bit4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.4617, function() local x = find(h, "Bit5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.4617, function() local x = find(h, "Bit6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.4617, function() local x = find(h, "Bit7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.4617, function() local x = find(h, "Bit8"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.9034, function() local x = find(h, "BreakBit7"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.9034, function() local x = find(h, "BreakBit7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(8.41, 21.29, 11.88); x.AssemblyAngularVelocity = Vector3.new(-0.380, -3.832, 2.246) end)
  task.delay(6.1293, function() local x = find(h, "BreakBit4"); if not x then return end; x.Transparency = 0 end)
  task.delay(6.1293, function() local x = find(h, "BreakBit4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-11.7, 19.97, 3.17); x.AssemblyAngularVelocity = Vector3.new(-5.929, 4.474, 3.155) end)
  task.delay(6.2492, function() local x = find(h, "BreakRunBit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2492, function() local x = find(h, "BreakRunBit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2492, function() local x = find(h, "BreakRunBit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2492, function() local x = find(h, "BreakRunBit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3367, function() local x = find(h, "BreakBit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3367, function() local x = find(h, "BreakBit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3367, function() local x = find(h, "BreakBit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3367, function() local x = find(h, "BreakBit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3367, function() local x = find(h, "BreakBit4"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3367, function() local x = find(h, "BreakBit5"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3367, function() local x = find(h, "BreakBit6"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3367, function() local x = find(h, "BreakBit7"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3367, function() local x = find(h, "BreakBit8"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3367, function() local x = find(h, "BreakBit9"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3367, function() local x = find(h, "BreakBit10"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3367, function() local x = find(h, "BreakBit11"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3367, function() local x = find(h, "BreakBit12"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3367, function() local x = find(h, "BreakBit13"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.64 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M