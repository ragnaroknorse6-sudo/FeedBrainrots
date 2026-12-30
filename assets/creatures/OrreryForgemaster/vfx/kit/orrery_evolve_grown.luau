-- EvolveBabyToGrown: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "EvolveBabyToGrown", DURATION = 6.295}
M.NEEDS = {textures = {"sim:beam_energy__vt", "sim:beam_paint__vt", "sim:bolt_2x2", "sim:crack_glow", "sim:crack_glow__em", "sim:fire_cel_4x4", "sim:flame_tongue", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:of_clock_gear", "sim:of_clock_gear__em", "sim:of_clock_ring", "sim:of_clock_ring__em", "sim:ring_paint_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle", "sim:stone_cel", "sim:stone_cel__em"}, meshes = {"sim:crater_rim", "sim:dome", "sim:of_bolt", "sim:of_gear_a", "sim:of_gear_b", "sim:of_plate", "sim:of_plate_rim", "sim:plane", "sim:rock_0", "sim:rock_1", "sim:rock_2", "sim:rock_3", "sim:rock_4"}}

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
  I[1] = meshPart(assets, "sim:plane"); I[1].Name = "Dial0"
  I[1]:SetAttribute("SimPath", "Dial0")
  soft(I[1], "CFrame", CFrame.new(0, 0.34, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[1], "Color", Color3.new(1, 1, 1))
  soft(I[1], "Material", Enum.Material.SmoothPlastic)
  soft(I[1], "Transparency", 1)
  pcall(function() I[1].DoubleSided = true end)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("SurfaceAppearance"); I[2].Name = "Look"
  I[2]:SetAttribute("SimPath", "Dial0.Look")
  soft(I[2], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[2], "Color", Color3.new(1, 0.62, 0.12))
  I[2].ColorMap = tex(assets, "sim:of_clock_ring")
  emissiveMask(I[2], tex(assets, "sim:of_clock_ring__em"))
  soft(I[2], "EmissiveStrength", 2.6)
  soft(I[2], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[2].Parent = I[1]
  I[3] = meshPart(assets, "sim:plane"); I[3].Name = "Dial1"
  I[3]:SetAttribute("SimPath", "Dial1")
  soft(I[3], "CFrame", CFrame.new(0, 0.37, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[3], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[3], "Color", Color3.new(1, 1, 1))
  soft(I[3], "Material", Enum.Material.SmoothPlastic)
  soft(I[3], "Transparency", 1)
  pcall(function() I[3].DoubleSided = true end)
  I[3].Anchored = true; I[3].CanCollide = false; I[3].CanQuery = false; I[3].CanTouch = false; I[3].CastShadow = false
  I[3].Parent = folder
  I[4] = Instance.new("SurfaceAppearance"); I[4].Name = "Look"
  I[4]:SetAttribute("SimPath", "Dial1.Look")
  soft(I[4], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[4], "Color", Color3.new(0.12, 0.8, 0.72))
  I[4].ColorMap = tex(assets, "sim:of_clock_gear")
  emissiveMask(I[4], tex(assets, "sim:of_clock_gear__em"))
  soft(I[4], "EmissiveStrength", 2.6)
  soft(I[4], "EmissiveTint", Color3.new(0.12, 0.8, 0.72))
  I[4].Parent = I[3]
  I[5] = meshPart(assets, "sim:plane"); I[5].Name = "Dial2"
  I[5]:SetAttribute("SimPath", "Dial2")
  soft(I[5], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[5], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[5], "Color", Color3.new(1, 1, 1))
  soft(I[5], "Material", Enum.Material.SmoothPlastic)
  soft(I[5], "Transparency", 1)
  pcall(function() I[5].DoubleSided = true end)
  I[5].Anchored = true; I[5].CanCollide = false; I[5].CanQuery = false; I[5].CanTouch = false; I[5].CastShadow = false
  I[5].Parent = folder
  I[6] = Instance.new("SurfaceAppearance"); I[6].Name = "Look"
  I[6]:SetAttribute("SimPath", "Dial2.Look")
  soft(I[6], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[6], "Color", Color3.new(1, 0.62, 0.12))
  I[6].ColorMap = tex(assets, "sim:of_clock_gear")
  emissiveMask(I[6], tex(assets, "sim:of_clock_gear__em"))
  soft(I[6], "EmissiveStrength", 2.6)
  soft(I[6], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[6].Parent = I[5]
  I[7] = meshPart(assets, "sim:of_gear_a"); I[7].Name = "Great0"
  I[7]:SetAttribute("SimPath", "Great0")
  soft(I[7], "CFrame", CFrame.new(-3.3, 4.4, 3.4, 1, 0, 0, 0, 0, -1, 0, 1, 0))
  soft(I[7], "Size", Vector3.new(5.3895, 0.891, 5.3339))
  soft(I[7], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[7], "Material", Enum.Material.SmoothPlastic)
  soft(I[7], "Transparency", 1)
  pcall(function() I[7].DoubleSided = true end)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = meshPart(assets, "sim:of_gear_a"); I[8].Name = "Great0Glow"
  I[8]:SetAttribute("SimPath", "Great0Glow")
  soft(I[8], "CFrame", CFrame.new(-3.3, 4.4, 3.4, 1, 0, 0, 0, 0, -1, 0, 1, 0))
  soft(I[8], "Size", Vector3.new(5.5512, 0.9177, 5.4939))
  soft(I[8], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[8], "Material", Enum.Material.Neon)
  soft(I[8], "Transparency", 1)
  pcall(function() I[8].DoubleSided = true end)
  I[8].Anchored = true; I[8].CanCollide = false; I[8].CanQuery = false; I[8].CanTouch = false; I[8].CastShadow = false
  I[8].Parent = folder
  I[9] = meshPart(assets, "sim:of_gear_b"); I[9].Name = "Great1"
  I[9]:SetAttribute("SimPath", "Great1")
  soft(I[9], "CFrame", CFrame.new(2.5, 5.3, 3.4, 1, 0, 0, 0, 0, -1, 0, 1, 0))
  soft(I[9], "Size", Vector3.new(6.5871, 0.99, 6.5871))
  soft(I[9], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[9], "Material", Enum.Material.SmoothPlastic)
  soft(I[9], "Transparency", 1)
  pcall(function() I[9].DoubleSided = true end)
  I[9].Anchored = true; I[9].CanCollide = false; I[9].CanQuery = false; I[9].CanTouch = false; I[9].CastShadow = false
  I[9].Parent = folder
  I[10] = meshPart(assets, "sim:of_gear_b"); I[10].Name = "Great1Glow"
  I[10]:SetAttribute("SimPath", "Great1Glow")
  soft(I[10], "CFrame", CFrame.new(2.5, 5.3, 3.4, 1, 0, 0, 0, 0, -1, 0, 1, 0))
  soft(I[10], "Size", Vector3.new(6.7847, 1.0197, 6.7847))
  soft(I[10], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[10], "Material", Enum.Material.Neon)
  soft(I[10], "Transparency", 1)
  pcall(function() I[10].DoubleSided = true end)
  I[10].Anchored = true; I[10].CanCollide = false; I[10].CanQuery = false; I[10].CanTouch = false; I[10].CastShadow = false
  I[10].Parent = folder
  I[11] = meshPart(assets, "sim:of_gear_a"); I[11].Name = "Great2"
  I[11]:SetAttribute("SimPath", "Great2")
  soft(I[11], "CFrame", CFrame.new(0.6, 9.9, 3.4, 1, 0, 0, 0, 0, -1, 0, 1, 0))
  soft(I[11], "Size", Vector3.new(3.7926, 0.627, 3.7535))
  soft(I[11], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[11], "Material", Enum.Material.SmoothPlastic)
  soft(I[11], "Transparency", 1)
  pcall(function() I[11].DoubleSided = true end)
  I[11].Anchored = true; I[11].CanCollide = false; I[11].CanQuery = false; I[11].CanTouch = false; I[11].CastShadow = false
  I[11].Parent = folder
  I[12] = meshPart(assets, "sim:of_gear_a"); I[12].Name = "Great2Glow"
  I[12]:SetAttribute("SimPath", "Great2Glow")
  soft(I[12], "CFrame", CFrame.new(0.6, 9.9, 3.4, 1, 0, 0, 0, 0, -1, 0, 1, 0))
  soft(I[12], "Size", Vector3.new(3.9064, 0.6458, 3.8661))
  soft(I[12], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[12], "Material", Enum.Material.Neon)
  soft(I[12], "Transparency", 1)
  pcall(function() I[12].DoubleSided = true end)
  I[12].Anchored = true; I[12].CanCollide = false; I[12].CanQuery = false; I[12].CanTouch = false; I[12].CastShadow = false
  I[12].Parent = folder
  I[13] = Instance.new("Part"); I[13].Name = "Grind"
  I[13]:SetAttribute("SimPath", "Grind")
  soft(I[13], "CFrame", CFrame.new(-0.3, 5, 3.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[13], "Size", Vector3.new(1, 1, 1))
  soft(I[13], "Transparency", 1)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("Attachment"); I[14].Name = "A"
  I[14]:SetAttribute("SimPath", "Grind.A")
  soft(I[14], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[14].Parent = I[13]
  I[15] = Instance.new("ParticleEmitter"); I[15].Name = "Spray"
  I[15]:SetAttribute("SimPath", "Grind.A.Spray")
  soft(I[15], "Acceleration", Vector3.new(0, -20.908, 0))
  soft(I[15], "Brightness", 4)
  soft(I[15], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[15], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[15], "Enabled", true)
  soft(I[15], "Lifetime", NumberRange.new(0.375, 0.9))
  soft(I[15], "LightEmission", 1)
  soft(I[15], "LightInfluence", 0)
  soft(I[15], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[15], "Rate", 0)
  soft(I[15], "Rotation", NumberRange.new(90, 90))
  soft(I[15], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[15], "Speed", NumberRange.new(10.329, 25.0848))
  soft(I[15], "SpreadAngle", Vector2.new(70, 70))
  soft(I[15], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.6, 0), NumberSequenceKeypoint.new(1, 1.4, 0)}))
  I[15].Texture = tex(assets, "sim:spark_needle")
  I[15].Rate = 0
  I[15].Parent = I[14]
  I[16] = Instance.new("Part"); I[16].Name = "Pull"
  I[16]:SetAttribute("SimPath", "Pull")
  soft(I[16], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[16], "Size", Vector3.new(12, 12, 12))
  soft(I[16], "Transparency", 1)
  soft(I[16], "Shape", Enum.PartType.Ball)
  I[16].Anchored = true; I[16].CanCollide = false; I[16].CanQuery = false; I[16].CanTouch = false; I[16].CastShadow = false
  I[16].Parent = folder
  I[17] = Instance.new("ParticleEmitter"); I[17].Name = "Pull"
  I[17]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[17], "Brightness", 4)
  soft(I[17], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[17], "Enabled", true)
  soft(I[17], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[17], "LightEmission", 1)
  soft(I[17], "LightInfluence", 0)
  soft(I[17], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[17], "Rate", 0)
  soft(I[17], "Rotation", NumberRange.new(90, 90))
  soft(I[17], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[17], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[17], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[17], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[17], "Speed", NumberRange.new(10.6241, 14.1655))
  soft(I[17], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[17].Texture = tex(assets, "sim:spark_needle")
  I[17].Rate = 0
  I[17].Parent = I[16]
  I[18] = Instance.new("Part"); I[18].Name = "Wind0"
  I[18]:SetAttribute("SimPath", "Wind0")
  soft(I[18], "CFrame", CFrame.new(6, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[18], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[18], "Transparency", 1)
  I[18].Anchored = true; I[18].CanCollide = false; I[18].CanQuery = false; I[18].CanTouch = false; I[18].CastShadow = false
  I[18].Parent = folder
  I[19] = Instance.new("Attachment"); I[19].Name = "T0"
  I[19]:SetAttribute("SimPath", "Wind0.T0")
  soft(I[19], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[19].Parent = I[18]
  I[20] = Instance.new("Attachment"); I[20].Name = "T1"
  I[20]:SetAttribute("SimPath", "Wind0.T1")
  soft(I[20], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[20].Parent = I[18]
  I[21] = Instance.new("Trail"); I[21].Name = "Trail"
  I[21]:SetAttribute("SimPath", "Wind0.Trail")
  soft(I[21], "Brightness", 4)
  soft(I[21], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[21], "Enabled", true)
  soft(I[21], "FaceCamera", true)
  soft(I[21], "Lifetime", 0.465)
  soft(I[21], "LightEmission", 0.3)
  soft(I[21], "LightInfluence", 0)
  soft(I[21], "MinLength", 0.05)
  I[21].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[21], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[21], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[21].Parent = I[18]
  I[22] = Instance.new("Part"); I[22].Name = "Wind1"
  I[22]:SetAttribute("SimPath", "Wind1")
  soft(I[22], "CFrame", CFrame.new(3, 0.4, 5.196, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[22], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[22], "Transparency", 1)
  I[22].Anchored = true; I[22].CanCollide = false; I[22].CanQuery = false; I[22].CanTouch = false; I[22].CastShadow = false
  I[22].Parent = folder
  I[23] = Instance.new("Attachment"); I[23].Name = "T0"
  I[23]:SetAttribute("SimPath", "Wind1.T0")
  soft(I[23], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[23].Parent = I[22]
  I[24] = Instance.new("Attachment"); I[24].Name = "T1"
  I[24]:SetAttribute("SimPath", "Wind1.T1")
  soft(I[24], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[24].Parent = I[22]
  I[25] = Instance.new("Trail"); I[25].Name = "Trail"
  I[25]:SetAttribute("SimPath", "Wind1.Trail")
  soft(I[25], "Brightness", 4)
  soft(I[25], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[25], "Enabled", true)
  soft(I[25], "FaceCamera", true)
  soft(I[25], "Lifetime", 0.465)
  soft(I[25], "LightEmission", 0.3)
  soft(I[25], "LightInfluence", 0)
  soft(I[25], "MinLength", 0.05)
  I[25].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[25], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[25], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[25].Parent = I[22]
  I[26] = Instance.new("Part"); I[26].Name = "Wind2"
  I[26]:SetAttribute("SimPath", "Wind2")
  soft(I[26], "CFrame", CFrame.new(-3, 0.4, 5.196, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[26], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[26], "Transparency", 1)
  I[26].Anchored = true; I[26].CanCollide = false; I[26].CanQuery = false; I[26].CanTouch = false; I[26].CastShadow = false
  I[26].Parent = folder
  I[27] = Instance.new("Attachment"); I[27].Name = "T0"
  I[27]:SetAttribute("SimPath", "Wind2.T0")
  soft(I[27], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[27].Parent = I[26]
  I[28] = Instance.new("Attachment"); I[28].Name = "T1"
  I[28]:SetAttribute("SimPath", "Wind2.T1")
  soft(I[28], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[28].Parent = I[26]
  I[29] = Instance.new("Trail"); I[29].Name = "Trail"
  I[29]:SetAttribute("SimPath", "Wind2.Trail")
  soft(I[29], "Brightness", 4)
  soft(I[29], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[29], "Enabled", true)
  soft(I[29], "FaceCamera", true)
  soft(I[29], "Lifetime", 0.465)
  soft(I[29], "LightEmission", 0.3)
  soft(I[29], "LightInfluence", 0)
  soft(I[29], "MinLength", 0.05)
  I[29].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[29], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[29], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[29].Parent = I[26]
  I[30] = Instance.new("Part"); I[30].Name = "Wind3"
  I[30]:SetAttribute("SimPath", "Wind3")
  soft(I[30], "CFrame", CFrame.new(-6, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[30], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[30], "Transparency", 1)
  I[30].Anchored = true; I[30].CanCollide = false; I[30].CanQuery = false; I[30].CanTouch = false; I[30].CastShadow = false
  I[30].Parent = folder
  I[31] = Instance.new("Attachment"); I[31].Name = "T0"
  I[31]:SetAttribute("SimPath", "Wind3.T0")
  soft(I[31], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[31].Parent = I[30]
  I[32] = Instance.new("Attachment"); I[32].Name = "T1"
  I[32]:SetAttribute("SimPath", "Wind3.T1")
  soft(I[32], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[32].Parent = I[30]
  I[33] = Instance.new("Trail"); I[33].Name = "Trail"
  I[33]:SetAttribute("SimPath", "Wind3.Trail")
  soft(I[33], "Brightness", 4)
  soft(I[33], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[33], "Enabled", true)
  soft(I[33], "FaceCamera", true)
  soft(I[33], "Lifetime", 0.465)
  soft(I[33], "LightEmission", 0.3)
  soft(I[33], "LightInfluence", 0)
  soft(I[33], "MinLength", 0.05)
  I[33].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[33], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[33], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[33].Parent = I[30]
  I[34] = Instance.new("Part"); I[34].Name = "Wind4"
  I[34]:SetAttribute("SimPath", "Wind4")
  soft(I[34], "CFrame", CFrame.new(-3, 0.4, -5.196, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[34], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[34], "Transparency", 1)
  I[34].Anchored = true; I[34].CanCollide = false; I[34].CanQuery = false; I[34].CanTouch = false; I[34].CastShadow = false
  I[34].Parent = folder
  I[35] = Instance.new("Attachment"); I[35].Name = "T0"
  I[35]:SetAttribute("SimPath", "Wind4.T0")
  soft(I[35], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[35].Parent = I[34]
  I[36] = Instance.new("Attachment"); I[36].Name = "T1"
  I[36]:SetAttribute("SimPath", "Wind4.T1")
  soft(I[36], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[36].Parent = I[34]
  I[37] = Instance.new("Trail"); I[37].Name = "Trail"
  I[37]:SetAttribute("SimPath", "Wind4.Trail")
  soft(I[37], "Brightness", 4)
  soft(I[37], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[37], "Enabled", true)
  soft(I[37], "FaceCamera", true)
  soft(I[37], "Lifetime", 0.465)
  soft(I[37], "LightEmission", 0.3)
  soft(I[37], "LightInfluence", 0)
  soft(I[37], "MinLength", 0.05)
  I[37].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[37], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[37], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[37].Parent = I[34]
  I[38] = Instance.new("Part"); I[38].Name = "Wind5"
  I[38]:SetAttribute("SimPath", "Wind5")
  soft(I[38], "CFrame", CFrame.new(3, 0.4, -5.196, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[38], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[38], "Transparency", 1)
  I[38].Anchored = true; I[38].CanCollide = false; I[38].CanQuery = false; I[38].CanTouch = false; I[38].CastShadow = false
  I[38].Parent = folder
  I[39] = Instance.new("Attachment"); I[39].Name = "T0"
  I[39]:SetAttribute("SimPath", "Wind5.T0")
  soft(I[39], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[39].Parent = I[38]
  I[40] = Instance.new("Attachment"); I[40].Name = "T1"
  I[40]:SetAttribute("SimPath", "Wind5.T1")
  soft(I[40], "CFrame", CFrame.new(0, -0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[40].Parent = I[38]
  I[41] = Instance.new("Trail"); I[41].Name = "Trail"
  I[41]:SetAttribute("SimPath", "Wind5.Trail")
  soft(I[41], "Brightness", 4)
  soft(I[41], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[41], "Enabled", true)
  soft(I[41], "FaceCamera", true)
  soft(I[41], "Lifetime", 0.465)
  soft(I[41], "LightEmission", 0.3)
  soft(I[41], "LightInfluence", 0)
  soft(I[41], "MinLength", 0.05)
  I[41].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[41], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[41], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[41].Parent = I[38]
  I[42] = meshPart(assets, "sim:of_plate"); I[42].Name = "Fly0"
  I[42]:SetAttribute("SimPath", "Fly0")
  soft(I[42], "CFrame", CFrame.new(11, 5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[42], "Size", Vector3.new(1.0575, 1.5, 0.2582))
  soft(I[42], "Color", Color3.new(0.5, 0.56, 0.66))
  soft(I[42], "Material", Enum.Material.SmoothPlastic)
  soft(I[42], "Transparency", 1)
  pcall(function() I[42].DoubleSided = true end)
  I[42].Anchored = true; I[42].CanCollide = false; I[42].CanQuery = false; I[42].CanTouch = false; I[42].CastShadow = false
  I[42].Parent = folder
  I[43] = Instance.new("Attachment"); I[43].Name = "T0"
  I[43]:SetAttribute("SimPath", "Fly0.T0")
  soft(I[43], "CFrame", CFrame.new(0, 0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[43].Parent = I[42]
  I[44] = Instance.new("Attachment"); I[44].Name = "T1"
  I[44]:SetAttribute("SimPath", "Fly0.T1")
  soft(I[44], "CFrame", CFrame.new(0, -0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[44].Parent = I[42]
  I[45] = Instance.new("Trail"); I[45].Name = "Trail"
  I[45]:SetAttribute("SimPath", "Fly0.Trail")
  soft(I[45], "Brightness", 4)
  soft(I[45], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[45], "Enabled", true)
  soft(I[45], "FaceCamera", true)
  soft(I[45], "Lifetime", 0.292)
  soft(I[45], "LightEmission", 0.3)
  soft(I[45], "LightInfluence", 0)
  soft(I[45], "MinLength", 0.05)
  I[45].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[45], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[45], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[45].Parent = I[42]
  I[46] = Instance.new("Part"); I[46].Name = "Tick0"
  I[46]:SetAttribute("SimPath", "Tick0")
  soft(I[46], "CFrame", CFrame.new(1, 0.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[46], "Size", Vector3.new(1, 1, 1))
  soft(I[46], "Transparency", 1)
  I[46].Anchored = true; I[46].CanCollide = false; I[46].CanQuery = false; I[46].CanTouch = false; I[46].CastShadow = false
  I[46].Parent = folder
  I[47] = Instance.new("Attachment"); I[47].Name = "A"
  I[47]:SetAttribute("SimPath", "Tick0.A")
  soft(I[47], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[47].Parent = I[46]
  I[48] = Instance.new("ParticleEmitter"); I[48].Name = "Pop"
  I[48]:SetAttribute("SimPath", "Tick0.A.Pop")
  soft(I[48], "Brightness", 10)
  soft(I[48], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[48], "Enabled", true)
  soft(I[48], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[48], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[48], "FlipbookBlendFrames", false)
  soft(I[48], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[48], "LightInfluence", 0)
  soft(I[48], "Rate", 0)
  soft(I[48], "Rotation", NumberRange.new(0, 360))
  soft(I[48], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[48], "Speed", NumberRange.new(0, 0))
  I[48].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[48], "ZOffset", 3)
  I[48].Rate = 0
  I[48].Parent = I[47]
  I[49] = meshPart(assets, "sim:of_plate"); I[49].Name = "Fly1"
  I[49]:SetAttribute("SimPath", "Fly1")
  soft(I[49], "CFrame", CFrame.new(-8.1113, 8.37, 7.4301, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[49], "Size", Vector3.new(1.0575, 1.5, 0.2582))
  soft(I[49], "Color", Color3.new(0.9, 0.62, 0.28))
  soft(I[49], "Material", Enum.Material.SmoothPlastic)
  soft(I[49], "Transparency", 1)
  pcall(function() I[49].DoubleSided = true end)
  I[49].Anchored = true; I[49].CanCollide = false; I[49].CanQuery = false; I[49].CanTouch = false; I[49].CastShadow = false
  I[49].Parent = folder
  I[50] = Instance.new("Attachment"); I[50].Name = "T0"
  I[50]:SetAttribute("SimPath", "Fly1.T0")
  soft(I[50], "CFrame", CFrame.new(0, 0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[50].Parent = I[49]
  I[51] = Instance.new("Attachment"); I[51].Name = "T1"
  I[51]:SetAttribute("SimPath", "Fly1.T1")
  soft(I[51], "CFrame", CFrame.new(0, -0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[51].Parent = I[49]
  I[52] = Instance.new("Trail"); I[52].Name = "Trail"
  I[52]:SetAttribute("SimPath", "Fly1.Trail")
  soft(I[52], "Brightness", 4)
  soft(I[52], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[52], "Enabled", true)
  soft(I[52], "FaceCamera", true)
  soft(I[52], "Lifetime", 0.292)
  soft(I[52], "LightEmission", 0.3)
  soft(I[52], "LightInfluence", 0)
  soft(I[52], "MinLength", 0.05)
  I[52].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[52], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[52], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[52].Parent = I[49]
  I[53] = Instance.new("Part"); I[53].Name = "Tick1"
  I[53]:SetAttribute("SimPath", "Tick1")
  soft(I[53], "CFrame", CFrame.new(-0.7374, 1.896, 0.6755, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[53], "Size", Vector3.new(1, 1, 1))
  soft(I[53], "Transparency", 1)
  I[53].Anchored = true; I[53].CanCollide = false; I[53].CanQuery = false; I[53].CanTouch = false; I[53].CastShadow = false
  I[53].Parent = folder
  I[54] = Instance.new("Attachment"); I[54].Name = "A"
  I[54]:SetAttribute("SimPath", "Tick1.A")
  soft(I[54], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[54].Parent = I[53]
  I[55] = Instance.new("ParticleEmitter"); I[55].Name = "Pop"
  I[55]:SetAttribute("SimPath", "Tick1.A.Pop")
  soft(I[55], "Brightness", 10)
  soft(I[55], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[55], "Enabled", true)
  soft(I[55], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[55], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[55], "FlipbookBlendFrames", false)
  soft(I[55], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[55], "LightInfluence", 0)
  soft(I[55], "Rate", 0)
  soft(I[55], "Rotation", NumberRange.new(0, 360))
  soft(I[55], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[55], "Speed", NumberRange.new(0, 0))
  I[55].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[55], "ZOffset", 3)
  I[55].Rate = 0
  I[55].Parent = I[54]
  I[56] = meshPart(assets, "sim:of_plate"); I[56].Name = "Fly2"
  I[56]:SetAttribute("SimPath", "Fly2")
  soft(I[56], "CFrame", CFrame.new(0.9625, 11.74, -10.9578, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[56], "Size", Vector3.new(1.0575, 1.5, 0.2582))
  soft(I[56], "Color", Color3.new(0.5, 0.56, 0.66))
  soft(I[56], "Material", Enum.Material.SmoothPlastic)
  soft(I[56], "Transparency", 1)
  pcall(function() I[56].DoubleSided = true end)
  I[56].Anchored = true; I[56].CanCollide = false; I[56].CanQuery = false; I[56].CanTouch = false; I[56].CastShadow = false
  I[56].Parent = folder
  I[57] = Instance.new("Attachment"); I[57].Name = "T0"
  I[57]:SetAttribute("SimPath", "Fly2.T0")
  soft(I[57], "CFrame", CFrame.new(0, 0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[57].Parent = I[56]
  I[58] = Instance.new("Attachment"); I[58].Name = "T1"
  I[58]:SetAttribute("SimPath", "Fly2.T1")
  soft(I[58], "CFrame", CFrame.new(0, -0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[58].Parent = I[56]
  I[59] = Instance.new("Trail"); I[59].Name = "Trail"
  I[59]:SetAttribute("SimPath", "Fly2.Trail")
  soft(I[59], "Brightness", 4)
  soft(I[59], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[59], "Enabled", true)
  soft(I[59], "FaceCamera", true)
  soft(I[59], "Lifetime", 0.292)
  soft(I[59], "LightEmission", 0.3)
  soft(I[59], "LightInfluence", 0)
  soft(I[59], "MinLength", 0.05)
  I[59].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[59], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[59], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[59].Parent = I[56]
  I[60] = Instance.new("Part"); I[60].Name = "Tick2"
  I[60]:SetAttribute("SimPath", "Tick2")
  soft(I[60], "CFrame", CFrame.new(0.0875, 2.992, -0.9962, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[60], "Size", Vector3.new(1, 1, 1))
  soft(I[60], "Transparency", 1)
  I[60].Anchored = true; I[60].CanCollide = false; I[60].CanQuery = false; I[60].CanTouch = false; I[60].CastShadow = false
  I[60].Parent = folder
  I[61] = Instance.new("Attachment"); I[61].Name = "A"
  I[61]:SetAttribute("SimPath", "Tick2.A")
  soft(I[61], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[61].Parent = I[60]
  I[62] = Instance.new("ParticleEmitter"); I[62].Name = "Pop"
  I[62]:SetAttribute("SimPath", "Tick2.A.Pop")
  soft(I[62], "Brightness", 10)
  soft(I[62], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[62], "Enabled", true)
  soft(I[62], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[62], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[62], "FlipbookBlendFrames", false)
  soft(I[62], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[62], "LightInfluence", 0)
  soft(I[62], "Rate", 0)
  soft(I[62], "Rotation", NumberRange.new(0, 360))
  soft(I[62], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[62], "Speed", NumberRange.new(0, 0))
  I[62].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[62], "ZOffset", 3)
  I[62].Rate = 0
  I[62].Parent = I[61]
  I[63] = meshPart(assets, "sim:of_plate"); I[63].Name = "Fly3"
  I[63]:SetAttribute("SimPath", "Fly3")
  soft(I[63], "CFrame", CFrame.new(6.6919, 5.71, 8.7303, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[63], "Size", Vector3.new(1.0575, 1.5, 0.2582))
  soft(I[63], "Color", Color3.new(0.9, 0.62, 0.28))
  soft(I[63], "Material", Enum.Material.SmoothPlastic)
  soft(I[63], "Transparency", 1)
  pcall(function() I[63].DoubleSided = true end)
  I[63].Anchored = true; I[63].CanCollide = false; I[63].CanQuery = false; I[63].CanTouch = false; I[63].CastShadow = false
  I[63].Parent = folder
  I[64] = Instance.new("Attachment"); I[64].Name = "T0"
  I[64]:SetAttribute("SimPath", "Fly3.T0")
  soft(I[64], "CFrame", CFrame.new(0, 0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[64].Parent = I[63]
  I[65] = Instance.new("Attachment"); I[65].Name = "T1"
  I[65]:SetAttribute("SimPath", "Fly3.T1")
  soft(I[65], "CFrame", CFrame.new(0, -0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[65].Parent = I[63]
  I[66] = Instance.new("Trail"); I[66].Name = "Trail"
  I[66]:SetAttribute("SimPath", "Fly3.Trail")
  soft(I[66], "Brightness", 4)
  soft(I[66], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[66], "Enabled", true)
  soft(I[66], "FaceCamera", true)
  soft(I[66], "Lifetime", 0.292)
  soft(I[66], "LightEmission", 0.3)
  soft(I[66], "LightInfluence", 0)
  soft(I[66], "MinLength", 0.05)
  I[66].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[66], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[66], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[66].Parent = I[63]
  I[67] = Instance.new("Part"); I[67].Name = "Tick3"
  I[67]:SetAttribute("SimPath", "Tick3")
  soft(I[67], "CFrame", CFrame.new(0.6084, 1.368, 0.7937, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[67], "Size", Vector3.new(1, 1, 1))
  soft(I[67], "Transparency", 1)
  I[67].Anchored = true; I[67].CanCollide = false; I[67].CanQuery = false; I[67].CanTouch = false; I[67].CastShadow = false
  I[67].Parent = folder
  I[68] = Instance.new("Attachment"); I[68].Name = "A"
  I[68]:SetAttribute("SimPath", "Tick3.A")
  soft(I[68], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[68].Parent = I[67]
  I[69] = Instance.new("ParticleEmitter"); I[69].Name = "Pop"
  I[69]:SetAttribute("SimPath", "Tick3.A.Pop")
  soft(I[69], "Brightness", 10)
  soft(I[69], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[69], "Enabled", true)
  soft(I[69], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[69], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[69], "FlipbookBlendFrames", false)
  soft(I[69], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[69], "LightInfluence", 0)
  soft(I[69], "Rate", 0)
  soft(I[69], "Rotation", NumberRange.new(0, 360))
  soft(I[69], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[69], "Speed", NumberRange.new(0, 0))
  I[69].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[69], "ZOffset", 3)
  I[69].Rate = 0
  I[69].Parent = I[68]
  I[70] = meshPart(assets, "sim:of_plate"); I[70].Name = "Fly4"
  I[70]:SetAttribute("SimPath", "Fly4")
  soft(I[70], "CFrame", CFrame.new(-10.8316, 9.08, -1.9176, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[70], "Size", Vector3.new(1.0575, 1.5, 0.2582))
  soft(I[70], "Color", Color3.new(0.5, 0.56, 0.66))
  soft(I[70], "Material", Enum.Material.SmoothPlastic)
  soft(I[70], "Transparency", 1)
  pcall(function() I[70].DoubleSided = true end)
  I[70].Anchored = true; I[70].CanCollide = false; I[70].CanQuery = false; I[70].CanTouch = false; I[70].CastShadow = false
  I[70].Parent = folder
  I[71] = Instance.new("Attachment"); I[71].Name = "T0"
  I[71]:SetAttribute("SimPath", "Fly4.T0")
  soft(I[71], "CFrame", CFrame.new(0, 0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[71].Parent = I[70]
  I[72] = Instance.new("Attachment"); I[72].Name = "T1"
  I[72]:SetAttribute("SimPath", "Fly4.T1")
  soft(I[72], "CFrame", CFrame.new(0, -0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[72].Parent = I[70]
  I[73] = Instance.new("Trail"); I[73].Name = "Trail"
  I[73]:SetAttribute("SimPath", "Fly4.Trail")
  soft(I[73], "Brightness", 4)
  soft(I[73], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[73], "Enabled", true)
  soft(I[73], "FaceCamera", true)
  soft(I[73], "Lifetime", 0.292)
  soft(I[73], "LightEmission", 0.3)
  soft(I[73], "LightInfluence", 0)
  soft(I[73], "MinLength", 0.05)
  I[73].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[73], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[73], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[73].Parent = I[70]
  I[74] = Instance.new("Part"); I[74].Name = "Tick4"
  I[74]:SetAttribute("SimPath", "Tick4")
  soft(I[74], "CFrame", CFrame.new(-0.9847, 2.464, -0.1743, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[74], "Size", Vector3.new(1, 1, 1))
  soft(I[74], "Transparency", 1)
  I[74].Anchored = true; I[74].CanCollide = false; I[74].CanQuery = false; I[74].CanTouch = false; I[74].CastShadow = false
  I[74].Parent = folder
  I[75] = Instance.new("Attachment"); I[75].Name = "A"
  I[75]:SetAttribute("SimPath", "Tick4.A")
  soft(I[75], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[75].Parent = I[74]
  I[76] = Instance.new("ParticleEmitter"); I[76].Name = "Pop"
  I[76]:SetAttribute("SimPath", "Tick4.A.Pop")
  soft(I[76], "Brightness", 10)
  soft(I[76], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[76], "Enabled", true)
  soft(I[76], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[76], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[76], "FlipbookBlendFrames", false)
  soft(I[76], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[76], "LightInfluence", 0)
  soft(I[76], "Rate", 0)
  soft(I[76], "Rotation", NumberRange.new(0, 360))
  soft(I[76], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[76], "Speed", NumberRange.new(0, 0))
  I[76].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[76], "ZOffset", 3)
  I[76].Rate = 0
  I[76].Parent = I[75]
  I[77] = meshPart(assets, "sim:of_plate"); I[77].Name = "Fly5"
  I[77]:SetAttribute("SimPath", "Fly5")
  soft(I[77], "CFrame", CFrame.new(9.2824, 9.05, -5.9023, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[77], "Size", Vector3.new(1.0575, 1.5, 0.2582))
  soft(I[77], "Color", Color3.new(0.9, 0.62, 0.28))
  soft(I[77], "Material", Enum.Material.SmoothPlastic)
  soft(I[77], "Transparency", 1)
  pcall(function() I[77].DoubleSided = true end)
  I[77].Anchored = true; I[77].CanCollide = false; I[77].CanQuery = false; I[77].CanTouch = false; I[77].CastShadow = false
  I[77].Parent = folder
  I[78] = Instance.new("Attachment"); I[78].Name = "T0"
  I[78]:SetAttribute("SimPath", "Fly5.T0")
  soft(I[78], "CFrame", CFrame.new(0, 0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[78].Parent = I[77]
  I[79] = Instance.new("Attachment"); I[79].Name = "T1"
  I[79]:SetAttribute("SimPath", "Fly5.T1")
  soft(I[79], "CFrame", CFrame.new(0, -0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[79].Parent = I[77]
  I[80] = Instance.new("Trail"); I[80].Name = "Trail"
  I[80]:SetAttribute("SimPath", "Fly5.Trail")
  soft(I[80], "Brightness", 4)
  soft(I[80], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[80], "Enabled", true)
  soft(I[80], "FaceCamera", true)
  soft(I[80], "Lifetime", 0.292)
  soft(I[80], "LightEmission", 0.3)
  soft(I[80], "LightInfluence", 0)
  soft(I[80], "MinLength", 0.05)
  I[80].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[80], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[80], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[80].Parent = I[77]
  I[81] = Instance.new("Part"); I[81].Name = "Tick5"
  I[81]:SetAttribute("SimPath", "Tick5")
  soft(I[81], "CFrame", CFrame.new(0.8439, 0.84, -0.5366, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[81], "Size", Vector3.new(1, 1, 1))
  soft(I[81], "Transparency", 1)
  I[81].Anchored = true; I[81].CanCollide = false; I[81].CanQuery = false; I[81].CanTouch = false; I[81].CastShadow = false
  I[81].Parent = folder
  I[82] = Instance.new("Attachment"); I[82].Name = "A"
  I[82]:SetAttribute("SimPath", "Tick5.A")
  soft(I[82], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[82].Parent = I[81]
  I[83] = Instance.new("ParticleEmitter"); I[83].Name = "Pop"
  I[83]:SetAttribute("SimPath", "Tick5.A.Pop")
  soft(I[83], "Brightness", 10)
  soft(I[83], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[83], "Enabled", true)
  soft(I[83], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[83], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[83], "FlipbookBlendFrames", false)
  soft(I[83], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[83], "LightInfluence", 0)
  soft(I[83], "Rate", 0)
  soft(I[83], "Rotation", NumberRange.new(0, 360))
  soft(I[83], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[83], "Speed", NumberRange.new(0, 0))
  I[83].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[83], "ZOffset", 3)
  I[83].Rate = 0
  I[83].Parent = I[82]
  I[84] = meshPart(assets, "sim:of_plate"); I[84].Name = "Fly6"
  I[84]:SetAttribute("SimPath", "Fly6")
  soft(I[84], "CFrame", CFrame.new(-2.858, 6.42, 10.6222, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[84], "Size", Vector3.new(1.0575, 1.5, 0.2582))
  soft(I[84], "Color", Color3.new(0.5, 0.56, 0.66))
  soft(I[84], "Material", Enum.Material.SmoothPlastic)
  soft(I[84], "Transparency", 1)
  pcall(function() I[84].DoubleSided = true end)
  I[84].Anchored = true; I[84].CanCollide = false; I[84].CanQuery = false; I[84].CanTouch = false; I[84].CastShadow = false
  I[84].Parent = folder
  I[85] = Instance.new("Attachment"); I[85].Name = "T0"
  I[85]:SetAttribute("SimPath", "Fly6.T0")
  soft(I[85], "CFrame", CFrame.new(0, 0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[85].Parent = I[84]
  I[86] = Instance.new("Attachment"); I[86].Name = "T1"
  I[86]:SetAttribute("SimPath", "Fly6.T1")
  soft(I[86], "CFrame", CFrame.new(0, -0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[86].Parent = I[84]
  I[87] = Instance.new("Trail"); I[87].Name = "Trail"
  I[87]:SetAttribute("SimPath", "Fly6.Trail")
  soft(I[87], "Brightness", 4)
  soft(I[87], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[87], "Enabled", true)
  soft(I[87], "FaceCamera", true)
  soft(I[87], "Lifetime", 0.292)
  soft(I[87], "LightEmission", 0.3)
  soft(I[87], "LightInfluence", 0)
  soft(I[87], "MinLength", 0.05)
  I[87].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[87], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[87], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[87].Parent = I[84]
  I[88] = Instance.new("Part"); I[88].Name = "Tick6"
  I[88]:SetAttribute("SimPath", "Tick6")
  soft(I[88], "CFrame", CFrame.new(-0.2598, 1.936, 0.9657, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[88], "Size", Vector3.new(1, 1, 1))
  soft(I[88], "Transparency", 1)
  I[88].Anchored = true; I[88].CanCollide = false; I[88].CanQuery = false; I[88].CanTouch = false; I[88].CastShadow = false
  I[88].Parent = folder
  I[89] = Instance.new("Attachment"); I[89].Name = "A"
  I[89]:SetAttribute("SimPath", "Tick6.A")
  soft(I[89], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[89].Parent = I[88]
  I[90] = Instance.new("ParticleEmitter"); I[90].Name = "Pop"
  I[90]:SetAttribute("SimPath", "Tick6.A.Pop")
  soft(I[90], "Brightness", 10)
  soft(I[90], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[90], "Enabled", true)
  soft(I[90], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[90], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[90], "FlipbookBlendFrames", false)
  soft(I[90], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[90], "LightInfluence", 0)
  soft(I[90], "Rate", 0)
  soft(I[90], "Rotation", NumberRange.new(0, 360))
  soft(I[90], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[90], "Speed", NumberRange.new(0, 0))
  I[90].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[90], "ZOffset", 3)
  I[90].Rate = 0
  I[90].Parent = I[89]
  I[91] = meshPart(assets, "sim:of_plate"); I[91].Name = "Fly7"
  I[91]:SetAttribute("SimPath", "Fly7")
  soft(I[91], "CFrame", CFrame.new(-5.0675, 9.79, -9.7632, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[91], "Size", Vector3.new(1.0575, 1.5, 0.2582))
  soft(I[91], "Color", Color3.new(0.9, 0.62, 0.28))
  soft(I[91], "Material", Enum.Material.SmoothPlastic)
  soft(I[91], "Transparency", 1)
  pcall(function() I[91].DoubleSided = true end)
  I[91].Anchored = true; I[91].CanCollide = false; I[91].CanQuery = false; I[91].CanTouch = false; I[91].CastShadow = false
  I[91].Parent = folder
  I[92] = Instance.new("Attachment"); I[92].Name = "T0"
  I[92]:SetAttribute("SimPath", "Fly7.T0")
  soft(I[92], "CFrame", CFrame.new(0, 0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[92].Parent = I[91]
  I[93] = Instance.new("Attachment"); I[93].Name = "T1"
  I[93]:SetAttribute("SimPath", "Fly7.T1")
  soft(I[93], "CFrame", CFrame.new(0, -0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[93].Parent = I[91]
  I[94] = Instance.new("Trail"); I[94].Name = "Trail"
  I[94]:SetAttribute("SimPath", "Fly7.Trail")
  soft(I[94], "Brightness", 4)
  soft(I[94], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[94], "Enabled", true)
  soft(I[94], "FaceCamera", true)
  soft(I[94], "Lifetime", 0.292)
  soft(I[94], "LightEmission", 0.3)
  soft(I[94], "LightInfluence", 0)
  soft(I[94], "MinLength", 0.05)
  I[94].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[94], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[94], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[94].Parent = I[91]
  I[95] = Instance.new("Part"); I[95].Name = "Tick7"
  I[95]:SetAttribute("SimPath", "Tick7")
  soft(I[95], "CFrame", CFrame.new(-0.4607, 3.032, -0.8876, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[95], "Size", Vector3.new(1, 1, 1))
  soft(I[95], "Transparency", 1)
  I[95].Anchored = true; I[95].CanCollide = false; I[95].CanQuery = false; I[95].CanTouch = false; I[95].CastShadow = false
  I[95].Parent = folder
  I[96] = Instance.new("Attachment"); I[96].Name = "A"
  I[96]:SetAttribute("SimPath", "Tick7.A")
  soft(I[96], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[96].Parent = I[95]
  I[97] = Instance.new("ParticleEmitter"); I[97].Name = "Pop"
  I[97]:SetAttribute("SimPath", "Tick7.A.Pop")
  soft(I[97], "Brightness", 10)
  soft(I[97], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[97], "Enabled", true)
  soft(I[97], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[97], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[97], "FlipbookBlendFrames", false)
  soft(I[97], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[97], "LightInfluence", 0)
  soft(I[97], "Rate", 0)
  soft(I[97], "Rotation", NumberRange.new(0, 360))
  soft(I[97], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[97], "Speed", NumberRange.new(0, 0))
  I[97].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[97], "ZOffset", 3)
  I[97].Rate = 0
  I[97].Parent = I[96]
  I[98] = meshPart(assets, "sim:of_plate"); I[98].Name = "Fly8"
  I[98]:SetAttribute("SimPath", "Fly8")
  soft(I[98], "CFrame", CFrame.new(10.3314, 9.76, 3.7765, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[98], "Size", Vector3.new(1.0575, 1.5, 0.2582))
  soft(I[98], "Color", Color3.new(0.5, 0.56, 0.66))
  soft(I[98], "Material", Enum.Material.SmoothPlastic)
  soft(I[98], "Transparency", 1)
  pcall(function() I[98].DoubleSided = true end)
  I[98].Anchored = true; I[98].CanCollide = false; I[98].CanQuery = false; I[98].CanTouch = false; I[98].CastShadow = false
  I[98].Parent = folder
  I[99] = Instance.new("Attachment"); I[99].Name = "T0"
  I[99]:SetAttribute("SimPath", "Fly8.T0")
  soft(I[99], "CFrame", CFrame.new(0, 0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[99].Parent = I[98]
  I[100] = Instance.new("Attachment"); I[100].Name = "T1"
  I[100]:SetAttribute("SimPath", "Fly8.T1")
  soft(I[100], "CFrame", CFrame.new(0, -0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[100].Parent = I[98]
  I[101] = Instance.new("Trail"); I[101].Name = "Trail"
  I[101]:SetAttribute("SimPath", "Fly8.Trail")
  soft(I[101], "Brightness", 4)
  soft(I[101], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[101], "Enabled", true)
  soft(I[101], "FaceCamera", true)
  soft(I[101], "Lifetime", 0.292)
  soft(I[101], "LightEmission", 0.3)
  soft(I[101], "LightInfluence", 0)
  soft(I[101], "MinLength", 0.05)
  I[101].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[101], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[101], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[101].Parent = I[98]
  I[102] = Instance.new("Part"); I[102].Name = "Tick8"
  I[102]:SetAttribute("SimPath", "Tick8")
  soft(I[102], "CFrame", CFrame.new(0.9392, 1.408, 0.3433, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[102], "Size", Vector3.new(1, 1, 1))
  soft(I[102], "Transparency", 1)
  I[102].Anchored = true; I[102].CanCollide = false; I[102].CanQuery = false; I[102].CanTouch = false; I[102].CastShadow = false
  I[102].Parent = folder
  I[103] = Instance.new("Attachment"); I[103].Name = "A"
  I[103]:SetAttribute("SimPath", "Tick8.A")
  soft(I[103], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[103].Parent = I[102]
  I[104] = Instance.new("ParticleEmitter"); I[104].Name = "Pop"
  I[104]:SetAttribute("SimPath", "Tick8.A.Pop")
  soft(I[104], "Brightness", 10)
  soft(I[104], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[104], "Enabled", true)
  soft(I[104], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[104], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[104], "FlipbookBlendFrames", false)
  soft(I[104], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[104], "LightInfluence", 0)
  soft(I[104], "Rate", 0)
  soft(I[104], "Rotation", NumberRange.new(0, 360))
  soft(I[104], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[104], "Speed", NumberRange.new(0, 0))
  I[104].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[104], "ZOffset", 3)
  I[104].Rate = 0
  I[104].Parent = I[103]
  I[105] = meshPart(assets, "sim:of_plate"); I[105].Name = "Fly9"
  I[105]:SetAttribute("SimPath", "Fly9")
  soft(I[105], "CFrame", CFrame.new(-10.1692, 7.13, 4.1938, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[105], "Size", Vector3.new(1.0575, 1.5, 0.2582))
  soft(I[105], "Color", Color3.new(0.9, 0.62, 0.28))
  soft(I[105], "Material", Enum.Material.SmoothPlastic)
  soft(I[105], "Transparency", 1)
  pcall(function() I[105].DoubleSided = true end)
  I[105].Anchored = true; I[105].CanCollide = false; I[105].CanQuery = false; I[105].CanTouch = false; I[105].CastShadow = false
  I[105].Parent = folder
  I[106] = Instance.new("Attachment"); I[106].Name = "T0"
  I[106]:SetAttribute("SimPath", "Fly9.T0")
  soft(I[106], "CFrame", CFrame.new(0, 0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[106].Parent = I[105]
  I[107] = Instance.new("Attachment"); I[107].Name = "T1"
  I[107]:SetAttribute("SimPath", "Fly9.T1")
  soft(I[107], "CFrame", CFrame.new(0, -0.65, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[107].Parent = I[105]
  I[108] = Instance.new("Trail"); I[108].Name = "Trail"
  I[108]:SetAttribute("SimPath", "Fly9.Trail")
  soft(I[108], "Brightness", 4)
  soft(I[108], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[108], "Enabled", true)
  soft(I[108], "FaceCamera", true)
  soft(I[108], "Lifetime", 0.292)
  soft(I[108], "LightEmission", 0.3)
  soft(I[108], "LightInfluence", 0)
  soft(I[108], "MinLength", 0.05)
  I[108].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[108], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[108], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[108].Parent = I[105]
  I[109] = Instance.new("Part"); I[109].Name = "Tick9"
  I[109]:SetAttribute("SimPath", "Tick9")
  soft(I[109], "CFrame", CFrame.new(-0.9245, 2.504, 0.3813, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[109], "Size", Vector3.new(1, 1, 1))
  soft(I[109], "Transparency", 1)
  I[109].Anchored = true; I[109].CanCollide = false; I[109].CanQuery = false; I[109].CanTouch = false; I[109].CastShadow = false
  I[109].Parent = folder
  I[110] = Instance.new("Attachment"); I[110].Name = "A"
  I[110]:SetAttribute("SimPath", "Tick9.A")
  soft(I[110], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[110].Parent = I[109]
  I[111] = Instance.new("ParticleEmitter"); I[111].Name = "Pop"
  I[111]:SetAttribute("SimPath", "Tick9.A.Pop")
  soft(I[111], "Brightness", 10)
  soft(I[111], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[111], "Enabled", true)
  soft(I[111], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[111], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[111], "FlipbookBlendFrames", false)
  soft(I[111], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[111], "LightInfluence", 0)
  soft(I[111], "Rate", 0)
  soft(I[111], "Rotation", NumberRange.new(0, 360))
  soft(I[111], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[111], "Speed", NumberRange.new(0, 0))
  I[111].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[111], "ZOffset", 3)
  I[111].Rate = 0
  I[111].Parent = I[110]
  I[112] = Instance.new("Part"); I[112].Name = "Swap"
  I[112]:SetAttribute("SimPath", "Swap")
  soft(I[112], "CFrame", CFrame.new(0, 2.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[112], "Size", Vector3.new(1.52, 1.52, 1.52))
  soft(I[112], "Transparency", 1)
  soft(I[112], "Shape", Enum.PartType.Ball)
  I[112].Anchored = true; I[112].CanCollide = false; I[112].CanQuery = false; I[112].CanTouch = false; I[112].CastShadow = false
  I[112].Parent = folder
  I[113] = Instance.new("Attachment"); I[113].Name = "A"
  I[113]:SetAttribute("SimPath", "Swap.A")
  soft(I[113], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[113].Parent = I[112]
  I[114] = Instance.new("ParticleEmitter"); I[114].Name = "Flash"
  I[114]:SetAttribute("SimPath", "Swap.A.Flash")
  soft(I[114], "Brightness", 4)
  soft(I[114], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[114], "Enabled", true)
  soft(I[114], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[114], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[114], "FlipbookStartRandom", true)
  soft(I[114], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[114], "LightEmission", 1)
  soft(I[114], "LightInfluence", 0)
  soft(I[114], "Rate", 0)
  soft(I[114], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.375, 0), NumberSequenceKeypoint.new(1, 4.275, 0)}))
  soft(I[114], "Speed", NumberRange.new(0, 0))
  I[114].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[114], "ZOffset", 6)
  I[114].Rate = 0
  I[114].Parent = I[113]
  I[115] = Instance.new("ParticleEmitter"); I[115].Name = "Burst"
  I[115]:SetAttribute("SimPath", "Swap.A.Burst")
  soft(I[115], "Brightness", 8)
  soft(I[115], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[115], "Enabled", true)
  soft(I[115], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[115], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[115], "FlipbookBlendFrames", false)
  soft(I[115], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[115], "LightInfluence", 0)
  soft(I[115], "Rate", 0)
  soft(I[115], "Rotation", NumberRange.new(0, 360))
  soft(I[115], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.85, 0), NumberSequenceKeypoint.new(1, 7.125, 0)}))
  soft(I[115], "Speed", NumberRange.new(0, 0))
  I[115].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[115], "ZOffset", 3)
  I[115].Rate = 0
  I[115].Parent = I[113]
  I[116] = Instance.new("ParticleEmitter"); I[116].Name = "Dark"
  I[116]:SetAttribute("SimPath", "Swap.A.Dark")
  soft(I[116], "Brightness", 3)
  soft(I[116], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[116], "Enabled", true)
  soft(I[116], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[116], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[116], "FlipbookBlendFrames", false)
  soft(I[116], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[116], "LightInfluence", 0)
  soft(I[116], "Rate", 0)
  soft(I[116], "Rotation", NumberRange.new(0, 360))
  soft(I[116], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.8, 0), NumberSequenceKeypoint.new(1, 8.075, 0)}))
  soft(I[116], "Speed", NumberRange.new(0, 0))
  I[116].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[116], "ZOffset", 0.5)
  I[116].Rate = 0
  I[116].Parent = I[113]
  I[117] = Instance.new("ParticleEmitter"); I[117].Name = "Bolt"
  I[117]:SetAttribute("SimPath", "Swap.A.Bolt")
  soft(I[117], "Brightness", 6)
  soft(I[117], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[117], "Enabled", true)
  soft(I[117], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[117], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[117], "FlipbookStartRandom", true)
  soft(I[117], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[117], "LightEmission", 1)
  soft(I[117], "LightInfluence", 0)
  soft(I[117], "Rate", 0)
  soft(I[117], "Rotation", NumberRange.new(0, 360))
  soft(I[117], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.325, 0.95), NumberSequenceKeypoint.new(1, 5.7, 1.425)}))
  soft(I[117], "Speed", NumberRange.new(0, 0))
  I[117].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[117], "ZOffset", 4)
  I[117].Rate = 0
  I[117].Parent = I[113]
  I[118] = Instance.new("ParticleEmitter"); I[118].Name = "Needles"
  I[118]:SetAttribute("SimPath", "Swap.Needles")
  soft(I[118], "Brightness", 4.5)
  soft(I[118], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[118], "Drag", 3.689)
  soft(I[118], "Enabled", true)
  soft(I[118], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[118], "LightEmission", 0.5)
  soft(I[118], "LightInfluence", 0)
  soft(I[118], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[118], "Rate", 0)
  soft(I[118], "Rotation", NumberRange.new(90, 90))
  soft(I[118], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[118], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.1875, 0.4275), NumberSequenceKeypoint.new(0.6, 0.8075, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[118], "Speed", NumberRange.new(29.4377, 57.4737))
  soft(I[118], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[118].Texture = tex(assets, "sim:spark_needle")
  soft(I[118], "ZOffset", 2)
  I[118].Rate = 0
  I[118].Parent = I[112]
  I[119] = Instance.new("ParticleEmitter"); I[119].Name = "Fire"
  I[119]:SetAttribute("SimPath", "Swap.Fire")
  soft(I[119], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[119], "Brightness", 7)
  soft(I[119], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[119], "Drag", 2.951)
  soft(I[119], "Enabled", true)
  soft(I[119], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[119], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[119], "FlipbookBlendFrames", false)
  soft(I[119], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[119], "LightInfluence", 0)
  soft(I[119], "Rate", 0)
  soft(I[119], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[119], "Rotation", NumberRange.new(0, 360))
  soft(I[119], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[119], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.76, 0), NumberSequenceKeypoint.new(0.3, 2.375, 0.665), NumberSequenceKeypoint.new(1, 0.57, 0)}))
  soft(I[119], "Speed", NumberRange.new(6.3081, 16.8216))
  I[119].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[119], "ZOffset", 1.5)
  I[119].Rate = 0
  I[119].Parent = I[112]
  I[120] = Instance.new("ParticleEmitter"); I[120].Name = "Smoke"
  I[120]:SetAttribute("SimPath", "Swap.Smoke")
  soft(I[120], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[120], "Brightness", 3)
  soft(I[120], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[120], "Drag", 2.213)
  soft(I[120], "Enabled", true)
  soft(I[120], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[120], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[120], "FlipbookBlendFrames", false)
  soft(I[120], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[120], "LightInfluence", 0.1)
  soft(I[120], "Rate", 0)
  soft(I[120], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[120], "Rotation", NumberRange.new(0, 360))
  soft(I[120], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[120], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.95, 0), NumberSequenceKeypoint.new(1, 3.0875, 0.7125)}))
  soft(I[120], "Speed", NumberRange.new(4.2054, 10.5135))
  I[120].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[120], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[120], "ZOffset", -1)
  I[120].Rate = 0
  I[120].Parent = I[112]
  I[121] = Instance.new("Part"); I[121].Name = "SwapSky"
  I[121]:SetAttribute("SimPath", "SwapSky")
  soft(I[121], "CFrame", CFrame.new(0, 2.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[121], "Size", Vector3.new(1, 1, 1))
  soft(I[121], "Transparency", 1)
  I[121].Anchored = true; I[121].CanCollide = false; I[121].CanQuery = false; I[121].CanTouch = false; I[121].CastShadow = false
  I[121].Parent = folder
  I[122] = Instance.new("Attachment"); I[122].Name = "A"
  I[122]:SetAttribute("SimPath", "SwapSky.A")
  soft(I[122], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[122].Parent = I[121]
  I[123] = Instance.new("ParticleEmitter"); I[123].Name = "Up"
  I[123]:SetAttribute("SimPath", "SwapSky.A.Up")
  soft(I[123], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[123], "Brightness", 4)
  soft(I[123], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[123], "Drag", 1.623)
  soft(I[123], "Enabled", true)
  soft(I[123], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[123], "LightEmission", 1)
  soft(I[123], "LightInfluence", 0)
  soft(I[123], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[123], "Rate", 0)
  soft(I[123], "Rotation", NumberRange.new(90, 90))
  soft(I[123], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.14, 0.4), NumberSequenceKeypoint.new(0.4, 0.7125, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[123], "Speed", NumberRange.new(23.8306, 51.8665))
  soft(I[123], "SpreadAngle", Vector2.new(40, 40))
  soft(I[123], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[123].Texture = tex(assets, "sim:spark_needle")
  soft(I[123], "ZOffset", 1)
  I[123].Rate = 0
  I[123].Parent = I[122]
  I[124] = Instance.new("ParticleEmitter"); I[124].Name = "Drops"
  I[124]:SetAttribute("SimPath", "SwapSky.A.Drops")
  soft(I[124], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[124], "Brightness", 9)
  soft(I[124], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[124], "Drag", 0.738)
  soft(I[124], "Enabled", true)
  soft(I[124], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[124], "LightEmission", 1)
  soft(I[124], "LightInfluence", 0)
  soft(I[124], "Rate", 0)
  soft(I[124], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[124], "Speed", NumberRange.new(11.2144, 32.2413))
  soft(I[124], "SpreadAngle", Vector2.new(65, 65))
  I[124].Texture = tex(assets, "sim:glow_soft")
  I[124].Rate = 0
  I[124].Parent = I[122]
  I[125] = Instance.new("Part"); I[125].Name = "Floor"
  I[125]:SetAttribute("SimPath", "Floor")
  soft(I[125], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[125], "Size", Vector3.new(3.84, 0.1, 3.84))
  soft(I[125], "Transparency", 1)
  I[125].Anchored = true; I[125].CanCollide = false; I[125].CanQuery = false; I[125].CanTouch = false; I[125].CastShadow = false
  I[125].Parent = folder
  I[126] = Instance.new("Attachment"); I[126].Name = "A"
  I[126]:SetAttribute("SimPath", "Floor.A")
  soft(I[126], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[126].Parent = I[125]
  I[127] = Instance.new("ParticleEmitter"); I[127].Name = "Ring0"
  I[127]:SetAttribute("SimPath", "Floor.A.Ring0")
  soft(I[127], "Brightness", 5)
  soft(I[127], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[127], "Enabled", true)
  soft(I[127], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[127], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[127], "FlipbookBlendFrames", false)
  soft(I[127], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[127], "LightEmission", 0.2)
  soft(I[127], "LightInfluence", 0)
  soft(I[127], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[127], "Rate", 0)
  soft(I[127], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.2, 0), NumberSequenceKeypoint.new(1, 16, 0)}))
  soft(I[127], "Speed", NumberRange.new(0.0074, 0.0074))
  I[127].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[127], "ZOffset", 0.3)
  I[127].Rate = 0
  I[127].Parent = I[126]
  I[128] = Instance.new("ParticleEmitter"); I[128].Name = "Ring1"
  I[128]:SetAttribute("SimPath", "Floor.A.Ring1")
  soft(I[128], "Brightness", 5)
  soft(I[128], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[128], "Enabled", true)
  soft(I[128], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[128], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[128], "FlipbookBlendFrames", false)
  soft(I[128], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[128], "LightEmission", 0.2)
  soft(I[128], "LightInfluence", 0)
  soft(I[128], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[128], "Rate", 0)
  soft(I[128], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.2, 0), NumberSequenceKeypoint.new(1, 12.48, 0)}))
  soft(I[128], "Speed", NumberRange.new(0.0074, 0.0074))
  I[128].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[128], "ZOffset", 0.25)
  I[128].Rate = 0
  I[128].Parent = I[126]
  I[129] = Instance.new("ParticleEmitter"); I[129].Name = "Ring2"
  I[129]:SetAttribute("SimPath", "Floor.A.Ring2")
  soft(I[129], "Brightness", 5)
  soft(I[129], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[129], "Enabled", true)
  soft(I[129], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[129], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[129], "FlipbookBlendFrames", false)
  soft(I[129], "Lifetime", NumberRange.new(0.93, 0.93))
  soft(I[129], "LightEmission", 0.2)
  soft(I[129], "LightInfluence", 0)
  soft(I[129], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[129], "Rate", 0)
  soft(I[129], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.2, 0), NumberSequenceKeypoint.new(1, 8.96, 0)}))
  soft(I[129], "Speed", NumberRange.new(0.0074, 0.0074))
  I[129].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[129], "ZOffset", 0.2)
  I[129].Rate = 0
  I[129].Parent = I[126]
  I[130] = Instance.new("ParticleEmitter"); I[130].Name = "Race"
  I[130]:SetAttribute("SimPath", "Floor.Race")
  soft(I[130], "Brightness", 4)
  soft(I[130], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[130], "Drag", 3.689)
  soft(I[130], "Enabled", true)
  soft(I[130], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[130], "LightEmission", 0.6)
  soft(I[130], "LightInfluence", 0)
  soft(I[130], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[130], "Rate", 0)
  soft(I[130], "Rotation", NumberRange.new(90, 90))
  soft(I[130], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[130], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[130], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.048, 0.768), NumberSequenceKeypoint.new(0.5, 1.536, 0.512), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[130], "Speed", NumberRange.new(28.3311, 62.3283))
  soft(I[130], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[130].Texture = tex(assets, "sim:spark_needle")
  I[130].Rate = 0
  I[130].Parent = I[125]
  I[131] = Instance.new("Part"); I[131].Name = "FloorDust"
  I[131]:SetAttribute("SimPath", "FloorDust")
  soft(I[131], "CFrame", CFrame.new(0, 2.78, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[131], "Size", Vector3.new(5.12, 0.5, 5.12))
  soft(I[131], "Transparency", 1)
  I[131].Anchored = true; I[131].CanCollide = false; I[131].CanQuery = false; I[131].CanTouch = false; I[131].CastShadow = false
  I[131].Parent = folder
  I[132] = Instance.new("ParticleEmitter"); I[132].Name = "Puffs"
  I[132]:SetAttribute("SimPath", "FloorDust.Puffs")
  soft(I[132], "Brightness", 4)
  soft(I[132], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[132], "Drag", 2.213)
  soft(I[132], "Enabled", true)
  soft(I[132], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[132], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[132], "FlipbookBlendFrames", false)
  soft(I[132], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[132], "LightInfluence", 0.2)
  soft(I[132], "Rate", 0)
  soft(I[132], "Rotation", NumberRange.new(0, 360))
  soft(I[132], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[132], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[132], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.896, 0.256), NumberSequenceKeypoint.new(1, 2.432, 0.512)}))
  soft(I[132], "Speed", NumberRange.new(13.2212, 26.4423))
  I[132].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[132], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[132].Rate = 0
  I[132].Parent = I[131]
  I[133] = meshPart(assets, "sim:dome"); I[133].Name = "FloorDome"
  I[133]:SetAttribute("SimPath", "FloorDome")
  soft(I[133], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[133], "Size", Vector3.new(2, 1, 2))
  soft(I[133], "Color", Color3.new(1, 1, 1))
  soft(I[133], "Material", Enum.Material.SmoothPlastic)
  soft(I[133], "Transparency", 1)
  pcall(function() I[133].DoubleSided = true end)
  I[133].Anchored = true; I[133].CanCollide = false; I[133].CanQuery = false; I[133].CanTouch = false; I[133].CastShadow = false
  I[133].Parent = folder
  I[134] = Instance.new("SurfaceAppearance"); I[134].Name = "Look"
  I[134]:SetAttribute("SimPath", "FloorDome.Look")
  soft(I[134], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[134], "Color", Color3.new(1, 0.62, 0.12))
  I[134].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[134], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[134], "EmissiveStrength", 2.5)
  soft(I[134], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[134].Parent = I[133]
  I[135] = meshPart(assets, "sim:dome"); I[135].Name = "FloorShell"
  I[135]:SetAttribute("SimPath", "FloorShell")
  soft(I[135], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[135], "Size", Vector3.new(2, 1, 2))
  soft(I[135], "Color", Color3.new(0.75, 0.2, 0.01))
  soft(I[135], "Material", Enum.Material.Neon)
  soft(I[135], "Transparency", 1)
  pcall(function() I[135].DoubleSided = true end)
  I[135].Anchored = true; I[135].CanCollide = false; I[135].CanQuery = false; I[135].CanTouch = false; I[135].CastShadow = false
  I[135].Parent = folder
  I[136] = meshPart(assets, "sim:plane"); I[136].Name = "ScarCrack0"
  I[136]:SetAttribute("SimPath", "ScarCrack0")
  soft(I[136], "CFrame", CFrame.new(0, 0.24, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[136], "Size", Vector3.new(5.5, 0.05, 5.5))
  soft(I[136], "Color", Color3.new(1, 1, 1))
  soft(I[136], "Material", Enum.Material.SmoothPlastic)
  soft(I[136], "Transparency", 1)
  pcall(function() I[136].DoubleSided = true end)
  I[136].Anchored = true; I[136].CanCollide = false; I[136].CanQuery = false; I[136].CanTouch = false; I[136].CastShadow = false
  I[136].Parent = folder
  I[137] = Instance.new("SurfaceAppearance"); I[137].Name = "Look"
  I[137]:SetAttribute("SimPath", "ScarCrack0.Look")
  soft(I[137], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[137], "Color", Color3.new(1, 0.33, 0.03))
  I[137].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[137], tex(assets, "sim:crack_glow__em"))
  soft(I[137], "EmissiveStrength", 3.5)
  soft(I[137], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[137].Parent = I[136]
  I[138] = meshPart(assets, "sim:plane"); I[138].Name = "ScarCrack1"
  I[138]:SetAttribute("SimPath", "ScarCrack1")
  soft(I[138], "CFrame", CFrame.new(0, 0.26, 0, 0.225, 0, 0.9744, 0, 1, 0, -0.9744, 0, 0.225))
  soft(I[138], "Size", Vector3.new(3.96, 0.05, 3.96))
  soft(I[138], "Color", Color3.new(1, 1, 1))
  soft(I[138], "Material", Enum.Material.SmoothPlastic)
  soft(I[138], "Transparency", 1)
  pcall(function() I[138].DoubleSided = true end)
  I[138].Anchored = true; I[138].CanCollide = false; I[138].CanQuery = false; I[138].CanTouch = false; I[138].CastShadow = false
  I[138].Parent = folder
  I[139] = Instance.new("SurfaceAppearance"); I[139].Name = "Look"
  I[139]:SetAttribute("SimPath", "ScarCrack1.Look")
  soft(I[139], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[139], "Color", Color3.new(1, 0.33, 0.03))
  I[139].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[139], tex(assets, "sim:crack_glow__em"))
  soft(I[139], "EmissiveStrength", 3.5)
  soft(I[139], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[139].Parent = I[138]
  I[140] = meshPart(assets, "sim:plane"); I[140].Name = "ScarCrack2"
  I[140]:SetAttribute("SimPath", "ScarCrack2")
  soft(I[140], "CFrame", CFrame.new(0, 0.28, 0, -0.8988, 0, 0.4384, 0, 1, 0, -0.4384, 0, -0.8988))
  soft(I[140], "Size", Vector3.new(2.75, 0.05, 2.75))
  soft(I[140], "Color", Color3.new(1, 1, 1))
  soft(I[140], "Material", Enum.Material.SmoothPlastic)
  soft(I[140], "Transparency", 1)
  pcall(function() I[140].DoubleSided = true end)
  I[140].Anchored = true; I[140].CanCollide = false; I[140].CanQuery = false; I[140].CanTouch = false; I[140].CastShadow = false
  I[140].Parent = folder
  I[141] = Instance.new("SurfaceAppearance"); I[141].Name = "Look"
  I[141]:SetAttribute("SimPath", "ScarCrack2.Look")
  soft(I[141], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[141], "Color", Color3.new(1, 0.62, 0.12))
  I[141].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[141], tex(assets, "sim:crack_glow__em"))
  soft(I[141], "EmissiveStrength", 4)
  soft(I[141], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[141].Parent = I[140]
  I[142] = meshPart(assets, "sim:plane"); I[142].Name = "ScarCrack3"
  I[142]:SetAttribute("SimPath", "ScarCrack3")
  soft(I[142], "CFrame", CFrame.new(0, 0.31, 0, -0.6293, 0, -0.7771, 0, 1, 0, 0.7771, 0, -0.6293))
  soft(I[142], "Size", Vector3.new(5.225, 0.05, 5.225))
  soft(I[142], "Color", Color3.new(1, 1, 1))
  soft(I[142], "Material", Enum.Material.SmoothPlastic)
  soft(I[142], "Transparency", 1)
  pcall(function() I[142].DoubleSided = true end)
  I[142].Anchored = true; I[142].CanCollide = false; I[142].CanQuery = false; I[142].CanTouch = false; I[142].CastShadow = false
  I[142].Parent = folder
  I[143] = Instance.new("SurfaceAppearance"); I[143].Name = "Look"
  I[143]:SetAttribute("SimPath", "ScarCrack3.Look")
  soft(I[143], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[143], "Color", Color3.new(1, 0.33, 0.03))
  I[143].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[143], tex(assets, "sim:glow_falloff__em"))
  soft(I[143], "EmissiveStrength", 1.6)
  soft(I[143], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[143].Parent = I[142]
  I[144] = meshPart(assets, "sim:crater_rim"); I[144].Name = "ScarRim"
  I[144]:SetAttribute("SimPath", "ScarRim")
  soft(I[144], "CFrame", CFrame.new(0.025, 0, -0.0272, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907))
  soft(I[144], "Size", Vector3.new(4.5317, 0.05, 4.7079))
  soft(I[144], "Color", Color3.new(1, 1, 1))
  soft(I[144], "Material", Enum.Material.SmoothPlastic)
  soft(I[144], "Transparency", 1)
  pcall(function() I[144].DoubleSided = true end)
  I[144].Anchored = true; I[144].CanCollide = false; I[144].CanQuery = false; I[144].CanTouch = false; I[144].CastShadow = false
  I[144].Parent = folder
  I[145] = Instance.new("SurfaceAppearance"); I[145].Name = "Look"
  I[145]:SetAttribute("SimPath", "ScarRim.Look")
  soft(I[145], "Color", Color3.new(0.5, 0.44, 0.4))
  I[145].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[145], tex(assets, "sim:stone_cel__em"))
  soft(I[145], "EmissiveStrength", 0.3)
  soft(I[145], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[145].Parent = I[144]
  I[146] = meshPart(assets, "sim:rock_4"); I[146].Name = "ScarChip0"
  I[146]:SetAttribute("SimPath", "ScarChip0")
  soft(I[146], "CFrame", CFrame.new(-0.4762, 1.0376, -0.414, -0.8149, 0, 0.5797, 0.2353, 0.9139, 0.3307, -0.5298, 0.4059, -0.7447))
  soft(I[146], "Size", Vector3.new(0.678, 0.5851, 0.5582))
  soft(I[146], "Color", Color3.new(1, 1, 1))
  soft(I[146], "Material", Enum.Material.SmoothPlastic)
  soft(I[146], "Transparency", 1)
  pcall(function() I[146].DoubleSided = true end)
  I[146].Anchored = true; I[146].CanCollide = false; I[146].CanQuery = false; I[146].CanTouch = false; I[146].CastShadow = false
  I[146].Parent = folder
  I[147] = Instance.new("SurfaceAppearance"); I[147].Name = "Look"
  I[147]:SetAttribute("SimPath", "ScarChip0.Look")
  soft(I[147], "Color", Color3.new(0.5397, 0.462, 0.4165))
  I[147].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[147], tex(assets, "sim:stone_cel__em"))
  soft(I[147], "EmissiveStrength", 0.25)
  soft(I[147], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[147].Parent = I[146]
  I[148] = Instance.new("ParticleEmitter"); I[148].Name = "Tail"
  I[148]:SetAttribute("SimPath", "ScarChip0.Tail")
  soft(I[148], "Brightness", 8)
  soft(I[148], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[148], "Enabled", true)
  soft(I[148], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[148], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[148], "FlipbookBlendFrames", false)
  soft(I[148], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[148], "LightEmission", 0.3)
  soft(I[148], "LightInfluence", 0)
  soft(I[148], "Rate", 0)
  soft(I[148], "Rotation", NumberRange.new(0, 360))
  soft(I[148], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5958, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[148], "Speed", NumberRange.new(0, 0))
  I[148].Texture = tex(assets, "sim:fire_cel_4x4")
  I[148].Rate = 0
  I[148].Parent = I[146]
  I[149] = meshPart(assets, "sim:rock_0"); I[149].Name = "ScarChip1"
  I[149]:SetAttribute("SimPath", "ScarChip1")
  soft(I[149], "CFrame", CFrame.new(0.3605, 0.9161, -0.2282, -0.1135, 0, -0.9935, 0.7112, -0.6983, -0.0813, -0.6938, -0.7158, 0.0793))
  soft(I[149], "Size", Vector3.new(1.3779, 1.0899, 1.2925))
  soft(I[149], "Color", Color3.new(1, 1, 1))
  soft(I[149], "Material", Enum.Material.SmoothPlastic)
  soft(I[149], "Transparency", 1)
  pcall(function() I[149].DoubleSided = true end)
  I[149].Anchored = true; I[149].CanCollide = false; I[149].CanQuery = false; I[149].CanTouch = false; I[149].CastShadow = false
  I[149].Parent = folder
  I[150] = Instance.new("SurfaceAppearance"); I[150].Name = "Look"
  I[150]:SetAttribute("SimPath", "ScarChip1.Look")
  soft(I[150], "Color", Color3.new(0.5318, 0.4708, 0.3487))
  I[150].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[150], tex(assets, "sim:stone_cel__em"))
  soft(I[150], "EmissiveStrength", 0.25)
  soft(I[150], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[150].Parent = I[149]
  I[151] = meshPart(assets, "sim:rock_1"); I[151].Name = "ScarChip2"
  I[151]:SetAttribute("SimPath", "ScarChip2")
  soft(I[151], "CFrame", CFrame.new(-0.2397, 1.3453, 0.0868, 0.5778, 0, -0.8162, 0.55, 0.7389, 0.3894, 0.603, -0.6739, 0.4269))
  soft(I[151], "Size", Vector3.new(1.2877, 0.6241, 0.7888))
  soft(I[151], "Color", Color3.new(1, 1, 1))
  soft(I[151], "Material", Enum.Material.SmoothPlastic)
  soft(I[151], "Transparency", 1)
  pcall(function() I[151].DoubleSided = true end)
  I[151].Anchored = true; I[151].CanCollide = false; I[151].CanQuery = false; I[151].CanTouch = false; I[151].CastShadow = false
  I[151].Parent = folder
  I[152] = Instance.new("SurfaceAppearance"); I[152].Name = "Look"
  I[152]:SetAttribute("SimPath", "ScarChip2.Look")
  soft(I[152], "Color", Color3.new(0.4885, 0.4195, 0.3999))
  I[152].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[152], tex(assets, "sim:stone_cel__em"))
  soft(I[152], "EmissiveStrength", 0.25)
  soft(I[152], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[152].Parent = I[151]
  I[153] = Instance.new("ParticleEmitter"); I[153].Name = "Tail"
  I[153]:SetAttribute("SimPath", "ScarChip2.Tail")
  soft(I[153], "Brightness", 8)
  soft(I[153], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[153], "Enabled", true)
  soft(I[153], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[153], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[153], "FlipbookBlendFrames", false)
  soft(I[153], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[153], "LightEmission", 0.3)
  soft(I[153], "LightInfluence", 0)
  soft(I[153], "Rate", 0)
  soft(I[153], "Rotation", NumberRange.new(0, 360))
  soft(I[153], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5958, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[153], "Speed", NumberRange.new(0, 0))
  I[153].Texture = tex(assets, "sim:fire_cel_4x4")
  I[153].Rate = 0
  I[153].Parent = I[151]
  I[154] = meshPart(assets, "sim:rock_2"); I[154].Name = "ScarChip3"
  I[154]:SetAttribute("SimPath", "ScarChip3")
  soft(I[154], "CFrame", CFrame.new(-0.0345, 1.0057, 0.5967, -0.8536, 0, 0.5209, 0.4908, 0.3353, 0.8042, -0.1747, 0.9421, -0.2863))
  soft(I[154], "Size", Vector3.new(0.8376, 1.076, 1.1837))
  soft(I[154], "Color", Color3.new(1, 1, 1))
  soft(I[154], "Material", Enum.Material.SmoothPlastic)
  soft(I[154], "Transparency", 1)
  pcall(function() I[154].DoubleSided = true end)
  I[154].Anchored = true; I[154].CanCollide = false; I[154].CanQuery = false; I[154].CanTouch = false; I[154].CastShadow = false
  I[154].Parent = folder
  I[155] = Instance.new("SurfaceAppearance"); I[155].Name = "Look"
  I[155]:SetAttribute("SimPath", "ScarChip3.Look")
  soft(I[155], "Color", Color3.new(0.4503, 0.4436, 0.3676))
  I[155].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[155], tex(assets, "sim:stone_cel__em"))
  soft(I[155], "EmissiveStrength", 0.25)
  soft(I[155], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[155].Parent = I[154]
  I[156] = meshPart(assets, "sim:rock_3"); I[156].Name = "ScarChip4"
  I[156]:SetAttribute("SimPath", "ScarChip4")
  soft(I[156], "CFrame", CFrame.new(0.1385, 0.9425, -0.2027, -0.967, 0, 0.2547, 0.2287, 0.4397, 0.8685, -0.112, 0.8981, -0.4252))
  soft(I[156], "Size", Vector3.new(1.723, 0.5851, 1.5715))
  soft(I[156], "Color", Color3.new(1, 1, 1))
  soft(I[156], "Material", Enum.Material.SmoothPlastic)
  soft(I[156], "Transparency", 1)
  pcall(function() I[156].DoubleSided = true end)
  I[156].Anchored = true; I[156].CanCollide = false; I[156].CanQuery = false; I[156].CanTouch = false; I[156].CastShadow = false
  I[156].Parent = folder
  I[157] = Instance.new("SurfaceAppearance"); I[157].Name = "Look"
  I[157]:SetAttribute("SimPath", "ScarChip4.Look")
  soft(I[157], "Color", Color3.new(0.4304, 0.4507, 0.4296))
  I[157].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[157], tex(assets, "sim:stone_cel__em"))
  soft(I[157], "EmissiveStrength", 0.25)
  soft(I[157], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[157].Parent = I[156]
  I[158] = Instance.new("ParticleEmitter"); I[158].Name = "Tail"
  I[158]:SetAttribute("SimPath", "ScarChip4.Tail")
  soft(I[158], "Brightness", 8)
  soft(I[158], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[158], "Enabled", true)
  soft(I[158], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[158], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[158], "FlipbookBlendFrames", false)
  soft(I[158], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[158], "LightEmission", 0.3)
  soft(I[158], "LightInfluence", 0)
  soft(I[158], "Rate", 0)
  soft(I[158], "Rotation", NumberRange.new(0, 360))
  soft(I[158], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5958, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[158], "Speed", NumberRange.new(0, 0))
  I[158].Texture = tex(assets, "sim:fire_cel_4x4")
  I[158].Rate = 0
  I[158].Parent = I[156]
  I[159] = meshPart(assets, "sim:rock_4"); I[159].Name = "ScarChip5"
  I[159]:SetAttribute("SimPath", "ScarChip5")
  soft(I[159], "CFrame", CFrame.new(0.1446, 1.2908, -0.2479, -0.939, 0, 0.3438, 0.3208, 0.3598, 0.8761, -0.1237, 0.933, -0.3379))
  soft(I[159], "Size", Vector3.new(1.2632, 1.0901, 1.04))
  soft(I[159], "Color", Color3.new(1, 1, 1))
  soft(I[159], "Material", Enum.Material.SmoothPlastic)
  soft(I[159], "Transparency", 1)
  pcall(function() I[159].DoubleSided = true end)
  I[159].Anchored = true; I[159].CanCollide = false; I[159].CanQuery = false; I[159].CanTouch = false; I[159].CastShadow = false
  I[159].Parent = folder
  I[160] = Instance.new("SurfaceAppearance"); I[160].Name = "Look"
  I[160]:SetAttribute("SimPath", "ScarChip5.Look")
  soft(I[160], "Color", Color3.new(0.4421, 0.416, 0.4362))
  I[160].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[160], tex(assets, "sim:stone_cel__em"))
  soft(I[160], "EmissiveStrength", 0.25)
  soft(I[160], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[160].Parent = I[159]
  I[161] = meshPart(assets, "sim:rock_0"); I[161].Name = "ScarChip6"
  I[161]:SetAttribute("SimPath", "ScarChip6")
  soft(I[161], "CFrame", CFrame.new(-0.0913, 0.9248, -0.5288, 0.4891, 0, 0.8723, 0.2969, 0.9403, -0.1664, -0.8202, 0.3403, 0.4599))
  soft(I[161], "Size", Vector3.new(1.5515, 1.2272, 1.4553))
  soft(I[161], "Color", Color3.new(1, 1, 1))
  soft(I[161], "Material", Enum.Material.SmoothPlastic)
  soft(I[161], "Transparency", 1)
  pcall(function() I[161].DoubleSided = true end)
  I[161].Anchored = true; I[161].CanCollide = false; I[161].CanQuery = false; I[161].CanTouch = false; I[161].CastShadow = false
  I[161].Parent = folder
  I[162] = Instance.new("SurfaceAppearance"); I[162].Name = "Look"
  I[162]:SetAttribute("SimPath", "ScarChip6.Look")
  soft(I[162], "Color", Color3.new(0.5096, 0.3905, 0.3441))
  I[162].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[162], tex(assets, "sim:stone_cel__em"))
  soft(I[162], "EmissiveStrength", 0.25)
  soft(I[162], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[162].Parent = I[161]
  I[163] = Instance.new("ParticleEmitter"); I[163].Name = "Tail"
  I[163]:SetAttribute("SimPath", "ScarChip6.Tail")
  soft(I[163], "Brightness", 8)
  soft(I[163], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[163], "Enabled", true)
  soft(I[163], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[163], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[163], "FlipbookBlendFrames", false)
  soft(I[163], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[163], "LightEmission", 0.3)
  soft(I[163], "LightInfluence", 0)
  soft(I[163], "Rate", 0)
  soft(I[163], "Rotation", NumberRange.new(0, 360))
  soft(I[163], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5958, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[163], "Speed", NumberRange.new(0, 0))
  I[163].Texture = tex(assets, "sim:fire_cel_4x4")
  I[163].Rate = 0
  I[163].Parent = I[161]
  I[164] = meshPart(assets, "sim:rock_1"); I[164].Name = "ScarChip7"
  I[164]:SetAttribute("SimPath", "ScarChip7")
  soft(I[164], "CFrame", CFrame.new(-0.3098, 1.0464, -0.5558, 0.0089, 0, 1, 0.475, -0.88, -0.0042, 0.8799, 0.475, -0.0078))
  soft(I[164], "Size", Vector3.new(1.2082, 0.5855, 0.7401))
  soft(I[164], "Color", Color3.new(1, 1, 1))
  soft(I[164], "Material", Enum.Material.SmoothPlastic)
  soft(I[164], "Transparency", 1)
  pcall(function() I[164].DoubleSided = true end)
  I[164].Anchored = true; I[164].CanCollide = false; I[164].CanQuery = false; I[164].CanTouch = false; I[164].CastShadow = false
  I[164].Parent = folder
  I[165] = Instance.new("SurfaceAppearance"); I[165].Name = "Look"
  I[165]:SetAttribute("SimPath", "ScarChip7.Look")
  soft(I[165], "Color", Color3.new(0.5362, 0.4654, 0.3899))
  I[165].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[165], tex(assets, "sim:stone_cel__em"))
  soft(I[165], "EmissiveStrength", 0.25)
  soft(I[165], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[165].Parent = I[164]
  I[166] = meshPart(assets, "sim:rock_2"); I[166].Name = "ScarChip8"
  I[166]:SetAttribute("SimPath", "ScarChip8")
  soft(I[166], "CFrame", CFrame.new(0.0784, 1.3943, -0.1164, -0.5674, 0, -0.8234, 0.48, 0.8125, -0.3308, 0.6691, -0.5829, -0.461))
  soft(I[166], "Size", Vector3.new(1.1324, 1.4547, 1.6002))
  soft(I[166], "Color", Color3.new(1, 1, 1))
  soft(I[166], "Material", Enum.Material.SmoothPlastic)
  soft(I[166], "Transparency", 1)
  pcall(function() I[166].DoubleSided = true end)
  I[166].Anchored = true; I[166].CanCollide = false; I[166].CanQuery = false; I[166].CanTouch = false; I[166].CastShadow = false
  I[166].Parent = folder
  I[167] = Instance.new("SurfaceAppearance"); I[167].Name = "Look"
  I[167]:SetAttribute("SimPath", "ScarChip8.Look")
  soft(I[167], "Color", Color3.new(0.5239, 0.4559, 0.3894))
  I[167].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[167], tex(assets, "sim:stone_cel__em"))
  soft(I[167], "EmissiveStrength", 0.25)
  soft(I[167], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[167].Parent = I[166]
  I[168] = Instance.new("ParticleEmitter"); I[168].Name = "Tail"
  I[168]:SetAttribute("SimPath", "ScarChip8.Tail")
  soft(I[168], "Brightness", 8)
  soft(I[168], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[168], "Enabled", true)
  soft(I[168], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[168], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[168], "FlipbookBlendFrames", false)
  soft(I[168], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[168], "LightEmission", 0.3)
  soft(I[168], "LightInfluence", 0)
  soft(I[168], "Rate", 0)
  soft(I[168], "Rotation", NumberRange.new(0, 360))
  soft(I[168], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5958, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[168], "Speed", NumberRange.new(0, 0))
  I[168].Texture = tex(assets, "sim:fire_cel_4x4")
  I[168].Rate = 0
  I[168].Parent = I[166]
  I[169] = meshPart(assets, "sim:rock_3"); I[169].Name = "ScarChip9"
  I[169]:SetAttribute("SimPath", "ScarChip9")
  soft(I[169], "CFrame", CFrame.new(0.3778, 1.1168, 0.1857, -0.1147, 0, 0.9934, -0.9141, -0.3916, -0.1056, 0.389, -0.9201, 0.0449))
  soft(I[169], "Size", Vector3.new(1.5662, 0.5319, 1.4286))
  soft(I[169], "Color", Color3.new(1, 1, 1))
  soft(I[169], "Material", Enum.Material.SmoothPlastic)
  soft(I[169], "Transparency", 1)
  pcall(function() I[169].DoubleSided = true end)
  I[169].Anchored = true; I[169].CanCollide = false; I[169].CanQuery = false; I[169].CanTouch = false; I[169].CastShadow = false
  I[169].Parent = folder
  I[170] = Instance.new("SurfaceAppearance"); I[170].Name = "Look"
  I[170]:SetAttribute("SimPath", "ScarChip9.Look")
  soft(I[170], "Color", Color3.new(0.5403, 0.4792, 0.3474))
  I[170].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[170], tex(assets, "sim:stone_cel__em"))
  soft(I[170], "EmissiveStrength", 0.25)
  soft(I[170], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[170].Parent = I[169]
  I[171] = meshPart(assets, "sim:rock_4"); I[171].Name = "ScarChip10"
  I[171]:SetAttribute("SimPath", "ScarChip10")
  soft(I[171], "CFrame", CFrame.new(-0.3993, 1.1811, 0.083, 0.898, 0, -0.44, 0.4399, -0.022, 0.8978, -0.0097, -0.9998, -0.0198))
  soft(I[171], "Size", Vector3.new(0.5327, 0.4597, 0.4386))
  soft(I[171], "Color", Color3.new(1, 1, 1))
  soft(I[171], "Material", Enum.Material.SmoothPlastic)
  soft(I[171], "Transparency", 1)
  pcall(function() I[171].DoubleSided = true end)
  I[171].Anchored = true; I[171].CanCollide = false; I[171].CanQuery = false; I[171].CanTouch = false; I[171].CastShadow = false
  I[171].Parent = folder
  I[172] = Instance.new("SurfaceAppearance"); I[172].Name = "Look"
  I[172]:SetAttribute("SimPath", "ScarChip10.Look")
  soft(I[172], "Color", Color3.new(0.4523, 0.3744, 0.4322))
  I[172].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[172], tex(assets, "sim:stone_cel__em"))
  soft(I[172], "EmissiveStrength", 0.25)
  soft(I[172], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[172].Parent = I[171]
  I[173] = Instance.new("ParticleEmitter"); I[173].Name = "Tail"
  I[173]:SetAttribute("SimPath", "ScarChip10.Tail")
  soft(I[173], "Brightness", 8)
  soft(I[173], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[173], "Enabled", true)
  soft(I[173], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[173], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[173], "FlipbookBlendFrames", false)
  soft(I[173], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[173], "LightEmission", 0.3)
  soft(I[173], "LightInfluence", 0)
  soft(I[173], "Rate", 0)
  soft(I[173], "Rotation", NumberRange.new(0, 360))
  soft(I[173], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5958, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[173], "Speed", NumberRange.new(0, 0))
  I[173].Texture = tex(assets, "sim:fire_cel_4x4")
  I[173].Rate = 0
  I[173].Parent = I[171]
  I[174] = meshPart(assets, "sim:rock_0"); I[174].Name = "ScarChip11"
  I[174]:SetAttribute("SimPath", "ScarChip11")
  soft(I[174], "CFrame", CFrame.new(0.2058, 0.9984, 0.4701, -0.984, 0, 0.1781, -0.1761, 0.1476, -0.9732, -0.0263, -0.9891, -0.1452))
  soft(I[174], "Size", Vector3.new(0.7782, 0.6155, 0.7299))
  soft(I[174], "Color", Color3.new(1, 1, 1))
  soft(I[174], "Material", Enum.Material.SmoothPlastic)
  soft(I[174], "Transparency", 1)
  pcall(function() I[174].DoubleSided = true end)
  I[174].Anchored = true; I[174].CanCollide = false; I[174].CanQuery = false; I[174].CanTouch = false; I[174].CastShadow = false
  I[174].Parent = folder
  I[175] = Instance.new("SurfaceAppearance"); I[175].Name = "Look"
  I[175]:SetAttribute("SimPath", "ScarChip11.Look")
  soft(I[175], "Color", Color3.new(0.4908, 0.3769, 0.3434))
  I[175].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[175], tex(assets, "sim:stone_cel__em"))
  soft(I[175], "EmissiveStrength", 0.25)
  soft(I[175], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[175].Parent = I[174]
  I[176] = meshPart(assets, "sim:rock_1"); I[176].Name = "ScarChip12"
  I[176]:SetAttribute("SimPath", "ScarChip12")
  soft(I[176], "CFrame", CFrame.new(0.4052, 1.2965, -0.4978, -0.7339, 0, 0.6792, -0.1828, -0.9631, -0.1976, 0.6542, -0.2692, 0.7068))
  soft(I[176], "Size", Vector3.new(0.6762, 0.3277, 0.4142))
  soft(I[176], "Color", Color3.new(1, 1, 1))
  soft(I[176], "Material", Enum.Material.SmoothPlastic)
  soft(I[176], "Transparency", 1)
  pcall(function() I[176].DoubleSided = true end)
  I[176].Anchored = true; I[176].CanCollide = false; I[176].CanQuery = false; I[176].CanTouch = false; I[176].CastShadow = false
  I[176].Parent = folder
  I[177] = Instance.new("SurfaceAppearance"); I[177].Name = "Look"
  I[177]:SetAttribute("SimPath", "ScarChip12.Look")
  soft(I[177], "Color", Color3.new(0.5234, 0.4082, 0.3634))
  I[177].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[177], tex(assets, "sim:stone_cel__em"))
  soft(I[177], "EmissiveStrength", 0.25)
  soft(I[177], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[177].Parent = I[176]
  I[178] = Instance.new("ParticleEmitter"); I[178].Name = "Tail"
  I[178]:SetAttribute("SimPath", "ScarChip12.Tail")
  soft(I[178], "Brightness", 8)
  soft(I[178], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[178], "Enabled", true)
  soft(I[178], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[178], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[178], "FlipbookBlendFrames", false)
  soft(I[178], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[178], "LightEmission", 0.3)
  soft(I[178], "LightInfluence", 0)
  soft(I[178], "Rate", 0)
  soft(I[178], "Rotation", NumberRange.new(0, 360))
  soft(I[178], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5958, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[178], "Speed", NumberRange.new(0, 0))
  I[178].Texture = tex(assets, "sim:fire_cel_4x4")
  I[178].Rate = 0
  I[178].Parent = I[176]
  I[179] = meshPart(assets, "sim:rock_2"); I[179].Name = "ScarChip13"
  I[179]:SetAttribute("SimPath", "ScarChip13")
  soft(I[179], "CFrame", CFrame.new(0.3319, 0.8402, 0.4576, -0.3228, 0, 0.9465, 0.8922, 0.3337, 0.3043, -0.3158, 0.9427, -0.1077))
  soft(I[179], "Size", Vector3.new(1.0798, 1.3871, 1.5259))
  soft(I[179], "Color", Color3.new(1, 1, 1))
  soft(I[179], "Material", Enum.Material.SmoothPlastic)
  soft(I[179], "Transparency", 1)
  pcall(function() I[179].DoubleSided = true end)
  I[179].Anchored = true; I[179].CanCollide = false; I[179].CanQuery = false; I[179].CanTouch = false; I[179].CastShadow = false
  I[179].Parent = folder
  I[180] = Instance.new("SurfaceAppearance"); I[180].Name = "Look"
  I[180]:SetAttribute("SimPath", "ScarChip13.Look")
  soft(I[180], "Color", Color3.new(0.5296, 0.4205, 0.4198))
  I[180].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[180], tex(assets, "sim:stone_cel__em"))
  soft(I[180], "EmissiveStrength", 0.25)
  soft(I[180], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[180].Parent = I[179]
  I[181] = Instance.new("Part"); I[181].Name = "ScarFlame0"
  I[181]:SetAttribute("SimPath", "ScarFlame0")
  soft(I[181], "CFrame", CFrame.new(0, 1.5125, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[181], "Size", Vector3.new(6.6, 0.3, 6.6))
  soft(I[181], "Transparency", 1)
  I[181].Anchored = true; I[181].CanCollide = false; I[181].CanQuery = false; I[181].CanTouch = false; I[181].CastShadow = false
  I[181].Parent = folder
  I[182] = Instance.new("ParticleEmitter"); I[182].Name = "Fire"
  I[182]:SetAttribute("SimPath", "ScarFlame0.Fire")
  soft(I[182], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[182], "Brightness", 5)
  soft(I[182], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[182], "Enabled", true)
  soft(I[182], "Lifetime", NumberRange.new(0.33, 0.72))
  soft(I[182], "LightEmission", 0.3)
  soft(I[182], "LightInfluence", 0)
  soft(I[182], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[182], "Rate", 0)
  soft(I[182], "Rotation", NumberRange.new(-14, 14))
  soft(I[182], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[182], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[182], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4125, 0), NumberSequenceKeypoint.new(0.3, 1.375, 0.3438), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[182], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[182], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[182].Texture = tex(assets, "sim:flame_tongue")
  soft(I[182], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[182], "ZOffset", 1)
  I[182].Rate = 0
  I[182].Parent = I[181]
  I[183] = Instance.new("Part"); I[183].Name = "ScarFlame1"
  I[183]:SetAttribute("SimPath", "ScarFlame1")
  soft(I[183], "CFrame", CFrame.new(0, 0.9075, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[183], "Size", Vector3.new(4.4, 0.3, 4.4))
  soft(I[183], "Transparency", 1)
  I[183].Anchored = true; I[183].CanCollide = false; I[183].CanQuery = false; I[183].CanTouch = false; I[183].CastShadow = false
  I[183].Parent = folder
  I[184] = Instance.new("ParticleEmitter"); I[184].Name = "Fire"
  I[184]:SetAttribute("SimPath", "ScarFlame1.Fire")
  soft(I[184], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[184], "Brightness", 5)
  soft(I[184], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[184], "Enabled", true)
  soft(I[184], "Lifetime", NumberRange.new(0.33, 0.72))
  soft(I[184], "LightEmission", 0.3)
  soft(I[184], "LightInfluence", 0)
  soft(I[184], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[184], "Rate", 0)
  soft(I[184], "Rotation", NumberRange.new(-14, 14))
  soft(I[184], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[184], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[184], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2475, 0), NumberSequenceKeypoint.new(0.3, 0.825, 0.2063), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[184], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[184], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[184].Texture = tex(assets, "sim:flame_tongue")
  soft(I[184], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[184], "ZOffset", 1)
  I[184].Rate = 0
  I[184].Parent = I[183]
  I[185] = Instance.new("Part"); I[185].Name = "ScarEmbers"
  I[185]:SetAttribute("SimPath", "ScarEmbers")
  soft(I[185], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[185], "Size", Vector3.new(8.8, 0.4, 8.8))
  soft(I[185], "Transparency", 1)
  I[185].Anchored = true; I[185].CanCollide = false; I[185].CanQuery = false; I[185].CanTouch = false; I[185].CastShadow = false
  I[185].Parent = folder
  I[186] = Instance.new("ParticleEmitter"); I[186].Name = "Up"
  I[186]:SetAttribute("SimPath", "ScarEmbers.Up")
  soft(I[186], "Acceleration", Vector3.new(0, 2.091, 0))
  soft(I[186], "Brightness", 8)
  soft(I[186], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[186], "Drag", 0.738)
  soft(I[186], "Enabled", true)
  soft(I[186], "Lifetime", NumberRange.new(0.9, 1.95))
  soft(I[186], "LightEmission", 1)
  soft(I[186], "LightInfluence", 0)
  soft(I[186], "Rate", 0)
  soft(I[186], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[186], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.225, 0.09), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[186], "Speed", NumberRange.new(2.2134, 6.6401))
  I[186].Texture = tex(assets, "sim:glow_soft")
  I[186].Rate = 0
  I[186].Parent = I[185]
  I[187] = Instance.new("Part"); I[187].Name = "Pillar0"
  I[187]:SetAttribute("SimPath", "Pillar0")
  soft(I[187], "CFrame", CFrame.new(0, 0.2, 0, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[187], "Size", Vector3.new(1, 1, 1))
  soft(I[187], "Transparency", 1)
  I[187].Anchored = true; I[187].CanCollide = false; I[187].CanQuery = false; I[187].CanTouch = false; I[187].CastShadow = false
  I[187].Parent = folder
  I[188] = Instance.new("Attachment"); I[188].Name = "A"
  I[188]:SetAttribute("SimPath", "Pillar0.A")
  soft(I[188], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[188].Parent = I[187]
  I[189] = Instance.new("Part"); I[189].Name = "Pillar1"
  I[189]:SetAttribute("SimPath", "Pillar1")
  soft(I[189], "CFrame", CFrame.new(0, 26.2, 0, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[189], "Size", Vector3.new(1, 1, 1))
  soft(I[189], "Transparency", 1)
  I[189].Anchored = true; I[189].CanCollide = false; I[189].CanQuery = false; I[189].CanTouch = false; I[189].CastShadow = false
  I[189].Parent = folder
  I[190] = Instance.new("Attachment"); I[190].Name = "A"
  I[190]:SetAttribute("SimPath", "Pillar1.A")
  soft(I[190], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[190].Parent = I[189]
  I[191] = Instance.new("Beam"); I[191].Name = "PillarOut"
  I[191]:SetAttribute("SimPath", "PillarOut")
  soft(I[191], "Brightness", 4)
  soft(I[191], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[191], "Enabled", false)
  soft(I[191], "FaceCamera", true)
  soft(I[191], "LightEmission", 0.2)
  soft(I[191], "LightInfluence", 0)
  soft(I[191], "Segments", 24)
  I[191].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[191], "TextureLength", 9)
  soft(I[191], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[191], "TextureSpeed", 5)
  soft(I[191], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[191], "Width0", 2.52)
  soft(I[191], "Width1", 0.1)
  I[191].Parent = folder
  I[192] = Instance.new("Beam"); I[192].Name = "PillarMid"
  I[192]:SetAttribute("SimPath", "PillarMid")
  soft(I[192], "Brightness", 4)
  soft(I[192], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[192], "Enabled", false)
  soft(I[192], "FaceCamera", true)
  soft(I[192], "LightEmission", 0.3)
  soft(I[192], "LightInfluence", 0)
  soft(I[192], "Segments", 24)
  I[192].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[192], "TextureLength", 9)
  soft(I[192], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[192], "TextureSpeed", 5)
  soft(I[192], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[192], "Width0", 1.4112)
  soft(I[192], "Width1", 0.1)
  I[192].Parent = folder
  I[193] = Instance.new("Beam"); I[193].Name = "PillarCore"
  I[193]:SetAttribute("SimPath", "PillarCore")
  soft(I[193], "Brightness", 4)
  soft(I[193], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[193], "Enabled", false)
  soft(I[193], "FaceCamera", true)
  soft(I[193], "LightEmission", 1)
  soft(I[193], "LightInfluence", 0)
  soft(I[193], "Segments", 24)
  I[193].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[193], "TextureLength", 9)
  soft(I[193], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[193], "TextureSpeed", 5)
  soft(I[193], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[193], "Width0", 0.504)
  soft(I[193], "Width1", 0.1)
  I[193].Parent = folder
  I[194] = Instance.new("Part"); I[194].Name = "Twist0"
  I[194]:SetAttribute("SimPath", "Twist0")
  soft(I[194], "CFrame", CFrame.new(5.5, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[194], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[194], "Transparency", 1)
  I[194].Anchored = true; I[194].CanCollide = false; I[194].CanQuery = false; I[194].CanTouch = false; I[194].CastShadow = false
  I[194].Parent = folder
  I[195] = Instance.new("Attachment"); I[195].Name = "T0"
  I[195]:SetAttribute("SimPath", "Twist0.T0")
  soft(I[195], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[195].Parent = I[194]
  I[196] = Instance.new("Attachment"); I[196].Name = "T1"
  I[196]:SetAttribute("SimPath", "Twist0.T1")
  soft(I[196], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[196].Parent = I[194]
  I[197] = Instance.new("Trail"); I[197].Name = "Trail"
  I[197]:SetAttribute("SimPath", "Twist0.Trail")
  soft(I[197], "Brightness", 4)
  soft(I[197], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[197], "Enabled", true)
  soft(I[197], "FaceCamera", true)
  soft(I[197], "Lifetime", 0.465)
  soft(I[197], "LightEmission", 0.3)
  soft(I[197], "LightInfluence", 0)
  soft(I[197], "MinLength", 0.05)
  I[197].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[197], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[197], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[197].Parent = I[194]
  I[198] = Instance.new("Part"); I[198].Name = "Twist1"
  I[198]:SetAttribute("SimPath", "Twist1")
  soft(I[198], "CFrame", CFrame.new(1.7, 0.4, 5.231, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[198], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[198], "Transparency", 1)
  I[198].Anchored = true; I[198].CanCollide = false; I[198].CanQuery = false; I[198].CanTouch = false; I[198].CastShadow = false
  I[198].Parent = folder
  I[199] = Instance.new("Attachment"); I[199].Name = "T0"
  I[199]:SetAttribute("SimPath", "Twist1.T0")
  soft(I[199], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[199].Parent = I[198]
  I[200] = Instance.new("Attachment"); I[200].Name = "T1"
  I[200]:SetAttribute("SimPath", "Twist1.T1")
  soft(I[200], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[200].Parent = I[198]
  I[201] = Instance.new("Trail"); I[201].Name = "Trail"
  I[201]:SetAttribute("SimPath", "Twist1.Trail")
  soft(I[201], "Brightness", 4)
  soft(I[201], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[201], "Enabled", true)
  soft(I[201], "FaceCamera", true)
  soft(I[201], "Lifetime", 0.465)
  soft(I[201], "LightEmission", 0.3)
  soft(I[201], "LightInfluence", 0)
  soft(I[201], "MinLength", 0.05)
  I[201].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[201], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[201], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[201].Parent = I[198]
  I[202] = Instance.new("Part"); I[202].Name = "Twist2"
  I[202]:SetAttribute("SimPath", "Twist2")
  soft(I[202], "CFrame", CFrame.new(-4.45, 0.4, 3.233, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[202], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[202], "Transparency", 1)
  I[202].Anchored = true; I[202].CanCollide = false; I[202].CanQuery = false; I[202].CanTouch = false; I[202].CastShadow = false
  I[202].Parent = folder
  I[203] = Instance.new("Attachment"); I[203].Name = "T0"
  I[203]:SetAttribute("SimPath", "Twist2.T0")
  soft(I[203], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[203].Parent = I[202]
  I[204] = Instance.new("Attachment"); I[204].Name = "T1"
  I[204]:SetAttribute("SimPath", "Twist2.T1")
  soft(I[204], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[204].Parent = I[202]
  I[205] = Instance.new("Trail"); I[205].Name = "Trail"
  I[205]:SetAttribute("SimPath", "Twist2.Trail")
  soft(I[205], "Brightness", 4)
  soft(I[205], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[205], "Enabled", true)
  soft(I[205], "FaceCamera", true)
  soft(I[205], "Lifetime", 0.465)
  soft(I[205], "LightEmission", 0.3)
  soft(I[205], "LightInfluence", 0)
  soft(I[205], "MinLength", 0.05)
  I[205].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[205], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[205], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[205].Parent = I[202]
  I[206] = Instance.new("Part"); I[206].Name = "Twist3"
  I[206]:SetAttribute("SimPath", "Twist3")
  soft(I[206], "CFrame", CFrame.new(-4.45, 0.4, -3.233, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[206], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[206], "Transparency", 1)
  I[206].Anchored = true; I[206].CanCollide = false; I[206].CanQuery = false; I[206].CanTouch = false; I[206].CastShadow = false
  I[206].Parent = folder
  I[207] = Instance.new("Attachment"); I[207].Name = "T0"
  I[207]:SetAttribute("SimPath", "Twist3.T0")
  soft(I[207], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[207].Parent = I[206]
  I[208] = Instance.new("Attachment"); I[208].Name = "T1"
  I[208]:SetAttribute("SimPath", "Twist3.T1")
  soft(I[208], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[208].Parent = I[206]
  I[209] = Instance.new("Trail"); I[209].Name = "Trail"
  I[209]:SetAttribute("SimPath", "Twist3.Trail")
  soft(I[209], "Brightness", 4)
  soft(I[209], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[209], "Enabled", true)
  soft(I[209], "FaceCamera", true)
  soft(I[209], "Lifetime", 0.465)
  soft(I[209], "LightEmission", 0.3)
  soft(I[209], "LightInfluence", 0)
  soft(I[209], "MinLength", 0.05)
  I[209].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[209], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[209], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[209].Parent = I[206]
  I[210] = Instance.new("Part"); I[210].Name = "Twist4"
  I[210]:SetAttribute("SimPath", "Twist4")
  soft(I[210], "CFrame", CFrame.new(1.7, 0.4, -5.231, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[210], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[210], "Transparency", 1)
  I[210].Anchored = true; I[210].CanCollide = false; I[210].CanQuery = false; I[210].CanTouch = false; I[210].CastShadow = false
  I[210].Parent = folder
  I[211] = Instance.new("Attachment"); I[211].Name = "T0"
  I[211]:SetAttribute("SimPath", "Twist4.T0")
  soft(I[211], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[211].Parent = I[210]
  I[212] = Instance.new("Attachment"); I[212].Name = "T1"
  I[212]:SetAttribute("SimPath", "Twist4.T1")
  soft(I[212], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[212].Parent = I[210]
  I[213] = Instance.new("Trail"); I[213].Name = "Trail"
  I[213]:SetAttribute("SimPath", "Twist4.Trail")
  soft(I[213], "Brightness", 4)
  soft(I[213], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[213], "Enabled", true)
  soft(I[213], "FaceCamera", true)
  soft(I[213], "Lifetime", 0.465)
  soft(I[213], "LightEmission", 0.3)
  soft(I[213], "LightInfluence", 0)
  soft(I[213], "MinLength", 0.05)
  I[213].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[213], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[213], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[213].Parent = I[210]
  I[214] = meshPart(assets, "sim:of_plate_rim"); I[214].Name = "Shoulder0"
  I[214]:SetAttribute("SimPath", "Shoulder0")
  soft(I[214], "CFrame", CFrame.new(9.3, 7.5, 0, 0, 0, -1, 0.6428, 0.766, 0, 0.766, -0.6428, 0))
  soft(I[214], "Size", Vector3.new(1.4458, 1.9344, 0.3753))
  soft(I[214], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[214], "Material", Enum.Material.SmoothPlastic)
  soft(I[214], "Transparency", 1)
  pcall(function() I[214].DoubleSided = true end)
  I[214].Anchored = true; I[214].CanCollide = false; I[214].CanQuery = false; I[214].CanTouch = false; I[214].CastShadow = false
  I[214].Parent = folder
  I[215] = meshPart(assets, "sim:of_plate_rim"); I[215].Name = "Shoulder0Glow"
  I[215]:SetAttribute("SimPath", "Shoulder0Glow")
  soft(I[215], "CFrame", CFrame.new(9.3, 7.5, 0, 0, 0, -1, 0.6428, 0.766, 0, 0.766, -0.6428, 0))
  soft(I[215], "Size", Vector3.new(1.4892, 1.9924, 0.3865))
  soft(I[215], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[215], "Material", Enum.Material.Neon)
  soft(I[215], "Transparency", 1)
  pcall(function() I[215].DoubleSided = true end)
  I[215].Anchored = true; I[215].CanCollide = false; I[215].CanQuery = false; I[215].CanTouch = false; I[215].CastShadow = false
  I[215].Parent = folder
  I[216] = Instance.new("Part"); I[216].Name = "Slam0"
  I[216]:SetAttribute("SimPath", "Slam0")
  soft(I[216], "CFrame", CFrame.new(1.7825, 3.3, -0.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[216], "Size", Vector3.new(0.576, 0.576, 0.576))
  soft(I[216], "Transparency", 1)
  soft(I[216], "Shape", Enum.PartType.Ball)
  I[216].Anchored = true; I[216].CanCollide = false; I[216].CanQuery = false; I[216].CanTouch = false; I[216].CastShadow = false
  I[216].Parent = folder
  I[217] = Instance.new("Attachment"); I[217].Name = "A"
  I[217]:SetAttribute("SimPath", "Slam0.A")
  soft(I[217], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[217].Parent = I[216]
  I[218] = Instance.new("ParticleEmitter"); I[218].Name = "Flash"
  I[218]:SetAttribute("SimPath", "Slam0.A.Flash")
  soft(I[218], "Brightness", 4)
  soft(I[218], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[218], "Enabled", true)
  soft(I[218], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[218], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[218], "FlipbookStartRandom", true)
  soft(I[218], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[218], "LightEmission", 1)
  soft(I[218], "LightInfluence", 0)
  soft(I[218], "Rate", 0)
  soft(I[218], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(1, 1.62, 0)}))
  soft(I[218], "Speed", NumberRange.new(0, 0))
  I[218].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[218], "ZOffset", 6)
  I[218].Rate = 0
  I[218].Parent = I[217]
  I[219] = Instance.new("ParticleEmitter"); I[219].Name = "Burst"
  I[219]:SetAttribute("SimPath", "Slam0.A.Burst")
  soft(I[219], "Brightness", 8)
  soft(I[219], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[219], "Enabled", true)
  soft(I[219], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[219], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[219], "FlipbookBlendFrames", false)
  soft(I[219], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[219], "LightInfluence", 0)
  soft(I[219], "Rate", 0)
  soft(I[219], "Rotation", NumberRange.new(0, 360))
  soft(I[219], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.08, 0), NumberSequenceKeypoint.new(1, 2.7, 0)}))
  soft(I[219], "Speed", NumberRange.new(0, 0))
  I[219].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[219], "ZOffset", 3)
  I[219].Rate = 0
  I[219].Parent = I[217]
  I[220] = Instance.new("ParticleEmitter"); I[220].Name = "Dark"
  I[220]:SetAttribute("SimPath", "Slam0.A.Dark")
  soft(I[220], "Brightness", 3)
  soft(I[220], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[220], "Enabled", true)
  soft(I[220], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[220], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[220], "FlipbookBlendFrames", false)
  soft(I[220], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[220], "LightInfluence", 0)
  soft(I[220], "Rate", 0)
  soft(I[220], "Rotation", NumberRange.new(0, 360))
  soft(I[220], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 3.06, 0)}))
  soft(I[220], "Speed", NumberRange.new(0, 0))
  I[220].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[220], "ZOffset", 0.5)
  I[220].Rate = 0
  I[220].Parent = I[217]
  I[221] = Instance.new("ParticleEmitter"); I[221].Name = "Bolt"
  I[221]:SetAttribute("SimPath", "Slam0.A.Bolt")
  soft(I[221], "Brightness", 6)
  soft(I[221], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[221], "Enabled", true)
  soft(I[221], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[221], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[221], "FlipbookStartRandom", true)
  soft(I[221], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[221], "LightEmission", 1)
  soft(I[221], "LightInfluence", 0)
  soft(I[221], "Rate", 0)
  soft(I[221], "Rotation", NumberRange.new(0, 360))
  soft(I[221], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.26, 0.36), NumberSequenceKeypoint.new(1, 2.16, 0.54)}))
  soft(I[221], "Speed", NumberRange.new(0, 0))
  I[221].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[221], "ZOffset", 4)
  I[221].Rate = 0
  I[221].Parent = I[217]
  I[222] = Instance.new("ParticleEmitter"); I[222].Name = "Needles"
  I[222]:SetAttribute("SimPath", "Slam0.Needles")
  soft(I[222], "Brightness", 4.5)
  soft(I[222], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[222], "Drag", 3.689)
  soft(I[222], "Enabled", true)
  soft(I[222], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[222], "LightEmission", 0.5)
  soft(I[222], "LightInfluence", 0)
  soft(I[222], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[222], "Rate", 0)
  soft(I[222], "Rotation", NumberRange.new(90, 90))
  soft(I[222], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[222], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.45, 0.162), NumberSequenceKeypoint.new(0.6, 0.306, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[222], "Speed", NumberRange.new(11.1554, 21.7795))
  soft(I[222], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[222].Texture = tex(assets, "sim:spark_needle")
  soft(I[222], "ZOffset", 2)
  I[222].Rate = 0
  I[222].Parent = I[216]
  I[223] = Instance.new("ParticleEmitter"); I[223].Name = "Fire"
  I[223]:SetAttribute("SimPath", "Slam0.Fire")
  soft(I[223], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[223], "Brightness", 7)
  soft(I[223], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[223], "Drag", 2.951)
  soft(I[223], "Enabled", true)
  soft(I[223], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[223], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[223], "FlipbookBlendFrames", false)
  soft(I[223], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[223], "LightInfluence", 0)
  soft(I[223], "Rate", 0)
  soft(I[223], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[223], "Rotation", NumberRange.new(0, 360))
  soft(I[223], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[223], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.288, 0), NumberSequenceKeypoint.new(0.3, 0.9, 0.252), NumberSequenceKeypoint.new(1, 0.216, 0)}))
  soft(I[223], "Speed", NumberRange.new(2.3904, 6.3745))
  I[223].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[223], "ZOffset", 1.5)
  I[223].Rate = 0
  I[223].Parent = I[216]
  I[224] = Instance.new("ParticleEmitter"); I[224].Name = "Smoke"
  I[224]:SetAttribute("SimPath", "Slam0.Smoke")
  soft(I[224], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[224], "Brightness", 3)
  soft(I[224], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[224], "Drag", 2.213)
  soft(I[224], "Enabled", true)
  soft(I[224], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[224], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[224], "FlipbookBlendFrames", false)
  soft(I[224], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[224], "LightInfluence", 0.1)
  soft(I[224], "Rate", 0)
  soft(I[224], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[224], "Rotation", NumberRange.new(0, 360))
  soft(I[224], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[224], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(1, 1.17, 0.27)}))
  soft(I[224], "Speed", NumberRange.new(1.5936, 3.9841))
  I[224].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[224], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[224], "ZOffset", -1)
  I[224].Rate = 0
  I[224].Parent = I[216]
  I[225] = Instance.new("Part"); I[225].Name = "Slam0Sky"
  I[225]:SetAttribute("SimPath", "Slam0Sky")
  soft(I[225], "CFrame", CFrame.new(1.7825, 3.3, -0.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[225], "Size", Vector3.new(1, 1, 1))
  soft(I[225], "Transparency", 1)
  I[225].Anchored = true; I[225].CanCollide = false; I[225].CanQuery = false; I[225].CanTouch = false; I[225].CastShadow = false
  I[225].Parent = folder
  I[226] = Instance.new("Attachment"); I[226].Name = "A"
  I[226]:SetAttribute("SimPath", "Slam0Sky.A")
  soft(I[226], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[226].Parent = I[225]
  I[227] = Instance.new("ParticleEmitter"); I[227].Name = "Up"
  I[227]:SetAttribute("SimPath", "Slam0Sky.A.Up")
  soft(I[227], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[227], "Brightness", 4)
  soft(I[227], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[227], "Drag", 1.623)
  soft(I[227], "Enabled", true)
  soft(I[227], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[227], "LightEmission", 1)
  soft(I[227], "LightInfluence", 0)
  soft(I[227], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[227], "Rate", 0)
  soft(I[227], "Rotation", NumberRange.new(90, 90))
  soft(I[227], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.432, 0.4), NumberSequenceKeypoint.new(0.4, 0.27, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[227], "Speed", NumberRange.new(9.0305, 19.6547))
  soft(I[227], "SpreadAngle", Vector2.new(40, 40))
  soft(I[227], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[227].Texture = tex(assets, "sim:spark_needle")
  soft(I[227], "ZOffset", 1)
  I[227].Rate = 0
  I[227].Parent = I[226]
  I[228] = Instance.new("ParticleEmitter"); I[228].Name = "Drops"
  I[228]:SetAttribute("SimPath", "Slam0Sky.A.Drops")
  soft(I[228], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[228], "Brightness", 9)
  soft(I[228], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[228], "Drag", 0.738)
  soft(I[228], "Enabled", true)
  soft(I[228], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[228], "LightEmission", 1)
  soft(I[228], "LightInfluence", 0)
  soft(I[228], "Rate", 0)
  soft(I[228], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[228], "Speed", NumberRange.new(4.2497, 12.2178))
  soft(I[228], "SpreadAngle", Vector2.new(65, 65))
  I[228].Texture = tex(assets, "sim:glow_soft")
  I[228].Rate = 0
  I[228].Parent = I[226]
  I[229] = Instance.new("Part"); I[229].Name = "SlamB0"
  I[229]:SetAttribute("SimPath", "SlamB0")
  soft(I[229], "CFrame", CFrame.new(1.7825, 3.3, -0.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[229], "Size", Vector3.new(1, 1, 1))
  soft(I[229], "Transparency", 1)
  I[229].Anchored = true; I[229].CanCollide = false; I[229].CanQuery = false; I[229].CanTouch = false; I[229].CastShadow = false
  I[229].Parent = folder
  I[230] = Instance.new("Attachment"); I[230].Name = "A"
  I[230]:SetAttribute("SimPath", "SlamB0.A")
  soft(I[230], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[230].Parent = I[229]
  I[231] = Instance.new("ParticleEmitter"); I[231].Name = "Ring0"
  I[231]:SetAttribute("SimPath", "SlamB0.A.Ring0")
  soft(I[231], "Brightness", 5)
  soft(I[231], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[231], "EmissionDirection", Enum.NormalId.Right)
  soft(I[231], "Enabled", true)
  soft(I[231], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[231], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[231], "FlipbookBlendFrames", false)
  soft(I[231], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[231], "LightEmission", 0.2)
  soft(I[231], "LightInfluence", 0)
  soft(I[231], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[231], "Rate", 0)
  soft(I[231], "Rotation", NumberRange.new(0, 360))
  soft(I[231], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(0.5, 3.4, 0), NumberSequenceKeypoint.new(1, 4, 0)}))
  soft(I[231], "Speed", NumberRange.new(0.0074, 0.0074))
  I[231].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[231], "ZOffset", 0.5)
  I[231].Rate = 0
  I[231].Parent = I[230]
  I[232] = Instance.new("ParticleEmitter"); I[232].Name = "Ring1"
  I[232]:SetAttribute("SimPath", "SlamB0.A.Ring1")
  soft(I[232], "Brightness", 2.5)
  soft(I[232], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[232], "EmissionDirection", Enum.NormalId.Right)
  soft(I[232], "Enabled", true)
  soft(I[232], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[232], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[232], "FlipbookBlendFrames", false)
  soft(I[232], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[232], "LightEmission", 0.2)
  soft(I[232], "LightInfluence", 0)
  soft(I[232], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[232], "Rate", 0)
  soft(I[232], "Rotation", NumberRange.new(0, 360))
  soft(I[232], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.1, 0), NumberSequenceKeypoint.new(0.5, 4.675, 0), NumberSequenceKeypoint.new(1, 5.5, 0)}))
  soft(I[232], "Speed", NumberRange.new(0.0074, 0.0074))
  I[232].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[232], "ZOffset", 0.5)
  I[232].Rate = 0
  I[232].Parent = I[230]
  I[233] = Instance.new("Part"); I[233].Name = "SlamL0"
  I[233]:SetAttribute("SimPath", "SlamL0")
  soft(I[233], "CFrame", CFrame.new(2.325, 4, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[233], "Size", Vector3.new(1, 1, 1))
  soft(I[233], "Transparency", 1)
  I[233].Anchored = true; I[233].CanCollide = false; I[233].CanQuery = false; I[233].CanTouch = false; I[233].CastShadow = false
  I[233].Parent = folder
  I[234] = Instance.new("PointLight"); I[234].Name = "L"
  I[234]:SetAttribute("SimPath", "SlamL0.L")
  soft(I[234], "Brightness", 0)
  soft(I[234], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[234], "Enabled", true)
  soft(I[234], "Range", 18)
  I[234].Parent = I[233]
  I[235] = meshPart(assets, "sim:of_plate_rim"); I[235].Name = "Shoulder1"
  I[235]:SetAttribute("SimPath", "Shoulder1")
  soft(I[235], "CFrame", CFrame.new(-9.3, 7.5, 0, 0, 0, 1, -0.6428, 0.766, 0, -0.766, -0.6428, 0))
  soft(I[235], "Size", Vector3.new(1.4458, 1.9344, 0.3753))
  soft(I[235], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[235], "Material", Enum.Material.SmoothPlastic)
  soft(I[235], "Transparency", 1)
  pcall(function() I[235].DoubleSided = true end)
  I[235].Anchored = true; I[235].CanCollide = false; I[235].CanQuery = false; I[235].CanTouch = false; I[235].CastShadow = false
  I[235].Parent = folder
  I[236] = meshPart(assets, "sim:of_plate_rim"); I[236].Name = "Shoulder1Glow"
  I[236]:SetAttribute("SimPath", "Shoulder1Glow")
  soft(I[236], "CFrame", CFrame.new(-9.3, 7.5, 0, 0, 0, 1, -0.6428, 0.766, 0, -0.766, -0.6428, 0))
  soft(I[236], "Size", Vector3.new(1.4892, 1.9924, 0.3865))
  soft(I[236], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[236], "Material", Enum.Material.Neon)
  soft(I[236], "Transparency", 1)
  pcall(function() I[236].DoubleSided = true end)
  I[236].Anchored = true; I[236].CanCollide = false; I[236].CanQuery = false; I[236].CanTouch = false; I[236].CastShadow = false
  I[236].Parent = folder
  I[237] = Instance.new("Part"); I[237].Name = "Slam1"
  I[237]:SetAttribute("SimPath", "Slam1")
  soft(I[237], "CFrame", CFrame.new(-1.7825, 3.3, -0.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[237], "Size", Vector3.new(0.576, 0.576, 0.576))
  soft(I[237], "Transparency", 1)
  soft(I[237], "Shape", Enum.PartType.Ball)
  I[237].Anchored = true; I[237].CanCollide = false; I[237].CanQuery = false; I[237].CanTouch = false; I[237].CastShadow = false
  I[237].Parent = folder
  I[238] = Instance.new("Attachment"); I[238].Name = "A"
  I[238]:SetAttribute("SimPath", "Slam1.A")
  soft(I[238], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[238].Parent = I[237]
  I[239] = Instance.new("ParticleEmitter"); I[239].Name = "Flash"
  I[239]:SetAttribute("SimPath", "Slam1.A.Flash")
  soft(I[239], "Brightness", 4)
  soft(I[239], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[239], "Enabled", true)
  soft(I[239], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[239], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[239], "FlipbookStartRandom", true)
  soft(I[239], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[239], "LightEmission", 1)
  soft(I[239], "LightInfluence", 0)
  soft(I[239], "Rate", 0)
  soft(I[239], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(1, 1.62, 0)}))
  soft(I[239], "Speed", NumberRange.new(0, 0))
  I[239].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[239], "ZOffset", 6)
  I[239].Rate = 0
  I[239].Parent = I[238]
  I[240] = Instance.new("ParticleEmitter"); I[240].Name = "Burst"
  I[240]:SetAttribute("SimPath", "Slam1.A.Burst")
  soft(I[240], "Brightness", 8)
  soft(I[240], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[240], "Enabled", true)
  soft(I[240], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[240], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[240], "FlipbookBlendFrames", false)
  soft(I[240], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[240], "LightInfluence", 0)
  soft(I[240], "Rate", 0)
  soft(I[240], "Rotation", NumberRange.new(0, 360))
  soft(I[240], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.08, 0), NumberSequenceKeypoint.new(1, 2.7, 0)}))
  soft(I[240], "Speed", NumberRange.new(0, 0))
  I[240].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[240], "ZOffset", 3)
  I[240].Rate = 0
  I[240].Parent = I[238]
  I[241] = Instance.new("ParticleEmitter"); I[241].Name = "Dark"
  I[241]:SetAttribute("SimPath", "Slam1.A.Dark")
  soft(I[241], "Brightness", 3)
  soft(I[241], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[241], "Enabled", true)
  soft(I[241], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[241], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[241], "FlipbookBlendFrames", false)
  soft(I[241], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[241], "LightInfluence", 0)
  soft(I[241], "Rate", 0)
  soft(I[241], "Rotation", NumberRange.new(0, 360))
  soft(I[241], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 3.06, 0)}))
  soft(I[241], "Speed", NumberRange.new(0, 0))
  I[241].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[241], "ZOffset", 0.5)
  I[241].Rate = 0
  I[241].Parent = I[238]
  I[242] = Instance.new("ParticleEmitter"); I[242].Name = "Bolt"
  I[242]:SetAttribute("SimPath", "Slam1.A.Bolt")
  soft(I[242], "Brightness", 6)
  soft(I[242], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[242], "Enabled", true)
  soft(I[242], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[242], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[242], "FlipbookStartRandom", true)
  soft(I[242], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[242], "LightEmission", 1)
  soft(I[242], "LightInfluence", 0)
  soft(I[242], "Rate", 0)
  soft(I[242], "Rotation", NumberRange.new(0, 360))
  soft(I[242], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.26, 0.36), NumberSequenceKeypoint.new(1, 2.16, 0.54)}))
  soft(I[242], "Speed", NumberRange.new(0, 0))
  I[242].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[242], "ZOffset", 4)
  I[242].Rate = 0
  I[242].Parent = I[238]
  I[243] = Instance.new("ParticleEmitter"); I[243].Name = "Needles"
  I[243]:SetAttribute("SimPath", "Slam1.Needles")
  soft(I[243], "Brightness", 4.5)
  soft(I[243], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[243], "Drag", 3.689)
  soft(I[243], "Enabled", true)
  soft(I[243], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[243], "LightEmission", 0.5)
  soft(I[243], "LightInfluence", 0)
  soft(I[243], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[243], "Rate", 0)
  soft(I[243], "Rotation", NumberRange.new(90, 90))
  soft(I[243], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[243], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.45, 0.162), NumberSequenceKeypoint.new(0.6, 0.306, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[243], "Speed", NumberRange.new(11.1554, 21.7795))
  soft(I[243], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[243].Texture = tex(assets, "sim:spark_needle")
  soft(I[243], "ZOffset", 2)
  I[243].Rate = 0
  I[243].Parent = I[237]
  I[244] = Instance.new("ParticleEmitter"); I[244].Name = "Fire"
  I[244]:SetAttribute("SimPath", "Slam1.Fire")
  soft(I[244], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[244], "Brightness", 7)
  soft(I[244], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[244], "Drag", 2.951)
  soft(I[244], "Enabled", true)
  soft(I[244], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[244], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[244], "FlipbookBlendFrames", false)
  soft(I[244], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[244], "LightInfluence", 0)
  soft(I[244], "Rate", 0)
  soft(I[244], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[244], "Rotation", NumberRange.new(0, 360))
  soft(I[244], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[244], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.288, 0), NumberSequenceKeypoint.new(0.3, 0.9, 0.252), NumberSequenceKeypoint.new(1, 0.216, 0)}))
  soft(I[244], "Speed", NumberRange.new(2.3904, 6.3745))
  I[244].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[244], "ZOffset", 1.5)
  I[244].Rate = 0
  I[244].Parent = I[237]
  I[245] = Instance.new("ParticleEmitter"); I[245].Name = "Smoke"
  I[245]:SetAttribute("SimPath", "Slam1.Smoke")
  soft(I[245], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[245], "Brightness", 3)
  soft(I[245], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[245], "Drag", 2.213)
  soft(I[245], "Enabled", true)
  soft(I[245], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[245], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[245], "FlipbookBlendFrames", false)
  soft(I[245], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[245], "LightInfluence", 0.1)
  soft(I[245], "Rate", 0)
  soft(I[245], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[245], "Rotation", NumberRange.new(0, 360))
  soft(I[245], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[245], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(1, 1.17, 0.27)}))
  soft(I[245], "Speed", NumberRange.new(1.5936, 3.9841))
  I[245].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[245], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[245], "ZOffset", -1)
  I[245].Rate = 0
  I[245].Parent = I[237]
  I[246] = Instance.new("Part"); I[246].Name = "Slam1Sky"
  I[246]:SetAttribute("SimPath", "Slam1Sky")
  soft(I[246], "CFrame", CFrame.new(-1.7825, 3.3, -0.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[246], "Size", Vector3.new(1, 1, 1))
  soft(I[246], "Transparency", 1)
  I[246].Anchored = true; I[246].CanCollide = false; I[246].CanQuery = false; I[246].CanTouch = false; I[246].CastShadow = false
  I[246].Parent = folder
  I[247] = Instance.new("Attachment"); I[247].Name = "A"
  I[247]:SetAttribute("SimPath", "Slam1Sky.A")
  soft(I[247], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[247].Parent = I[246]
  I[248] = Instance.new("ParticleEmitter"); I[248].Name = "Up"
  I[248]:SetAttribute("SimPath", "Slam1Sky.A.Up")
  soft(I[248], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[248], "Brightness", 4)
  soft(I[248], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[248], "Drag", 1.623)
  soft(I[248], "Enabled", true)
  soft(I[248], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[248], "LightEmission", 1)
  soft(I[248], "LightInfluence", 0)
  soft(I[248], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[248], "Rate", 0)
  soft(I[248], "Rotation", NumberRange.new(90, 90))
  soft(I[248], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.432, 0.4), NumberSequenceKeypoint.new(0.4, 0.27, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[248], "Speed", NumberRange.new(9.0305, 19.6547))
  soft(I[248], "SpreadAngle", Vector2.new(40, 40))
  soft(I[248], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[248].Texture = tex(assets, "sim:spark_needle")
  soft(I[248], "ZOffset", 1)
  I[248].Rate = 0
  I[248].Parent = I[247]
  I[249] = Instance.new("ParticleEmitter"); I[249].Name = "Drops"
  I[249]:SetAttribute("SimPath", "Slam1Sky.A.Drops")
  soft(I[249], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[249], "Brightness", 9)
  soft(I[249], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[249], "Drag", 0.738)
  soft(I[249], "Enabled", true)
  soft(I[249], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[249], "LightEmission", 1)
  soft(I[249], "LightInfluence", 0)
  soft(I[249], "Rate", 0)
  soft(I[249], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[249], "Speed", NumberRange.new(4.2497, 12.2178))
  soft(I[249], "SpreadAngle", Vector2.new(65, 65))
  I[249].Texture = tex(assets, "sim:glow_soft")
  I[249].Rate = 0
  I[249].Parent = I[247]
  I[250] = Instance.new("Part"); I[250].Name = "SlamB1"
  I[250]:SetAttribute("SimPath", "SlamB1")
  soft(I[250], "CFrame", CFrame.new(-1.7825, 3.3, -0.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[250], "Size", Vector3.new(1, 1, 1))
  soft(I[250], "Transparency", 1)
  I[250].Anchored = true; I[250].CanCollide = false; I[250].CanQuery = false; I[250].CanTouch = false; I[250].CastShadow = false
  I[250].Parent = folder
  I[251] = Instance.new("Attachment"); I[251].Name = "A"
  I[251]:SetAttribute("SimPath", "SlamB1.A")
  soft(I[251], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[251].Parent = I[250]
  I[252] = Instance.new("ParticleEmitter"); I[252].Name = "Ring0"
  I[252]:SetAttribute("SimPath", "SlamB1.A.Ring0")
  soft(I[252], "Brightness", 5)
  soft(I[252], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[252], "EmissionDirection", Enum.NormalId.Right)
  soft(I[252], "Enabled", true)
  soft(I[252], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[252], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[252], "FlipbookBlendFrames", false)
  soft(I[252], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[252], "LightEmission", 0.2)
  soft(I[252], "LightInfluence", 0)
  soft(I[252], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[252], "Rate", 0)
  soft(I[252], "Rotation", NumberRange.new(0, 360))
  soft(I[252], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(0.5, 3.4, 0), NumberSequenceKeypoint.new(1, 4, 0)}))
  soft(I[252], "Speed", NumberRange.new(0.0074, 0.0074))
  I[252].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[252], "ZOffset", 0.5)
  I[252].Rate = 0
  I[252].Parent = I[251]
  I[253] = Instance.new("ParticleEmitter"); I[253].Name = "Ring1"
  I[253]:SetAttribute("SimPath", "SlamB1.A.Ring1")
  soft(I[253], "Brightness", 2.5)
  soft(I[253], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[253], "EmissionDirection", Enum.NormalId.Right)
  soft(I[253], "Enabled", true)
  soft(I[253], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[253], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[253], "FlipbookBlendFrames", false)
  soft(I[253], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[253], "LightEmission", 0.2)
  soft(I[253], "LightInfluence", 0)
  soft(I[253], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[253], "Rate", 0)
  soft(I[253], "Rotation", NumberRange.new(0, 360))
  soft(I[253], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.1, 0), NumberSequenceKeypoint.new(0.5, 4.675, 0), NumberSequenceKeypoint.new(1, 5.5, 0)}))
  soft(I[253], "Speed", NumberRange.new(0.0074, 0.0074))
  I[253].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[253], "ZOffset", 0.5)
  I[253].Rate = 0
  I[253].Parent = I[251]
  I[254] = Instance.new("Part"); I[254].Name = "SlamL1"
  I[254]:SetAttribute("SimPath", "SlamL1")
  soft(I[254], "CFrame", CFrame.new(-2.325, 4, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[254], "Size", Vector3.new(1, 1, 1))
  soft(I[254], "Transparency", 1)
  I[254].Anchored = true; I[254].CanCollide = false; I[254].CanQuery = false; I[254].CanTouch = false; I[254].CastShadow = false
  I[254].Parent = folder
  I[255] = Instance.new("PointLight"); I[255].Name = "L"
  I[255]:SetAttribute("SimPath", "SlamL1.L")
  soft(I[255], "Brightness", 0)
  soft(I[255], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[255], "Enabled", true)
  soft(I[255], "Range", 18)
  I[255].Parent = I[254]
  I[256] = Instance.new("Part"); I[256].Name = "Drop"
  I[256]:SetAttribute("SimPath", "Drop")
  soft(I[256], "CFrame", CFrame.new(7, 24, 6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[256], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[256], "Transparency", 1)
  I[256].Anchored = true; I[256].CanCollide = false; I[256].CanQuery = false; I[256].CanTouch = false; I[256].CastShadow = false
  I[256].Parent = folder
  I[257] = Instance.new("Attachment"); I[257].Name = "T0"
  I[257]:SetAttribute("SimPath", "Drop.T0")
  soft(I[257], "CFrame", CFrame.new(0, 1.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[257].Parent = I[256]
  I[258] = Instance.new("Attachment"); I[258].Name = "T1"
  I[258]:SetAttribute("SimPath", "Drop.T1")
  soft(I[258], "CFrame", CFrame.new(0, -1.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[258].Parent = I[256]
  I[259] = Instance.new("Trail"); I[259].Name = "Trail"
  I[259]:SetAttribute("SimPath", "Drop.Trail")
  soft(I[259], "Brightness", 4)
  soft(I[259], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[259], "Enabled", true)
  soft(I[259], "FaceCamera", true)
  soft(I[259], "Lifetime", 0.398)
  soft(I[259], "LightEmission", 0.3)
  soft(I[259], "LightInfluence", 0)
  soft(I[259], "MinLength", 0.05)
  I[259].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[259], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[259], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[259].Parent = I[256]
  I[260] = Instance.new("Attachment"); I[260].Name = "H"
  I[260]:SetAttribute("SimPath", "Drop.H")
  soft(I[260], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[260].Parent = I[256]
  I[261] = Instance.new("ParticleEmitter"); I[261].Name = "Head"
  I[261]:SetAttribute("SimPath", "Drop.H.Head")
  soft(I[261], "Brightness", 3)
  soft(I[261], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[261], "Enabled", true)
  soft(I[261], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[261], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[261], "FlipbookStartRandom", true)
  soft(I[261], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[261], "LightEmission", 1)
  soft(I[261], "LightInfluence", 0)
  soft(I[261], "LockedToPart", true)
  soft(I[261], "Rate", 0)
  soft(I[261], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.55, 0), NumberSequenceKeypoint.new(1, 1.87, 0)}))
  soft(I[261], "Speed", NumberRange.new(0, 0))
  I[261].Texture = tex(assets, "sim:impact_star4_2x2")
  I[261].Rate = 0
  I[261].Parent = I[260]
  I[262] = Instance.new("Part"); I[262].Name = "Catch"
  I[262]:SetAttribute("SimPath", "Catch")
  soft(I[262], "CFrame", CFrame.new(1, 1.2, -0.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[262], "Size", Vector3.new(0.992, 0.992, 0.992))
  soft(I[262], "Transparency", 1)
  soft(I[262], "Shape", Enum.PartType.Ball)
  I[262].Anchored = true; I[262].CanCollide = false; I[262].CanQuery = false; I[262].CanTouch = false; I[262].CastShadow = false
  I[262].Parent = folder
  I[263] = Instance.new("Attachment"); I[263].Name = "A"
  I[263]:SetAttribute("SimPath", "Catch.A")
  soft(I[263], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[263].Parent = I[262]
  I[264] = Instance.new("ParticleEmitter"); I[264].Name = "Flash"
  I[264]:SetAttribute("SimPath", "Catch.A.Flash")
  soft(I[264], "Brightness", 4)
  soft(I[264], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[264], "Enabled", true)
  soft(I[264], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[264], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[264], "FlipbookStartRandom", true)
  soft(I[264], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[264], "LightEmission", 1)
  soft(I[264], "LightInfluence", 0)
  soft(I[264], "Rate", 0)
  soft(I[264], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.55, 0), NumberSequenceKeypoint.new(1, 2.79, 0)}))
  soft(I[264], "Speed", NumberRange.new(0, 0))
  I[264].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[264], "ZOffset", 6)
  I[264].Rate = 0
  I[264].Parent = I[263]
  I[265] = Instance.new("ParticleEmitter"); I[265].Name = "Burst"
  I[265]:SetAttribute("SimPath", "Catch.A.Burst")
  soft(I[265], "Brightness", 8)
  soft(I[265], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[265], "Enabled", true)
  soft(I[265], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[265], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[265], "FlipbookBlendFrames", false)
  soft(I[265], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[265], "LightInfluence", 0)
  soft(I[265], "Rate", 0)
  soft(I[265], "Rotation", NumberRange.new(0, 360))
  soft(I[265], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.86, 0), NumberSequenceKeypoint.new(1, 4.65, 0)}))
  soft(I[265], "Speed", NumberRange.new(0, 0))
  I[265].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[265], "ZOffset", 3)
  I[265].Rate = 0
  I[265].Parent = I[263]
  I[266] = Instance.new("ParticleEmitter"); I[266].Name = "Dark"
  I[266]:SetAttribute("SimPath", "Catch.A.Dark")
  soft(I[266], "Brightness", 3)
  soft(I[266], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[266], "Enabled", true)
  soft(I[266], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[266], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[266], "FlipbookBlendFrames", false)
  soft(I[266], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[266], "LightInfluence", 0)
  soft(I[266], "Rate", 0)
  soft(I[266], "Rotation", NumberRange.new(0, 360))
  soft(I[266], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.48, 0), NumberSequenceKeypoint.new(1, 5.27, 0)}))
  soft(I[266], "Speed", NumberRange.new(0, 0))
  I[266].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[266], "ZOffset", 0.5)
  I[266].Rate = 0
  I[266].Parent = I[263]
  I[267] = Instance.new("ParticleEmitter"); I[267].Name = "Bolt"
  I[267]:SetAttribute("SimPath", "Catch.A.Bolt")
  soft(I[267], "Brightness", 6)
  soft(I[267], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[267], "Enabled", true)
  soft(I[267], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[267], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[267], "FlipbookStartRandom", true)
  soft(I[267], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[267], "LightEmission", 1)
  soft(I[267], "LightInfluence", 0)
  soft(I[267], "Rate", 0)
  soft(I[267], "Rotation", NumberRange.new(0, 360))
  soft(I[267], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.17, 0.62), NumberSequenceKeypoint.new(1, 3.72, 0.93)}))
  soft(I[267], "Speed", NumberRange.new(0, 0))
  I[267].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[267], "ZOffset", 4)
  I[267].Rate = 0
  I[267].Parent = I[263]
  I[268] = Instance.new("ParticleEmitter"); I[268].Name = "Needles"
  I[268]:SetAttribute("SimPath", "Catch.Needles")
  soft(I[268], "Brightness", 4.5)
  soft(I[268], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[268], "Drag", 3.689)
  soft(I[268], "Enabled", true)
  soft(I[268], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[268], "LightEmission", 0.5)
  soft(I[268], "LightInfluence", 0)
  soft(I[268], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[268], "Rate", 0)
  soft(I[268], "Rotation", NumberRange.new(90, 90))
  soft(I[268], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[268], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.775, 0.279), NumberSequenceKeypoint.new(0.6, 0.527, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[268], "Speed", NumberRange.new(19.212, 37.5091))
  soft(I[268], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[268].Texture = tex(assets, "sim:spark_needle")
  soft(I[268], "ZOffset", 2)
  I[268].Rate = 0
  I[268].Parent = I[262]
  I[269] = Instance.new("ParticleEmitter"); I[269].Name = "Fire"
  I[269]:SetAttribute("SimPath", "Catch.Fire")
  soft(I[269], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[269], "Brightness", 7)
  soft(I[269], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[269], "Drag", 2.951)
  soft(I[269], "Enabled", true)
  soft(I[269], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[269], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[269], "FlipbookBlendFrames", false)
  soft(I[269], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[269], "LightInfluence", 0)
  soft(I[269], "Rate", 0)
  soft(I[269], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[269], "Rotation", NumberRange.new(0, 360))
  soft(I[269], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[269], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.496, 0), NumberSequenceKeypoint.new(0.3, 1.55, 0.434), NumberSequenceKeypoint.new(1, 0.372, 0)}))
  soft(I[269], "Speed", NumberRange.new(4.1169, 10.9783))
  I[269].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[269], "ZOffset", 1.5)
  I[269].Rate = 0
  I[269].Parent = I[262]
  I[270] = Instance.new("ParticleEmitter"); I[270].Name = "Smoke"
  I[270]:SetAttribute("SimPath", "Catch.Smoke")
  soft(I[270], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[270], "Brightness", 3)
  soft(I[270], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[270], "Drag", 2.213)
  soft(I[270], "Enabled", true)
  soft(I[270], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[270], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[270], "FlipbookBlendFrames", false)
  soft(I[270], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[270], "LightInfluence", 0.1)
  soft(I[270], "Rate", 0)
  soft(I[270], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[270], "Rotation", NumberRange.new(0, 360))
  soft(I[270], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[270], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.62, 0), NumberSequenceKeypoint.new(1, 2.015, 0.465)}))
  soft(I[270], "Speed", NumberRange.new(2.7446, 6.8614))
  I[270].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[270], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[270], "ZOffset", -1)
  I[270].Rate = 0
  I[270].Parent = I[262]
  I[271] = Instance.new("Part"); I[271].Name = "CatchSky"
  I[271]:SetAttribute("SimPath", "CatchSky")
  soft(I[271], "CFrame", CFrame.new(1, 1.2, -0.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[271], "Size", Vector3.new(1, 1, 1))
  soft(I[271], "Transparency", 1)
  I[271].Anchored = true; I[271].CanCollide = false; I[271].CanQuery = false; I[271].CanTouch = false; I[271].CastShadow = false
  I[271].Parent = folder
  I[272] = Instance.new("Attachment"); I[272].Name = "A"
  I[272]:SetAttribute("SimPath", "CatchSky.A")
  soft(I[272], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[272].Parent = I[271]
  I[273] = Instance.new("ParticleEmitter"); I[273].Name = "Up"
  I[273]:SetAttribute("SimPath", "CatchSky.A.Up")
  soft(I[273], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[273], "Brightness", 4)
  soft(I[273], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[273], "Drag", 1.623)
  soft(I[273], "Enabled", true)
  soft(I[273], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[273], "LightEmission", 1)
  soft(I[273], "LightInfluence", 0)
  soft(I[273], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[273], "Rate", 0)
  soft(I[273], "Rotation", NumberRange.new(90, 90))
  soft(I[273], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.744, 0.4), NumberSequenceKeypoint.new(0.4, 0.465, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[273], "Speed", NumberRange.new(15.5526, 33.8497))
  soft(I[273], "SpreadAngle", Vector2.new(40, 40))
  soft(I[273], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[273].Texture = tex(assets, "sim:spark_needle")
  soft(I[273], "ZOffset", 1)
  I[273].Rate = 0
  I[273].Parent = I[272]
  I[274] = Instance.new("ParticleEmitter"); I[274].Name = "Drops"
  I[274]:SetAttribute("SimPath", "CatchSky.A.Drops")
  soft(I[274], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[274], "Brightness", 9)
  soft(I[274], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[274], "Drag", 0.738)
  soft(I[274], "Enabled", true)
  soft(I[274], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[274], "LightEmission", 1)
  soft(I[274], "LightInfluence", 0)
  soft(I[274], "Rate", 0)
  soft(I[274], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[274], "Speed", NumberRange.new(7.3189, 21.0417))
  soft(I[274], "SpreadAngle", Vector2.new(65, 65))
  I[274].Texture = tex(assets, "sim:glow_soft")
  I[274].Rate = 0
  I[274].Parent = I[272]
  I[275] = Instance.new("Part"); I[275].Name = "CatchF"
  I[275]:SetAttribute("SimPath", "CatchF")
  soft(I[275], "CFrame", CFrame.new(1, 0.45, -0.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[275], "Size", Vector3.new(3, 0.1, 3))
  soft(I[275], "Transparency", 1)
  I[275].Anchored = true; I[275].CanCollide = false; I[275].CanQuery = false; I[275].CanTouch = false; I[275].CastShadow = false
  I[275].Parent = folder
  I[276] = Instance.new("Attachment"); I[276].Name = "A"
  I[276]:SetAttribute("SimPath", "CatchF.A")
  soft(I[276], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[276].Parent = I[275]
  I[277] = Instance.new("ParticleEmitter"); I[277].Name = "Ring0"
  I[277]:SetAttribute("SimPath", "CatchF.A.Ring0")
  soft(I[277], "Brightness", 5)
  soft(I[277], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[277], "Enabled", true)
  soft(I[277], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[277], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[277], "FlipbookBlendFrames", false)
  soft(I[277], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[277], "LightEmission", 0.2)
  soft(I[277], "LightInfluence", 0)
  soft(I[277], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[277], "Rate", 0)
  soft(I[277], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(1, 12.5, 0)}))
  soft(I[277], "Speed", NumberRange.new(0.0074, 0.0074))
  I[277].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[277], "ZOffset", 0.3)
  I[277].Rate = 0
  I[277].Parent = I[276]
  I[278] = Instance.new("ParticleEmitter"); I[278].Name = "Ring1"
  I[278]:SetAttribute("SimPath", "CatchF.A.Ring1")
  soft(I[278], "Brightness", 5)
  soft(I[278], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[278], "Enabled", true)
  soft(I[278], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[278], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[278], "FlipbookBlendFrames", false)
  soft(I[278], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[278], "LightEmission", 0.2)
  soft(I[278], "LightInfluence", 0)
  soft(I[278], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[278], "Rate", 0)
  soft(I[278], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(1, 9.75, 0)}))
  soft(I[278], "Speed", NumberRange.new(0.0074, 0.0074))
  I[278].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[278], "ZOffset", 0.25)
  I[278].Rate = 0
  I[278].Parent = I[276]
  I[279] = Instance.new("ParticleEmitter"); I[279].Name = "Race"
  I[279]:SetAttribute("SimPath", "CatchF.Race")
  soft(I[279], "Brightness", 4)
  soft(I[279], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[279], "Drag", 3.689)
  soft(I[279], "Enabled", true)
  soft(I[279], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[279], "LightEmission", 0.6)
  soft(I[279], "LightInfluence", 0)
  soft(I[279], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[279], "Rate", 0)
  soft(I[279], "Rotation", NumberRange.new(90, 90))
  soft(I[279], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[279], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[279], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.6, 0.6), NumberSequenceKeypoint.new(0.5, 1.2, 0.4), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[279], "Speed", NumberRange.new(22.1336, 48.694))
  soft(I[279], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[279].Texture = tex(assets, "sim:spark_needle")
  I[279].Rate = 0
  I[279].Parent = I[275]
  I[280] = Instance.new("Part"); I[280].Name = "CatchFDust"
  I[280]:SetAttribute("SimPath", "CatchFDust")
  soft(I[280], "CFrame", CFrame.new(1, 2.5, -0.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[280], "Size", Vector3.new(4, 0.5, 4))
  soft(I[280], "Transparency", 1)
  I[280].Anchored = true; I[280].CanCollide = false; I[280].CanQuery = false; I[280].CanTouch = false; I[280].CastShadow = false
  I[280].Parent = folder
  I[281] = Instance.new("ParticleEmitter"); I[281].Name = "Puffs"
  I[281]:SetAttribute("SimPath", "CatchFDust.Puffs")
  soft(I[281], "Brightness", 4)
  soft(I[281], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[281], "Drag", 2.213)
  soft(I[281], "Enabled", true)
  soft(I[281], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[281], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[281], "FlipbookBlendFrames", false)
  soft(I[281], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[281], "LightInfluence", 0.2)
  soft(I[281], "Rate", 0)
  soft(I[281], "Rotation", NumberRange.new(0, 360))
  soft(I[281], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[281], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[281], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0.2), NumberSequenceKeypoint.new(1, 1.9, 0.4)}))
  soft(I[281], "Speed", NumberRange.new(10.329, 20.6581))
  I[281].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[281], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[281].Rate = 0
  I[281].Parent = I[280]
  I[282] = meshPart(assets, "sim:dome"); I[282].Name = "CatchFDome"
  I[282]:SetAttribute("SimPath", "CatchFDome")
  soft(I[282], "CFrame", CFrame.new(1, 0.1, -0.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[282], "Size", Vector3.new(2, 1, 2))
  soft(I[282], "Color", Color3.new(1, 1, 1))
  soft(I[282], "Material", Enum.Material.SmoothPlastic)
  soft(I[282], "Transparency", 1)
  pcall(function() I[282].DoubleSided = true end)
  I[282].Anchored = true; I[282].CanCollide = false; I[282].CanQuery = false; I[282].CanTouch = false; I[282].CastShadow = false
  I[282].Parent = folder
  I[283] = Instance.new("SurfaceAppearance"); I[283].Name = "Look"
  I[283]:SetAttribute("SimPath", "CatchFDome.Look")
  soft(I[283], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[283], "Color", Color3.new(1, 0.62, 0.12))
  I[283].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[283], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[283], "EmissiveStrength", 2.5)
  soft(I[283], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[283].Parent = I[282]
  I[284] = meshPart(assets, "sim:dome"); I[284].Name = "CatchFShell"
  I[284]:SetAttribute("SimPath", "CatchFShell")
  soft(I[284], "CFrame", CFrame.new(1, 0.1, -0.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[284], "Size", Vector3.new(2, 1, 2))
  soft(I[284], "Color", Color3.new(0.75, 0.2, 0.01))
  soft(I[284], "Material", Enum.Material.Neon)
  soft(I[284], "Transparency", 1)
  pcall(function() I[284].DoubleSided = true end)
  I[284].Anchored = true; I[284].CanCollide = false; I[284].CanQuery = false; I[284].CanTouch = false; I[284].CastShadow = false
  I[284].Parent = folder
  I[285] = meshPart(assets, "sim:of_gear_a"); I[285].Name = "Gear0"
  I[285]:SetAttribute("SimPath", "Gear0")
  soft(I[285], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[285], "Size", Vector3.new(1.4119, 0.2334, 1.3973))
  soft(I[285], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[285], "Material", Enum.Material.SmoothPlastic)
  soft(I[285], "Transparency", 1)
  pcall(function() I[285].DoubleSided = true end)
  I[285].Anchored = true; I[285].CanCollide = false; I[285].CanQuery = false; I[285].CanTouch = false; I[285].CastShadow = false
  I[285].Parent = folder
  I[286] = Instance.new("ParticleEmitter"); I[286].Name = "Tail"
  I[286]:SetAttribute("SimPath", "Gear0.Tail")
  soft(I[286], "Brightness", 3)
  soft(I[286], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[286], "Enabled", true)
  soft(I[286], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[286], "LightEmission", 1)
  soft(I[286], "LightInfluence", 0)
  soft(I[286], "Rate", 0)
  soft(I[286], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2829, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[286], "Speed", NumberRange.new(0, 0))
  I[286].Texture = tex(assets, "sim:glow_soft")
  I[286].Rate = 0
  I[286].Parent = I[285]
  I[287] = meshPart(assets, "sim:of_gear_a"); I[287].Name = "Gear0Glow"
  I[287]:SetAttribute("SimPath", "Gear0Glow")
  soft(I[287], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[287], "Size", Vector3.new(1.4825, 0.2451, 1.4672))
  soft(I[287], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[287], "Material", Enum.Material.Neon)
  soft(I[287], "Transparency", 1)
  pcall(function() I[287].DoubleSided = true end)
  I[287].Anchored = true; I[287].CanCollide = false; I[287].CanQuery = false; I[287].CanTouch = false; I[287].CastShadow = false
  I[287].Parent = folder
  I[288] = meshPart(assets, "sim:of_gear_b"); I[288].Name = "Gear1"
  I[288]:SetAttribute("SimPath", "Gear1")
  soft(I[288], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[288], "Size", Vector3.new(1.6298, 0.245, 1.6298))
  soft(I[288], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[288], "Material", Enum.Material.SmoothPlastic)
  soft(I[288], "Transparency", 1)
  pcall(function() I[288].DoubleSided = true end)
  I[288].Anchored = true; I[288].CanCollide = false; I[288].CanQuery = false; I[288].CanTouch = false; I[288].CastShadow = false
  I[288].Parent = folder
  I[289] = Instance.new("ParticleEmitter"); I[289].Name = "Tail"
  I[289]:SetAttribute("SimPath", "Gear1.Tail")
  soft(I[289], "Brightness", 3)
  soft(I[289], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[289], "Enabled", true)
  soft(I[289], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[289], "LightEmission", 1)
  soft(I[289], "LightInfluence", 0)
  soft(I[289], "Rate", 0)
  soft(I[289], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3266, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[289], "Speed", NumberRange.new(0, 0))
  I[289].Texture = tex(assets, "sim:glow_soft")
  I[289].Rate = 0
  I[289].Parent = I[288]
  I[290] = meshPart(assets, "sim:of_gear_b"); I[290].Name = "Gear1Glow"
  I[290]:SetAttribute("SimPath", "Gear1Glow")
  soft(I[290], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[290], "Size", Vector3.new(1.7113, 0.2572, 1.7113))
  soft(I[290], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[290], "Material", Enum.Material.Neon)
  soft(I[290], "Transparency", 1)
  pcall(function() I[290].DoubleSided = true end)
  I[290].Anchored = true; I[290].CanCollide = false; I[290].CanQuery = false; I[290].CanTouch = false; I[290].CastShadow = false
  I[290].Parent = folder
  I[291] = meshPart(assets, "sim:of_gear_a"); I[291].Name = "Gear2"
  I[291]:SetAttribute("SimPath", "Gear2")
  soft(I[291], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[291], "Size", Vector3.new(1.2872, 0.2128, 1.2739))
  soft(I[291], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[291], "Material", Enum.Material.SmoothPlastic)
  soft(I[291], "Transparency", 1)
  pcall(function() I[291].DoubleSided = true end)
  I[291].Anchored = true; I[291].CanCollide = false; I[291].CanQuery = false; I[291].CanTouch = false; I[291].CastShadow = false
  I[291].Parent = folder
  I[292] = Instance.new("ParticleEmitter"); I[292].Name = "Tail"
  I[292]:SetAttribute("SimPath", "Gear2.Tail")
  soft(I[292], "Brightness", 3)
  soft(I[292], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[292], "Enabled", true)
  soft(I[292], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[292], "LightEmission", 1)
  soft(I[292], "LightInfluence", 0)
  soft(I[292], "Rate", 0)
  soft(I[292], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2579, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[292], "Speed", NumberRange.new(0, 0))
  I[292].Texture = tex(assets, "sim:glow_soft")
  I[292].Rate = 0
  I[292].Parent = I[291]
  I[293] = meshPart(assets, "sim:of_gear_a"); I[293].Name = "Gear2Glow"
  I[293]:SetAttribute("SimPath", "Gear2Glow")
  soft(I[293], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[293], "Size", Vector3.new(1.3515, 0.2234, 1.3376))
  soft(I[293], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[293], "Material", Enum.Material.Neon)
  soft(I[293], "Transparency", 1)
  pcall(function() I[293].DoubleSided = true end)
  I[293].Anchored = true; I[293].CanCollide = false; I[293].CanQuery = false; I[293].CanTouch = false; I[293].CastShadow = false
  I[293].Parent = folder
  I[294] = meshPart(assets, "sim:of_gear_b"); I[294].Name = "Gear3"
  I[294]:SetAttribute("SimPath", "Gear3")
  soft(I[294], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[294], "Size", Vector3.new(0.9889, 0.1486, 0.9889))
  soft(I[294], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[294], "Material", Enum.Material.SmoothPlastic)
  soft(I[294], "Transparency", 1)
  pcall(function() I[294].DoubleSided = true end)
  I[294].Anchored = true; I[294].CanCollide = false; I[294].CanQuery = false; I[294].CanTouch = false; I[294].CastShadow = false
  I[294].Parent = folder
  I[295] = Instance.new("ParticleEmitter"); I[295].Name = "Tail"
  I[295]:SetAttribute("SimPath", "Gear3.Tail")
  soft(I[295], "Brightness", 3)
  soft(I[295], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[295], "Enabled", true)
  soft(I[295], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[295], "LightEmission", 1)
  soft(I[295], "LightInfluence", 0)
  soft(I[295], "Rate", 0)
  soft(I[295], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1982, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[295], "Speed", NumberRange.new(0, 0))
  I[295].Texture = tex(assets, "sim:glow_soft")
  I[295].Rate = 0
  I[295].Parent = I[294]
  I[296] = meshPart(assets, "sim:of_gear_b"); I[296].Name = "Gear3Glow"
  I[296]:SetAttribute("SimPath", "Gear3Glow")
  soft(I[296], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[296], "Size", Vector3.new(1.0383, 0.1561, 1.0383))
  soft(I[296], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[296], "Material", Enum.Material.Neon)
  soft(I[296], "Transparency", 1)
  pcall(function() I[296].DoubleSided = true end)
  I[296].Anchored = true; I[296].CanCollide = false; I[296].CanQuery = false; I[296].CanTouch = false; I[296].CastShadow = false
  I[296].Parent = folder
  I[297] = meshPart(assets, "sim:of_gear_a"); I[297].Name = "Gear4"
  I[297]:SetAttribute("SimPath", "Gear4")
  soft(I[297], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[297], "Size", Vector3.new(1.5401, 0.2546, 1.5242))
  soft(I[297], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[297], "Material", Enum.Material.SmoothPlastic)
  soft(I[297], "Transparency", 1)
  pcall(function() I[297].DoubleSided = true end)
  I[297].Anchored = true; I[297].CanCollide = false; I[297].CanQuery = false; I[297].CanTouch = false; I[297].CastShadow = false
  I[297].Parent = folder
  I[298] = Instance.new("ParticleEmitter"); I[298].Name = "Tail"
  I[298]:SetAttribute("SimPath", "Gear4.Tail")
  soft(I[298], "Brightness", 3)
  soft(I[298], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[298], "Enabled", true)
  soft(I[298], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[298], "LightEmission", 1)
  soft(I[298], "LightInfluence", 0)
  soft(I[298], "Rate", 0)
  soft(I[298], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3086, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[298], "Speed", NumberRange.new(0, 0))
  I[298].Texture = tex(assets, "sim:glow_soft")
  I[298].Rate = 0
  I[298].Parent = I[297]
  I[299] = meshPart(assets, "sim:of_gear_a"); I[299].Name = "Gear4Glow"
  I[299]:SetAttribute("SimPath", "Gear4Glow")
  soft(I[299], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[299], "Size", Vector3.new(1.6171, 0.2673, 1.6004))
  soft(I[299], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[299], "Material", Enum.Material.Neon)
  soft(I[299], "Transparency", 1)
  pcall(function() I[299].DoubleSided = true end)
  I[299].Anchored = true; I[299].CanCollide = false; I[299].CanQuery = false; I[299].CanTouch = false; I[299].CastShadow = false
  I[299].Parent = folder
  I[300] = meshPart(assets, "sim:of_gear_b"); I[300].Name = "Gear5"
  I[300]:SetAttribute("SimPath", "Gear5")
  soft(I[300], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[300], "Size", Vector3.new(1.3999, 0.2104, 1.3999))
  soft(I[300], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[300], "Material", Enum.Material.SmoothPlastic)
  soft(I[300], "Transparency", 1)
  pcall(function() I[300].DoubleSided = true end)
  I[300].Anchored = true; I[300].CanCollide = false; I[300].CanQuery = false; I[300].CanTouch = false; I[300].CastShadow = false
  I[300].Parent = folder
  I[301] = Instance.new("ParticleEmitter"); I[301].Name = "Tail"
  I[301]:SetAttribute("SimPath", "Gear5.Tail")
  soft(I[301], "Brightness", 3)
  soft(I[301], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[301], "Enabled", true)
  soft(I[301], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[301], "LightEmission", 1)
  soft(I[301], "LightInfluence", 0)
  soft(I[301], "Rate", 0)
  soft(I[301], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2805, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[301], "Speed", NumberRange.new(0, 0))
  I[301].Texture = tex(assets, "sim:glow_soft")
  I[301].Rate = 0
  I[301].Parent = I[300]
  I[302] = meshPart(assets, "sim:of_gear_b"); I[302].Name = "Gear5Glow"
  I[302]:SetAttribute("SimPath", "Gear5Glow")
  soft(I[302], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[302], "Size", Vector3.new(1.4699, 0.2209, 1.4699))
  soft(I[302], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[302], "Material", Enum.Material.Neon)
  soft(I[302], "Transparency", 1)
  pcall(function() I[302].DoubleSided = true end)
  I[302].Anchored = true; I[302].CanCollide = false; I[302].CanQuery = false; I[302].CanTouch = false; I[302].CastShadow = false
  I[302].Parent = folder
  I[303] = meshPart(assets, "sim:of_gear_a"); I[303].Name = "Gear6"
  I[303]:SetAttribute("SimPath", "Gear6")
  soft(I[303], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[303], "Size", Vector3.new(1.2895, 0.2132, 1.2762))
  soft(I[303], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[303], "Material", Enum.Material.SmoothPlastic)
  soft(I[303], "Transparency", 1)
  pcall(function() I[303].DoubleSided = true end)
  I[303].Anchored = true; I[303].CanCollide = false; I[303].CanQuery = false; I[303].CanTouch = false; I[303].CastShadow = false
  I[303].Parent = folder
  I[304] = Instance.new("ParticleEmitter"); I[304].Name = "Tail"
  I[304]:SetAttribute("SimPath", "Gear6.Tail")
  soft(I[304], "Brightness", 3)
  soft(I[304], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[304], "Enabled", true)
  soft(I[304], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[304], "LightEmission", 1)
  soft(I[304], "LightInfluence", 0)
  soft(I[304], "Rate", 0)
  soft(I[304], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2584, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[304], "Speed", NumberRange.new(0, 0))
  I[304].Texture = tex(assets, "sim:glow_soft")
  I[304].Rate = 0
  I[304].Parent = I[303]
  I[305] = meshPart(assets, "sim:of_gear_a"); I[305].Name = "Gear6Glow"
  I[305]:SetAttribute("SimPath", "Gear6Glow")
  soft(I[305], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[305], "Size", Vector3.new(1.354, 0.2238, 1.34))
  soft(I[305], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[305], "Material", Enum.Material.Neon)
  soft(I[305], "Transparency", 1)
  pcall(function() I[305].DoubleSided = true end)
  I[305].Anchored = true; I[305].CanCollide = false; I[305].CanQuery = false; I[305].CanTouch = false; I[305].CastShadow = false
  I[305].Parent = folder
  I[306] = meshPart(assets, "sim:of_gear_b"); I[306].Name = "Gear7"
  I[306]:SetAttribute("SimPath", "Gear7")
  soft(I[306], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[306], "Size", Vector3.new(1.7079, 0.2567, 1.7079))
  soft(I[306], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[306], "Material", Enum.Material.SmoothPlastic)
  soft(I[306], "Transparency", 1)
  pcall(function() I[306].DoubleSided = true end)
  I[306].Anchored = true; I[306].CanCollide = false; I[306].CanQuery = false; I[306].CanTouch = false; I[306].CastShadow = false
  I[306].Parent = folder
  I[307] = Instance.new("ParticleEmitter"); I[307].Name = "Tail"
  I[307]:SetAttribute("SimPath", "Gear7.Tail")
  soft(I[307], "Brightness", 3)
  soft(I[307], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[307], "Enabled", true)
  soft(I[307], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[307], "LightEmission", 1)
  soft(I[307], "LightInfluence", 0)
  soft(I[307], "Rate", 0)
  soft(I[307], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3422, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[307], "Speed", NumberRange.new(0, 0))
  I[307].Texture = tex(assets, "sim:glow_soft")
  I[307].Rate = 0
  I[307].Parent = I[306]
  I[308] = meshPart(assets, "sim:of_gear_b"); I[308].Name = "Gear7Glow"
  I[308]:SetAttribute("SimPath", "Gear7Glow")
  soft(I[308], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[308], "Size", Vector3.new(1.7933, 0.2695, 1.7933))
  soft(I[308], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[308], "Material", Enum.Material.Neon)
  soft(I[308], "Transparency", 1)
  pcall(function() I[308].DoubleSided = true end)
  I[308].Anchored = true; I[308].CanCollide = false; I[308].CanQuery = false; I[308].CanTouch = false; I[308].CastShadow = false
  I[308].Parent = folder
  I[309] = meshPart(assets, "sim:of_gear_a"); I[309].Name = "Gear8"
  I[309]:SetAttribute("SimPath", "Gear8")
  soft(I[309], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[309], "Size", Vector3.new(1.7214, 0.2846, 1.7036))
  soft(I[309], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[309], "Material", Enum.Material.SmoothPlastic)
  soft(I[309], "Transparency", 1)
  pcall(function() I[309].DoubleSided = true end)
  I[309].Anchored = true; I[309].CanCollide = false; I[309].CanQuery = false; I[309].CanTouch = false; I[309].CastShadow = false
  I[309].Parent = folder
  I[310] = Instance.new("ParticleEmitter"); I[310].Name = "Tail"
  I[310]:SetAttribute("SimPath", "Gear8.Tail")
  soft(I[310], "Brightness", 3)
  soft(I[310], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[310], "Enabled", true)
  soft(I[310], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[310], "LightEmission", 1)
  soft(I[310], "LightInfluence", 0)
  soft(I[310], "Rate", 0)
  soft(I[310], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.345, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[310], "Speed", NumberRange.new(0, 0))
  I[310].Texture = tex(assets, "sim:glow_soft")
  I[310].Rate = 0
  I[310].Parent = I[309]
  I[311] = meshPart(assets, "sim:of_gear_a"); I[311].Name = "Gear8Glow"
  I[311]:SetAttribute("SimPath", "Gear8Glow")
  soft(I[311], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[311], "Size", Vector3.new(1.8075, 0.2988, 1.7888))
  soft(I[311], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[311], "Material", Enum.Material.Neon)
  soft(I[311], "Transparency", 1)
  pcall(function() I[311].DoubleSided = true end)
  I[311].Anchored = true; I[311].CanCollide = false; I[311].CanQuery = false; I[311].CanTouch = false; I[311].CastShadow = false
  I[311].Parent = folder
  I[312] = meshPart(assets, "sim:of_gear_b"); I[312].Name = "Gear9"
  I[312]:SetAttribute("SimPath", "Gear9")
  soft(I[312], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[312], "Size", Vector3.new(1.0508, 0.1579, 1.0508))
  soft(I[312], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[312], "Material", Enum.Material.SmoothPlastic)
  soft(I[312], "Transparency", 1)
  pcall(function() I[312].DoubleSided = true end)
  I[312].Anchored = true; I[312].CanCollide = false; I[312].CanQuery = false; I[312].CanTouch = false; I[312].CastShadow = false
  I[312].Parent = folder
  I[313] = Instance.new("ParticleEmitter"); I[313].Name = "Tail"
  I[313]:SetAttribute("SimPath", "Gear9.Tail")
  soft(I[313], "Brightness", 3)
  soft(I[313], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[313], "Enabled", true)
  soft(I[313], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[313], "LightEmission", 1)
  soft(I[313], "LightInfluence", 0)
  soft(I[313], "Rate", 0)
  soft(I[313], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2106, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[313], "Speed", NumberRange.new(0, 0))
  I[313].Texture = tex(assets, "sim:glow_soft")
  I[313].Rate = 0
  I[313].Parent = I[312]
  I[314] = meshPart(assets, "sim:of_gear_b"); I[314].Name = "Gear9Glow"
  I[314]:SetAttribute("SimPath", "Gear9Glow")
  soft(I[314], "CFrame", CFrame.new(0, 2.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[314], "Size", Vector3.new(1.1034, 0.1658, 1.1034))
  soft(I[314], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[314], "Material", Enum.Material.Neon)
  soft(I[314], "Transparency", 1)
  pcall(function() I[314].DoubleSided = true end)
  I[314].Anchored = true; I[314].CanCollide = false; I[314].CanQuery = false; I[314].CanTouch = false; I[314].CastShadow = false
  I[314].Parent = folder
  I[315] = meshPart(assets, "sim:of_bolt"); I[315].Name = "GearBolt0"
  I[315]:SetAttribute("SimPath", "GearBolt0")
  soft(I[315], "CFrame", CFrame.new(0.0531, 2.622, 0.1247, 0.9164, 0, 0.4002, -0.2843, -0.7039, 0.6509, 0.2817, -0.7103, -0.6451))
  soft(I[315], "Size", Vector3.new(0.2559, 0.39, 0.2955))
  soft(I[315], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[315], "Material", Enum.Material.SmoothPlastic)
  soft(I[315], "Transparency", 1)
  pcall(function() I[315].DoubleSided = true end)
  I[315].Anchored = true; I[315].CanCollide = false; I[315].CanQuery = false; I[315].CanTouch = false; I[315].CastShadow = false
  I[315].Parent = folder
  I[316] = meshPart(assets, "sim:of_bolt"); I[316].Name = "GearBolt1"
  I[316]:SetAttribute("SimPath", "GearBolt1")
  soft(I[316], "CFrame", CFrame.new(0.0278, 2.8448, 0.2057, 0.0517, 0, -0.9987, -0.391, 0.9202, -0.0202, 0.9189, 0.3916, 0.0476))
  soft(I[316], "Size", Vector3.new(0.3486, 0.5314, 0.4026))
  soft(I[316], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[316], "Material", Enum.Material.SmoothPlastic)
  soft(I[316], "Transparency", 1)
  pcall(function() I[316].DoubleSided = true end)
  I[316].Anchored = true; I[316].CanCollide = false; I[316].CanQuery = false; I[316].CanTouch = false; I[316].CastShadow = false
  I[316].Parent = folder
  I[317] = meshPart(assets, "sim:of_bolt"); I[317].Name = "GearBolt2"
  I[317]:SetAttribute("SimPath", "GearBolt2")
  soft(I[317], "CFrame", CFrame.new(0.5227, 2.9273, -0.4831, 0.2059, 0, 0.9786, 0.738, 0.6567, -0.1553, -0.6427, 0.7541, 0.1352))
  soft(I[317], "Size", Vector3.new(0.2863, 0.4364, 0.3306))
  soft(I[317], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[317], "Material", Enum.Material.SmoothPlastic)
  soft(I[317], "Transparency", 1)
  pcall(function() I[317].DoubleSided = true end)
  I[317].Anchored = true; I[317].CanCollide = false; I[317].CanQuery = false; I[317].CanTouch = false; I[317].CastShadow = false
  I[317].Parent = folder
  I[318] = meshPart(assets, "sim:of_bolt"); I[318].Name = "GearBolt3"
  I[318]:SetAttribute("SimPath", "GearBolt3")
  soft(I[318], "CFrame", CFrame.new(0.4277, 2.9946, 0.2055, 0.6405, 0, -0.768, -0.6563, 0.5193, -0.5474, 0.3988, 0.8546, 0.3326))
  soft(I[318], "Size", Vector3.new(0.3576, 0.5451, 0.4129))
  soft(I[318], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[318], "Material", Enum.Material.SmoothPlastic)
  soft(I[318], "Transparency", 1)
  pcall(function() I[318].DoubleSided = true end)
  I[318].Anchored = true; I[318].CanCollide = false; I[318].CanQuery = false; I[318].CanTouch = false; I[318].CastShadow = false
  I[318].Parent = folder
  I[319] = meshPart(assets, "sim:of_bolt"); I[319].Name = "GearBolt4"
  I[319]:SetAttribute("SimPath", "GearBolt4")
  soft(I[319], "CFrame", CFrame.new(0.3607, 2.6463, -0.4191, 0.1178, 0, -0.993, -0.9555, -0.2723, -0.1133, -0.2704, 0.9622, -0.0321))
  soft(I[319], "Size", Vector3.new(0.2339, 0.3565, 0.27))
  soft(I[319], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[319], "Material", Enum.Material.SmoothPlastic)
  soft(I[319], "Transparency", 1)
  pcall(function() I[319].DoubleSided = true end)
  I[319].Anchored = true; I[319].CanCollide = false; I[319].CanQuery = false; I[319].CanTouch = false; I[319].CastShadow = false
  I[319].Parent = folder
  I[320] = meshPart(assets, "sim:of_bolt"); I[320].Name = "GearBolt5"
  I[320]:SetAttribute("SimPath", "GearBolt5")
  soft(I[320], "CFrame", CFrame.new(0.1197, 2.4188, -0.3631, -0.7686, 0, -0.6397, -0.3497, -0.8373, 0.4202, -0.5356, 0.5467, 0.6436))
  soft(I[320], "Size", Vector3.new(0.2322, 0.3539, 0.2681))
  soft(I[320], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[320], "Material", Enum.Material.SmoothPlastic)
  soft(I[320], "Transparency", 1)
  pcall(function() I[320].DoubleSided = true end)
  I[320].Anchored = true; I[320].CanCollide = false; I[320].CanQuery = false; I[320].CanTouch = false; I[320].CastShadow = false
  I[320].Parent = folder
  I[321] = meshPart(assets, "sim:of_bolt"); I[321].Name = "GearBolt6"
  I[321]:SetAttribute("SimPath", "GearBolt6")
  soft(I[321], "CFrame", CFrame.new(0.1442, 2.9644, 0.0084, -0.1855, 0, -0.9827, -0.4117, -0.908, 0.0777, -0.8922, 0.419, 0.1684))
  soft(I[321], "Size", Vector3.new(0.3032, 0.4621, 0.3501))
  soft(I[321], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[321], "Material", Enum.Material.SmoothPlastic)
  soft(I[321], "Transparency", 1)
  pcall(function() I[321].DoubleSided = true end)
  I[321].Anchored = true; I[321].CanCollide = false; I[321].CanQuery = false; I[321].CanTouch = false; I[321].CastShadow = false
  I[321].Parent = folder
  I[322] = meshPart(assets, "sim:of_bolt"); I[322].Name = "GearBolt7"
  I[322]:SetAttribute("SimPath", "GearBolt7")
  soft(I[322], "CFrame", CFrame.new(0.1528, 2.6798, 0.2151, -0.2672, 0, -0.9636, -0.7703, -0.6008, 0.2136, -0.579, 0.7994, 0.1605))
  soft(I[322], "Size", Vector3.new(0.2297, 0.3501, 0.2652))
  soft(I[322], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[322], "Material", Enum.Material.SmoothPlastic)
  soft(I[322], "Transparency", 1)
  pcall(function() I[322].DoubleSided = true end)
  I[322].Anchored = true; I[322].CanCollide = false; I[322].CanQuery = false; I[322].CanTouch = false; I[322].CastShadow = false
  I[322].Parent = folder
  I[323] = meshPart(assets, "sim:of_bolt"); I[323].Name = "GearBolt8"
  I[323]:SetAttribute("SimPath", "GearBolt8")
  soft(I[323], "CFrame", CFrame.new(0.1147, 2.5802, -0.1474, 0.9857, 0, 0.1683, -0.1667, 0.1395, 0.9761, -0.0235, -0.9902, 0.1375))
  soft(I[323], "Size", Vector3.new(0.2752, 0.4194, 0.3178))
  soft(I[323], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[323], "Material", Enum.Material.SmoothPlastic)
  soft(I[323], "Transparency", 1)
  pcall(function() I[323].DoubleSided = true end)
  I[323].Anchored = true; I[323].CanCollide = false; I[323].CanQuery = false; I[323].CanTouch = false; I[323].CastShadow = false
  I[323].Parent = folder
  I[324] = meshPart(assets, "sim:of_bolt"); I[324].Name = "GearBolt9"
  I[324]:SetAttribute("SimPath", "GearBolt9")
  soft(I[324], "CFrame", CFrame.new(0.4002, 2.6631, 0.4266, -0.5183, 0, 0.8552, 0.7476, 0.4857, 0.453, -0.4154, 0.8741, -0.2517))
  soft(I[324], "Size", Vector3.new(0.27, 0.4115, 0.3117))
  soft(I[324], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[324], "Material", Enum.Material.SmoothPlastic)
  soft(I[324], "Transparency", 1)
  pcall(function() I[324].DoubleSided = true end)
  I[324].Anchored = true; I[324].CanCollide = false; I[324].CanQuery = false; I[324].CanTouch = false; I[324].CastShadow = false
  I[324].Parent = folder
  I[325] = Instance.new("Part"); I[325].Name = "Lamp"
  I[325]:SetAttribute("SimPath", "Lamp")
  soft(I[325], "CFrame", CFrame.new(0, 5, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[325], "Size", Vector3.new(1, 1, 1))
  soft(I[325], "Transparency", 1)
  I[325].Anchored = true; I[325].CanCollide = false; I[325].CanQuery = false; I[325].CanTouch = false; I[325].CastShadow = false
  I[325].Parent = folder
  I[326] = Instance.new("PointLight"); I[326].Name = "L"
  I[326]:SetAttribute("SimPath", "Lamp.L")
  soft(I[326], "Brightness", 0)
  soft(I[326], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[326], "Enabled", true)
  soft(I[326], "Range", 32)
  I[326].Parent = I[325]
  I[327] = Instance.new("Part"); I[327].Name = "Lamp2"
  I[327]:SetAttribute("SimPath", "Lamp2")
  soft(I[327], "CFrame", CFrame.new(1, 4, -3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[327], "Size", Vector3.new(1, 1, 1))
  soft(I[327], "Transparency", 1)
  I[327].Anchored = true; I[327].CanCollide = false; I[327].CanQuery = false; I[327].CanTouch = false; I[327].CastShadow = false
  I[327].Parent = folder
  I[328] = Instance.new("PointLight"); I[328].Name = "L"
  I[328]:SetAttribute("SimPath", "Lamp2.L")
  soft(I[328], "Brightness", 0)
  soft(I[328], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[328], "Enabled", true)
  soft(I[328], "Range", 26)
  I[328].Parent = I[327]
  I[329] = Instance.new("Part"); I[329].Name = "Late0"
  I[329]:SetAttribute("SimPath", "Late0")
  soft(I[329], "CFrame", CFrame.new(0, 1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[329], "Size", Vector3.new(9, 2.4, 9))
  soft(I[329], "Transparency", 1)
  I[329].Anchored = true; I[329].CanCollide = false; I[329].CanQuery = false; I[329].CanTouch = false; I[329].CastShadow = false
  I[329].Parent = folder
  I[330] = Instance.new("ParticleEmitter"); I[330].Name = "Mote"
  I[330]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[330], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[330], "Brightness", 6)
  soft(I[330], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[330], "Drag", 0.6)
  soft(I[330], "Enabled", true)
  soft(I[330], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[330], "LightEmission", 1)
  soft(I[330], "LightInfluence", 0)
  soft(I[330], "Rate", 0)
  soft(I[330], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[330], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[330], "Speed", NumberRange.new(0.4, 1.6))
  I[330].Texture = tex(assets, "sim:glow_soft")
  I[330].Rate = 0
  I[330].Parent = I[329]
  I[331] = Instance.new("ParticleEmitter"); I[331].Name = "Wink"
  I[331]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[331], "Brightness", 4)
  soft(I[331], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[331], "Enabled", true)
  soft(I[331], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[331], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[331], "FlipbookStartRandom", true)
  soft(I[331], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[331], "LightEmission", 0.9)
  soft(I[331], "LightInfluence", 0)
  soft(I[331], "Rate", 0)
  soft(I[331], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[331], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[331], "Speed", NumberRange.new(0.1, 0.1))
  I[331].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[331], "ZOffset", 2)
  I[331].Rate = 0
  I[331].Parent = I[329]
  I[332] = Instance.new("Part"); I[332].Name = "Late0Floor"
  I[332]:SetAttribute("SimPath", "Late0Floor")
  soft(I[332], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[332], "Size", Vector3.new(1, 1, 1))
  soft(I[332], "Transparency", 1)
  I[332].Anchored = true; I[332].CanCollide = false; I[332].CanQuery = false; I[332].CanTouch = false; I[332].CastShadow = false
  I[332].Parent = folder
  I[333] = Instance.new("Attachment"); I[333].Name = "A"
  I[333]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[333], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[333].Parent = I[332]
  I[334] = Instance.new("ParticleEmitter"); I[334].Name = "Ring"
  I[334]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[334], "Brightness", 4)
  soft(I[334], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[334], "Enabled", true)
  soft(I[334], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[334], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[334], "FlipbookBlendFrames", false)
  soft(I[334], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[334], "LightEmission", 0.4)
  soft(I[334], "LightInfluence", 0)
  soft(I[334], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[334], "Rate", 0)
  soft(I[334], "Rotation", NumberRange.new(0, 360))
  soft(I[334], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[334], "Speed", NumberRange.new(0.01, 0.01))
  I[334].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[334], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[334].Rate = 0
  I[334].Parent = I[333]
  I[335] = Instance.new("ParticleEmitter"); I[335].Name = "Pool"
  I[335]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[335], "Brightness", 2)
  soft(I[335], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[335], "Enabled", true)
  soft(I[335], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[335], "LightEmission", 0.8)
  soft(I[335], "LightInfluence", 0)
  soft(I[335], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[335], "Rate", 0)
  soft(I[335], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[335], "Speed", NumberRange.new(0.01, 0.01))
  I[335].Texture = tex(assets, "sim:glow_falloff")
  soft(I[335], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[335].Rate = 0
  I[335].Parent = I[333]
  I[336] = Instance.new("Part"); I[336].Name = "Late1"
  I[336]:SetAttribute("SimPath", "Late1")
  soft(I[336], "CFrame", CFrame.new(0, 1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[336], "Size", Vector3.new(9, 2.4, 9))
  soft(I[336], "Transparency", 1)
  I[336].Anchored = true; I[336].CanCollide = false; I[336].CanQuery = false; I[336].CanTouch = false; I[336].CastShadow = false
  I[336].Parent = folder
  I[337] = Instance.new("ParticleEmitter"); I[337].Name = "Mote"
  I[337]:SetAttribute("SimPath", "Late1.Mote")
  soft(I[337], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[337], "Brightness", 6)
  soft(I[337], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[337], "Drag", 0.6)
  soft(I[337], "Enabled", true)
  soft(I[337], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[337], "LightEmission", 1)
  soft(I[337], "LightInfluence", 0)
  soft(I[337], "Rate", 0)
  soft(I[337], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[337], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[337], "Speed", NumberRange.new(0.4, 1.6))
  I[337].Texture = tex(assets, "sim:glow_soft")
  I[337].Rate = 0
  I[337].Parent = I[336]
  I[338] = Instance.new("ParticleEmitter"); I[338].Name = "Wink"
  I[338]:SetAttribute("SimPath", "Late1.Wink")
  soft(I[338], "Brightness", 4)
  soft(I[338], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[338], "Enabled", true)
  soft(I[338], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[338], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[338], "FlipbookStartRandom", true)
  soft(I[338], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[338], "LightEmission", 0.9)
  soft(I[338], "LightInfluence", 0)
  soft(I[338], "Rate", 0)
  soft(I[338], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[338], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[338], "Speed", NumberRange.new(0.1, 0.1))
  I[338].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[338], "ZOffset", 2)
  I[338].Rate = 0
  I[338].Parent = I[336]
  I[339] = Instance.new("Part"); I[339].Name = "Late1Floor"
  I[339]:SetAttribute("SimPath", "Late1Floor")
  soft(I[339], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[339], "Size", Vector3.new(1, 1, 1))
  soft(I[339], "Transparency", 1)
  I[339].Anchored = true; I[339].CanCollide = false; I[339].CanQuery = false; I[339].CanTouch = false; I[339].CastShadow = false
  I[339].Parent = folder
  I[340] = Instance.new("Attachment"); I[340].Name = "A"
  I[340]:SetAttribute("SimPath", "Late1Floor.A")
  soft(I[340], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[340].Parent = I[339]
  I[341] = Instance.new("ParticleEmitter"); I[341].Name = "Ring"
  I[341]:SetAttribute("SimPath", "Late1Floor.A.Ring")
  soft(I[341], "Brightness", 4)
  soft(I[341], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[341], "Enabled", true)
  soft(I[341], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[341], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[341], "FlipbookBlendFrames", false)
  soft(I[341], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[341], "LightEmission", 0.4)
  soft(I[341], "LightInfluence", 0)
  soft(I[341], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[341], "Rate", 0)
  soft(I[341], "Rotation", NumberRange.new(0, 360))
  soft(I[341], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[341], "Speed", NumberRange.new(0.01, 0.01))
  I[341].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[341], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[341].Rate = 0
  I[341].Parent = I[340]
  I[342] = Instance.new("ParticleEmitter"); I[342].Name = "Pool"
  I[342]:SetAttribute("SimPath", "Late1Floor.A.Pool")
  soft(I[342], "Brightness", 2)
  soft(I[342], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[342], "Enabled", true)
  soft(I[342], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[342], "LightEmission", 0.8)
  soft(I[342], "LightInfluence", 0)
  soft(I[342], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[342], "Rate", 0)
  soft(I[342], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[342], "Speed", NumberRange.new(0.01, 0.01))
  I[342].Texture = tex(assets, "sim:glow_falloff")
  soft(I[342], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[342].Rate = 0
  I[342].Parent = I[340]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind0.T0" then I[21].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind0.T1" then I[21].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind1.T0" then I[25].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind1.T1" then I[25].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind2.T0" then I[29].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind2.T1" then I[29].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind3.T0" then I[33].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind3.T1" then I[33].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind4.T0" then I[37].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind4.T1" then I[37].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind5.T0" then I[41].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind5.T1" then I[41].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly0.T0" then I[45].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly0.T1" then I[45].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly1.T0" then I[52].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly1.T1" then I[52].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly2.T0" then I[59].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly2.T1" then I[59].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly3.T0" then I[66].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly3.T1" then I[66].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly4.T0" then I[73].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly4.T1" then I[73].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly5.T0" then I[80].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly5.T1" then I[80].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly6.T0" then I[87].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly6.T1" then I[87].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly7.T0" then I[94].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly7.T1" then I[94].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly8.T0" then I[101].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly8.T1" then I[101].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly9.T0" then I[108].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fly9.T1" then I[108].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[191].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[191].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[192].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[192].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[193].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[193].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T0" then I[197].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T1" then I[197].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T0" then I[201].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T1" then I[201].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T0" then I[205].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T1" then I[205].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T0" then I[209].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T1" then I[209].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist4.T0" then I[213].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist4.T1" then I[213].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Drop.T0" then I[259].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Drop.T1" then I[259].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(8.5, 6.8, -17), Vector3.new(0, 4.4, 0)); cam.FieldOfView = 56 end
  task.delay(0.0400, function() local x = find(h, "Dial0"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.0400, function() local x = find(h, "Dial0"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.52, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(17, 0.05, 17)}):Play() end)
  task.delay(0.0400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(72 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.0800, function() local x = find(h, "Great0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0800, function() local x = find(h, "Great0Glow"); if not x then return end; x.Transparency = 0.88 end)
  task.delay(0.0800, function() local x = find(h, "Great0"); x.Size = Vector3.new(0.2695, 0.0446, 0.2667); TweenService:Create(x, TweenInfo.new(0.44, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.3895, 0.891, 5.3339)}):Play() end)
  task.delay(0.0800, function() local x = find(h, "Great0Glow"); x.Size = Vector3.new(0.2776, 0.0459, 0.2747); TweenService:Create(x, TweenInfo.new(0.44, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.5512, 0.9177, 5.4939)}):Play() end)
  task.delay(0.0800, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.0800, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.1800, function() local x = find(h, "Dial1"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.1800, function() local x = find(h, "Dial1"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.52, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12.24, 0.05, 12.24)}):Play() end)
  task.delay(0.1800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-180 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.2400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(72 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.2600, function() local x = find(h, "Great1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.2600, function() local x = find(h, "Great1Glow"); if not x then return end; x.Transparency = 0.88 end)
  task.delay(0.2600, function() local x = find(h, "Great1"); x.Size = Vector3.new(0.3294, 0.0495, 0.3294); TweenService:Create(x, TweenInfo.new(0.44, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(6.5871, 0.99, 6.5871)}):Play() end)
  task.delay(0.2600, function() local x = find(h, "Great1Glow"); x.Size = Vector3.new(0.3392, 0.051, 0.3392); TweenService:Create(x, TweenInfo.new(0.44, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(6.7847, 1.0197, 6.7847)}):Play() end)
  task.delay(0.2600, function() local x = find(h, "Great1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.2600, function() local x = find(h, "Great1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.3200, function() local x = find(h, "Dial2"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.3200, function() local x = find(h, "Dial2"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.52, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(6.12, 0.05, 6.12)}):Play() end)
  task.delay(0.3200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(360 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.3400, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.3400, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.3800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-180 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.4400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(72 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.4400, function() local x = find(h, "Great2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.4400, function() local x = find(h, "Great2Glow"); if not x then return end; x.Transparency = 0.88 end)
  task.delay(0.4400, function() local x = find(h, "Great2"); x.Size = Vector3.new(0.1896, 0.0314, 0.1877); TweenService:Create(x, TweenInfo.new(0.44, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3.7926, 0.627, 3.7535)}):Play() end)
  task.delay(0.4400, function() local x = find(h, "Great2Glow"); x.Size = Vector3.new(0.1953, 0.0323, 0.1933); TweenService:Create(x, TweenInfo.new(0.44, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3.9064, 0.6458, 3.8661)}):Play() end)
  task.delay(0.4400, function() local x = find(h, "Great2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.4400, function() local x = find(h, "Great2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.5000, function() local x = find(h, "Grind.A.Spray"); if not x then return end; x.Rate = 45.17 end)
  task.delay(0.5000, function() local x = find(h, "Grind.A.Spray"); if not x then return end; x.Enabled = true task.delay(0.7, function() local x = find(h, "Grind.A.Spray"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.5200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(360 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.5200, function() local x = find(h, "Great1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.5200, function() local x = find(h, "Great1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.5636, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.5636, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.5800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-180 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.6000, function() local x = find(h, "Wind0"); local P = {Vector3.new(6, 0.4, 0), Vector3.new(5.722, 0.456, 1.216), Vector3.new(5.207, 0.511, 2.318), Vector3.new(4.49, 0.567, 3.262), Vector3.new(3.613, 0.622, 4.013), Vector3.new(2.625, 0.678, 4.547), Vector3.new(1.576, 0.733, 4.85), Vector3.new(0.517, 0.789, 4.923), Vector3.new(-0.502, 0.844, 4.774), Vector3.new(-1.437, 0.9, 4.422), Vector3.new(-2.25, 0.956, 3.897), Vector3.new(-2.911, 1.011, 3.233), Vector3.new(-3.398, 1.067, 2.469), Vector3.new(-3.7, 1.122, 1.647), Vector3.new(-3.815, 1.178, 0.811), Vector3.new(-3.75, 1.233, 0), Vector3.new(-3.521, 1.289, -0.748), Vector3.new(-3.152, 1.344, -1.403), Vector3.new(-2.67, 1.4, -1.94), Vector3.new(-2.108, 1.456, -2.341), Vector3.new(-1.5, 1.511, -2.598), Vector3.new(-0.881, 1.567, -2.711), Vector3.new(-0.282, 1.622, -2.685), Vector3.new(0.267, 1.678, -2.536), Vector3.new(0.742, 1.733, -2.283), Vector3.new(1.125, 1.789, -1.949), Vector3.new(1.405, 1.844, -1.561), Vector3.new(1.578, 1.9, -1.146), Vector3.new(1.644, 1.956, -0.732), Vector3.new(1.614, 2.011, -0.343), Vector3.new(1.5, 2.067, 0), Vector3.new(1.32, 2.122, 0.281), Vector3.new(1.096, 2.178, 0.488), Vector3.new(0.849, 2.233, 0.617), Vector3.new(0.602, 2.289, 0.669), Vector3.new(0.375, 2.344, 0.65), Vector3.new(0.185, 2.4, 0.571)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.36, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6000, function() local x = find(h, "Wind0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.6000, function() local x = find(h, "Wind2"); local P = {Vector3.new(-3, 0.4, 5.196), Vector3.new(-3.914, 0.456, 4.347), Vector3.new(-4.611, 0.511, 3.35), Vector3.new(-5.07, 0.567, 2.257), Vector3.new(-5.282, 0.622, 1.123), Vector3.new(-5.25, 0.678, 0), Vector3.new(-4.989, 0.733, -1.06), Vector3.new(-4.522, 0.789, -2.013), Vector3.new(-3.883, 0.844, -2.821), Vector3.new(-3.111, 0.9, -3.456), Vector3.new(-2.25, 0.956, -3.897), Vector3.new(-1.344, 1.011, -4.137), Vector3.new(-0.439, 1.067, -4.177), Vector3.new(0.423, 1.122, -4.028), Vector3.new(1.205, 1.178, -3.709), Vector3.new(1.875, 1.233, -3.248), Vector3.new(2.409, 1.289, -2.675), Vector3.new(2.791, 1.344, -2.028), Vector3.new(3.015, 1.4, -1.342), Vector3.new(3.081, 1.456, -0.655), Vector3.new(3, 1.511, 0), Vector3.new(2.788, 1.567, 0.593), Vector3.new(2.467, 1.622, 1.098), Vector3.new(2.063, 1.678, 1.499), Vector3.new(1.606, 1.733, 1.784), Vector3.new(1.125, 1.789, 1.949), Vector3.new(0.649, 1.844, 1.997), Vector3.new(0.204, 1.9, 1.939), Vector3.new(-0.188, 1.956, 1.79), Vector3.new(-0.51, 2.011, 1.569), Vector3.new(-0.75, 2.067, 1.299), Vector3.new(-0.903, 2.122, 1.003), Vector3.new(-0.971, 2.178, 0.705), Vector3.new(-0.959, 2.233, 0.427), Vector3.new(-0.88, 2.289, 0.187), Vector3.new(-0.75, 2.344, 0), Vector3.new(-0.587, 2.4, -0.125)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.36, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6000, function() local x = find(h, "Wind2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.6000, function() local x = find(h, "Wind4"); local P = {Vector3.new(-3, 0.4, -5.196), Vector3.new(-1.808, 0.456, -5.564), Vector3.new(-0.596, 0.511, -5.669), Vector3.new(0.58, 0.567, -5.52), Vector3.new(1.669, 0.622, -5.136), Vector3.new(2.625, 0.678, -4.547), Vector3.new(3.413, 0.733, -3.79), Vector3.new(4.005, 0.789, -2.91), Vector3.new(4.385, 0.844, -1.952), Vector3.new(4.548, 0.9, -0.967), Vector3.new(4.5, 0.956, 0), Vector3.new(4.255, 1.011, 0.904), Vector3.new(3.837, 1.067, 1.708), Vector3.new(3.277, 1.122, 2.381), Vector3.new(2.61, 1.178, 2.898), Vector3.new(1.875, 1.233, 3.248), Vector3.new(1.112, 1.289, 3.424), Vector3.new(0.361, 1.344, 3.431), Vector3.new(-0.345, 1.4, 3.282), Vector3.new(-0.973, 1.456, 2.996), Vector3.new(-1.5, 1.511, 2.598), Vector3.new(-1.907, 1.567, 2.118), Vector3.new(-2.184, 1.622, 1.587), Vector3.new(-2.33, 1.678, 1.037), Vector3.new(-2.348, 1.733, 0.499), Vector3.new(-2.25, 1.789, 0), Vector3.new(-2.054, 1.844, -0.437), Vector3.new(-1.781, 1.9, -0.793), Vector3.new(-1.456, 1.956, -1.058), Vector3.new(-1.104, 2.011, -1.226), Vector3.new(-0.75, 2.067, -1.299), Vector3.new(-0.417, 2.122, -1.284), Vector3.new(-0.125, 2.178, -1.193), Vector3.new(0.11, 2.233, -1.044), Vector3.new(0.278, 2.289, -0.856), Vector3.new(0.375, 2.344, -0.65), Vector3.new(0.401, 2.4, -0.446)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.36, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6000, function() local x = find(h, "Wind4.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.6400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(72 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.7000, function() local x = find(h, "Great2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.7000, function() local x = find(h, "Great2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.7000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 90.35 end)
  task.delay(0.7000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(1.2, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7000, function() local x = find(h, "Wind1"); local P = {Vector3.new(3, 0.4, 5.196), Vector3.new(1.808, 0.456, 5.564), Vector3.new(0.596, 0.511, 5.669), Vector3.new(-0.58, 0.567, 5.52), Vector3.new(-1.669, 0.622, 5.136), Vector3.new(-2.625, 0.678, 4.547), Vector3.new(-3.413, 0.733, 3.79), Vector3.new(-4.005, 0.789, 2.91), Vector3.new(-4.385, 0.844, 1.952), Vector3.new(-4.548, 0.9, 0.967), Vector3.new(-4.5, 0.956, 0), Vector3.new(-4.255, 1.011, -0.904), Vector3.new(-3.837, 1.067, -1.708), Vector3.new(-3.277, 1.122, -2.381), Vector3.new(-2.61, 1.178, -2.898), Vector3.new(-1.875, 1.233, -3.248), Vector3.new(-1.112, 1.289, -3.424), Vector3.new(-0.361, 1.344, -3.431), Vector3.new(0.345, 1.4, -3.282), Vector3.new(0.973, 1.456, -2.996), Vector3.new(1.5, 1.511, -2.598), Vector3.new(1.907, 1.567, -2.118), Vector3.new(2.184, 1.622, -1.587), Vector3.new(2.33, 1.678, -1.037), Vector3.new(2.348, 1.733, -0.499), Vector3.new(2.25, 1.789, 0), Vector3.new(2.054, 1.844, 0.437), Vector3.new(1.781, 1.9, 0.793), Vector3.new(1.456, 1.956, 1.058), Vector3.new(1.104, 2.011, 1.226), Vector3.new(0.75, 2.067, 1.299), Vector3.new(0.417, 2.122, 1.284), Vector3.new(0.125, 2.178, 1.193), Vector3.new(-0.11, 2.233, 1.044), Vector3.new(-0.278, 2.289, 0.856), Vector3.new(-0.375, 2.344, 0.65), Vector3.new(-0.401, 2.4, 0.446)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3405, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7000, function() local x = find(h, "Wind1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7000, function() local x = find(h, "Wind3"); local P = {Vector3.new(-6, 0.4, 0), Vector3.new(-5.722, 0.456, -1.216), Vector3.new(-5.207, 0.511, -2.318), Vector3.new(-4.49, 0.567, -3.262), Vector3.new(-3.613, 0.622, -4.013), Vector3.new(-2.625, 0.678, -4.547), Vector3.new(-1.576, 0.733, -4.85), Vector3.new(-0.517, 0.789, -4.923), Vector3.new(0.502, 0.844, -4.774), Vector3.new(1.437, 0.9, -4.422), Vector3.new(2.25, 0.956, -3.897), Vector3.new(2.911, 1.011, -3.233), Vector3.new(3.398, 1.067, -2.469), Vector3.new(3.7, 1.122, -1.647), Vector3.new(3.815, 1.178, -0.811), Vector3.new(3.75, 1.233, 0), Vector3.new(3.521, 1.289, 0.748), Vector3.new(3.152, 1.344, 1.403), Vector3.new(2.67, 1.4, 1.94), Vector3.new(2.108, 1.456, 2.341), Vector3.new(1.5, 1.511, 2.598), Vector3.new(0.881, 1.567, 2.711), Vector3.new(0.282, 1.622, 2.685), Vector3.new(-0.267, 1.678, 2.536), Vector3.new(-0.742, 1.733, 2.283), Vector3.new(-1.125, 1.789, 1.949), Vector3.new(-1.405, 1.844, 1.561), Vector3.new(-1.578, 1.9, 1.146), Vector3.new(-1.644, 1.956, 0.732), Vector3.new(-1.614, 2.011, 0.343), Vector3.new(-1.5, 2.067, 0), Vector3.new(-1.32, 2.122, -0.281), Vector3.new(-1.096, 2.178, -0.488), Vector3.new(-0.849, 2.233, -0.617), Vector3.new(-0.602, 2.289, -0.669), Vector3.new(-0.375, 2.344, -0.65), Vector3.new(-0.185, 2.4, -0.571)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3405, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7000, function() local x = find(h, "Wind3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7000, function() local x = find(h, "Wind5"); local P = {Vector3.new(3, 0.4, -5.196), Vector3.new(3.914, 0.456, -4.347), Vector3.new(4.611, 0.511, -3.35), Vector3.new(5.07, 0.567, -2.257), Vector3.new(5.282, 0.622, -1.123), Vector3.new(5.25, 0.678, 0), Vector3.new(4.989, 0.733, 1.06), Vector3.new(4.522, 0.789, 2.013), Vector3.new(3.883, 0.844, 2.821), Vector3.new(3.111, 0.9, 3.456), Vector3.new(2.25, 0.956, 3.897), Vector3.new(1.344, 1.011, 4.137), Vector3.new(0.439, 1.067, 4.177), Vector3.new(-0.423, 1.122, 4.028), Vector3.new(-1.205, 1.178, 3.709), Vector3.new(-1.875, 1.233, 3.248), Vector3.new(-2.409, 1.289, 2.675), Vector3.new(-2.791, 1.344, 2.028), Vector3.new(-3.015, 1.4, 1.342), Vector3.new(-3.081, 1.456, 0.655), Vector3.new(-3, 1.511, 0), Vector3.new(-2.788, 1.567, -0.593), Vector3.new(-2.467, 1.622, -1.098), Vector3.new(-2.063, 1.678, -1.499), Vector3.new(-1.606, 1.733, -1.784), Vector3.new(-1.125, 1.789, -1.949), Vector3.new(-0.649, 1.844, -1.997), Vector3.new(-0.204, 1.9, -1.939), Vector3.new(0.188, 1.956, -1.79), Vector3.new(0.51, 2.011, -1.569), Vector3.new(0.75, 2.067, -1.299), Vector3.new(0.903, 2.122, -1.003), Vector3.new(0.971, 2.178, -0.705), Vector3.new(0.959, 2.233, -0.427), Vector3.new(0.88, 2.289, -0.187), Vector3.new(0.75, 2.344, 0), Vector3.new(0.587, 2.4, 0.125)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3405, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7000, function() local x = find(h, "Wind5.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(360 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.7436, function() local x = find(h, "Great1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.7436, function() local x = find(h, "Great1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.7558, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.7558, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.7800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-180 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.8400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(72 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.9200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(360 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(0.9200, function() local x = find(h, "Fly0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.9200, function() local x = find(h, "Fly0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.9200, function() local x = find(h, "Fly0"); local P = {Vector3.new(11, 5, 0), Vector3.new(6.6, 4.4, -3), Vector3.new(1, 0.8, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.9200, function() local x = find(h, "Fly0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.4); local ang = math.rad(600 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 0.4 then c:Disconnect() end end) end)
  task.delay(0.9212, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.9212, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.9236, function() local x = find(h, "Great2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.9236, function() local x = find(h, "Great2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.9358, function() local x = find(h, "Great1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.9358, function() local x = find(h, "Great1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(0.9800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-180 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.0100, function() local x = find(h, "Fly1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0100, function() local x = find(h, "Fly1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.0100, function() local x = find(h, "Fly1"); local P = {Vector3.new(-8.111330870953699, 8.370000000000001, 7.43009498606266), Vector3.new(-2.8404089809187667, 5.77, 6.6702381382613325), Vector3.new(-0.7373937155412454, 1.8960000000000001, 0.675463180551151)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.0100, function() local x = find(h, "Fly1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.4); local ang = math.rad(600 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 0.4 then c:Disconnect() end end) end)
  task.delay(1.0400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(72 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.0634, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.0634, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.1000, function() local x = find(h, "Fly2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1000, function() local x = find(h, "Fly2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.1000, function() local x = find(h, "Fly2"); local P = {Vector3.new(0.9624888178339104, 11.74, -10.957810697194247), Vector3.new(-2.411000535807176, 7.140000000000001, -6.8371833686348875), Vector3.new(0.0874989834394464, 2.9920000000000004, -0.9961646088358407)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.1000, function() local x = find(h, "Fly2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.4); local ang = math.rad(600 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 0.4 then c:Disconnect() end end) end)
  task.delay(1.1012, function() local x = find(h, "Great1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.1012, function() local x = find(h, "Great1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.1158, function() local x = find(h, "Great2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.1158, function() local x = find(h, "Great2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.1200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(360 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.1800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-180 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.1858, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.1858, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.1900, function() local x = find(h, "Fly3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.1900, function() local x = find(h, "Fly3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.1900, function() local x = find(h, "Fly3"); local P = {Vector3.new(6.691864459854807, 5.710000000000001, 8.73034650234068), Vector3.new(6.396122267460342, 5.11, 3.4131539578076424), Vector3.new(0.6083513145322552, 1.3680000000000003, 0.7936678638491527)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.1900, function() local x = find(h, "Fly3"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.4); local ang = math.rad(600 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 0.4 then c:Disconnect() end end) end)
  task.delay(1.2000, function() local x = find(h, "Grind.A.Spray"); if not x then return end; x.Rate = 120.46 end)
  task.delay(1.2000, function() local x = find(h, "Grind.A.Spray"); if not x then return end; x.Enabled = true task.delay(0.8, function() local x = find(h, "Grind.A.Spray"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.2400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(72 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.2434, function() local x = find(h, "Great1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.2434, function() local x = find(h, "Great1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.2800, function() local x = find(h, "Fly4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2800, function() local x = find(h, "Fly4.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.2800, function() local x = find(h, "Fly4"); local P = {Vector3.new(-10.831566413735397, 9.08, -1.917594593452776), Vector3.new(-7.021920191910177, 6.48, 1.803506811310715), Vector3.new(-0.984687855794127, 2.4640000000000004, -0.17432678122297965)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.2800, function() local x = find(h, "Fly4"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.4); local ang = math.rad(600 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 0.4 then c:Disconnect() end end) end)
  task.delay(1.2812, function() local x = find(h, "Great2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.2812, function() local x = find(h, "Great2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.2910, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.2910, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Tick0.A.Pop"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(360 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.3200, function() local x = find(h, "Fly0"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.3200, function() local x = find(h, "Fly0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.3658, function() local x = find(h, "Great1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.3658, function() local x = find(h, "Great1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.3700, function() local x = find(h, "Fly5"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3700, function() local x = find(h, "Fly5.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.3700, function() local x = find(h, "Fly5"); local P = {Vector3.new(9.282393546057413, 9.05, -5.9023020980047844), Vector3.new(3.9597173736331426, 4.450000000000001, -6.072943135000347), Vector3.new(0.8438539587324921, 0.8400000000000006, -0.5365729180004349)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3700, function() local x = find(h, "Fly5"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.4); local ang = math.rad(600 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 0.4 then c:Disconnect() end end) end)
  task.delay(1.3800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-180 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.3814, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.3814, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.3900, function() local x = find(h, "Tick1.A.Pop"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4100, function() local x = find(h, "Fly1"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.4100, function() local x = find(h, "Fly1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.4234, function() local x = find(h, "Great2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.4234, function() local x = find(h, "Great2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.4400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(72 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.4592, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.4592, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.4600, function() local x = find(h, "Fly6"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.4600, function() local x = find(h, "Fly6.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.4600, function() local x = find(h, "Fly6"); local P = {Vector3.new(-2.8579909183512955, 6.420000000000001, 10.622235542042057), Vector3.new(1.1821787786370568, 5.82, 7.152793393866497), Vector3.new(-0.2598173562137541, 1.9360000000000008, 0.965657776549278)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.4600, function() local x = find(h, "Fly6"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.4); local ang = math.rad(600 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 0.4 then c:Disconnect() end end) end)
  task.delay(1.4710, function() local x = find(h, "Great1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.4710, function() local x = find(h, "Great1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.4800, function() local x = find(h, "Tick2.A.Pop"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5000, function() local x = find(h, "Fly2"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.5000, function() local x = find(h, "Fly2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.5200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(360 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.5272, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.5272, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.5458, function() local x = find(h, "Great2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.5458, function() local x = find(h, "Great2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.5500, function() local x = find(h, "Fly7"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.5500, function() local x = find(h, "Fly7.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.5500, function() local x = find(h, "Fly7"); local P = {Vector3.new(-5.067464461524988, 9.79, -9.76323736939655), Vector3.new(-5.703179777659507, 7.1899999999999995, -4.475906659403843), Vector3.new(-0.46067858741136253, 3.032, -0.8875670335815046)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.4, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.5500, function() local x = find(h, "Fly7"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.4); local ang = math.rad(600 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 0.4 then c:Disconnect() end end) end)
  task.delay(1.5614, function() local x = find(h, "Great1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.5614, function() local x = find(h, "Great1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.5700, function() local x = find(h, "Tick3.A.Pop"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-180 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.5900, function() local x = find(h, "Fly3"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.5900, function() local x = find(h, "Fly3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.5952, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.5952, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.6392, function() local x = find(h, "Great1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.6392, function() local x = find(h, "Great1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.6400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(72 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.6400, function() local x = find(h, "Fly8"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.6400, function() local x = find(h, "Fly8.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.6400, function() local x = find(h, "Fly8"); local P = {Vector3.new(10.331423813665578, 9.760000000000002, 3.7764642170188494), Vector3.new(7.228799074659033, 5.160000000000001, -0.551782509879303), Vector3.new(0.9392203466968708, 1.408000000000001, 0.3433149288198954)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.387, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.6400, function() local x = find(h, "Fly8"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.387); local ang = math.rad(620.155 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 0.387 then c:Disconnect() end end) end)
  task.delay(1.6510, function() local x = find(h, "Great2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.6510, function() local x = find(h, "Great2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.6600, function() local x = find(h, "Tick4.A.Pop"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.6632, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.6632, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.6800, function() local x = find(h, "Fly4"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.6800, function() local x = find(h, "Fly4.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.7072, function() local x = find(h, "Great1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.7072, function() local x = find(h, "Great1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.7200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(360 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.7300, function() local x = find(h, "Fly9"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.7300, function() local x = find(h, "Fly9.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.7300, function() local x = find(h, "Fly9"); local P = {Vector3.new(-10.169189524055323, 7.130000000000003, 4.193755408204378), Vector3.new(-4.957762239468363, 6.530000000000002, 5.289668569664988), Vector3.new(-0.9244717749141202, 2.504000000000002, 0.38125049165494346)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.3577, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.7300, function() local x = find(h, "Fly9"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.3577); local ang = math.rad(670.953 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 0.3577 then c:Disconnect() end end) end)
  task.delay(1.7312, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.7312, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.7414, function() local x = find(h, "Great2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.7414, function() local x = find(h, "Great2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.7500, function() local x = find(h, "Tick5.A.Pop"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7700, function() local x = find(h, "Fly5"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.7700, function() local x = find(h, "Fly5.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.7752, function() local x = find(h, "Great1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.7752, function() local x = find(h, "Great1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.7800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(-180 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.7992, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.7992, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.8192, function() local x = find(h, "Great2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.8192, function() local x = find(h, "Great2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.8400, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1); local ang = math.rad(72 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1 then c:Disconnect() end end) end)
  task.delay(1.8400, function() local x = find(h, "Tick6.A.Pop"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8432, function() local x = find(h, "Great1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.8432, function() local x = find(h, "Great1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.8600, function() local x = find(h, "Fly6"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8600, function() local x = find(h, "Fly6.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.8672, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.8672, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.8872, function() local x = find(h, "Great2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.8872, function() local x = find(h, "Great2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(463.158 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.9112, function() local x = find(h, "Great1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.9112, function() local x = find(h, "Great1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.9200, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0935); local ang = math.rad(385.027 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0935 then c:Disconnect() end end) end)
  task.delay(1.9300, function() local x = find(h, "Tick7.A.Pop"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9352, function() local x = find(h, "Great0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.9352, function() local x = find(h, "Great0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.06); local ang = math.rad(325.926 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.06 then c:Disconnect() end end) end)
  task.delay(1.9500, function() local x = find(h, "Fly7"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9500, function() local x = find(h, "Fly7.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9552, function() local x = find(h, "Great2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0551); local ang = math.rad(504.346 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0551 then c:Disconnect() end end) end)
  task.delay(1.9552, function() local x = find(h, "Great2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0551); local ang = math.rad(504.346 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0551 then c:Disconnect() end end) end)
  task.delay(1.9600, function() local x = find(h, "Wind0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9600, function() local x = find(h, "Wind2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9600, function() local x = find(h, "Wind4.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9800, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.074); local ang = math.rad(-243.243 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.074 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Great0"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.0842, 1.3365, 8.0008)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Great0Glow"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.3267, 1.3766, 8.2408)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Great0"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Great0Glow"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Great1"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(9.8807, 1.485, 9.8807)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Great1Glow"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(10.1771, 1.5296, 10.1771)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Great1"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Great1Glow"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Great2"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.6889, 0.9405, 5.6302)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Great2Glow"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.8596, 0.9687, 5.7991)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Great2"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Great2Glow"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Swap.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "Swap.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "Swap.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "Swap.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "Swap.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "SwapSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(46) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "SwapSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(46) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "Floor.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "Floor.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(44) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0000, function() local x = find(h, "FloorDome"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(2.0000, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(32, 11.52, 32)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 5.81, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 5.81, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "FloorShell"); if not x then return end; x.Transparency = 0.86 end)
  task.delay(2.0000, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(29.44, 10.5984, 29.44)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 5.3492, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 5.3492, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.0000, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = true end)
  task.delay(2.0000, function() local x = find(h, "PillarOut"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 4.2}):Play() end)
  task.delay(2.0000, function() local x = find(h, "PillarOut"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 1.47}):Play() end)
  task.delay(2.0000, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = true end)
  task.delay(2.0000, function() local x = find(h, "PillarMid"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 2.352}):Play() end)
  task.delay(2.0000, function() local x = find(h, "PillarMid"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.8232}):Play() end)
  task.delay(2.0000, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = true end)
  task.delay(2.0000, function() local x = find(h, "PillarCore"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.84}):Play() end)
  task.delay(2.0000, function() local x = find(h, "PillarCore"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.294}):Play() end)
  task.delay(2.0000, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear0"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(-0.134, 3.909, -0.807), Vector3.new(-0.268, 4.774, -1.615), Vector3.new(-0.402, 4.995, -2.422), Vector3.new(-0.537, 4.573, -3.23), Vector3.new(-0.671, 3.507, -4.037), Vector3.new(-0.805, 1.797, -4.844), Vector3.new(-0.894, 0.3, -5.383)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0457, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4657); local ang = math.rad(373.628 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4657 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(-0.134, 3.909, -0.807), Vector3.new(-0.268, 4.774, -1.615), Vector3.new(-0.402, 4.995, -2.422), Vector3.new(-0.537, 4.573, -3.23), Vector3.new(-0.671, 3.507, -4.037), Vector3.new(-0.805, 1.797, -4.844), Vector3.new(-0.894, 0.3, -5.383)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0457, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4657); local ang = math.rad(373.628 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4657 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = true task.delay(0.708, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear1"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(0.398, 3.367, -0.466), Vector3.new(0.797, 3.882, -0.932), Vector3.new(1.195, 3.944, -1.398), Vector3.new(1.594, 3.554, -1.864), Vector3.new(1.992, 2.711, -2.33), Vector3.new(2.39, 1.415, -2.796), Vector3.new(2.656, 0.3, -3.107)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.99, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.41); local ang = math.rad(374.386 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.41 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(0.398, 3.367, -0.466), Vector3.new(0.797, 3.882, -0.932), Vector3.new(1.195, 3.944, -1.398), Vector3.new(1.594, 3.554, -1.864), Vector3.new(1.992, 2.711, -2.33), Vector3.new(2.39, 1.415, -2.796), Vector3.new(2.656, 0.3, -3.107)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.99, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.41); local ang = math.rad(374.386 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.41 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = true task.delay(0.669, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear2"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(0.613, 4.858, -0.308), Vector3.new(1.225, 6.337, -0.615), Vector3.new(1.838, 6.838, -0.923), Vector3.new(2.451, 6.36, -1.231), Vector3.new(3.063, 4.903, -1.538), Vector3.new(3.676, 2.467, -1.846), Vector3.new(4.084, 0.3, -2.051)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1434, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5634); local ang = math.rad(372.425 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5634 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(0.613, 4.858, -0.308), Vector3.new(1.225, 6.337, -0.615), Vector3.new(1.838, 6.838, -0.923), Vector3.new(2.451, 6.36, -1.231), Vector3.new(3.063, 4.903, -1.538), Vector3.new(3.676, 2.467, -1.846), Vector3.new(4.084, 0.3, -2.051)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1434, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5634); local ang = math.rad(372.425 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5634 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = true task.delay(0.7764, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear3"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(0.683, 4.317, 0.396), Vector3.new(1.366, 5.446, 0.792), Vector3.new(2.048, 5.787, 1.188), Vector3.new(2.731, 5.341, 1.584), Vector3.new(3.414, 4.107, 1.98), Vector3.new(4.097, 2.085, 2.376), Vector3.new(4.552, 0.3, 2.64)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0878, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear3"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5078); local ang = math.rad(373.072 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5078 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(0.683, 4.317, 0.396), Vector3.new(1.366, 5.446, 0.792), Vector3.new(2.048, 5.787, 1.188), Vector3.new(2.731, 5.341, 1.584), Vector3.new(3.414, 4.107, 1.98), Vector3.new(4.097, 2.085, 2.376), Vector3.new(4.552, 0.3, 2.64)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0878, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear3Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5078); local ang = math.rad(373.072 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5078 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = true task.delay(0.7374, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear4"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(0.495, 4.141, 0.819), Vector3.new(0.99, 5.156, 1.639), Vector3.new(1.486, 5.446, 2.458), Vector3.new(1.981, 5.01, 3.278), Vector3.new(2.476, 3.849, 4.097), Vector3.new(2.971, 1.961, 4.916), Vector3.new(3.301, 0.3, 5.463)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0697, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear4"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4897); local ang = math.rad(373.3 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4897 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(0.495, 4.141, 0.819), Vector3.new(0.99, 5.156, 1.639), Vector3.new(1.486, 5.446, 2.458), Vector3.new(1.981, 5.01, 3.278), Vector3.new(2.476, 3.849, 4.097), Vector3.new(2.971, 1.961, 4.916), Vector3.new(3.301, 0.3, 5.463)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0697, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear4Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4897); local ang = math.rad(373.3 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4897 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = true task.delay(0.7248, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear5"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(-0.066, 4.498, 0.609), Vector3.new(-0.132, 5.744, 1.218), Vector3.new(-0.198, 6.138, 1.827), Vector3.new(-0.263, 5.682, 2.436), Vector3.new(-0.329, 4.373, 3.045), Vector3.new(-0.395, 2.213, 3.654), Vector3.new(-0.439, 0.3, 4.059)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1064, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear5"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5264); local ang = math.rad(372.846 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5264 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(-0.066, 4.498, 0.609), Vector3.new(-0.132, 5.744, 1.218), Vector3.new(-0.198, 6.138, 1.827), Vector3.new(-0.263, 5.682, 2.436), Vector3.new(-0.329, 4.373, 3.045), Vector3.new(-0.395, 2.213, 3.654), Vector3.new(-0.439, 0.3, 4.059)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1064, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear5Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5264); local ang = math.rad(372.846 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5264 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = true task.delay(0.7505, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear6"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(-0.289, 4.66, 0.524), Vector3.new(-0.577, 6.012, 1.048), Vector3.new(-0.866, 6.454, 1.572), Vector3.new(-1.155, 5.988, 2.096), Vector3.new(-1.443, 4.612, 2.62), Vector3.new(-1.732, 2.328, 3.144), Vector3.new(-1.924, 0.3, 3.494)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1231, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear6"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5431); local ang = math.rad(372.658 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5431 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(-0.289, 4.66, 0.524), Vector3.new(-0.577, 6.012, 1.048), Vector3.new(-0.866, 6.454, 1.572), Vector3.new(-1.155, 5.988, 2.096), Vector3.new(-1.443, 4.612, 2.62), Vector3.new(-1.732, 2.328, 3.144), Vector3.new(-1.924, 0.3, 3.494)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1231, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear6Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5431); local ang = math.rad(372.658 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5431 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = true task.delay(0.7622, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear7"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(-0.947, 4.431, 0.169), Vector3.new(-1.894, 5.634, 0.338), Vector3.new(-2.841, 6.009, 0.507), Vector3.new(-3.788, 5.556, 0.676), Vector3.new(-4.735, 4.275, 0.845), Vector3.new(-5.682, 2.166, 1.014), Vector3.new(-6.314, 0.3, 1.127)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0995, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear7"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5195); local ang = math.rad(372.933 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5195 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(-0.947, 4.431, 0.169), Vector3.new(-1.894, 5.634, 0.338), Vector3.new(-2.841, 6.009, 0.507), Vector3.new(-3.788, 5.556, 0.676), Vector3.new(-4.735, 4.275, 0.845), Vector3.new(-5.682, 2.166, 1.014), Vector3.new(-6.314, 0.3, 1.127)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0995, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear7Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5195); local ang = math.rad(372.933 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5195 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = true task.delay(0.7456, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear8"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(-0.9, 4.022, -0.228), Vector3.new(-1.8, 4.96, -0.456), Vector3.new(-2.7, 5.215, -0.684), Vector3.new(-3.601, 4.786, -0.912), Vector3.new(-4.501, 3.673, -1.14), Vector3.new(-5.401, 1.877, -1.369), Vector3.new(-6.001, 0.3, -1.521)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0574, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear8"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4774); local ang = math.rad(373.466 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4774 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear8Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(-0.9, 4.022, -0.228), Vector3.new(-1.8, 4.96, -0.456), Vector3.new(-2.7, 5.215, -0.684), Vector3.new(-3.601, 4.786, -0.912), Vector3.new(-4.501, 3.673, -1.14), Vector3.new(-5.401, 1.877, -1.369), Vector3.new(-6.001, 0.3, -1.521)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0574, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear8Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4774); local ang = math.rad(373.466 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4774 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear8.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear8.Tail"); if not x then return end; x.Enabled = true task.delay(0.7162, function() local x = find(h, "Gear8.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "Gear9"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "Gear9"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(-0.238, 3.554, -0.58), Vector3.new(-0.477, 4.189, -1.159), Vector3.new(-0.715, 4.306, -1.739), Vector3.new(-0.954, 3.904, -2.319), Vector3.new(-1.192, 2.985, -2.898), Vector3.new(-1.431, 1.547, -3.478), Vector3.new(-1.59, 0.3, -3.865)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0092, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear9"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4292); local ang = math.rad(374.111 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4292 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear9Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.0000, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(0, 2.4, 0), Vector3.new(-0.238, 3.554, -0.58), Vector3.new(-0.477, 4.189, -1.159), Vector3.new(-0.715, 4.306, -1.739), Vector3.new(-0.954, 3.904, -2.319), Vector3.new(-1.192, 2.985, -2.898), Vector3.new(-1.431, 1.547, -3.478), Vector3.new(-1.59, 0.3, -3.865)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0092, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear9Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4292); local ang = math.rad(374.111 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4292 then c:Disconnect() end end) end)
  task.delay(2.0000, function() local x = find(h, "Gear9.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.0000, function() local x = find(h, "Gear9.Tail"); if not x then return end; x.Enabled = true task.delay(0.6824, function() local x = find(h, "Gear9.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "GearBolt0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-21.84, 36.73, 2.16); x.AssemblyAngularVelocity = Vector3.new(-0.330, 1.942, -4.878) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "GearBolt1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.33, 37.58, 10.05); x.AssemblyAngularVelocity = Vector3.new(2.990, 5.880, -1.467) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "GearBolt2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-14.8, 27.02, -4.91); x.AssemblyAngularVelocity = Vector3.new(1.188, 1.176, 5.644) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "GearBolt3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.44, 31.47, -2.65); x.AssemblyAngularVelocity = Vector3.new(-3.003, -6.095, 4.942) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "GearBolt4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-5.11, 37.62, 17.61); x.AssemblyAngularVelocity = Vector3.new(6.711, 0.076, 6.960) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "GearBolt5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-19.76, 27.56, -8.38); x.AssemblyAngularVelocity = Vector3.new(-0.553, 0.280, 2.009) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "GearBolt6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(2.13, 28.3, -15.99); x.AssemblyAngularVelocity = Vector3.new(1.117, -6.701, 1.617) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "GearBolt7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(19.24, 29.13, -9.65); x.AssemblyAngularVelocity = Vector3.new(1.294, -2.513, -1.900) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "GearBolt8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-19.16, 23.75, 3.34); x.AssemblyAngularVelocity = Vector3.new(-0.904, 2.766, -5.559) end)
  task.delay(2.0000, function() local x = find(h, "GearBolt9"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0000, function() local x = find(h, "GearBolt9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-10.44, 23.82, 1.65); x.AssemblyAngularVelocity = Vector3.new(4.283, 4.726, -4.418) end)
  task.delay(2.0000, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 2 end)
  task.delay(2.0000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.28 end)
  task.delay(2.0000, function() if h.screen == false then return end; camfx("shake", {amp = 0.6, freq = 24, time = 0.56}) end)
  task.delay(2.0135, function() local x = find(h, "Tick8.A.Pop"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0135, function() local x = find(h, "Swap.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(0.162, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(22, 0.05, 22)}):Play() end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(0.2295, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(15.84, 0.05, 15.84)}):Play() end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(0.309, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(11, 0.05, 11)}):Play() end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack3"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(2.0135, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(0.3965, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(20.9, 0.05, 20.9)}):Play() end)
  task.delay(2.0270, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(106.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.0270, function() local x = find(h, "Fly8"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.0270, function() local x = find(h, "Fly8.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.0270, function() local x = find(h, "FloorDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0270, function() local x = find(h, "ScarRim"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() local x = find(h, "ScarRim"); x.Size = Vector3.new(4.5317, 0.05, 4.7079); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(7.5529, 1.5714, 7.8465)}):Play() end)
  task.delay(2.0270, function() local x = find(h, "ScarRim"); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.025, 0.3282, -0.0272, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907) or CFrame.new(0.025, 0.3282, -0.0272, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907)}):Play() end)
  task.delay(2.0270, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-18.09, 23.8, 3.22); x.AssemblyAngularVelocity = Vector3.new(-5.499, -3.988, 5.969) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(12.49, 23.91, -15.92); x.AssemblyAngularVelocity = Vector3.new(-0.369, -5.734, 6.068) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-5.55, 37.88, -12); x.AssemblyAngularVelocity = Vector3.new(-6.378, -6.335, 1.764) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-16.74, 32.29, -13.12); x.AssemblyAngularVelocity = Vector3.new(5.645, -5.571, -6.121) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(5.92, 20.4, 20.26); x.AssemblyAngularVelocity = Vector3.new(-2.946, 6.507, 3.843) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-9.71, 23.73, -5.44); x.AssemblyAngularVelocity = Vector3.new(3.962, -1.917, -2.927) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-0.85, 22.69, -14.4); x.AssemblyAngularVelocity = Vector3.new(0.408, 3.823, -1.266) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-2.86, 24.58, 14.21); x.AssemblyAngularVelocity = Vector3.new(-3.749, 5.162, -5.003) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-7.66, 39.79, 11.6); x.AssemblyAngularVelocity = Vector3.new(5.928, -2.282, 2.191) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip9"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(4.38, 20.98, 23.83); x.AssemblyAngularVelocity = Vector3.new(5.571, -5.199, 6.542) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip10"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip10"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-1.9, 37.82, 22.97); x.AssemblyAngularVelocity = Vector3.new(3.951, 5.276, 0.707) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip11"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip11"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(9.91, 33.38, -14.69); x.AssemblyAngularVelocity = Vector3.new(-5.044, -1.919, 3.736) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip12"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip12"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-2.03, 22.52, -24.2); x.AssemblyAngularVelocity = Vector3.new(1.689, 5.380, 0.174) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip13"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip13"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-19.99, 23.28, 11.42); x.AssemblyAngularVelocity = Vector3.new(-0.080, -2.254, 0.585) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0270, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.0270, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0405, function() local x = find(h, "Wind1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.0405, function() local x = find(h, "Wind3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.0405, function() local x = find(h, "Wind5.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.0500, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0675, function() local x = find(h, "Twist0"); local P = {Vector3.new(5.5, 0.4, 0), Vector3.new(5.316, 0.622, 1.13), Vector3.new(4.906, 0.844, 2.184), Vector3.new(4.292, 1.067, 3.119), Vector3.new(3.507, 1.289, 3.895), Vector3.new(2.588, 1.511, 4.482), Vector3.new(1.579, 1.733, 4.861), Vector3.new(0.527, 1.956, 5.019), Vector3.new(-0.521, 2.178, 4.954), Vector3.new(-1.519, 2.4, 4.676), Vector3.new(-2.426, 2.622, 4.202), Vector3.new(-3.203, 2.844, 3.557), Vector3.new(-3.82, 3.067, 2.776), Vector3.new(-4.255, 3.289, 1.894), Vector3.new(-4.492, 3.511, 0.955), Vector3.new(-4.528, 3.733, 0), Vector3.new(-4.365, 3.956, -0.928), Vector3.new(-4.018, 4.178, -1.789), Vector3.new(-3.506, 4.4, -2.547), Vector3.new(-2.856, 4.622, -3.172), Vector3.new(-2.102, 4.844, -3.641), Vector3.new(-1.279, 5.067, -3.936), Vector3.new(-0.426, 5.289, -4.052), Vector3.new(0.419, 5.511, -3.987), Vector3.new(1.219, 5.733, -3.751), Vector3.new(1.94, 5.956, -3.36), Vector3.new(2.553, 6.178, -2.835), Vector3.new(3.034, 6.4, -2.204), Vector3.new(3.367, 6.622, -1.499), Vector3.new(3.541, 6.844, -0.753), Vector3.new(3.556, 7.067, 0), Vector3.new(3.414, 7.289, 0.726), Vector3.new(3.13, 7.511, 1.393), Vector3.new(2.719, 7.733, 1.976), Vector3.new(2.206, 7.956, 2.45), Vector3.new(1.616, 8.178, 2.799), Vector3.new(0.979, 8.4, 3.012), Vector3.new(0.324, 8.622, 3.085), Vector3.new(-0.317, 8.844, 3.02), Vector3.new(-0.918, 9.067, 2.827), Vector3.new(-1.454, 9.289, 2.518), Vector3.new(-1.902, 9.511, 2.112), Vector3.new(-2.247, 9.733, 1.633), Vector3.new(-2.478, 9.956, 1.103), Vector3.new(-2.59, 10.178, 0.551), Vector3.new(-2.583, 10.4, 0), Vector3.new(-2.463, 10.622, -0.524), Vector3.new(-2.242, 10.844, -0.998), Vector3.new(-1.933, 11.067, -1.404), Vector3.new(-1.555, 11.289, -1.727), Vector3.new(-1.13, 11.511, -1.957), Vector3.new(-0.678, 11.733, -2.087), Vector3.new(-0.223, 11.956, -2.118), Vector3.new(0.216, 12.178, -2.054), Vector3.new(0.618, 12.4, -1.902)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0675, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0675, function() local x = find(h, "Twist2"); local P = {Vector3.new(-4.45, 0.4, 3.233), Vector3.new(-4.965, 0.622, 2.211), Vector3.new(-5.253, 0.844, 1.117), Vector3.new(-5.306, 1.067, 0), Vector3.new(-5.126, 1.289, -1.09), Vector3.new(-4.728, 1.511, -2.105), Vector3.new(-4.135, 1.733, -3.004), Vector3.new(-3.377, 1.956, -3.75), Vector3.new(-2.491, 2.178, -4.314), Vector3.new(-1.519, 2.4, -4.676), Vector3.new(-0.507, 2.622, -4.825), Vector3.new(0.5, 2.844, -4.761), Vector3.new(1.459, 3.067, -4.491), Vector3.new(2.329, 3.289, -4.033), Vector3.new(3.073, 3.511, -3.413), Vector3.new(3.663, 3.733, -2.661), Vector3.new(4.077, 3.956, -1.815), Vector3.new(4.302, 4.178, -0.914), Vector3.new(4.333, 4.4, 0), Vector3.new(4.175, 4.622, 0.887), Vector3.new(3.84, 4.844, 1.71), Vector3.new(3.348, 5.067, 2.433), Vector3.new(2.726, 5.289, 3.028), Vector3.new(2.005, 5.511, 3.472), Vector3.new(1.219, 5.733, 3.751), Vector3.new(0.406, 5.956, 3.858), Vector3.new(-0.399, 6.178, 3.794), Vector3.new(-1.159, 6.4, 3.566), Vector3.new(-1.843, 6.622, 3.191), Vector3.new(-2.423, 6.844, 2.69), Vector3.new(-2.877, 7.067, 2.09), Vector3.new(-3.189, 7.289, 1.42), Vector3.new(-3.351, 7.511, 0.712), Vector3.new(-3.361, 7.733, 0), Vector3.new(-3.224, 7.956, -0.685), Vector3.new(-2.952, 8.178, -1.314), Vector3.new(-2.562, 8.4, -1.861), Vector3.new(-2.076, 8.622, -2.305), Vector3.new(-1.519, 8.844, -2.63), Vector3.new(-0.918, 9.067, -2.827), Vector3.new(-0.304, 9.289, -2.891), Vector3.new(0.297, 9.511, -2.827), Vector3.new(0.858, 9.733, -2.642), Vector3.new(1.356, 9.956, -2.349), Vector3.new(1.772, 10.178, -1.968), Vector3.new(2.09, 10.4, -1.518), Vector3.new(2.301, 10.622, -1.024), Vector3.new(2.4, 10.844, -0.51), Vector3.new(2.389, 11.067, 0), Vector3.new(2.273, 11.289, 0.483), Vector3.new(2.064, 11.511, 0.919), Vector3.new(1.775, 11.733, 1.29), Vector3.new(1.425, 11.956, 1.583), Vector3.new(1.032, 12.178, 1.788), Vector3.new(0.618, 12.4, 1.902)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0675, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0675, function() local x = find(h, "Twist4"); local P = {Vector3.new(1.7, 0.4, -5.231), Vector3.new(2.718, 0.622, -4.707), Vector3.new(3.593, 0.844, -3.991), Vector3.new(4.292, 1.067, -3.119), Vector3.new(4.788, 1.289, -2.132), Vector3.new(5.063, 1.511, -1.076), Vector3.new(5.111, 1.733, 0), Vector3.new(4.936, 1.956, 1.049), Vector3.new(4.551, 2.178, 2.026), Vector3.new(3.978, 2.4, 2.89), Vector3.new(3.247, 2.622, 3.606), Vector3.new(2.394, 2.844, 4.146), Vector3.new(1.459, 3.067, 4.491), Vector3.new(0.487, 3.289, 4.632), Vector3.new(-0.48, 3.511, 4.567), Vector3.new(-1.399, 3.733, 4.306), Vector3.new(-2.231, 3.956, 3.865), Vector3.new(-2.943, 4.178, 3.268), Vector3.new(-3.506, 4.4, 2.547), Vector3.new(-3.899, 4.622, 1.736), Vector3.new(-4.112, 4.844, 0.874), Vector3.new(-4.139, 5.067, 0), Vector3.new(-3.985, 5.289, -0.847), Vector3.new(-3.663, 5.511, -1.631), Vector3.new(-3.191, 5.733, -2.318), Vector3.new(-2.596, 5.956, -2.883), Vector3.new(-1.907, 6.178, -3.304), Vector3.new(-1.159, 6.4, -3.566), Vector3.new(-0.385, 6.622, -3.665), Vector3.new(0.378, 6.844, -3.601), Vector3.new(1.099, 7.067, -3.382), Vector3.new(1.745, 7.289, -3.023), Vector3.new(2.292, 7.511, -2.546), Vector3.new(2.719, 7.733, -1.976), Vector3.new(3.011, 7.956, -1.341), Vector3.new(3.161, 8.178, -0.672), Vector3.new(3.167, 8.4, 0), Vector3.new(3.034, 8.622, 0.645), Vector3.new(2.774, 8.844, 1.235), Vector3.new(2.405, 9.067, 1.747), Vector3.new(1.945, 9.289, 2.161), Vector3.new(1.421, 9.511, 2.462), Vector3.new(0.858, 9.733, 2.642), Vector3.new(0.284, 9.956, 2.698), Vector3.new(-0.277, 10.178, 2.634), Vector3.new(-0.798, 10.4, 2.457), Vector3.new(-1.259, 10.622, 2.181), Vector3.new(-1.642, 10.844, 1.823), Vector3.new(-1.933, 11.067, 1.404), Vector3.new(-2.123, 11.289, 0.945), Vector3.new(-2.21, 11.511, 0.47), Vector3.new(-2.194, 11.733, 0), Vector3.new(-2.083, 11.956, -0.443), Vector3.new(-1.886, 12.178, -0.84), Vector3.new(-1.618, 12.4, -1.176)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.34, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.0675, function() local x = find(h, "Twist4.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.0675, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(2.0743, function() local x = find(h, "Tick9.A.Pop"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0810, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(533.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.0810, function() local x = find(h, "Swap.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0810, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0810, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0810, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Rate = 45.17 end)
  task.delay(2.0810, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Enabled = true task.delay(1.7815, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0810, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Rate = 30.12 end)
  task.delay(2.0810, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Enabled = true task.delay(1.7815, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.0810, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(1.694, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.0877, function() local x = find(h, "Fly9"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.0877, function() local x = find(h, "Fly9.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.0945, function() local x = find(h, "Swap.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1080, function() local x = find(h, "SwapSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(23) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1200, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1215, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.1350, function() local x = find(h, "Floor.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1350, function() local x = find(h, "Twist1"); local P = {Vector3.new(1.7, 0.4, 5.231), Vector3.new(0.568, 0.622, 5.405), Vector3.new(-0.561, 0.844, 5.341), Vector3.new(-1.64, 1.067, 5.046), Vector3.new(-2.62, 1.289, 4.539), Vector3.new(-3.463, 1.511, 3.846), Vector3.new(-4.135, 1.733, 3.004), Vector3.new(-4.61, 1.956, 2.053), Vector3.new(-4.873, 2.178, 1.036), Vector3.new(-4.917, 2.4, 0), Vector3.new(-4.746, 2.622, -1.009), Vector3.new(-4.373, 2.844, -1.947), Vector3.new(-3.82, 3.067, -2.776), Vector3.new(-3.116, 3.289, -3.461), Vector3.new(-2.296, 3.511, -3.977), Vector3.new(-1.399, 3.733, -4.306), Vector3.new(-0.467, 3.956, -4.439), Vector3.new(0.46, 4.178, -4.374), Vector3.new(1.339, 4.4, -4.121), Vector3.new(2.134, 4.622, -3.697), Vector3.new(2.813, 4.844, -3.124), Vector3.new(3.348, 5.067, -2.433), Vector3.new(3.722, 5.289, -1.657), Vector3.new(3.922, 5.511, -0.834), Vector3.new(3.944, 5.733, 0), Vector3.new(3.795, 5.956, 0.807), Vector3.new(3.485, 6.178, 1.552), Vector3.new(3.034, 6.4, 2.204), Vector3.new(2.466, 6.622, 2.739), Vector3.new(1.81, 6.844, 3.135), Vector3.new(1.099, 7.067, 3.382), Vector3.new(0.365, 7.289, 3.472), Vector3.new(-0.358, 7.511, 3.407), Vector3.new(-1.039, 7.733, 3.197), Vector3.new(-1.648, 7.956, 2.855), Vector3.new(-2.162, 8.178, 2.401), Vector3.new(-2.562, 8.4, 1.861), Vector3.new(-2.834, 8.622, 1.262), Vector3.new(-2.971, 8.844, 0.631), Vector3.new(-2.972, 9.067, 0), Vector3.new(-2.844, 9.289, -0.604), Vector3.new(-2.597, 9.511, -1.156), Vector3.new(-2.247, 9.733, -1.633), Vector3.new(-1.815, 9.956, -2.016), Vector3.new(-1.324, 10.178, -2.293), Vector3.new(-0.798, 10.4, -2.457), Vector3.new(-0.263, 10.622, -2.505), Vector3.new(0.256, 10.844, -2.44), Vector3.new(0.738, 11.067, -2.272), Vector3.new(1.162, 11.289, -2.013), Vector3.new(1.512, 11.511, -1.679), Vector3.new(1.775, 11.733, -1.29), Vector3.new(1.946, 11.956, -0.866), Vector3.new(2.02, 12.178, -0.429), Vector3.new(2, 12.4, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.36, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1350, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.1350, function() local x = find(h, "Twist3"); local P = {Vector3.new(-4.45, 0.4, -3.233), Vector3.new(-3.637, 0.622, -4.039), Vector3.new(-2.685, 0.844, -4.651), Vector3.new(-1.64, 1.067, -5.046), Vector3.new(-0.548, 1.289, -5.212), Vector3.new(0.541, 1.511, -5.148), Vector3.new(1.579, 1.733, -4.861), Vector3.new(2.523, 1.956, -4.37), Vector3.new(3.333, 2.178, -3.702), Vector3.new(3.978, 2.4, -2.89), Vector3.new(4.432, 2.622, -1.973), Vector3.new(4.682, 2.844, -0.995), Vector3.new(4.722, 3.067, 0), Vector3.new(4.556, 3.289, 0.968), Vector3.new(4.196, 3.511, 1.868), Vector3.new(3.663, 3.733, 2.661), Vector3.new(2.986, 3.956, 3.317), Vector3.new(2.199, 4.178, 3.809), Vector3.new(1.339, 4.4, 4.121), Vector3.new(0.446, 4.622, 4.245), Vector3.new(-0.439, 4.844, 4.181), Vector3.new(-1.279, 5.067, 3.936), Vector3.new(-2.037, 5.289, 3.528), Vector3.new(-2.683, 5.511, 2.979), Vector3.new(-3.191, 5.733, 2.318), Vector3.new(-3.544, 5.956, 1.578), Vector3.new(-3.731, 6.178, 0.793), Vector3.new(-3.75, 6.4, 0), Vector3.new(-3.605, 6.622, -0.766), Vector3.new(-3.307, 6.844, -1.473), Vector3.new(-2.877, 7.067, -2.09), Vector3.new(-2.336, 7.289, -2.594), Vector3.new(-1.713, 7.511, -2.967), Vector3.new(-1.039, 7.733, -3.197), Vector3.new(-0.345, 7.956, -3.278), Vector3.new(0.338, 8.178, -3.214), Vector3.new(0.979, 8.4, -3.012), Vector3.new(1.551, 8.622, -2.686), Vector3.new(2.032, 8.844, -2.257), Vector3.new(2.405, 9.067, -1.747), Vector3.new(2.656, 9.289, -1.183), Vector3.new(2.78, 9.511, -0.591), Vector3.new(2.778, 9.733, 0), Vector3.new(2.654, 9.956, 0.564), Vector3.new(2.419, 10.178, 1.077), Vector3.new(2.09, 10.4, 1.518), Vector3.new(1.685, 10.622, 1.872), Vector3.new(1.227, 10.844, 2.125), Vector3.new(0.738, 11.067, 2.272), Vector3.new(0.243, 11.289, 2.311), Vector3.new(-0.236, 11.511, 2.247), Vector3.new(-0.678, 11.733, 2.087), Vector3.new(-1.065, 11.956, 1.844), Vector3.new(-1.382, 12.178, 1.534), Vector3.new(-1.618, 12.4, 1.176)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.36, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1350, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.1440, function() local x = find(h, "Shoulder0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1440, function() local x = find(h, "Shoulder0Glow"); if not x then return end; x.Transparency = 0.88 end)
  task.delay(2.1440, function() local x = find(h, "Shoulder0"); TweenService:Create(x, TweenInfo.new(0.2427, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.55, 3.2, 0, 0, 0, -1, 0.4226, 0.9063, 0, 0.9063, -0.4226, 0) or CFrame.new(1.55, 3.2, 0, 0, 0, -1, 0.4226, 0.9063, 0, 0.9063, -0.4226, 0)}):Play() end)
  task.delay(2.1440, function() local x = find(h, "Shoulder0Glow"); TweenService:Create(x, TweenInfo.new(0.2427, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.55, 3.2, 0, 0, 0, -1, 0.4226, 0.9063, 0, 0.9063, -0.4226, 0) or CFrame.new(1.55, 3.2, 0, 0, 0, -1, 0.4226, 0.9063, 0, 0.9063, -0.4226, 0)}):Play() end)
  task.delay(2.1485, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.524, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(2.1485, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.454, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(2.1485, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.524, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(2.1485, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.454, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(2.1485, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.524, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(2.1485, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.454, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(2.1600, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1620, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(106.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.1620, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.1620, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = true task.delay(2.243, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.1890, function() local x = find(h, "Swap.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2160, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0715); local ang = math.rad(503.497 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0715 then c:Disconnect() end end) end)
  task.delay(2.2565, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0835); local ang = math.rad(-215.569 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0835 then c:Disconnect() end end) end)
  task.delay(2.2700, function() local x = find(h, "Floor.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3050, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.3500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(2.3500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.3750, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.3867, function() local x = find(h, "Slam0.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3867, function() local x = find(h, "Slam0.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3867, function() local x = find(h, "Slam0.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3867, function() local x = find(h, "Slam0.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3867, function() local x = find(h, "Slam0.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3867, function() local x = find(h, "Slam0Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3867, function() local x = find(h, "Slam0Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3867, function() local x = find(h, "SlamB0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3867, function() local x = find(h, "SlamL0.L"); if not x then return end; x.Brightness = 1.2 end)
  task.delay(2.3867, function() if h.screen == false then return end; camfx("shake", {amp = 0.3, freq = 28, time = 0.252}) end)
  task.delay(2.4042, function() local x = find(h, "Slam0.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4275, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.4800, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.4917, function() local x = find(h, "Slam0.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4917, function() local x = find(h, "SlamB0.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4917, function() local x = find(h, "SlamL0.L"); TweenService:Create(x, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.5092, function() local x = find(h, "Slam0.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5267, function() local x = find(h, "Slam0Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5500, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.5617, function() local x = find(h, "Shoulder0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.5617, function() local x = find(h, "Shoulder0Glow"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.5733, function() local x = find(h, "Shoulder1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5733, function() local x = find(h, "Shoulder1Glow"); if not x then return end; x.Transparency = 0.88 end)
  task.delay(2.5733, function() local x = find(h, "Shoulder1"); TweenService:Create(x, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.55, 3.2, 0, 0, 0, 1, -0.4226, 0.9063, 0, -0.9063, -0.4226, 0) or CFrame.new(-1.55, 3.2, 0, 0, 0, 1, -0.4226, 0.9063, 0, -0.9063, -0.4226, 0)}):Play() end)
  task.delay(2.5733, function() local x = find(h, "Shoulder1Glow"); TweenService:Create(x, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.55, 3.2, 0, 0, 0, 1, -0.4226, 0.9063, 0, -0.9063, -0.4226, 0) or CFrame.new(-1.55, 3.2, 0, 0, 0, 1, -0.4226, 0.9063, 0, -0.9063, -0.4226, 0)}):Play() end)
  task.delay(2.6025, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.6550, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.7075, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = false end)
  task.delay(2.7075, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = false end)
  task.delay(2.7075, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = false end)
  task.delay(2.7250, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.7775, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.8300, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.8300, function() local x = find(h, "Drop.H.Head"); if not x then return end; x.Rate = 30 end)
  task.delay(2.8300, function() local x = find(h, "Drop.H.Head"); if not x then return end; x.Enabled = true task.delay(0.49, function() local x = find(h, "Drop.H.Head"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.8300, function() local x = find(h, "Drop"); local P = {Vector3.new(7, 24, 6), Vector3.new(4, 12, 2.6), Vector3.new(1, 1.3, -0.9)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.49, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.8300, function() local x = find(h, "Drop.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.8533, function() local x = find(h, "Slam1.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8533, function() local x = find(h, "Slam1.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8533, function() local x = find(h, "Slam1.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8533, function() local x = find(h, "Slam1.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8533, function() local x = find(h, "Slam1.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8533, function() local x = find(h, "Slam1Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8533, function() local x = find(h, "Slam1Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8533, function() local x = find(h, "SlamB1.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8533, function() local x = find(h, "SlamL1.L"); if not x then return end; x.Brightness = 1.2 end)
  task.delay(2.8533, function() if h.screen == false then return end; camfx("shake", {amp = 0.3, freq = 28, time = 0.252}) end)
  task.delay(2.8708, function() local x = find(h, "Slam1.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9000, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9525, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9583, function() local x = find(h, "Slam1.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9583, function() local x = find(h, "SlamB1.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9583, function() local x = find(h, "SlamL1.L"); TweenService:Create(x, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.9758, function() local x = find(h, "Slam1.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9899, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.656, 0.3, -3.107), Vector3.new(2.822, 1.125, -3.301), Vector3.new(2.988, 1.4, -3.495), Vector3.new(3.154, 1.125, -3.689), Vector3.new(3.32, 0.3, -3.884)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9899, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.656, 0.3, -3.107), Vector3.new(2.822, 1.125, -3.301), Vector3.new(2.988, 1.4, -3.495), Vector3.new(3.154, 1.125, -3.689), Vector3.new(3.32, 0.3, -3.884)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9933, function() local x = find(h, "Slam1Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0050, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.0092, function() local x = find(h, "Gear9"); local P = {Vector3.new(-1.59, 0.3, -3.865), Vector3.new(-1.689, 1.125, -4.106), Vector3.new(-1.788, 1.4, -4.348), Vector3.new(-1.888, 1.125, -4.589), Vector3.new(-1.987, 0.3, -4.831)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0092, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-1.59, 0.3, -3.865), Vector3.new(-1.689, 1.125, -4.106), Vector3.new(-1.788, 1.4, -4.348), Vector3.new(-1.888, 1.125, -4.589), Vector3.new(-1.987, 0.3, -4.831)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0283, function() local x = find(h, "Shoulder1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.0283, function() local x = find(h, "Shoulder1Glow"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.0458, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.894, 0.3, -5.383), Vector3.new(-0.95, 1.125, -5.719), Vector3.new(-1.006, 1.4, -6.056), Vector3.new(-1.062, 1.125, -6.392), Vector3.new(-1.118, 0.3, -6.728)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0458, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.894, 0.3, -5.383), Vector3.new(-0.95, 1.125, -5.719), Vector3.new(-1.006, 1.4, -6.056), Vector3.new(-1.062, 1.125, -6.392), Vector3.new(-1.118, 0.3, -6.728)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0573, function() local x = find(h, "Gear8"); local P = {Vector3.new(-6.001, 0.3, -1.521), Vector3.new(-6.376, 1.125, -1.616), Vector3.new(-6.751, 1.4, -1.711), Vector3.new(-7.126, 1.125, -1.806), Vector3.new(-7.501, 0.3, -1.901)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0573, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-6.001, 0.3, -1.521), Vector3.new(-6.376, 1.125, -1.616), Vector3.new(-6.751, 1.4, -1.711), Vector3.new(-7.126, 1.125, -1.806), Vector3.new(-7.501, 0.3, -1.901)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0696, function() local x = find(h, "Gear4"); local P = {Vector3.new(3.301, 0.3, 5.463), Vector3.new(3.507, 1.125, 5.804), Vector3.new(3.714, 1.4, 6.145), Vector3.new(3.92, 1.125, 6.487), Vector3.new(4.126, 0.3, 6.828)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0696, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(3.301, 0.3, 5.463), Vector3.new(3.507, 1.125, 5.804), Vector3.new(3.714, 1.4, 6.145), Vector3.new(3.92, 1.125, 6.487), Vector3.new(4.126, 0.3, 6.828)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0750, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.0878, function() local x = find(h, "Gear3"); local P = {Vector3.new(4.552, 0.3, 2.64), Vector3.new(4.837, 1.125, 2.805), Vector3.new(5.121, 1.4, 2.97), Vector3.new(5.406, 1.125, 3.135), Vector3.new(5.69, 0.3, 3.3)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0878, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(4.552, 0.3, 2.64), Vector3.new(4.837, 1.125, 2.805), Vector3.new(5.121, 1.4, 2.97), Vector3.new(5.406, 1.125, 3.135), Vector3.new(5.69, 0.3, 3.3)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0995, function() local x = find(h, "Gear7"); local P = {Vector3.new(-6.314, 0.3, 1.127), Vector3.new(-6.708, 1.125, 1.198), Vector3.new(-7.103, 1.4, 1.268), Vector3.new(-7.497, 1.125, 1.339), Vector3.new(-7.892, 0.3, 1.409)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0995, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-6.314, 0.3, 1.127), Vector3.new(-6.708, 1.125, 1.198), Vector3.new(-7.103, 1.4, 1.268), Vector3.new(-7.497, 1.125, 1.339), Vector3.new(-7.892, 0.3, 1.409)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1063, function() local x = find(h, "Gear5"); local P = {Vector3.new(-0.439, 0.3, 4.059), Vector3.new(-0.466, 1.125, 4.313), Vector3.new(-0.494, 1.4, 4.567), Vector3.new(-0.521, 1.125, 4.821), Vector3.new(-0.549, 0.3, 5.074)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1063, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-0.439, 0.3, 4.059), Vector3.new(-0.466, 1.125, 4.313), Vector3.new(-0.494, 1.4, 4.567), Vector3.new(-0.521, 1.125, 4.821), Vector3.new(-0.549, 0.3, 5.074)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1231, function() local x = find(h, "Gear6"); local P = {Vector3.new(-1.924, 0.3, 3.494), Vector3.new(-2.045, 1.125, 3.712), Vector3.new(-2.165, 1.4, 3.931), Vector3.new(-2.285, 1.125, 4.149), Vector3.new(-2.405, 0.3, 4.367)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1231, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-1.924, 0.3, 3.494), Vector3.new(-2.045, 1.125, 3.712), Vector3.new(-2.165, 1.4, 3.931), Vector3.new(-2.285, 1.125, 4.149), Vector3.new(-2.405, 0.3, 4.367)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1275, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1434, function() local x = find(h, "Gear2"); local P = {Vector3.new(4.084, 0.3, -2.051), Vector3.new(4.339, 1.125, -2.179), Vector3.new(4.595, 1.4, -2.307), Vector3.new(4.85, 1.125, -2.435), Vector3.new(5.105, 0.3, -2.564)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1434, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(4.084, 0.3, -2.051), Vector3.new(4.339, 1.125, -2.179), Vector3.new(4.595, 1.4, -2.307), Vector3.new(4.85, 1.125, -2.435), Vector3.new(5.105, 0.3, -2.564)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1800, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.2500, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.3025, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.3200, function() local x = find(h, "Drop.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.3200, function() local x = find(h, "Catch.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3200, function() local x = find(h, "Catch.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3200, function() local x = find(h, "Catch.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3200, function() local x = find(h, "Catch.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3200, function() local x = find(h, "Catch.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3200, function() local x = find(h, "CatchSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(40) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3200, function() local x = find(h, "CatchSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(40) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3200, function() local x = find(h, "CatchF.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3200, function() local x = find(h, "CatchF.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3200, function() local x = find(h, "CatchFDome"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(3.3200, function() local x = find(h, "CatchFDome"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(25, 9, 25)}):Play() end)
  task.delay(3.3200, function() local x = find(h, "CatchFDome"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 4.55, -0.9, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1, 4.55, -0.9, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(3.3200, function() local x = find(h, "CatchFShell"); if not x then return end; x.Transparency = 0.86 end)
  task.delay(3.3200, function() local x = find(h, "CatchFShell"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(23, 8.28, 23)}):Play() end)
  task.delay(3.3200, function() local x = find(h, "CatchFShell"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 4.19, -0.9, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1, 4.19, -0.9, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(3.3200, function() local x = find(h, "Lamp2.L"); if not x then return end; x.Brightness = 1.6 end)
  task.delay(3.3200, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.14 end)
  task.delay(3.3200, function() if h.screen == false then return end; camfx("shake", {amp = 0.5, freq = 24, time = 0.49}) end)
  task.delay(3.3375, function() local x = find(h, "Catch.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3550, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.3550, function() local x = find(h, "CatchFDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3700, function() local x = find(h, "Late1Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3783, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(3.4075, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.4075, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.4075, function() local x = find(h, "Twist4.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.4100, function() local x = find(h, "Gear1"); local P = {Vector3.new(3.32, 0.667, -3.884), Vector3.new(3.372, 0.667, -3.944)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4100, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(3.32, 0.667, -3.884), Vector3.new(3.372, 0.667, -3.944)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4250, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.4250, function() local x = find(h, "Catch.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4250, function() local x = find(h, "CatchFDome"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.4250, function() local x = find(h, "CatchFShell"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.4250, function() local x = find(h, "Lamp2.L"); TweenService:Create(x, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(3.4292, function() local x = find(h, "Gear9"); local P = {Vector3.new(-1.987, 0.516, -4.831), Vector3.new(-2.018, 0.516, -4.905)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4292, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-1.987, 0.516, -4.831), Vector3.new(-2.018, 0.516, -4.905)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4400, function() local x = find(h, "Late1.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4425, function() local x = find(h, "Catch.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4600, function() local x = find(h, "CatchSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4658, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1.118, 0.621, -6.728), Vector3.new(-1.131, 0.621, -6.807)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4658, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1.118, 0.621, -6.728), Vector3.new(-1.131, 0.621, -6.807)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4773, function() local x = find(h, "Gear8"); local P = {Vector3.new(-7.501, 0.704, -1.901), Vector3.new(-7.579, 0.704, -1.92)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4773, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-7.501, 0.704, -1.901), Vector3.new(-7.579, 0.704, -1.92)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4775, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.4800, function() local x = find(h, "Late1Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4896, function() local x = find(h, "Gear4"); local P = {Vector3.new(4.126, 0.655, 6.828), Vector3.new(4.168, 0.655, 6.897)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4896, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(4.126, 0.655, 6.828), Vector3.new(4.168, 0.655, 6.897)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4950, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.4950, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.4950, function() local x = find(h, "CatchF.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.5062, function() local x = find(h, "Gear1"); local P = {Vector3.new(3.372, 0.545, -3.944), Vector3.new(3.424, 0.545, -4.005)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5062, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(3.372, 0.545, -3.944), Vector3.new(3.424, 0.545, -4.005)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5078, function() local x = find(h, "Gear3"); local P = {Vector3.new(5.69, 0.499, 3.3), Vector3.new(5.759, 0.499, 3.34)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5078, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(5.69, 0.499, 3.3), Vector3.new(5.759, 0.499, 3.34)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5195, function() local x = find(h, "Gear7"); local P = {Vector3.new(-7.892, 0.688, 1.409), Vector3.new(-7.971, 0.688, 1.423)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5195, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-7.892, 0.688, 1.409), Vector3.new(-7.971, 0.688, 1.423)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5255, function() local x = find(h, "Gear9"); local P = {Vector3.new(-2.018, 0.437, -4.905), Vector3.new(-2.048, 0.437, -4.979)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5255, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-2.018, 0.437, -4.905), Vector3.new(-2.048, 0.437, -4.979)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5263, function() local x = find(h, "Gear5"); local P = {Vector3.new(-0.549, 0.607, 5.074), Vector3.new(-0.557, 0.607, 5.154)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5263, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-0.549, 0.607, 5.074), Vector3.new(-0.557, 0.607, 5.154)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5300, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.5431, function() local x = find(h, "Gear6"); local P = {Vector3.new(-2.405, 0.589, 4.367), Vector3.new(-2.444, 0.589, 4.437)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5431, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-2.405, 0.589, 4.367), Vector3.new(-2.444, 0.589, 4.437)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5620, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1.131, 0.516, -6.807), Vector3.new(-1.144, 0.516, -6.886)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5620, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1.131, 0.516, -6.807), Vector3.new(-1.144, 0.516, -6.886)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5634, function() local x = find(h, "Gear2"); local P = {Vector3.new(5.105, 0.587, -2.564), Vector3.new(5.177, 0.587, -2.599)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5634, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(5.105, 0.587, -2.564), Vector3.new(5.177, 0.587, -2.599)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5650, function() local x = find(h, "Catch.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.5736, function() local x = find(h, "Gear8"); local P = {Vector3.new(-7.579, 0.576, -1.92), Vector3.new(-7.656, 0.576, -1.94)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5736, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-7.579, 0.576, -1.92), Vector3.new(-7.656, 0.576, -1.94)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5858, function() local x = find(h, "Gear4"); local P = {Vector3.new(4.168, 0.54, 6.897), Vector3.new(4.209, 0.54, 6.965)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5858, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(4.168, 0.54, 6.897), Vector3.new(4.209, 0.54, 6.965)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6000, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.6025, function() local x = find(h, "Gear1"); local P = {Vector3.new(3.424, 0.461, -4.005), Vector3.new(3.476, 0.461, -4.066)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6025, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(3.424, 0.461, -4.005), Vector3.new(3.476, 0.461, -4.066)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6040, function() local x = find(h, "Gear3"); local P = {Vector3.new(5.759, 0.425, 3.34), Vector3.new(5.829, 0.425, 3.38)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6040, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(5.759, 0.425, 3.34), Vector3.new(5.829, 0.425, 3.38)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6158, function() local x = find(h, "Gear7"); local P = {Vector3.new(-7.971, 0.56, 1.423), Vector3.new(-8.049, 0.56, 1.437)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6158, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-7.971, 0.56, 1.423), Vector3.new(-8.049, 0.56, 1.437)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6217, function() local x = find(h, "Gear9"); local P = {Vector3.new(-2.048, 0.383, -4.979), Vector3.new(-2.078, 0.383, -5.053)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6217, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-2.048, 0.383, -4.979), Vector3.new(-2.078, 0.383, -5.053)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6226, function() local x = find(h, "Gear5"); local P = {Vector3.new(-0.557, 0.502, 5.154), Vector3.new(-0.566, 0.502, 5.233)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6226, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-0.557, 0.502, 5.154), Vector3.new(-0.566, 0.502, 5.233)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6394, function() local x = find(h, "Gear6"); local P = {Vector3.new(-2.444, 0.492, 4.437), Vector3.new(-2.483, 0.492, 4.507)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6394, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-2.444, 0.492, 4.437), Vector3.new(-2.483, 0.492, 4.507)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6525, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.6583, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1.144, 0.443, -6.886), Vector3.new(-1.157, 0.443, -6.965)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6583, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1.144, 0.443, -6.886), Vector3.new(-1.157, 0.443, -6.965)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6597, function() local x = find(h, "Gear2"); local P = {Vector3.new(5.177, 0.491, -2.599), Vector3.new(5.248, 0.491, -2.635)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6597, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(5.177, 0.491, -2.599), Vector3.new(5.248, 0.491, -2.635)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6698, function() local x = find(h, "Gear8"); local P = {Vector3.new(-7.656, 0.487, -1.94), Vector3.new(-7.734, 0.487, -1.96)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6698, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-7.656, 0.487, -1.94), Vector3.new(-7.734, 0.487, -1.96)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6700, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(3.6700, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(3.6821, function() local x = find(h, "Gear4"); local P = {Vector3.new(4.209, 0.461, 6.965), Vector3.new(4.251, 0.461, 7.034)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6821, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(4.209, 0.461, 6.965), Vector3.new(4.251, 0.461, 7.034)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6987, function() local x = find(h, "Gear1"); local P = {Vector3.new(3.476, 0.362, -4.066), Vector3.new(3.528, 0.362, -4.127)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6987, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(3.476, 0.362, -4.066), Vector3.new(3.528, 0.362, -4.127)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7003, function() local x = find(h, "Gear3"); local P = {Vector3.new(5.829, 0.374, 3.38), Vector3.new(5.898, 0.374, 3.421)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7003, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(5.829, 0.374, 3.38), Vector3.new(5.898, 0.374, 3.421)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7050, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.7120, function() local x = find(h, "Gear7"); local P = {Vector3.new(-8.049, 0.472, 1.437), Vector3.new(-8.128, 0.472, 1.451)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7120, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-8.049, 0.472, 1.437), Vector3.new(-8.128, 0.472, 1.451)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7180, function() local x = find(h, "Gear9"); local P = {Vector3.new(-2.078, 0.319, -5.053), Vector3.new(-2.109, 0.319, -5.127)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7180, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-2.078, 0.319, -5.053), Vector3.new(-2.109, 0.319, -5.127)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7188, function() local x = find(h, "Gear5"); local P = {Vector3.new(-0.566, 0.43, 5.233), Vector3.new(-0.574, 0.43, 5.313)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7188, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-0.566, 0.43, 5.233), Vector3.new(-0.574, 0.43, 5.313)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7356, function() local x = find(h, "Gear6"); local P = {Vector3.new(-2.483, 0.426, 4.507), Vector3.new(-2.521, 0.426, 4.577)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7356, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-2.483, 0.426, 4.507), Vector3.new(-2.521, 0.426, 4.577)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7545, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1.157, 0.357, -6.965), Vector3.new(-1.17, 0.357, -7.044)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7545, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1.157, 0.357, -6.965), Vector3.new(-1.17, 0.357, -7.044)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7559, function() local x = find(h, "Gear2"); local P = {Vector3.new(5.248, 0.424, -2.635), Vector3.new(5.32, 0.424, -2.671)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7559, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(5.248, 0.424, -2.635), Vector3.new(5.32, 0.424, -2.671)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7661, function() local x = find(h, "Gear8"); local P = {Vector3.new(-7.734, 0.382, -1.96), Vector3.new(-7.811, 0.382, -1.979)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7661, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-7.734, 0.382, -1.96), Vector3.new(-7.811, 0.382, -1.979)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7750, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.7783, function() local x = find(h, "Gear4"); local P = {Vector3.new(4.251, 0.367, 7.034), Vector3.new(4.292, 0.367, 7.102)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7783, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(4.251, 0.367, 7.034), Vector3.new(4.292, 0.367, 7.102)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7965, function() local x = find(h, "Gear3"); local P = {Vector3.new(5.898, 0.314, 3.421), Vector3.new(5.967, 0.314, 3.461)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7965, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(5.898, 0.314, 3.421), Vector3.new(5.967, 0.314, 3.461)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8083, function() local x = find(h, "Gear7"); local P = {Vector3.new(-8.128, 0.368, 1.451), Vector3.new(-8.207, 0.368, 1.465)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8083, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-8.128, 0.368, 1.451), Vector3.new(-8.207, 0.368, 1.465)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8151, function() local x = find(h, "Gear5"); local P = {Vector3.new(-0.574, 0.345, 5.313), Vector3.new(-0.583, 0.345, 5.392)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8151, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-0.574, 0.345, 5.313), Vector3.new(-0.583, 0.345, 5.392)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8275, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.8319, function() local x = find(h, "Gear6"); local P = {Vector3.new(-2.521, 0.347, 4.577), Vector3.new(-2.56, 0.347, 4.648)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8319, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-2.521, 0.347, 4.577), Vector3.new(-2.56, 0.347, 4.648)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8450, function() local x = find(h, "ScarRim"); TweenService:Create(x, TweenInfo.new(2.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.025, -1.5575, -0.0272, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907) or CFrame.new(0.025, -1.5575, -0.0272, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907)}):Play() end)
  task.delay(3.8522, function() local x = find(h, "Gear2"); local P = {Vector3.new(5.32, 0.346, -2.671), Vector3.new(5.391, 0.346, -2.707)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8522, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(5.32, 0.346, -2.671), Vector3.new(5.391, 0.346, -2.707)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8800, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.8809, function() local x = find(h, "ScarChip7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0604, 0.0293, 0.037)}):Play() end)
  task.delay(3.9129, function() local x = find(h, "ScarChip5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0632, 0.0545, 0.052)}):Play() end)
  task.delay(3.9500, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.0025, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.0051, function() local x = find(h, "ScarChip3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0419, 0.0538, 0.0592)}):Play() end)
  task.delay(4.0414, function() local x = find(h, "ScarChip2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0644, 0.0312, 0.0394)}):Play() end)
  task.delay(4.0550, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.1250, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.1324, function() local x = find(h, "ScarChip4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0862, 0.0293, 0.0786)}):Play() end)
  task.delay(4.1488, function() local x = find(h, "ScarChip12"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0338, 0.0164, 0.0207)}):Play() end)
  task.delay(4.1775, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.1950, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.1950, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.1950, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.1950, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.2111, function() local x = find(h, "ScarChip11"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0389, 0.0308, 0.0365)}):Play() end)
  task.delay(4.2300, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.3000, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.3121, function() local x = find(h, "ScarChip9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0783, 0.0266, 0.0714)}):Play() end)
  task.delay(4.3525, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.3900, function() local x = find(h, "GearBolt9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0135, 0.0206, 0.0156)}):Play() end)
  task.delay(4.4047, function() local x = find(h, "ScarChip8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0566, 0.0727, 0.08)}):Play() end)
  task.delay(4.4050, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.4118, function() local x = find(h, "GearBolt4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0117, 0.0178, 0.0135)}):Play() end)
  task.delay(4.4139, function() local x = find(h, "GearBolt7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0115, 0.0175, 0.0133)}):Play() end)
  task.delay(4.4204, function() local x = find(h, "GearBolt8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0138, 0.021, 0.0159)}):Play() end)
  task.delay(4.4253, function() local x = find(h, "ScarChip0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0339, 0.0293, 0.0279)}):Play() end)
  task.delay(4.4509, function() local x = find(h, "ScarChip1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0689, 0.0545, 0.0646)}):Play() end)
  task.delay(4.4601, function() local x = find(h, "ScarChip10"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0266, 0.023, 0.0219)}):Play() end)
  task.delay(4.4750, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.4778, function() local x = find(h, "ScarChip13"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.054, 0.0694, 0.0763)}):Play() end)
  task.delay(4.5275, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.5364, function() local x = find(h, "ScarChip6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0776, 0.0614, 0.0728)}):Play() end)
  task.delay(4.5800, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.6120, function() local x = find(h, "GearBolt5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0116, 0.0177, 0.0134)}):Play() end)
  task.delay(4.6376, function() local x = find(h, "GearBolt6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0152, 0.0231, 0.0175)}):Play() end)
  task.delay(4.6393, function() local x = find(h, "GearBolt0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0128, 0.0195, 0.0148)}):Play() end)
  task.delay(4.6500, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.6724, function() local x = find(h, "GearBolt2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0143, 0.0218, 0.0165)}):Play() end)
  task.delay(4.7025, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.7200, function() local x = find(h, "Gear0"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0706, 0.0117, 0.0699)}):Play() end)
  task.delay(4.7200, function() local x = find(h, "Gear0Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0706, 0.0117, 0.0699)}):Play() end)
  task.delay(4.7550, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.7557, function() local x = find(h, "GearBolt1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0174, 0.0266, 0.0201)}):Play() end)
  task.delay(4.7900, function() local x = find(h, "Gear1"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0815, 0.0122, 0.0815)}):Play() end)
  task.delay(4.7900, function() local x = find(h, "Gear1Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0815, 0.0122, 0.0815)}):Play() end)
  task.delay(4.8250, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.8600, function() local x = find(h, "Gear2"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0644, 0.0106, 0.0637)}):Play() end)
  task.delay(4.8600, function() local x = find(h, "Gear2Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0644, 0.0106, 0.0637)}):Play() end)
  task.delay(4.8775, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.8878, function() local x = find(h, "GearBolt3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0179, 0.0273, 0.0206)}):Play() end)
  task.delay(4.9300, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.9300, function() local x = find(h, "Gear3"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0494, 0.0074, 0.0494)}):Play() end)
  task.delay(4.9300, function() local x = find(h, "Gear3Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0494, 0.0074, 0.0494)}):Play() end)
  task.delay(5.0000, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.0000, function() local x = find(h, "Gear4"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.077, 0.0127, 0.0762)}):Play() end)
  task.delay(5.0000, function() local x = find(h, "Gear4Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.077, 0.0127, 0.0762)}):Play() end)
  task.delay(5.0525, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.0700, function() local x = find(h, "Gear5"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.07, 0.0105, 0.07)}):Play() end)
  task.delay(5.0700, function() local x = find(h, "Gear5Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.07, 0.0105, 0.07)}):Play() end)
  task.delay(5.1050, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.1400, function() local x = find(h, "Gear6"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0645, 0.0107, 0.0638)}):Play() end)
  task.delay(5.1400, function() local x = find(h, "Gear6Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0645, 0.0107, 0.0638)}):Play() end)
  task.delay(5.1750, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.2100, function() local x = find(h, "Gear7"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0854, 0.0128, 0.0854)}):Play() end)
  task.delay(5.2100, function() local x = find(h, "Gear7Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0854, 0.0128, 0.0854)}):Play() end)
  task.delay(5.2275, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.2450, function() local x = find(h, "Dial0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.2450, function() local x = find(h, "Dial0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(22.1, 0.05, 22.1)}):Play() end)
  task.delay(5.2450, function() local x = find(h, "Dial1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.2450, function() local x = find(h, "Dial1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(15.912, 0.05, 15.912)}):Play() end)
  task.delay(5.2450, function() local x = find(h, "Dial2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.2450, function() local x = find(h, "Dial2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(7.956, 0.05, 7.956)}):Play() end)
  task.delay(5.2450, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2450, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2800, function() local x = find(h, "Gear8"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0861, 0.0142, 0.0852)}):Play() end)
  task.delay(5.2800, function() local x = find(h, "Gear8Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0861, 0.0142, 0.0852)}):Play() end)
  task.delay(5.3150, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.3150, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.3500, function() local x = find(h, "Gear9"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0525, 0.0079, 0.0525)}):Play() end)
  task.delay(5.3500, function() local x = find(h, "Gear9Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0525, 0.0079, 0.0525)}):Play() end)
  task.delay(5.3850, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.3850, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.4550, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.4550, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.5250, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.5250, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.5950, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.5950, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.6650, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.6650, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7350, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7350, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7700, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7700, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7700, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7700, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7700, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7700, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7700, function() local x = find(h, "ScarChip6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7700, function() local x = find(h, "ScarChip7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7700, function() local x = find(h, "ScarChip8"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7700, function() local x = find(h, "ScarChip9"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7700, function() local x = find(h, "ScarChip10"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7700, function() local x = find(h, "ScarChip11"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7700, function() local x = find(h, "ScarChip12"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7700, function() local x = find(h, "ScarChip13"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8050, function() local x = find(h, "Gear8"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8050, function() local x = find(h, "Gear8Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8750, function() local x = find(h, "Gear9"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.8750, function() local x = find(h, "Gear9Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.9450, function() local x = find(h, "ScarRim"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.1200, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.1200, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.1200, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.1200, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.1200, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.1200, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.1200, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.1200, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.1200, function() local x = find(h, "GearBolt8"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.1200, function() local x = find(h, "GearBolt9"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.29 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M