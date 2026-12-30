-- ApexAura: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "ApexAura", DURATION = 7.2}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:cc_flake", "sim:cc_ice", "sim:cc_ice__em", "sim:cc_sign", "sim:cc_sign__em", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_star4_2x2", "sim:smoke_wisp_4x4"}, meshes = {"sim:cc_chunk_0", "sim:cc_chunk_1", "sim:cc_chunk_2", "sim:plane"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[ApexAura] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[ApexAura] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[ApexAura] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[ApexAura] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[ApexAura] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = Instance.new("Part"); I[1].Name = "Fog"
  I[1]:SetAttribute("SimPath", "Fog")
  soft(I[1], "CFrame", CFrame.new(0, 1.9, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(9, 0.4, 9))
  soft(I[1], "Transparency", 1)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("ParticleEmitter"); I[2].Name = "Fog"
  I[2]:SetAttribute("SimPath", "Fog.Fog")
  soft(I[2], "Brightness", 4)
  soft(I[2], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[2], "Enabled", true)
  soft(I[2], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[2], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[2], "FlipbookBlendFrames", false)
  soft(I[2], "Lifetime", NumberRange.new(1, 1.7))
  soft(I[2], "LightInfluence", 0)
  soft(I[2], "Rate", 9)
  soft(I[2], "RotSpeed", NumberRange.new(-20, 20))
  soft(I[2], "Rotation", NumberRange.new(0, 360))
  soft(I[2], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[2], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0), NumberSequenceKeypoint.new(1, 1.9, 0.4)}))
  soft(I[2], "Speed", NumberRange.new(0.4, 1.6))
  I[2].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[2], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.25, 0.7, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[2].Rate = 9
  I[2].Parent = I[1]
  I[3] = Instance.new("Part"); I[3].Name = "Breath"
  I[3]:SetAttribute("SimPath", "Breath")
  soft(I[3], "CFrame", CFrame.new(0, 4.6, 0.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[3], "Size", Vector3.new(4, 1.5, 3))
  soft(I[3], "Transparency", 1)
  soft(I[3], "Shape", Enum.PartType.Ball)
  I[3].Anchored = true; I[3].CanCollide = false; I[3].CanQuery = false; I[3].CanTouch = false; I[3].CastShadow = false
  I[3].Parent = folder
  I[4] = Instance.new("ParticleEmitter"); I[4].Name = "Cold"
  I[4]:SetAttribute("SimPath", "Breath.Cold")
  soft(I[4], "Acceleration", Vector3.new(0, -1.6, 0))
  soft(I[4], "Brightness", 4)
  soft(I[4], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[4], "Enabled", true)
  soft(I[4], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[4], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[4], "FlipbookBlendFrames", false)
  soft(I[4], "Lifetime", NumberRange.new(1.2, 2))
  soft(I[4], "LightInfluence", 0)
  soft(I[4], "Rate", 7)
  soft(I[4], "RotSpeed", NumberRange.new(-20, 20))
  soft(I[4], "Rotation", NumberRange.new(0, 360))
  soft(I[4], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[4], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(1, 1.6, 0.4)}))
  soft(I[4], "Speed", NumberRange.new(0.4, 1.2))
  I[4].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[4], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.2, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[4].Rate = 7
  I[4].Parent = I[3]
  I[5] = Instance.new("Part"); I[5].Name = "Snow"
  I[5]:SetAttribute("SimPath", "Snow")
  soft(I[5], "CFrame", CFrame.new(0, 7.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[5], "Size", Vector3.new(9, 0.4, 9))
  soft(I[5], "Transparency", 1)
  I[5].Anchored = true; I[5].CanCollide = false; I[5].CanQuery = false; I[5].CanTouch = false; I[5].CastShadow = false
  I[5].Parent = folder
  I[6] = Instance.new("ParticleEmitter"); I[6].Name = "Snow"
  I[6]:SetAttribute("SimPath", "Snow.Snow")
  soft(I[6], "Acceleration", Vector3.new(1.5, -1, 0))
  soft(I[6], "Brightness", 6)
  soft(I[6], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[6], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[6], "Enabled", true)
  soft(I[6], "Lifetime", NumberRange.new(1, 1.7))
  soft(I[6], "LightEmission", 0.6)
  soft(I[6], "LightInfluence", 0)
  soft(I[6], "Rate", 16)
  soft(I[6], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.15, 0.18, 0.07), NumberSequenceKeypoint.new(0.8, 0.14, 0.05), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[6], "Speed", NumberRange.new(3, 7))
  soft(I[6], "SpreadAngle", Vector2.new(25, 25))
  I[6].Texture = tex(assets, "sim:glow_soft")
  I[6].Rate = 16
  I[6].Parent = I[5]
  I[7] = Instance.new("ParticleEmitter"); I[7].Name = "Flakes"
  I[7]:SetAttribute("SimPath", "Snow.Flakes")
  soft(I[7], "Brightness", 6)
  soft(I[7], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[7], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[7], "Enabled", true)
  soft(I[7], "Lifetime", NumberRange.new(1, 1.6))
  soft(I[7], "LightEmission", 0.6)
  soft(I[7], "LightInfluence", 0)
  soft(I[7], "Rate", 4)
  soft(I[7], "RotSpeed", NumberRange.new(-90, 90))
  soft(I[7], "Rotation", NumberRange.new(0, 360))
  soft(I[7], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.375, 0.15), NumberSequenceKeypoint.new(0.8, 0.3, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[7], "Speed", NumberRange.new(3, 6))
  soft(I[7], "SpreadAngle", Vector2.new(30, 30))
  I[7].Texture = tex(assets, "sim:cc_flake")
  I[7].Rate = 4
  I[7].Parent = I[5]
  I[8] = Instance.new("Part"); I[8].Name = "Shine"
  I[8]:SetAttribute("SimPath", "Shine")
  soft(I[8], "CFrame", CFrame.new(0, 3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[8], "Size", Vector3.new(6.4, 5.6, 6))
  soft(I[8], "Transparency", 1)
  soft(I[8], "Shape", Enum.PartType.Ball)
  I[8].Anchored = true; I[8].CanCollide = false; I[8].CanQuery = false; I[8].CanTouch = false; I[8].CastShadow = false
  I[8].Parent = folder
  I[9] = Instance.new("ParticleEmitter"); I[9].Name = "Star"
  I[9]:SetAttribute("SimPath", "Shine.Star")
  soft(I[9], "Brightness", 4)
  soft(I[9], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[9], "Enabled", true)
  soft(I[9], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[9], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[9], "FlipbookStartRandom", true)
  soft(I[9], "Lifetime", NumberRange.new(0.3, 0.5))
  soft(I[9], "LightEmission", 0.9)
  soft(I[9], "LightInfluence", 0)
  soft(I[9], "Rate", 4)
  soft(I[9], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[9], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[9], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 0.68, 0.24), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[9], "Speed", NumberRange.new(0.1, 0.1))
  I[9].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[9], "ZOffset", 3)
  I[9].Rate = 4
  I[9].Parent = I[8]
  I[10] = meshPart(assets, "sim:plane"); I[10].Name = "Sign0"
  I[10]:SetAttribute("SimPath", "Sign0")
  soft(I[10], "CFrame", CFrame.new(0, 0.28, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[10], "Size", Vector3.new(11.5, 0.05, 11.5))
  soft(I[10], "Color", Color3.new(1, 1, 1))
  soft(I[10], "Material", Enum.Material.SmoothPlastic)
  soft(I[10], "Transparency", 0.25)
  pcall(function() I[10].DoubleSided = true end)
  I[10].Anchored = true; I[10].CanCollide = false; I[10].CanQuery = false; I[10].CanTouch = false; I[10].CastShadow = false
  I[10].Parent = folder
  I[11] = Instance.new("SurfaceAppearance"); I[11].Name = "Look"
  I[11]:SetAttribute("SimPath", "Sign0.Look")
  soft(I[11], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[11], "Color", Color3.new(0.16, 0.68, 1))
  I[11].ColorMap = tex(assets, "sim:cc_sign")
  emissiveMask(I[11], tex(assets, "sim:cc_sign__em"))
  soft(I[11], "EmissiveStrength", 1.5)
  soft(I[11], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[11].Parent = I[10]
  I[12] = meshPart(assets, "sim:plane"); I[12].Name = "Sign1"
  I[12]:SetAttribute("SimPath", "Sign1")
  soft(I[12], "CFrame", CFrame.new(0, 0.31, 0, 0.866, 0, 0.5, 0, 1, 0, -0.5, 0, 0.866))
  soft(I[12], "Size", Vector3.new(6.6, 0.05, 6.6))
  soft(I[12], "Color", Color3.new(1, 1, 1))
  soft(I[12], "Material", Enum.Material.SmoothPlastic)
  soft(I[12], "Transparency", 0.25)
  pcall(function() I[12].DoubleSided = true end)
  I[12].Anchored = true; I[12].CanCollide = false; I[12].CanQuery = false; I[12].CanTouch = false; I[12].CastShadow = false
  I[12].Parent = folder
  I[13] = Instance.new("SurfaceAppearance"); I[13].Name = "Look"
  I[13]:SetAttribute("SimPath", "Sign1.Look")
  soft(I[13], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[13], "Color", Color3.new(0.68, 0.93, 1))
  I[13].ColorMap = tex(assets, "sim:cc_sign")
  emissiveMask(I[13], tex(assets, "sim:cc_sign__em"))
  soft(I[13], "EmissiveStrength", 1.7)
  soft(I[13], "EmissiveTint", Color3.new(0.68, 0.93, 1))
  I[13].Parent = I[12]
  I[14] = meshPart(assets, "sim:plane"); I[14].Name = "Pool"
  I[14]:SetAttribute("SimPath", "Pool")
  soft(I[14], "CFrame", CFrame.new(0, 0.22, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[14], "Size", Vector3.new(13, 0.05, 13))
  soft(I[14], "Color", Color3.new(1, 1, 1))
  soft(I[14], "Material", Enum.Material.SmoothPlastic)
  soft(I[14], "Transparency", 0.45)
  pcall(function() I[14].DoubleSided = true end)
  I[14].Anchored = true; I[14].CanCollide = false; I[14].CanQuery = false; I[14].CanTouch = false; I[14].CastShadow = false
  I[14].Parent = folder
  I[15] = Instance.new("SurfaceAppearance"); I[15].Name = "Look"
  I[15]:SetAttribute("SimPath", "Pool.Look")
  soft(I[15], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[15], "Color", Color3.new(0.05, 0.3, 1))
  I[15].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[15], tex(assets, "sim:glow_falloff__em"))
  soft(I[15], "EmissiveStrength", 1.2)
  soft(I[15], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[15].Parent = I[14]
  I[16] = meshPart(assets, "sim:cc_chunk_0"); I[16].Name = "Ice0"
  I[16]:SetAttribute("SimPath", "Ice0")
  soft(I[16], "CFrame", CFrame.new(4.3, 2.9, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[16], "Size", Vector3.new(0.501, 0.8062, 0.4542))
  soft(I[16], "Color", Color3.new(1, 1, 1))
  soft(I[16], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[16].DoubleSided = true end)
  I[16].Anchored = true; I[16].CanCollide = false; I[16].CanQuery = false; I[16].CanTouch = false; I[16].CastShadow = false
  I[16].Parent = folder
  I[17] = Instance.new("SurfaceAppearance"); I[17].Name = "Look"
  I[17]:SetAttribute("SimPath", "Ice0.Look")
  soft(I[17], "Color", Color3.new(0.86, 0.93, 1))
  I[17].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[17], tex(assets, "sim:cc_ice__em"))
  soft(I[17], "EmissiveStrength", 1.1)
  soft(I[17], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[17].Parent = I[16]
  I[18] = Instance.new("Attachment"); I[18].Name = "T0"
  I[18]:SetAttribute("SimPath", "Ice0.T0")
  soft(I[18], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[18].Parent = I[16]
  I[19] = Instance.new("Attachment"); I[19].Name = "T1"
  I[19]:SetAttribute("SimPath", "Ice0.T1")
  soft(I[19], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[19].Parent = I[16]
  I[20] = Instance.new("Trail"); I[20].Name = "Trail"
  I[20]:SetAttribute("SimPath", "Ice0.Trail")
  soft(I[20], "Brightness", 3)
  soft(I[20], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[20], "Enabled", true)
  soft(I[20], "FaceCamera", true)
  soft(I[20], "Lifetime", 0.8)
  soft(I[20], "LightEmission", 0.3)
  soft(I[20], "LightInfluence", 0)
  soft(I[20], "MinLength", 0.05)
  I[20].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[20], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[20], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[20].Parent = I[16]
  I[21] = meshPart(assets, "sim:cc_chunk_1"); I[21].Name = "Ice1"
  I[21]:SetAttribute("SimPath", "Ice1")
  soft(I[21], "CFrame", CFrame.new(2.15, 3.376, 3.724, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[21], "Size", Vector3.new(0.3639, 0.5657, 0.2799))
  soft(I[21], "Color", Color3.new(1, 1, 1))
  soft(I[21], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[21].DoubleSided = true end)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = Instance.new("SurfaceAppearance"); I[22].Name = "Look"
  I[22]:SetAttribute("SimPath", "Ice1.Look")
  soft(I[22], "Color", Color3.new(0.86, 0.93, 1))
  I[22].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[22], tex(assets, "sim:cc_ice__em"))
  soft(I[22], "EmissiveStrength", 1.1)
  soft(I[22], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[22].Parent = I[21]
  I[23] = Instance.new("Attachment"); I[23].Name = "T0"
  I[23]:SetAttribute("SimPath", "Ice1.T0")
  soft(I[23], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[23].Parent = I[21]
  I[24] = Instance.new("Attachment"); I[24].Name = "T1"
  I[24]:SetAttribute("SimPath", "Ice1.T1")
  soft(I[24], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[24].Parent = I[21]
  I[25] = Instance.new("Trail"); I[25].Name = "Trail"
  I[25]:SetAttribute("SimPath", "Ice1.Trail")
  soft(I[25], "Brightness", 3)
  soft(I[25], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[25], "Enabled", true)
  soft(I[25], "FaceCamera", true)
  soft(I[25], "Lifetime", 0.8)
  soft(I[25], "LightEmission", 0.3)
  soft(I[25], "LightInfluence", 0)
  soft(I[25], "MinLength", 0.05)
  I[25].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[25], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[25], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[25].Parent = I[21]
  I[26] = meshPart(assets, "sim:cc_chunk_2"); I[26].Name = "Ice2"
  I[26]:SetAttribute("SimPath", "Ice2")
  soft(I[26], "CFrame", CFrame.new(-2.15, 2.424, 3.724, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[26], "Size", Vector3.new(0.7505, 1.0112, 0.6939))
  soft(I[26], "Color", Color3.new(1, 1, 1))
  soft(I[26], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[26].DoubleSided = true end)
  I[26].Anchored = true; I[26].CanCollide = false; I[26].CanQuery = false; I[26].CanTouch = false; I[26].CastShadow = false
  I[26].Parent = folder
  I[27] = Instance.new("SurfaceAppearance"); I[27].Name = "Look"
  I[27]:SetAttribute("SimPath", "Ice2.Look")
  soft(I[27], "Color", Color3.new(0.86, 0.93, 1))
  I[27].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[27], tex(assets, "sim:cc_ice__em"))
  soft(I[27], "EmissiveStrength", 1.1)
  soft(I[27], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[27].Parent = I[26]
  I[28] = Instance.new("Attachment"); I[28].Name = "T0"
  I[28]:SetAttribute("SimPath", "Ice2.T0")
  soft(I[28], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[28].Parent = I[26]
  I[29] = Instance.new("Attachment"); I[29].Name = "T1"
  I[29]:SetAttribute("SimPath", "Ice2.T1")
  soft(I[29], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[29].Parent = I[26]
  I[30] = Instance.new("Trail"); I[30].Name = "Trail"
  I[30]:SetAttribute("SimPath", "Ice2.Trail")
  soft(I[30], "Brightness", 3)
  soft(I[30], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[30], "Enabled", true)
  soft(I[30], "FaceCamera", true)
  soft(I[30], "Lifetime", 0.8)
  soft(I[30], "LightEmission", 0.3)
  soft(I[30], "LightInfluence", 0)
  soft(I[30], "MinLength", 0.05)
  I[30].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[30], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[30], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[30].Parent = I[26]
  I[31] = meshPart(assets, "sim:cc_chunk_0"); I[31].Name = "Ice3"
  I[31]:SetAttribute("SimPath", "Ice3")
  soft(I[31], "CFrame", CFrame.new(-4.3, 2.9, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[31], "Size", Vector3.new(0.4008, 0.6449, 0.3633))
  soft(I[31], "Color", Color3.new(1, 1, 1))
  soft(I[31], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[31].DoubleSided = true end)
  I[31].Anchored = true; I[31].CanCollide = false; I[31].CanQuery = false; I[31].CanTouch = false; I[31].CastShadow = false
  I[31].Parent = folder
  I[32] = Instance.new("SurfaceAppearance"); I[32].Name = "Look"
  I[32]:SetAttribute("SimPath", "Ice3.Look")
  soft(I[32], "Color", Color3.new(0.86, 0.93, 1))
  I[32].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[32], tex(assets, "sim:cc_ice__em"))
  soft(I[32], "EmissiveStrength", 1.1)
  soft(I[32], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[32].Parent = I[31]
  I[33] = Instance.new("Attachment"); I[33].Name = "T0"
  I[33]:SetAttribute("SimPath", "Ice3.T0")
  soft(I[33], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[33].Parent = I[31]
  I[34] = Instance.new("Attachment"); I[34].Name = "T1"
  I[34]:SetAttribute("SimPath", "Ice3.T1")
  soft(I[34], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[34].Parent = I[31]
  I[35] = Instance.new("Trail"); I[35].Name = "Trail"
  I[35]:SetAttribute("SimPath", "Ice3.Trail")
  soft(I[35], "Brightness", 3)
  soft(I[35], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[35], "Enabled", true)
  soft(I[35], "FaceCamera", true)
  soft(I[35], "Lifetime", 0.8)
  soft(I[35], "LightEmission", 0.3)
  soft(I[35], "LightInfluence", 0)
  soft(I[35], "MinLength", 0.05)
  I[35].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[35], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[35], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[35].Parent = I[31]
  I[36] = meshPart(assets, "sim:cc_chunk_1"); I[36].Name = "Ice4"
  I[36]:SetAttribute("SimPath", "Ice4")
  soft(I[36], "CFrame", CFrame.new(-2.15, 3.376, -3.724, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[36], "Size", Vector3.new(0.5719, 0.8889, 0.4399))
  soft(I[36], "Color", Color3.new(1, 1, 1))
  soft(I[36], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[36].DoubleSided = true end)
  I[36].Anchored = true; I[36].CanCollide = false; I[36].CanQuery = false; I[36].CanTouch = false; I[36].CastShadow = false
  I[36].Parent = folder
  I[37] = Instance.new("SurfaceAppearance"); I[37].Name = "Look"
  I[37]:SetAttribute("SimPath", "Ice4.Look")
  soft(I[37], "Color", Color3.new(0.86, 0.93, 1))
  I[37].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[37], tex(assets, "sim:cc_ice__em"))
  soft(I[37], "EmissiveStrength", 1.1)
  soft(I[37], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[37].Parent = I[36]
  I[38] = Instance.new("Attachment"); I[38].Name = "T0"
  I[38]:SetAttribute("SimPath", "Ice4.T0")
  soft(I[38], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[38].Parent = I[36]
  I[39] = Instance.new("Attachment"); I[39].Name = "T1"
  I[39]:SetAttribute("SimPath", "Ice4.T1")
  soft(I[39], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[39].Parent = I[36]
  I[40] = Instance.new("Trail"); I[40].Name = "Trail"
  I[40]:SetAttribute("SimPath", "Ice4.Trail")
  soft(I[40], "Brightness", 3)
  soft(I[40], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[40], "Enabled", true)
  soft(I[40], "FaceCamera", true)
  soft(I[40], "Lifetime", 0.8)
  soft(I[40], "LightEmission", 0.3)
  soft(I[40], "LightInfluence", 0)
  soft(I[40], "MinLength", 0.05)
  I[40].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[40], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[40], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[40].Parent = I[36]
  I[41] = meshPart(assets, "sim:cc_chunk_2"); I[41].Name = "Ice5"
  I[41]:SetAttribute("SimPath", "Ice5")
  soft(I[41], "CFrame", CFrame.new(2.15, 2.424, -3.724, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[41], "Size", Vector3.new(0.3903, 0.5258, 0.3608))
  soft(I[41], "Color", Color3.new(1, 1, 1))
  soft(I[41], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[41].DoubleSided = true end)
  I[41].Anchored = true; I[41].CanCollide = false; I[41].CanQuery = false; I[41].CanTouch = false; I[41].CastShadow = false
  I[41].Parent = folder
  I[42] = Instance.new("SurfaceAppearance"); I[42].Name = "Look"
  I[42]:SetAttribute("SimPath", "Ice5.Look")
  soft(I[42], "Color", Color3.new(0.86, 0.93, 1))
  I[42].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[42], tex(assets, "sim:cc_ice__em"))
  soft(I[42], "EmissiveStrength", 1.1)
  soft(I[42], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[42].Parent = I[41]
  I[43] = Instance.new("Attachment"); I[43].Name = "T0"
  I[43]:SetAttribute("SimPath", "Ice5.T0")
  soft(I[43], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[43].Parent = I[41]
  I[44] = Instance.new("Attachment"); I[44].Name = "T1"
  I[44]:SetAttribute("SimPath", "Ice5.T1")
  soft(I[44], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[44].Parent = I[41]
  I[45] = Instance.new("Trail"); I[45].Name = "Trail"
  I[45]:SetAttribute("SimPath", "Ice5.Trail")
  soft(I[45], "Brightness", 3)
  soft(I[45], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[45], "Enabled", true)
  soft(I[45], "FaceCamera", true)
  soft(I[45], "Lifetime", 0.8)
  soft(I[45], "LightEmission", 0.3)
  soft(I[45], "LightInfluence", 0)
  soft(I[45], "MinLength", 0.05)
  I[45].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[45], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[45], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[45].Parent = I[41]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ice0.T0" then I[20].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ice0.T1" then I[20].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ice1.T0" then I[25].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ice1.T1" then I[25].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ice2.T0" then I[30].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ice2.T1" then I[30].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ice3.T0" then I[35].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ice3.T1" then I[35].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ice4.T0" then I[40].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ice4.T1" then I[40].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ice5.T0" then I[45].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ice5.T1" then I[45].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(6.8, 5.6, -12.2), Vector3.new(0, 2.7, 0)); cam.FieldOfView = 52 end
  task.delay(0.0000, function() local x = find(h, "Fog.Fog"); if not x then return end; x.Rate = 9 end)
  task.delay(0.0000, function() local x = find(h, "Fog.Fog"); if not x then return end; x.Enabled = true task.delay(7.2, function() local x = find(h, "Fog.Fog"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "Breath.Cold"); if not x then return end; x.Rate = 7 end)
  task.delay(0.0000, function() local x = find(h, "Breath.Cold"); if not x then return end; x.Enabled = true task.delay(7.2, function() local x = find(h, "Breath.Cold"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Rate = 16 end)
  task.delay(0.0000, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = true task.delay(7.2, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Rate = 4 end)
  task.delay(0.0000, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = true task.delay(7.2, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "Shine.Star"); if not x then return end; x.Rate = 4 end)
  task.delay(0.0000, function() local x = find(h, "Shine.Star"); if not x then return end; x.Enabled = true task.delay(7.2, function() local x = find(h, "Shine.Star"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "Sign0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 7.2); local ang = math.rad(8.333333333333334 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 7.2 then c:Disconnect() end end) end)
  task.delay(0.0000, function() local x = find(h, "Sign1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 7.2); local ang = math.rad(-8.333333333333334 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 7.2 then c:Disconnect() end end) end)
  task.delay(0.0000, function() local x = find(h, "Ice0"); local P = {Vector3.new(4.3, 2.9, 0), Vector3.new(4.263, 3.042, 0.561), Vector3.new(4.153, 3.175, 1.113), Vector3.new(3.973, 3.289, 1.646), Vector3.new(3.724, 3.376, 2.15), Vector3.new(3.411, 3.431, 2.618), Vector3.new(3.041, 3.45, 3.041), Vector3.new(2.618, 3.431, 3.411), Vector3.new(2.15, 3.376, 3.724), Vector3.new(1.646, 3.289, 3.973), Vector3.new(1.113, 3.175, 4.153), Vector3.new(0.561, 3.042, 4.263), Vector3.new(0, 2.9, 4.3), Vector3.new(-0.561, 2.758, 4.263), Vector3.new(-1.113, 2.625, 4.153), Vector3.new(-1.646, 2.511, 3.973), Vector3.new(-2.15, 2.424, 3.724), Vector3.new(-2.618, 2.369, 3.411), Vector3.new(-3.041, 2.35, 3.041), Vector3.new(-3.411, 2.369, 2.618), Vector3.new(-3.724, 2.424, 2.15), Vector3.new(-3.973, 2.511, 1.646), Vector3.new(-4.153, 2.625, 1.113), Vector3.new(-4.263, 2.758, 0.561), Vector3.new(-4.3, 2.9, 0), Vector3.new(-4.263, 3.042, -0.561), Vector3.new(-4.153, 3.175, -1.113), Vector3.new(-3.973, 3.289, -1.646), Vector3.new(-3.724, 3.376, -2.15), Vector3.new(-3.411, 3.431, -2.618), Vector3.new(-3.041, 3.45, -3.041), Vector3.new(-2.618, 3.431, -3.411), Vector3.new(-2.15, 3.376, -3.724), Vector3.new(-1.646, 3.289, -3.973), Vector3.new(-1.113, 3.175, -4.153), Vector3.new(-0.561, 3.042, -4.263), Vector3.new(0, 2.9, -4.3), Vector3.new(0.561, 2.758, -4.263), Vector3.new(1.113, 2.625, -4.153), Vector3.new(1.646, 2.511, -3.973), Vector3.new(2.15, 2.424, -3.724), Vector3.new(2.618, 2.369, -3.411), Vector3.new(3.041, 2.35, -3.041), Vector3.new(3.411, 2.369, -2.618), Vector3.new(3.724, 2.424, -2.15), Vector3.new(3.973, 2.511, -1.646), Vector3.new(4.153, 2.625, -1.113), Vector3.new(4.263, 2.758, -0.561), Vector3.new(4.3, 2.9, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 7.2, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, -0.2419, 0, 0.2273, 0.9118, -0.342, 0.0827, 0.3319, 0.9397) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0000, function() local x = find(h, "Ice0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0000, function() local x = find(h, "Ice1"); local P = {Vector3.new(2.15, 3.376, 3.724), Vector3.new(1.646, 3.289, 3.973), Vector3.new(1.113, 3.175, 4.153), Vector3.new(0.561, 3.042, 4.263), Vector3.new(0, 2.9, 4.3), Vector3.new(-0.561, 2.758, 4.263), Vector3.new(-1.113, 2.625, 4.153), Vector3.new(-1.646, 2.511, 3.973), Vector3.new(-2.15, 2.424, 3.724), Vector3.new(-2.618, 2.369, 3.411), Vector3.new(-3.041, 2.35, 3.041), Vector3.new(-3.411, 2.369, 2.618), Vector3.new(-3.724, 2.424, 2.15), Vector3.new(-3.973, 2.511, 1.646), Vector3.new(-4.153, 2.625, 1.113), Vector3.new(-4.263, 2.758, 0.561), Vector3.new(-4.3, 2.9, 0), Vector3.new(-4.263, 3.042, -0.561), Vector3.new(-4.153, 3.175, -1.113), Vector3.new(-3.973, 3.289, -1.646), Vector3.new(-3.724, 3.376, -2.15), Vector3.new(-3.411, 3.431, -2.618), Vector3.new(-3.041, 3.45, -3.041), Vector3.new(-2.618, 3.431, -3.411), Vector3.new(-2.15, 3.376, -3.724), Vector3.new(-1.646, 3.289, -3.973), Vector3.new(-1.113, 3.175, -4.153), Vector3.new(-0.561, 3.042, -4.263), Vector3.new(0, 2.9, -4.3), Vector3.new(0.561, 2.758, -4.263), Vector3.new(1.113, 2.625, -4.153), Vector3.new(1.646, 2.511, -3.973), Vector3.new(2.15, 2.424, -3.724), Vector3.new(2.618, 2.369, -3.411), Vector3.new(3.041, 2.35, -3.041), Vector3.new(3.411, 2.369, -2.618), Vector3.new(3.724, 2.424, -2.15), Vector3.new(3.973, 2.511, -1.646), Vector3.new(4.153, 2.625, -1.113), Vector3.new(4.263, 2.758, -0.561), Vector3.new(4.3, 2.9, 0), Vector3.new(4.263, 3.042, 0.561), Vector3.new(4.153, 3.175, 1.113), Vector3.new(3.973, 3.289, 1.646), Vector3.new(3.724, 3.376, 2.15), Vector3.new(3.411, 3.431, 2.618), Vector3.new(3.041, 3.45, 3.041), Vector3.new(2.618, 3.431, 3.411), Vector3.new(2.15, 3.376, 3.724)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 7.2, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.6237, -0.1555, 0.766, 0.4816, 0.8484, -0.2198, -0.6157, 0.506, 0.604) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0000, function() local x = find(h, "Ice1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0000, function() local x = find(h, "Ice2"); local P = {Vector3.new(-2.15, 2.424, 3.724), Vector3.new(-2.618, 2.369, 3.411), Vector3.new(-3.041, 2.35, 3.041), Vector3.new(-3.411, 2.369, 2.618), Vector3.new(-3.724, 2.424, 2.15), Vector3.new(-3.973, 2.511, 1.646), Vector3.new(-4.153, 2.625, 1.113), Vector3.new(-4.263, 2.758, 0.561), Vector3.new(-4.3, 2.9, 0), Vector3.new(-4.263, 3.042, -0.561), Vector3.new(-4.153, 3.175, -1.113), Vector3.new(-3.973, 3.289, -1.646), Vector3.new(-3.724, 3.376, -2.15), Vector3.new(-3.411, 3.431, -2.618), Vector3.new(-3.041, 3.45, -3.041), Vector3.new(-2.618, 3.431, -3.411), Vector3.new(-2.15, 3.376, -3.724), Vector3.new(-1.646, 3.289, -3.973), Vector3.new(-1.113, 3.175, -4.153), Vector3.new(-0.561, 3.042, -4.263), Vector3.new(0, 2.9, -4.3), Vector3.new(0.561, 2.758, -4.263), Vector3.new(1.113, 2.625, -4.153), Vector3.new(1.646, 2.511, -3.973), Vector3.new(2.15, 2.424, -3.724), Vector3.new(2.618, 2.369, -3.411), Vector3.new(3.041, 2.35, -3.041), Vector3.new(3.411, 2.369, -2.618), Vector3.new(3.724, 2.424, -2.15), Vector3.new(3.973, 2.511, -1.646), Vector3.new(4.153, 2.625, -1.113), Vector3.new(4.263, 2.758, -0.561), Vector3.new(4.3, 2.9, 0), Vector3.new(4.263, 3.042, 0.561), Vector3.new(4.153, 3.175, 1.113), Vector3.new(3.973, 3.289, 1.646), Vector3.new(3.724, 3.376, 2.15), Vector3.new(3.411, 3.431, 2.618), Vector3.new(3.041, 3.45, 3.041), Vector3.new(2.618, 3.431, 3.411), Vector3.new(2.15, 3.376, 3.724), Vector3.new(1.646, 3.289, 3.973), Vector3.new(1.113, 3.175, 4.153), Vector3.new(0.561, 3.042, 4.263), Vector3.new(0, 2.9, 4.3), Vector3.new(-0.561, 2.758, 4.263), Vector3.new(-1.113, 2.625, 4.153), Vector3.new(-1.646, 2.511, 3.973), Vector3.new(-2.15, 2.424, 3.724)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 7.2, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, -0.1685, 0.042, 0.9848, 0.5542, 0.8303, 0.0594, -0.8152, 0.5557, -0.1632) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0000, function() local x = find(h, "Ice2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0000, function() local x = find(h, "Ice3"); local P = {Vector3.new(-4.3, 2.9, 0), Vector3.new(-4.263, 3.042, -0.561), Vector3.new(-4.153, 3.175, -1.113), Vector3.new(-3.973, 3.289, -1.646), Vector3.new(-3.724, 3.376, -2.15), Vector3.new(-3.411, 3.431, -2.618), Vector3.new(-3.041, 3.45, -3.041), Vector3.new(-2.618, 3.431, -3.411), Vector3.new(-2.15, 3.376, -3.724), Vector3.new(-1.646, 3.289, -3.973), Vector3.new(-1.113, 3.175, -4.153), Vector3.new(-0.561, 3.042, -4.263), Vector3.new(0, 2.9, -4.3), Vector3.new(0.561, 2.758, -4.263), Vector3.new(1.113, 2.625, -4.153), Vector3.new(1.646, 2.511, -3.973), Vector3.new(2.15, 2.424, -3.724), Vector3.new(2.618, 2.369, -3.411), Vector3.new(3.041, 2.35, -3.041), Vector3.new(3.411, 2.369, -2.618), Vector3.new(3.724, 2.424, -2.15), Vector3.new(3.973, 2.511, -1.646), Vector3.new(4.153, 2.625, -1.113), Vector3.new(4.263, 2.758, -0.561), Vector3.new(4.3, 2.9, 0), Vector3.new(4.263, 3.042, 0.561), Vector3.new(4.153, 3.175, 1.113), Vector3.new(3.973, 3.289, 1.646), Vector3.new(3.724, 3.376, 2.15), Vector3.new(3.411, 3.431, 2.618), Vector3.new(3.041, 3.45, 3.041), Vector3.new(2.618, 3.431, 3.411), Vector3.new(2.15, 3.376, 3.724), Vector3.new(1.646, 3.289, 3.973), Vector3.new(1.113, 3.175, 4.153), Vector3.new(0.561, 3.042, 4.263), Vector3.new(0, 2.9, 4.3), Vector3.new(-0.561, 2.758, 4.263), Vector3.new(-1.113, 2.625, 4.153), Vector3.new(-1.646, 2.511, 3.973), Vector3.new(-2.15, 2.424, 3.724), Vector3.new(-2.618, 2.369, 3.411), Vector3.new(-3.041, 2.35, 3.041), Vector3.new(-3.411, 2.369, 2.618), Vector3.new(-3.724, 2.424, 2.15), Vector3.new(-3.973, 2.511, 1.646), Vector3.new(-4.153, 2.625, 1.113), Vector3.new(-4.263, 2.758, 0.561), Vector3.new(-4.3, 2.9, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 7.2, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, -0.8403, 0.2095, 0.5, 0.3933, 0.8704, 0.2962, -0.3731, 0.4455, -0.8138) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0000, function() local x = find(h, "Ice3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0000, function() local x = find(h, "Ice4"); local P = {Vector3.new(-2.15, 3.376, -3.724), Vector3.new(-1.646, 3.289, -3.973), Vector3.new(-1.113, 3.175, -4.153), Vector3.new(-0.561, 3.042, -4.263), Vector3.new(0, 2.9, -4.3), Vector3.new(0.561, 2.758, -4.263), Vector3.new(1.113, 2.625, -4.153), Vector3.new(1.646, 2.511, -3.973), Vector3.new(2.15, 2.424, -3.724), Vector3.new(2.618, 2.369, -3.411), Vector3.new(3.041, 2.35, -3.041), Vector3.new(3.411, 2.369, -2.618), Vector3.new(3.724, 2.424, -2.15), Vector3.new(3.973, 2.511, -1.646), Vector3.new(4.153, 2.625, -1.113), Vector3.new(4.263, 2.758, -0.561), Vector3.new(4.3, 2.9, 0), Vector3.new(4.263, 3.042, 0.561), Vector3.new(4.153, 3.175, 1.113), Vector3.new(3.973, 3.289, 1.646), Vector3.new(3.724, 3.376, 2.15), Vector3.new(3.411, 3.431, 2.618), Vector3.new(3.041, 3.45, 3.041), Vector3.new(2.618, 3.431, 3.411), Vector3.new(2.15, 3.376, 3.724), Vector3.new(1.646, 3.289, 3.973), Vector3.new(1.113, 3.175, 4.153), Vector3.new(0.561, 3.042, 4.263), Vector3.new(0, 2.9, 4.3), Vector3.new(-0.561, 2.758, 4.263), Vector3.new(-1.113, 2.625, 4.153), Vector3.new(-1.646, 2.511, 3.973), Vector3.new(-2.15, 2.424, 3.724), Vector3.new(-2.618, 2.369, 3.411), Vector3.new(-3.041, 2.35, 3.041), Vector3.new(-3.411, 2.369, 2.618), Vector3.new(-3.724, 2.424, 2.15), Vector3.new(-3.973, 2.511, 1.646), Vector3.new(-4.153, 2.625, 1.113), Vector3.new(-4.263, 2.758, 0.561), Vector3.new(-4.3, 2.9, 0), Vector3.new(-4.263, 3.042, -0.561), Vector3.new(-4.153, 3.175, -1.113), Vector3.new(-3.973, 3.289, -1.646), Vector3.new(-3.724, 3.376, -2.15), Vector3.new(-3.411, 3.431, -2.618), Vector3.new(-3.041, 3.45, -3.041), Vector3.new(-2.618, 3.431, -3.411), Vector3.new(-2.15, 3.376, -3.724)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 7.2, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, -0.9118, 0.2273, -0.342, 0.1138, 0.9401, 0.3214, 0.3946, 0.2541, -0.883) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0000, function() local x = find(h, "Ice4.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0000, function() local x = find(h, "Ice5"); local P = {Vector3.new(2.15, 2.424, -3.724), Vector3.new(2.618, 2.369, -3.411), Vector3.new(3.041, 2.35, -3.041), Vector3.new(3.411, 2.369, -2.618), Vector3.new(3.724, 2.424, -2.15), Vector3.new(3.973, 2.511, -1.646), Vector3.new(4.153, 2.625, -1.113), Vector3.new(4.263, 2.758, -0.561), Vector3.new(4.3, 2.9, 0), Vector3.new(4.263, 3.042, 0.561), Vector3.new(4.153, 3.175, 1.113), Vector3.new(3.973, 3.289, 1.646), Vector3.new(3.724, 3.376, 2.15), Vector3.new(3.411, 3.431, 2.618), Vector3.new(3.041, 3.45, 3.041), Vector3.new(2.618, 3.431, 3.411), Vector3.new(2.15, 3.376, 3.724), Vector3.new(1.646, 3.289, 3.973), Vector3.new(1.113, 3.175, 4.153), Vector3.new(0.561, 3.042, 4.263), Vector3.new(0, 2.9, 4.3), Vector3.new(-0.561, 2.758, 4.263), Vector3.new(-1.113, 2.625, 4.153), Vector3.new(-1.646, 2.511, 3.973), Vector3.new(-2.15, 2.424, 3.724), Vector3.new(-2.618, 2.369, 3.411), Vector3.new(-3.041, 2.35, 3.041), Vector3.new(-3.411, 2.369, 2.618), Vector3.new(-3.724, 2.424, 2.15), Vector3.new(-3.973, 2.511, 1.646), Vector3.new(-4.153, 2.625, 1.113), Vector3.new(-4.263, 2.758, 0.561), Vector3.new(-4.3, 2.9, 0), Vector3.new(-4.263, 3.042, -0.561), Vector3.new(-4.153, 3.175, -1.113), Vector3.new(-3.973, 3.289, -1.646), Vector3.new(-3.724, 3.376, -2.15), Vector3.new(-3.411, 3.431, -2.618), Vector3.new(-3.041, 3.45, -3.041), Vector3.new(-2.618, 3.431, -3.411), Vector3.new(-2.15, 3.376, -3.724), Vector3.new(-1.646, 3.289, -3.973), Vector3.new(-1.113, 3.175, -4.153), Vector3.new(-0.561, 3.042, -4.263), Vector3.new(0, 2.9, -4.3), Vector3.new(0.561, 2.758, -4.263), Vector3.new(1.113, 2.625, -4.153), Vector3.new(1.646, 2.511, -3.973), Vector3.new(2.15, 2.424, -3.724)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 7.2, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, -0.3319, 0.0827, -0.9397, -0.0845, 0.9895, 0.117, 0.9395, 0.1182, -0.3214) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0000, function() local x = find(h, "Ice5.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(7.20 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M