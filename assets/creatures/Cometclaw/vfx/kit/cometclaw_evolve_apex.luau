-- EvolveGrownToApex: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "EvolveGrownToApex", DURATION = 8.6}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:cc_flake", "sim:cc_frost", "sim:cc_frost__em", "sim:cc_ice", "sim:cc_ice__em", "sim:cc_sign", "sim:cc_sign__em", "sim:cc_splinter_2x2", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_paint_4x4", "sim:smoke_cel_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle", "sim:stone_cel", "sim:stone_cel__em"}, meshes = {"sim:cc_chunk_0", "sim:cc_chunk_1", "sim:cc_chunk_2", "sim:cc_comet", "sim:cc_spike_0", "sim:cc_spike_1", "sim:cc_spike_2", "sim:cc_spike_3", "sim:cc_wall_0", "sim:cc_wall_1", "sim:crater_rim", "sim:dome", "sim:plane"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[EvolveGrownToApex] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[EvolveGrownToApex] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[EvolveGrownToApex] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[EvolveGrownToApex] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[EvolveGrownToApex] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = Instance.new("Part"); I[1].Name = "Sky"
  I[1]:SetAttribute("SimPath", "Sky")
  soft(I[1], "CFrame", CFrame.new(-8, 17, -7, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(1, 1, 1))
  soft(I[1], "Transparency", 1)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("Attachment"); I[2].Name = "A"
  I[2]:SetAttribute("SimPath", "Sky.A")
  soft(I[2], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[2].Parent = I[1]
  I[3] = Instance.new("ParticleEmitter"); I[3].Name = "Point"
  I[3]:SetAttribute("SimPath", "Sky.A.Point")
  soft(I[3], "Brightness", 4)
  soft(I[3], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[3], "Enabled", true)
  soft(I[3], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[3], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[3], "FlipbookStartRandom", true)
  soft(I[3], "Lifetime", NumberRange.new(0.9, 0.9))
  soft(I[3], "LightEmission", 1)
  soft(I[3], "LightInfluence", 0)
  soft(I[3], "Rate", 0)
  soft(I[3], "RotSpeed", NumberRange.new(60, 60))
  soft(I[3], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.4, 3.5, 0), NumberSequenceKeypoint.new(0.6, 2, 0), NumberSequenceKeypoint.new(1, 6, 0)}))
  soft(I[3], "Speed", NumberRange.new(0, 0))
  I[3].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[3], "ZOffset", 4)
  I[3].Rate = 0
  I[3].Parent = I[2]
  I[4] = meshPart(assets, "sim:plane"); I[4].Name = "Stand0"
  I[4]:SetAttribute("SimPath", "Stand0")
  soft(I[4], "CFrame", CFrame.new(0, 0.22, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[4], "Size", Vector3.new(1.68, 0.05, 1.68))
  soft(I[4], "Color", Color3.new(1, 1, 1))
  soft(I[4], "Material", Enum.Material.SmoothPlastic)
  soft(I[4], "Transparency", 1)
  pcall(function() I[4].DoubleSided = true end)
  I[4].Anchored = true; I[4].CanCollide = false; I[4].CanQuery = false; I[4].CanTouch = false; I[4].CastShadow = false
  I[4].Parent = folder
  I[5] = Instance.new("SurfaceAppearance"); I[5].Name = "Look"
  I[5]:SetAttribute("SimPath", "Stand0.Look")
  soft(I[5], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[5], "Color", Color3.new(0.16, 0.68, 1))
  I[5].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[5], tex(assets, "sim:cc_frost__em"))
  soft(I[5], "EmissiveStrength", 1.6)
  soft(I[5], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[5].Parent = I[4]
  I[6] = meshPart(assets, "sim:plane"); I[6].Name = "Stand1"
  I[6]:SetAttribute("SimPath", "Stand1")
  soft(I[6], "CFrame", CFrame.new(0, 0.245, 0, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[6], "Size", Vector3.new(1.2432, 0.05, 1.2432))
  soft(I[6], "Color", Color3.new(1, 1, 1))
  soft(I[6], "Material", Enum.Material.SmoothPlastic)
  soft(I[6], "Transparency", 1)
  pcall(function() I[6].DoubleSided = true end)
  I[6].Anchored = true; I[6].CanCollide = false; I[6].CanQuery = false; I[6].CanTouch = false; I[6].CastShadow = false
  I[6].Parent = folder
  I[7] = Instance.new("SurfaceAppearance"); I[7].Name = "Look"
  I[7]:SetAttribute("SimPath", "Stand1.Look")
  soft(I[7], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[7], "Color", Color3.new(0.68, 0.93, 1))
  I[7].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[7], tex(assets, "sim:cc_frost__em"))
  soft(I[7], "EmissiveStrength", 2.1)
  soft(I[7], "EmissiveTint", Color3.new(0.68, 0.93, 1))
  I[7].Parent = I[6]
  I[8] = meshPart(assets, "sim:plane"); I[8].Name = "Stand2"
  I[8]:SetAttribute("SimPath", "Stand2")
  soft(I[8], "CFrame", CFrame.new(0, 0.27, 0, -0.6947, 0, 0.7193, 0, 1, 0, -0.7193, 0, -0.6947))
  soft(I[8], "Size", Vector3.new(1.932, 0.05, 1.932))
  soft(I[8], "Color", Color3.new(1, 1, 1))
  soft(I[8], "Material", Enum.Material.SmoothPlastic)
  soft(I[8], "Transparency", 1)
  pcall(function() I[8].DoubleSided = true end)
  I[8].Anchored = true; I[8].CanCollide = false; I[8].CanQuery = false; I[8].CanTouch = false; I[8].CastShadow = false
  I[8].Parent = folder
  I[9] = Instance.new("SurfaceAppearance"); I[9].Name = "Look"
  I[9]:SetAttribute("SimPath", "Stand2.Look")
  soft(I[9], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[9], "Color", Color3.new(0.05, 0.3, 1))
  I[9].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[9], tex(assets, "sim:glow_falloff__em"))
  soft(I[9], "EmissiveStrength", 1.5)
  soft(I[9], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[9].Parent = I[8]
  I[10] = Instance.new("Part"); I[10].Name = "Brace"
  I[10]:SetAttribute("SimPath", "Brace")
  soft(I[10], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[10], "Size", Vector3.new(13, 13, 13))
  soft(I[10], "Transparency", 1)
  soft(I[10], "Shape", Enum.PartType.Ball)
  I[10].Anchored = true; I[10].CanCollide = false; I[10].CanQuery = false; I[10].CanTouch = false; I[10].CastShadow = false
  I[10].Parent = folder
  I[11] = Instance.new("ParticleEmitter"); I[11].Name = "Pull"
  I[11]:SetAttribute("SimPath", "Brace.Pull")
  soft(I[11], "Brightness", 4)
  soft(I[11], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[11], "Enabled", true)
  soft(I[11], "Lifetime", NumberRange.new(0.14, 0.2))
  soft(I[11], "LightEmission", 1)
  soft(I[11], "LightInfluence", 0)
  soft(I[11], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[11], "Rate", 0)
  soft(I[11], "Rotation", NumberRange.new(90, 90))
  soft(I[11], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[11], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[11], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[11], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[11], "Speed", NumberRange.new(26, 35.1))
  soft(I[11], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[11].Texture = tex(assets, "sim:spark_needle")
  I[11].Rate = 0
  I[11].Parent = I[10]
  I[12] = meshPart(assets, "sim:cc_comet"); I[12].Name = "Comet"
  I[12]:SetAttribute("SimPath", "Comet")
  soft(I[12], "CFrame", CFrame.new(-8, 17, -7, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[12], "Size", Vector3.new(4.7525, 4.0667, 4.4734))
  soft(I[12], "Color", Color3.new(1, 1, 1))
  soft(I[12], "Material", Enum.Material.SmoothPlastic)
  soft(I[12], "Transparency", 1)
  pcall(function() I[12].DoubleSided = true end)
  I[12].Anchored = true; I[12].CanCollide = false; I[12].CanQuery = false; I[12].CanTouch = false; I[12].CastShadow = false
  I[12].Parent = folder
  I[13] = Instance.new("SurfaceAppearance"); I[13].Name = "Look"
  I[13]:SetAttribute("SimPath", "Comet.Look")
  soft(I[13], "Color", Color3.new(0.86, 0.93, 1))
  I[13].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[13], tex(assets, "sim:cc_ice__em"))
  soft(I[13], "EmissiveStrength", 0.6)
  soft(I[13], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[13].Parent = I[12]
  I[14] = Instance.new("Attachment"); I[14].Name = "T0"
  I[14]:SetAttribute("SimPath", "Comet.T0")
  soft(I[14], "CFrame", CFrame.new(0, 2.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[14].Parent = I[12]
  I[15] = Instance.new("Attachment"); I[15].Name = "T1"
  I[15]:SetAttribute("SimPath", "Comet.T1")
  soft(I[15], "CFrame", CFrame.new(0, -2.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[15].Parent = I[12]
  I[16] = Instance.new("Trail"); I[16].Name = "Trail"
  I[16]:SetAttribute("SimPath", "Comet.Trail")
  soft(I[16], "Brightness", 5)
  soft(I[16], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[16], "Enabled", true)
  soft(I[16], "FaceCamera", true)
  soft(I[16], "Lifetime", 0.7)
  soft(I[16], "LightEmission", 0.3)
  soft(I[16], "LightInfluence", 0)
  soft(I[16], "MinLength", 0.05)
  I[16].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[16], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[16], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[16].Parent = I[12]
  I[17] = Instance.new("ParticleEmitter"); I[17].Name = "Flame"
  I[17]:SetAttribute("SimPath", "Comet.Flame")
  soft(I[17], "Brightness", 6)
  soft(I[17], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[17], "Enabled", true)
  soft(I[17], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[17], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[17], "FlipbookBlendFrames", false)
  soft(I[17], "Lifetime", NumberRange.new(0.5, 1))
  soft(I[17], "LightInfluence", 0)
  soft(I[17], "Rate", 0)
  soft(I[17], "Rotation", NumberRange.new(0, 360))
  soft(I[17], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[17], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0.5), NumberSequenceKeypoint.new(0.4, 1.9, 0.5), NumberSequenceKeypoint.new(1, 0.2, 0)}))
  soft(I[17], "Speed", NumberRange.new(1, 6))
  I[17].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[17], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.15, 0), NumberSequenceKeypoint.new(0.6, 0.45, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[17], "ZOffset", -1)
  I[17].Rate = 0
  I[17].Parent = I[12]
  I[18] = Instance.new("ParticleEmitter"); I[18].Name = "Shed"
  I[18]:SetAttribute("SimPath", "Comet.Shed")
  soft(I[18], "Acceleration", Vector3.new(0, -10, 0))
  soft(I[18], "Brightness", 6)
  soft(I[18], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[18], "Enabled", true)
  soft(I[18], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[18], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[18], "FlipbookStartRandom", true)
  soft(I[18], "Lifetime", NumberRange.new(0.6, 1.1))
  soft(I[18], "LightInfluence", 0)
  soft(I[18], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[18], "Rate", 0)
  soft(I[18], "Rotation", NumberRange.new(90, 90))
  soft(I[18], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[18], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0.35), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[18], "Speed", NumberRange.new(5, 18))
  I[18].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[18], "ZOffset", 1)
  I[18].Rate = 0
  I[18].Parent = I[12]
  I[19] = Instance.new("Part"); I[19].Name = "Catch"
  I[19]:SetAttribute("SimPath", "Catch")
  soft(I[19], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[19], "Size", Vector3.new(2.56, 2.56, 2.56))
  soft(I[19], "Transparency", 1)
  soft(I[19], "Shape", Enum.PartType.Ball)
  I[19].Anchored = true; I[19].CanCollide = false; I[19].CanQuery = false; I[19].CanTouch = false; I[19].CastShadow = false
  I[19].Parent = folder
  I[20] = Instance.new("Attachment"); I[20].Name = "A"
  I[20]:SetAttribute("SimPath", "Catch.A")
  soft(I[20], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[20].Parent = I[19]
  I[21] = Instance.new("ParticleEmitter"); I[21].Name = "Flash"
  I[21]:SetAttribute("SimPath", "Catch.A.Flash")
  soft(I[21], "Brightness", 4)
  soft(I[21], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[21], "Enabled", true)
  soft(I[21], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[21], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[21], "FlipbookStartRandom", true)
  soft(I[21], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[21], "LightEmission", 1)
  soft(I[21], "LightInfluence", 0)
  soft(I[21], "Rate", 0)
  soft(I[21], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4, 0), NumberSequenceKeypoint.new(1, 7.2, 0)}))
  soft(I[21], "Speed", NumberRange.new(0, 0))
  I[21].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[21], "ZOffset", 6)
  I[21].Rate = 0
  I[21].Parent = I[20]
  I[22] = Instance.new("ParticleEmitter"); I[22].Name = "Star"
  I[22]:SetAttribute("SimPath", "Catch.A.Star")
  soft(I[22], "Brightness", 7)
  soft(I[22], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[22], "Enabled", true)
  soft(I[22], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[22], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[22], "FlipbookBlendFrames", false)
  soft(I[22], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[22], "LightInfluence", 0)
  soft(I[22], "Rate", 0)
  soft(I[22], "Rotation", NumberRange.new(0, 360))
  soft(I[22], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.8, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[22], "Speed", NumberRange.new(0, 0))
  I[22].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[22], "ZOffset", 3)
  I[22].Rate = 0
  I[22].Parent = I[20]
  I[23] = Instance.new("ParticleEmitter"); I[23].Name = "Dark"
  I[23]:SetAttribute("SimPath", "Catch.A.Dark")
  soft(I[23], "Brightness", 3)
  soft(I[23], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[23], "Enabled", true)
  soft(I[23], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[23], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[23], "FlipbookBlendFrames", false)
  soft(I[23], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[23], "LightInfluence", 0)
  soft(I[23], "Rate", 0)
  soft(I[23], "Rotation", NumberRange.new(0, 360))
  soft(I[23], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6.4, 0), NumberSequenceKeypoint.new(1, 14, 0)}))
  soft(I[23], "Speed", NumberRange.new(0, 0))
  I[23].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[23], "ZOffset", 0.5)
  I[23].Rate = 0
  I[23].Parent = I[20]
  I[24] = Instance.new("ParticleEmitter"); I[24].Name = "Needles"
  I[24]:SetAttribute("SimPath", "Catch.Needles")
  soft(I[24], "Brightness", 4.5)
  soft(I[24], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[24], "Drag", 5)
  soft(I[24], "Enabled", true)
  soft(I[24], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[24], "LightEmission", 0.5)
  soft(I[24], "LightInfluence", 0)
  soft(I[24], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[24], "Rate", 0)
  soft(I[24], "Rotation", NumberRange.new(90, 90))
  soft(I[24], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[24], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 2, 0.72), NumberSequenceKeypoint.new(0.6, 1.36, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[24], "Speed", NumberRange.new(67.2, 134.4))
  soft(I[24], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[24].Texture = tex(assets, "sim:spark_needle")
  soft(I[24], "ZOffset", 2)
  I[24].Rate = 0
  I[24].Parent = I[19]
  I[25] = Instance.new("ParticleEmitter"); I[25].Name = "Slivers"
  I[25]:SetAttribute("SimPath", "Catch.Slivers")
  soft(I[25], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[25], "Brightness", 6)
  soft(I[25], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[25], "Drag", 2.4)
  soft(I[25], "Enabled", true)
  soft(I[25], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[25], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[25], "FlipbookStartRandom", true)
  soft(I[25], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[25], "LightInfluence", 0)
  soft(I[25], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[25], "Rate", 0)
  soft(I[25], "Rotation", NumberRange.new(90, 90))
  soft(I[25], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[25], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.12, 1.36, 0.56), NumberSequenceKeypoint.new(0.7, 1.12, 0.4), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[25], "Speed", NumberRange.new(32, 83.2))
  I[25].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[25], "ZOffset", 2.5)
  I[25].Rate = 0
  I[25].Parent = I[19]
  I[26] = Instance.new("ParticleEmitter"); I[26].Name = "Mist"
  I[26]:SetAttribute("SimPath", "Catch.Mist")
  soft(I[26], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[26], "Brightness", 4)
  soft(I[26], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[26], "Drag", 3)
  soft(I[26], "Enabled", true)
  soft(I[26], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[26], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[26], "FlipbookBlendFrames", false)
  soft(I[26], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[26], "LightInfluence", 0.1)
  soft(I[26], "Rate", 0)
  soft(I[26], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[26], "Rotation", NumberRange.new(0, 360))
  soft(I[26], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[26], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 4.8, 1.12)}))
  soft(I[26], "Speed", NumberRange.new(9.6, 25.6))
  I[26].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[26], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[26], "ZOffset", -1)
  I[26].Rate = 0
  I[26].Parent = I[19]
  I[27] = Instance.new("Part"); I[27].Name = "CatchSky"
  I[27]:SetAttribute("SimPath", "CatchSky")
  soft(I[27], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[27], "Size", Vector3.new(1, 1, 1))
  soft(I[27], "Transparency", 1)
  I[27].Anchored = true; I[27].CanCollide = false; I[27].CanQuery = false; I[27].CanTouch = false; I[27].CastShadow = false
  I[27].Parent = folder
  I[28] = Instance.new("Attachment"); I[28].Name = "A"
  I[28]:SetAttribute("SimPath", "CatchSky.A")
  soft(I[28], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[28].Parent = I[27]
  I[29] = Instance.new("ParticleEmitter"); I[29].Name = "Up"
  I[29]:SetAttribute("SimPath", "CatchSky.A.Up")
  soft(I[29], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[29], "Brightness", 6)
  soft(I[29], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[29], "Drag", 1.6)
  soft(I[29], "Enabled", true)
  soft(I[29], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[29], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[29], "FlipbookStartRandom", true)
  soft(I[29], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[29], "LightInfluence", 0)
  soft(I[29], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[29], "Rate", 0)
  soft(I[29], "Rotation", NumberRange.new(90, 90))
  soft(I[29], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.32, 0), NumberSequenceKeypoint.new(0.15, 1.2, 0.48), NumberSequenceKeypoint.new(0.7, 0.88, 0.32), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[29], "Speed", NumberRange.new(54.4, 112))
  soft(I[29], "SpreadAngle", Vector2.new(42, 42))
  I[29].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[29], "ZOffset", 1)
  I[29].Rate = 0
  I[29].Parent = I[28]
  I[30] = Instance.new("ParticleEmitter"); I[30].Name = "Glitter"
  I[30]:SetAttribute("SimPath", "CatchSky.A.Glitter")
  soft(I[30], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[30], "Brightness", 4)
  soft(I[30], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[30], "Drag", 1.6)
  soft(I[30], "Enabled", true)
  soft(I[30], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[30], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[30], "FlipbookStartRandom", true)
  soft(I[30], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[30], "LightEmission", 1)
  soft(I[30], "LightInfluence", 0)
  soft(I[30], "Rate", 0)
  soft(I[30], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[30], "Rotation", NumberRange.new(0, 360))
  soft(I[30], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.56, 0.2), NumberSequenceKeypoint.new(0.7, 0.32, 0.12), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[30], "Speed", NumberRange.new(22.4, 64))
  soft(I[30], "SpreadAngle", Vector2.new(70, 70))
  I[30].Texture = tex(assets, "sim:impact_star4_2x2")
  I[30].Rate = 0
  I[30].Parent = I[28]
  I[31] = Instance.new("Part"); I[31].Name = "Wave"
  I[31]:SetAttribute("SimPath", "Wave")
  soft(I[31], "CFrame", CFrame.new(0, 0.45, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[31], "Size", Vector3.new(4.56, 0.1, 4.56))
  soft(I[31], "Transparency", 1)
  I[31].Anchored = true; I[31].CanCollide = false; I[31].CanQuery = false; I[31].CanTouch = false; I[31].CastShadow = false
  I[31].Parent = folder
  I[32] = Instance.new("Attachment"); I[32].Name = "A"
  I[32]:SetAttribute("SimPath", "Wave.A")
  soft(I[32], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[32].Parent = I[31]
  I[33] = Instance.new("ParticleEmitter"); I[33].Name = "Ring0"
  I[33]:SetAttribute("SimPath", "Wave.A.Ring0")
  soft(I[33], "Brightness", 5)
  soft(I[33], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[33], "Enabled", true)
  soft(I[33], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[33], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[33], "FlipbookBlendFrames", false)
  soft(I[33], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[33], "LightEmission", 0.2)
  soft(I[33], "LightInfluence", 0)
  soft(I[33], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[33], "Rate", 0)
  soft(I[33], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.8, 0), NumberSequenceKeypoint.new(1, 19, 0)}))
  soft(I[33], "Speed", NumberRange.new(0.01, 0.01))
  I[33].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[33], "ZOffset", 0.3)
  I[33].Rate = 0
  I[33].Parent = I[32]
  I[34] = Instance.new("ParticleEmitter"); I[34].Name = "Ring1"
  I[34]:SetAttribute("SimPath", "Wave.A.Ring1")
  soft(I[34], "Brightness", 5)
  soft(I[34], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[34], "Enabled", true)
  soft(I[34], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[34], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[34], "FlipbookBlendFrames", false)
  soft(I[34], "Lifetime", NumberRange.new(0.52, 0.52))
  soft(I[34], "LightEmission", 0.2)
  soft(I[34], "LightInfluence", 0)
  soft(I[34], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[34], "Rate", 0)
  soft(I[34], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.8, 0), NumberSequenceKeypoint.new(1, 14.82, 0)}))
  soft(I[34], "Speed", NumberRange.new(0.01, 0.01))
  I[34].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[34], "ZOffset", 0.25)
  I[34].Rate = 0
  I[34].Parent = I[32]
  I[35] = Instance.new("ParticleEmitter"); I[35].Name = "Race"
  I[35]:SetAttribute("SimPath", "Wave.Race")
  soft(I[35], "Brightness", 4)
  soft(I[35], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[35], "Drag", 5)
  soft(I[35], "Enabled", true)
  soft(I[35], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[35], "LightEmission", 0.6)
  soft(I[35], "LightInfluence", 0)
  soft(I[35], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[35], "Rate", 0)
  soft(I[35], "Rotation", NumberRange.new(90, 90))
  soft(I[35], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[35], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[35], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.432, 0.912), NumberSequenceKeypoint.new(0.5, 1.824, 0.608), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[35], "Speed", NumberRange.new(45.6, 100.32))
  soft(I[35], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[35].Texture = tex(assets, "sim:spark_needle")
  I[35].Rate = 0
  I[35].Parent = I[31]
  I[36] = Instance.new("Part"); I[36].Name = "WaveSnow"
  I[36]:SetAttribute("SimPath", "WaveSnow")
  soft(I[36], "CFrame", CFrame.new(0, 3.496, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[36], "Size", Vector3.new(7.6, 0.5, 7.6))
  soft(I[36], "Transparency", 1)
  I[36].Anchored = true; I[36].CanCollide = false; I[36].CanQuery = false; I[36].CanTouch = false; I[36].CastShadow = false
  I[36].Parent = folder
  I[37] = Instance.new("ParticleEmitter"); I[37].Name = "Puffs"
  I[37]:SetAttribute("SimPath", "WaveSnow.Puffs")
  soft(I[37], "Acceleration", Vector3.new(0, 3, 0))
  soft(I[37], "Brightness", 4.5)
  soft(I[37], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[37], "Drag", 3)
  soft(I[37], "Enabled", true)
  soft(I[37], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[37], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[37], "FlipbookBlendFrames", false)
  soft(I[37], "Lifetime", NumberRange.new(0.55, 1))
  soft(I[37], "LightInfluence", 0)
  soft(I[37], "Rate", 0)
  soft(I[37], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[37], "Rotation", NumberRange.new(0, 360))
  soft(I[37], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[37], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[37], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.76, 0.304), NumberSequenceKeypoint.new(0.3, 2.584, 0.76), NumberSequenceKeypoint.new(0.6, 2.128, 0.608), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[37], "Speed", NumberRange.new(27.36, 48.64))
  I[37].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[37], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[37].Rate = 0
  I[37].Parent = I[36]
  I[38] = meshPart(assets, "sim:dome"); I[38].Name = "WaveDome"
  I[38]:SetAttribute("SimPath", "WaveDome")
  soft(I[38], "CFrame", CFrame.new(0, 0.1, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[38], "Size", Vector3.new(2, 1, 2))
  soft(I[38], "Color", Color3.new(1, 1, 1))
  soft(I[38], "Material", Enum.Material.SmoothPlastic)
  soft(I[38], "Transparency", 1)
  pcall(function() I[38].DoubleSided = true end)
  I[38].Anchored = true; I[38].CanCollide = false; I[38].CanQuery = false; I[38].CanTouch = false; I[38].CastShadow = false
  I[38].Parent = folder
  I[39] = Instance.new("SurfaceAppearance"); I[39].Name = "Look"
  I[39]:SetAttribute("SimPath", "WaveDome.Look")
  soft(I[39], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[39], "Color", Color3.new(0.16, 0.68, 1))
  I[39].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[39], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[39], "EmissiveStrength", 2.2)
  soft(I[39], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[39].Parent = I[38]
  I[40] = Instance.new("Part"); I[40].Name = "Halo"
  I[40]:SetAttribute("SimPath", "Halo")
  soft(I[40], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[40], "Size", Vector3.new(1, 1, 1))
  soft(I[40], "Transparency", 1)
  I[40].Anchored = true; I[40].CanCollide = false; I[40].CanQuery = false; I[40].CanTouch = false; I[40].CastShadow = false
  I[40].Parent = folder
  I[41] = Instance.new("Attachment"); I[41].Name = "A"
  I[41]:SetAttribute("SimPath", "Halo.A")
  soft(I[41], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[41].Parent = I[40]
  I[42] = Instance.new("ParticleEmitter"); I[42].Name = "Ring0"
  I[42]:SetAttribute("SimPath", "Halo.A.Ring0")
  soft(I[42], "Brightness", 5)
  soft(I[42], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[42], "EmissionDirection", Enum.NormalId.Front)
  soft(I[42], "Enabled", true)
  soft(I[42], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[42], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[42], "FlipbookBlendFrames", false)
  soft(I[42], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[42], "LightEmission", 0.2)
  soft(I[42], "LightInfluence", 0)
  soft(I[42], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[42], "Rate", 0)
  soft(I[42], "Rotation", NumberRange.new(0, 360))
  soft(I[42], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(0.5, 5.95, 0), NumberSequenceKeypoint.new(1, 7, 0)}))
  soft(I[42], "Speed", NumberRange.new(0.01, 0.01))
  I[42].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[42], "ZOffset", 0.5)
  I[42].Rate = 0
  I[42].Parent = I[41]
  I[43] = Instance.new("ParticleEmitter"); I[43].Name = "Ring1"
  I[43]:SetAttribute("SimPath", "Halo.A.Ring1")
  soft(I[43], "Brightness", 5)
  soft(I[43], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[43], "EmissionDirection", Enum.NormalId.Front)
  soft(I[43], "Enabled", true)
  soft(I[43], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[43], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[43], "FlipbookBlendFrames", false)
  soft(I[43], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[43], "LightEmission", 0.2)
  soft(I[43], "LightInfluence", 0)
  soft(I[43], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[43], "Rate", 0)
  soft(I[43], "Rotation", NumberRange.new(0, 360))
  soft(I[43], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(0.5, 8.5, 0), NumberSequenceKeypoint.new(1, 10, 0)}))
  soft(I[43], "Speed", NumberRange.new(0.01, 0.01))
  I[43].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[43], "ZOffset", 0.5)
  I[43].Rate = 0
  I[43].Parent = I[41]
  I[44] = meshPart(assets, "sim:plane"); I[44].Name = "Frost0"
  I[44]:SetAttribute("SimPath", "Frost0")
  soft(I[44], "CFrame", CFrame.new(0, 0.22, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[44], "Size", Vector3.new(3.36, 0.05, 3.36))
  soft(I[44], "Color", Color3.new(1, 1, 1))
  soft(I[44], "Material", Enum.Material.SmoothPlastic)
  soft(I[44], "Transparency", 1)
  pcall(function() I[44].DoubleSided = true end)
  I[44].Anchored = true; I[44].CanCollide = false; I[44].CanQuery = false; I[44].CanTouch = false; I[44].CastShadow = false
  I[44].Parent = folder
  I[45] = Instance.new("SurfaceAppearance"); I[45].Name = "Look"
  I[45]:SetAttribute("SimPath", "Frost0.Look")
  soft(I[45], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[45], "Color", Color3.new(0.16, 0.68, 1))
  I[45].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[45], tex(assets, "sim:cc_frost__em"))
  soft(I[45], "EmissiveStrength", 1.6)
  soft(I[45], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[45].Parent = I[44]
  I[46] = meshPart(assets, "sim:plane"); I[46].Name = "Frost1"
  I[46]:SetAttribute("SimPath", "Frost1")
  soft(I[46], "CFrame", CFrame.new(0, 0.245, -1, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[46], "Size", Vector3.new(2.4864, 0.05, 2.4864))
  soft(I[46], "Color", Color3.new(1, 1, 1))
  soft(I[46], "Material", Enum.Material.SmoothPlastic)
  soft(I[46], "Transparency", 1)
  pcall(function() I[46].DoubleSided = true end)
  I[46].Anchored = true; I[46].CanCollide = false; I[46].CanQuery = false; I[46].CanTouch = false; I[46].CastShadow = false
  I[46].Parent = folder
  I[47] = Instance.new("SurfaceAppearance"); I[47].Name = "Look"
  I[47]:SetAttribute("SimPath", "Frost1.Look")
  soft(I[47], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[47], "Color", Color3.new(0.68, 0.93, 1))
  I[47].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[47], tex(assets, "sim:cc_frost__em"))
  soft(I[47], "EmissiveStrength", 2.1)
  soft(I[47], "EmissiveTint", Color3.new(0.68, 0.93, 1))
  I[47].Parent = I[46]
  I[48] = meshPart(assets, "sim:plane"); I[48].Name = "Frost2"
  I[48]:SetAttribute("SimPath", "Frost2")
  soft(I[48], "CFrame", CFrame.new(0, 0.27, -1, -0.6947, 0, 0.7193, 0, 1, 0, -0.7193, 0, -0.6947))
  soft(I[48], "Size", Vector3.new(1.6128, 0.05, 1.6128))
  soft(I[48], "Color", Color3.new(1, 1, 1))
  soft(I[48], "Material", Enum.Material.SmoothPlastic)
  soft(I[48], "Transparency", 1)
  pcall(function() I[48].DoubleSided = true end)
  I[48].Anchored = true; I[48].CanCollide = false; I[48].CanQuery = false; I[48].CanTouch = false; I[48].CastShadow = false
  I[48].Parent = folder
  I[49] = Instance.new("SurfaceAppearance"); I[49].Name = "Look"
  I[49]:SetAttribute("SimPath", "Frost2.Look")
  soft(I[49], "AlphaMode", Enum.AlphaMode.Transparency)
  I[49].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[49], tex(assets, "sim:cc_frost__em"))
  soft(I[49], "EmissiveStrength", 2.6)
  I[49].Parent = I[48]
  I[50] = meshPart(assets, "sim:plane"); I[50].Name = "Frost3"
  I[50]:SetAttribute("SimPath", "Frost3")
  soft(I[50], "CFrame", CFrame.new(0, 0.295, -1, -0.9336, 0, -0.3584, 0, 1, 0, 0.3584, 0, -0.9336))
  soft(I[50], "Size", Vector3.new(3.864, 0.05, 3.864))
  soft(I[50], "Color", Color3.new(1, 1, 1))
  soft(I[50], "Material", Enum.Material.SmoothPlastic)
  soft(I[50], "Transparency", 1)
  pcall(function() I[50].DoubleSided = true end)
  I[50].Anchored = true; I[50].CanCollide = false; I[50].CanQuery = false; I[50].CanTouch = false; I[50].CastShadow = false
  I[50].Parent = folder
  I[51] = Instance.new("SurfaceAppearance"); I[51].Name = "Look"
  I[51]:SetAttribute("SimPath", "Frost3.Look")
  soft(I[51], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[51], "Color", Color3.new(0.05, 0.3, 1))
  I[51].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[51], tex(assets, "sim:glow_falloff__em"))
  soft(I[51], "EmissiveStrength", 1.5)
  soft(I[51], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[51].Parent = I[50]
  I[52] = meshPart(assets, "sim:cc_spike_0"); I[52].Name = "Heel0L"
  I[52]:SetAttribute("SimPath", "Heel0L")
  soft(I[52], "CFrame", CFrame.new(-2.0402, -0.8273, 0.7315, -0.8566, 0.3594, -0.3701, 0.1111, 0.829, 0.548, 0.5038, 0.4284, -0.7501))
  soft(I[52], "Size", Vector3.new(1.574, 1.762, 1.708))
  soft(I[52], "Color", Color3.new(1, 1, 1))
  soft(I[52], "Material", Enum.Material.SmoothPlastic)
  soft(I[52], "Transparency", 1)
  pcall(function() I[52].DoubleSided = true end)
  I[52].Anchored = true; I[52].CanCollide = false; I[52].CanQuery = false; I[52].CanTouch = false; I[52].CastShadow = false
  I[52].Parent = folder
  I[53] = Instance.new("SurfaceAppearance"); I[53].Name = "Look"
  I[53]:SetAttribute("SimPath", "Heel0L.Look")
  soft(I[53], "Color", Color3.new(0.86, 0.93, 1))
  I[53].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[53], tex(assets, "sim:cc_ice__em"))
  soft(I[53], "EmissiveStrength", 0.22)
  soft(I[53], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[53].Parent = I[52]
  I[54] = meshPart(assets, "sim:cc_spike_1"); I[54].Name = "Heel0R"
  I[54]:SetAttribute("SimPath", "Heel0R")
  soft(I[54], "CFrame", CFrame.new(2.1627, -0.7726, 0.7274, -0.4641, -0.3594, -0.8096, -0.5571, 0.829, -0.0488, 0.6887, 0.4284, -0.585))
  soft(I[54], "Size", Vector3.new(1.186, 1.756, 1.215))
  soft(I[54], "Color", Color3.new(1, 1, 1))
  soft(I[54], "Material", Enum.Material.SmoothPlastic)
  soft(I[54], "Transparency", 1)
  pcall(function() I[54].DoubleSided = true end)
  I[54].Anchored = true; I[54].CanCollide = false; I[54].CanQuery = false; I[54].CanTouch = false; I[54].CastShadow = false
  I[54].Parent = folder
  I[55] = Instance.new("SurfaceAppearance"); I[55].Name = "Look"
  I[55]:SetAttribute("SimPath", "Heel0R.Look")
  soft(I[55], "Color", Color3.new(0.86, 0.93, 1))
  I[55].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[55], tex(assets, "sim:cc_ice__em"))
  soft(I[55], "EmissiveStrength", 0.22)
  soft(I[55], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[55].Parent = I[54]
  I[56] = meshPart(assets, "sim:cc_spike_1"); I[56].Name = "Heel1L"
  I[56]:SetAttribute("SimPath", "Heel1L")
  soft(I[56], "CFrame", CFrame.new(-2.505, -1.1682, 1.9502, -0.5774, 0.3594, 0.7331, 0.5582, 0.829, 0.0332, -0.5958, 0.4284, -0.6793))
  soft(I[56], "Size", Vector3.new(1.311, 2.305, 1.343))
  soft(I[56], "Color", Color3.new(1, 1, 1))
  soft(I[56], "Material", Enum.Material.SmoothPlastic)
  soft(I[56], "Transparency", 1)
  pcall(function() I[56].DoubleSided = true end)
  I[56].Anchored = true; I[56].CanCollide = false; I[56].CanQuery = false; I[56].CanTouch = false; I[56].CastShadow = false
  I[56].Parent = folder
  I[57] = Instance.new("SurfaceAppearance"); I[57].Name = "Look"
  I[57]:SetAttribute("SimPath", "Heel1L.Look")
  soft(I[57], "Color", Color3.new(0.86, 0.93, 1))
  I[57].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[57], tex(assets, "sim:cc_ice__em"))
  soft(I[57], "EmissiveStrength", 0.22)
  soft(I[57], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[57].Parent = I[56]
  I[58] = meshPart(assets, "sim:cc_spike_2"); I[58].Name = "Heel1R"
  I[58]:SetAttribute("SimPath", "Heel1R")
  soft(I[58], "CFrame", CFrame.new(2.562, -1.1001, 1.8726, -0.2142, -0.3594, 0.9083, 0.3735, 0.829, 0.4162, -0.9026, 0.4284, -0.0433))
  soft(I[58], "Size", Vector3.new(1.373, 2.306, 1.774))
  soft(I[58], "Color", Color3.new(1, 1, 1))
  soft(I[58], "Material", Enum.Material.SmoothPlastic)
  soft(I[58], "Transparency", 1)
  pcall(function() I[58].DoubleSided = true end)
  I[58].Anchored = true; I[58].CanCollide = false; I[58].CanQuery = false; I[58].CanTouch = false; I[58].CastShadow = false
  I[58].Parent = folder
  I[59] = Instance.new("SurfaceAppearance"); I[59].Name = "Look"
  I[59]:SetAttribute("SimPath", "Heel1R.Look")
  soft(I[59], "Color", Color3.new(0.86, 0.93, 1))
  I[59].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[59], tex(assets, "sim:cc_ice__em"))
  soft(I[59], "EmissiveStrength", 0.22)
  soft(I[59], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[59].Parent = I[58]
  I[60] = meshPart(assets, "sim:cc_spike_2"); I[60].Name = "Heel2L"
  I[60]:SetAttribute("SimPath", "Heel2L")
  soft(I[60], "CFrame", CFrame.new(-2.9768, -1.3344, 2.8458, -0.6719, 0.3594, -0.6475, -0.0886, 0.829, 0.5521, 0.7353, 0.4284, -0.5252))
  soft(I[60], "Size", Vector3.new(1.504, 2.855, 1.943))
  soft(I[60], "Color", Color3.new(1, 1, 1))
  soft(I[60], "Material", Enum.Material.SmoothPlastic)
  soft(I[60], "Transparency", 1)
  pcall(function() I[60].DoubleSided = true end)
  I[60].Anchored = true; I[60].CanCollide = false; I[60].CanQuery = false; I[60].CanTouch = false; I[60].CastShadow = false
  I[60].Parent = folder
  I[61] = Instance.new("SurfaceAppearance"); I[61].Name = "Look"
  I[61]:SetAttribute("SimPath", "Heel2L.Look")
  soft(I[61], "Color", Color3.new(0.86, 0.93, 1))
  I[61].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[61], tex(assets, "sim:cc_ice__em"))
  soft(I[61], "EmissiveStrength", 0.22)
  soft(I[61], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[61].Parent = I[60]
  I[62] = meshPart(assets, "sim:cc_spike_3"); I[62].Name = "Heel2R"
  I[62]:SetAttribute("SimPath", "Heel2R")
  soft(I[62], "CFrame", CFrame.new(3.0685, -1.3729, 3.0549, -0.3026, -0.3594, 0.8828, 0.3307, 0.829, 0.4509, -0.8939, 0.4284, -0.132))
  soft(I[62], "Size", Vector3.new(1.07, 2.808, 0.49))
  soft(I[62], "Color", Color3.new(1, 1, 1))
  soft(I[62], "Material", Enum.Material.SmoothPlastic)
  soft(I[62], "Transparency", 1)
  pcall(function() I[62].DoubleSided = true end)
  I[62].Anchored = true; I[62].CanCollide = false; I[62].CanQuery = false; I[62].CanTouch = false; I[62].CastShadow = false
  I[62].Parent = folder
  I[63] = Instance.new("SurfaceAppearance"); I[63].Name = "Look"
  I[63]:SetAttribute("SimPath", "Heel2R.Look")
  soft(I[63], "Color", Color3.new(0.86, 0.93, 1))
  I[63].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[63], tex(assets, "sim:cc_ice__em"))
  soft(I[63], "EmissiveStrength", 0.22)
  soft(I[63], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[63].Parent = I[62]
  I[64] = Instance.new("Part"); I[64].Name = "Leak"
  I[64]:SetAttribute("SimPath", "Leak")
  soft(I[64], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[64], "Size", Vector3.new(5, 5, 5))
  soft(I[64], "Transparency", 1)
  soft(I[64], "Shape", Enum.PartType.Ball)
  I[64].Anchored = true; I[64].CanCollide = false; I[64].CanQuery = false; I[64].CanTouch = false; I[64].CastShadow = false
  I[64].Parent = folder
  I[65] = Instance.new("ParticleEmitter"); I[65].Name = "Star"
  I[65]:SetAttribute("SimPath", "Leak.Star")
  soft(I[65], "Brightness", 4)
  soft(I[65], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[65], "Enabled", true)
  soft(I[65], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[65], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[65], "FlipbookStartRandom", true)
  soft(I[65], "Lifetime", NumberRange.new(0.3, 0.5))
  soft(I[65], "LightEmission", 0.9)
  soft(I[65], "LightInfluence", 0)
  soft(I[65], "Rate", 0)
  soft(I[65], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[65], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[65], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.02, 0.36), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[65], "Speed", NumberRange.new(0.1, 0.1))
  I[65].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[65], "ZOffset", 3)
  I[65].Rate = 0
  I[65].Parent = I[64]
  I[66] = Instance.new("Part"); I[66].Name = "Squeeze"
  I[66]:SetAttribute("SimPath", "Squeeze")
  soft(I[66], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[66], "Size", Vector3.new(12, 12, 12))
  soft(I[66], "Transparency", 1)
  soft(I[66], "Shape", Enum.PartType.Ball)
  I[66].Anchored = true; I[66].CanCollide = false; I[66].CanQuery = false; I[66].CanTouch = false; I[66].CastShadow = false
  I[66].Parent = folder
  I[67] = Instance.new("ParticleEmitter"); I[67].Name = "Pull"
  I[67]:SetAttribute("SimPath", "Squeeze.Pull")
  soft(I[67], "Brightness", 4)
  soft(I[67], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[67], "Enabled", true)
  soft(I[67], "Lifetime", NumberRange.new(0.14, 0.2))
  soft(I[67], "LightEmission", 1)
  soft(I[67], "LightInfluence", 0)
  soft(I[67], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[67], "Rate", 0)
  soft(I[67], "Rotation", NumberRange.new(90, 90))
  soft(I[67], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[67], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[67], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[67], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[67], "Speed", NumberRange.new(24, 32.4))
  soft(I[67], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[67].Texture = tex(assets, "sim:spark_needle")
  I[67].Rate = 0
  I[67].Parent = I[66]
  I[68] = Instance.new("Part"); I[68].Name = "Crack0"
  I[68]:SetAttribute("SimPath", "Crack0")
  soft(I[68], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[68], "Size", Vector3.new(0.88, 0.88, 0.88))
  soft(I[68], "Transparency", 1)
  soft(I[68], "Shape", Enum.PartType.Ball)
  I[68].Anchored = true; I[68].CanCollide = false; I[68].CanQuery = false; I[68].CanTouch = false; I[68].CastShadow = false
  I[68].Parent = folder
  I[69] = Instance.new("Attachment"); I[69].Name = "A"
  I[69]:SetAttribute("SimPath", "Crack0.A")
  soft(I[69], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[69].Parent = I[68]
  I[70] = Instance.new("ParticleEmitter"); I[70].Name = "Flash"
  I[70]:SetAttribute("SimPath", "Crack0.A.Flash")
  soft(I[70], "Brightness", 4)
  soft(I[70], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[70], "Enabled", true)
  soft(I[70], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[70], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[70], "FlipbookStartRandom", true)
  soft(I[70], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[70], "LightEmission", 1)
  soft(I[70], "LightInfluence", 0)
  soft(I[70], "Rate", 0)
  soft(I[70], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.375, 0), NumberSequenceKeypoint.new(1, 2.475, 0)}))
  soft(I[70], "Speed", NumberRange.new(0, 0))
  I[70].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[70], "ZOffset", 6)
  I[70].Rate = 0
  I[70].Parent = I[69]
  I[71] = Instance.new("ParticleEmitter"); I[71].Name = "Star"
  I[71]:SetAttribute("SimPath", "Crack0.A.Star")
  soft(I[71], "Brightness", 7)
  soft(I[71], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[71], "Enabled", true)
  soft(I[71], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[71], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[71], "FlipbookBlendFrames", false)
  soft(I[71], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[71], "LightInfluence", 0)
  soft(I[71], "Rate", 0)
  soft(I[71], "Rotation", NumberRange.new(0, 360))
  soft(I[71], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.65, 0), NumberSequenceKeypoint.new(1, 4.125, 0)}))
  soft(I[71], "Speed", NumberRange.new(0, 0))
  I[71].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[71], "ZOffset", 3)
  I[71].Rate = 0
  I[71].Parent = I[69]
  I[72] = Instance.new("ParticleEmitter"); I[72].Name = "Dark"
  I[72]:SetAttribute("SimPath", "Crack0.A.Dark")
  soft(I[72], "Brightness", 3)
  soft(I[72], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[72], "Enabled", true)
  soft(I[72], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[72], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[72], "FlipbookBlendFrames", false)
  soft(I[72], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[72], "LightInfluence", 0)
  soft(I[72], "Rate", 0)
  soft(I[72], "Rotation", NumberRange.new(0, 360))
  soft(I[72], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.2, 0), NumberSequenceKeypoint.new(1, 4.8125, 0)}))
  soft(I[72], "Speed", NumberRange.new(0, 0))
  I[72].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[72], "ZOffset", 0.5)
  I[72].Rate = 0
  I[72].Parent = I[69]
  I[73] = Instance.new("ParticleEmitter"); I[73].Name = "Needles"
  I[73]:SetAttribute("SimPath", "Crack0.Needles")
  soft(I[73], "Brightness", 4.5)
  soft(I[73], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[73], "Drag", 5)
  soft(I[73], "Enabled", true)
  soft(I[73], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[73], "LightEmission", 0.5)
  soft(I[73], "LightInfluence", 0)
  soft(I[73], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[73], "Rate", 0)
  soft(I[73], "Rotation", NumberRange.new(90, 90))
  soft(I[73], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[73], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.6875, 0.2475), NumberSequenceKeypoint.new(0.6, 0.4675, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[73], "Speed", NumberRange.new(23.1, 46.2))
  soft(I[73], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[73].Texture = tex(assets, "sim:spark_needle")
  soft(I[73], "ZOffset", 2)
  I[73].Rate = 0
  I[73].Parent = I[68]
  I[74] = Instance.new("ParticleEmitter"); I[74].Name = "Slivers"
  I[74]:SetAttribute("SimPath", "Crack0.Slivers")
  soft(I[74], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[74], "Brightness", 6)
  soft(I[74], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[74], "Drag", 2.4)
  soft(I[74], "Enabled", true)
  soft(I[74], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[74], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[74], "FlipbookStartRandom", true)
  soft(I[74], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[74], "LightInfluence", 0)
  soft(I[74], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[74], "Rate", 0)
  soft(I[74], "Rotation", NumberRange.new(90, 90))
  soft(I[74], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[74], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1375, 0), NumberSequenceKeypoint.new(0.12, 0.4675, 0.1925), NumberSequenceKeypoint.new(0.7, 0.385, 0.1375), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[74], "Speed", NumberRange.new(11, 28.6))
  I[74].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[74], "ZOffset", 2.5)
  I[74].Rate = 0
  I[74].Parent = I[68]
  I[75] = Instance.new("ParticleEmitter"); I[75].Name = "Mist"
  I[75]:SetAttribute("SimPath", "Crack0.Mist")
  soft(I[75], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[75], "Brightness", 4)
  soft(I[75], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[75], "Drag", 3)
  soft(I[75], "Enabled", true)
  soft(I[75], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[75], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[75], "FlipbookBlendFrames", false)
  soft(I[75], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[75], "LightInfluence", 0.1)
  soft(I[75], "Rate", 0)
  soft(I[75], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[75], "Rotation", NumberRange.new(0, 360))
  soft(I[75], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[75], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.495, 0), NumberSequenceKeypoint.new(1, 1.65, 0.385)}))
  soft(I[75], "Speed", NumberRange.new(3.3, 8.8))
  I[75].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[75], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[75], "ZOffset", -1)
  I[75].Rate = 0
  I[75].Parent = I[68]
  I[76] = Instance.new("Part"); I[76].Name = "Crack0Sky"
  I[76]:SetAttribute("SimPath", "Crack0Sky")
  soft(I[76], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[76], "Size", Vector3.new(1, 1, 1))
  soft(I[76], "Transparency", 1)
  I[76].Anchored = true; I[76].CanCollide = false; I[76].CanQuery = false; I[76].CanTouch = false; I[76].CastShadow = false
  I[76].Parent = folder
  I[77] = Instance.new("Attachment"); I[77].Name = "A"
  I[77]:SetAttribute("SimPath", "Crack0Sky.A")
  soft(I[77], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[77].Parent = I[76]
  I[78] = Instance.new("ParticleEmitter"); I[78].Name = "Up"
  I[78]:SetAttribute("SimPath", "Crack0Sky.A.Up")
  soft(I[78], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[78], "Brightness", 6)
  soft(I[78], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[78], "Drag", 1.6)
  soft(I[78], "Enabled", true)
  soft(I[78], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[78], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[78], "FlipbookStartRandom", true)
  soft(I[78], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[78], "LightInfluence", 0)
  soft(I[78], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[78], "Rate", 0)
  soft(I[78], "Rotation", NumberRange.new(90, 90))
  soft(I[78], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.11, 0), NumberSequenceKeypoint.new(0.15, 0.4125, 0.165), NumberSequenceKeypoint.new(0.7, 0.3025, 0.11), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[78], "Speed", NumberRange.new(18.7, 38.5))
  soft(I[78], "SpreadAngle", Vector2.new(42, 42))
  I[78].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[78], "ZOffset", 1)
  I[78].Rate = 0
  I[78].Parent = I[77]
  I[79] = Instance.new("ParticleEmitter"); I[79].Name = "Glitter"
  I[79]:SetAttribute("SimPath", "Crack0Sky.A.Glitter")
  soft(I[79], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[79], "Brightness", 4)
  soft(I[79], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[79], "Drag", 1.6)
  soft(I[79], "Enabled", true)
  soft(I[79], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[79], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[79], "FlipbookStartRandom", true)
  soft(I[79], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[79], "LightEmission", 1)
  soft(I[79], "LightInfluence", 0)
  soft(I[79], "Rate", 0)
  soft(I[79], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[79], "Rotation", NumberRange.new(0, 360))
  soft(I[79], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.1925, 0.0688), NumberSequenceKeypoint.new(0.7, 0.11, 0.0413), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[79], "Speed", NumberRange.new(7.7, 22))
  soft(I[79], "SpreadAngle", Vector2.new(70, 70))
  I[79].Texture = tex(assets, "sim:impact_star4_2x2")
  I[79].Rate = 0
  I[79].Parent = I[77]
  I[80] = Instance.new("Part"); I[80].Name = "Press0"
  I[80]:SetAttribute("SimPath", "Press0")
  soft(I[80], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[80], "Size", Vector3.new(1, 1, 1))
  soft(I[80], "Transparency", 1)
  I[80].Anchored = true; I[80].CanCollide = false; I[80].CanQuery = false; I[80].CanTouch = false; I[80].CastShadow = false
  I[80].Parent = folder
  I[81] = Instance.new("Attachment"); I[81].Name = "A"
  I[81]:SetAttribute("SimPath", "Press0.A")
  soft(I[81], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[81].Parent = I[80]
  I[82] = Instance.new("ParticleEmitter"); I[82].Name = "Ring0"
  I[82]:SetAttribute("SimPath", "Press0.A.Ring0")
  soft(I[82], "Brightness", 5)
  soft(I[82], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[82], "EmissionDirection", Enum.NormalId.Front)
  soft(I[82], "Enabled", true)
  soft(I[82], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[82], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[82], "FlipbookBlendFrames", false)
  soft(I[82], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[82], "LightEmission", 0.2)
  soft(I[82], "LightInfluence", 0)
  soft(I[82], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[82], "Rate", 0)
  soft(I[82], "Rotation", NumberRange.new(0, 360))
  soft(I[82], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(0.5, 3.825, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[82], "Speed", NumberRange.new(0.01, 0.01))
  I[82].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[82], "ZOffset", 0.5)
  I[82].Rate = 0
  I[82].Parent = I[81]
  I[83] = Instance.new("Part"); I[83].Name = "Crack1"
  I[83]:SetAttribute("SimPath", "Crack1")
  soft(I[83], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[83], "Size", Vector3.new(1.04, 1.04, 1.04))
  soft(I[83], "Transparency", 1)
  soft(I[83], "Shape", Enum.PartType.Ball)
  I[83].Anchored = true; I[83].CanCollide = false; I[83].CanQuery = false; I[83].CanTouch = false; I[83].CastShadow = false
  I[83].Parent = folder
  I[84] = Instance.new("Attachment"); I[84].Name = "A"
  I[84]:SetAttribute("SimPath", "Crack1.A")
  soft(I[84], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[84].Parent = I[83]
  I[85] = Instance.new("ParticleEmitter"); I[85].Name = "Flash"
  I[85]:SetAttribute("SimPath", "Crack1.A.Flash")
  soft(I[85], "Brightness", 4)
  soft(I[85], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[85], "Enabled", true)
  soft(I[85], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[85], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[85], "FlipbookStartRandom", true)
  soft(I[85], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[85], "LightEmission", 1)
  soft(I[85], "LightInfluence", 0)
  soft(I[85], "Rate", 0)
  soft(I[85], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.625, 0), NumberSequenceKeypoint.new(1, 2.925, 0)}))
  soft(I[85], "Speed", NumberRange.new(0, 0))
  I[85].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[85], "ZOffset", 6)
  I[85].Rate = 0
  I[85].Parent = I[84]
  I[86] = Instance.new("ParticleEmitter"); I[86].Name = "Star"
  I[86]:SetAttribute("SimPath", "Crack1.A.Star")
  soft(I[86], "Brightness", 7)
  soft(I[86], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[86], "Enabled", true)
  soft(I[86], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[86], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[86], "FlipbookBlendFrames", false)
  soft(I[86], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[86], "LightInfluence", 0)
  soft(I[86], "Rate", 0)
  soft(I[86], "Rotation", NumberRange.new(0, 360))
  soft(I[86], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.95, 0), NumberSequenceKeypoint.new(1, 4.875, 0)}))
  soft(I[86], "Speed", NumberRange.new(0, 0))
  I[86].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[86], "ZOffset", 3)
  I[86].Rate = 0
  I[86].Parent = I[84]
  I[87] = Instance.new("ParticleEmitter"); I[87].Name = "Dark"
  I[87]:SetAttribute("SimPath", "Crack1.A.Dark")
  soft(I[87], "Brightness", 3)
  soft(I[87], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[87], "Enabled", true)
  soft(I[87], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[87], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[87], "FlipbookBlendFrames", false)
  soft(I[87], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[87], "LightInfluence", 0)
  soft(I[87], "Rate", 0)
  soft(I[87], "Rotation", NumberRange.new(0, 360))
  soft(I[87], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.6, 0), NumberSequenceKeypoint.new(1, 5.6875, 0)}))
  soft(I[87], "Speed", NumberRange.new(0, 0))
  I[87].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[87], "ZOffset", 0.5)
  I[87].Rate = 0
  I[87].Parent = I[84]
  I[88] = Instance.new("ParticleEmitter"); I[88].Name = "Needles"
  I[88]:SetAttribute("SimPath", "Crack1.Needles")
  soft(I[88], "Brightness", 4.5)
  soft(I[88], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[88], "Drag", 5)
  soft(I[88], "Enabled", true)
  soft(I[88], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[88], "LightEmission", 0.5)
  soft(I[88], "LightInfluence", 0)
  soft(I[88], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[88], "Rate", 0)
  soft(I[88], "Rotation", NumberRange.new(90, 90))
  soft(I[88], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[88], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.8125, 0.2925), NumberSequenceKeypoint.new(0.6, 0.5525, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[88], "Speed", NumberRange.new(27.3, 54.6))
  soft(I[88], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[88].Texture = tex(assets, "sim:spark_needle")
  soft(I[88], "ZOffset", 2)
  I[88].Rate = 0
  I[88].Parent = I[83]
  I[89] = Instance.new("ParticleEmitter"); I[89].Name = "Slivers"
  I[89]:SetAttribute("SimPath", "Crack1.Slivers")
  soft(I[89], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[89], "Brightness", 6)
  soft(I[89], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[89], "Drag", 2.4)
  soft(I[89], "Enabled", true)
  soft(I[89], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[89], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[89], "FlipbookStartRandom", true)
  soft(I[89], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[89], "LightInfluence", 0)
  soft(I[89], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[89], "Rate", 0)
  soft(I[89], "Rotation", NumberRange.new(90, 90))
  soft(I[89], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[89], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1625, 0), NumberSequenceKeypoint.new(0.12, 0.5525, 0.2275), NumberSequenceKeypoint.new(0.7, 0.455, 0.1625), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[89], "Speed", NumberRange.new(13, 33.8))
  I[89].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[89], "ZOffset", 2.5)
  I[89].Rate = 0
  I[89].Parent = I[83]
  I[90] = Instance.new("ParticleEmitter"); I[90].Name = "Mist"
  I[90]:SetAttribute("SimPath", "Crack1.Mist")
  soft(I[90], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[90], "Brightness", 4)
  soft(I[90], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[90], "Drag", 3)
  soft(I[90], "Enabled", true)
  soft(I[90], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[90], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[90], "FlipbookBlendFrames", false)
  soft(I[90], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[90], "LightInfluence", 0.1)
  soft(I[90], "Rate", 0)
  soft(I[90], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[90], "Rotation", NumberRange.new(0, 360))
  soft(I[90], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[90], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.585, 0), NumberSequenceKeypoint.new(1, 1.95, 0.455)}))
  soft(I[90], "Speed", NumberRange.new(3.9, 10.4))
  I[90].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[90], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[90], "ZOffset", -1)
  I[90].Rate = 0
  I[90].Parent = I[83]
  I[91] = Instance.new("Part"); I[91].Name = "Crack1Sky"
  I[91]:SetAttribute("SimPath", "Crack1Sky")
  soft(I[91], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[91], "Size", Vector3.new(1, 1, 1))
  soft(I[91], "Transparency", 1)
  I[91].Anchored = true; I[91].CanCollide = false; I[91].CanQuery = false; I[91].CanTouch = false; I[91].CastShadow = false
  I[91].Parent = folder
  I[92] = Instance.new("Attachment"); I[92].Name = "A"
  I[92]:SetAttribute("SimPath", "Crack1Sky.A")
  soft(I[92], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[92].Parent = I[91]
  I[93] = Instance.new("ParticleEmitter"); I[93].Name = "Up"
  I[93]:SetAttribute("SimPath", "Crack1Sky.A.Up")
  soft(I[93], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[93], "Brightness", 6)
  soft(I[93], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[93], "Drag", 1.6)
  soft(I[93], "Enabled", true)
  soft(I[93], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[93], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[93], "FlipbookStartRandom", true)
  soft(I[93], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[93], "LightInfluence", 0)
  soft(I[93], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[93], "Rate", 0)
  soft(I[93], "Rotation", NumberRange.new(90, 90))
  soft(I[93], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.13, 0), NumberSequenceKeypoint.new(0.15, 0.4875, 0.195), NumberSequenceKeypoint.new(0.7, 0.3575, 0.13), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[93], "Speed", NumberRange.new(22.1, 45.5))
  soft(I[93], "SpreadAngle", Vector2.new(42, 42))
  I[93].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[93], "ZOffset", 1)
  I[93].Rate = 0
  I[93].Parent = I[92]
  I[94] = Instance.new("ParticleEmitter"); I[94].Name = "Glitter"
  I[94]:SetAttribute("SimPath", "Crack1Sky.A.Glitter")
  soft(I[94], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[94], "Brightness", 4)
  soft(I[94], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[94], "Drag", 1.6)
  soft(I[94], "Enabled", true)
  soft(I[94], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[94], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[94], "FlipbookStartRandom", true)
  soft(I[94], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[94], "LightEmission", 1)
  soft(I[94], "LightInfluence", 0)
  soft(I[94], "Rate", 0)
  soft(I[94], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[94], "Rotation", NumberRange.new(0, 360))
  soft(I[94], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.2275, 0.0813), NumberSequenceKeypoint.new(0.7, 0.13, 0.0488), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[94], "Speed", NumberRange.new(9.1, 26))
  soft(I[94], "SpreadAngle", Vector2.new(70, 70))
  I[94].Texture = tex(assets, "sim:impact_star4_2x2")
  I[94].Rate = 0
  I[94].Parent = I[92]
  I[95] = Instance.new("Part"); I[95].Name = "Press1"
  I[95]:SetAttribute("SimPath", "Press1")
  soft(I[95], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[95], "Size", Vector3.new(1, 1, 1))
  soft(I[95], "Transparency", 1)
  I[95].Anchored = true; I[95].CanCollide = false; I[95].CanQuery = false; I[95].CanTouch = false; I[95].CastShadow = false
  I[95].Parent = folder
  I[96] = Instance.new("Attachment"); I[96].Name = "A"
  I[96]:SetAttribute("SimPath", "Press1.A")
  soft(I[96], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[96].Parent = I[95]
  I[97] = Instance.new("ParticleEmitter"); I[97].Name = "Ring0"
  I[97]:SetAttribute("SimPath", "Press1.A.Ring0")
  soft(I[97], "Brightness", 5)
  soft(I[97], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[97], "EmissionDirection", Enum.NormalId.Front)
  soft(I[97], "Enabled", true)
  soft(I[97], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[97], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[97], "FlipbookBlendFrames", false)
  soft(I[97], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[97], "LightEmission", 0.2)
  soft(I[97], "LightInfluence", 0)
  soft(I[97], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[97], "Rate", 0)
  soft(I[97], "Rotation", NumberRange.new(0, 360))
  soft(I[97], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.1, 0), NumberSequenceKeypoint.new(0.5, 4.675, 0), NumberSequenceKeypoint.new(1, 5.5, 0)}))
  soft(I[97], "Speed", NumberRange.new(0.01, 0.01))
  I[97].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[97], "ZOffset", 0.5)
  I[97].Rate = 0
  I[97].Parent = I[96]
  I[98] = Instance.new("Part"); I[98].Name = "Crack2"
  I[98]:SetAttribute("SimPath", "Crack2")
  soft(I[98], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[98], "Size", Vector3.new(1.2, 1.2, 1.2))
  soft(I[98], "Transparency", 1)
  soft(I[98], "Shape", Enum.PartType.Ball)
  I[98].Anchored = true; I[98].CanCollide = false; I[98].CanQuery = false; I[98].CanTouch = false; I[98].CastShadow = false
  I[98].Parent = folder
  I[99] = Instance.new("Attachment"); I[99].Name = "A"
  I[99]:SetAttribute("SimPath", "Crack2.A")
  soft(I[99], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[99].Parent = I[98]
  I[100] = Instance.new("ParticleEmitter"); I[100].Name = "Flash"
  I[100]:SetAttribute("SimPath", "Crack2.A.Flash")
  soft(I[100], "Brightness", 4)
  soft(I[100], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[100], "Enabled", true)
  soft(I[100], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[100], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[100], "FlipbookStartRandom", true)
  soft(I[100], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[100], "LightEmission", 1)
  soft(I[100], "LightInfluence", 0)
  soft(I[100], "Rate", 0)
  soft(I[100], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.875, 0), NumberSequenceKeypoint.new(1, 3.375, 0)}))
  soft(I[100], "Speed", NumberRange.new(0, 0))
  I[100].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[100], "ZOffset", 6)
  I[100].Rate = 0
  I[100].Parent = I[99]
  I[101] = Instance.new("ParticleEmitter"); I[101].Name = "Star"
  I[101]:SetAttribute("SimPath", "Crack2.A.Star")
  soft(I[101], "Brightness", 7)
  soft(I[101], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[101], "Enabled", true)
  soft(I[101], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[101], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[101], "FlipbookBlendFrames", false)
  soft(I[101], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[101], "LightInfluence", 0)
  soft(I[101], "Rate", 0)
  soft(I[101], "Rotation", NumberRange.new(0, 360))
  soft(I[101], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.25, 0), NumberSequenceKeypoint.new(1, 5.625, 0)}))
  soft(I[101], "Speed", NumberRange.new(0, 0))
  I[101].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[101], "ZOffset", 3)
  I[101].Rate = 0
  I[101].Parent = I[99]
  I[102] = Instance.new("ParticleEmitter"); I[102].Name = "Dark"
  I[102]:SetAttribute("SimPath", "Crack2.A.Dark")
  soft(I[102], "Brightness", 3)
  soft(I[102], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[102], "Enabled", true)
  soft(I[102], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[102], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[102], "FlipbookBlendFrames", false)
  soft(I[102], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[102], "LightInfluence", 0)
  soft(I[102], "Rate", 0)
  soft(I[102], "Rotation", NumberRange.new(0, 360))
  soft(I[102], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(1, 6.5625, 0)}))
  soft(I[102], "Speed", NumberRange.new(0, 0))
  I[102].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[102], "ZOffset", 0.5)
  I[102].Rate = 0
  I[102].Parent = I[99]
  I[103] = Instance.new("ParticleEmitter"); I[103].Name = "Needles"
  I[103]:SetAttribute("SimPath", "Crack2.Needles")
  soft(I[103], "Brightness", 4.5)
  soft(I[103], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[103], "Drag", 5)
  soft(I[103], "Enabled", true)
  soft(I[103], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[103], "LightEmission", 0.5)
  soft(I[103], "LightInfluence", 0)
  soft(I[103], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[103], "Rate", 0)
  soft(I[103], "Rotation", NumberRange.new(90, 90))
  soft(I[103], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[103], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.9375, 0.3375), NumberSequenceKeypoint.new(0.6, 0.6375, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[103], "Speed", NumberRange.new(31.5, 63))
  soft(I[103], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[103].Texture = tex(assets, "sim:spark_needle")
  soft(I[103], "ZOffset", 2)
  I[103].Rate = 0
  I[103].Parent = I[98]
  I[104] = Instance.new("ParticleEmitter"); I[104].Name = "Slivers"
  I[104]:SetAttribute("SimPath", "Crack2.Slivers")
  soft(I[104], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[104], "Brightness", 6)
  soft(I[104], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[104], "Drag", 2.4)
  soft(I[104], "Enabled", true)
  soft(I[104], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[104], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[104], "FlipbookStartRandom", true)
  soft(I[104], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[104], "LightInfluence", 0)
  soft(I[104], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[104], "Rate", 0)
  soft(I[104], "Rotation", NumberRange.new(90, 90))
  soft(I[104], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[104], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1875, 0), NumberSequenceKeypoint.new(0.12, 0.6375, 0.2625), NumberSequenceKeypoint.new(0.7, 0.525, 0.1875), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[104], "Speed", NumberRange.new(15, 39))
  I[104].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[104], "ZOffset", 2.5)
  I[104].Rate = 0
  I[104].Parent = I[98]
  I[105] = Instance.new("ParticleEmitter"); I[105].Name = "Mist"
  I[105]:SetAttribute("SimPath", "Crack2.Mist")
  soft(I[105], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[105], "Brightness", 4)
  soft(I[105], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[105], "Drag", 3)
  soft(I[105], "Enabled", true)
  soft(I[105], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[105], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[105], "FlipbookBlendFrames", false)
  soft(I[105], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[105], "LightInfluence", 0.1)
  soft(I[105], "Rate", 0)
  soft(I[105], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[105], "Rotation", NumberRange.new(0, 360))
  soft(I[105], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[105], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.675, 0), NumberSequenceKeypoint.new(1, 2.25, 0.525)}))
  soft(I[105], "Speed", NumberRange.new(4.5, 12))
  I[105].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[105], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[105], "ZOffset", -1)
  I[105].Rate = 0
  I[105].Parent = I[98]
  I[106] = Instance.new("Part"); I[106].Name = "Crack2Sky"
  I[106]:SetAttribute("SimPath", "Crack2Sky")
  soft(I[106], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[106], "Size", Vector3.new(1, 1, 1))
  soft(I[106], "Transparency", 1)
  I[106].Anchored = true; I[106].CanCollide = false; I[106].CanQuery = false; I[106].CanTouch = false; I[106].CastShadow = false
  I[106].Parent = folder
  I[107] = Instance.new("Attachment"); I[107].Name = "A"
  I[107]:SetAttribute("SimPath", "Crack2Sky.A")
  soft(I[107], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[107].Parent = I[106]
  I[108] = Instance.new("ParticleEmitter"); I[108].Name = "Up"
  I[108]:SetAttribute("SimPath", "Crack2Sky.A.Up")
  soft(I[108], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[108], "Brightness", 6)
  soft(I[108], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[108], "Drag", 1.6)
  soft(I[108], "Enabled", true)
  soft(I[108], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[108], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[108], "FlipbookStartRandom", true)
  soft(I[108], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[108], "LightInfluence", 0)
  soft(I[108], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[108], "Rate", 0)
  soft(I[108], "Rotation", NumberRange.new(90, 90))
  soft(I[108], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.15, 0), NumberSequenceKeypoint.new(0.15, 0.5625, 0.225), NumberSequenceKeypoint.new(0.7, 0.4125, 0.15), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[108], "Speed", NumberRange.new(25.5, 52.5))
  soft(I[108], "SpreadAngle", Vector2.new(42, 42))
  I[108].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[108], "ZOffset", 1)
  I[108].Rate = 0
  I[108].Parent = I[107]
  I[109] = Instance.new("ParticleEmitter"); I[109].Name = "Glitter"
  I[109]:SetAttribute("SimPath", "Crack2Sky.A.Glitter")
  soft(I[109], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[109], "Brightness", 4)
  soft(I[109], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[109], "Drag", 1.6)
  soft(I[109], "Enabled", true)
  soft(I[109], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[109], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[109], "FlipbookStartRandom", true)
  soft(I[109], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[109], "LightEmission", 1)
  soft(I[109], "LightInfluence", 0)
  soft(I[109], "Rate", 0)
  soft(I[109], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[109], "Rotation", NumberRange.new(0, 360))
  soft(I[109], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.2625, 0.0938), NumberSequenceKeypoint.new(0.7, 0.15, 0.0563), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[109], "Speed", NumberRange.new(10.5, 30))
  soft(I[109], "SpreadAngle", Vector2.new(70, 70))
  I[109].Texture = tex(assets, "sim:impact_star4_2x2")
  I[109].Rate = 0
  I[109].Parent = I[107]
  I[110] = Instance.new("Part"); I[110].Name = "Press2"
  I[110]:SetAttribute("SimPath", "Press2")
  soft(I[110], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[110], "Size", Vector3.new(1, 1, 1))
  soft(I[110], "Transparency", 1)
  I[110].Anchored = true; I[110].CanCollide = false; I[110].CanQuery = false; I[110].CanTouch = false; I[110].CastShadow = false
  I[110].Parent = folder
  I[111] = Instance.new("Attachment"); I[111].Name = "A"
  I[111]:SetAttribute("SimPath", "Press2.A")
  soft(I[111], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[111].Parent = I[110]
  I[112] = Instance.new("ParticleEmitter"); I[112].Name = "Ring0"
  I[112]:SetAttribute("SimPath", "Press2.A.Ring0")
  soft(I[112], "Brightness", 5)
  soft(I[112], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[112], "EmissionDirection", Enum.NormalId.Front)
  soft(I[112], "Enabled", true)
  soft(I[112], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[112], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[112], "FlipbookBlendFrames", false)
  soft(I[112], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[112], "LightEmission", 0.2)
  soft(I[112], "LightInfluence", 0)
  soft(I[112], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[112], "Rate", 0)
  soft(I[112], "Rotation", NumberRange.new(0, 360))
  soft(I[112], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.3, 0), NumberSequenceKeypoint.new(0.5, 5.525, 0), NumberSequenceKeypoint.new(1, 6.5, 0)}))
  soft(I[112], "Speed", NumberRange.new(0.01, 0.01))
  I[112].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[112], "ZOffset", 0.5)
  I[112].Rate = 0
  I[112].Parent = I[111]
  I[113] = Instance.new("Part"); I[113].Name = "Boom"
  I[113]:SetAttribute("SimPath", "Boom")
  soft(I[113], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[113], "Size", Vector3.new(2.88, 2.88, 2.88))
  soft(I[113], "Transparency", 1)
  soft(I[113], "Shape", Enum.PartType.Ball)
  I[113].Anchored = true; I[113].CanCollide = false; I[113].CanQuery = false; I[113].CanTouch = false; I[113].CastShadow = false
  I[113].Parent = folder
  I[114] = Instance.new("Attachment"); I[114].Name = "A"
  I[114]:SetAttribute("SimPath", "Boom.A")
  soft(I[114], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[114].Parent = I[113]
  I[115] = Instance.new("ParticleEmitter"); I[115].Name = "Flash"
  I[115]:SetAttribute("SimPath", "Boom.A.Flash")
  soft(I[115], "Brightness", 4)
  soft(I[115], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[115], "Enabled", true)
  soft(I[115], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[115], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[115], "FlipbookStartRandom", true)
  soft(I[115], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[115], "LightEmission", 1)
  soft(I[115], "LightInfluence", 0)
  soft(I[115], "Rate", 0)
  soft(I[115], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.5, 0), NumberSequenceKeypoint.new(1, 8.1, 0)}))
  soft(I[115], "Speed", NumberRange.new(0, 0))
  I[115].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[115], "ZOffset", 6)
  I[115].Rate = 0
  I[115].Parent = I[114]
  I[116] = Instance.new("ParticleEmitter"); I[116].Name = "Star"
  I[116]:SetAttribute("SimPath", "Boom.A.Star")
  soft(I[116], "Brightness", 7)
  soft(I[116], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[116], "Enabled", true)
  soft(I[116], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[116], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[116], "FlipbookBlendFrames", false)
  soft(I[116], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[116], "LightInfluence", 0)
  soft(I[116], "Rate", 0)
  soft(I[116], "Rotation", NumberRange.new(0, 360))
  soft(I[116], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 5.4, 0), NumberSequenceKeypoint.new(1, 13.5, 0)}))
  soft(I[116], "Speed", NumberRange.new(0, 0))
  I[116].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[116], "ZOffset", 3)
  I[116].Rate = 0
  I[116].Parent = I[114]
  I[117] = Instance.new("ParticleEmitter"); I[117].Name = "Dark"
  I[117]:SetAttribute("SimPath", "Boom.A.Dark")
  soft(I[117], "Brightness", 3)
  soft(I[117], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[117], "Enabled", true)
  soft(I[117], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[117], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[117], "FlipbookBlendFrames", false)
  soft(I[117], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[117], "LightInfluence", 0)
  soft(I[117], "Rate", 0)
  soft(I[117], "Rotation", NumberRange.new(0, 360))
  soft(I[117], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 7.2, 0), NumberSequenceKeypoint.new(1, 15.75, 0)}))
  soft(I[117], "Speed", NumberRange.new(0, 0))
  I[117].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[117], "ZOffset", 0.5)
  I[117].Rate = 0
  I[117].Parent = I[114]
  I[118] = Instance.new("ParticleEmitter"); I[118].Name = "Needles"
  I[118]:SetAttribute("SimPath", "Boom.Needles")
  soft(I[118], "Brightness", 4.5)
  soft(I[118], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[118], "Drag", 5)
  soft(I[118], "Enabled", true)
  soft(I[118], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[118], "LightEmission", 0.5)
  soft(I[118], "LightInfluence", 0)
  soft(I[118], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[118], "Rate", 0)
  soft(I[118], "Rotation", NumberRange.new(90, 90))
  soft(I[118], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[118], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 2.25, 0.81), NumberSequenceKeypoint.new(0.6, 1.53, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[118], "Speed", NumberRange.new(75.6, 151.2))
  soft(I[118], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[118].Texture = tex(assets, "sim:spark_needle")
  soft(I[118], "ZOffset", 2)
  I[118].Rate = 0
  I[118].Parent = I[113]
  I[119] = Instance.new("ParticleEmitter"); I[119].Name = "Slivers"
  I[119]:SetAttribute("SimPath", "Boom.Slivers")
  soft(I[119], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[119], "Brightness", 6)
  soft(I[119], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[119], "Drag", 2.4)
  soft(I[119], "Enabled", true)
  soft(I[119], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[119], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[119], "FlipbookStartRandom", true)
  soft(I[119], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[119], "LightInfluence", 0)
  soft(I[119], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[119], "Rate", 0)
  soft(I[119], "Rotation", NumberRange.new(90, 90))
  soft(I[119], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[119], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.12, 1.53, 0.63), NumberSequenceKeypoint.new(0.7, 1.26, 0.45), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[119], "Speed", NumberRange.new(36, 93.6))
  I[119].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[119], "ZOffset", 2.5)
  I[119].Rate = 0
  I[119].Parent = I[113]
  I[120] = Instance.new("ParticleEmitter"); I[120].Name = "Mist"
  I[120]:SetAttribute("SimPath", "Boom.Mist")
  soft(I[120], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[120], "Brightness", 4)
  soft(I[120], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[120], "Drag", 3)
  soft(I[120], "Enabled", true)
  soft(I[120], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[120], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[120], "FlipbookBlendFrames", false)
  soft(I[120], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[120], "LightInfluence", 0.1)
  soft(I[120], "Rate", 0)
  soft(I[120], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[120], "Rotation", NumberRange.new(0, 360))
  soft(I[120], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[120], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.62, 0), NumberSequenceKeypoint.new(1, 5.4, 1.26)}))
  soft(I[120], "Speed", NumberRange.new(10.8, 28.8))
  I[120].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[120], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[120], "ZOffset", -1)
  I[120].Rate = 0
  I[120].Parent = I[113]
  I[121] = Instance.new("Part"); I[121].Name = "BoomSky"
  I[121]:SetAttribute("SimPath", "BoomSky")
  soft(I[121], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[121], "Size", Vector3.new(1, 1, 1))
  soft(I[121], "Transparency", 1)
  I[121].Anchored = true; I[121].CanCollide = false; I[121].CanQuery = false; I[121].CanTouch = false; I[121].CastShadow = false
  I[121].Parent = folder
  I[122] = Instance.new("Attachment"); I[122].Name = "A"
  I[122]:SetAttribute("SimPath", "BoomSky.A")
  soft(I[122], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[122].Parent = I[121]
  I[123] = Instance.new("ParticleEmitter"); I[123].Name = "Up"
  I[123]:SetAttribute("SimPath", "BoomSky.A.Up")
  soft(I[123], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[123], "Brightness", 6)
  soft(I[123], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[123], "Drag", 1.6)
  soft(I[123], "Enabled", true)
  soft(I[123], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[123], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[123], "FlipbookStartRandom", true)
  soft(I[123], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[123], "LightInfluence", 0)
  soft(I[123], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[123], "Rate", 0)
  soft(I[123], "Rotation", NumberRange.new(90, 90))
  soft(I[123], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.15, 1.35, 0.54), NumberSequenceKeypoint.new(0.7, 0.99, 0.36), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[123], "Speed", NumberRange.new(61.2, 126))
  soft(I[123], "SpreadAngle", Vector2.new(42, 42))
  I[123].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[123], "ZOffset", 1)
  I[123].Rate = 0
  I[123].Parent = I[122]
  I[124] = Instance.new("ParticleEmitter"); I[124].Name = "Glitter"
  I[124]:SetAttribute("SimPath", "BoomSky.A.Glitter")
  soft(I[124], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[124], "Brightness", 4)
  soft(I[124], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[124], "Drag", 1.6)
  soft(I[124], "Enabled", true)
  soft(I[124], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[124], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[124], "FlipbookStartRandom", true)
  soft(I[124], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[124], "LightEmission", 1)
  soft(I[124], "LightInfluence", 0)
  soft(I[124], "Rate", 0)
  soft(I[124], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[124], "Rotation", NumberRange.new(0, 360))
  soft(I[124], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.63, 0.225), NumberSequenceKeypoint.new(0.7, 0.36, 0.135), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[124], "Speed", NumberRange.new(25.2, 72))
  soft(I[124], "SpreadAngle", Vector2.new(70, 70))
  I[124].Texture = tex(assets, "sim:impact_star4_2x2")
  I[124].Rate = 0
  I[124].Parent = I[122]
  I[125] = Instance.new("Part"); I[125].Name = "Boom2"
  I[125]:SetAttribute("SimPath", "Boom2")
  soft(I[125], "CFrame", CFrame.new(0, 4.5, -1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[125], "Size", Vector3.new(1.92, 1.92, 1.92))
  soft(I[125], "Transparency", 1)
  soft(I[125], "Shape", Enum.PartType.Ball)
  I[125].Anchored = true; I[125].CanCollide = false; I[125].CanQuery = false; I[125].CanTouch = false; I[125].CastShadow = false
  I[125].Parent = folder
  I[126] = Instance.new("Attachment"); I[126].Name = "A"
  I[126]:SetAttribute("SimPath", "Boom2.A")
  soft(I[126], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[126].Parent = I[125]
  I[127] = Instance.new("ParticleEmitter"); I[127].Name = "Flash"
  I[127]:SetAttribute("SimPath", "Boom2.A.Flash")
  soft(I[127], "Brightness", 4)
  soft(I[127], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[127], "Enabled", true)
  soft(I[127], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[127], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[127], "FlipbookStartRandom", true)
  soft(I[127], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[127], "LightEmission", 1)
  soft(I[127], "LightInfluence", 0)
  soft(I[127], "Rate", 0)
  soft(I[127], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(1, 5.4, 0)}))
  soft(I[127], "Speed", NumberRange.new(0, 0))
  I[127].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[127], "ZOffset", 6)
  I[127].Rate = 0
  I[127].Parent = I[126]
  I[128] = Instance.new("ParticleEmitter"); I[128].Name = "Star"
  I[128]:SetAttribute("SimPath", "Boom2.A.Star")
  soft(I[128], "Brightness", 7)
  soft(I[128], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[128], "Enabled", true)
  soft(I[128], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[128], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[128], "FlipbookBlendFrames", false)
  soft(I[128], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[128], "LightInfluence", 0)
  soft(I[128], "Rate", 0)
  soft(I[128], "Rotation", NumberRange.new(0, 360))
  soft(I[128], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.6, 0), NumberSequenceKeypoint.new(1, 9, 0)}))
  soft(I[128], "Speed", NumberRange.new(0, 0))
  I[128].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[128], "ZOffset", 3)
  I[128].Rate = 0
  I[128].Parent = I[126]
  I[129] = Instance.new("ParticleEmitter"); I[129].Name = "Dark"
  I[129]:SetAttribute("SimPath", "Boom2.A.Dark")
  soft(I[129], "Brightness", 3)
  soft(I[129], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[129], "Enabled", true)
  soft(I[129], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[129], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[129], "FlipbookBlendFrames", false)
  soft(I[129], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[129], "LightInfluence", 0)
  soft(I[129], "Rate", 0)
  soft(I[129], "Rotation", NumberRange.new(0, 360))
  soft(I[129], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.8, 0), NumberSequenceKeypoint.new(1, 10.5, 0)}))
  soft(I[129], "Speed", NumberRange.new(0, 0))
  I[129].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[129], "ZOffset", 0.5)
  I[129].Rate = 0
  I[129].Parent = I[126]
  I[130] = Instance.new("ParticleEmitter"); I[130].Name = "Needles"
  I[130]:SetAttribute("SimPath", "Boom2.Needles")
  soft(I[130], "Brightness", 4.5)
  soft(I[130], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[130], "Drag", 5)
  soft(I[130], "Enabled", true)
  soft(I[130], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[130], "LightEmission", 0.5)
  soft(I[130], "LightInfluence", 0)
  soft(I[130], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[130], "Rate", 0)
  soft(I[130], "Rotation", NumberRange.new(90, 90))
  soft(I[130], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[130], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.5, 0.54), NumberSequenceKeypoint.new(0.6, 1.02, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[130], "Speed", NumberRange.new(50.4, 100.8))
  soft(I[130], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[130].Texture = tex(assets, "sim:spark_needle")
  soft(I[130], "ZOffset", 2)
  I[130].Rate = 0
  I[130].Parent = I[125]
  I[131] = Instance.new("ParticleEmitter"); I[131].Name = "Slivers"
  I[131]:SetAttribute("SimPath", "Boom2.Slivers")
  soft(I[131], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[131], "Brightness", 6)
  soft(I[131], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[131], "Drag", 2.4)
  soft(I[131], "Enabled", true)
  soft(I[131], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[131], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[131], "FlipbookStartRandom", true)
  soft(I[131], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[131], "LightInfluence", 0)
  soft(I[131], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[131], "Rate", 0)
  soft(I[131], "Rotation", NumberRange.new(90, 90))
  soft(I[131], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[131], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(0.12, 1.02, 0.42), NumberSequenceKeypoint.new(0.7, 0.84, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[131], "Speed", NumberRange.new(24, 62.4))
  I[131].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[131], "ZOffset", 2.5)
  I[131].Rate = 0
  I[131].Parent = I[125]
  I[132] = Instance.new("ParticleEmitter"); I[132].Name = "Mist"
  I[132]:SetAttribute("SimPath", "Boom2.Mist")
  soft(I[132], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[132], "Brightness", 4)
  soft(I[132], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[132], "Drag", 3)
  soft(I[132], "Enabled", true)
  soft(I[132], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[132], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[132], "FlipbookBlendFrames", false)
  soft(I[132], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[132], "LightInfluence", 0.1)
  soft(I[132], "Rate", 0)
  soft(I[132], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[132], "Rotation", NumberRange.new(0, 360))
  soft(I[132], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[132], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.08, 0), NumberSequenceKeypoint.new(1, 3.6, 0.84)}))
  soft(I[132], "Speed", NumberRange.new(7.2, 19.2))
  I[132].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[132], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[132], "ZOffset", -1)
  I[132].Rate = 0
  I[132].Parent = I[125]
  I[133] = Instance.new("Part"); I[133].Name = "Boom2Sky"
  I[133]:SetAttribute("SimPath", "Boom2Sky")
  soft(I[133], "CFrame", CFrame.new(0, 4.5, -1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[133], "Size", Vector3.new(1, 1, 1))
  soft(I[133], "Transparency", 1)
  I[133].Anchored = true; I[133].CanCollide = false; I[133].CanQuery = false; I[133].CanTouch = false; I[133].CastShadow = false
  I[133].Parent = folder
  I[134] = Instance.new("Attachment"); I[134].Name = "A"
  I[134]:SetAttribute("SimPath", "Boom2Sky.A")
  soft(I[134], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[134].Parent = I[133]
  I[135] = Instance.new("ParticleEmitter"); I[135].Name = "Up"
  I[135]:SetAttribute("SimPath", "Boom2Sky.A.Up")
  soft(I[135], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[135], "Brightness", 6)
  soft(I[135], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[135], "Drag", 1.6)
  soft(I[135], "Enabled", true)
  soft(I[135], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[135], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[135], "FlipbookStartRandom", true)
  soft(I[135], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[135], "LightInfluence", 0)
  soft(I[135], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[135], "Rate", 0)
  soft(I[135], "Rotation", NumberRange.new(90, 90))
  soft(I[135], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.24, 0), NumberSequenceKeypoint.new(0.15, 0.9, 0.36), NumberSequenceKeypoint.new(0.7, 0.66, 0.24), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[135], "Speed", NumberRange.new(40.8, 84))
  soft(I[135], "SpreadAngle", Vector2.new(42, 42))
  I[135].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[135], "ZOffset", 1)
  I[135].Rate = 0
  I[135].Parent = I[134]
  I[136] = Instance.new("ParticleEmitter"); I[136].Name = "Glitter"
  I[136]:SetAttribute("SimPath", "Boom2Sky.A.Glitter")
  soft(I[136], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[136], "Brightness", 4)
  soft(I[136], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[136], "Drag", 1.6)
  soft(I[136], "Enabled", true)
  soft(I[136], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[136], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[136], "FlipbookStartRandom", true)
  soft(I[136], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[136], "LightEmission", 1)
  soft(I[136], "LightInfluence", 0)
  soft(I[136], "Rate", 0)
  soft(I[136], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[136], "Rotation", NumberRange.new(0, 360))
  soft(I[136], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.42, 0.15), NumberSequenceKeypoint.new(0.7, 0.24, 0.09), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[136], "Speed", NumberRange.new(16.8, 48))
  soft(I[136], "SpreadAngle", Vector2.new(70, 70))
  I[136].Texture = tex(assets, "sim:impact_star4_2x2")
  I[136].Rate = 0
  I[136].Parent = I[134]
  I[137] = Instance.new("Part"); I[137].Name = "Wave2"
  I[137]:SetAttribute("SimPath", "Wave2")
  soft(I[137], "CFrame", CFrame.new(0, 0.45, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[137], "Size", Vector3.new(5.76, 0.1, 5.76))
  soft(I[137], "Transparency", 1)
  I[137].Anchored = true; I[137].CanCollide = false; I[137].CanQuery = false; I[137].CanTouch = false; I[137].CastShadow = false
  I[137].Parent = folder
  I[138] = Instance.new("Attachment"); I[138].Name = "A"
  I[138]:SetAttribute("SimPath", "Wave2.A")
  soft(I[138], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[138].Parent = I[137]
  I[139] = Instance.new("ParticleEmitter"); I[139].Name = "Ring0"
  I[139]:SetAttribute("SimPath", "Wave2.A.Ring0")
  soft(I[139], "Brightness", 5)
  soft(I[139], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[139], "Enabled", true)
  soft(I[139], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[139], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[139], "FlipbookBlendFrames", false)
  soft(I[139], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[139], "LightEmission", 0.2)
  soft(I[139], "LightInfluence", 0)
  soft(I[139], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[139], "Rate", 0)
  soft(I[139], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.8, 0), NumberSequenceKeypoint.new(1, 24, 0)}))
  soft(I[139], "Speed", NumberRange.new(0.01, 0.01))
  I[139].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[139], "ZOffset", 0.3)
  I[139].Rate = 0
  I[139].Parent = I[138]
  I[140] = Instance.new("ParticleEmitter"); I[140].Name = "Ring1"
  I[140]:SetAttribute("SimPath", "Wave2.A.Ring1")
  soft(I[140], "Brightness", 5)
  soft(I[140], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[140], "Enabled", true)
  soft(I[140], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[140], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[140], "FlipbookBlendFrames", false)
  soft(I[140], "Lifetime", NumberRange.new(0.52, 0.52))
  soft(I[140], "LightEmission", 0.2)
  soft(I[140], "LightInfluence", 0)
  soft(I[140], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[140], "Rate", 0)
  soft(I[140], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.8, 0), NumberSequenceKeypoint.new(1, 18.72, 0)}))
  soft(I[140], "Speed", NumberRange.new(0.01, 0.01))
  I[140].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[140], "ZOffset", 0.25)
  I[140].Rate = 0
  I[140].Parent = I[138]
  I[141] = Instance.new("ParticleEmitter"); I[141].Name = "Race"
  I[141]:SetAttribute("SimPath", "Wave2.Race")
  soft(I[141], "Brightness", 4)
  soft(I[141], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[141], "Drag", 5)
  soft(I[141], "Enabled", true)
  soft(I[141], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[141], "LightEmission", 0.6)
  soft(I[141], "LightInfluence", 0)
  soft(I[141], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[141], "Rate", 0)
  soft(I[141], "Rotation", NumberRange.new(90, 90))
  soft(I[141], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[141], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[141], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.072, 1.152), NumberSequenceKeypoint.new(0.5, 2.304, 0.768), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[141], "Speed", NumberRange.new(57.6, 126.72))
  soft(I[141], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[141].Texture = tex(assets, "sim:spark_needle")
  I[141].Rate = 0
  I[141].Parent = I[137]
  I[142] = Instance.new("Part"); I[142].Name = "Wave2Snow"
  I[142]:SetAttribute("SimPath", "Wave2Snow")
  soft(I[142], "CFrame", CFrame.new(0, 4.416, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[142], "Size", Vector3.new(9.6, 0.5, 9.6))
  soft(I[142], "Transparency", 1)
  I[142].Anchored = true; I[142].CanCollide = false; I[142].CanQuery = false; I[142].CanTouch = false; I[142].CastShadow = false
  I[142].Parent = folder
  I[143] = Instance.new("ParticleEmitter"); I[143].Name = "Puffs"
  I[143]:SetAttribute("SimPath", "Wave2Snow.Puffs")
  soft(I[143], "Acceleration", Vector3.new(0, 3, 0))
  soft(I[143], "Brightness", 4.5)
  soft(I[143], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[143], "Drag", 3)
  soft(I[143], "Enabled", true)
  soft(I[143], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[143], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[143], "FlipbookBlendFrames", false)
  soft(I[143], "Lifetime", NumberRange.new(0.55, 1))
  soft(I[143], "LightInfluence", 0)
  soft(I[143], "Rate", 0)
  soft(I[143], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[143], "Rotation", NumberRange.new(0, 360))
  soft(I[143], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[143], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[143], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.96, 0.384), NumberSequenceKeypoint.new(0.3, 3.264, 0.96), NumberSequenceKeypoint.new(0.6, 2.688, 0.768), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[143], "Speed", NumberRange.new(34.56, 61.44))
  I[143].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[143], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[143].Rate = 0
  I[143].Parent = I[142]
  I[144] = meshPart(assets, "sim:dome"); I[144].Name = "Wave2Dome"
  I[144]:SetAttribute("SimPath", "Wave2Dome")
  soft(I[144], "CFrame", CFrame.new(0, 0.1, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[144], "Size", Vector3.new(2, 1, 2))
  soft(I[144], "Color", Color3.new(1, 1, 1))
  soft(I[144], "Material", Enum.Material.SmoothPlastic)
  soft(I[144], "Transparency", 1)
  pcall(function() I[144].DoubleSided = true end)
  I[144].Anchored = true; I[144].CanCollide = false; I[144].CanQuery = false; I[144].CanTouch = false; I[144].CastShadow = false
  I[144].Parent = folder
  I[145] = Instance.new("SurfaceAppearance"); I[145].Name = "Look"
  I[145]:SetAttribute("SimPath", "Wave2Dome.Look")
  soft(I[145], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[145], "Color", Color3.new(0.16, 0.68, 1))
  I[145].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[145], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[145], "EmissiveStrength", 2.2)
  soft(I[145], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[145].Parent = I[144]
  I[146] = Instance.new("Part"); I[146].Name = "Wave3"
  I[146]:SetAttribute("SimPath", "Wave3")
  soft(I[146], "CFrame", CFrame.new(0, 0.45, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[146], "Size", Vector3.new(4.08, 0.1, 4.08))
  soft(I[146], "Transparency", 1)
  I[146].Anchored = true; I[146].CanCollide = false; I[146].CanQuery = false; I[146].CanTouch = false; I[146].CastShadow = false
  I[146].Parent = folder
  I[147] = Instance.new("Attachment"); I[147].Name = "A"
  I[147]:SetAttribute("SimPath", "Wave3.A")
  soft(I[147], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[147].Parent = I[146]
  I[148] = Instance.new("ParticleEmitter"); I[148].Name = "Ring0"
  I[148]:SetAttribute("SimPath", "Wave3.A.Ring0")
  soft(I[148], "Brightness", 5)
  soft(I[148], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[148], "Enabled", true)
  soft(I[148], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[148], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[148], "FlipbookBlendFrames", false)
  soft(I[148], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[148], "LightEmission", 0.2)
  soft(I[148], "LightInfluence", 0)
  soft(I[148], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[148], "Rate", 0)
  soft(I[148], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.4, 0), NumberSequenceKeypoint.new(1, 17, 0)}))
  soft(I[148], "Speed", NumberRange.new(0.01, 0.01))
  I[148].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[148], "ZOffset", 0.3)
  I[148].Rate = 0
  I[148].Parent = I[147]
  I[149] = Instance.new("ParticleEmitter"); I[149].Name = "Ring1"
  I[149]:SetAttribute("SimPath", "Wave3.A.Ring1")
  soft(I[149], "Brightness", 5)
  soft(I[149], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[149], "Enabled", true)
  soft(I[149], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[149], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[149], "FlipbookBlendFrames", false)
  soft(I[149], "Lifetime", NumberRange.new(0.52, 0.52))
  soft(I[149], "LightEmission", 0.2)
  soft(I[149], "LightInfluence", 0)
  soft(I[149], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[149], "Rate", 0)
  soft(I[149], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.4, 0), NumberSequenceKeypoint.new(1, 13.26, 0)}))
  soft(I[149], "Speed", NumberRange.new(0.01, 0.01))
  I[149].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[149], "ZOffset", 0.25)
  I[149].Rate = 0
  I[149].Parent = I[147]
  I[150] = Instance.new("ParticleEmitter"); I[150].Name = "Race"
  I[150]:SetAttribute("SimPath", "Wave3.Race")
  soft(I[150], "Brightness", 4)
  soft(I[150], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[150], "Drag", 5)
  soft(I[150], "Enabled", true)
  soft(I[150], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[150], "LightEmission", 0.6)
  soft(I[150], "LightInfluence", 0)
  soft(I[150], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[150], "Rate", 0)
  soft(I[150], "Rotation", NumberRange.new(90, 90))
  soft(I[150], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[150], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[150], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.176, 0.816), NumberSequenceKeypoint.new(0.5, 1.632, 0.544), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[150], "Speed", NumberRange.new(40.8, 89.76))
  soft(I[150], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[150].Texture = tex(assets, "sim:spark_needle")
  I[150].Rate = 0
  I[150].Parent = I[146]
  I[151] = Instance.new("Part"); I[151].Name = "Wave3Snow"
  I[151]:SetAttribute("SimPath", "Wave3Snow")
  soft(I[151], "CFrame", CFrame.new(0, 3.128, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[151], "Size", Vector3.new(6.8, 0.5, 6.8))
  soft(I[151], "Transparency", 1)
  I[151].Anchored = true; I[151].CanCollide = false; I[151].CanQuery = false; I[151].CanTouch = false; I[151].CastShadow = false
  I[151].Parent = folder
  I[152] = Instance.new("ParticleEmitter"); I[152].Name = "Puffs"
  I[152]:SetAttribute("SimPath", "Wave3Snow.Puffs")
  soft(I[152], "Acceleration", Vector3.new(0, 3, 0))
  soft(I[152], "Brightness", 4.5)
  soft(I[152], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[152], "Drag", 3)
  soft(I[152], "Enabled", true)
  soft(I[152], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[152], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[152], "FlipbookBlendFrames", false)
  soft(I[152], "Lifetime", NumberRange.new(0.55, 1))
  soft(I[152], "LightInfluence", 0)
  soft(I[152], "Rate", 0)
  soft(I[152], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[152], "Rotation", NumberRange.new(0, 360))
  soft(I[152], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[152], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[152], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.68, 0.272), NumberSequenceKeypoint.new(0.3, 2.312, 0.68), NumberSequenceKeypoint.new(0.6, 1.904, 0.544), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[152], "Speed", NumberRange.new(24.48, 43.52))
  I[152].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[152], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[152].Rate = 0
  I[152].Parent = I[151]
  I[153] = meshPart(assets, "sim:crater_rim"); I[153].Name = "Crater"
  I[153]:SetAttribute("SimPath", "Crater")
  soft(I[153], "CFrame", CFrame.new(0.0483, 0, -0.9691, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387))
  soft(I[153], "Size", Vector3.new(7.0279, 0.05, 7.301))
  soft(I[153], "Color", Color3.new(1, 1, 1))
  soft(I[153], "Material", Enum.Material.SmoothPlastic)
  soft(I[153], "Transparency", 1)
  pcall(function() I[153].DoubleSided = true end)
  I[153].Anchored = true; I[153].CanCollide = false; I[153].CanQuery = false; I[153].CanTouch = false; I[153].CastShadow = false
  I[153].Parent = folder
  I[154] = Instance.new("SurfaceAppearance"); I[154].Name = "Look"
  I[154]:SetAttribute("SimPath", "Crater.Look")
  soft(I[154], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[154], "Color", Color3.new(0.55, 0.78, 1))
  I[154].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[154], tex(assets, "sim:stone_cel__em"))
  soft(I[154], "EmissiveStrength", 0)
  I[154].Parent = I[153]
  I[155] = meshPart(assets, "sim:plane"); I[155].Name = "Sign0"
  I[155]:SetAttribute("SimPath", "Sign0")
  soft(I[155], "CFrame", CFrame.new(0, 0.3, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[155], "Size", Vector3.new(2.72, 0.05, 2.72))
  soft(I[155], "Color", Color3.new(1, 1, 1))
  soft(I[155], "Material", Enum.Material.SmoothPlastic)
  soft(I[155], "Transparency", 1)
  pcall(function() I[155].DoubleSided = true end)
  I[155].Anchored = true; I[155].CanCollide = false; I[155].CanQuery = false; I[155].CanTouch = false; I[155].CastShadow = false
  I[155].Parent = folder
  I[156] = Instance.new("SurfaceAppearance"); I[156].Name = "Look"
  I[156]:SetAttribute("SimPath", "Sign0.Look")
  soft(I[156], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[156], "Color", Color3.new(0.16, 0.68, 1))
  I[156].ColorMap = tex(assets, "sim:cc_sign")
  emissiveMask(I[156], tex(assets, "sim:cc_sign__em"))
  soft(I[156], "EmissiveStrength", 2)
  soft(I[156], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[156].Parent = I[155]
  I[157] = meshPart(assets, "sim:plane"); I[157].Name = "Sign1"
  I[157]:SetAttribute("SimPath", "Sign1")
  soft(I[157], "CFrame", CFrame.new(0, 0.33, -1, 0.866, 0, 0.5, 0, 1, 0, -0.5, 0, 0.866))
  soft(I[157], "Size", Vector3.new(1.632, 0.05, 1.632))
  soft(I[157], "Color", Color3.new(1, 1, 1))
  soft(I[157], "Material", Enum.Material.SmoothPlastic)
  soft(I[157], "Transparency", 1)
  pcall(function() I[157].DoubleSided = true end)
  I[157].Anchored = true; I[157].CanCollide = false; I[157].CanQuery = false; I[157].CanTouch = false; I[157].CastShadow = false
  I[157].Parent = folder
  I[158] = Instance.new("SurfaceAppearance"); I[158].Name = "Look"
  I[158]:SetAttribute("SimPath", "Sign1.Look")
  soft(I[158], "AlphaMode", Enum.AlphaMode.Transparency)
  I[158].ColorMap = tex(assets, "sim:cc_sign")
  emissiveMask(I[158], tex(assets, "sim:cc_sign__em"))
  soft(I[158], "EmissiveStrength", 2.4)
  I[158].Parent = I[157]
  I[159] = meshPart(assets, "sim:plane"); I[159].Name = "Sign2"
  I[159]:SetAttribute("SimPath", "Sign2")
  soft(I[159], "CFrame", CFrame.new(0, 0.36, -1, 0.5, 0, 0.866, 0, 1, 0, -0.866, 0, 0.5))
  soft(I[159], "Size", Vector3.new(3.264, 0.05, 3.264))
  soft(I[159], "Color", Color3.new(1, 1, 1))
  soft(I[159], "Material", Enum.Material.SmoothPlastic)
  soft(I[159], "Transparency", 1)
  pcall(function() I[159].DoubleSided = true end)
  I[159].Anchored = true; I[159].CanCollide = false; I[159].CanQuery = false; I[159].CanTouch = false; I[159].CastShadow = false
  I[159].Parent = folder
  I[160] = Instance.new("SurfaceAppearance"); I[160].Name = "Look"
  I[160]:SetAttribute("SimPath", "Sign2.Look")
  soft(I[160], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[160], "Color", Color3.new(0.05, 0.3, 1))
  I[160].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[160], tex(assets, "sim:glow_falloff__em"))
  soft(I[160], "EmissiveStrength", 1.6)
  soft(I[160], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[160].Parent = I[159]
  I[161] = meshPart(assets, "sim:cc_chunk_0"); I[161].Name = "Bit0"
  I[161]:SetAttribute("SimPath", "Bit0")
  soft(I[161], "CFrame", CFrame.new(-0.152, 3.0831, -3.5601, -0.9998, 0, -0.0175, -0.0007, 0.9992, 0.0404, 0.0175, 0.0404, -0.999))
  soft(I[161], "Size", Vector3.new(0.791, 1.2727, 0.717))
  soft(I[161], "Color", Color3.new(1, 1, 1))
  soft(I[161], "Material", Enum.Material.SmoothPlastic)
  soft(I[161], "Transparency", 1)
  pcall(function() I[161].DoubleSided = true end)
  I[161].Anchored = true; I[161].CanCollide = false; I[161].CanQuery = false; I[161].CanTouch = false; I[161].CastShadow = false
  I[161].Parent = folder
  I[162] = Instance.new("SurfaceAppearance"); I[162].Name = "Look"
  I[162]:SetAttribute("SimPath", "Bit0.Look")
  soft(I[162], "Color", Color3.new(1.0746, 0.8702, 0.9886))
  I[162].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[162], tex(assets, "sim:cc_ice__em"))
  soft(I[162], "EmissiveStrength", 1.1)
  soft(I[162], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[162].Parent = I[161]
  I[163] = meshPart(assets, "sim:cc_chunk_1"); I[163].Name = "Bit1"
  I[163]:SetAttribute("SimPath", "Bit1")
  soft(I[163], "CFrame", CFrame.new(0.0075, 3.5543, -3.8915, -0.7445, 0, 0.6676, -0.6599, 0.1515, -0.7359, -0.1012, -0.9885, -0.1128))
  soft(I[163], "Size", Vector3.new(0.592, 0.9201, 0.4554))
  soft(I[163], "Color", Color3.new(1, 1, 1))
  soft(I[163], "Material", Enum.Material.SmoothPlastic)
  soft(I[163], "Transparency", 1)
  pcall(function() I[163].DoubleSided = true end)
  I[163].Anchored = true; I[163].CanCollide = false; I[163].CanQuery = false; I[163].CanTouch = false; I[163].CastShadow = false
  I[163].Parent = folder
  I[164] = Instance.new("SurfaceAppearance"); I[164].Name = "Look"
  I[164]:SetAttribute("SimPath", "Bit1.Look")
  soft(I[164], "Color", Color3.new(1.0365, 0.8754, 0.9228))
  I[164].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[164], tex(assets, "sim:cc_ice__em"))
  soft(I[164], "EmissiveStrength", 1.1)
  soft(I[164], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[164].Parent = I[163]
  I[165] = meshPart(assets, "sim:cc_chunk_2"); I[165].Name = "Bit2"
  I[165]:SetAttribute("SimPath", "Bit2")
  soft(I[165], "CFrame", CFrame.new(0.4637, 3.5276, -4.5343, -0.9986, 0, 0.0521, 0.0359, -0.7239, 0.689, 0.0377, 0.6899, 0.7229))
  soft(I[165], "Size", Vector3.new(0.7501, 1.0107, 0.6935))
  soft(I[165], "Color", Color3.new(1, 1, 1))
  soft(I[165], "Material", Enum.Material.SmoothPlastic)
  soft(I[165], "Transparency", 1)
  pcall(function() I[165].DoubleSided = true end)
  I[165].Anchored = true; I[165].CanCollide = false; I[165].CanQuery = false; I[165].CanTouch = false; I[165].CastShadow = false
  I[165].Parent = folder
  I[166] = Instance.new("SurfaceAppearance"); I[166].Name = "Look"
  I[166]:SetAttribute("SimPath", "Bit2.Look")
  soft(I[166], "Color", Color3.new(0.8559, 0.9562, 1.0766))
  I[166].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[166], tex(assets, "sim:cc_ice__em"))
  soft(I[166], "EmissiveStrength", 1.1)
  soft(I[166], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[166].Parent = I[165]
  I[167] = meshPart(assets, "sim:cc_chunk_0"); I[167].Name = "Bit3"
  I[167]:SetAttribute("SimPath", "Bit3")
  soft(I[167], "CFrame", CFrame.new(-0.579, 3.0509, -4.0039, -0.8766, 0, 0.4812, -0.2293, 0.8791, -0.4178, -0.423, -0.4766, -0.7706))
  soft(I[167], "Size", Vector3.new(0.8391, 1.3501, 0.7606))
  soft(I[167], "Color", Color3.new(1, 1, 1))
  soft(I[167], "Material", Enum.Material.SmoothPlastic)
  soft(I[167], "Transparency", 1)
  pcall(function() I[167].DoubleSided = true end)
  I[167].Anchored = true; I[167].CanCollide = false; I[167].CanQuery = false; I[167].CanTouch = false; I[167].CastShadow = false
  I[167].Parent = folder
  I[168] = Instance.new("SurfaceAppearance"); I[168].Name = "Look"
  I[168]:SetAttribute("SimPath", "Bit3.Look")
  soft(I[168], "Color", Color3.new(0.9495, 1.0097, 0.8734))
  I[168].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[168], tex(assets, "sim:cc_ice__em"))
  soft(I[168], "EmissiveStrength", 1.1)
  soft(I[168], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[168].Parent = I[167]
  I[169] = meshPart(assets, "sim:cc_chunk_1"); I[169].Name = "Bit4"
  I[169]:SetAttribute("SimPath", "Bit4")
  soft(I[169], "CFrame", CFrame.new(0.5939, 3.5988, -4.4544, 0.9528, 0, -0.3035, 0.2917, -0.2762, 0.9158, -0.0838, -0.9611, -0.2631))
  soft(I[169], "Size", Vector3.new(0.6943, 1.0791, 0.534))
  soft(I[169], "Color", Color3.new(1, 1, 1))
  soft(I[169], "Material", Enum.Material.SmoothPlastic)
  soft(I[169], "Transparency", 1)
  pcall(function() I[169].DoubleSided = true end)
  I[169].Anchored = true; I[169].CanCollide = false; I[169].CanQuery = false; I[169].CanTouch = false; I[169].CastShadow = false
  I[169].Parent = folder
  I[170] = Instance.new("SurfaceAppearance"); I[170].Name = "Look"
  I[170]:SetAttribute("SimPath", "Bit4.Look")
  soft(I[170], "Color", Color3.new(0.9092, 1.0028, 0.8608))
  I[170].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[170], tex(assets, "sim:cc_ice__em"))
  soft(I[170], "EmissiveStrength", 1.1)
  soft(I[170], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[170].Parent = I[169]
  I[171] = meshPart(assets, "sim:cc_chunk_2"); I[171].Name = "Bit5"
  I[171]:SetAttribute("SimPath", "Bit5")
  soft(I[171], "CFrame", CFrame.new(-0.1174, 3.5916, -3.9107, 0.3052, 0, -0.9523, -0.1096, 0.9933, -0.0351, 0.9459, 0.1151, 0.3032))
  soft(I[171], "Size", Vector3.new(0.9391, 1.2653, 0.8683))
  soft(I[171], "Color", Color3.new(1, 1, 1))
  soft(I[171], "Material", Enum.Material.SmoothPlastic)
  soft(I[171], "Transparency", 1)
  pcall(function() I[171].DoubleSided = true end)
  I[171].Anchored = true; I[171].CanCollide = false; I[171].CanQuery = false; I[171].CanTouch = false; I[171].CastShadow = false
  I[171].Parent = folder
  I[172] = Instance.new("SurfaceAppearance"); I[172].Name = "Look"
  I[172]:SetAttribute("SimPath", "Bit5.Look")
  soft(I[172], "Color", Color3.new(0.9322, 0.9584, 0.9034))
  I[172].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[172], tex(assets, "sim:cc_ice__em"))
  soft(I[172], "EmissiveStrength", 1.1)
  soft(I[172], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[172].Parent = I[171]
  I[173] = meshPart(assets, "sim:cc_chunk_0"); I[173].Name = "Bit6"
  I[173]:SetAttribute("SimPath", "Bit6")
  soft(I[173], "CFrame", CFrame.new(-0.0032, 3.4257, -4.3021, -0.891, 0, 0.454, -0.4526, -0.0777, -0.8883, 0.0353, -0.997, 0.0693))
  soft(I[173], "Size", Vector3.new(1.0068, 1.6199, 0.9126))
  soft(I[173], "Color", Color3.new(1, 1, 1))
  soft(I[173], "Material", Enum.Material.SmoothPlastic)
  soft(I[173], "Transparency", 1)
  pcall(function() I[173].DoubleSided = true end)
  I[173].Anchored = true; I[173].CanCollide = false; I[173].CanQuery = false; I[173].CanTouch = false; I[173].CastShadow = false
  I[173].Parent = folder
  I[174] = Instance.new("SurfaceAppearance"); I[174].Name = "Look"
  I[174]:SetAttribute("SimPath", "Bit6.Look")
  soft(I[174], "Color", Color3.new(0.9077, 1.091, 0.9502))
  I[174].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[174], tex(assets, "sim:cc_ice__em"))
  soft(I[174], "EmissiveStrength", 1.1)
  soft(I[174], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[174].Parent = I[173]
  I[175] = meshPart(assets, "sim:cc_chunk_1"); I[175].Name = "Bit7"
  I[175]:SetAttribute("SimPath", "Bit7")
  soft(I[175], "CFrame", CFrame.new(-0.3927, 3.5679, -3.4166, 0.9972, 0, 0.0745, -0.0463, -0.7841, 0.6189, 0.0584, -0.6206, -0.7819))
  soft(I[175], "Size", Vector3.new(1.1537, 1.7932, 0.8875))
  soft(I[175], "Color", Color3.new(1, 1, 1))
  soft(I[175], "Material", Enum.Material.SmoothPlastic)
  soft(I[175], "Transparency", 1)
  pcall(function() I[175].DoubleSided = true end)
  I[175].Anchored = true; I[175].CanCollide = false; I[175].CanQuery = false; I[175].CanTouch = false; I[175].CastShadow = false
  I[175].Parent = folder
  I[176] = Instance.new("SurfaceAppearance"); I[176].Name = "Look"
  I[176]:SetAttribute("SimPath", "Bit7.Look")
  soft(I[176], "Color", Color3.new(0.8652, 0.9022, 0.9472))
  I[176].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[176], tex(assets, "sim:cc_ice__em"))
  soft(I[176], "EmissiveStrength", 1.1)
  soft(I[176], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[176].Parent = I[175]
  I[177] = meshPart(assets, "sim:cc_chunk_2"); I[177].Name = "Bit8"
  I[177]:SetAttribute("SimPath", "Bit8")
  soft(I[177], "CFrame", CFrame.new(-0.5213, 3.2708, -3.7554, -0.7417, 0, 0.6707, -0.668, 0.0889, -0.7388, -0.0596, -0.996, -0.066))
  soft(I[177], "Size", Vector3.new(1.1227, 1.5127, 1.0381))
  soft(I[177], "Color", Color3.new(1, 1, 1))
  soft(I[177], "Material", Enum.Material.SmoothPlastic)
  soft(I[177], "Transparency", 1)
  pcall(function() I[177].DoubleSided = true end)
  I[177].Anchored = true; I[177].CanCollide = false; I[177].CanQuery = false; I[177].CanTouch = false; I[177].CastShadow = false
  I[177].Parent = folder
  I[178] = Instance.new("SurfaceAppearance"); I[178].Name = "Look"
  I[178]:SetAttribute("SimPath", "Bit8.Look")
  soft(I[178], "Color", Color3.new(1.0718, 0.8923, 1.0289))
  I[178].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[178], tex(assets, "sim:cc_ice__em"))
  soft(I[178], "EmissiveStrength", 1.1)
  soft(I[178], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[178].Parent = I[177]
  I[179] = meshPart(assets, "sim:cc_chunk_0"); I[179].Name = "Bit9"
  I[179]:SetAttribute("SimPath", "Bit9")
  soft(I[179], "CFrame", CFrame.new(0.3362, 3.1334, -4.5844, -0.9632, 0, 0.2687, 0.2401, 0.4492, 0.8606, -0.1207, 0.8934, -0.4327))
  soft(I[179], "Size", Vector3.new(0.5538, 0.8911, 0.502))
  soft(I[179], "Color", Color3.new(1, 1, 1))
  soft(I[179], "Material", Enum.Material.SmoothPlastic)
  soft(I[179], "Transparency", 1)
  pcall(function() I[179].DoubleSided = true end)
  I[179].Anchored = true; I[179].CanCollide = false; I[179].CanQuery = false; I[179].CanTouch = false; I[179].CastShadow = false
  I[179].Parent = folder
  I[180] = Instance.new("SurfaceAppearance"); I[180].Name = "Look"
  I[180]:SetAttribute("SimPath", "Bit9.Look")
  soft(I[180], "Color", Color3.new(0.9898, 0.9471, 0.8933))
  I[180].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[180], tex(assets, "sim:cc_ice__em"))
  soft(I[180], "EmissiveStrength", 1.1)
  soft(I[180], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[180].Parent = I[179]
  I[181] = meshPart(assets, "sim:cc_chunk_1"); I[181].Name = "Bit10"
  I[181]:SetAttribute("SimPath", "Bit10")
  soft(I[181], "CFrame", CFrame.new(0.0445, 3.5457, -4.5213, -0.9651, 0, -0.2618, 0.2046, -0.6237, -0.7544, -0.1633, -0.7816, 0.602))
  soft(I[181], "Size", Vector3.new(0.8601, 1.3369, 0.6616))
  soft(I[181], "Color", Color3.new(1, 1, 1))
  soft(I[181], "Material", Enum.Material.SmoothPlastic)
  soft(I[181], "Transparency", 1)
  pcall(function() I[181].DoubleSided = true end)
  I[181].Anchored = true; I[181].CanCollide = false; I[181].CanQuery = false; I[181].CanTouch = false; I[181].CastShadow = false
  I[181].Parent = folder
  I[182] = Instance.new("SurfaceAppearance"); I[182].Name = "Look"
  I[182]:SetAttribute("SimPath", "Bit10.Look")
  soft(I[182], "Color", Color3.new(0.9251, 1.0312, 1.0302))
  I[182].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[182], tex(assets, "sim:cc_ice__em"))
  soft(I[182], "EmissiveStrength", 1.1)
  soft(I[182], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[182].Parent = I[181]
  I[183] = meshPart(assets, "sim:cc_chunk_2"); I[183].Name = "Bit11"
  I[183]:SetAttribute("SimPath", "Bit11")
  soft(I[183], "CFrame", CFrame.new(-0.3227, 3.4939, -3.7245, 0.7109, 0, -0.7033, 0.4973, -0.7072, 0.5026, -0.4974, -0.707, -0.5027))
  soft(I[183], "Size", Vector3.new(1.2599, 1.6975, 1.1649))
  soft(I[183], "Color", Color3.new(1, 1, 1))
  soft(I[183], "Material", Enum.Material.SmoothPlastic)
  soft(I[183], "Transparency", 1)
  pcall(function() I[183].DoubleSided = true end)
  I[183].Anchored = true; I[183].CanCollide = false; I[183].CanQuery = false; I[183].CanTouch = false; I[183].CastShadow = false
  I[183].Parent = folder
  I[184] = Instance.new("SurfaceAppearance"); I[184].Name = "Look"
  I[184]:SetAttribute("SimPath", "Bit11.Look")
  soft(I[184], "Color", Color3.new(0.859, 0.9992, 1.0033))
  I[184].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[184], tex(assets, "sim:cc_ice__em"))
  soft(I[184], "EmissiveStrength", 1.1)
  soft(I[184], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[184].Parent = I[183]
  I[185] = meshPart(assets, "sim:cc_spike_0"); I[185].Name = "Crest0"
  I[185]:SetAttribute("SimPath", "Crest0")
  soft(I[185], "CFrame", CFrame.new(-4.5186, -2.8378, 2.0613, 0.6764, -0.5592, 0.4793, 0.4563, 0.829, 0.3233, -0.5781, 0, 0.8159))
  soft(I[185], "Size", Vector3.new(2.684, 5.946, 2.913))
  soft(I[185], "Color", Color3.new(1, 1, 1))
  soft(I[185], "Material", Enum.Material.SmoothPlastic)
  soft(I[185], "Transparency", 1)
  pcall(function() I[185].DoubleSided = true end)
  I[185].Anchored = true; I[185].CanCollide = false; I[185].CanQuery = false; I[185].CanTouch = false; I[185].CastShadow = false
  I[185].Parent = folder
  I[186] = Instance.new("SurfaceAppearance"); I[186].Name = "Look"
  I[186]:SetAttribute("SimPath", "Crest0.Look")
  soft(I[186], "Color", Color3.new(0.86, 0.93, 1))
  I[186].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[186], tex(assets, "sim:cc_ice__em"))
  soft(I[186], "EmissiveStrength", 0.22)
  soft(I[186], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[186].Parent = I[185]
  I[187] = meshPart(assets, "sim:cc_spike_0"); I[187].Name = "Crest0Glow"
  I[187]:SetAttribute("SimPath", "Crest0Glow")
  soft(I[187], "CFrame", CFrame.new(-4.5186, -2.8378, 2.0613, 0.6764, -0.5592, 0.4793, 0.4563, 0.829, 0.3233, -0.5781, 0, 0.8159))
  soft(I[187], "Size", Vector3.new(2.8182, 6.2433, 3.0587))
  soft(I[187], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[187], "Material", Enum.Material.Neon)
  soft(I[187], "Transparency", 1)
  pcall(function() I[187].DoubleSided = true end)
  I[187].Anchored = true; I[187].CanCollide = false; I[187].CanQuery = false; I[187].CanTouch = false; I[187].CastShadow = false
  I[187].Parent = folder
  I[188] = Instance.new("Part"); I[188].Name = "Rise0"
  I[188]:SetAttribute("SimPath", "Rise0")
  soft(I[188], "CFrame", CFrame.new(0, 0.45, 1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[188], "Size", Vector3.new(1.92, 0.1, 1.92))
  soft(I[188], "Transparency", 1)
  I[188].Anchored = true; I[188].CanCollide = false; I[188].CanQuery = false; I[188].CanTouch = false; I[188].CastShadow = false
  I[188].Parent = folder
  I[189] = Instance.new("Attachment"); I[189].Name = "A"
  I[189]:SetAttribute("SimPath", "Rise0.A")
  soft(I[189], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[189].Parent = I[188]
  I[190] = Instance.new("ParticleEmitter"); I[190].Name = "Ring0"
  I[190]:SetAttribute("SimPath", "Rise0.A.Ring0")
  soft(I[190], "Brightness", 5)
  soft(I[190], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[190], "Enabled", true)
  soft(I[190], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[190], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[190], "FlipbookBlendFrames", false)
  soft(I[190], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[190], "LightEmission", 0.2)
  soft(I[190], "LightInfluence", 0)
  soft(I[190], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[190], "Rate", 0)
  soft(I[190], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.6, 0), NumberSequenceKeypoint.new(1, 8, 0)}))
  soft(I[190], "Speed", NumberRange.new(0.01, 0.01))
  I[190].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[190], "ZOffset", 0.3)
  I[190].Rate = 0
  I[190].Parent = I[189]
  I[191] = Instance.new("ParticleEmitter"); I[191].Name = "Race"
  I[191]:SetAttribute("SimPath", "Rise0.Race")
  soft(I[191], "Brightness", 4)
  soft(I[191], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[191], "Drag", 5)
  soft(I[191], "Enabled", true)
  soft(I[191], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[191], "LightEmission", 0.6)
  soft(I[191], "LightInfluence", 0)
  soft(I[191], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[191], "Rate", 0)
  soft(I[191], "Rotation", NumberRange.new(90, 90))
  soft(I[191], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[191], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[191], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.024, 0.384), NumberSequenceKeypoint.new(0.5, 0.768, 0.256), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[191], "Speed", NumberRange.new(19.2, 42.24))
  soft(I[191], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[191].Texture = tex(assets, "sim:spark_needle")
  I[191].Rate = 0
  I[191].Parent = I[188]
  I[192] = Instance.new("Part"); I[192].Name = "Rise0Snow"
  I[192]:SetAttribute("SimPath", "Rise0Snow")
  soft(I[192], "CFrame", CFrame.new(0, 1.472, 1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[192], "Size", Vector3.new(3.2, 0.5, 3.2))
  soft(I[192], "Transparency", 1)
  I[192].Anchored = true; I[192].CanCollide = false; I[192].CanQuery = false; I[192].CanTouch = false; I[192].CastShadow = false
  I[192].Parent = folder
  I[193] = Instance.new("ParticleEmitter"); I[193].Name = "Puffs"
  I[193]:SetAttribute("SimPath", "Rise0Snow.Puffs")
  soft(I[193], "Acceleration", Vector3.new(0, 3, 0))
  soft(I[193], "Brightness", 4.5)
  soft(I[193], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[193], "Drag", 3)
  soft(I[193], "Enabled", true)
  soft(I[193], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[193], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[193], "FlipbookBlendFrames", false)
  soft(I[193], "Lifetime", NumberRange.new(0.55, 1))
  soft(I[193], "LightInfluence", 0)
  soft(I[193], "Rate", 0)
  soft(I[193], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[193], "Rotation", NumberRange.new(0, 360))
  soft(I[193], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[193], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[193], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.32, 0.128), NumberSequenceKeypoint.new(0.3, 1.088, 0.32), NumberSequenceKeypoint.new(0.6, 0.896, 0.256), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[193], "Speed", NumberRange.new(11.52, 20.48))
  I[193].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[193], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[193].Rate = 0
  I[193].Parent = I[192]
  I[194] = meshPart(assets, "sim:cc_spike_1"); I[194].Name = "Crest1"
  I[194]:SetAttribute("SimPath", "Crest1")
  soft(I[194], "CFrame", CFrame.new(4.6535, -2.9308, 1.896, -0.4696, 0.5592, -0.6832, 0.3168, 0.829, 0.4608, 0.8241, 0, -0.5665))
  soft(I[194], "Size", Vector3.new(2.022, 5.928, 2.073))
  soft(I[194], "Color", Color3.new(1, 1, 1))
  soft(I[194], "Material", Enum.Material.SmoothPlastic)
  soft(I[194], "Transparency", 1)
  pcall(function() I[194].DoubleSided = true end)
  I[194].Anchored = true; I[194].CanCollide = false; I[194].CanQuery = false; I[194].CanTouch = false; I[194].CastShadow = false
  I[194].Parent = folder
  I[195] = Instance.new("SurfaceAppearance"); I[195].Name = "Look"
  I[195]:SetAttribute("SimPath", "Crest1.Look")
  soft(I[195], "Color", Color3.new(0.86, 0.93, 1))
  I[195].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[195], tex(assets, "sim:cc_ice__em"))
  soft(I[195], "EmissiveStrength", 0.22)
  soft(I[195], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[195].Parent = I[194]
  I[196] = meshPart(assets, "sim:cc_spike_1"); I[196].Name = "Crest1Glow"
  I[196]:SetAttribute("SimPath", "Crest1Glow")
  soft(I[196], "CFrame", CFrame.new(4.6535, -2.9308, 1.896, -0.4696, 0.5592, -0.6832, 0.3168, 0.829, 0.4608, 0.8241, 0, -0.5665))
  soft(I[196], "Size", Vector3.new(2.1231, 6.2244, 2.1767))
  soft(I[196], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[196], "Material", Enum.Material.Neon)
  soft(I[196], "Transparency", 1)
  pcall(function() I[196].DoubleSided = true end)
  I[196].Anchored = true; I[196].CanCollide = false; I[196].CanQuery = false; I[196].CanTouch = false; I[196].CastShadow = false
  I[196].Parent = folder
  I[197] = meshPart(assets, "sim:cc_spike_2"); I[197].Name = "Crest2"
  I[197]:SetAttribute("SimPath", "Crest2")
  soft(I[197], "CFrame", CFrame.new(-2.5557, -4.3268, 2.3432, -0.8956, -0.4067, 0.1802, -0.3987, 0.9135, 0.0802, -0.1973, 0, -0.9804))
  soft(I[197], "Size", Vector3.new(2.982, 8.344, 3.851))
  soft(I[197], "Color", Color3.new(1, 1, 1))
  soft(I[197], "Material", Enum.Material.SmoothPlastic)
  soft(I[197], "Transparency", 1)
  pcall(function() I[197].DoubleSided = true end)
  I[197].Anchored = true; I[197].CanCollide = false; I[197].CanQuery = false; I[197].CanTouch = false; I[197].CastShadow = false
  I[197].Parent = folder
  I[198] = Instance.new("SurfaceAppearance"); I[198].Name = "Look"
  I[198]:SetAttribute("SimPath", "Crest2.Look")
  soft(I[198], "Color", Color3.new(0.86, 0.93, 1))
  I[198].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[198], tex(assets, "sim:cc_ice__em"))
  soft(I[198], "EmissiveStrength", 0.22)
  soft(I[198], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[198].Parent = I[197]
  I[199] = meshPart(assets, "sim:cc_spike_2"); I[199].Name = "Crest2Glow"
  I[199]:SetAttribute("SimPath", "Crest2Glow")
  soft(I[199], "CFrame", CFrame.new(-2.5557, -4.3268, 2.3432, -0.8956, -0.4067, 0.1802, -0.3987, 0.9135, 0.0802, -0.1973, 0, -0.9804))
  soft(I[199], "Size", Vector3.new(3.1311, 8.7612, 4.0436))
  soft(I[199], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[199], "Material", Enum.Material.Neon)
  soft(I[199], "Transparency", 1)
  pcall(function() I[199].DoubleSided = true end)
  I[199].Anchored = true; I[199].CanCollide = false; I[199].CanQuery = false; I[199].CanTouch = false; I[199].CastShadow = false
  I[199].Parent = folder
  I[200] = Instance.new("Part"); I[200].Name = "Rise2"
  I[200]:SetAttribute("SimPath", "Rise2")
  soft(I[200], "CFrame", CFrame.new(0, 0.45, 1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[200], "Size", Vector3.new(2.64, 0.1, 2.64))
  soft(I[200], "Transparency", 1)
  I[200].Anchored = true; I[200].CanCollide = false; I[200].CanQuery = false; I[200].CanTouch = false; I[200].CastShadow = false
  I[200].Parent = folder
  I[201] = Instance.new("Attachment"); I[201].Name = "A"
  I[201]:SetAttribute("SimPath", "Rise2.A")
  soft(I[201], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[201].Parent = I[200]
  I[202] = Instance.new("ParticleEmitter"); I[202].Name = "Ring0"
  I[202]:SetAttribute("SimPath", "Rise2.A.Ring0")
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
  soft(I[202], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.2, 0), NumberSequenceKeypoint.new(1, 11, 0)}))
  soft(I[202], "Speed", NumberRange.new(0.01, 0.01))
  I[202].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[202], "ZOffset", 0.3)
  I[202].Rate = 0
  I[202].Parent = I[201]
  I[203] = Instance.new("ParticleEmitter"); I[203].Name = "Race"
  I[203]:SetAttribute("SimPath", "Rise2.Race")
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
  soft(I[203], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.408, 0.528), NumberSequenceKeypoint.new(0.5, 1.056, 0.352), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[203], "Speed", NumberRange.new(26.4, 58.08))
  soft(I[203], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[203].Texture = tex(assets, "sim:spark_needle")
  I[203].Rate = 0
  I[203].Parent = I[200]
  I[204] = Instance.new("Part"); I[204].Name = "Rise2Snow"
  I[204]:SetAttribute("SimPath", "Rise2Snow")
  soft(I[204], "CFrame", CFrame.new(0, 2.024, 1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[204], "Size", Vector3.new(4.4, 0.5, 4.4))
  soft(I[204], "Transparency", 1)
  I[204].Anchored = true; I[204].CanCollide = false; I[204].CanQuery = false; I[204].CanTouch = false; I[204].CastShadow = false
  I[204].Parent = folder
  I[205] = Instance.new("ParticleEmitter"); I[205].Name = "Puffs"
  I[205]:SetAttribute("SimPath", "Rise2Snow.Puffs")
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
  soft(I[205], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.44, 0.176), NumberSequenceKeypoint.new(0.3, 1.496, 0.44), NumberSequenceKeypoint.new(0.6, 1.232, 0.352), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[205], "Speed", NumberRange.new(15.84, 28.16))
  I[205].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[205], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[205].Rate = 0
  I[205].Parent = I[204]
  I[206] = meshPart(assets, "sim:cc_spike_0"); I[206].Name = "Crest3"
  I[206]:SetAttribute("SimPath", "Crest3")
  soft(I[206], "CFrame", CFrame.new(2.584, -4.3477, 2.3132, 0.1765, 0.4067, -0.8963, -0.0786, 0.9135, 0.3991, 0.9812, 0, 0.1932))
  soft(I[206], "Size", Vector3.new(3.778, 8.369, 4.1))
  soft(I[206], "Color", Color3.new(1, 1, 1))
  soft(I[206], "Material", Enum.Material.SmoothPlastic)
  soft(I[206], "Transparency", 1)
  pcall(function() I[206].DoubleSided = true end)
  I[206].Anchored = true; I[206].CanCollide = false; I[206].CanQuery = false; I[206].CanTouch = false; I[206].CastShadow = false
  I[206].Parent = folder
  I[207] = Instance.new("SurfaceAppearance"); I[207].Name = "Look"
  I[207]:SetAttribute("SimPath", "Crest3.Look")
  soft(I[207], "Color", Color3.new(0.86, 0.93, 1))
  I[207].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[207], tex(assets, "sim:cc_ice__em"))
  soft(I[207], "EmissiveStrength", 0.22)
  soft(I[207], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[207].Parent = I[206]
  I[208] = meshPart(assets, "sim:cc_spike_0"); I[208].Name = "Crest3Glow"
  I[208]:SetAttribute("SimPath", "Crest3Glow")
  soft(I[208], "CFrame", CFrame.new(2.584, -4.3477, 2.3132, 0.1765, 0.4067, -0.8963, -0.0786, 0.9135, 0.3991, 0.9812, 0, 0.1932))
  soft(I[208], "Size", Vector3.new(3.9669, 8.7875, 4.305))
  soft(I[208], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[208], "Material", Enum.Material.Neon)
  soft(I[208], "Transparency", 1)
  pcall(function() I[208].DoubleSided = true end)
  I[208].Anchored = true; I[208].CanCollide = false; I[208].CanQuery = false; I[208].CanTouch = false; I[208].CastShadow = false
  I[208].Parent = folder
  I[209] = meshPart(assets, "sim:cc_spike_1"); I[209].Name = "Crest4"
  I[209]:SetAttribute("SimPath", "Crest4")
  soft(I[209], "CFrame", CFrame.new(-1.4866, -6.1105, 2.8748, 0.8219, -0.225, 0.5233, 0.1898, 0.9744, 0.1208, -0.5371, 0, 0.8435))
  soft(I[209], "Size", Vector3.new(3.67, 10.758, 3.761))
  soft(I[209], "Color", Color3.new(1, 1, 1))
  soft(I[209], "Material", Enum.Material.SmoothPlastic)
  soft(I[209], "Transparency", 1)
  pcall(function() I[209].DoubleSided = true end)
  I[209].Anchored = true; I[209].CanCollide = false; I[209].CanQuery = false; I[209].CanTouch = false; I[209].CastShadow = false
  I[209].Parent = folder
  I[210] = Instance.new("SurfaceAppearance"); I[210].Name = "Look"
  I[210]:SetAttribute("SimPath", "Crest4.Look")
  soft(I[210], "Color", Color3.new(0.86, 0.93, 1))
  I[210].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[210], tex(assets, "sim:cc_ice__em"))
  soft(I[210], "EmissiveStrength", 0.22)
  soft(I[210], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[210].Parent = I[209]
  I[211] = meshPart(assets, "sim:cc_spike_1"); I[211].Name = "Crest4Glow"
  I[211]:SetAttribute("SimPath", "Crest4Glow")
  soft(I[211], "CFrame", CFrame.new(-1.4866, -6.1105, 2.8748, 0.8219, -0.225, 0.5233, 0.1898, 0.9744, 0.1208, -0.5371, 0, 0.8435))
  soft(I[211], "Size", Vector3.new(3.8535, 11.2959, 3.9491))
  soft(I[211], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[211], "Material", Enum.Material.Neon)
  soft(I[211], "Transparency", 1)
  pcall(function() I[211].DoubleSided = true end)
  I[211].Anchored = true; I[211].CanCollide = false; I[211].CanQuery = false; I[211].CanTouch = false; I[211].CastShadow = false
  I[211].Parent = folder
  I[212] = Instance.new("Part"); I[212].Name = "Rise4"
  I[212]:SetAttribute("SimPath", "Rise4")
  soft(I[212], "CFrame", CFrame.new(0, 0.45, 1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[212], "Size", Vector3.new(3.36, 0.1, 3.36))
  soft(I[212], "Transparency", 1)
  I[212].Anchored = true; I[212].CanCollide = false; I[212].CanQuery = false; I[212].CanTouch = false; I[212].CastShadow = false
  I[212].Parent = folder
  I[213] = Instance.new("Attachment"); I[213].Name = "A"
  I[213]:SetAttribute("SimPath", "Rise4.A")
  soft(I[213], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[213].Parent = I[212]
  I[214] = Instance.new("ParticleEmitter"); I[214].Name = "Ring0"
  I[214]:SetAttribute("SimPath", "Rise4.A.Ring0")
  soft(I[214], "Brightness", 5)
  soft(I[214], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[214], "Enabled", true)
  soft(I[214], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[214], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[214], "FlipbookBlendFrames", false)
  soft(I[214], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[214], "LightEmission", 0.2)
  soft(I[214], "LightInfluence", 0)
  soft(I[214], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[214], "Rate", 0)
  soft(I[214], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.8, 0), NumberSequenceKeypoint.new(1, 14, 0)}))
  soft(I[214], "Speed", NumberRange.new(0.01, 0.01))
  I[214].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[214], "ZOffset", 0.3)
  I[214].Rate = 0
  I[214].Parent = I[213]
  I[215] = Instance.new("ParticleEmitter"); I[215].Name = "Race"
  I[215]:SetAttribute("SimPath", "Rise4.Race")
  soft(I[215], "Brightness", 4)
  soft(I[215], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[215], "Drag", 5)
  soft(I[215], "Enabled", true)
  soft(I[215], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[215], "LightEmission", 0.6)
  soft(I[215], "LightInfluence", 0)
  soft(I[215], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[215], "Rate", 0)
  soft(I[215], "Rotation", NumberRange.new(90, 90))
  soft(I[215], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[215], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[215], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.792, 0.672), NumberSequenceKeypoint.new(0.5, 1.344, 0.448), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[215], "Speed", NumberRange.new(33.6, 73.92))
  soft(I[215], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[215].Texture = tex(assets, "sim:spark_needle")
  I[215].Rate = 0
  I[215].Parent = I[212]
  I[216] = Instance.new("Part"); I[216].Name = "Rise4Snow"
  I[216]:SetAttribute("SimPath", "Rise4Snow")
  soft(I[216], "CFrame", CFrame.new(0, 2.576, 1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[216], "Size", Vector3.new(5.6, 0.5, 5.6))
  soft(I[216], "Transparency", 1)
  I[216].Anchored = true; I[216].CanCollide = false; I[216].CanQuery = false; I[216].CanTouch = false; I[216].CastShadow = false
  I[216].Parent = folder
  I[217] = Instance.new("ParticleEmitter"); I[217].Name = "Puffs"
  I[217]:SetAttribute("SimPath", "Rise4Snow.Puffs")
  soft(I[217], "Acceleration", Vector3.new(0, 3, 0))
  soft(I[217], "Brightness", 4.5)
  soft(I[217], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[217], "Drag", 3)
  soft(I[217], "Enabled", true)
  soft(I[217], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[217], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[217], "FlipbookBlendFrames", false)
  soft(I[217], "Lifetime", NumberRange.new(0.55, 1))
  soft(I[217], "LightInfluence", 0)
  soft(I[217], "Rate", 0)
  soft(I[217], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[217], "Rotation", NumberRange.new(0, 360))
  soft(I[217], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[217], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[217], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.56, 0.224), NumberSequenceKeypoint.new(0.3, 1.904, 0.56), NumberSequenceKeypoint.new(0.6, 1.568, 0.448), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[217], "Speed", NumberRange.new(20.16, 35.84))
  I[217].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[217], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[217].Rate = 0
  I[217].Parent = I[216]
  I[218] = meshPart(assets, "sim:cc_spike_2"); I[218].Name = "Crest5"
  I[218]:SetAttribute("SimPath", "Crest5")
  soft(I[218], "CFrame", CFrame.new(1.2109, -6.0338, 2.7388, -0.9467, 0.225, -0.2306, 0.2186, 0.9744, 0.0532, 0.2367, 0, -0.9716))
  soft(I[218], "Size", Vector3.new(3.846, 10.759, 4.966))
  soft(I[218], "Color", Color3.new(1, 1, 1))
  soft(I[218], "Material", Enum.Material.SmoothPlastic)
  soft(I[218], "Transparency", 1)
  pcall(function() I[218].DoubleSided = true end)
  I[218].Anchored = true; I[218].CanCollide = false; I[218].CanQuery = false; I[218].CanTouch = false; I[218].CastShadow = false
  I[218].Parent = folder
  I[219] = Instance.new("SurfaceAppearance"); I[219].Name = "Look"
  I[219]:SetAttribute("SimPath", "Crest5.Look")
  soft(I[219], "Color", Color3.new(0.86, 0.93, 1))
  I[219].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[219], tex(assets, "sim:cc_ice__em"))
  soft(I[219], "EmissiveStrength", 0.22)
  soft(I[219], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[219].Parent = I[218]
  I[220] = meshPart(assets, "sim:cc_spike_2"); I[220].Name = "Crest5Glow"
  I[220]:SetAttribute("SimPath", "Crest5Glow")
  soft(I[220], "CFrame", CFrame.new(1.2109, -6.0338, 2.7388, -0.9467, 0.225, -0.2306, 0.2186, 0.9744, 0.0532, 0.2367, 0, -0.9716))
  soft(I[220], "Size", Vector3.new(4.0383, 11.297, 5.2143))
  soft(I[220], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[220], "Material", Enum.Material.Neon)
  soft(I[220], "Transparency", 1)
  pcall(function() I[220].DoubleSided = true end)
  I[220].Anchored = true; I[220].CanCollide = false; I[220].CanQuery = false; I[220].CanTouch = false; I[220].CastShadow = false
  I[220].Parent = folder
  I[221] = meshPart(assets, "sim:cc_spike_0"); I[221].Name = "Crest6"
  I[221]:SetAttribute("SimPath", "Crest6")
  soft(I[221], "CFrame", CFrame.new(0.0075, -7.8033, 2.8886, 0.5114, 0, 0.8594, 0.0749, 0.9962, -0.0446, -0.8561, 0.0872, 0.5094))
  soft(I[221], "Size", Vector3.new(6.164, 13.655, 6.689))
  soft(I[221], "Color", Color3.new(1, 1, 1))
  soft(I[221], "Material", Enum.Material.SmoothPlastic)
  soft(I[221], "Transparency", 1)
  pcall(function() I[221].DoubleSided = true end)
  I[221].Anchored = true; I[221].CanCollide = false; I[221].CanQuery = false; I[221].CanTouch = false; I[221].CastShadow = false
  I[221].Parent = folder
  I[222] = Instance.new("SurfaceAppearance"); I[222].Name = "Look"
  I[222]:SetAttribute("SimPath", "Crest6.Look")
  soft(I[222], "Color", Color3.new(0.86, 0.93, 1))
  I[222].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[222], tex(assets, "sim:cc_ice__em"))
  soft(I[222], "EmissiveStrength", 0.22)
  soft(I[222], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[222].Parent = I[221]
  I[223] = meshPart(assets, "sim:cc_spike_0"); I[223].Name = "Crest6Glow"
  I[223]:SetAttribute("SimPath", "Crest6Glow")
  soft(I[223], "CFrame", CFrame.new(0.0075, -7.8033, 2.8886, 0.5114, 0, 0.8594, 0.0749, 0.9962, -0.0446, -0.8561, 0.0872, 0.5094))
  soft(I[223], "Size", Vector3.new(6.4722, 14.3378, 7.0235))
  soft(I[223], "Color", Color3.new(0.16, 0.68, 1))
  soft(I[223], "Material", Enum.Material.Neon)
  soft(I[223], "Transparency", 1)
  pcall(function() I[223].DoubleSided = true end)
  I[223].Anchored = true; I[223].CanCollide = false; I[223].CanQuery = false; I[223].CanTouch = false; I[223].CastShadow = false
  I[223].Parent = folder
  I[224] = Instance.new("Part"); I[224].Name = "Rise6"
  I[224]:SetAttribute("SimPath", "Rise6")
  soft(I[224], "CFrame", CFrame.new(0, 0.45, 1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[224], "Size", Vector3.new(4.08, 0.1, 4.08))
  soft(I[224], "Transparency", 1)
  I[224].Anchored = true; I[224].CanCollide = false; I[224].CanQuery = false; I[224].CanTouch = false; I[224].CastShadow = false
  I[224].Parent = folder
  I[225] = Instance.new("Attachment"); I[225].Name = "A"
  I[225]:SetAttribute("SimPath", "Rise6.A")
  soft(I[225], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[225].Parent = I[224]
  I[226] = Instance.new("ParticleEmitter"); I[226].Name = "Ring0"
  I[226]:SetAttribute("SimPath", "Rise6.A.Ring0")
  soft(I[226], "Brightness", 5)
  soft(I[226], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[226], "Enabled", true)
  soft(I[226], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[226], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[226], "FlipbookBlendFrames", false)
  soft(I[226], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[226], "LightEmission", 0.2)
  soft(I[226], "LightInfluence", 0)
  soft(I[226], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[226], "Rate", 0)
  soft(I[226], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.4, 0), NumberSequenceKeypoint.new(1, 17, 0)}))
  soft(I[226], "Speed", NumberRange.new(0.01, 0.01))
  I[226].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[226], "ZOffset", 0.3)
  I[226].Rate = 0
  I[226].Parent = I[225]
  I[227] = Instance.new("ParticleEmitter"); I[227].Name = "Race"
  I[227]:SetAttribute("SimPath", "Rise6.Race")
  soft(I[227], "Brightness", 4)
  soft(I[227], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[227], "Drag", 5)
  soft(I[227], "Enabled", true)
  soft(I[227], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[227], "LightEmission", 0.6)
  soft(I[227], "LightInfluence", 0)
  soft(I[227], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[227], "Rate", 0)
  soft(I[227], "Rotation", NumberRange.new(90, 90))
  soft(I[227], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[227], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[227], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.176, 0.816), NumberSequenceKeypoint.new(0.5, 1.632, 0.544), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[227], "Speed", NumberRange.new(40.8, 89.76))
  soft(I[227], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[227].Texture = tex(assets, "sim:spark_needle")
  I[227].Rate = 0
  I[227].Parent = I[224]
  I[228] = Instance.new("Part"); I[228].Name = "Rise6Snow"
  I[228]:SetAttribute("SimPath", "Rise6Snow")
  soft(I[228], "CFrame", CFrame.new(0, 3.128, 1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[228], "Size", Vector3.new(6.8, 0.5, 6.8))
  soft(I[228], "Transparency", 1)
  I[228].Anchored = true; I[228].CanCollide = false; I[228].CanQuery = false; I[228].CanTouch = false; I[228].CastShadow = false
  I[228].Parent = folder
  I[229] = Instance.new("ParticleEmitter"); I[229].Name = "Puffs"
  I[229]:SetAttribute("SimPath", "Rise6Snow.Puffs")
  soft(I[229], "Acceleration", Vector3.new(0, 3, 0))
  soft(I[229], "Brightness", 4.5)
  soft(I[229], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[229], "Drag", 3)
  soft(I[229], "Enabled", true)
  soft(I[229], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[229], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[229], "FlipbookBlendFrames", false)
  soft(I[229], "Lifetime", NumberRange.new(0.55, 1))
  soft(I[229], "LightInfluence", 0)
  soft(I[229], "Rate", 0)
  soft(I[229], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[229], "Rotation", NumberRange.new(0, 360))
  soft(I[229], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[229], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[229], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.68, 0.272), NumberSequenceKeypoint.new(0.3, 2.312, 0.68), NumberSequenceKeypoint.new(0.6, 1.904, 0.544), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[229], "Speed", NumberRange.new(24.48, 43.52))
  I[229].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[229], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[229].Rate = 0
  I[229].Parent = I[228]
  I[230] = meshPart(assets, "sim:cc_wall_0"); I[230].Name = "Glacier0"
  I[230]:SetAttribute("SimPath", "Glacier0")
  soft(I[230], "CFrame", CFrame.new(-2.194, -2.88, -12.289, 0.9816, 0, 0.1908, 0, 1, 0, -0.1908, 0, 0.9816))
  soft(I[230], "Size", Vector3.new(6.8205, 4.381, 1.1913))
  soft(I[230], "Color", Color3.new(1, 1, 1))
  soft(I[230], "Material", Enum.Material.SmoothPlastic)
  soft(I[230], "Transparency", 1)
  pcall(function() I[230].DoubleSided = true end)
  I[230].Anchored = true; I[230].CanCollide = false; I[230].CanQuery = false; I[230].CanTouch = false; I[230].CastShadow = false
  I[230].Parent = folder
  I[231] = Instance.new("SurfaceAppearance"); I[231].Name = "Look"
  I[231]:SetAttribute("SimPath", "Glacier0.Look")
  soft(I[231], "Color", Color3.new(0.86, 0.93, 1))
  I[231].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[231], tex(assets, "sim:cc_ice__em"))
  soft(I[231], "EmissiveStrength", 0.8)
  soft(I[231], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[231].Parent = I[230]
  I[232] = meshPart(assets, "sim:cc_wall_1"); I[232].Name = "Glacier1"
  I[232]:SetAttribute("SimPath", "Glacier1")
  soft(I[232], "CFrame", CFrame.new(-8.937, -3.51, -8.237, 0.6293, 0, 0.7771, 0, 1, 0, -0.7771, 0, 0.6293))
  soft(I[232], "Size", Vector3.new(7.0786, 5.468, 0.9412))
  soft(I[232], "Color", Color3.new(1, 1, 1))
  soft(I[232], "Material", Enum.Material.SmoothPlastic)
  soft(I[232], "Transparency", 1)
  pcall(function() I[232].DoubleSided = true end)
  I[232].Anchored = true; I[232].CanCollide = false; I[232].CanQuery = false; I[232].CanTouch = false; I[232].CastShadow = false
  I[232].Parent = folder
  I[233] = Instance.new("SurfaceAppearance"); I[233].Name = "Look"
  I[233]:SetAttribute("SimPath", "Glacier1.Look")
  soft(I[233], "Color", Color3.new(0.86, 0.93, 1))
  I[233].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[233], tex(assets, "sim:cc_ice__em"))
  soft(I[233], "EmissiveStrength", 0.8)
  soft(I[233], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[233].Parent = I[232]
  I[234] = meshPart(assets, "sim:cc_wall_0"); I[234].Name = "Glacier2"
  I[234]:SetAttribute("SimPath", "Glacier2")
  soft(I[234], "CFrame", CFrame.new(-11.498, -4.14, -0.799, -0.0175, 0, 0.9998, 0, 1, 0, -0.9998, 0, -0.0175))
  soft(I[234], "Size", Vector3.new(6.8205, 6.2976, 1.1913))
  soft(I[234], "Color", Color3.new(1, 1, 1))
  soft(I[234], "Material", Enum.Material.SmoothPlastic)
  soft(I[234], "Transparency", 1)
  pcall(function() I[234].DoubleSided = true end)
  I[234].Anchored = true; I[234].CanCollide = false; I[234].CanQuery = false; I[234].CanTouch = false; I[234].CastShadow = false
  I[234].Parent = folder
  I[235] = Instance.new("SurfaceAppearance"); I[235].Name = "Look"
  I[235]:SetAttribute("SimPath", "Glacier2.Look")
  soft(I[235], "Color", Color3.new(0.86, 0.93, 1))
  I[235].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[235], tex(assets, "sim:cc_ice__em"))
  soft(I[235], "EmissiveStrength", 0.8)
  soft(I[235], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[235].Parent = I[234]
  I[236] = meshPart(assets, "sim:cc_wall_0"); I[236].Name = "Glacier6"
  I[236]:SetAttribute("SimPath", "Glacier6")
  soft(I[236], "CFrame", CFrame.new(10.873, -3.51, 2.744, -0.3256, 0, -0.9455, 0, 1, 0, 0.9455, 0, -0.3256))
  soft(I[236], "Size", Vector3.new(6.8205, 5.3393, 1.1913))
  soft(I[236], "Color", Color3.new(1, 1, 1))
  soft(I[236], "Material", Enum.Material.SmoothPlastic)
  soft(I[236], "Transparency", 1)
  pcall(function() I[236].DoubleSided = true end)
  I[236].Anchored = true; I[236].CanCollide = false; I[236].CanQuery = false; I[236].CanTouch = false; I[236].CastShadow = false
  I[236].Parent = folder
  I[237] = Instance.new("SurfaceAppearance"); I[237].Name = "Look"
  I[237]:SetAttribute("SimPath", "Glacier6.Look")
  soft(I[237], "Color", Color3.new(0.86, 0.93, 1))
  I[237].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[237], tex(assets, "sim:cc_ice__em"))
  soft(I[237], "EmissiveStrength", 0.8)
  soft(I[237], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[237].Parent = I[236]
  I[238] = meshPart(assets, "sim:cc_wall_1"); I[238].Name = "Glacier7"
  I[238]:SetAttribute("SimPath", "Glacier7")
  soft(I[238], "CFrame", CFrame.new(10.736, -4.14, -5.121, 0.3584, 0, -0.9336, 0, 1, 0, 0.9336, 0, 0.3584))
  soft(I[238], "Size", Vector3.new(7.0786, 6.4494, 0.9412))
  soft(I[238], "Color", Color3.new(1, 1, 1))
  soft(I[238], "Material", Enum.Material.SmoothPlastic)
  soft(I[238], "Transparency", 1)
  pcall(function() I[238].DoubleSided = true end)
  I[238].Anchored = true; I[238].CanCollide = false; I[238].CanQuery = false; I[238].CanTouch = false; I[238].CastShadow = false
  I[238].Parent = folder
  I[239] = Instance.new("SurfaceAppearance"); I[239].Name = "Look"
  I[239]:SetAttribute("SimPath", "Glacier7.Look")
  soft(I[239], "Color", Color3.new(0.86, 0.93, 1))
  I[239].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[239], tex(assets, "sim:cc_ice__em"))
  soft(I[239], "EmissiveStrength", 0.8)
  soft(I[239], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[239].Parent = I[238]
  I[240] = meshPart(assets, "sim:cc_wall_0"); I[240].Name = "Glacier8"
  I[240]:SetAttribute("SimPath", "Glacier8")
  soft(I[240], "CFrame", CFrame.new(5.575, -3.195, -11.058, 0.8746, 0, -0.4848, 0, 1, 0, 0.4848, 0, 0.8746))
  soft(I[240], "Size", Vector3.new(6.8205, 4.8601, 1.1913))
  soft(I[240], "Color", Color3.new(1, 1, 1))
  soft(I[240], "Material", Enum.Material.SmoothPlastic)
  soft(I[240], "Transparency", 1)
  pcall(function() I[240].DoubleSided = true end)
  I[240].Anchored = true; I[240].CanCollide = false; I[240].CanQuery = false; I[240].CanTouch = false; I[240].CastShadow = false
  I[240].Parent = folder
  I[241] = Instance.new("SurfaceAppearance"); I[241].Name = "Look"
  I[241]:SetAttribute("SimPath", "Glacier8.Look")
  soft(I[241], "Color", Color3.new(0.86, 0.93, 1))
  I[241].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[241], tex(assets, "sim:cc_ice__em"))
  soft(I[241], "EmissiveStrength", 0.8)
  soft(I[241], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[241].Parent = I[240]
  I[242] = Instance.new("Part"); I[242].Name = "Twist0"
  I[242]:SetAttribute("SimPath", "Twist0")
  soft(I[242], "CFrame", CFrame.new(5.168, 0.5, 0.881, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[242], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[242], "Transparency", 1)
  I[242].Anchored = true; I[242].CanCollide = false; I[242].CanQuery = false; I[242].CanTouch = false; I[242].CastShadow = false
  I[242].Parent = folder
  I[243] = Instance.new("Attachment"); I[243].Name = "T0"
  I[243]:SetAttribute("SimPath", "Twist0.T0")
  soft(I[243], "CFrame", CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[243].Parent = I[242]
  I[244] = Instance.new("Attachment"); I[244].Name = "T1"
  I[244]:SetAttribute("SimPath", "Twist0.T1")
  soft(I[244], "CFrame", CFrame.new(0, -0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[244].Parent = I[242]
  I[245] = Instance.new("Trail"); I[245].Name = "Trail"
  I[245]:SetAttribute("SimPath", "Twist0.Trail")
  soft(I[245], "Brightness", 4)
  soft(I[245], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[245], "Enabled", true)
  soft(I[245], "FaceCamera", true)
  soft(I[245], "Lifetime", 0.35)
  soft(I[245], "LightEmission", 0.3)
  soft(I[245], "LightInfluence", 0)
  soft(I[245], "MinLength", 0.05)
  I[245].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[245], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[245], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[245].Parent = I[242]
  I[246] = Instance.new("Part"); I[246].Name = "Twist1"
  I[246]:SetAttribute("SimPath", "Twist1")
  soft(I[246], "CFrame", CFrame.new(-1.881, 0.5, 4.168, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[246], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[246], "Transparency", 1)
  I[246].Anchored = true; I[246].CanCollide = false; I[246].CanQuery = false; I[246].CanTouch = false; I[246].CastShadow = false
  I[246].Parent = folder
  I[247] = Instance.new("Attachment"); I[247].Name = "T0"
  I[247]:SetAttribute("SimPath", "Twist1.T0")
  soft(I[247], "CFrame", CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[247].Parent = I[246]
  I[248] = Instance.new("Attachment"); I[248].Name = "T1"
  I[248]:SetAttribute("SimPath", "Twist1.T1")
  soft(I[248], "CFrame", CFrame.new(0, -0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[248].Parent = I[246]
  I[249] = Instance.new("Trail"); I[249].Name = "Trail"
  I[249]:SetAttribute("SimPath", "Twist1.Trail")
  soft(I[249], "Brightness", 4)
  soft(I[249], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[249], "Enabled", true)
  soft(I[249], "FaceCamera", true)
  soft(I[249], "Lifetime", 0.35)
  soft(I[249], "LightEmission", 0.3)
  soft(I[249], "LightInfluence", 0)
  soft(I[249], "MinLength", 0.05)
  I[249].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[249], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[249], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[249].Parent = I[246]
  I[250] = Instance.new("Part"); I[250].Name = "Twist2"
  I[250]:SetAttribute("SimPath", "Twist2")
  soft(I[250], "CFrame", CFrame.new(-5.168, 0.5, -2.881, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[250], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[250], "Transparency", 1)
  I[250].Anchored = true; I[250].CanCollide = false; I[250].CanQuery = false; I[250].CanTouch = false; I[250].CastShadow = false
  I[250].Parent = folder
  I[251] = Instance.new("Attachment"); I[251].Name = "T0"
  I[251]:SetAttribute("SimPath", "Twist2.T0")
  soft(I[251], "CFrame", CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[251].Parent = I[250]
  I[252] = Instance.new("Attachment"); I[252].Name = "T1"
  I[252]:SetAttribute("SimPath", "Twist2.T1")
  soft(I[252], "CFrame", CFrame.new(0, -0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[252].Parent = I[250]
  I[253] = Instance.new("Trail"); I[253].Name = "Trail"
  I[253]:SetAttribute("SimPath", "Twist2.Trail")
  soft(I[253], "Brightness", 4)
  soft(I[253], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[253], "Enabled", true)
  soft(I[253], "FaceCamera", true)
  soft(I[253], "Lifetime", 0.35)
  soft(I[253], "LightEmission", 0.3)
  soft(I[253], "LightInfluence", 0)
  soft(I[253], "MinLength", 0.05)
  I[253].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[253], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[253], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[253].Parent = I[250]
  I[254] = Instance.new("Part"); I[254].Name = "Twist3"
  I[254]:SetAttribute("SimPath", "Twist3")
  soft(I[254], "CFrame", CFrame.new(1.881, 0.5, -6.168, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[254], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[254], "Transparency", 1)
  I[254].Anchored = true; I[254].CanCollide = false; I[254].CanQuery = false; I[254].CanTouch = false; I[254].CastShadow = false
  I[254].Parent = folder
  I[255] = Instance.new("Attachment"); I[255].Name = "T0"
  I[255]:SetAttribute("SimPath", "Twist3.T0")
  soft(I[255], "CFrame", CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[255].Parent = I[254]
  I[256] = Instance.new("Attachment"); I[256].Name = "T1"
  I[256]:SetAttribute("SimPath", "Twist3.T1")
  soft(I[256], "CFrame", CFrame.new(0, -0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[256].Parent = I[254]
  I[257] = Instance.new("Trail"); I[257].Name = "Trail"
  I[257]:SetAttribute("SimPath", "Twist3.Trail")
  soft(I[257], "Brightness", 4)
  soft(I[257], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[257], "Enabled", true)
  soft(I[257], "FaceCamera", true)
  soft(I[257], "Lifetime", 0.35)
  soft(I[257], "LightEmission", 0.3)
  soft(I[257], "LightInfluence", 0)
  soft(I[257], "MinLength", 0.05)
  I[257].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[257], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[257], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[257].Parent = I[254]
  I[258] = Instance.new("Part"); I[258].Name = "Snow"
  I[258]:SetAttribute("SimPath", "Snow")
  soft(I[258], "CFrame", CFrame.new(0, 14, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[258], "Size", Vector3.new(24, 0.5, 22))
  soft(I[258], "Transparency", 1)
  I[258].Anchored = true; I[258].CanCollide = false; I[258].CanQuery = false; I[258].CanTouch = false; I[258].CastShadow = false
  I[258].Parent = folder
  I[259] = Instance.new("ParticleEmitter"); I[259].Name = "Snow"
  I[259]:SetAttribute("SimPath", "Snow.Snow")
  soft(I[259], "Acceleration", Vector3.new(1.5, -1, 0))
  soft(I[259], "Brightness", 6)
  soft(I[259], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[259], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[259], "Enabled", true)
  soft(I[259], "Lifetime", NumberRange.new(1, 1.7))
  soft(I[259], "LightEmission", 0.6)
  soft(I[259], "LightInfluence", 0)
  soft(I[259], "Rate", 0)
  soft(I[259], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.15, 0.18, 0.07), NumberSequenceKeypoint.new(0.8, 0.14, 0.05), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[259], "Speed", NumberRange.new(3, 7))
  soft(I[259], "SpreadAngle", Vector2.new(25, 25))
  I[259].Texture = tex(assets, "sim:glow_soft")
  I[259].Rate = 0
  I[259].Parent = I[258]
  I[260] = Instance.new("ParticleEmitter"); I[260].Name = "Flakes"
  I[260]:SetAttribute("SimPath", "Snow.Flakes")
  soft(I[260], "Brightness", 6)
  soft(I[260], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[260], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[260], "Enabled", true)
  soft(I[260], "Lifetime", NumberRange.new(1, 1.6))
  soft(I[260], "LightEmission", 0.6)
  soft(I[260], "LightInfluence", 0)
  soft(I[260], "Rate", 0)
  soft(I[260], "RotSpeed", NumberRange.new(-90, 90))
  soft(I[260], "Rotation", NumberRange.new(0, 360))
  soft(I[260], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.375, 0.15), NumberSequenceKeypoint.new(0.8, 0.3, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[260], "Speed", NumberRange.new(3, 6))
  soft(I[260], "SpreadAngle", Vector2.new(30, 30))
  I[260].Texture = tex(assets, "sim:cc_flake")
  I[260].Rate = 0
  I[260].Parent = I[258]
  I[261] = Instance.new("Part"); I[261].Name = "Fog"
  I[261]:SetAttribute("SimPath", "Fog")
  soft(I[261], "CFrame", CFrame.new(0, 2.47, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[261], "Size", Vector3.new(18, 0.4, 18))
  soft(I[261], "Transparency", 1)
  I[261].Anchored = true; I[261].CanCollide = false; I[261].CanQuery = false; I[261].CanTouch = false; I[261].CastShadow = false
  I[261].Parent = folder
  I[262] = Instance.new("ParticleEmitter"); I[262].Name = "Fog"
  I[262]:SetAttribute("SimPath", "Fog.Fog")
  soft(I[262], "Brightness", 4)
  soft(I[262], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[262], "Enabled", true)
  soft(I[262], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[262], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[262], "FlipbookBlendFrames", false)
  soft(I[262], "Lifetime", NumberRange.new(1, 1.7))
  soft(I[262], "LightInfluence", 0)
  soft(I[262], "Rate", 0)
  soft(I[262], "RotSpeed", NumberRange.new(-20, 20))
  soft(I[262], "Rotation", NumberRange.new(0, 360))
  soft(I[262], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[262], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.91, 0), NumberSequenceKeypoint.new(1, 2.47, 0.4)}))
  soft(I[262], "Speed", NumberRange.new(0.4, 1.6))
  I[262].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[262], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.25, 0.7, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[262].Rate = 0
  I[262].Parent = I[261]
  I[263] = Instance.new("Part"); I[263].Name = "Shine"
  I[263]:SetAttribute("SimPath", "Shine")
  soft(I[263], "CFrame", CFrame.new(0, 5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[263], "Size", Vector3.new(18, 12, 14))
  soft(I[263], "Transparency", 1)
  soft(I[263], "Shape", Enum.PartType.Ball)
  I[263].Anchored = true; I[263].CanCollide = false; I[263].CanQuery = false; I[263].CanTouch = false; I[263].CastShadow = false
  I[263].Parent = folder
  I[264] = Instance.new("ParticleEmitter"); I[264].Name = "Star"
  I[264]:SetAttribute("SimPath", "Shine.Star")
  soft(I[264], "Brightness", 4)
  soft(I[264], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[264], "Enabled", true)
  soft(I[264], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[264], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[264], "FlipbookStartRandom", true)
  soft(I[264], "Lifetime", NumberRange.new(0.3, 0.5))
  soft(I[264], "LightEmission", 0.9)
  soft(I[264], "LightInfluence", 0)
  soft(I[264], "Rate", 0)
  soft(I[264], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[264], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[264], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.275, 0.45), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[264], "Speed", NumberRange.new(0.1, 0.1))
  I[264].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[264], "ZOffset", 3)
  I[264].Rate = 0
  I[264].Parent = I[263]
  I[265] = Instance.new("Part"); I[265].Name = "Break"
  I[265]:SetAttribute("SimPath", "Break")
  soft(I[265], "CFrame", CFrame.new(0, 3.5, 2.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[265], "Size", Vector3.new(11, 7, 11))
  soft(I[265], "Transparency", 1)
  I[265].Anchored = true; I[265].CanCollide = false; I[265].CanQuery = false; I[265].CanTouch = false; I[265].CastShadow = false
  I[265].Parent = folder
  I[266] = Instance.new("ParticleEmitter"); I[266].Name = "Slivers"
  I[266]:SetAttribute("SimPath", "Break.Slivers")
  soft(I[266], "Acceleration", Vector3.new(0, -46, 0))
  soft(I[266], "Brightness", 6)
  soft(I[266], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[266], "Drag", 1.8)
  soft(I[266], "Enabled", true)
  soft(I[266], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[266], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[266], "FlipbookStartRandom", true)
  soft(I[266], "Lifetime", NumberRange.new(0.5, 1))
  soft(I[266], "LightInfluence", 0)
  soft(I[266], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[266], "Rate", 0)
  soft(I[266], "Rotation", NumberRange.new(90, 90))
  soft(I[266], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[266], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.125, 0.45), NumberSequenceKeypoint.new(0.7, 0.825, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[266], "Speed", NumberRange.new(16, 46))
  soft(I[266], "SpreadAngle", Vector2.new(60, 60))
  I[266].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[266], "ZOffset", 1)
  I[266].Rate = 0
  I[266].Parent = I[265]
  I[267] = Instance.new("ParticleEmitter"); I[267].Name = "Powder"
  I[267]:SetAttribute("SimPath", "Break.Powder")
  soft(I[267], "Brightness", 4.5)
  soft(I[267], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[267], "Drag", 2)
  soft(I[267], "Enabled", true)
  soft(I[267], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[267], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[267], "FlipbookBlendFrames", false)
  soft(I[267], "Lifetime", NumberRange.new(0.45, 0.8))
  soft(I[267], "LightInfluence", 0)
  soft(I[267], "Rate", 0)
  soft(I[267], "Rotation", NumberRange.new(0, 360))
  soft(I[267], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[267], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(0.3, 2.55, 0.75), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[267], "Speed", NumberRange.new(3, 9))
  I[267].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[267], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.1, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  I[267].Rate = 0
  I[267].Parent = I[265]
  I[268] = Instance.new("ParticleEmitter"); I[268].Name = "Glint"
  I[268]:SetAttribute("SimPath", "Break.Glint")
  soft(I[268], "Brightness", 4)
  soft(I[268], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[268], "Enabled", true)
  soft(I[268], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[268], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[268], "FlipbookStartRandom", true)
  soft(I[268], "Lifetime", NumberRange.new(0.12, 0.3))
  soft(I[268], "LightEmission", 1)
  soft(I[268], "LightInfluence", 0)
  soft(I[268], "Rate", 0)
  soft(I[268], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[268], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 1.95, 0.6), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[268], "Speed", NumberRange.new(0.1, 0.1))
  I[268].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[268], "ZOffset", 4)
  I[268].Rate = 0
  I[268].Parent = I[265]
  I[269] = meshPart(assets, "sim:cc_chunk_2"); I[269].Name = "BreakBit0"
  I[269]:SetAttribute("SimPath", "BreakBit0")
  soft(I[269], "CFrame", CFrame.new(0.5374, 2.8339, 2.1018, -0.088, 0, -0.9961, 0.8558, 0.5117, -0.0756, 0.5097, -0.8591, -0.0451))
  soft(I[269], "Size", Vector3.new(1.4802, 1.9943, 1.3685))
  soft(I[269], "Color", Color3.new(1, 1, 1))
  soft(I[269], "Material", Enum.Material.SmoothPlastic)
  soft(I[269], "Transparency", 1)
  pcall(function() I[269].DoubleSided = true end)
  I[269].Anchored = true; I[269].CanCollide = false; I[269].CanQuery = false; I[269].CanTouch = false; I[269].CastShadow = false
  I[269].Parent = folder
  I[270] = Instance.new("SurfaceAppearance"); I[270].Name = "Look"
  I[270]:SetAttribute("SimPath", "BreakBit0.Look")
  soft(I[270], "Color", Color3.new(1.0174, 0.927, 1.0015))
  I[270].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[270], tex(assets, "sim:cc_ice__em"))
  soft(I[270], "EmissiveStrength", 1.1)
  soft(I[270], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[270].Parent = I[269]
  I[271] = meshPart(assets, "sim:cc_chunk_0"); I[271].Name = "BreakBit1"
  I[271]:SetAttribute("SimPath", "BreakBit1")
  soft(I[271], "CFrame", CFrame.new(-0.0662, 2.9609, 2.0431, -0.9758, 0, 0.2188, 0.0375, 0.9852, 0.1674, -0.2155, 0.1716, -0.9613))
  soft(I[271], "Size", Vector3.new(0.9257, 1.4894, 0.8391))
  soft(I[271], "Color", Color3.new(1, 1, 1))
  soft(I[271], "Material", Enum.Material.SmoothPlastic)
  soft(I[271], "Transparency", 1)
  pcall(function() I[271].DoubleSided = true end)
  I[271].Anchored = true; I[271].CanCollide = false; I[271].CanQuery = false; I[271].CanTouch = false; I[271].CastShadow = false
  I[271].Parent = folder
  I[272] = Instance.new("SurfaceAppearance"); I[272].Name = "Look"
  I[272]:SetAttribute("SimPath", "BreakBit1.Look")
  soft(I[272], "Color", Color3.new(0.9296, 0.945, 1.0729))
  I[272].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[272], tex(assets, "sim:cc_ice__em"))
  soft(I[272], "EmissiveStrength", 1.1)
  soft(I[272], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[272].Parent = I[271]
  I[273] = meshPart(assets, "sim:cc_chunk_1"); I[273].Name = "BreakBit2"
  I[273]:SetAttribute("SimPath", "BreakBit2")
  soft(I[273], "CFrame", CFrame.new(-0.3818, 3.3361, 2.9561, 0.8327, 0, -0.5538, 0.5511, -0.0979, 0.8287, -0.0542, -0.9952, -0.0815))
  soft(I[273], "Size", Vector3.new(1.0622, 1.6509, 0.817))
  soft(I[273], "Color", Color3.new(1, 1, 1))
  soft(I[273], "Material", Enum.Material.SmoothPlastic)
  soft(I[273], "Transparency", 1)
  pcall(function() I[273].DoubleSided = true end)
  I[273].Anchored = true; I[273].CanCollide = false; I[273].CanQuery = false; I[273].CanTouch = false; I[273].CastShadow = false
  I[273].Parent = folder
  I[274] = Instance.new("SurfaceAppearance"); I[274].Name = "Look"
  I[274]:SetAttribute("SimPath", "BreakBit2.Look")
  soft(I[274], "Color", Color3.new(1.0407, 1.0474, 0.9384))
  I[274].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[274], tex(assets, "sim:cc_ice__em"))
  soft(I[274], "EmissiveStrength", 1.1)
  soft(I[274], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[274].Parent = I[273]
  I[275] = meshPart(assets, "sim:cc_chunk_2"); I[275].Name = "BreakBit3"
  I[275]:SetAttribute("SimPath", "BreakBit3")
  soft(I[275], "CFrame", CFrame.new(0.001, 3.2989, 2.4247, 0.8079, 0, -0.5893, 0.3956, 0.7411, 0.5424, 0.4367, -0.6714, 0.5988))
  soft(I[275], "Size", Vector3.new(1.4521, 1.9565, 1.3426))
  soft(I[275], "Color", Color3.new(1, 1, 1))
  soft(I[275], "Material", Enum.Material.SmoothPlastic)
  soft(I[275], "Transparency", 1)
  pcall(function() I[275].DoubleSided = true end)
  I[275].Anchored = true; I[275].CanCollide = false; I[275].CanQuery = false; I[275].CanTouch = false; I[275].CastShadow = false
  I[275].Parent = folder
  I[276] = Instance.new("SurfaceAppearance"); I[276].Name = "Look"
  I[276]:SetAttribute("SimPath", "BreakBit3.Look")
  soft(I[276], "Color", Color3.new(0.9653, 0.9919, 1.0801))
  I[276].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[276], tex(assets, "sim:cc_ice__em"))
  soft(I[276], "EmissiveStrength", 1.1)
  soft(I[276], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[276].Parent = I[275]
  I[277] = meshPart(assets, "sim:cc_chunk_0"); I[277].Name = "BreakBit4"
  I[277]:SetAttribute("SimPath", "BreakBit4")
  soft(I[277], "CFrame", CFrame.new(-0.2285, 3.3744, 2.8474, -0.9938, 0, -0.1113, 0.003, -0.9996, -0.0265, -0.1112, -0.0267, 0.9934))
  soft(I[277], "Size", Vector3.new(1.2017, 1.9334, 1.0892))
  soft(I[277], "Color", Color3.new(1, 1, 1))
  soft(I[277], "Material", Enum.Material.SmoothPlastic)
  soft(I[277], "Transparency", 1)
  pcall(function() I[277].DoubleSided = true end)
  I[277].Anchored = true; I[277].CanCollide = false; I[277].CanQuery = false; I[277].CanTouch = false; I[277].CastShadow = false
  I[277].Parent = folder
  I[278] = Instance.new("SurfaceAppearance"); I[278].Name = "Look"
  I[278]:SetAttribute("SimPath", "BreakBit4.Look")
  soft(I[278], "Color", Color3.new(1.0129, 0.997, 0.928))
  I[278].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[278], tex(assets, "sim:cc_ice__em"))
  soft(I[278], "EmissiveStrength", 1.1)
  soft(I[278], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[278].Parent = I[277]
  I[279] = meshPart(assets, "sim:cc_chunk_1"); I[279].Name = "BreakBit5"
  I[279]:SetAttribute("SimPath", "BreakBit5")
  soft(I[279], "CFrame", CFrame.new(0.2937, 2.8353, 2.7835, 0.1464, 0, 0.9892, 0.9788, -0.1446, -0.1449, 0.1431, 0.9895, -0.0212))
  soft(I[279], "Size", Vector3.new(0.6854, 1.0653, 0.5272))
  soft(I[279], "Color", Color3.new(1, 1, 1))
  soft(I[279], "Material", Enum.Material.SmoothPlastic)
  soft(I[279], "Transparency", 1)
  pcall(function() I[279].DoubleSided = true end)
  I[279].Anchored = true; I[279].CanCollide = false; I[279].CanQuery = false; I[279].CanTouch = false; I[279].CastShadow = false
  I[279].Parent = folder
  I[280] = Instance.new("SurfaceAppearance"); I[280].Name = "Look"
  I[280]:SetAttribute("SimPath", "BreakBit5.Look")
  soft(I[280], "Color", Color3.new(1.0689, 0.8766, 0.9806))
  I[280].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[280], tex(assets, "sim:cc_ice__em"))
  soft(I[280], "EmissiveStrength", 1.1)
  soft(I[280], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[280].Parent = I[279]
  I[281] = meshPart(assets, "sim:cc_chunk_2"); I[281].Name = "BreakBit6"
  I[281]:SetAttribute("SimPath", "BreakBit6")
  soft(I[281], "CFrame", CFrame.new(0.2073, 2.8497, 3.1455, -0.1289, 0, -0.9917, -0.1572, 0.9873, 0.0204, 0.9791, 0.1586, -0.1273))
  soft(I[281], "Size", Vector3.new(0.774, 1.0428, 0.7156))
  soft(I[281], "Color", Color3.new(1, 1, 1))
  soft(I[281], "Material", Enum.Material.SmoothPlastic)
  soft(I[281], "Transparency", 1)
  pcall(function() I[281].DoubleSided = true end)
  I[281].Anchored = true; I[281].CanCollide = false; I[281].CanQuery = false; I[281].CanTouch = false; I[281].CastShadow = false
  I[281].Parent = folder
  I[282] = Instance.new("SurfaceAppearance"); I[282].Name = "Look"
  I[282]:SetAttribute("SimPath", "BreakBit6.Look")
  soft(I[282], "Color", Color3.new(0.8553, 0.9139, 1.0533))
  I[282].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[282], tex(assets, "sim:cc_ice__em"))
  soft(I[282], "EmissiveStrength", 1.1)
  soft(I[282], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[282].Parent = I[281]
  I[283] = meshPart(assets, "sim:cc_chunk_0"); I[283].Name = "BreakBit7"
  I[283]:SetAttribute("SimPath", "BreakBit7")
  soft(I[283], "CFrame", CFrame.new(0.1383, 3.2455, 2.1357, 0.9813, 0, 0.1924, 0.1642, -0.521, -0.8376, 0.1002, 0.8536, -0.5112))
  soft(I[283], "Size", Vector3.new(0.7754, 1.2476, 0.7028))
  soft(I[283], "Color", Color3.new(1, 1, 1))
  soft(I[283], "Material", Enum.Material.SmoothPlastic)
  soft(I[283], "Transparency", 1)
  pcall(function() I[283].DoubleSided = true end)
  I[283].Anchored = true; I[283].CanCollide = false; I[283].CanQuery = false; I[283].CanTouch = false; I[283].CastShadow = false
  I[283].Parent = folder
  I[284] = Instance.new("SurfaceAppearance"); I[284].Name = "Look"
  I[284]:SetAttribute("SimPath", "BreakBit7.Look")
  soft(I[284], "Color", Color3.new(0.9622, 1.0415, 1.035))
  I[284].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[284], tex(assets, "sim:cc_ice__em"))
  soft(I[284], "EmissiveStrength", 1.1)
  soft(I[284], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[284].Parent = I[283]
  I[285] = meshPart(assets, "sim:cc_chunk_1"); I[285].Name = "BreakBit8"
  I[285]:SetAttribute("SimPath", "BreakBit8")
  soft(I[285], "CFrame", CFrame.new(-0.0626, 3.3249, 2.153, -0.7822, 0, 0.623, -0.317, -0.8609, -0.398, 0.5363, -0.5088, 0.6734))
  soft(I[285], "Size", Vector3.new(0.6158, 0.957, 0.4736))
  soft(I[285], "Color", Color3.new(1, 1, 1))
  soft(I[285], "Material", Enum.Material.SmoothPlastic)
  soft(I[285], "Transparency", 1)
  pcall(function() I[285].DoubleSided = true end)
  I[285].Anchored = true; I[285].CanCollide = false; I[285].CanQuery = false; I[285].CanTouch = false; I[285].CastShadow = false
  I[285].Parent = folder
  I[286] = Instance.new("SurfaceAppearance"); I[286].Name = "Look"
  I[286]:SetAttribute("SimPath", "BreakBit8.Look")
  soft(I[286], "Color", Color3.new(0.9787, 0.886, 1.0899))
  I[286].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[286], tex(assets, "sim:cc_ice__em"))
  soft(I[286], "EmissiveStrength", 1.1)
  soft(I[286], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[286].Parent = I[285]
  I[287] = meshPart(assets, "sim:cc_chunk_2"); I[287].Name = "BreakBit9"
  I[287]:SetAttribute("SimPath", "BreakBit9")
  soft(I[287], "CFrame", CFrame.new(-0.485, 3.181, 2.6099, 0.9156, 0, -0.4022, 0.0417, 0.9946, 0.0949, 0.4, -0.1037, 0.9106))
  soft(I[287], "Size", Vector3.new(0.7643, 1.0298, 0.7067))
  soft(I[287], "Color", Color3.new(1, 1, 1))
  soft(I[287], "Material", Enum.Material.SmoothPlastic)
  soft(I[287], "Transparency", 1)
  pcall(function() I[287].DoubleSided = true end)
  I[287].Anchored = true; I[287].CanCollide = false; I[287].CanQuery = false; I[287].CanTouch = false; I[287].CastShadow = false
  I[287].Parent = folder
  I[288] = Instance.new("SurfaceAppearance"); I[288].Name = "Look"
  I[288]:SetAttribute("SimPath", "BreakBit9.Look")
  soft(I[288], "Color", Color3.new(1.0986, 0.9081, 0.9612))
  I[288].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[288], tex(assets, "sim:cc_ice__em"))
  soft(I[288], "EmissiveStrength", 1.1)
  soft(I[288], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[288].Parent = I[287]
  I[289] = meshPart(assets, "sim:cc_chunk_0"); I[289].Name = "BreakBit10"
  I[289]:SetAttribute("SimPath", "BreakBit10")
  soft(I[289], "CFrame", CFrame.new(-0.5574, 3.0452, 2.1334, 0.0574, 0, 0.9984, -0.9848, -0.1641, 0.0566, 0.1638, -0.9864, -0.0094))
  soft(I[289], "Size", Vector3.new(0.5203, 0.8372, 0.4716))
  soft(I[289], "Color", Color3.new(1, 1, 1))
  soft(I[289], "Material", Enum.Material.SmoothPlastic)
  soft(I[289], "Transparency", 1)
  pcall(function() I[289].DoubleSided = true end)
  I[289].Anchored = true; I[289].CanCollide = false; I[289].CanQuery = false; I[289].CanTouch = false; I[289].CastShadow = false
  I[289].Parent = folder
  I[290] = Instance.new("SurfaceAppearance"); I[290].Name = "Look"
  I[290]:SetAttribute("SimPath", "BreakBit10.Look")
  soft(I[290], "Color", Color3.new(0.8749, 0.8954, 0.9079))
  I[290].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[290], tex(assets, "sim:cc_ice__em"))
  soft(I[290], "EmissiveStrength", 1.1)
  soft(I[290], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[290].Parent = I[289]
  I[291] = meshPart(assets, "sim:cc_chunk_1"); I[291].Name = "BreakBit11"
  I[291]:SetAttribute("SimPath", "BreakBit11")
  soft(I[291], "CFrame", CFrame.new(-0.0795, 3.1069, 2.6973, -0.8702, 0, 0.4926, 0.1559, 0.9486, 0.2753, -0.4673, 0.3164, -0.8255))
  soft(I[291], "Size", Vector3.new(1.1046, 1.7169, 0.8497))
  soft(I[291], "Color", Color3.new(1, 1, 1))
  soft(I[291], "Material", Enum.Material.SmoothPlastic)
  soft(I[291], "Transparency", 1)
  pcall(function() I[291].DoubleSided = true end)
  I[291].Anchored = true; I[291].CanCollide = false; I[291].CanQuery = false; I[291].CanTouch = false; I[291].CastShadow = false
  I[291].Parent = folder
  I[292] = Instance.new("SurfaceAppearance"); I[292].Name = "Look"
  I[292]:SetAttribute("SimPath", "BreakBit11.Look")
  soft(I[292], "Color", Color3.new(0.9813, 0.8953, 0.8734))
  I[292].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[292], tex(assets, "sim:cc_ice__em"))
  soft(I[292], "EmissiveStrength", 1.1)
  soft(I[292], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[292].Parent = I[291]
  I[293] = meshPart(assets, "sim:cc_chunk_2"); I[293].Name = "BreakBit12"
  I[293]:SetAttribute("SimPath", "BreakBit12")
  soft(I[293], "CFrame", CFrame.new(0.2224, 2.8607, 2.3671, -0.4675, 0, -0.884, 0.7445, 0.5391, -0.3938, 0.4765, -0.8423, -0.252))
  soft(I[293], "Size", Vector3.new(0.6363, 0.8574, 0.5883))
  soft(I[293], "Color", Color3.new(1, 1, 1))
  soft(I[293], "Material", Enum.Material.SmoothPlastic)
  soft(I[293], "Transparency", 1)
  pcall(function() I[293].DoubleSided = true end)
  I[293].Anchored = true; I[293].CanCollide = false; I[293].CanQuery = false; I[293].CanTouch = false; I[293].CastShadow = false
  I[293].Parent = folder
  I[294] = Instance.new("SurfaceAppearance"); I[294].Name = "Look"
  I[294]:SetAttribute("SimPath", "BreakBit12.Look")
  soft(I[294], "Color", Color3.new(0.8539, 0.9629, 0.9527))
  I[294].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[294], tex(assets, "sim:cc_ice__em"))
  soft(I[294], "EmissiveStrength", 1.1)
  soft(I[294], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[294].Parent = I[293]
  I[295] = meshPart(assets, "sim:cc_chunk_0"); I[295].Name = "BreakBit13"
  I[295]:SetAttribute("SimPath", "BreakBit13")
  soft(I[295], "CFrame", CFrame.new(-0.3692, 3.1429, 2.4701, 0.0225, 0, -0.9997, -0.229, -0.9734, -0.0052, -0.9732, 0.229, -0.0219))
  soft(I[295], "Size", Vector3.new(1.0841, 1.7443, 0.9827))
  soft(I[295], "Color", Color3.new(1, 1, 1))
  soft(I[295], "Material", Enum.Material.SmoothPlastic)
  soft(I[295], "Transparency", 1)
  pcall(function() I[295].DoubleSided = true end)
  I[295].Anchored = true; I[295].CanCollide = false; I[295].CanQuery = false; I[295].CanTouch = false; I[295].CastShadow = false
  I[295].Parent = folder
  I[296] = Instance.new("SurfaceAppearance"); I[296].Name = "Look"
  I[296]:SetAttribute("SimPath", "BreakBit13.Look")
  soft(I[296], "Color", Color3.new(0.9488, 0.8804, 0.8804))
  I[296].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[296], tex(assets, "sim:cc_ice__em"))
  soft(I[296], "EmissiveStrength", 1.1)
  soft(I[296], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[296].Parent = I[295]
  I[297] = meshPart(assets, "sim:cc_chunk_1"); I[297].Name = "BreakBit14"
  I[297]:SetAttribute("SimPath", "BreakBit14")
  soft(I[297], "CFrame", CFrame.new(-0.0025, 3.0146, 2.5484, -0.1187, 0, 0.9929, -0.9468, 0.3014, -0.1132, -0.2992, -0.9535, -0.0358))
  soft(I[297], "Size", Vector3.new(1.1004, 1.7103, 0.8464))
  soft(I[297], "Color", Color3.new(1, 1, 1))
  soft(I[297], "Material", Enum.Material.SmoothPlastic)
  soft(I[297], "Transparency", 1)
  pcall(function() I[297].DoubleSided = true end)
  I[297].Anchored = true; I[297].CanCollide = false; I[297].CanQuery = false; I[297].CanTouch = false; I[297].CastShadow = false
  I[297].Parent = folder
  I[298] = Instance.new("SurfaceAppearance"); I[298].Name = "Look"
  I[298]:SetAttribute("SimPath", "BreakBit14.Look")
  soft(I[298], "Color", Color3.new(0.9816, 0.9694, 1.0887))
  I[298].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[298], tex(assets, "sim:cc_ice__em"))
  soft(I[298], "EmissiveStrength", 1.1)
  soft(I[298], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[298].Parent = I[297]
  I[299] = meshPart(assets, "sim:cc_chunk_2"); I[299].Name = "BreakBit15"
  I[299]:SetAttribute("SimPath", "BreakBit15")
  soft(I[299], "CFrame", CFrame.new(0.5023, 3.1515, 2.9814, -0.6181, 0, 0.7861, 0.4457, 0.8237, 0.3505, -0.6475, 0.567, -0.5092))
  soft(I[299], "Size", Vector3.new(1.2308, 1.6583, 1.138))
  soft(I[299], "Color", Color3.new(1, 1, 1))
  soft(I[299], "Material", Enum.Material.SmoothPlastic)
  soft(I[299], "Transparency", 1)
  pcall(function() I[299].DoubleSided = true end)
  I[299].Anchored = true; I[299].CanCollide = false; I[299].CanQuery = false; I[299].CanTouch = false; I[299].CastShadow = false
  I[299].Parent = folder
  I[300] = Instance.new("SurfaceAppearance"); I[300].Name = "Look"
  I[300]:SetAttribute("SimPath", "BreakBit15.Look")
  soft(I[300], "Color", Color3.new(1.0994, 0.8866, 0.9542))
  I[300].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[300], tex(assets, "sim:cc_ice__em"))
  soft(I[300], "EmissiveStrength", 1.1)
  soft(I[300], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[300].Parent = I[299]
  I[301] = Instance.new("Part"); I[301].Name = "Last"
  I[301]:SetAttribute("SimPath", "Last")
  soft(I[301], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[301], "Size", Vector3.new(4.32, 0.1, 4.32))
  soft(I[301], "Transparency", 1)
  I[301].Anchored = true; I[301].CanCollide = false; I[301].CanQuery = false; I[301].CanTouch = false; I[301].CastShadow = false
  I[301].Parent = folder
  I[302] = Instance.new("Attachment"); I[302].Name = "A"
  I[302]:SetAttribute("SimPath", "Last.A")
  soft(I[302], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[302].Parent = I[301]
  I[303] = Instance.new("ParticleEmitter"); I[303].Name = "Ring0"
  I[303]:SetAttribute("SimPath", "Last.A.Ring0")
  soft(I[303], "Brightness", 5)
  soft(I[303], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[303], "Enabled", true)
  soft(I[303], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[303], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[303], "FlipbookBlendFrames", false)
  soft(I[303], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[303], "LightEmission", 0.2)
  soft(I[303], "LightInfluence", 0)
  soft(I[303], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[303], "Rate", 0)
  soft(I[303], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.6, 0), NumberSequenceKeypoint.new(1, 18, 0)}))
  soft(I[303], "Speed", NumberRange.new(0.01, 0.01))
  I[303].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[303], "ZOffset", 0.3)
  I[303].Rate = 0
  I[303].Parent = I[302]
  I[304] = Instance.new("ParticleEmitter"); I[304].Name = "Race"
  I[304]:SetAttribute("SimPath", "Last.Race")
  soft(I[304], "Brightness", 4)
  soft(I[304], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[304], "Drag", 5)
  soft(I[304], "Enabled", true)
  soft(I[304], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[304], "LightEmission", 0.6)
  soft(I[304], "LightInfluence", 0)
  soft(I[304], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[304], "Rate", 0)
  soft(I[304], "Rotation", NumberRange.new(90, 90))
  soft(I[304], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[304], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[304], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.304, 0.864), NumberSequenceKeypoint.new(0.5, 1.728, 0.576), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[304], "Speed", NumberRange.new(43.2, 95.04))
  soft(I[304], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[304].Texture = tex(assets, "sim:spark_needle")
  I[304].Rate = 0
  I[304].Parent = I[301]
  I[305] = Instance.new("Part"); I[305].Name = "LastSnow"
  I[305]:SetAttribute("SimPath", "LastSnow")
  soft(I[305], "CFrame", CFrame.new(0, 3.312, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[305], "Size", Vector3.new(7.2, 0.5, 7.2))
  soft(I[305], "Transparency", 1)
  I[305].Anchored = true; I[305].CanCollide = false; I[305].CanQuery = false; I[305].CanTouch = false; I[305].CastShadow = false
  I[305].Parent = folder
  I[306] = Instance.new("ParticleEmitter"); I[306].Name = "Puffs"
  I[306]:SetAttribute("SimPath", "LastSnow.Puffs")
  soft(I[306], "Acceleration", Vector3.new(0, 3, 0))
  soft(I[306], "Brightness", 4.5)
  soft(I[306], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[306], "Drag", 3)
  soft(I[306], "Enabled", true)
  soft(I[306], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[306], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[306], "FlipbookBlendFrames", false)
  soft(I[306], "Lifetime", NumberRange.new(0.55, 1))
  soft(I[306], "LightInfluence", 0)
  soft(I[306], "Rate", 0)
  soft(I[306], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[306], "Rotation", NumberRange.new(0, 360))
  soft(I[306], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[306], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[306], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72, 0.288), NumberSequenceKeypoint.new(0.3, 2.448, 0.72), NumberSequenceKeypoint.new(0.6, 2.016, 0.576), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[306], "Speed", NumberRange.new(25.92, 46.08))
  I[306].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[306], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[306].Rate = 0
  I[306].Parent = I[305]
  I[307] = Instance.new("Part"); I[307].Name = "Lamp"
  I[307]:SetAttribute("SimPath", "Lamp")
  soft(I[307], "CFrame", CFrame.new(0, 3, -4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[307], "Size", Vector3.new(1, 1, 1))
  soft(I[307], "Transparency", 1)
  I[307].Anchored = true; I[307].CanCollide = false; I[307].CanQuery = false; I[307].CanTouch = false; I[307].CastShadow = false
  I[307].Parent = folder
  I[308] = Instance.new("PointLight"); I[308].Name = "L"
  I[308]:SetAttribute("SimPath", "Lamp.L")
  soft(I[308], "Brightness", 0)
  soft(I[308], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[308], "Enabled", true)
  soft(I[308], "Range", 36)
  I[308].Parent = I[307]
  I[309] = Instance.new("Part"); I[309].Name = "Lamp2"
  I[309]:SetAttribute("SimPath", "Lamp2")
  soft(I[309], "CFrame", CFrame.new(0, 5, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[309], "Size", Vector3.new(1, 1, 1))
  soft(I[309], "Transparency", 1)
  I[309].Anchored = true; I[309].CanCollide = false; I[309].CanQuery = false; I[309].CanTouch = false; I[309].CastShadow = false
  I[309].Parent = folder
  I[310] = Instance.new("PointLight"); I[310].Name = "L"
  I[310]:SetAttribute("SimPath", "Lamp2.L")
  soft(I[310], "Brightness", 0)
  soft(I[310], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[310], "Enabled", true)
  soft(I[310], "Range", 44)
  I[310].Parent = I[309]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Comet.T0" then I[16].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Comet.T1" then I[16].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T0" then I[245].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T1" then I[245].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T0" then I[249].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T1" then I[249].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T0" then I[253].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T1" then I[253].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T0" then I[257].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T1" then I[257].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(15.5, 8.8, -25.5), Vector3.new(0, 5.6, -0.5)); cam.FieldOfView = 56 end
  task.delay(0.1000, function() local x = find(h, "Sky.A.Point"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.5000, function() local x = find(h, "Stand0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.5000, function() local x = find(h, "Stand0"); TweenService:Create(x, TweenInfo.new(1.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(14, 0.05, 14)}):Play() end)
  task.delay(0.5000, function() local x = find(h, "Stand1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.5000, function() local x = find(h, "Stand1"); TweenService:Create(x, TweenInfo.new(1.6500000000000001, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(10.36, 0.05, 10.36)}):Play() end)
  task.delay(0.5000, function() local x = find(h, "Stand2"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.5000, function() local x = find(h, "Stand2"); TweenService:Create(x, TweenInfo.new(1.7000000000000002, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(16.1, 0.05, 16.1)}):Play() end)
  task.delay(0.5000, function() local x = find(h, "Comet"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.5000, function() local x = find(h, "Comet"); x.Size = Vector3.new(0.7129, 0.61, 0.671); TweenService:Create(x, TweenInfo.new(1.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.7525, 4.0667, 4.4734)}):Play() end)
  task.delay(0.5000, function() local x = find(h, "Comet.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.5000, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(2.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -4, -0.133, 0.7544, 0.6428, -0.9636, 0.0533, -0.262, -0.2319, -0.6542, 0.7198) or CFrame.new(0, 3, -4, -0.133, 0.7544, 0.6428, -0.9636, 0.0533, -0.262, -0.2319, -0.6542, 0.7198)}):Play() end)
  task.delay(0.5000, function() local x = find(h, "Comet.Flame"); if not x then return end; x.Rate = 46 end)
  task.delay(0.5000, function() local x = find(h, "Comet.Flame"); if not x then return end; x.Enabled = true task.delay(2.1, function() local x = find(h, "Comet.Flame"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.5000, function() local x = find(h, "Comet.Shed"); if not x then return end; x.Rate = 50 end)
  task.delay(0.5000, function() local x = find(h, "Comet.Shed"); if not x then return end; x.Enabled = true task.delay(2.1, function() local x = find(h, "Comet.Shed"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.5000, function() local x = find(h, "Brace.Pull"); if not x then return end; x.Rate = 120 end)
  task.delay(1.5000, function() local x = find(h, "Brace.Pull"); if not x then return end; x.Enabled = true task.delay(1, function() local x = find(h, "Brace.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2000, function() local x = find(h, "Stand0"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.2000, function() local x = find(h, "Stand1"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.2000, function() local x = find(h, "Stand2"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.6000, function() local x = find(h, "Comet.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.6000, function() local x = find(h, "Catch.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6000, function() local x = find(h, "Catch.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6000, function() local x = find(h, "Catch.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6000, function() local x = find(h, "Catch.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(36) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6000, function() local x = find(h, "Catch.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(32) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6000, function() local x = find(h, "CatchSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(38) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6000, function() local x = find(h, "Wave.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6000, function() local x = find(h, "Wave.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(46) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6000, function() local x = find(h, "WaveDome"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(2.6000, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(38, 13.68, 38)}):Play() end)
  task.delay(2.6000, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 6.89, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 6.89, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.6000, function() local x = find(h, "Frost0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(2.6000, function() local x = find(h, "Frost0"); TweenService:Create(x, TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(28, 0.05, 28)}):Play() end)
  task.delay(2.6000, function() local x = find(h, "Frost1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(2.6000, function() local x = find(h, "Frost1"); TweenService:Create(x, TweenInfo.new(0.21000000000000002, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(20.72, 0.05, 20.72)}):Play() end)
  task.delay(2.6000, function() local x = find(h, "Frost2"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(2.6000, function() local x = find(h, "Frost2"); TweenService:Create(x, TweenInfo.new(0.26, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(13.44, 0.05, 13.44)}):Play() end)
  task.delay(2.6000, function() local x = find(h, "Frost3"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(2.6000, function() local x = find(h, "Frost3"); TweenService:Create(x, TweenInfo.new(0.31000000000000005, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(32.2, 0.05, 32.2)}):Play() end)
  task.delay(2.6000, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 2 end)
  task.delay(2.6000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.22 end)
  task.delay(2.6000, function() if h.screen == false then return end; camfx("shake", {amp = 0.75, freq = 26, time = 0.5}) end)
  task.delay(2.6200, function() local x = find(h, "WaveSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(23) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6200, function() local x = find(h, "Halo.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6300, function() local x = find(h, "CatchSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(38) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6500, function() local x = find(h, "Catch.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(11) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6500, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(2.6600, function() local x = find(h, "WaveDome"); TweenService:Create(x, TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.6600, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.6800, function() local x = find(h, "Heel0L"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.6800, function() local x = find(h, "Heel0L"); TweenService:Create(x, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.4191, 0.6053, 1.4717, -0.8566, 0.3594, -0.3701, 0.1111, 0.829, 0.548, 0.5038, 0.4284, -0.7501) or CFrame.new(-1.4191, 0.6053, 1.4717, -0.8566, 0.3594, -0.3701, 0.1111, 0.829, 0.548, 0.5038, 0.4284, -0.7501)}):Play() end)
  task.delay(2.6800, function() local x = find(h, "Heel0R"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.6800, function() local x = find(h, "Heel0R"); TweenService:Create(x, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.5415, 0.66, 1.4676, -0.4641, -0.3594, -0.8096, -0.5571, 0.829, -0.0488, 0.6887, 0.4284, -0.585) or CFrame.new(1.5415, 0.66, 1.4676, -0.4641, -0.3594, -0.8096, -0.5571, 0.829, -0.0488, 0.6887, 0.4284, -0.585)}):Play() end)
  task.delay(2.7000, function() local x = find(h, "Wave.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7000, function() local x = find(h, "Halo.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7700, function() local x = find(h, "Heel1L"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.7700, function() local x = find(h, "Heel1L"); TweenService:Create(x, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.6898, 0.7121, 2.9218, -0.5774, 0.3594, 0.7331, 0.5582, 0.829, 0.0332, -0.5958, 0.4284, -0.6793) or CFrame.new(-1.6898, 0.7121, 2.9218, -0.5774, 0.3594, 0.7331, 0.5582, 0.829, 0.0332, -0.5958, 0.4284, -0.6793)}):Play() end)
  task.delay(2.7700, function() local x = find(h, "Heel1R"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.7700, function() local x = find(h, "Heel1R"); TweenService:Create(x, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.7468, 0.7802, 2.8441, -0.2142, -0.3594, 0.9083, 0.3735, 0.829, 0.4162, -0.9026, 0.4284, -0.0433) or CFrame.new(1.7468, 0.7802, 2.8441, -0.2142, -0.3594, 0.9083, 0.3735, 0.829, 0.4162, -0.9026, 0.4284, -0.0433)}):Play() end)
  task.delay(2.8600, function() local x = find(h, "Heel2L"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.8600, function() local x = find(h, "Heel2L"); TweenService:Create(x, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.9675, 0.9935, 4.0486, -0.6719, 0.3594, -0.6475, -0.0886, 0.829, 0.5521, 0.7353, 0.4284, -0.5252) or CFrame.new(-1.9675, 0.9935, 4.0486, -0.6719, 0.3594, -0.6475, -0.0886, 0.829, 0.5521, 0.7353, 0.4284, -0.5252)}):Play() end)
  task.delay(2.8600, function() local x = find(h, "Heel2R"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.8600, function() local x = find(h, "Heel2R"); TweenService:Create(x, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.0592, 0.955, 4.2578, -0.3026, -0.3594, 0.8828, 0.3307, 0.829, 0.4509, -0.8939, 0.4284, -0.132) or CFrame.new(2.0592, 0.955, 4.2578, -0.3026, -0.3594, 0.8828, 0.3307, 0.829, 0.4509, -0.8939, 0.4284, -0.132)}):Play() end)
  task.delay(2.9000, function() local x = find(h, "Leak.Star"); if not x then return end; x.Rate = 22 end)
  task.delay(2.9000, function() local x = find(h, "Leak.Star"); if not x then return end; x.Enabled = true task.delay(1.6499999999999995, function() local x = find(h, "Leak.Star"); if not x then return end; x.Enabled = false end) end)
  task.delay(3.1000, function() local x = find(h, "Squeeze.Pull"); if not x then return end; x.Rate = 130 end)
  task.delay(3.1000, function() local x = find(h, "Squeeze.Pull"); if not x then return end; x.Enabled = true task.delay(1.3999999999999995, function() local x = find(h, "Squeeze.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(3.1000, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(3.8971, 3.3347, 3.6682)}):Play() end)
  task.delay(3.1000, function() local x = find(h, "Comet.Look"); TweenService:Create(x, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {EmissiveStrength = 1}):Play() end)
  task.delay(3.2500, function() local x = find(h, "Crack0.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2500, function() local x = find(h, "Crack0.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2500, function() local x = find(h, "Crack0.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2500, function() local x = find(h, "Crack0.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2500, function() local x = find(h, "Crack0Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2500, function() local x = find(h, "Press0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2500, function() if h.screen == false then return end; camfx("shake", {amp = 0.25, freq = 28, time = 0.3}) end)
  task.delay(3.2800, function() local x = find(h, "Crack0Sky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2800, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.07, 3.042, -4, -0.1788, 0.7449, 0.6428, -0.9651, -0.0056, -0.262, -0.1916, -0.6672, 0.7198) or CFrame.new(-0.07, 3.042, -4, -0.1788, 0.7449, 0.6428, -0.9651, -0.0056, -0.262, -0.1916, -0.6672, 0.7198)}):Play() end)
  task.delay(3.3000, function() local x = find(h, "Crack0.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3150, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.07, 2.958, -4, -0.0867, 0.7611, 0.6428, -0.8644, 0.2633, -0.4284, -0.4953, -0.5928, 0.6351) or CFrame.new(0.07, 2.958, -4, -0.0867, 0.7611, 0.6428, -0.8644, 0.2633, -0.4284, -0.4953, -0.5928, 0.6351)}):Play() end)
  task.delay(3.3500, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.07, 3.042, -4, -0.1788, 0.7449, 0.6428, -0.7622, 0.3083, -0.5693, -0.6222, -0.5917, 0.5126) or CFrame.new(-0.07, 3.042, -4, -0.1788, 0.7449, 0.6428, -0.7622, 0.3083, -0.5693, -0.6222, -0.5917, 0.5126)}):Play() end)
  task.delay(3.3850, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.07, 2.958, -4, -0.0867, 0.7611, 0.6428, -0.5307, 0.5108, -0.6764, -0.8431, -0.3998, 0.3596) or CFrame.new(0.07, 2.958, -4, -0.0867, 0.7611, 0.6428, -0.5307, 0.5108, -0.6764, -0.8431, -0.3998, 0.3596)}):Play() end)
  task.delay(3.4200, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.07, 3.042, -4, -0.1788, 0.7449, 0.6428, -0.3808, 0.55, -0.7433, -0.9072, -0.3777, 0.1853) or CFrame.new(-0.07, 3.042, -4, -0.1788, 0.7449, 0.6428, -0.3808, 0.55, -0.7433, -0.9072, -0.3777, 0.1853)}):Play() end)
  task.delay(3.4550, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.07, 2.958, -4, -0.0867, 0.7611, 0.6428, -0.0728, 0.6387, -0.766, -0.9936, -0.1132, 0) or CFrame.new(0.07, 2.958, -4, -0.0867, 0.7611, 0.6428, -0.0728, 0.6387, -0.766, -0.9936, -0.1132, 0)}):Play() end)
  task.delay(3.4900, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.07, 3.042, -4, -0.1788, 0.7449, 0.6428, 0.0896, 0.6629, -0.7433, -0.9798, -0.0753, -0.1853) or CFrame.new(-0.07, 3.042, -4, -0.1788, 0.7449, 0.6428, 0.0896, 0.6629, -0.7433, -0.9798, -0.0753, -0.1853)}):Play() end)
  task.delay(3.5250, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.07, 2.958, -4, -0.0867, 0.7611, 0.6428, 0.4022, 0.617, -0.6764, -0.9114, 0.1999, -0.3596) or CFrame.new(0.07, 2.958, -4, -0.0867, 0.7611, 0.6428, 0.4022, 0.617, -0.6764, -0.9114, 0.1999, -0.3596)}):Play() end)
  task.delay(3.6000, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(3.0416, 2.6027, 2.863)}):Play() end)
  task.delay(3.6000, function() local x = find(h, "Comet.Look"); TweenService:Create(x, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {EmissiveStrength = 1.7}):Play() end)
  task.delay(3.7500, function() local x = find(h, "Crack1.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7500, function() local x = find(h, "Crack1.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7500, function() local x = find(h, "Crack1.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7500, function() local x = find(h, "Crack1.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7500, function() local x = find(h, "Crack1Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7500, function() local x = find(h, "Press1.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7500, function() if h.screen == false then return end; camfx("shake", {amp = 0.35, freq = 28, time = 0.3}) end)
  task.delay(3.7800, function() local x = find(h, "Crack1Sky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7800, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.14, 3.084, -4, -0.224, 0.7326, 0.6428, -0.9629, -0.0645, -0.262, -0.1505, -0.6776, 0.7198) or CFrame.new(-0.14, 3.084, -4, -0.224, 0.7326, 0.6428, -0.9629, -0.0645, -0.262, -0.1505, -0.6776, 0.7198)}):Play() end)
  task.delay(3.8000, function() local x = find(h, "Crack1.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.8150, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.14, 2.916, -4, -0.0401, 0.765, 0.6428, -0.6932, 0.442, -0.5693, -0.7196, -0.4684, 0.5126) or CFrame.new(0.14, 2.916, -4, -0.0401, 0.765, 0.6428, -0.6932, 0.442, -0.5693, -0.7196, -0.4684, 0.5126)}):Play() end)
  task.delay(3.8500, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.14, 3.084, -4, -0.224, 0.7326, 0.6428, -0.4137, 0.5257, -0.7433, -0.8824, -0.4324, 0.1853) or CFrame.new(-0.14, 3.084, -4, -0.224, 0.7326, 0.6428, -0.4137, 0.5257, -0.7433, -0.8824, -0.4324, 0.1853)}):Play() end)
  task.delay(3.8850, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.14, 2.916, -4, -0.0401, 0.765, 0.6428, 0.2089, 0.6355, -0.7433, -0.9771, 0.1045, -0.1853) or CFrame.new(0.14, 2.916, -4, -0.0401, 0.765, 0.6428, 0.2089, 0.6355, -0.7433, -0.9771, 0.1045, -0.1853)}):Play() end)
  task.delay(3.9200, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.14, 3.084, -4, -0.224, 0.7326, 0.6428, 0.5002, 0.6524, -0.5693, -0.8364, 0.194, -0.5126) or CFrame.new(-0.14, 3.084, -4, -0.224, 0.7326, 0.6428, 0.5002, 0.6524, -0.5693, -0.8364, 0.194, -0.5126)}):Play() end)
  task.delay(3.9550, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.14, 2.916, -4, -0.0401, 0.765, 0.6428, 0.9269, 0.2687, -0.262, -0.3732, 0.5853, -0.7198) or CFrame.new(0.14, 2.916, -4, -0.0401, 0.765, 0.6428, 0.9269, 0.2687, -0.262, -0.3732, 0.5853, -0.7198)}):Play() end)
  task.delay(3.9900, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.14, 3.084, -4, -0.224, 0.7326, 0.6428, 0.9732, 0.204, 0.1066, -0.053, 0.6494, -0.7586) or CFrame.new(-0.14, 3.084, -4, -0.224, 0.7326, 0.6428, 0.9732, 0.204, 0.1066, -0.053, 0.6494, -0.7586)}):Play() end)
  task.delay(4.0250, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.14, 2.916, -4, -0.0401, 0.765, 0.6428, 0.8277, -0.335, 0.4503, 0.5598, 0.5501, -0.6197) or CFrame.new(0.14, 2.916, -4, -0.0401, 0.765, 0.6428, 0.8277, -0.335, 0.4503, 0.5598, 0.5501, -0.6197)}):Play() end)
  task.delay(4.1000, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(2.0911, 1.7894, 1.9683)}):Play() end)
  task.delay(4.1000, function() local x = find(h, "Comet.Look"); TweenService:Create(x, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {EmissiveStrength = 2.4}):Play() end)
  task.delay(4.2500, function() local x = find(h, "Crack2.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.2500, function() local x = find(h, "Crack2.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.2500, function() local x = find(h, "Crack2.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.2500, function() local x = find(h, "Crack2.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.2500, function() local x = find(h, "Crack2.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.2500, function() local x = find(h, "Crack2Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.2500, function() local x = find(h, "Press2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.2500, function() if h.screen == false then return end; camfx("shake", {amp = 0.45, freq = 28, time = 0.3}) end)
  task.delay(4.2800, function() local x = find(h, "Crack2Sky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.2800, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.21, 3.126, -4, -0.2683, 0.7175, 0.6428, -0.9572, -0.1232, -0.262, -0.1088, -0.6855, 0.7198) or CFrame.new(-0.21, 3.126, -4, -0.2683, 0.7175, 0.6428, -0.9572, -0.1232, -0.262, -0.1088, -0.6855, 0.7198)}):Play() end)
  task.delay(4.3000, function() local x = find(h, "Crack2.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.3150, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.21, 2.874, -4, 0.0067, 0.766, 0.6428, -0.4645, 0.5716, -0.6764, -0.8855, -0.2941, 0.3596) or CFrame.new(0.21, 2.874, -4, 0.0067, 0.766, 0.6428, -0.4645, 0.5716, -0.6764, -0.8855, -0.2941, 0.3596)}):Play() end)
  task.delay(4.3500, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.21, 3.126, -4, -0.2683, 0.7175, 0.6428, 0.0082, 0.6689, -0.7433, -0.9633, -0.1941, -0.1853) or CFrame.new(-0.21, 3.126, -4, -0.2683, 0.7175, 0.6428, 0.0082, 0.6689, -0.7433, -0.9633, -0.1941, -0.1853)}):Play() end)
  task.delay(4.3850, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.21, 2.874, -4, 0.0067, 0.766, 0.6428, 0.8321, 0.3522, -0.4284, -0.5545, 0.5378, -0.6351) or CFrame.new(0.21, 2.874, -4, 0.0067, 0.766, 0.6428, 0.8321, 0.3522, -0.4284, -0.5545, 0.5378, -0.6351)}):Play() end)
  task.delay(4.4200, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.21, 3.126, -4, -0.2683, 0.7175, 0.6428, 0.9589, 0.263, 0.1066, -0.0926, 0.645, -0.7586) or CFrame.new(-0.21, 3.126, -4, -0.2683, 0.7175, 0.6428, 0.9589, 0.263, 0.1066, -0.0926, 0.645, -0.7586)}):Play() end)
  task.delay(4.4550, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.21, 2.874, -4, 0.0067, 0.766, 0.6428, 0.6385, -0.498, 0.5868, 0.7696, 0.4065, -0.4924) or CFrame.new(0.21, 2.874, -4, 0.0067, 0.766, 0.6428, 0.6385, -0.498, 0.5868, 0.7696, 0.4065, -0.4924)}):Play() end)
  task.delay(4.4900, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.21, 3.126, -4, -0.2683, 0.7175, 0.6428, 0.1923, -0.6139, 0.7656, 0.944, 0.329, 0.0267) or CFrame.new(-0.21, 3.126, -4, -0.2683, 0.7175, 0.6428, 0.1923, -0.6139, 0.7656, 0.944, 0.329, 0.0267)}):Play() end)
  task.delay(4.5250, function() local x = find(h, "Comet"); TweenService:Create(x, TweenInfo.new(0.035, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.21, 2.874, -4, 0.0067, 0.766, 0.6428, -0.6987, -0.4563, 0.551, 0.7154, -0.4528, 0.5321) or CFrame.new(0.21, 2.874, -4, 0.0067, 0.766, 0.6428, -0.6987, -0.4563, 0.551, 0.7154, -0.4528, 0.5321)}):Play() end)
  task.delay(4.6000, function() local x = find(h, "Comet"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.6000, function() local x = find(h, "Boom.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6000, function() local x = find(h, "Boom.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6000, function() local x = find(h, "Boom.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6000, function() local x = find(h, "Boom.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(40) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6000, function() local x = find(h, "Boom.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(38) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6000, function() local x = find(h, "BoomSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(50) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6000, function() local x = find(h, "Wave2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6000, function() local x = find(h, "Wave2.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(54) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6000, function() local x = find(h, "Wave2Dome"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(4.6000, function() local x = find(h, "Wave2Dome"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(48, 17.28, 48)}):Play() end)
  task.delay(4.6000, function() local x = find(h, "Wave2Dome"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 8.69, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 8.69, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(4.6000, function() local x = find(h, "Crater"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.6000, function() local x = find(h, "Crater"); x.Size = Vector3.new(7.0279, 0.05, 7.301); TweenService:Create(x, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(11.7131, 2.437, 12.1684)}):Play() end)
  task.delay(4.6000, function() local x = find(h, "Crater"); TweenService:Create(x, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0483, 0.509, -0.9691, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387) or CFrame.new(0.0483, 0.509, -0.9691, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387)}):Play() end)
  task.delay(4.6000, function() local x = find(h, "Bit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.6000, function() local x = find(h, "Bit0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(9.86, 44.29, -10.95); x.AssemblyAngularVelocity = Vector3.new(-0.670, 3.143, -4.787) end)
  task.delay(4.6000, function() local x = find(h, "Bit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.6000, function() local x = find(h, "Bit1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(24.05, 28.28, -12.4); x.AssemblyAngularVelocity = Vector3.new(-3.257, -4.051, -3.055) end)
  task.delay(4.6000, function() local x = find(h, "Bit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.6000, function() local x = find(h, "Bit2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-16.02, 41.05, 18.86); x.AssemblyAngularVelocity = Vector3.new(5.519, -4.146, -6.866) end)
  task.delay(4.6000, function() local x = find(h, "Bit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.6000, function() local x = find(h, "Bit3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(8.22, 50.92, -15); x.AssemblyAngularVelocity = Vector3.new(-6.225, 0.769, 1.485) end)
  task.delay(4.6000, function() local x = find(h, "Bit4"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.6000, function() local x = find(h, "Bit4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-19.5, 46.14, -17.4); x.AssemblyAngularVelocity = Vector3.new(-5.770, -2.134, 5.083) end)
  task.delay(4.6000, function() local x = find(h, "Bit5"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.6000, function() local x = find(h, "Bit5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-6.84, 42.37, -18.63); x.AssemblyAngularVelocity = Vector3.new(-5.542, 3.967, -6.627) end)
  task.delay(4.6000, function() local x = find(h, "Bit6"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.6000, function() local x = find(h, "Bit6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-21.11, 43.36, -20.58); x.AssemblyAngularVelocity = Vector3.new(-4.593, 4.793, -3.366) end)
  task.delay(4.6000, function() local x = find(h, "Bit7"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.6000, function() local x = find(h, "Bit7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(20.25, 29.66, -24); x.AssemblyAngularVelocity = Vector3.new(0.865, -5.064, -5.772) end)
  task.delay(4.6000, function() local x = find(h, "Bit8"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.6000, function() local x = find(h, "Bit8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(29.57, 28.58, 4.06); x.AssemblyAngularVelocity = Vector3.new(-6.305, 0.403, -4.561) end)
  task.delay(4.6000, function() local x = find(h, "Bit9"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.6000, function() local x = find(h, "Bit9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-3.49, 50.47, -30.84); x.AssemblyAngularVelocity = Vector3.new(-6.580, 6.886, 5.431) end)
  task.delay(4.6000, function() local x = find(h, "Bit10"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.6000, function() local x = find(h, "Bit10"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-16.06, 38.75, 21.19); x.AssemblyAngularVelocity = Vector3.new(1.910, -6.242, 1.437) end)
  task.delay(4.6000, function() local x = find(h, "Bit11"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.6000, function() local x = find(h, "Bit11"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(19.18, 30.92, -9.31); x.AssemblyAngularVelocity = Vector3.new(1.510, -4.450, -6.075) end)
  task.delay(4.6000, function() local x = find(h, "Lamp2.L"); if not x then return end; x.Brightness = 2.3 end)
  task.delay(4.6000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.26 end)
  task.delay(4.6000, function() if h.screen == false then return end; camfx("shake", {amp = 1, freq = 24, time = 0.7}) end)
  task.delay(4.6200, function() local x = find(h, "Wave2Snow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(27) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6300, function() local x = find(h, "BoomSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(50) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6500, function() local x = find(h, "Boom.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6500, function() local x = find(h, "Twist0"); local P = {Vector3.new(5.168, 0.5, 0.881), Vector3.new(4.722, 0.775, 1.951), Vector3.new(4.055, 1.049, 2.916), Vector3.new(3.191, 1.324, 3.73), Vector3.new(2.163, 1.598, 4.354), Vector3.new(1.015, 1.873, 4.754), Vector3.new(-0.206, 2.147, 4.908), Vector3.new(-1.447, 2.422, 4.803), Vector3.new(-2.652, 2.696, 4.437), Vector3.new(-3.766, 2.971, 3.821), Vector3.new(-4.739, 3.245, 2.976), Vector3.new(-5.523, 3.52, 1.936), Vector3.new(-6.079, 3.794, 0.743), Vector3.new(-6.377, 4.069, -0.554), Vector3.new(-6.398, 4.343, -1.899), Vector3.new(-6.136, 4.618, -3.233), Vector3.new(-5.595, 4.892, -4.496), Vector3.new(-4.796, 5.167, -5.631), Vector3.new(-3.766, 5.441, -6.584), Vector3.new(-2.549, 5.716, -7.308), Vector3.new(-1.193, 5.99, -7.768), Vector3.new(0.242, 6.265, -7.937), Vector3.new(1.696, 6.539, -7.802), Vector3.new(3.103, 6.814, -7.362), Vector3.new(4.4, 7.088, -6.632), Vector3.new(5.528, 7.363, -5.638), Vector3.new(6.432, 7.637, -4.42), Vector3.new(7.068, 7.912, -3.027), Vector3.new(7.403, 8.186, -1.518), Vector3.new(7.417, 8.461, 0.042), Vector3.new(7.103, 8.735, 1.585), Vector3.new(6.468, 9.01, 3.042), Vector3.new(5.536, 9.284, 4.346), Vector3.new(4.342, 9.559, 5.437), Vector3.new(2.934, 9.833, 6.263), Vector3.new(1.372, 10.108, 6.782), Vector3.new(-0.278, 10.382, 6.966), Vector3.new(-1.945, 10.657, 6.8), Vector3.new(-3.554, 10.931, 6.287), Vector3.new(-5.034, 11.206, 5.443), Vector3.new(-6.316, 11.48, 4.3), Vector3.new(-7.341, 11.755, 2.903), Vector3.new(-8.058, 12.029, 1.31), Vector3.new(-8.43, 12.304, -0.41), Vector3.new(-8.437, 12.578, -2.186), Vector3.new(-8.07, 12.853, -3.937), Vector3.new(-7.341, 13.127, -5.587), Vector3.new(-6.277, 13.402, -7.061), Vector3.new(-4.918, 13.676, -8.291), Vector3.new(-3.32, 13.951, -9.217), Vector3.new(-1.551, 14.225, -9.796), Vector3.new(0.314, 14.5, -9.995)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6500, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(4.6500, function() local x = find(h, "Twist2"); local P = {Vector3.new(-5.168, 0.5, -2.881), Vector3.new(-4.722, 0.775, -3.951), Vector3.new(-4.055, 1.049, -4.916), Vector3.new(-3.191, 1.324, -5.73), Vector3.new(-2.163, 1.598, -6.354), Vector3.new(-1.015, 1.873, -6.754), Vector3.new(0.206, 2.147, -6.908), Vector3.new(1.447, 2.422, -6.803), Vector3.new(2.652, 2.696, -6.437), Vector3.new(3.766, 2.971, -5.821), Vector3.new(4.739, 3.245, -4.976), Vector3.new(5.523, 3.52, -3.936), Vector3.new(6.079, 3.794, -2.743), Vector3.new(6.377, 4.069, -1.446), Vector3.new(6.398, 4.343, -0.101), Vector3.new(6.136, 4.618, 1.233), Vector3.new(5.595, 4.892, 2.496), Vector3.new(4.796, 5.167, 3.631), Vector3.new(3.766, 5.441, 4.584), Vector3.new(2.549, 5.716, 5.308), Vector3.new(1.193, 5.99, 5.768), Vector3.new(-0.242, 6.265, 5.937), Vector3.new(-1.696, 6.539, 5.802), Vector3.new(-3.103, 6.814, 5.362), Vector3.new(-4.4, 7.088, 4.632), Vector3.new(-5.528, 7.363, 3.638), Vector3.new(-6.432, 7.637, 2.42), Vector3.new(-7.068, 7.912, 1.027), Vector3.new(-7.403, 8.186, -0.482), Vector3.new(-7.417, 8.461, -2.042), Vector3.new(-7.103, 8.735, -3.585), Vector3.new(-6.468, 9.01, -5.042), Vector3.new(-5.536, 9.284, -6.346), Vector3.new(-4.342, 9.559, -7.437), Vector3.new(-2.934, 9.833, -8.263), Vector3.new(-1.372, 10.108, -8.782), Vector3.new(0.278, 10.382, -8.966), Vector3.new(1.945, 10.657, -8.8), Vector3.new(3.554, 10.931, -8.287), Vector3.new(5.034, 11.206, -7.443), Vector3.new(6.316, 11.48, -6.3), Vector3.new(7.341, 11.755, -4.903), Vector3.new(8.058, 12.029, -3.31), Vector3.new(8.43, 12.304, -1.59), Vector3.new(8.437, 12.578, 0.186), Vector3.new(8.07, 12.853, 1.937), Vector3.new(7.341, 13.127, 3.587), Vector3.new(6.277, 13.402, 5.061), Vector3.new(4.918, 13.676, 6.291), Vector3.new(3.32, 13.951, 7.217), Vector3.new(1.551, 14.225, 7.796), Vector3.new(-0.314, 14.5, 7.995)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6500, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(4.6500, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(4.6600, function() local x = find(h, "Wave2Dome"); TweenService:Create(x, TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.6600, function() local x = find(h, "Lamp2.L"); TweenService:Create(x, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(4.7000, function() local x = find(h, "Wave2.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.7000, function() local x = find(h, "Sign0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(4.7000, function() local x = find(h, "Sign0"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(34, 0.05, 34)}):Play() end)
  task.delay(4.7000, function() local x = find(h, "Sign0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 3.1000000000000005); local ang = math.rad(20 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 3.1000000000000005 then c:Disconnect() end end) end)
  task.delay(4.7000, function() local x = find(h, "Sign1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 3.1000000000000005); local ang = math.rad(-20 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 3.1000000000000005 then c:Disconnect() end end) end)
  task.delay(4.7000, function() local x = find(h, "Twist1"); local P = {Vector3.new(-1.881, 0.5, 4.168), Vector3.new(-2.951, 0.775, 3.722), Vector3.new(-3.916, 1.049, 3.055), Vector3.new(-4.73, 1.324, 2.191), Vector3.new(-5.354, 1.598, 1.163), Vector3.new(-5.754, 1.873, 0.015), Vector3.new(-5.908, 2.147, -1.206), Vector3.new(-5.803, 2.422, -2.447), Vector3.new(-5.437, 2.696, -3.652), Vector3.new(-4.821, 2.971, -4.766), Vector3.new(-3.976, 3.245, -5.739), Vector3.new(-2.936, 3.52, -6.523), Vector3.new(-1.743, 3.794, -7.079), Vector3.new(-0.446, 4.069, -7.377), Vector3.new(0.899, 4.343, -7.398), Vector3.new(2.233, 4.618, -7.136), Vector3.new(3.496, 4.892, -6.595), Vector3.new(4.631, 5.167, -5.796), Vector3.new(5.584, 5.441, -4.766), Vector3.new(6.308, 5.716, -3.549), Vector3.new(6.768, 5.99, -2.193), Vector3.new(6.937, 6.265, -0.758), Vector3.new(6.802, 6.539, 0.696), Vector3.new(6.362, 6.814, 2.103), Vector3.new(5.632, 7.088, 3.4), Vector3.new(4.638, 7.363, 4.528), Vector3.new(3.42, 7.637, 5.432), Vector3.new(2.027, 7.912, 6.068), Vector3.new(0.518, 8.186, 6.403), Vector3.new(-1.042, 8.461, 6.417), Vector3.new(-2.585, 8.735, 6.103), Vector3.new(-4.042, 9.01, 5.468), Vector3.new(-5.346, 9.284, 4.536), Vector3.new(-6.437, 9.559, 3.342), Vector3.new(-7.263, 9.833, 1.934), Vector3.new(-7.782, 10.108, 0.372), Vector3.new(-7.966, 10.382, -1.278), Vector3.new(-7.8, 10.657, -2.945), Vector3.new(-7.287, 10.931, -4.554), Vector3.new(-6.443, 11.206, -6.034), Vector3.new(-5.3, 11.48, -7.316), Vector3.new(-3.903, 11.755, -8.341), Vector3.new(-2.31, 12.029, -9.058), Vector3.new(-0.59, 12.304, -9.43), Vector3.new(1.186, 12.578, -9.437), Vector3.new(2.937, 12.853, -9.07), Vector3.new(4.587, 13.127, -8.341), Vector3.new(6.061, 13.402, -7.277), Vector3.new(7.291, 13.676, -5.918), Vector3.new(8.217, 13.951, -4.32), Vector3.new(8.796, 14.225, -2.551), Vector3.new(8.995, 14.5, -0.686)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.7000, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(4.7000, function() local x = find(h, "Twist3"); local P = {Vector3.new(1.881, 0.5, -6.168), Vector3.new(2.951, 0.775, -5.722), Vector3.new(3.916, 1.049, -5.055), Vector3.new(4.73, 1.324, -4.191), Vector3.new(5.354, 1.598, -3.163), Vector3.new(5.754, 1.873, -2.015), Vector3.new(5.908, 2.147, -0.794), Vector3.new(5.803, 2.422, 0.447), Vector3.new(5.437, 2.696, 1.652), Vector3.new(4.821, 2.971, 2.766), Vector3.new(3.976, 3.245, 3.739), Vector3.new(2.936, 3.52, 4.523), Vector3.new(1.743, 3.794, 5.079), Vector3.new(0.446, 4.069, 5.377), Vector3.new(-0.899, 4.343, 5.398), Vector3.new(-2.233, 4.618, 5.136), Vector3.new(-3.496, 4.892, 4.595), Vector3.new(-4.631, 5.167, 3.796), Vector3.new(-5.584, 5.441, 2.766), Vector3.new(-6.308, 5.716, 1.549), Vector3.new(-6.768, 5.99, 0.193), Vector3.new(-6.937, 6.265, -1.242), Vector3.new(-6.802, 6.539, -2.696), Vector3.new(-6.362, 6.814, -4.103), Vector3.new(-5.632, 7.088, -5.4), Vector3.new(-4.638, 7.363, -6.528), Vector3.new(-3.42, 7.637, -7.432), Vector3.new(-2.027, 7.912, -8.068), Vector3.new(-0.518, 8.186, -8.403), Vector3.new(1.042, 8.461, -8.417), Vector3.new(2.585, 8.735, -8.103), Vector3.new(4.042, 9.01, -7.468), Vector3.new(5.346, 9.284, -6.536), Vector3.new(6.437, 9.559, -5.342), Vector3.new(7.263, 9.833, -3.934), Vector3.new(7.782, 10.108, -2.372), Vector3.new(7.966, 10.382, -0.722), Vector3.new(7.8, 10.657, 0.945), Vector3.new(7.287, 10.931, 2.554), Vector3.new(6.443, 11.206, 4.034), Vector3.new(5.3, 11.48, 5.316), Vector3.new(3.903, 11.755, 6.341), Vector3.new(2.31, 12.029, 7.058), Vector3.new(0.59, 12.304, 7.43), Vector3.new(-1.186, 12.578, 7.437), Vector3.new(-2.937, 12.853, 7.07), Vector3.new(-4.587, 13.127, 6.341), Vector3.new(-6.061, 13.402, 5.277), Vector3.new(-7.291, 13.676, 3.918), Vector3.new(-8.217, 13.951, 2.32), Vector3.new(-8.796, 14.225, 0.551), Vector3.new(-8.995, 14.5, -1.314)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.7000, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(4.7500, function() local x = find(h, "Sign1"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(4.7500, function() local x = find(h, "Sign1"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(20.4, 0.05, 20.4)}):Play() end)
  task.delay(4.8000, function() local x = find(h, "Boom2.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.8000, function() local x = find(h, "Boom2.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.8000, function() local x = find(h, "Boom2.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.8000, function() local x = find(h, "Boom2.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.8000, function() local x = find(h, "Boom2.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.8000, function() local x = find(h, "Boom2Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.8000, function() local x = find(h, "Sign2"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(4.8000, function() local x = find(h, "Sign2"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(40.8, 0.05, 40.8)}):Play() end)
  task.delay(4.8000, function() local x = find(h, "Fog.Fog"); if not x then return end; x.Rate = 18 end)
  task.delay(4.8000, function() local x = find(h, "Fog.Fog"); if not x then return end; x.Enabled = true task.delay(2.3, function() local x = find(h, "Fog.Fog"); if not x then return end; x.Enabled = false end) end)
  task.delay(4.8200, function() local x = find(h, "Wave3.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.8200, function() local x = find(h, "Wave3.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(28) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.8300, function() local x = find(h, "Boom2Sky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.8400, function() local x = find(h, "Wave3Snow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.8500, function() local x = find(h, "Boom2.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.9000, function() local x = find(h, "Heel0L"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9000, function() local x = find(h, "Heel0R"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9000, function() local x = find(h, "Heel1L"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9000, function() local x = find(h, "Heel1R"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9000, function() local x = find(h, "Heel2L"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9000, function() local x = find(h, "Heel2R"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9000, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Rate = 60 end)
  task.delay(4.9000, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = true task.delay(2.5, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(4.9000, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Rate = 15 end)
  task.delay(4.9000, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = true task.delay(2.5, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = false end) end)
  task.delay(4.9200, function() local x = find(h, "Wave3.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.9500, function() local x = find(h, "Crest0"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.9500, function() local x = find(h, "Crest0"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-7.7798, 1.9971, 2.0613, 0.6764, -0.5592, 0.4793, 0.4563, 0.829, 0.3233, -0.5781, 0, 0.8159) or CFrame.new(-7.7798, 1.9971, 2.0613, 0.6764, -0.5592, 0.4793, 0.4563, 0.829, 0.3233, -0.5781, 0, 0.8159)}):Play() end)
  task.delay(4.9500, function() local x = find(h, "Crest0Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(4.9500, function() local x = find(h, "Crest0Glow"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-7.7798, 1.9971, 2.0613, 0.6764, -0.5592, 0.4793, 0.4563, 0.829, 0.3233, -0.5781, 0, 0.8159) or CFrame.new(-7.7798, 1.9971, 2.0613, 0.6764, -0.5592, 0.4793, 0.4563, 0.829, 0.3233, -0.5781, 0, 0.8159)}):Play() end)
  task.delay(4.9500, function() local x = find(h, "Crest1"); if not x then return end; x.Transparency = 0 end)
  task.delay(4.9500, function() local x = find(h, "Crest1"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(7.9147, 1.9042, 1.896, -0.4696, 0.5592, -0.6832, 0.3168, 0.829, 0.4608, 0.8241, 0, -0.5665) or CFrame.new(7.9147, 1.9042, 1.896, -0.4696, 0.5592, -0.6832, 0.3168, 0.829, 0.4608, 0.8241, 0, -0.5665)}):Play() end)
  task.delay(4.9500, function() local x = find(h, "Crest1Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(4.9500, function() local x = find(h, "Crest1Glow"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(7.9147, 1.9042, 1.896, -0.4696, 0.5592, -0.6832, 0.3168, 0.829, 0.4608, 0.8241, 0, -0.5665) or CFrame.new(7.9147, 1.9042, 1.896, -0.4696, 0.5592, -0.6832, 0.3168, 0.829, 0.4608, 0.8241, 0, -0.5665)}):Play() end)
  task.delay(5.0000, function() local x = find(h, "Rise0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.0000, function() local x = find(h, "Rise0.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.0000, function() if h.screen == false then return end; camfx("shake", {amp = 0.2, freq = 28, time = 0.18}) end)
  task.delay(5.0200, function() local x = find(h, "Rise0Snow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.0800, function() local x = find(h, "Crest2"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.0800, function() local x = find(h, "Crest2"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-5.8942, 3.1716, 2.3432, -0.8956, -0.4067, 0.1802, -0.3987, 0.9135, 0.0802, -0.1973, 0, -0.9804) or CFrame.new(-5.8942, 3.1716, 2.3432, -0.8956, -0.4067, 0.1802, -0.3987, 0.9135, 0.0802, -0.1973, 0, -0.9804)}):Play() end)
  task.delay(5.0800, function() local x = find(h, "Crest2Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(5.0800, function() local x = find(h, "Crest2Glow"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-5.8942, 3.1716, 2.3432, -0.8956, -0.4067, 0.1802, -0.3987, 0.9135, 0.0802, -0.1973, 0, -0.9804) or CFrame.new(-5.8942, 3.1716, 2.3432, -0.8956, -0.4067, 0.1802, -0.3987, 0.9135, 0.0802, -0.1973, 0, -0.9804)}):Play() end)
  task.delay(5.0800, function() local x = find(h, "Crest3"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.0800, function() local x = find(h, "Crest3"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.9225, 3.1507, 2.3132, 0.1765, 0.4067, -0.8963, -0.0786, 0.9135, 0.3991, 0.9812, 0, 0.1932) or CFrame.new(5.9225, 3.1507, 2.3132, 0.1765, 0.4067, -0.8963, -0.0786, 0.9135, 0.3991, 0.9812, 0, 0.1932)}):Play() end)
  task.delay(5.0800, function() local x = find(h, "Crest3Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(5.0800, function() local x = find(h, "Crest3Glow"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.9225, 3.1507, 2.3132, 0.1765, 0.4067, -0.8963, -0.0786, 0.9135, 0.3991, 0.9812, 0, 0.1932) or CFrame.new(5.9225, 3.1507, 2.3132, 0.1765, 0.4067, -0.8963, -0.0786, 0.9135, 0.3991, 0.9812, 0, 0.1932)}):Play() end)
  task.delay(5.1000, function() local x = find(h, "Glacier0"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.1000, function() local x = find(h, "Glacier0"); TweenService:Create(x, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.194, 1.728, -12.289, 0.9816, -0.059, 0.1815, 0, 0.9511, 0.309, -0.1908, -0.3033, 0.9336) or CFrame.new(-2.194, 1.728, -12.289, 0.9816, -0.059, 0.1815, 0, 0.9511, 0.309, -0.1908, -0.3033, 0.9336)}):Play() end)
  task.delay(5.1000, function() local x = find(h, "Glacier8"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.1000, function() local x = find(h, "Glacier8"); TweenService:Create(x, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(5.575, 1.917, -11.058, 0.8746, 0.1498, -0.4611, 0, 0.9511, 0.309, 0.4848, -0.2703, 0.8318) or CFrame.new(5.575, 1.917, -11.058, 0.8746, 0.1498, -0.4611, 0, 0.9511, 0.309, 0.4848, -0.2703, 0.8318)}):Play() end)
  task.delay(5.1200, function() local x = find(h, "Glacier1"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.1200, function() local x = find(h, "Glacier1"); TweenService:Create(x, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-8.937, 2.106, -8.237, 0.6293, -0.2401, 0.7391, 0, 0.9511, 0.309, -0.7771, -0.1945, 0.5985) or CFrame.new(-8.937, 2.106, -8.237, 0.6293, -0.2401, 0.7391, 0, 0.9511, 0.309, -0.7771, -0.1945, 0.5985)}):Play() end)
  task.delay(5.1300, function() local x = find(h, "Rise2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.1300, function() local x = find(h, "Rise2.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.1300, function() if h.screen == false then return end; camfx("shake", {amp = 0.2, freq = 28, time = 0.18}) end)
  task.delay(5.1400, function() local x = find(h, "Glacier2"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.1400, function() local x = find(h, "Glacier2"); TweenService:Create(x, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-11.498, 2.484, -0.799, -0.0175, -0.309, 0.9509, 0, 0.9511, 0.309, -0.9998, 0.0054, -0.0166) or CFrame.new(-11.498, 2.484, -0.799, -0.0175, -0.309, 0.9509, 0, 0.9511, 0.309, -0.9998, 0.0054, -0.0166)}):Play() end)
  task.delay(5.1400, function() local x = find(h, "Glacier6"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.1400, function() local x = find(h, "Glacier6"); TweenService:Create(x, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(10.873, 2.106, 2.744, -0.3256, 0.2922, -0.8992, 0, 0.9511, 0.309, 0.9455, 0.1006, -0.3096) or CFrame.new(10.873, 2.106, 2.744, -0.3256, 0.2922, -0.8992, 0, 0.9511, 0.309, 0.9455, 0.1006, -0.3096)}):Play() end)
  task.delay(5.1500, function() local x = find(h, "Rise2Snow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.1600, function() local x = find(h, "Glacier7"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.1600, function() local x = find(h, "Glacier7"); TweenService:Create(x, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(10.736, 2.484, -5.121, 0.3584, 0.2885, -0.8879, 0, 0.9511, 0.309, 0.9336, -0.1107, 0.3408) or CFrame.new(10.736, 2.484, -5.121, 0.3584, 0.2885, -0.8879, 0, 0.9511, 0.309, 0.9336, -0.1107, 0.3408)}):Play() end)
  task.delay(5.2000, function() local x = find(h, "Shine.Star"); if not x then return end; x.Rate = 18 end)
  task.delay(5.2000, function() local x = find(h, "Shine.Star"); if not x then return end; x.Enabled = true task.delay(1.7, function() local x = find(h, "Shine.Star"); if not x then return end; x.Enabled = false end) end)
  task.delay(5.2100, function() local x = find(h, "Crest4"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.2100, function() local x = find(h, "Crest4"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.8675, 4.2022, 2.8748, 0.8219, -0.225, 0.5233, 0.1898, 0.9744, 0.1208, -0.5371, 0, 0.8435) or CFrame.new(-3.8675, 4.2022, 2.8748, 0.8219, -0.225, 0.5233, 0.1898, 0.9744, 0.1208, -0.5371, 0, 0.8435)}):Play() end)
  task.delay(5.2100, function() local x = find(h, "Crest4Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(5.2100, function() local x = find(h, "Crest4Glow"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.8675, 4.2022, 2.8748, 0.8219, -0.225, 0.5233, 0.1898, 0.9744, 0.1208, -0.5371, 0, 0.8435) or CFrame.new(-3.8675, 4.2022, 2.8748, 0.8219, -0.225, 0.5233, 0.1898, 0.9744, 0.1208, -0.5371, 0, 0.8435)}):Play() end)
  task.delay(5.2100, function() local x = find(h, "Crest5"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.2100, function() local x = find(h, "Crest5"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.5918, 4.279, 2.7388, -0.9467, 0.225, -0.2306, 0.2186, 0.9744, 0.0532, 0.2367, 0, -0.9716) or CFrame.new(3.5918, 4.279, 2.7388, -0.9467, 0.225, -0.2306, 0.2186, 0.9744, 0.0532, 0.2367, 0, -0.9716)}):Play() end)
  task.delay(5.2100, function() local x = find(h, "Crest5Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(5.2100, function() local x = find(h, "Crest5Glow"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.5918, 4.279, 2.7388, -0.9467, 0.225, -0.2306, 0.2186, 0.9744, 0.0532, 0.2367, 0, -0.9716) or CFrame.new(3.5918, 4.279, 2.7388, -0.9467, 0.225, -0.2306, 0.2186, 0.9744, 0.0532, 0.2367, 0, -0.9716)}):Play() end)
  task.delay(5.2600, function() local x = find(h, "Rise4.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.2600, function() local x = find(h, "Rise4.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.2600, function() if h.screen == false then return end; camfx("shake", {amp = 0.2, freq = 28, time = 0.18}) end)
  task.delay(5.2800, function() local x = find(h, "Rise4Snow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.4400, function() local x = find(h, "Crest6"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.4400, function() local x = find(h, "Crest6"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0075, 5.5377, 4.0558, 0.5114, 0, 0.8594, 0.0749, 0.9962, -0.0446, -0.8561, 0.0872, 0.5094) or CFrame.new(0.0075, 5.5377, 4.0558, 0.5114, 0, 0.8594, 0.0749, 0.9962, -0.0446, -0.8561, 0.0872, 0.5094)}):Play() end)
  task.delay(5.4400, function() local x = find(h, "Crest6Glow"); if not x then return end; x.Transparency = 0.82 end)
  task.delay(5.4400, function() local x = find(h, "Crest6Glow"); TweenService:Create(x, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0075, 5.5377, 4.0558, 0.5114, 0, 0.8594, 0.0749, 0.9962, -0.0446, -0.8561, 0.0872, 0.5094) or CFrame.new(0.0075, 5.5377, 4.0558, 0.5114, 0, 0.8594, 0.0749, 0.9962, -0.0446, -0.8561, 0.0872, 0.5094)}):Play() end)
  task.delay(5.4900, function() local x = find(h, "Rise6.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.4900, function() local x = find(h, "Rise6.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.4900, function() if h.screen == false then return end; camfx("shake", {amp = 0.2, freq = 28, time = 0.18}) end)
  task.delay(5.5100, function() local x = find(h, "Rise6Snow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(6.0500, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(6.0500, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(6.1000, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(6.1000, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(6.5202, function() local x = find(h, "Bit6"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0503, 0.081, 0.0456)}):Play() end)
  task.delay(6.5334, function() local x = find(h, "Bit2"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0375, 0.0505, 0.0347)}):Play() end)
  task.delay(6.5597, function() local x = find(h, "Bit3"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.042, 0.0675, 0.038)}):Play() end)
  task.delay(6.5952, function() local x = find(h, "Bit0"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0396, 0.0636, 0.0359)}):Play() end)
  task.delay(6.6419, function() local x = find(h, "Bit11"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.063, 0.0849, 0.0582)}):Play() end)
  task.delay(6.6493, function() local x = find(h, "Bit10"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.043, 0.0668, 0.0331)}):Play() end)
  task.delay(6.7177, function() local x = find(h, "Bit9"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0277, 0.0446, 0.0251)}):Play() end)
  task.delay(6.7224, function() local x = find(h, "Bit7"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0577, 0.0897, 0.0444)}):Play() end)
  task.delay(6.7337, function() local x = find(h, "Bit4"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0347, 0.054, 0.0267)}):Play() end)
  task.delay(6.7519, function() local x = find(h, "Bit8"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0561, 0.0756, 0.0519)}):Play() end)
  task.delay(6.8123, function() local x = find(h, "Bit5"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.047, 0.0633, 0.0434)}):Play() end)
  task.delay(6.8238, function() local x = find(h, "Bit1"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0296, 0.046, 0.0228)}):Play() end)
  task.delay(6.9600, function() local x = find(h, "Break.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(7.1000, function() local x = find(h, "Crater"); TweenService:Create(x, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0483, -2.4154, -0.9691, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387) or CFrame.new(0.0483, -2.4154, -0.9691, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387)}):Play() end)
  task.delay(7.1000, function() local x = find(h, "Crest0"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1000, function() local x = find(h, "Crest0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1000, function() local x = find(h, "Glacier0"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1000, function() local x = find(h, "Glacier6"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1000, function() local x = find(h, "Break.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(70) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(7.1000, function() local x = find(h, "Break.Powder"); if x then if x:IsA("ParticleEmitter") then x:Emit(23) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(7.1000, function() local x = find(h, "Last.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(7.1000, function() local x = find(h, "Last.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(7.1200, function() local x = find(h, "LastSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(7.1300, function() local x = find(h, "Crest1"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1300, function() local x = find(h, "Crest1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1300, function() local x = find(h, "Glacier1"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1300, function() local x = find(h, "Glacier7"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1600, function() local x = find(h, "Crest2"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1600, function() local x = find(h, "Crest2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1600, function() local x = find(h, "Glacier2"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1600, function() local x = find(h, "Glacier8"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1900, function() local x = find(h, "Crest3"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1900, function() local x = find(h, "Crest3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.2000, function() local x = find(h, "Frost0"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(7.2000, function() local x = find(h, "Frost1"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(7.2000, function() local x = find(h, "Frost2"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(7.2000, function() local x = find(h, "Frost3"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(7.2200, function() local x = find(h, "Crest4"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.2200, function() local x = find(h, "Crest4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.2500, function() local x = find(h, "Crest5"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.2500, function() local x = find(h, "Crest5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.2800, function() local x = find(h, "Crest6"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.2800, function() local x = find(h, "Crest6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.3000, function() local x = find(h, "Sign0"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(7.3000, function() local x = find(h, "Sign1"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(7.3000, function() local x = find(h, "Sign2"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(7.5356, function() local x = find(h, "BreakBit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(7.5356, function() local x = find(h, "BreakBit0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(7.97, 16.89, -10.03); x.AssemblyAngularVelocity = Vector3.new(-1.487, 3.114, 6.909) end)
  task.delay(7.5433, function() local x = find(h, "BreakBit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(7.5433, function() local x = find(h, "BreakBit2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(1.98, 22.06, 16.5); x.AssemblyAngularVelocity = Vector3.new(3.004, -0.539, 0.424) end)
  task.delay(7.6000, function() local x = find(h, "Bit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.6000, function() local x = find(h, "Bit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.6000, function() local x = find(h, "Bit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.6000, function() local x = find(h, "Bit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.6000, function() local x = find(h, "Bit4"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.6000, function() local x = find(h, "Bit5"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.6000, function() local x = find(h, "Bit6"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.6000, function() local x = find(h, "Bit7"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.6000, function() local x = find(h, "Bit8"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.6000, function() local x = find(h, "Bit9"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.6000, function() local x = find(h, "Bit10"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.6000, function() local x = find(h, "Bit11"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.6788, function() local x = find(h, "BreakBit5"); if not x then return end; x.Transparency = 0 end)
  task.delay(7.6788, function() local x = find(h, "BreakBit5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(7.5, 24.09, 5.74); x.AssemblyAngularVelocity = Vector3.new(-1.076, 3.029, -6.536) end)
  task.delay(7.7100, function() local x = find(h, "BreakBit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(7.7100, function() local x = find(h, "BreakBit3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.71, 15.19, -1.95); x.AssemblyAngularVelocity = Vector3.new(2.787, -4.663, 5.696) end)
  task.delay(7.7134, function() local x = find(h, "BreakBit8"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0308, 0.0479, 0.0237)}):Play() end)
  task.delay(7.7145, function() local x = find(h, "BreakBit6"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0387, 0.0521, 0.0358)}):Play() end)
  task.delay(7.7306, function() local x = find(h, "BreakBit12"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0318, 0.0429, 0.0294)}):Play() end)
  task.delay(7.7493, function() local x = find(h, "BreakBit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(7.7493, function() local x = find(h, "BreakBit1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(2.03, 10.38, -12.44); x.AssemblyAngularVelocity = Vector3.new(-2.441, -5.073, 0.143) end)
  task.delay(7.7927, function() local x = find(h, "BreakBit15"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0615, 0.0829, 0.0569)}):Play() end)
  task.delay(7.8073, function() local x = find(h, "BreakBit3"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0726, 0.0978, 0.0671)}):Play() end)
  task.delay(7.8265, function() local x = find(h, "BreakBit7"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0388, 0.0624, 0.0351)}):Play() end)
  task.delay(7.8449, function() local x = find(h, "BreakBit5"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0343, 0.0533, 0.0264)}):Play() end)
  task.delay(7.8489, function() local x = find(h, "BreakBit11"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0552, 0.0858, 0.0425)}):Play() end)
  task.delay(7.8711, function() local x = find(h, "BreakBit14"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.055, 0.0855, 0.0423)}):Play() end)
  task.delay(7.8960, function() local x = find(h, "BreakBit2"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0531, 0.0825, 0.0409)}):Play() end)
  task.delay(7.9105, function() local x = find(h, "BreakBit9"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0382, 0.0515, 0.0353)}):Play() end)
  task.delay(8.0109, function() local x = find(h, "BreakBit13"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0542, 0.0872, 0.0491)}):Play() end)
  task.delay(8.0631, function() local x = find(h, "BreakBit4"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0601, 0.0967, 0.0545)}):Play() end)
  task.delay(8.0798, function() local x = find(h, "BreakBit0"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.074, 0.0997, 0.0684)}):Play() end)
  task.delay(8.0852, function() local x = find(h, "BreakBit10"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.026, 0.0419, 0.0236)}):Play() end)
  task.delay(8.0995, function() local x = find(h, "BreakBit1"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0463, 0.0745, 0.042)}):Play() end)
  task.delay(8.2543, function() local x = find(h, "BreakBit8"); if not x then return end; x.Transparency = 0 end)
  task.delay(8.2543, function() local x = find(h, "BreakBit8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-13.04, 10.29, -0.75); x.AssemblyAngularVelocity = Vector3.new(0.809, -5.019, -6.189) end)
  task.delay(8.3000, function() local x = find(h, "Crater"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.3771, function() local x = find(h, "BreakBit10"); if not x then return end; x.Transparency = 0 end)
  task.delay(8.3771, function() local x = find(h, "BreakBit10"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-11.95, 14.96, 2.49); x.AssemblyAngularVelocity = Vector3.new(1.979, -4.015, 5.677) end)
  task.delay(8.5278, function() local x = find(h, "BreakBit11"); if not x then return end; x.Transparency = 0 end)
  task.delay(8.5278, function() local x = find(h, "BreakBit11"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(10.08, 24.74, 3.46); x.AssemblyAngularVelocity = Vector3.new(1.543, -2.938, 6.751) end)
  task.delay(8.7190, function() local x = find(h, "BreakBit12"); if not x then return end; x.Transparency = 0 end)
  task.delay(8.7190, function() local x = find(h, "BreakBit12"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-0.81, 11.18, -9.05); x.AssemblyAngularVelocity = Vector3.new(-3.011, -1.775, 6.078) end)
  task.delay(8.8000, function() local x = find(h, "BreakBit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8000, function() local x = find(h, "BreakBit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8000, function() local x = find(h, "BreakBit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8000, function() local x = find(h, "BreakBit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8000, function() local x = find(h, "BreakBit4"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8000, function() local x = find(h, "BreakBit5"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8000, function() local x = find(h, "BreakBit6"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8000, function() local x = find(h, "BreakBit7"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8000, function() local x = find(h, "BreakBit8"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8000, function() local x = find(h, "BreakBit9"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8000, function() local x = find(h, "BreakBit10"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8000, function() local x = find(h, "BreakBit11"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8000, function() local x = find(h, "BreakBit12"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8000, function() local x = find(h, "BreakBit13"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8000, function() local x = find(h, "BreakBit14"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8000, function() local x = find(h, "BreakBit15"); if not x then return end; x.Transparency = 1 end)
  task.delay(8.8165, function() local x = find(h, "BreakBit9"); if not x then return end; x.Transparency = 0 end)
  task.delay(8.8165, function() local x = find(h, "BreakBit9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-12.91, 22.8, -0.06); x.AssemblyAngularVelocity = Vector3.new(2.925, -3.398, -1.075) end)
  task.delay(8.8627, function() local x = find(h, "BreakBit13"); if not x then return end; x.Transparency = 0 end)
  task.delay(8.8627, function() local x = find(h, "BreakBit13"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-7.51, 25.35, 13.56); x.AssemblyAngularVelocity = Vector3.new(2.690, -6.637, 2.222) end)
  task.delay(9.0016, function() local x = find(h, "BreakBit6"); if not x then return end; x.Transparency = 0 end)
  task.delay(9.0016, function() local x = find(h, "BreakBit6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-7.37, 16.17, 4.87); x.AssemblyAngularVelocity = Vector3.new(-6.379, 6.842, -4.867) end)
  task.delay(9.3990, function() local x = find(h, "BreakBit14"); if not x then return end; x.Transparency = 0 end)
  task.delay(9.3990, function() local x = find(h, "BreakBit14"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(15.38, 14.75, 5.47); x.AssemblyAngularVelocity = Vector3.new(-3.747, -0.157, -3.359) end)
  task.delay(9.4717, function() local x = find(h, "BreakBit7"); if not x then return end; x.Transparency = 0 end)
  task.delay(9.4717, function() local x = find(h, "BreakBit7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(8.41, 21.29, 11.88); x.AssemblyAngularVelocity = Vector3.new(-0.380, -3.832, 2.246) end)
  task.delay(9.5626, function() local x = find(h, "BreakBit15"); if not x then return end; x.Transparency = 0 end)
  task.delay(9.5626, function() local x = find(h, "BreakBit15"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-3.21, 25.82, 7.18); x.AssemblyAngularVelocity = Vector3.new(2.068, -5.187, -2.843) end)
  task.delay(9.6689, function() local x = find(h, "BreakBit4"); if not x then return end; x.Transparency = 0 end)
  task.delay(9.6689, function() local x = find(h, "BreakBit4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-11.7, 19.97, 3.17); x.AssemblyAngularVelocity = Vector3.new(-5.929, 4.474, 3.155) end)
  task.delay(8.60 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M