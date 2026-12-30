-- IronBash: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "IronBash", DURATION = 5.462}
M.NEEDS = {textures = {"sim:beam_energy__vt", "sim:beam_paint__vt", "sim:beam_slash", "sim:beam_slash__em", "sim:bolt_2x2", "sim:crack_glow", "sim:crack_glow__em", "sim:fire_cel_4x4", "sim:flame_tongue", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_paint_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle", "sim:stone_cel", "sim:stone_cel__em"}, meshes = {"sim:crater_rim", "sim:dome", "sim:of_bolt", "sim:of_gear_a", "sim:of_gear_b", "sim:of_swing_0", "sim:of_swing_1", "sim:of_swing_2", "sim:of_swing_3", "sim:of_swing_4", "sim:plane", "sim:rock_0", "sim:rock_1", "sim:rock_2", "sim:rock_3", "sim:rock_4"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[IronBash] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[IronBash] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[IronBash] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[IronBash] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[IronBash] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = Instance.new("Part"); I[1].Name = "Click0"
  I[1]:SetAttribute("SimPath", "Click0")
  soft(I[1], "CFrame", CFrame.new(3.16, 1.316, -0.986, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(1, 1, 1))
  soft(I[1], "Transparency", 1)
  soft(I[1], "Shape", Enum.PartType.Ball)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("Attachment"); I[2].Name = "A"
  I[2]:SetAttribute("SimPath", "Click0.A")
  soft(I[2], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[2].Parent = I[1]
  I[3] = Instance.new("ParticleEmitter"); I[3].Name = "Glint"
  I[3]:SetAttribute("SimPath", "Click0.A.Glint")
  soft(I[3], "Brightness", 4)
  soft(I[3], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[3], "Enabled", true)
  soft(I[3], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[3], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[3], "FlipbookStartRandom", true)
  soft(I[3], "Lifetime", NumberRange.new(0.07, 0.07))
  soft(I[3], "LightEmission", 1)
  soft(I[3], "LightInfluence", 0)
  soft(I[3], "Rate", 0)
  soft(I[3], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(1, 0.8, 0)}))
  soft(I[3], "Speed", NumberRange.new(0, 0))
  I[3].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[3], "ZOffset", 2)
  I[3].Rate = 0
  I[3].Parent = I[2]
  I[4] = Instance.new("ParticleEmitter"); I[4].Name = "Spit"
  I[4]:SetAttribute("SimPath", "Click0.Spit")
  soft(I[4], "Acceleration", Vector3.new(0, -15.681, 0))
  soft(I[4], "Brightness", 6)
  soft(I[4], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[4], "Drag", 2.951)
  soft(I[4], "Enabled", true)
  soft(I[4], "Lifetime", NumberRange.new(0.18, 0.375))
  soft(I[4], "LightEmission", 1)
  soft(I[4], "LightInfluence", 0)
  soft(I[4], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[4], "Rate", 0)
  soft(I[4], "Rotation", NumberRange.new(90, 90))
  soft(I[4], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[4], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[4], "Speed", NumberRange.new(5.9023, 13.2802))
  soft(I[4], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[4].Texture = tex(assets, "sim:spark_needle")
  I[4].Rate = 0
  I[4].Parent = I[1]
  I[5] = Instance.new("Part"); I[5].Name = "Click1"
  I[5]:SetAttribute("SimPath", "Click1")
  soft(I[5], "CFrame", CFrame.new(4.379, 2.612, 1.174, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[5], "Size", Vector3.new(1, 1, 1))
  soft(I[5], "Transparency", 1)
  soft(I[5], "Shape", Enum.PartType.Ball)
  I[5].Anchored = true; I[5].CanCollide = false; I[5].CanQuery = false; I[5].CanTouch = false; I[5].CastShadow = false
  I[5].Parent = folder
  I[6] = Instance.new("Attachment"); I[6].Name = "A"
  I[6]:SetAttribute("SimPath", "Click1.A")
  soft(I[6], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[6].Parent = I[5]
  I[7] = Instance.new("ParticleEmitter"); I[7].Name = "Glint"
  I[7]:SetAttribute("SimPath", "Click1.A.Glint")
  soft(I[7], "Brightness", 4)
  soft(I[7], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[7], "Enabled", true)
  soft(I[7], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[7], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[7], "FlipbookStartRandom", true)
  soft(I[7], "Lifetime", NumberRange.new(0.07, 0.07))
  soft(I[7], "LightEmission", 1)
  soft(I[7], "LightInfluence", 0)
  soft(I[7], "Rate", 0)
  soft(I[7], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(1, 1.15, 0)}))
  soft(I[7], "Speed", NumberRange.new(0, 0))
  I[7].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[7], "ZOffset", 2)
  I[7].Rate = 0
  I[7].Parent = I[6]
  I[8] = Instance.new("ParticleEmitter"); I[8].Name = "Spit"
  I[8]:SetAttribute("SimPath", "Click1.Spit")
  soft(I[8], "Acceleration", Vector3.new(0, -15.681, 0))
  soft(I[8], "Brightness", 6)
  soft(I[8], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[8], "Drag", 2.951)
  soft(I[8], "Enabled", true)
  soft(I[8], "Lifetime", NumberRange.new(0.18, 0.375))
  soft(I[8], "LightEmission", 1)
  soft(I[8], "LightInfluence", 0)
  soft(I[8], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[8], "Rate", 0)
  soft(I[8], "Rotation", NumberRange.new(90, 90))
  soft(I[8], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[8], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[8], "Speed", NumberRange.new(5.9023, 13.2802))
  soft(I[8], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[8].Texture = tex(assets, "sim:spark_needle")
  I[8].Rate = 0
  I[8].Parent = I[5]
  I[9] = Instance.new("Part"); I[9].Name = "Click2"
  I[9]:SetAttribute("SimPath", "Click2")
  soft(I[9], "CFrame", CFrame.new(3.596, 3.977, 3.756, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[9], "Size", Vector3.new(1, 1, 1))
  soft(I[9], "Transparency", 1)
  soft(I[9], "Shape", Enum.PartType.Ball)
  I[9].Anchored = true; I[9].CanCollide = false; I[9].CanQuery = false; I[9].CanTouch = false; I[9].CastShadow = false
  I[9].Parent = folder
  I[10] = Instance.new("Attachment"); I[10].Name = "A"
  I[10]:SetAttribute("SimPath", "Click2.A")
  soft(I[10], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[10].Parent = I[9]
  I[11] = Instance.new("ParticleEmitter"); I[11].Name = "Glint"
  I[11]:SetAttribute("SimPath", "Click2.A.Glint")
  soft(I[11], "Brightness", 4)
  soft(I[11], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[11], "Enabled", true)
  soft(I[11], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[11], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[11], "FlipbookStartRandom", true)
  soft(I[11], "Lifetime", NumberRange.new(0.07, 0.07))
  soft(I[11], "LightEmission", 1)
  soft(I[11], "LightInfluence", 0)
  soft(I[11], "Rate", 0)
  soft(I[11], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  soft(I[11], "Speed", NumberRange.new(0, 0))
  I[11].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[11], "ZOffset", 2)
  I[11].Rate = 0
  I[11].Parent = I[10]
  I[12] = Instance.new("ParticleEmitter"); I[12].Name = "Spit"
  I[12]:SetAttribute("SimPath", "Click2.Spit")
  soft(I[12], "Acceleration", Vector3.new(0, -15.681, 0))
  soft(I[12], "Brightness", 6)
  soft(I[12], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[12], "Drag", 2.951)
  soft(I[12], "Enabled", true)
  soft(I[12], "Lifetime", NumberRange.new(0.18, 0.375))
  soft(I[12], "LightEmission", 1)
  soft(I[12], "LightInfluence", 0)
  soft(I[12], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[12], "Rate", 0)
  soft(I[12], "Rotation", NumberRange.new(90, 90))
  soft(I[12], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[12], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[12], "Speed", NumberRange.new(5.9023, 13.2802))
  soft(I[12], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[12].Texture = tex(assets, "sim:spark_needle")
  I[12].Rate = 0
  I[12].Parent = I[9]
  I[13] = meshPart(assets, "sim:of_swing_0"); I[13].Name = "Swing0"
  I[13]:SetAttribute("SimPath", "Swing0")
  soft(I[13], "CFrame", CFrame.new(3.5428, 2.7848, 0.4202, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[13], "Size", Vector3.new(3.1669, 2.3844, 6.6717))
  soft(I[13], "Color", Color3.new(1, 1, 1))
  soft(I[13], "Material", Enum.Material.SmoothPlastic)
  soft(I[13], "Transparency", 1)
  pcall(function() I[13].DoubleSided = true end)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("SurfaceAppearance"); I[14].Name = "Look"
  I[14]:SetAttribute("SimPath", "Swing0.Look")
  soft(I[14], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[14], "Color", Color3.new(1, 0.62, 0.12))
  I[14].ColorMap = tex(assets, "sim:beam_slash")
  emissiveMask(I[14], tex(assets, "sim:beam_slash__em"))
  soft(I[14], "EmissiveStrength", 2.2)
  soft(I[14], "EmissiveTint", Color3.new(1, 0.7, 0.25))
  I[14].Parent = I[13]
  I[15] = meshPart(assets, "sim:of_swing_1"); I[15].Name = "Swing1"
  I[15]:SetAttribute("SimPath", "Swing1")
  soft(I[15], "CFrame", CFrame.new(1.3105, 2.7581, -1.0064, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[15], "Size", Vector3.new(7.2516, 2.2278, 9.0633))
  soft(I[15], "Color", Color3.new(1, 1, 1))
  soft(I[15], "Material", Enum.Material.SmoothPlastic)
  soft(I[15], "Transparency", 1)
  pcall(function() I[15].DoubleSided = true end)
  I[15].Anchored = true; I[15].CanCollide = false; I[15].CanQuery = false; I[15].CanTouch = false; I[15].CastShadow = false
  I[15].Parent = folder
  I[16] = Instance.new("SurfaceAppearance"); I[16].Name = "Look"
  I[16]:SetAttribute("SimPath", "Swing1.Look")
  soft(I[16], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[16], "Color", Color3.new(1, 0.62, 0.12))
  I[16].ColorMap = tex(assets, "sim:beam_slash")
  emissiveMask(I[16], tex(assets, "sim:beam_slash__em"))
  soft(I[16], "EmissiveStrength", 2.2)
  soft(I[16], "EmissiveTint", Color3.new(1, 0.7, 0.25))
  I[16].Parent = I[15]
  I[17] = meshPart(assets, "sim:of_swing_2"); I[17].Name = "Swing2"
  I[17]:SetAttribute("SimPath", "Swing2")
  soft(I[17], "CFrame", CFrame.new(0.1244, 2.9311, -1.6597, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[17], "Size", Vector3.new(9.3469, 2.4468, 7.3762))
  soft(I[17], "Color", Color3.new(1, 1, 1))
  soft(I[17], "Material", Enum.Material.SmoothPlastic)
  soft(I[17], "Transparency", 1)
  pcall(function() I[17].DoubleSided = true end)
  I[17].Anchored = true; I[17].CanCollide = false; I[17].CanQuery = false; I[17].CanTouch = false; I[17].CastShadow = false
  I[17].Parent = folder
  I[18] = Instance.new("SurfaceAppearance"); I[18].Name = "Look"
  I[18]:SetAttribute("SimPath", "Swing2.Look")
  soft(I[18], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[18], "Color", Color3.new(1, 0.62, 0.12))
  I[18].ColorMap = tex(assets, "sim:beam_slash")
  emissiveMask(I[18], tex(assets, "sim:beam_slash__em"))
  soft(I[18], "EmissiveStrength", 2.2)
  soft(I[18], "EmissiveTint", Color3.new(1, 0.7, 0.25))
  I[18].Parent = I[17]
  I[19] = meshPart(assets, "sim:of_swing_3"); I[19].Name = "Swing3"
  I[19]:SetAttribute("SimPath", "Swing3")
  soft(I[19], "CFrame", CFrame.new(-1.1278, 3.0037, -3.3068, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[19], "Size", Vector3.new(7.3685, 2.3745, 3.7487))
  soft(I[19], "Color", Color3.new(1, 1, 1))
  soft(I[19], "Material", Enum.Material.SmoothPlastic)
  soft(I[19], "Transparency", 1)
  pcall(function() I[19].DoubleSided = true end)
  I[19].Anchored = true; I[19].CanCollide = false; I[19].CanQuery = false; I[19].CanTouch = false; I[19].CastShadow = false
  I[19].Parent = folder
  I[20] = Instance.new("SurfaceAppearance"); I[20].Name = "Look"
  I[20]:SetAttribute("SimPath", "Swing3.Look")
  soft(I[20], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[20], "Color", Color3.new(1, 0.62, 0.12))
  I[20].ColorMap = tex(assets, "sim:beam_slash")
  emissiveMask(I[20], tex(assets, "sim:beam_slash__em"))
  soft(I[20], "EmissiveStrength", 2.2)
  soft(I[20], "EmissiveTint", Color3.new(1, 0.7, 0.25))
  I[20].Parent = I[19]
  I[21] = meshPart(assets, "sim:of_swing_4"); I[21].Name = "Swing4"
  I[21]:SetAttribute("SimPath", "Swing4")
  soft(I[21], "CFrame", CFrame.new(-3.2928, 3.6832, -2.9799, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[21], "Size", Vector3.new(3.0972, 0.9824, 3.2187))
  soft(I[21], "Color", Color3.new(1, 1, 1))
  soft(I[21], "Material", Enum.Material.SmoothPlastic)
  soft(I[21], "Transparency", 1)
  pcall(function() I[21].DoubleSided = true end)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = Instance.new("SurfaceAppearance"); I[22].Name = "Look"
  I[22]:SetAttribute("SimPath", "Swing4.Look")
  soft(I[22], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[22], "Color", Color3.new(1, 0.62, 0.12))
  I[22].ColorMap = tex(assets, "sim:beam_slash")
  emissiveMask(I[22], tex(assets, "sim:beam_slash__em"))
  soft(I[22], "EmissiveStrength", 2.2)
  soft(I[22], "EmissiveTint", Color3.new(1, 0.7, 0.25))
  I[22].Parent = I[21]
  I[23] = Instance.new("Part"); I[23].Name = "Hit"
  I[23]:SetAttribute("SimPath", "Hit")
  soft(I[23], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[23], "Size", Vector3.new(1.6, 1.6, 1.6))
  soft(I[23], "Transparency", 1)
  soft(I[23], "Shape", Enum.PartType.Ball)
  I[23].Anchored = true; I[23].CanCollide = false; I[23].CanQuery = false; I[23].CanTouch = false; I[23].CastShadow = false
  I[23].Parent = folder
  I[24] = Instance.new("Attachment"); I[24].Name = "A"
  I[24]:SetAttribute("SimPath", "Hit.A")
  soft(I[24], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[24].Parent = I[23]
  I[25] = Instance.new("ParticleEmitter"); I[25].Name = "Flash"
  I[25]:SetAttribute("SimPath", "Hit.A.Flash")
  soft(I[25], "Brightness", 4)
  soft(I[25], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[25], "Enabled", true)
  soft(I[25], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[25], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[25], "FlipbookStartRandom", true)
  soft(I[25], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[25], "LightEmission", 1)
  soft(I[25], "LightInfluence", 0)
  soft(I[25], "Rate", 0)
  soft(I[25], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[25], "Speed", NumberRange.new(0, 0))
  I[25].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[25], "ZOffset", 6)
  I[25].Rate = 0
  I[25].Parent = I[24]
  I[26] = Instance.new("ParticleEmitter"); I[26].Name = "Burst"
  I[26]:SetAttribute("SimPath", "Hit.A.Burst")
  soft(I[26], "Brightness", 8)
  soft(I[26], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[26], "Enabled", true)
  soft(I[26], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[26], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[26], "FlipbookBlendFrames", false)
  soft(I[26], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[26], "LightInfluence", 0)
  soft(I[26], "Rate", 0)
  soft(I[26], "Rotation", NumberRange.new(0, 360))
  soft(I[26], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(1, 7.5, 0)}))
  soft(I[26], "Speed", NumberRange.new(0, 0))
  I[26].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[26], "ZOffset", 3)
  I[26].Rate = 0
  I[26].Parent = I[24]
  I[27] = Instance.new("ParticleEmitter"); I[27].Name = "Dark"
  I[27]:SetAttribute("SimPath", "Hit.A.Dark")
  soft(I[27], "Brightness", 3)
  soft(I[27], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[27], "Enabled", true)
  soft(I[27], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[27], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[27], "FlipbookBlendFrames", false)
  soft(I[27], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[27], "LightInfluence", 0)
  soft(I[27], "Rate", 0)
  soft(I[27], "Rotation", NumberRange.new(0, 360))
  soft(I[27], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[27], "Speed", NumberRange.new(0, 0))
  I[27].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[27], "ZOffset", 0.5)
  I[27].Rate = 0
  I[27].Parent = I[24]
  I[28] = Instance.new("ParticleEmitter"); I[28].Name = "Bolt"
  I[28]:SetAttribute("SimPath", "Hit.A.Bolt")
  soft(I[28], "Brightness", 6)
  soft(I[28], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[28], "Enabled", true)
  soft(I[28], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[28], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[28], "FlipbookStartRandom", true)
  soft(I[28], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[28], "LightEmission", 1)
  soft(I[28], "LightInfluence", 0)
  soft(I[28], "Rate", 0)
  soft(I[28], "Rotation", NumberRange.new(0, 360))
  soft(I[28], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.5, 1), NumberSequenceKeypoint.new(1, 6, 1.5)}))
  soft(I[28], "Speed", NumberRange.new(0, 0))
  I[28].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[28], "ZOffset", 4)
  I[28].Rate = 0
  I[28].Parent = I[24]
  I[29] = Instance.new("ParticleEmitter"); I[29].Name = "Needles"
  I[29]:SetAttribute("SimPath", "Hit.Needles")
  soft(I[29], "Brightness", 4.5)
  soft(I[29], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[29], "Drag", 3.689)
  soft(I[29], "Enabled", true)
  soft(I[29], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[29], "LightEmission", 0.5)
  soft(I[29], "LightInfluence", 0)
  soft(I[29], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[29], "Rate", 0)
  soft(I[29], "Rotation", NumberRange.new(90, 90))
  soft(I[29], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[29], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.25, 0.45), NumberSequenceKeypoint.new(0.6, 0.85, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[29], "Speed", NumberRange.new(30.9871, 60.4986))
  soft(I[29], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[29].Texture = tex(assets, "sim:spark_needle")
  soft(I[29], "ZOffset", 2)
  I[29].Rate = 0
  I[29].Parent = I[23]
  I[30] = Instance.new("ParticleEmitter"); I[30].Name = "Fire"
  I[30]:SetAttribute("SimPath", "Hit.Fire")
  soft(I[30], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[30], "Brightness", 7)
  soft(I[30], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[30], "Drag", 2.951)
  soft(I[30], "Enabled", true)
  soft(I[30], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[30], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[30], "FlipbookBlendFrames", false)
  soft(I[30], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[30], "LightInfluence", 0)
  soft(I[30], "Rate", 0)
  soft(I[30], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[30], "Rotation", NumberRange.new(0, 360))
  soft(I[30], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[30], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(0.3, 2.5, 0.7), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  soft(I[30], "Speed", NumberRange.new(6.6401, 17.7069))
  I[30].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[30], "ZOffset", 1.5)
  I[30].Rate = 0
  I[30].Parent = I[23]
  I[31] = Instance.new("ParticleEmitter"); I[31].Name = "Smoke"
  I[31]:SetAttribute("SimPath", "Hit.Smoke")
  soft(I[31], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[31], "Brightness", 3)
  soft(I[31], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[31], "Drag", 2.213)
  soft(I[31], "Enabled", true)
  soft(I[31], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[31], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[31], "FlipbookBlendFrames", false)
  soft(I[31], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[31], "LightInfluence", 0.1)
  soft(I[31], "Rate", 0)
  soft(I[31], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[31], "Rotation", NumberRange.new(0, 360))
  soft(I[31], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[31], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 3.25, 0.75)}))
  soft(I[31], "Speed", NumberRange.new(4.4267, 11.0668))
  I[31].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[31], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[31], "ZOffset", -1)
  I[31].Rate = 0
  I[31].Parent = I[23]
  I[32] = Instance.new("Part"); I[32].Name = "HitSky"
  I[32]:SetAttribute("SimPath", "HitSky")
  soft(I[32], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[32], "Size", Vector3.new(1, 1, 1))
  soft(I[32], "Transparency", 1)
  I[32].Anchored = true; I[32].CanCollide = false; I[32].CanQuery = false; I[32].CanTouch = false; I[32].CastShadow = false
  I[32].Parent = folder
  I[33] = Instance.new("Attachment"); I[33].Name = "A"
  I[33]:SetAttribute("SimPath", "HitSky.A")
  soft(I[33], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[33].Parent = I[32]
  I[34] = Instance.new("ParticleEmitter"); I[34].Name = "Up"
  I[34]:SetAttribute("SimPath", "HitSky.A.Up")
  soft(I[34], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[34], "Brightness", 4)
  soft(I[34], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[34], "Drag", 1.623)
  soft(I[34], "Enabled", true)
  soft(I[34], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[34], "LightEmission", 1)
  soft(I[34], "LightInfluence", 0)
  soft(I[34], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[34], "Rate", 0)
  soft(I[34], "Rotation", NumberRange.new(90, 90))
  soft(I[34], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0.4), NumberSequenceKeypoint.new(0.4, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[34], "Speed", NumberRange.new(25.0848, 54.5963))
  soft(I[34], "SpreadAngle", Vector2.new(40, 40))
  soft(I[34], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[34].Texture = tex(assets, "sim:spark_needle")
  soft(I[34], "ZOffset", 1)
  I[34].Rate = 0
  I[34].Parent = I[33]
  I[35] = Instance.new("ParticleEmitter"); I[35].Name = "Drops"
  I[35]:SetAttribute("SimPath", "HitSky.A.Drops")
  soft(I[35], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[35], "Brightness", 9)
  soft(I[35], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[35], "Drag", 0.738)
  soft(I[35], "Enabled", true)
  soft(I[35], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[35], "LightEmission", 1)
  soft(I[35], "LightInfluence", 0)
  soft(I[35], "Rate", 0)
  soft(I[35], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[35], "Speed", NumberRange.new(11.8046, 33.9382))
  soft(I[35], "SpreadAngle", Vector2.new(65, 65))
  I[35].Texture = tex(assets, "sim:glow_soft")
  I[35].Rate = 0
  I[35].Parent = I[33]
  I[36] = Instance.new("Part"); I[36].Name = "After"
  I[36]:SetAttribute("SimPath", "After")
  soft(I[36], "CFrame", CFrame.new(-1, 1.4, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[36], "Size", Vector3.new(1.2, 1.2, 1.2))
  soft(I[36], "Transparency", 1)
  soft(I[36], "Shape", Enum.PartType.Ball)
  I[36].Anchored = true; I[36].CanCollide = false; I[36].CanQuery = false; I[36].CanTouch = false; I[36].CastShadow = false
  I[36].Parent = folder
  I[37] = Instance.new("Attachment"); I[37].Name = "A"
  I[37]:SetAttribute("SimPath", "After.A")
  soft(I[37], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[37].Parent = I[36]
  I[38] = Instance.new("ParticleEmitter"); I[38].Name = "Flash"
  I[38]:SetAttribute("SimPath", "After.A.Flash")
  soft(I[38], "Brightness", 4)
  soft(I[38], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[38], "Enabled", true)
  soft(I[38], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[38], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[38], "FlipbookStartRandom", true)
  soft(I[38], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[38], "LightEmission", 1)
  soft(I[38], "LightInfluence", 0)
  soft(I[38], "Rate", 0)
  soft(I[38], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.875, 0), NumberSequenceKeypoint.new(1, 3.375, 0)}))
  soft(I[38], "Speed", NumberRange.new(0, 0))
  I[38].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[38], "ZOffset", 6)
  I[38].Rate = 0
  I[38].Parent = I[37]
  I[39] = Instance.new("ParticleEmitter"); I[39].Name = "Burst"
  I[39]:SetAttribute("SimPath", "After.A.Burst")
  soft(I[39], "Brightness", 8)
  soft(I[39], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[39], "Enabled", true)
  soft(I[39], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[39], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[39], "FlipbookBlendFrames", false)
  soft(I[39], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[39], "LightInfluence", 0)
  soft(I[39], "Rate", 0)
  soft(I[39], "Rotation", NumberRange.new(0, 360))
  soft(I[39], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.25, 0), NumberSequenceKeypoint.new(1, 5.625, 0)}))
  soft(I[39], "Speed", NumberRange.new(0, 0))
  I[39].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[39], "ZOffset", 3)
  I[39].Rate = 0
  I[39].Parent = I[37]
  I[40] = Instance.new("ParticleEmitter"); I[40].Name = "Dark"
  I[40]:SetAttribute("SimPath", "After.A.Dark")
  soft(I[40], "Brightness", 3)
  soft(I[40], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[40], "Enabled", true)
  soft(I[40], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[40], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[40], "FlipbookBlendFrames", false)
  soft(I[40], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[40], "LightInfluence", 0)
  soft(I[40], "Rate", 0)
  soft(I[40], "Rotation", NumberRange.new(0, 360))
  soft(I[40], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(1, 6.375, 0)}))
  soft(I[40], "Speed", NumberRange.new(0, 0))
  I[40].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[40], "ZOffset", 0.5)
  I[40].Rate = 0
  I[40].Parent = I[37]
  I[41] = Instance.new("ParticleEmitter"); I[41].Name = "Bolt"
  I[41]:SetAttribute("SimPath", "After.A.Bolt")
  soft(I[41], "Brightness", 6)
  soft(I[41], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[41], "Enabled", true)
  soft(I[41], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[41], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[41], "FlipbookStartRandom", true)
  soft(I[41], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[41], "LightEmission", 1)
  soft(I[41], "LightInfluence", 0)
  soft(I[41], "Rate", 0)
  soft(I[41], "Rotation", NumberRange.new(0, 360))
  soft(I[41], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.625, 0.75), NumberSequenceKeypoint.new(1, 4.5, 1.125)}))
  soft(I[41], "Speed", NumberRange.new(0, 0))
  I[41].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[41], "ZOffset", 4)
  I[41].Rate = 0
  I[41].Parent = I[37]
  I[42] = Instance.new("ParticleEmitter"); I[42].Name = "Needles"
  I[42]:SetAttribute("SimPath", "After.Needles")
  soft(I[42], "Brightness", 4.5)
  soft(I[42], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[42], "Drag", 3.689)
  soft(I[42], "Enabled", true)
  soft(I[42], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[42], "LightEmission", 0.5)
  soft(I[42], "LightInfluence", 0)
  soft(I[42], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[42], "Rate", 0)
  soft(I[42], "Rotation", NumberRange.new(90, 90))
  soft(I[42], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[42], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.9375, 0.3375), NumberSequenceKeypoint.new(0.6, 0.6375, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[42], "Speed", NumberRange.new(23.2403, 45.374))
  soft(I[42], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[42].Texture = tex(assets, "sim:spark_needle")
  soft(I[42], "ZOffset", 2)
  I[42].Rate = 0
  I[42].Parent = I[36]
  I[43] = Instance.new("ParticleEmitter"); I[43].Name = "Fire"
  I[43]:SetAttribute("SimPath", "After.Fire")
  soft(I[43], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[43], "Brightness", 7)
  soft(I[43], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[43], "Drag", 2.951)
  soft(I[43], "Enabled", true)
  soft(I[43], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[43], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[43], "FlipbookBlendFrames", false)
  soft(I[43], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[43], "LightInfluence", 0)
  soft(I[43], "Rate", 0)
  soft(I[43], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[43], "Rotation", NumberRange.new(0, 360))
  soft(I[43], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[43], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.3, 1.875, 0.525), NumberSequenceKeypoint.new(1, 0.45, 0)}))
  soft(I[43], "Speed", NumberRange.new(4.9801, 13.2802))
  I[43].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[43], "ZOffset", 1.5)
  I[43].Rate = 0
  I[43].Parent = I[36]
  I[44] = Instance.new("ParticleEmitter"); I[44].Name = "Smoke"
  I[44]:SetAttribute("SimPath", "After.Smoke")
  soft(I[44], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[44], "Brightness", 3)
  soft(I[44], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[44], "Drag", 2.213)
  soft(I[44], "Enabled", true)
  soft(I[44], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[44], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[44], "FlipbookBlendFrames", false)
  soft(I[44], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[44], "LightInfluence", 0.1)
  soft(I[44], "Rate", 0)
  soft(I[44], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[44], "Rotation", NumberRange.new(0, 360))
  soft(I[44], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[44], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 2.4375, 0.5625)}))
  soft(I[44], "Speed", NumberRange.new(3.32, 8.3001))
  I[44].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[44], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[44], "ZOffset", -1)
  I[44].Rate = 0
  I[44].Parent = I[36]
  I[45] = Instance.new("Part"); I[45].Name = "AfterSky"
  I[45]:SetAttribute("SimPath", "AfterSky")
  soft(I[45], "CFrame", CFrame.new(-1, 1.4, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[45], "Size", Vector3.new(1, 1, 1))
  soft(I[45], "Transparency", 1)
  I[45].Anchored = true; I[45].CanCollide = false; I[45].CanQuery = false; I[45].CanTouch = false; I[45].CastShadow = false
  I[45].Parent = folder
  I[46] = Instance.new("Attachment"); I[46].Name = "A"
  I[46]:SetAttribute("SimPath", "AfterSky.A")
  soft(I[46], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[46].Parent = I[45]
  I[47] = Instance.new("ParticleEmitter"); I[47].Name = "Up"
  I[47]:SetAttribute("SimPath", "AfterSky.A.Up")
  soft(I[47], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[47], "Brightness", 4)
  soft(I[47], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[47], "Drag", 1.623)
  soft(I[47], "Enabled", true)
  soft(I[47], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[47], "LightEmission", 1)
  soft(I[47], "LightInfluence", 0)
  soft(I[47], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[47], "Rate", 0)
  soft(I[47], "Rotation", NumberRange.new(90, 90))
  soft(I[47], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0.4), NumberSequenceKeypoint.new(0.4, 0.5625, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[47], "Speed", NumberRange.new(18.8136, 40.9472))
  soft(I[47], "SpreadAngle", Vector2.new(40, 40))
  soft(I[47], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[47].Texture = tex(assets, "sim:spark_needle")
  soft(I[47], "ZOffset", 1)
  I[47].Rate = 0
  I[47].Parent = I[46]
  I[48] = Instance.new("ParticleEmitter"); I[48].Name = "Drops"
  I[48]:SetAttribute("SimPath", "AfterSky.A.Drops")
  soft(I[48], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[48], "Brightness", 9)
  soft(I[48], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[48], "Drag", 0.738)
  soft(I[48], "Enabled", true)
  soft(I[48], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[48], "LightEmission", 1)
  soft(I[48], "LightInfluence", 0)
  soft(I[48], "Rate", 0)
  soft(I[48], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[48], "Speed", NumberRange.new(8.8535, 25.4537))
  soft(I[48], "SpreadAngle", Vector2.new(65, 65))
  I[48].Texture = tex(assets, "sim:glow_soft")
  I[48].Rate = 0
  I[48].Parent = I[46]
  I[49] = Instance.new("Part"); I[49].Name = "Twist0"
  I[49]:SetAttribute("SimPath", "Twist0")
  soft(I[49], "CFrame", CFrame.new(3.4, 0.5, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[49], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[49], "Transparency", 1)
  I[49].Anchored = true; I[49].CanCollide = false; I[49].CanQuery = false; I[49].CanTouch = false; I[49].CastShadow = false
  I[49].Parent = folder
  I[50] = Instance.new("Attachment"); I[50].Name = "T0"
  I[50]:SetAttribute("SimPath", "Twist0.T0")
  soft(I[50], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[50].Parent = I[49]
  I[51] = Instance.new("Attachment"); I[51].Name = "T1"
  I[51]:SetAttribute("SimPath", "Twist0.T1")
  soft(I[51], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[51].Parent = I[49]
  I[52] = Instance.new("Trail"); I[52].Name = "Trail"
  I[52]:SetAttribute("SimPath", "Twist0.Trail")
  soft(I[52], "Brightness", 4)
  soft(I[52], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[52], "Enabled", true)
  soft(I[52], "FaceCamera", true)
  soft(I[52], "Lifetime", 0.465)
  soft(I[52], "LightEmission", 0.3)
  soft(I[52], "LightInfluence", 0)
  soft(I[52], "MinLength", 0.05)
  I[52].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[52], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[52], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[52].Parent = I[49]
  I[53] = Instance.new("Part"); I[53].Name = "Twist1"
  I[53]:SetAttribute("SimPath", "Twist1")
  soft(I[53], "CFrame", CFrame.new(-1, 0.5, -1.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[53], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[53], "Transparency", 1)
  I[53].Anchored = true; I[53].CanCollide = false; I[53].CanQuery = false; I[53].CanTouch = false; I[53].CastShadow = false
  I[53].Parent = folder
  I[54] = Instance.new("Attachment"); I[54].Name = "T0"
  I[54]:SetAttribute("SimPath", "Twist1.T0")
  soft(I[54], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[54].Parent = I[53]
  I[55] = Instance.new("Attachment"); I[55].Name = "T1"
  I[55]:SetAttribute("SimPath", "Twist1.T1")
  soft(I[55], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[55].Parent = I[53]
  I[56] = Instance.new("Trail"); I[56].Name = "Trail"
  I[56]:SetAttribute("SimPath", "Twist1.Trail")
  soft(I[56], "Brightness", 4)
  soft(I[56], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[56], "Enabled", true)
  soft(I[56], "FaceCamera", true)
  soft(I[56], "Lifetime", 0.465)
  soft(I[56], "LightEmission", 0.3)
  soft(I[56], "LightInfluence", 0)
  soft(I[56], "MinLength", 0.05)
  I[56].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[56], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[56], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[56].Parent = I[53]
  I[57] = Instance.new("Part"); I[57].Name = "Twist2"
  I[57]:SetAttribute("SimPath", "Twist2")
  soft(I[57], "CFrame", CFrame.new(-5.4, 0.5, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[57], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[57], "Transparency", 1)
  I[57].Anchored = true; I[57].CanCollide = false; I[57].CanQuery = false; I[57].CanTouch = false; I[57].CastShadow = false
  I[57].Parent = folder
  I[58] = Instance.new("Attachment"); I[58].Name = "T0"
  I[58]:SetAttribute("SimPath", "Twist2.T0")
  soft(I[58], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[58].Parent = I[57]
  I[59] = Instance.new("Attachment"); I[59].Name = "T1"
  I[59]:SetAttribute("SimPath", "Twist2.T1")
  soft(I[59], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[59].Parent = I[57]
  I[60] = Instance.new("Trail"); I[60].Name = "Trail"
  I[60]:SetAttribute("SimPath", "Twist2.Trail")
  soft(I[60], "Brightness", 4)
  soft(I[60], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[60], "Enabled", true)
  soft(I[60], "FaceCamera", true)
  soft(I[60], "Lifetime", 0.465)
  soft(I[60], "LightEmission", 0.3)
  soft(I[60], "LightInfluence", 0)
  soft(I[60], "MinLength", 0.05)
  I[60].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[60], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[60], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[60].Parent = I[57]
  I[61] = Instance.new("Part"); I[61].Name = "Twist3"
  I[61]:SetAttribute("SimPath", "Twist3")
  soft(I[61], "CFrame", CFrame.new(-1, 0.5, -10.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[61], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[61], "Transparency", 1)
  I[61].Anchored = true; I[61].CanCollide = false; I[61].CanQuery = false; I[61].CanTouch = false; I[61].CastShadow = false
  I[61].Parent = folder
  I[62] = Instance.new("Attachment"); I[62].Name = "T0"
  I[62]:SetAttribute("SimPath", "Twist3.T0")
  soft(I[62], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[62].Parent = I[61]
  I[63] = Instance.new("Attachment"); I[63].Name = "T1"
  I[63]:SetAttribute("SimPath", "Twist3.T1")
  soft(I[63], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[63].Parent = I[61]
  I[64] = Instance.new("Trail"); I[64].Name = "Trail"
  I[64]:SetAttribute("SimPath", "Twist3.Trail")
  soft(I[64], "Brightness", 4)
  soft(I[64], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[64], "Enabled", true)
  soft(I[64], "FaceCamera", true)
  soft(I[64], "Lifetime", 0.465)
  soft(I[64], "LightEmission", 0.3)
  soft(I[64], "LightInfluence", 0)
  soft(I[64], "MinLength", 0.05)
  I[64].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[64], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[64], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[64].Parent = I[61]
  I[65] = Instance.new("Part"); I[65].Name = "Bell"
  I[65]:SetAttribute("SimPath", "Bell")
  soft(I[65], "CFrame", CFrame.new(-1, 3.2, -5.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[65], "Size", Vector3.new(1, 1, 1))
  soft(I[65], "Transparency", 1)
  I[65].Anchored = true; I[65].CanCollide = false; I[65].CanQuery = false; I[65].CanTouch = false; I[65].CastShadow = false
  I[65].Parent = folder
  I[66] = Instance.new("Attachment"); I[66].Name = "A"
  I[66]:SetAttribute("SimPath", "Bell.A")
  soft(I[66], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[66].Parent = I[65]
  I[67] = Instance.new("ParticleEmitter"); I[67].Name = "Ring0"
  I[67]:SetAttribute("SimPath", "Bell.A.Ring0")
  soft(I[67], "Brightness", 8)
  soft(I[67], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[67], "EmissionDirection", Enum.NormalId.Front)
  soft(I[67], "Enabled", true)
  soft(I[67], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[67], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[67], "FlipbookBlendFrames", false)
  soft(I[67], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[67], "LightEmission", 0.4)
  soft(I[67], "LightInfluence", 0)
  soft(I[67], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[67], "Rate", 0)
  soft(I[67], "Rotation", NumberRange.new(0, 360))
  soft(I[67], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.1, 0), NumberSequenceKeypoint.new(0.5, 4.675, 0), NumberSequenceKeypoint.new(1, 5.5, 0)}))
  soft(I[67], "Speed", NumberRange.new(0.0074, 0.0074))
  I[67].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[67], "ZOffset", 0.5)
  I[67].Rate = 0
  I[67].Parent = I[66]
  I[68] = Instance.new("ParticleEmitter"); I[68].Name = "Ring1"
  I[68]:SetAttribute("SimPath", "Bell.A.Ring1")
  soft(I[68], "Brightness", 7)
  soft(I[68], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[68], "EmissionDirection", Enum.NormalId.Front)
  soft(I[68], "Enabled", true)
  soft(I[68], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[68], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[68], "FlipbookBlendFrames", false)
  soft(I[68], "Lifetime", NumberRange.new(0.72, 0.72))
  soft(I[68], "LightEmission", 0.4)
  soft(I[68], "LightInfluence", 0)
  soft(I[68], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[68], "Rate", 0)
  soft(I[68], "Rotation", NumberRange.new(0, 360))
  soft(I[68], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(0.5, 6.375, 0), NumberSequenceKeypoint.new(1, 7.5, 0)}))
  soft(I[68], "Speed", NumberRange.new(0.0074, 0.0074))
  I[68].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[68], "ZOffset", 0.5)
  I[68].Rate = 0
  I[68].Parent = I[66]
  I[69] = Instance.new("ParticleEmitter"); I[69].Name = "Ring2"
  I[69]:SetAttribute("SimPath", "Bell.A.Ring2")
  soft(I[69], "Brightness", 2.5)
  soft(I[69], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[69], "EmissionDirection", Enum.NormalId.Front)
  soft(I[69], "Enabled", true)
  soft(I[69], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[69], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[69], "FlipbookBlendFrames", false)
  soft(I[69], "Lifetime", NumberRange.new(0.81, 0.81))
  soft(I[69], "LightEmission", 0.4)
  soft(I[69], "LightInfluence", 0)
  soft(I[69], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[69], "Rate", 0)
  soft(I[69], "Rotation", NumberRange.new(0, 360))
  soft(I[69], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.9, 0), NumberSequenceKeypoint.new(0.5, 8.075, 0), NumberSequenceKeypoint.new(1, 9.5, 0)}))
  soft(I[69], "Speed", NumberRange.new(0.0074, 0.0074))
  I[69].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[69], "ZOffset", 0.5)
  I[69].Rate = 0
  I[69].Parent = I[66]
  I[70] = Instance.new("Part"); I[70].Name = "Floor"
  I[70]:SetAttribute("SimPath", "Floor")
  soft(I[70], "CFrame", CFrame.new(-1, 0.45, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[70], "Size", Vector3.new(3.36, 0.1, 3.36))
  soft(I[70], "Transparency", 1)
  I[70].Anchored = true; I[70].CanCollide = false; I[70].CanQuery = false; I[70].CanTouch = false; I[70].CastShadow = false
  I[70].Parent = folder
  I[71] = Instance.new("Attachment"); I[71].Name = "A"
  I[71]:SetAttribute("SimPath", "Floor.A")
  soft(I[71], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[71].Parent = I[70]
  I[72] = Instance.new("ParticleEmitter"); I[72].Name = "Ring0"
  I[72]:SetAttribute("SimPath", "Floor.A.Ring0")
  soft(I[72], "Brightness", 5)
  soft(I[72], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[72], "Enabled", true)
  soft(I[72], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[72], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[72], "FlipbookBlendFrames", false)
  soft(I[72], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[72], "LightEmission", 0.2)
  soft(I[72], "LightInfluence", 0)
  soft(I[72], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[72], "Rate", 0)
  soft(I[72], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.8, 0), NumberSequenceKeypoint.new(1, 14, 0)}))
  soft(I[72], "Speed", NumberRange.new(0.0074, 0.0074))
  I[72].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[72], "ZOffset", 0.3)
  I[72].Rate = 0
  I[72].Parent = I[71]
  I[73] = Instance.new("ParticleEmitter"); I[73].Name = "Ring1"
  I[73]:SetAttribute("SimPath", "Floor.A.Ring1")
  soft(I[73], "Brightness", 5)
  soft(I[73], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[73], "Enabled", true)
  soft(I[73], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[73], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[73], "FlipbookBlendFrames", false)
  soft(I[73], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[73], "LightEmission", 0.2)
  soft(I[73], "LightInfluence", 0)
  soft(I[73], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[73], "Rate", 0)
  soft(I[73], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.8, 0), NumberSequenceKeypoint.new(1, 10.92, 0)}))
  soft(I[73], "Speed", NumberRange.new(0.0074, 0.0074))
  I[73].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[73], "ZOffset", 0.25)
  I[73].Rate = 0
  I[73].Parent = I[71]
  I[74] = Instance.new("ParticleEmitter"); I[74].Name = "Race"
  I[74]:SetAttribute("SimPath", "Floor.Race")
  soft(I[74], "Brightness", 4)
  soft(I[74], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[74], "Drag", 3.689)
  soft(I[74], "Enabled", true)
  soft(I[74], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[74], "LightEmission", 0.6)
  soft(I[74], "LightInfluence", 0)
  soft(I[74], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[74], "Rate", 0)
  soft(I[74], "Rotation", NumberRange.new(90, 90))
  soft(I[74], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[74], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[74], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.792, 0.672), NumberSequenceKeypoint.new(0.5, 1.344, 0.448), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[74], "Speed", NumberRange.new(24.7897, 54.5373))
  soft(I[74], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[74].Texture = tex(assets, "sim:spark_needle")
  I[74].Rate = 0
  I[74].Parent = I[70]
  I[75] = Instance.new("Part"); I[75].Name = "FloorDust"
  I[75]:SetAttribute("SimPath", "FloorDust")
  soft(I[75], "CFrame", CFrame.new(-1, 2.62, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[75], "Size", Vector3.new(4.48, 0.5, 4.48))
  soft(I[75], "Transparency", 1)
  I[75].Anchored = true; I[75].CanCollide = false; I[75].CanQuery = false; I[75].CanTouch = false; I[75].CastShadow = false
  I[75].Parent = folder
  I[76] = Instance.new("ParticleEmitter"); I[76].Name = "Puffs"
  I[76]:SetAttribute("SimPath", "FloorDust.Puffs")
  soft(I[76], "Brightness", 4)
  soft(I[76], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[76], "Drag", 2.213)
  soft(I[76], "Enabled", true)
  soft(I[76], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[76], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[76], "FlipbookBlendFrames", false)
  soft(I[76], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[76], "LightInfluence", 0.2)
  soft(I[76], "Rate", 0)
  soft(I[76], "Rotation", NumberRange.new(0, 360))
  soft(I[76], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[76], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[76], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.784, 0.224), NumberSequenceKeypoint.new(1, 2.128, 0.448)}))
  soft(I[76], "Speed", NumberRange.new(11.5685, 23.137))
  I[76].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[76], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[76].Rate = 0
  I[76].Parent = I[75]
  I[77] = meshPart(assets, "sim:dome"); I[77].Name = "FloorDome"
  I[77]:SetAttribute("SimPath", "FloorDome")
  soft(I[77], "CFrame", CFrame.new(-1, 0.1, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[77], "Size", Vector3.new(2, 1, 2))
  soft(I[77], "Color", Color3.new(1, 1, 1))
  soft(I[77], "Material", Enum.Material.SmoothPlastic)
  soft(I[77], "Transparency", 1)
  pcall(function() I[77].DoubleSided = true end)
  I[77].Anchored = true; I[77].CanCollide = false; I[77].CanQuery = false; I[77].CanTouch = false; I[77].CastShadow = false
  I[77].Parent = folder
  I[78] = Instance.new("SurfaceAppearance"); I[78].Name = "Look"
  I[78]:SetAttribute("SimPath", "FloorDome.Look")
  soft(I[78], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[78], "Color", Color3.new(1, 0.62, 0.12))
  I[78].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[78], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[78], "EmissiveStrength", 2.5)
  soft(I[78], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[78].Parent = I[77]
  I[79] = meshPart(assets, "sim:dome"); I[79].Name = "FloorShell"
  I[79]:SetAttribute("SimPath", "FloorShell")
  soft(I[79], "CFrame", CFrame.new(-1, 0.1, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[79], "Size", Vector3.new(2, 1, 2))
  soft(I[79], "Color", Color3.new(0.75, 0.2, 0.01))
  soft(I[79], "Material", Enum.Material.Neon)
  soft(I[79], "Transparency", 1)
  pcall(function() I[79].DoubleSided = true end)
  I[79].Anchored = true; I[79].CanCollide = false; I[79].CanQuery = false; I[79].CanTouch = false; I[79].CastShadow = false
  I[79].Parent = folder
  I[80] = Instance.new("Part"); I[80].Name = "Floor2"
  I[80]:SetAttribute("SimPath", "Floor2")
  soft(I[80], "CFrame", CFrame.new(-1, 0.45, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[80], "Size", Vector3.new(2.4, 0.1, 2.4))
  soft(I[80], "Transparency", 1)
  I[80].Anchored = true; I[80].CanCollide = false; I[80].CanQuery = false; I[80].CanTouch = false; I[80].CastShadow = false
  I[80].Parent = folder
  I[81] = Instance.new("Attachment"); I[81].Name = "A"
  I[81]:SetAttribute("SimPath", "Floor2.A")
  soft(I[81], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[81].Parent = I[80]
  I[82] = Instance.new("ParticleEmitter"); I[82].Name = "Ring0"
  I[82]:SetAttribute("SimPath", "Floor2.A.Ring0")
  soft(I[82], "Brightness", 5)
  soft(I[82], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[82], "Enabled", true)
  soft(I[82], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[82], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[82], "FlipbookBlendFrames", false)
  soft(I[82], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[82], "LightEmission", 0.2)
  soft(I[82], "LightInfluence", 0)
  soft(I[82], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[82], "Rate", 0)
  soft(I[82], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(1, 10, 0)}))
  soft(I[82], "Speed", NumberRange.new(0.0074, 0.0074))
  I[82].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[82], "ZOffset", 0.3)
  I[82].Rate = 0
  I[82].Parent = I[81]
  I[83] = Instance.new("ParticleEmitter"); I[83].Name = "Race"
  I[83]:SetAttribute("SimPath", "Floor2.Race")
  soft(I[83], "Brightness", 4)
  soft(I[83], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[83], "Drag", 3.689)
  soft(I[83], "Enabled", true)
  soft(I[83], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[83], "LightEmission", 0.6)
  soft(I[83], "LightInfluence", 0)
  soft(I[83], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[83], "Rate", 0)
  soft(I[83], "Rotation", NumberRange.new(90, 90))
  soft(I[83], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[83], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[83], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.28, 0.48), NumberSequenceKeypoint.new(0.5, 0.96, 0.32), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[83], "Speed", NumberRange.new(17.7069, 38.9552))
  soft(I[83], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[83].Texture = tex(assets, "sim:spark_needle")
  I[83].Rate = 0
  I[83].Parent = I[80]
  I[84] = Instance.new("Part"); I[84].Name = "Floor2Dust"
  I[84]:SetAttribute("SimPath", "Floor2Dust")
  soft(I[84], "CFrame", CFrame.new(-1, 2.3, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[84], "Size", Vector3.new(3.2, 0.5, 3.2))
  soft(I[84], "Transparency", 1)
  I[84].Anchored = true; I[84].CanCollide = false; I[84].CanQuery = false; I[84].CanTouch = false; I[84].CastShadow = false
  I[84].Parent = folder
  I[85] = Instance.new("ParticleEmitter"); I[85].Name = "Puffs"
  I[85]:SetAttribute("SimPath", "Floor2Dust.Puffs")
  soft(I[85], "Brightness", 4)
  soft(I[85], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[85], "Drag", 2.213)
  soft(I[85], "Enabled", true)
  soft(I[85], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[85], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[85], "FlipbookBlendFrames", false)
  soft(I[85], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[85], "LightInfluence", 0.2)
  soft(I[85], "Rate", 0)
  soft(I[85], "Rotation", NumberRange.new(0, 360))
  soft(I[85], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[85], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[85], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.56, 0.16), NumberSequenceKeypoint.new(1, 1.52, 0.32)}))
  soft(I[85], "Speed", NumberRange.new(8.2632, 16.5265))
  I[85].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[85], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[85].Rate = 0
  I[85].Parent = I[84]
  I[86] = meshPart(assets, "sim:plane"); I[86].Name = "ScarCrack0"
  I[86]:SetAttribute("SimPath", "ScarCrack0")
  soft(I[86], "CFrame", CFrame.new(-1, 0.24, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[86], "Size", Vector3.new(6.5, 0.05, 6.5))
  soft(I[86], "Color", Color3.new(1, 1, 1))
  soft(I[86], "Material", Enum.Material.SmoothPlastic)
  soft(I[86], "Transparency", 1)
  pcall(function() I[86].DoubleSided = true end)
  I[86].Anchored = true; I[86].CanCollide = false; I[86].CanQuery = false; I[86].CanTouch = false; I[86].CastShadow = false
  I[86].Parent = folder
  I[87] = Instance.new("SurfaceAppearance"); I[87].Name = "Look"
  I[87]:SetAttribute("SimPath", "ScarCrack0.Look")
  soft(I[87], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[87], "Color", Color3.new(1, 0.33, 0.03))
  I[87].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[87], tex(assets, "sim:crack_glow__em"))
  soft(I[87], "EmissiveStrength", 3.5)
  soft(I[87], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[87].Parent = I[86]
  I[88] = meshPart(assets, "sim:plane"); I[88].Name = "ScarCrack1"
  I[88]:SetAttribute("SimPath", "ScarCrack1")
  soft(I[88], "CFrame", CFrame.new(-1, 0.26, -6, 0.225, 0, 0.9744, 0, 1, 0, -0.9744, 0, 0.225))
  soft(I[88], "Size", Vector3.new(4.68, 0.05, 4.68))
  soft(I[88], "Color", Color3.new(1, 1, 1))
  soft(I[88], "Material", Enum.Material.SmoothPlastic)
  soft(I[88], "Transparency", 1)
  pcall(function() I[88].DoubleSided = true end)
  I[88].Anchored = true; I[88].CanCollide = false; I[88].CanQuery = false; I[88].CanTouch = false; I[88].CastShadow = false
  I[88].Parent = folder
  I[89] = Instance.new("SurfaceAppearance"); I[89].Name = "Look"
  I[89]:SetAttribute("SimPath", "ScarCrack1.Look")
  soft(I[89], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[89], "Color", Color3.new(1, 0.33, 0.03))
  I[89].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[89], tex(assets, "sim:crack_glow__em"))
  soft(I[89], "EmissiveStrength", 3.5)
  soft(I[89], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[89].Parent = I[88]
  I[90] = meshPart(assets, "sim:plane"); I[90].Name = "ScarCrack2"
  I[90]:SetAttribute("SimPath", "ScarCrack2")
  soft(I[90], "CFrame", CFrame.new(-1, 0.28, -6, -0.8988, 0, 0.4384, 0, 1, 0, -0.4384, 0, -0.8988))
  soft(I[90], "Size", Vector3.new(3.25, 0.05, 3.25))
  soft(I[90], "Color", Color3.new(1, 1, 1))
  soft(I[90], "Material", Enum.Material.SmoothPlastic)
  soft(I[90], "Transparency", 1)
  pcall(function() I[90].DoubleSided = true end)
  I[90].Anchored = true; I[90].CanCollide = false; I[90].CanQuery = false; I[90].CanTouch = false; I[90].CastShadow = false
  I[90].Parent = folder
  I[91] = Instance.new("SurfaceAppearance"); I[91].Name = "Look"
  I[91]:SetAttribute("SimPath", "ScarCrack2.Look")
  soft(I[91], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[91], "Color", Color3.new(1, 0.62, 0.12))
  I[91].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[91], tex(assets, "sim:crack_glow__em"))
  soft(I[91], "EmissiveStrength", 4)
  soft(I[91], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[91].Parent = I[90]
  I[92] = meshPart(assets, "sim:plane"); I[92].Name = "ScarCrack3"
  I[92]:SetAttribute("SimPath", "ScarCrack3")
  soft(I[92], "CFrame", CFrame.new(-1, 0.31, -6, -0.6293, 0, -0.7771, 0, 1, 0, 0.7771, 0, -0.6293))
  soft(I[92], "Size", Vector3.new(6.175, 0.05, 6.175))
  soft(I[92], "Color", Color3.new(1, 1, 1))
  soft(I[92], "Material", Enum.Material.SmoothPlastic)
  soft(I[92], "Transparency", 1)
  pcall(function() I[92].DoubleSided = true end)
  I[92].Anchored = true; I[92].CanCollide = false; I[92].CanQuery = false; I[92].CanTouch = false; I[92].CastShadow = false
  I[92].Parent = folder
  I[93] = Instance.new("SurfaceAppearance"); I[93].Name = "Look"
  I[93]:SetAttribute("SimPath", "ScarCrack3.Look")
  soft(I[93], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[93], "Color", Color3.new(1, 0.33, 0.03))
  I[93].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[93], tex(assets, "sim:glow_falloff__em"))
  soft(I[93], "EmissiveStrength", 1.6)
  soft(I[93], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[93].Parent = I[92]
  I[94] = meshPart(assets, "sim:crater_rim"); I[94].Name = "ScarRim"
  I[94]:SetAttribute("SimPath", "ScarRim")
  soft(I[94], "CFrame", CFrame.new(-0.9704, 0, -6.0322, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907))
  soft(I[94], "Size", Vector3.new(5.3557, 0.05, 5.5639))
  soft(I[94], "Color", Color3.new(1, 1, 1))
  soft(I[94], "Material", Enum.Material.SmoothPlastic)
  soft(I[94], "Transparency", 1)
  pcall(function() I[94].DoubleSided = true end)
  I[94].Anchored = true; I[94].CanCollide = false; I[94].CanQuery = false; I[94].CanTouch = false; I[94].CastShadow = false
  I[94].Parent = folder
  I[95] = Instance.new("SurfaceAppearance"); I[95].Name = "Look"
  I[95]:SetAttribute("SimPath", "ScarRim.Look")
  soft(I[95], "Color", Color3.new(0.5, 0.44, 0.4))
  I[95].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[95], tex(assets, "sim:stone_cel__em"))
  soft(I[95], "EmissiveStrength", 0.3)
  soft(I[95], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[95].Parent = I[94]
  I[96] = meshPart(assets, "sim:rock_4"); I[96].Name = "ScarChip0"
  I[96]:SetAttribute("SimPath", "ScarChip0")
  soft(I[96], "CFrame", CFrame.new(-1.4762, 1.0376, -6.414, -0.8149, 0, 0.5797, 0.2353, 0.9139, 0.3307, -0.5298, 0.4059, -0.7447))
  soft(I[96], "Size", Vector3.new(0.8012, 0.6915, 0.6597))
  soft(I[96], "Color", Color3.new(1, 1, 1))
  soft(I[96], "Material", Enum.Material.SmoothPlastic)
  soft(I[96], "Transparency", 1)
  pcall(function() I[96].DoubleSided = true end)
  I[96].Anchored = true; I[96].CanCollide = false; I[96].CanQuery = false; I[96].CanTouch = false; I[96].CastShadow = false
  I[96].Parent = folder
  I[97] = Instance.new("SurfaceAppearance"); I[97].Name = "Look"
  I[97]:SetAttribute("SimPath", "ScarChip0.Look")
  soft(I[97], "Color", Color3.new(0.5397, 0.462, 0.4165))
  I[97].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[97], tex(assets, "sim:stone_cel__em"))
  soft(I[97], "EmissiveStrength", 0.25)
  soft(I[97], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[97].Parent = I[96]
  I[98] = Instance.new("ParticleEmitter"); I[98].Name = "Tail"
  I[98]:SetAttribute("SimPath", "ScarChip0.Tail")
  soft(I[98], "Brightness", 8)
  soft(I[98], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[98], "Enabled", true)
  soft(I[98], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[98], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[98], "FlipbookBlendFrames", false)
  soft(I[98], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[98], "LightEmission", 0.3)
  soft(I[98], "LightInfluence", 0)
  soft(I[98], "Rate", 0)
  soft(I[98], "Rotation", NumberRange.new(0, 360))
  soft(I[98], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7042, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[98], "Speed", NumberRange.new(0, 0))
  I[98].Texture = tex(assets, "sim:fire_cel_4x4")
  I[98].Rate = 0
  I[98].Parent = I[96]
  I[99] = meshPart(assets, "sim:rock_0"); I[99].Name = "ScarChip1"
  I[99]:SetAttribute("SimPath", "ScarChip1")
  soft(I[99], "CFrame", CFrame.new(-0.6395, 0.9161, -6.2282, -0.1135, 0, -0.9935, 0.7112, -0.6983, -0.0813, -0.6938, -0.7158, 0.0793))
  soft(I[99], "Size", Vector3.new(1.6285, 1.2881, 1.5274))
  soft(I[99], "Color", Color3.new(1, 1, 1))
  soft(I[99], "Material", Enum.Material.SmoothPlastic)
  soft(I[99], "Transparency", 1)
  pcall(function() I[99].DoubleSided = true end)
  I[99].Anchored = true; I[99].CanCollide = false; I[99].CanQuery = false; I[99].CanTouch = false; I[99].CastShadow = false
  I[99].Parent = folder
  I[100] = Instance.new("SurfaceAppearance"); I[100].Name = "Look"
  I[100]:SetAttribute("SimPath", "ScarChip1.Look")
  soft(I[100], "Color", Color3.new(0.5318, 0.4708, 0.3487))
  I[100].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[100], tex(assets, "sim:stone_cel__em"))
  soft(I[100], "EmissiveStrength", 0.25)
  soft(I[100], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[100].Parent = I[99]
  I[101] = meshPart(assets, "sim:rock_1"); I[101].Name = "ScarChip2"
  I[101]:SetAttribute("SimPath", "ScarChip2")
  soft(I[101], "CFrame", CFrame.new(-1.2397, 1.3453, -5.9132, 0.5778, 0, -0.8162, 0.55, 0.7389, 0.3894, 0.603, -0.6739, 0.4269))
  soft(I[101], "Size", Vector3.new(1.5219, 0.7376, 0.9322))
  soft(I[101], "Color", Color3.new(1, 1, 1))
  soft(I[101], "Material", Enum.Material.SmoothPlastic)
  soft(I[101], "Transparency", 1)
  pcall(function() I[101].DoubleSided = true end)
  I[101].Anchored = true; I[101].CanCollide = false; I[101].CanQuery = false; I[101].CanTouch = false; I[101].CastShadow = false
  I[101].Parent = folder
  I[102] = Instance.new("SurfaceAppearance"); I[102].Name = "Look"
  I[102]:SetAttribute("SimPath", "ScarChip2.Look")
  soft(I[102], "Color", Color3.new(0.4885, 0.4195, 0.3999))
  I[102].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[102], tex(assets, "sim:stone_cel__em"))
  soft(I[102], "EmissiveStrength", 0.25)
  soft(I[102], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[102].Parent = I[101]
  I[103] = Instance.new("ParticleEmitter"); I[103].Name = "Tail"
  I[103]:SetAttribute("SimPath", "ScarChip2.Tail")
  soft(I[103], "Brightness", 8)
  soft(I[103], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[103], "Enabled", true)
  soft(I[103], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[103], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[103], "FlipbookBlendFrames", false)
  soft(I[103], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[103], "LightEmission", 0.3)
  soft(I[103], "LightInfluence", 0)
  soft(I[103], "Rate", 0)
  soft(I[103], "Rotation", NumberRange.new(0, 360))
  soft(I[103], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7042, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[103], "Speed", NumberRange.new(0, 0))
  I[103].Texture = tex(assets, "sim:fire_cel_4x4")
  I[103].Rate = 0
  I[103].Parent = I[101]
  I[104] = meshPart(assets, "sim:rock_2"); I[104].Name = "ScarChip3"
  I[104]:SetAttribute("SimPath", "ScarChip3")
  soft(I[104], "CFrame", CFrame.new(-1.0345, 1.0057, -5.4033, -0.8536, 0, 0.5209, 0.4908, 0.3353, 0.8042, -0.1747, 0.9421, -0.2863))
  soft(I[104], "Size", Vector3.new(0.9899, 1.2717, 1.3989))
  soft(I[104], "Color", Color3.new(1, 1, 1))
  soft(I[104], "Material", Enum.Material.SmoothPlastic)
  soft(I[104], "Transparency", 1)
  pcall(function() I[104].DoubleSided = true end)
  I[104].Anchored = true; I[104].CanCollide = false; I[104].CanQuery = false; I[104].CanTouch = false; I[104].CastShadow = false
  I[104].Parent = folder
  I[105] = Instance.new("SurfaceAppearance"); I[105].Name = "Look"
  I[105]:SetAttribute("SimPath", "ScarChip3.Look")
  soft(I[105], "Color", Color3.new(0.4503, 0.4436, 0.3676))
  I[105].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[105], tex(assets, "sim:stone_cel__em"))
  soft(I[105], "EmissiveStrength", 0.25)
  soft(I[105], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[105].Parent = I[104]
  I[106] = meshPart(assets, "sim:rock_3"); I[106].Name = "ScarChip4"
  I[106]:SetAttribute("SimPath", "ScarChip4")
  soft(I[106], "CFrame", CFrame.new(-0.8615, 0.9425, -6.2027, -0.967, 0, 0.2547, 0.2287, 0.4397, 0.8685, -0.112, 0.8981, -0.4252))
  soft(I[106], "Size", Vector3.new(2.0362, 0.6915, 1.8573))
  soft(I[106], "Color", Color3.new(1, 1, 1))
  soft(I[106], "Material", Enum.Material.SmoothPlastic)
  soft(I[106], "Transparency", 1)
  pcall(function() I[106].DoubleSided = true end)
  I[106].Anchored = true; I[106].CanCollide = false; I[106].CanQuery = false; I[106].CanTouch = false; I[106].CastShadow = false
  I[106].Parent = folder
  I[107] = Instance.new("SurfaceAppearance"); I[107].Name = "Look"
  I[107]:SetAttribute("SimPath", "ScarChip4.Look")
  soft(I[107], "Color", Color3.new(0.4304, 0.4507, 0.4296))
  I[107].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[107], tex(assets, "sim:stone_cel__em"))
  soft(I[107], "EmissiveStrength", 0.25)
  soft(I[107], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[107].Parent = I[106]
  I[108] = Instance.new("ParticleEmitter"); I[108].Name = "Tail"
  I[108]:SetAttribute("SimPath", "ScarChip4.Tail")
  soft(I[108], "Brightness", 8)
  soft(I[108], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[108], "Enabled", true)
  soft(I[108], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[108], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[108], "FlipbookBlendFrames", false)
  soft(I[108], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[108], "LightEmission", 0.3)
  soft(I[108], "LightInfluence", 0)
  soft(I[108], "Rate", 0)
  soft(I[108], "Rotation", NumberRange.new(0, 360))
  soft(I[108], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7042, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[108], "Speed", NumberRange.new(0, 0))
  I[108].Texture = tex(assets, "sim:fire_cel_4x4")
  I[108].Rate = 0
  I[108].Parent = I[106]
  I[109] = meshPart(assets, "sim:rock_4"); I[109].Name = "ScarChip5"
  I[109]:SetAttribute("SimPath", "ScarChip5")
  soft(I[109], "CFrame", CFrame.new(-0.8554, 1.2908, -6.2479, -0.939, 0, 0.3438, 0.3208, 0.3598, 0.8761, -0.1237, 0.933, -0.3379))
  soft(I[109], "Size", Vector3.new(1.4928, 1.2883, 1.2291))
  soft(I[109], "Color", Color3.new(1, 1, 1))
  soft(I[109], "Material", Enum.Material.SmoothPlastic)
  soft(I[109], "Transparency", 1)
  pcall(function() I[109].DoubleSided = true end)
  I[109].Anchored = true; I[109].CanCollide = false; I[109].CanQuery = false; I[109].CanTouch = false; I[109].CastShadow = false
  I[109].Parent = folder
  I[110] = Instance.new("SurfaceAppearance"); I[110].Name = "Look"
  I[110]:SetAttribute("SimPath", "ScarChip5.Look")
  soft(I[110], "Color", Color3.new(0.4421, 0.416, 0.4362))
  I[110].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[110], tex(assets, "sim:stone_cel__em"))
  soft(I[110], "EmissiveStrength", 0.25)
  soft(I[110], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[110].Parent = I[109]
  I[111] = meshPart(assets, "sim:rock_0"); I[111].Name = "ScarChip6"
  I[111]:SetAttribute("SimPath", "ScarChip6")
  soft(I[111], "CFrame", CFrame.new(-1.0913, 0.9248, -6.5288, 0.4891, 0, 0.8723, 0.2969, 0.9403, -0.1664, -0.8202, 0.3403, 0.4599))
  soft(I[111], "Size", Vector3.new(1.8336, 1.4504, 1.7199))
  soft(I[111], "Color", Color3.new(1, 1, 1))
  soft(I[111], "Material", Enum.Material.SmoothPlastic)
  soft(I[111], "Transparency", 1)
  pcall(function() I[111].DoubleSided = true end)
  I[111].Anchored = true; I[111].CanCollide = false; I[111].CanQuery = false; I[111].CanTouch = false; I[111].CastShadow = false
  I[111].Parent = folder
  I[112] = Instance.new("SurfaceAppearance"); I[112].Name = "Look"
  I[112]:SetAttribute("SimPath", "ScarChip6.Look")
  soft(I[112], "Color", Color3.new(0.5096, 0.3905, 0.3441))
  I[112].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[112], tex(assets, "sim:stone_cel__em"))
  soft(I[112], "EmissiveStrength", 0.25)
  soft(I[112], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[112].Parent = I[111]
  I[113] = Instance.new("ParticleEmitter"); I[113].Name = "Tail"
  I[113]:SetAttribute("SimPath", "ScarChip6.Tail")
  soft(I[113], "Brightness", 8)
  soft(I[113], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[113], "Enabled", true)
  soft(I[113], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[113], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[113], "FlipbookBlendFrames", false)
  soft(I[113], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[113], "LightEmission", 0.3)
  soft(I[113], "LightInfluence", 0)
  soft(I[113], "Rate", 0)
  soft(I[113], "Rotation", NumberRange.new(0, 360))
  soft(I[113], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7042, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[113], "Speed", NumberRange.new(0, 0))
  I[113].Texture = tex(assets, "sim:fire_cel_4x4")
  I[113].Rate = 0
  I[113].Parent = I[111]
  I[114] = meshPart(assets, "sim:rock_1"); I[114].Name = "ScarChip7"
  I[114]:SetAttribute("SimPath", "ScarChip7")
  soft(I[114], "CFrame", CFrame.new(-1.3098, 1.0464, -6.5558, 0.0089, 0, 1, 0.475, -0.88, -0.0042, 0.8799, 0.475, -0.0078))
  soft(I[114], "Size", Vector3.new(1.4278, 0.692, 0.8746))
  soft(I[114], "Color", Color3.new(1, 1, 1))
  soft(I[114], "Material", Enum.Material.SmoothPlastic)
  soft(I[114], "Transparency", 1)
  pcall(function() I[114].DoubleSided = true end)
  I[114].Anchored = true; I[114].CanCollide = false; I[114].CanQuery = false; I[114].CanTouch = false; I[114].CastShadow = false
  I[114].Parent = folder
  I[115] = Instance.new("SurfaceAppearance"); I[115].Name = "Look"
  I[115]:SetAttribute("SimPath", "ScarChip7.Look")
  soft(I[115], "Color", Color3.new(0.5362, 0.4654, 0.3899))
  I[115].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[115], tex(assets, "sim:stone_cel__em"))
  soft(I[115], "EmissiveStrength", 0.25)
  soft(I[115], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[115].Parent = I[114]
  I[116] = meshPart(assets, "sim:rock_2"); I[116].Name = "ScarChip8"
  I[116]:SetAttribute("SimPath", "ScarChip8")
  soft(I[116], "CFrame", CFrame.new(-0.9216, 1.3943, -6.1164, -0.5674, 0, -0.8234, 0.48, 0.8125, -0.3308, 0.6691, -0.5829, -0.461))
  soft(I[116], "Size", Vector3.new(1.3383, 1.7192, 1.8912))
  soft(I[116], "Color", Color3.new(1, 1, 1))
  soft(I[116], "Material", Enum.Material.SmoothPlastic)
  soft(I[116], "Transparency", 1)
  pcall(function() I[116].DoubleSided = true end)
  I[116].Anchored = true; I[116].CanCollide = false; I[116].CanQuery = false; I[116].CanTouch = false; I[116].CastShadow = false
  I[116].Parent = folder
  I[117] = Instance.new("SurfaceAppearance"); I[117].Name = "Look"
  I[117]:SetAttribute("SimPath", "ScarChip8.Look")
  soft(I[117], "Color", Color3.new(0.5239, 0.4559, 0.3894))
  I[117].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[117], tex(assets, "sim:stone_cel__em"))
  soft(I[117], "EmissiveStrength", 0.25)
  soft(I[117], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[117].Parent = I[116]
  I[118] = Instance.new("ParticleEmitter"); I[118].Name = "Tail"
  I[118]:SetAttribute("SimPath", "ScarChip8.Tail")
  soft(I[118], "Brightness", 8)
  soft(I[118], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[118], "Enabled", true)
  soft(I[118], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[118], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[118], "FlipbookBlendFrames", false)
  soft(I[118], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[118], "LightEmission", 0.3)
  soft(I[118], "LightInfluence", 0)
  soft(I[118], "Rate", 0)
  soft(I[118], "Rotation", NumberRange.new(0, 360))
  soft(I[118], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7042, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[118], "Speed", NumberRange.new(0, 0))
  I[118].Texture = tex(assets, "sim:fire_cel_4x4")
  I[118].Rate = 0
  I[118].Parent = I[116]
  I[119] = meshPart(assets, "sim:rock_3"); I[119].Name = "ScarChip9"
  I[119]:SetAttribute("SimPath", "ScarChip9")
  soft(I[119], "CFrame", CFrame.new(-0.6222, 1.1168, -5.8143, -0.1147, 0, 0.9934, -0.9141, -0.3916, -0.1056, 0.389, -0.9201, 0.0449))
  soft(I[119], "Size", Vector3.new(1.851, 0.6286, 1.6883))
  soft(I[119], "Color", Color3.new(1, 1, 1))
  soft(I[119], "Material", Enum.Material.SmoothPlastic)
  soft(I[119], "Transparency", 1)
  pcall(function() I[119].DoubleSided = true end)
  I[119].Anchored = true; I[119].CanCollide = false; I[119].CanQuery = false; I[119].CanTouch = false; I[119].CastShadow = false
  I[119].Parent = folder
  I[120] = Instance.new("SurfaceAppearance"); I[120].Name = "Look"
  I[120]:SetAttribute("SimPath", "ScarChip9.Look")
  soft(I[120], "Color", Color3.new(0.5403, 0.4792, 0.3474))
  I[120].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[120], tex(assets, "sim:stone_cel__em"))
  soft(I[120], "EmissiveStrength", 0.25)
  soft(I[120], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[120].Parent = I[119]
  I[121] = meshPart(assets, "sim:rock_4"); I[121].Name = "ScarChip10"
  I[121]:SetAttribute("SimPath", "ScarChip10")
  soft(I[121], "CFrame", CFrame.new(-1.3993, 1.1811, -5.917, 0.898, 0, -0.44, 0.4399, -0.022, 0.8978, -0.0097, -0.9998, -0.0198))
  soft(I[121], "Size", Vector3.new(0.6296, 0.5433, 0.5183))
  soft(I[121], "Color", Color3.new(1, 1, 1))
  soft(I[121], "Material", Enum.Material.SmoothPlastic)
  soft(I[121], "Transparency", 1)
  pcall(function() I[121].DoubleSided = true end)
  I[121].Anchored = true; I[121].CanCollide = false; I[121].CanQuery = false; I[121].CanTouch = false; I[121].CastShadow = false
  I[121].Parent = folder
  I[122] = Instance.new("SurfaceAppearance"); I[122].Name = "Look"
  I[122]:SetAttribute("SimPath", "ScarChip10.Look")
  soft(I[122], "Color", Color3.new(0.4523, 0.3744, 0.4322))
  I[122].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[122], tex(assets, "sim:stone_cel__em"))
  soft(I[122], "EmissiveStrength", 0.25)
  soft(I[122], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[122].Parent = I[121]
  I[123] = Instance.new("ParticleEmitter"); I[123].Name = "Tail"
  I[123]:SetAttribute("SimPath", "ScarChip10.Tail")
  soft(I[123], "Brightness", 8)
  soft(I[123], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[123], "Enabled", true)
  soft(I[123], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[123], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[123], "FlipbookBlendFrames", false)
  soft(I[123], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[123], "LightEmission", 0.3)
  soft(I[123], "LightInfluence", 0)
  soft(I[123], "Rate", 0)
  soft(I[123], "Rotation", NumberRange.new(0, 360))
  soft(I[123], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7042, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[123], "Speed", NumberRange.new(0, 0))
  I[123].Texture = tex(assets, "sim:fire_cel_4x4")
  I[123].Rate = 0
  I[123].Parent = I[121]
  I[124] = meshPart(assets, "sim:rock_0"); I[124].Name = "ScarChip11"
  I[124]:SetAttribute("SimPath", "ScarChip11")
  soft(I[124], "CFrame", CFrame.new(-0.7942, 0.9984, -5.5299, -0.984, 0, 0.1781, -0.1761, 0.1476, -0.9732, -0.0263, -0.9891, -0.1452))
  soft(I[124], "Size", Vector3.new(0.9197, 0.7275, 0.8626))
  soft(I[124], "Color", Color3.new(1, 1, 1))
  soft(I[124], "Material", Enum.Material.SmoothPlastic)
  soft(I[124], "Transparency", 1)
  pcall(function() I[124].DoubleSided = true end)
  I[124].Anchored = true; I[124].CanCollide = false; I[124].CanQuery = false; I[124].CanTouch = false; I[124].CastShadow = false
  I[124].Parent = folder
  I[125] = Instance.new("SurfaceAppearance"); I[125].Name = "Look"
  I[125]:SetAttribute("SimPath", "ScarChip11.Look")
  soft(I[125], "Color", Color3.new(0.4908, 0.3769, 0.3434))
  I[125].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[125], tex(assets, "sim:stone_cel__em"))
  soft(I[125], "EmissiveStrength", 0.25)
  soft(I[125], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[125].Parent = I[124]
  I[126] = meshPart(assets, "sim:rock_1"); I[126].Name = "ScarChip12"
  I[126]:SetAttribute("SimPath", "ScarChip12")
  soft(I[126], "CFrame", CFrame.new(-0.5948, 1.2965, -6.4978, -0.7339, 0, 0.6792, -0.1828, -0.9631, -0.1976, 0.6542, -0.2692, 0.7068))
  soft(I[126], "Size", Vector3.new(0.7991, 0.3873, 0.4895))
  soft(I[126], "Color", Color3.new(1, 1, 1))
  soft(I[126], "Material", Enum.Material.SmoothPlastic)
  soft(I[126], "Transparency", 1)
  pcall(function() I[126].DoubleSided = true end)
  I[126].Anchored = true; I[126].CanCollide = false; I[126].CanQuery = false; I[126].CanTouch = false; I[126].CastShadow = false
  I[126].Parent = folder
  I[127] = Instance.new("SurfaceAppearance"); I[127].Name = "Look"
  I[127]:SetAttribute("SimPath", "ScarChip12.Look")
  soft(I[127], "Color", Color3.new(0.5234, 0.4082, 0.3634))
  I[127].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[127], tex(assets, "sim:stone_cel__em"))
  soft(I[127], "EmissiveStrength", 0.25)
  soft(I[127], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[127].Parent = I[126]
  I[128] = Instance.new("ParticleEmitter"); I[128].Name = "Tail"
  I[128]:SetAttribute("SimPath", "ScarChip12.Tail")
  soft(I[128], "Brightness", 8)
  soft(I[128], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[128], "Enabled", true)
  soft(I[128], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[128], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[128], "FlipbookBlendFrames", false)
  soft(I[128], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[128], "LightEmission", 0.3)
  soft(I[128], "LightInfluence", 0)
  soft(I[128], "Rate", 0)
  soft(I[128], "Rotation", NumberRange.new(0, 360))
  soft(I[128], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7042, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[128], "Speed", NumberRange.new(0, 0))
  I[128].Texture = tex(assets, "sim:fire_cel_4x4")
  I[128].Rate = 0
  I[128].Parent = I[126]
  I[129] = meshPart(assets, "sim:rock_2"); I[129].Name = "ScarChip13"
  I[129]:SetAttribute("SimPath", "ScarChip13")
  soft(I[129], "CFrame", CFrame.new(-0.6681, 0.8402, -5.5424, -0.3228, 0, 0.9465, 0.8922, 0.3337, 0.3043, -0.3158, 0.9427, -0.1077))
  soft(I[129], "Size", Vector3.new(1.2762, 1.6393, 1.8034))
  soft(I[129], "Color", Color3.new(1, 1, 1))
  soft(I[129], "Material", Enum.Material.SmoothPlastic)
  soft(I[129], "Transparency", 1)
  pcall(function() I[129].DoubleSided = true end)
  I[129].Anchored = true; I[129].CanCollide = false; I[129].CanQuery = false; I[129].CanTouch = false; I[129].CastShadow = false
  I[129].Parent = folder
  I[130] = Instance.new("SurfaceAppearance"); I[130].Name = "Look"
  I[130]:SetAttribute("SimPath", "ScarChip13.Look")
  soft(I[130], "Color", Color3.new(0.5296, 0.4205, 0.4198))
  I[130].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[130], tex(assets, "sim:stone_cel__em"))
  soft(I[130], "EmissiveStrength", 0.25)
  soft(I[130], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[130].Parent = I[129]
  I[131] = meshPart(assets, "sim:rock_3"); I[131].Name = "ScarChip14"
  I[131]:SetAttribute("SimPath", "ScarChip14")
  soft(I[131], "CFrame", CFrame.new(-1.5933, 0.9871, -5.9461, -0.2145, 0, -0.9767, -0.0827, -0.9964, 0.0182, -0.9732, 0.0847, 0.2138))
  soft(I[131], "Size", Vector3.new(1.9537, 0.6635, 1.782))
  soft(I[131], "Color", Color3.new(1, 1, 1))
  soft(I[131], "Material", Enum.Material.SmoothPlastic)
  soft(I[131], "Transparency", 1)
  pcall(function() I[131].DoubleSided = true end)
  I[131].Anchored = true; I[131].CanCollide = false; I[131].CanQuery = false; I[131].CanTouch = false; I[131].CastShadow = false
  I[131].Parent = folder
  I[132] = Instance.new("SurfaceAppearance"); I[132].Name = "Look"
  I[132]:SetAttribute("SimPath", "ScarChip14.Look")
  soft(I[132], "Color", Color3.new(0.4855, 0.3823, 0.3645))
  I[132].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[132], tex(assets, "sim:stone_cel__em"))
  soft(I[132], "EmissiveStrength", 0.25)
  soft(I[132], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[132].Parent = I[131]
  I[133] = Instance.new("ParticleEmitter"); I[133].Name = "Tail"
  I[133]:SetAttribute("SimPath", "ScarChip14.Tail")
  soft(I[133], "Brightness", 8)
  soft(I[133], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[133], "Enabled", true)
  soft(I[133], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[133], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[133], "FlipbookBlendFrames", false)
  soft(I[133], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[133], "LightEmission", 0.3)
  soft(I[133], "LightInfluence", 0)
  soft(I[133], "Rate", 0)
  soft(I[133], "Rotation", NumberRange.new(0, 360))
  soft(I[133], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7042, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[133], "Speed", NumberRange.new(0, 0))
  I[133].Texture = tex(assets, "sim:fire_cel_4x4")
  I[133].Rate = 0
  I[133].Parent = I[131]
  I[134] = meshPart(assets, "sim:rock_4"); I[134].Name = "ScarChip15"
  I[134]:SetAttribute("SimPath", "ScarChip15")
  soft(I[134], "CFrame", CFrame.new(-1.0396, 1.3468, -6.2332, 0.2295, 0, -0.9733, 0.7198, 0.6731, 0.1697, 0.6552, -0.7395, 0.1545))
  soft(I[134], "Size", Vector3.new(1.463, 1.2626, 1.2045))
  soft(I[134], "Color", Color3.new(1, 1, 1))
  soft(I[134], "Material", Enum.Material.SmoothPlastic)
  soft(I[134], "Transparency", 1)
  pcall(function() I[134].DoubleSided = true end)
  I[134].Anchored = true; I[134].CanCollide = false; I[134].CanQuery = false; I[134].CanTouch = false; I[134].CastShadow = false
  I[134].Parent = folder
  I[135] = Instance.new("SurfaceAppearance"); I[135].Name = "Look"
  I[135]:SetAttribute("SimPath", "ScarChip15.Look")
  soft(I[135], "Color", Color3.new(0.5016, 0.4226, 0.3541))
  I[135].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[135], tex(assets, "sim:stone_cel__em"))
  soft(I[135], "EmissiveStrength", 0.25)
  soft(I[135], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[135].Parent = I[134]
  I[136] = Instance.new("Part"); I[136].Name = "ScarFlame0"
  I[136]:SetAttribute("SimPath", "ScarFlame0")
  soft(I[136], "CFrame", CFrame.new(-1, 1.7875, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[136], "Size", Vector3.new(7.8, 0.3, 7.8))
  soft(I[136], "Transparency", 1)
  I[136].Anchored = true; I[136].CanCollide = false; I[136].CanQuery = false; I[136].CanTouch = false; I[136].CastShadow = false
  I[136].Parent = folder
  I[137] = Instance.new("ParticleEmitter"); I[137].Name = "Fire"
  I[137]:SetAttribute("SimPath", "ScarFlame0.Fire")
  soft(I[137], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[137], "Brightness", 5)
  soft(I[137], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[137], "Enabled", true)
  soft(I[137], "Lifetime", NumberRange.new(0.33, 0.72))
  soft(I[137], "LightEmission", 0.3)
  soft(I[137], "LightInfluence", 0)
  soft(I[137], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[137], "Rate", 0)
  soft(I[137], "Rotation", NumberRange.new(-14, 14))
  soft(I[137], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[137], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[137], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4875, 0), NumberSequenceKeypoint.new(0.3, 1.625, 0.4063), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[137], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[137], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[137].Texture = tex(assets, "sim:flame_tongue")
  soft(I[137], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[137], "ZOffset", 1)
  I[137].Rate = 0
  I[137].Parent = I[136]
  I[138] = Instance.new("Part"); I[138].Name = "ScarFlame1"
  I[138]:SetAttribute("SimPath", "ScarFlame1")
  soft(I[138], "CFrame", CFrame.new(-1, 1.0725, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[138], "Size", Vector3.new(5.2, 0.3, 5.2))
  soft(I[138], "Transparency", 1)
  I[138].Anchored = true; I[138].CanCollide = false; I[138].CanQuery = false; I[138].CanTouch = false; I[138].CastShadow = false
  I[138].Parent = folder
  I[139] = Instance.new("ParticleEmitter"); I[139].Name = "Fire"
  I[139]:SetAttribute("SimPath", "ScarFlame1.Fire")
  soft(I[139], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[139], "Brightness", 5)
  soft(I[139], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[139], "Enabled", true)
  soft(I[139], "Lifetime", NumberRange.new(0.33, 0.72))
  soft(I[139], "LightEmission", 0.3)
  soft(I[139], "LightInfluence", 0)
  soft(I[139], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[139], "Rate", 0)
  soft(I[139], "Rotation", NumberRange.new(-14, 14))
  soft(I[139], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[139], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[139], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2925, 0), NumberSequenceKeypoint.new(0.3, 0.975, 0.2438), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[139], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[139], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[139].Texture = tex(assets, "sim:flame_tongue")
  soft(I[139], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[139], "ZOffset", 1)
  I[139].Rate = 0
  I[139].Parent = I[138]
  I[140] = Instance.new("Part"); I[140].Name = "ScarEmbers"
  I[140]:SetAttribute("SimPath", "ScarEmbers")
  soft(I[140], "CFrame", CFrame.new(-1, 0.5, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[140], "Size", Vector3.new(10.4, 0.4, 10.4))
  soft(I[140], "Transparency", 1)
  I[140].Anchored = true; I[140].CanCollide = false; I[140].CanQuery = false; I[140].CanTouch = false; I[140].CastShadow = false
  I[140].Parent = folder
  I[141] = Instance.new("ParticleEmitter"); I[141].Name = "Up"
  I[141]:SetAttribute("SimPath", "ScarEmbers.Up")
  soft(I[141], "Acceleration", Vector3.new(0, 2.091, 0))
  soft(I[141], "Brightness", 8)
  soft(I[141], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[141], "Drag", 0.738)
  soft(I[141], "Enabled", true)
  soft(I[141], "Lifetime", NumberRange.new(0.9, 1.95))
  soft(I[141], "LightEmission", 1)
  soft(I[141], "LightInfluence", 0)
  soft(I[141], "Rate", 0)
  soft(I[141], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[141], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.225, 0.09), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[141], "Speed", NumberRange.new(2.2134, 6.6401))
  I[141].Texture = tex(assets, "sim:glow_soft")
  I[141].Rate = 0
  I[141].Parent = I[140]
  I[142] = Instance.new("Part"); I[142].Name = "Pillar0"
  I[142]:SetAttribute("SimPath", "Pillar0")
  soft(I[142], "CFrame", CFrame.new(-1, 0.2, -6, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[142], "Size", Vector3.new(1, 1, 1))
  soft(I[142], "Transparency", 1)
  I[142].Anchored = true; I[142].CanCollide = false; I[142].CanQuery = false; I[142].CanTouch = false; I[142].CastShadow = false
  I[142].Parent = folder
  I[143] = Instance.new("Attachment"); I[143].Name = "A"
  I[143]:SetAttribute("SimPath", "Pillar0.A")
  soft(I[143], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[143].Parent = I[142]
  I[144] = Instance.new("Part"); I[144].Name = "Pillar1"
  I[144]:SetAttribute("SimPath", "Pillar1")
  soft(I[144], "CFrame", CFrame.new(-1, 24.2, -6, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[144], "Size", Vector3.new(1, 1, 1))
  soft(I[144], "Transparency", 1)
  I[144].Anchored = true; I[144].CanCollide = false; I[144].CanQuery = false; I[144].CanTouch = false; I[144].CastShadow = false
  I[144].Parent = folder
  I[145] = Instance.new("Attachment"); I[145].Name = "A"
  I[145]:SetAttribute("SimPath", "Pillar1.A")
  soft(I[145], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[145].Parent = I[144]
  I[146] = Instance.new("Beam"); I[146].Name = "PillarOut"
  I[146]:SetAttribute("SimPath", "PillarOut")
  soft(I[146], "Brightness", 4)
  soft(I[146], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[146], "Enabled", false)
  soft(I[146], "FaceCamera", true)
  soft(I[146], "LightEmission", 0.2)
  soft(I[146], "LightInfluence", 0)
  soft(I[146], "Segments", 24)
  I[146].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[146], "TextureLength", 9)
  soft(I[146], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[146], "TextureSpeed", 5)
  soft(I[146], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[146], "Width0", 2.04)
  soft(I[146], "Width1", 0.1)
  I[146].Parent = folder
  I[147] = Instance.new("Beam"); I[147].Name = "PillarMid"
  I[147]:SetAttribute("SimPath", "PillarMid")
  soft(I[147], "Brightness", 4)
  soft(I[147], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[147], "Enabled", false)
  soft(I[147], "FaceCamera", true)
  soft(I[147], "LightEmission", 0.3)
  soft(I[147], "LightInfluence", 0)
  soft(I[147], "Segments", 24)
  I[147].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[147], "TextureLength", 9)
  soft(I[147], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[147], "TextureSpeed", 5)
  soft(I[147], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[147], "Width0", 1.1424)
  soft(I[147], "Width1", 0.1)
  I[147].Parent = folder
  I[148] = Instance.new("Beam"); I[148].Name = "PillarCore"
  I[148]:SetAttribute("SimPath", "PillarCore")
  soft(I[148], "Brightness", 4)
  soft(I[148], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[148], "Enabled", false)
  soft(I[148], "FaceCamera", true)
  soft(I[148], "LightEmission", 1)
  soft(I[148], "LightInfluence", 0)
  soft(I[148], "Segments", 24)
  I[148].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[148], "TextureLength", 9)
  soft(I[148], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[148], "TextureSpeed", 5)
  soft(I[148], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[148], "Width0", 0.408)
  soft(I[148], "Width1", 0.1)
  I[148].Parent = folder
  I[149] = meshPart(assets, "sim:of_gear_a"); I[149].Name = "Gear0"
  I[149]:SetAttribute("SimPath", "Gear0")
  soft(I[149], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[149], "Size", Vector3.new(1.6611, 0.2746, 1.6439))
  soft(I[149], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[149], "Material", Enum.Material.SmoothPlastic)
  soft(I[149], "Transparency", 1)
  pcall(function() I[149].DoubleSided = true end)
  I[149].Anchored = true; I[149].CanCollide = false; I[149].CanQuery = false; I[149].CanTouch = false; I[149].CastShadow = false
  I[149].Parent = folder
  I[150] = Instance.new("ParticleEmitter"); I[150].Name = "Tail"
  I[150]:SetAttribute("SimPath", "Gear0.Tail")
  soft(I[150], "Brightness", 3)
  soft(I[150], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[150], "Enabled", true)
  soft(I[150], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[150], "LightEmission", 1)
  soft(I[150], "LightInfluence", 0)
  soft(I[150], "Rate", 0)
  soft(I[150], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3329, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[150], "Speed", NumberRange.new(0, 0))
  I[150].Texture = tex(assets, "sim:glow_soft")
  I[150].Rate = 0
  I[150].Parent = I[149]
  I[151] = meshPart(assets, "sim:of_gear_a"); I[151].Name = "Gear0Glow"
  I[151]:SetAttribute("SimPath", "Gear0Glow")
  soft(I[151], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[151], "Size", Vector3.new(1.7441, 0.2883, 1.7261))
  soft(I[151], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[151], "Material", Enum.Material.Neon)
  soft(I[151], "Transparency", 1)
  pcall(function() I[151].DoubleSided = true end)
  I[151].Anchored = true; I[151].CanCollide = false; I[151].CanQuery = false; I[151].CanTouch = false; I[151].CastShadow = false
  I[151].Parent = folder
  I[152] = meshPart(assets, "sim:of_gear_b"); I[152].Name = "Gear1"
  I[152]:SetAttribute("SimPath", "Gear1")
  soft(I[152], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[152], "Size", Vector3.new(1.9175, 0.2882, 1.9175))
  soft(I[152], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[152], "Material", Enum.Material.SmoothPlastic)
  soft(I[152], "Transparency", 1)
  pcall(function() I[152].DoubleSided = true end)
  I[152].Anchored = true; I[152].CanCollide = false; I[152].CanQuery = false; I[152].CanTouch = false; I[152].CastShadow = false
  I[152].Parent = folder
  I[153] = Instance.new("ParticleEmitter"); I[153].Name = "Tail"
  I[153]:SetAttribute("SimPath", "Gear1.Tail")
  soft(I[153], "Brightness", 3)
  soft(I[153], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[153], "Enabled", true)
  soft(I[153], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[153], "LightEmission", 1)
  soft(I[153], "LightInfluence", 0)
  soft(I[153], "Rate", 0)
  soft(I[153], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3842, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[153], "Speed", NumberRange.new(0, 0))
  I[153].Texture = tex(assets, "sim:glow_soft")
  I[153].Rate = 0
  I[153].Parent = I[152]
  I[154] = meshPart(assets, "sim:of_gear_b"); I[154].Name = "Gear1Glow"
  I[154]:SetAttribute("SimPath", "Gear1Glow")
  soft(I[154], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[154], "Size", Vector3.new(2.0133, 0.3026, 2.0133))
  soft(I[154], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[154], "Material", Enum.Material.Neon)
  soft(I[154], "Transparency", 1)
  pcall(function() I[154].DoubleSided = true end)
  I[154].Anchored = true; I[154].CanCollide = false; I[154].CanQuery = false; I[154].CanTouch = false; I[154].CastShadow = false
  I[154].Parent = folder
  I[155] = meshPart(assets, "sim:of_gear_a"); I[155].Name = "Gear2"
  I[155]:SetAttribute("SimPath", "Gear2")
  soft(I[155], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[155], "Size", Vector3.new(1.5143, 0.2504, 1.4987))
  soft(I[155], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[155], "Material", Enum.Material.SmoothPlastic)
  soft(I[155], "Transparency", 1)
  pcall(function() I[155].DoubleSided = true end)
  I[155].Anchored = true; I[155].CanCollide = false; I[155].CanQuery = false; I[155].CanTouch = false; I[155].CastShadow = false
  I[155].Parent = folder
  I[156] = Instance.new("ParticleEmitter"); I[156].Name = "Tail"
  I[156]:SetAttribute("SimPath", "Gear2.Tail")
  soft(I[156], "Brightness", 3)
  soft(I[156], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[156], "Enabled", true)
  soft(I[156], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[156], "LightEmission", 1)
  soft(I[156], "LightInfluence", 0)
  soft(I[156], "Rate", 0)
  soft(I[156], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3035, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[156], "Speed", NumberRange.new(0, 0))
  I[156].Texture = tex(assets, "sim:glow_soft")
  I[156].Rate = 0
  I[156].Parent = I[155]
  I[157] = meshPart(assets, "sim:of_gear_a"); I[157].Name = "Gear2Glow"
  I[157]:SetAttribute("SimPath", "Gear2Glow")
  soft(I[157], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[157], "Size", Vector3.new(1.59, 0.2629, 1.5736))
  soft(I[157], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[157], "Material", Enum.Material.Neon)
  soft(I[157], "Transparency", 1)
  pcall(function() I[157].DoubleSided = true end)
  I[157].Anchored = true; I[157].CanCollide = false; I[157].CanQuery = false; I[157].CanTouch = false; I[157].CastShadow = false
  I[157].Parent = folder
  I[158] = meshPart(assets, "sim:of_gear_b"); I[158].Name = "Gear3"
  I[158]:SetAttribute("SimPath", "Gear3")
  soft(I[158], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[158], "Size", Vector3.new(1.1634, 0.1749, 1.1634))
  soft(I[158], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[158], "Material", Enum.Material.SmoothPlastic)
  soft(I[158], "Transparency", 1)
  pcall(function() I[158].DoubleSided = true end)
  I[158].Anchored = true; I[158].CanCollide = false; I[158].CanQuery = false; I[158].CanTouch = false; I[158].CastShadow = false
  I[158].Parent = folder
  I[159] = Instance.new("ParticleEmitter"); I[159].Name = "Tail"
  I[159]:SetAttribute("SimPath", "Gear3.Tail")
  soft(I[159], "Brightness", 3)
  soft(I[159], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[159], "Enabled", true)
  soft(I[159], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[159], "LightEmission", 1)
  soft(I[159], "LightInfluence", 0)
  soft(I[159], "Rate", 0)
  soft(I[159], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2331, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[159], "Speed", NumberRange.new(0, 0))
  I[159].Texture = tex(assets, "sim:glow_soft")
  I[159].Rate = 0
  I[159].Parent = I[158]
  I[160] = meshPart(assets, "sim:of_gear_b"); I[160].Name = "Gear3Glow"
  I[160]:SetAttribute("SimPath", "Gear3Glow")
  soft(I[160], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[160], "Size", Vector3.new(1.2216, 0.1836, 1.2216))
  soft(I[160], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[160], "Material", Enum.Material.Neon)
  soft(I[160], "Transparency", 1)
  pcall(function() I[160].DoubleSided = true end)
  I[160].Anchored = true; I[160].CanCollide = false; I[160].CanQuery = false; I[160].CanTouch = false; I[160].CastShadow = false
  I[160].Parent = folder
  I[161] = meshPart(assets, "sim:of_gear_a"); I[161].Name = "Gear4"
  I[161]:SetAttribute("SimPath", "Gear4")
  soft(I[161], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[161], "Size", Vector3.new(1.8118, 0.2995, 1.7931))
  soft(I[161], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[161], "Material", Enum.Material.SmoothPlastic)
  soft(I[161], "Transparency", 1)
  pcall(function() I[161].DoubleSided = true end)
  I[161].Anchored = true; I[161].CanCollide = false; I[161].CanQuery = false; I[161].CanTouch = false; I[161].CastShadow = false
  I[161].Parent = folder
  I[162] = Instance.new("ParticleEmitter"); I[162].Name = "Tail"
  I[162]:SetAttribute("SimPath", "Gear4.Tail")
  soft(I[162], "Brightness", 3)
  soft(I[162], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[162], "Enabled", true)
  soft(I[162], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[162], "LightEmission", 1)
  soft(I[162], "LightInfluence", 0)
  soft(I[162], "Rate", 0)
  soft(I[162], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3631, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[162], "Speed", NumberRange.new(0, 0))
  I[162].Texture = tex(assets, "sim:glow_soft")
  I[162].Rate = 0
  I[162].Parent = I[161]
  I[163] = meshPart(assets, "sim:of_gear_a"); I[163].Name = "Gear4Glow"
  I[163]:SetAttribute("SimPath", "Gear4Glow")
  soft(I[163], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[163], "Size", Vector3.new(1.9024, 0.3145, 1.8828))
  soft(I[163], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[163], "Material", Enum.Material.Neon)
  soft(I[163], "Transparency", 1)
  pcall(function() I[163].DoubleSided = true end)
  I[163].Anchored = true; I[163].CanCollide = false; I[163].CanQuery = false; I[163].CanTouch = false; I[163].CastShadow = false
  I[163].Parent = folder
  I[164] = meshPart(assets, "sim:of_gear_b"); I[164].Name = "Gear5"
  I[164]:SetAttribute("SimPath", "Gear5")
  soft(I[164], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[164], "Size", Vector3.new(1.647, 0.2475, 1.647))
  soft(I[164], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[164], "Material", Enum.Material.SmoothPlastic)
  soft(I[164], "Transparency", 1)
  pcall(function() I[164].DoubleSided = true end)
  I[164].Anchored = true; I[164].CanCollide = false; I[164].CanQuery = false; I[164].CanTouch = false; I[164].CastShadow = false
  I[164].Parent = folder
  I[165] = Instance.new("ParticleEmitter"); I[165].Name = "Tail"
  I[165]:SetAttribute("SimPath", "Gear5.Tail")
  soft(I[165], "Brightness", 3)
  soft(I[165], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[165], "Enabled", true)
  soft(I[165], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[165], "LightEmission", 1)
  soft(I[165], "LightInfluence", 0)
  soft(I[165], "Rate", 0)
  soft(I[165], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.33, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[165], "Speed", NumberRange.new(0, 0))
  I[165].Texture = tex(assets, "sim:glow_soft")
  I[165].Rate = 0
  I[165].Parent = I[164]
  I[166] = meshPart(assets, "sim:of_gear_b"); I[166].Name = "Gear5Glow"
  I[166]:SetAttribute("SimPath", "Gear5Glow")
  soft(I[166], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[166], "Size", Vector3.new(1.7293, 0.2599, 1.7293))
  soft(I[166], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[166], "Material", Enum.Material.Neon)
  soft(I[166], "Transparency", 1)
  pcall(function() I[166].DoubleSided = true end)
  I[166].Anchored = true; I[166].CanCollide = false; I[166].CanQuery = false; I[166].CanTouch = false; I[166].CastShadow = false
  I[166].Parent = folder
  I[167] = meshPart(assets, "sim:of_gear_a"); I[167].Name = "Gear6"
  I[167]:SetAttribute("SimPath", "Gear6")
  soft(I[167], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[167], "Size", Vector3.new(1.5171, 0.2508, 1.5014))
  soft(I[167], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[167], "Material", Enum.Material.SmoothPlastic)
  soft(I[167], "Transparency", 1)
  pcall(function() I[167].DoubleSided = true end)
  I[167].Anchored = true; I[167].CanCollide = false; I[167].CanQuery = false; I[167].CanTouch = false; I[167].CastShadow = false
  I[167].Parent = folder
  I[168] = Instance.new("ParticleEmitter"); I[168].Name = "Tail"
  I[168]:SetAttribute("SimPath", "Gear6.Tail")
  soft(I[168], "Brightness", 3)
  soft(I[168], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[168], "Enabled", true)
  soft(I[168], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[168], "LightEmission", 1)
  soft(I[168], "LightInfluence", 0)
  soft(I[168], "Rate", 0)
  soft(I[168], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.304, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[168], "Speed", NumberRange.new(0, 0))
  I[168].Texture = tex(assets, "sim:glow_soft")
  I[168].Rate = 0
  I[168].Parent = I[167]
  I[169] = meshPart(assets, "sim:of_gear_a"); I[169].Name = "Gear6Glow"
  I[169]:SetAttribute("SimPath", "Gear6Glow")
  soft(I[169], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[169], "Size", Vector3.new(1.5929, 0.2633, 1.5765))
  soft(I[169], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[169], "Material", Enum.Material.Neon)
  soft(I[169], "Transparency", 1)
  pcall(function() I[169].DoubleSided = true end)
  I[169].Anchored = true; I[169].CanCollide = false; I[169].CanQuery = false; I[169].CanTouch = false; I[169].CastShadow = false
  I[169].Parent = folder
  I[170] = meshPart(assets, "sim:of_gear_b"); I[170].Name = "Gear7"
  I[170]:SetAttribute("SimPath", "Gear7")
  soft(I[170], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[170], "Size", Vector3.new(2.0093, 0.302, 2.0093))
  soft(I[170], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[170], "Material", Enum.Material.SmoothPlastic)
  soft(I[170], "Transparency", 1)
  pcall(function() I[170].DoubleSided = true end)
  I[170].Anchored = true; I[170].CanCollide = false; I[170].CanQuery = false; I[170].CanTouch = false; I[170].CastShadow = false
  I[170].Parent = folder
  I[171] = Instance.new("ParticleEmitter"); I[171].Name = "Tail"
  I[171]:SetAttribute("SimPath", "Gear7.Tail")
  soft(I[171], "Brightness", 3)
  soft(I[171], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[171], "Enabled", true)
  soft(I[171], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[171], "LightEmission", 1)
  soft(I[171], "LightInfluence", 0)
  soft(I[171], "Rate", 0)
  soft(I[171], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4026, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[171], "Speed", NumberRange.new(0, 0))
  I[171].Texture = tex(assets, "sim:glow_soft")
  I[171].Rate = 0
  I[171].Parent = I[170]
  I[172] = meshPart(assets, "sim:of_gear_b"); I[172].Name = "Gear7Glow"
  I[172]:SetAttribute("SimPath", "Gear7Glow")
  soft(I[172], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[172], "Size", Vector3.new(2.1097, 0.3171, 2.1097))
  soft(I[172], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[172], "Material", Enum.Material.Neon)
  soft(I[172], "Transparency", 1)
  pcall(function() I[172].DoubleSided = true end)
  I[172].Anchored = true; I[172].CanCollide = false; I[172].CanQuery = false; I[172].CanTouch = false; I[172].CastShadow = false
  I[172].Parent = folder
  I[173] = meshPart(assets, "sim:of_gear_a"); I[173].Name = "Gear8"
  I[173]:SetAttribute("SimPath", "Gear8")
  soft(I[173], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[173], "Size", Vector3.new(2.0252, 0.3348, 2.0043))
  soft(I[173], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[173], "Material", Enum.Material.SmoothPlastic)
  soft(I[173], "Transparency", 1)
  pcall(function() I[173].DoubleSided = true end)
  I[173].Anchored = true; I[173].CanCollide = false; I[173].CanQuery = false; I[173].CanTouch = false; I[173].CastShadow = false
  I[173].Parent = folder
  I[174] = Instance.new("ParticleEmitter"); I[174].Name = "Tail"
  I[174]:SetAttribute("SimPath", "Gear8.Tail")
  soft(I[174], "Brightness", 3)
  soft(I[174], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[174], "Enabled", true)
  soft(I[174], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[174], "LightEmission", 1)
  soft(I[174], "LightInfluence", 0)
  soft(I[174], "Rate", 0)
  soft(I[174], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4058, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[174], "Speed", NumberRange.new(0, 0))
  I[174].Texture = tex(assets, "sim:glow_soft")
  I[174].Rate = 0
  I[174].Parent = I[173]
  I[175] = meshPart(assets, "sim:of_gear_a"); I[175].Name = "Gear8Glow"
  I[175]:SetAttribute("SimPath", "Gear8Glow")
  soft(I[175], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[175], "Size", Vector3.new(2.1264, 0.3515, 2.1045))
  soft(I[175], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[175], "Material", Enum.Material.Neon)
  soft(I[175], "Transparency", 1)
  pcall(function() I[175].DoubleSided = true end)
  I[175].Anchored = true; I[175].CanCollide = false; I[175].CanQuery = false; I[175].CanTouch = false; I[175].CastShadow = false
  I[175].Parent = folder
  I[176] = meshPart(assets, "sim:of_gear_b"); I[176].Name = "Gear9"
  I[176]:SetAttribute("SimPath", "Gear9")
  soft(I[176], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[176], "Size", Vector3.new(1.2363, 0.1858, 1.2363))
  soft(I[176], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[176], "Material", Enum.Material.SmoothPlastic)
  soft(I[176], "Transparency", 1)
  pcall(function() I[176].DoubleSided = true end)
  I[176].Anchored = true; I[176].CanCollide = false; I[176].CanQuery = false; I[176].CanTouch = false; I[176].CastShadow = false
  I[176].Parent = folder
  I[177] = Instance.new("ParticleEmitter"); I[177].Name = "Tail"
  I[177]:SetAttribute("SimPath", "Gear9.Tail")
  soft(I[177], "Brightness", 3)
  soft(I[177], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[177], "Enabled", true)
  soft(I[177], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[177], "LightEmission", 1)
  soft(I[177], "LightInfluence", 0)
  soft(I[177], "Rate", 0)
  soft(I[177], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2477, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[177], "Speed", NumberRange.new(0, 0))
  I[177].Texture = tex(assets, "sim:glow_soft")
  I[177].Rate = 0
  I[177].Parent = I[176]
  I[178] = meshPart(assets, "sim:of_gear_b"); I[178].Name = "Gear9Glow"
  I[178]:SetAttribute("SimPath", "Gear9Glow")
  soft(I[178], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[178], "Size", Vector3.new(1.2981, 0.1951, 1.2981))
  soft(I[178], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[178], "Material", Enum.Material.Neon)
  soft(I[178], "Transparency", 1)
  pcall(function() I[178].DoubleSided = true end)
  I[178].Anchored = true; I[178].CanCollide = false; I[178].CanQuery = false; I[178].CanTouch = false; I[178].CastShadow = false
  I[178].Parent = folder
  I[179] = meshPart(assets, "sim:of_bolt"); I[179].Name = "GearBolt0"
  I[179]:SetAttribute("SimPath", "GearBolt0")
  soft(I[179], "CFrame", CFrame.new(-0.9469, 3.422, -5.1753, 0.9164, 0, 0.4002, -0.2843, -0.7039, 0.6509, 0.2817, -0.7103, -0.6451))
  soft(I[179], "Size", Vector3.new(0.301, 0.4588, 0.3476))
  soft(I[179], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[179], "Material", Enum.Material.SmoothPlastic)
  soft(I[179], "Transparency", 1)
  pcall(function() I[179].DoubleSided = true end)
  I[179].Anchored = true; I[179].CanCollide = false; I[179].CanQuery = false; I[179].CanTouch = false; I[179].CastShadow = false
  I[179].Parent = folder
  I[180] = meshPart(assets, "sim:of_bolt"); I[180].Name = "GearBolt1"
  I[180]:SetAttribute("SimPath", "GearBolt1")
  soft(I[180], "CFrame", CFrame.new(-0.9722, 3.6448, -5.0943, 0.0517, 0, -0.9987, -0.391, 0.9202, -0.0202, 0.9189, 0.3916, 0.0476))
  soft(I[180], "Size", Vector3.new(0.4101, 0.6252, 0.4736))
  soft(I[180], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[180], "Material", Enum.Material.SmoothPlastic)
  soft(I[180], "Transparency", 1)
  pcall(function() I[180].DoubleSided = true end)
  I[180].Anchored = true; I[180].CanCollide = false; I[180].CanQuery = false; I[180].CanTouch = false; I[180].CastShadow = false
  I[180].Parent = folder
  I[181] = meshPart(assets, "sim:of_bolt"); I[181].Name = "GearBolt2"
  I[181]:SetAttribute("SimPath", "GearBolt2")
  soft(I[181], "CFrame", CFrame.new(-0.4773, 3.7273, -5.7831, 0.2059, 0, 0.9786, 0.738, 0.6567, -0.1553, -0.6427, 0.7541, 0.1352))
  soft(I[181], "Size", Vector3.new(0.3368, 0.5134, 0.3889))
  soft(I[181], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[181], "Material", Enum.Material.SmoothPlastic)
  soft(I[181], "Transparency", 1)
  pcall(function() I[181].DoubleSided = true end)
  I[181].Anchored = true; I[181].CanCollide = false; I[181].CanQuery = false; I[181].CanTouch = false; I[181].CastShadow = false
  I[181].Parent = folder
  I[182] = meshPart(assets, "sim:of_bolt"); I[182].Name = "GearBolt3"
  I[182]:SetAttribute("SimPath", "GearBolt3")
  soft(I[182], "CFrame", CFrame.new(-0.5723, 3.7946, -5.0945, 0.6405, 0, -0.768, -0.6563, 0.5193, -0.5474, 0.3988, 0.8546, 0.3326))
  soft(I[182], "Size", Vector3.new(0.4207, 0.6412, 0.4858))
  soft(I[182], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[182], "Material", Enum.Material.SmoothPlastic)
  soft(I[182], "Transparency", 1)
  pcall(function() I[182].DoubleSided = true end)
  I[182].Anchored = true; I[182].CanCollide = false; I[182].CanQuery = false; I[182].CanTouch = false; I[182].CastShadow = false
  I[182].Parent = folder
  I[183] = meshPart(assets, "sim:of_bolt"); I[183].Name = "GearBolt4"
  I[183]:SetAttribute("SimPath", "GearBolt4")
  soft(I[183], "CFrame", CFrame.new(-0.6393, 3.4463, -5.7191, 0.1178, 0, -0.993, -0.9555, -0.2723, -0.1133, -0.2704, 0.9622, -0.0321))
  soft(I[183], "Size", Vector3.new(0.2751, 0.4194, 0.3177))
  soft(I[183], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[183], "Material", Enum.Material.SmoothPlastic)
  soft(I[183], "Transparency", 1)
  pcall(function() I[183].DoubleSided = true end)
  I[183].Anchored = true; I[183].CanCollide = false; I[183].CanQuery = false; I[183].CanTouch = false; I[183].CastShadow = false
  I[183].Parent = folder
  I[184] = meshPart(assets, "sim:of_bolt"); I[184].Name = "GearBolt5"
  I[184]:SetAttribute("SimPath", "GearBolt5")
  soft(I[184], "CFrame", CFrame.new(-0.8803, 3.2188, -5.6631, -0.7686, 0, -0.6397, -0.3497, -0.8373, 0.4202, -0.5356, 0.5467, 0.6436))
  soft(I[184], "Size", Vector3.new(0.2731, 0.4163, 0.3154))
  soft(I[184], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[184], "Material", Enum.Material.SmoothPlastic)
  soft(I[184], "Transparency", 1)
  pcall(function() I[184].DoubleSided = true end)
  I[184].Anchored = true; I[184].CanCollide = false; I[184].CanQuery = false; I[184].CanTouch = false; I[184].CastShadow = false
  I[184].Parent = folder
  I[185] = meshPart(assets, "sim:of_bolt"); I[185].Name = "GearBolt6"
  I[185]:SetAttribute("SimPath", "GearBolt6")
  soft(I[185], "CFrame", CFrame.new(-0.8558, 3.7644, -5.2916, -0.1855, 0, -0.9827, -0.4117, -0.908, 0.0777, -0.8922, 0.419, 0.1684))
  soft(I[185], "Size", Vector3.new(0.3567, 0.5436, 0.4119))
  soft(I[185], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[185], "Material", Enum.Material.SmoothPlastic)
  soft(I[185], "Transparency", 1)
  pcall(function() I[185].DoubleSided = true end)
  I[185].Anchored = true; I[185].CanCollide = false; I[185].CanQuery = false; I[185].CanTouch = false; I[185].CastShadow = false
  I[185].Parent = folder
  I[186] = meshPart(assets, "sim:of_bolt"); I[186].Name = "GearBolt7"
  I[186]:SetAttribute("SimPath", "GearBolt7")
  soft(I[186], "CFrame", CFrame.new(-0.8472, 3.4798, -5.0849, -0.2672, 0, -0.9636, -0.7703, -0.6008, 0.2136, -0.579, 0.7994, 0.1605))
  soft(I[186], "Size", Vector3.new(0.2702, 0.4119, 0.312))
  soft(I[186], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[186], "Material", Enum.Material.SmoothPlastic)
  soft(I[186], "Transparency", 1)
  pcall(function() I[186].DoubleSided = true end)
  I[186].Anchored = true; I[186].CanCollide = false; I[186].CanQuery = false; I[186].CanTouch = false; I[186].CastShadow = false
  I[186].Parent = folder
  I[187] = meshPart(assets, "sim:of_bolt"); I[187].Name = "GearBolt8"
  I[187]:SetAttribute("SimPath", "GearBolt8")
  soft(I[187], "CFrame", CFrame.new(-0.8853, 3.3802, -5.4474, 0.9857, 0, 0.1683, -0.1667, 0.1395, 0.9761, -0.0235, -0.9902, 0.1375))
  soft(I[187], "Size", Vector3.new(0.3237, 0.4935, 0.3738))
  soft(I[187], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[187], "Material", Enum.Material.SmoothPlastic)
  soft(I[187], "Transparency", 1)
  pcall(function() I[187].DoubleSided = true end)
  I[187].Anchored = true; I[187].CanCollide = false; I[187].CanQuery = false; I[187].CanTouch = false; I[187].CastShadow = false
  I[187].Parent = folder
  I[188] = meshPart(assets, "sim:of_bolt"); I[188].Name = "GearBolt9"
  I[188]:SetAttribute("SimPath", "GearBolt9")
  soft(I[188], "CFrame", CFrame.new(-0.5998, 3.4631, -4.8734, -0.5183, 0, 0.8552, 0.7476, 0.4857, 0.453, -0.4154, 0.8741, -0.2517))
  soft(I[188], "Size", Vector3.new(0.3176, 0.4841, 0.3668))
  soft(I[188], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[188], "Material", Enum.Material.SmoothPlastic)
  soft(I[188], "Transparency", 1)
  pcall(function() I[188].DoubleSided = true end)
  I[188].Anchored = true; I[188].CanCollide = false; I[188].CanQuery = false; I[188].CanTouch = false; I[188].CastShadow = false
  I[188].Parent = folder
  I[189] = Instance.new("Part"); I[189].Name = "Lamp"
  I[189]:SetAttribute("SimPath", "Lamp")
  soft(I[189], "CFrame", CFrame.new(-1, 3.2, -5.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[189], "Size", Vector3.new(1, 1, 1))
  soft(I[189], "Transparency", 1)
  I[189].Anchored = true; I[189].CanCollide = false; I[189].CanQuery = false; I[189].CanTouch = false; I[189].CastShadow = false
  I[189].Parent = folder
  I[190] = Instance.new("PointLight"); I[190].Name = "L"
  I[190]:SetAttribute("SimPath", "Lamp.L")
  soft(I[190], "Brightness", 0)
  soft(I[190], "Color", Color3.new(1, 0.72, 0.35))
  soft(I[190], "Enabled", true)
  soft(I[190], "Range", 22)
  I[190].Parent = I[189]
  I[191] = Instance.new("Part"); I[191].Name = "Lamp2"
  I[191]:SetAttribute("SimPath", "Lamp2")
  soft(I[191], "CFrame", CFrame.new(-1, 3, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[191], "Size", Vector3.new(1, 1, 1))
  soft(I[191], "Transparency", 1)
  I[191].Anchored = true; I[191].CanCollide = false; I[191].CanQuery = false; I[191].CanTouch = false; I[191].CastShadow = false
  I[191].Parent = folder
  I[192] = Instance.new("PointLight"); I[192].Name = "L"
  I[192]:SetAttribute("SimPath", "Lamp2.L")
  soft(I[192], "Brightness", 0)
  soft(I[192], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[192], "Enabled", true)
  soft(I[192], "Range", 24)
  I[192].Parent = I[191]
  I[193] = Instance.new("Part"); I[193].Name = "Late0"
  I[193]:SetAttribute("SimPath", "Late0")
  soft(I[193], "CFrame", CFrame.new(-1, 1.2, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[193], "Size", Vector3.new(9, 2.4, 9))
  soft(I[193], "Transparency", 1)
  I[193].Anchored = true; I[193].CanCollide = false; I[193].CanQuery = false; I[193].CanTouch = false; I[193].CastShadow = false
  I[193].Parent = folder
  I[194] = Instance.new("ParticleEmitter"); I[194].Name = "Mote"
  I[194]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[194], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[194], "Brightness", 6)
  soft(I[194], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[194], "Drag", 0.6)
  soft(I[194], "Enabled", true)
  soft(I[194], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[194], "LightEmission", 1)
  soft(I[194], "LightInfluence", 0)
  soft(I[194], "Rate", 0)
  soft(I[194], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[194], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[194], "Speed", NumberRange.new(0.4, 1.6))
  I[194].Texture = tex(assets, "sim:glow_soft")
  I[194].Rate = 0
  I[194].Parent = I[193]
  I[195] = Instance.new("ParticleEmitter"); I[195].Name = "Wink"
  I[195]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[195], "Brightness", 4)
  soft(I[195], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[195], "Enabled", true)
  soft(I[195], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[195], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[195], "FlipbookStartRandom", true)
  soft(I[195], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[195], "LightEmission", 0.9)
  soft(I[195], "LightInfluence", 0)
  soft(I[195], "Rate", 0)
  soft(I[195], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[195], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[195], "Speed", NumberRange.new(0.1, 0.1))
  I[195].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[195], "ZOffset", 2)
  I[195].Rate = 0
  I[195].Parent = I[193]
  I[196] = Instance.new("Part"); I[196].Name = "Late0Floor"
  I[196]:SetAttribute("SimPath", "Late0Floor")
  soft(I[196], "CFrame", CFrame.new(-1, 0.4, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[196], "Size", Vector3.new(1, 1, 1))
  soft(I[196], "Transparency", 1)
  I[196].Anchored = true; I[196].CanCollide = false; I[196].CanQuery = false; I[196].CanTouch = false; I[196].CastShadow = false
  I[196].Parent = folder
  I[197] = Instance.new("Attachment"); I[197].Name = "A"
  I[197]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[197], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[197].Parent = I[196]
  I[198] = Instance.new("ParticleEmitter"); I[198].Name = "Ring"
  I[198]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[198], "Brightness", 4)
  soft(I[198], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[198], "Enabled", true)
  soft(I[198], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[198], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[198], "FlipbookBlendFrames", false)
  soft(I[198], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[198], "LightEmission", 0.4)
  soft(I[198], "LightInfluence", 0)
  soft(I[198], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[198], "Rate", 0)
  soft(I[198], "Rotation", NumberRange.new(0, 360))
  soft(I[198], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[198], "Speed", NumberRange.new(0.01, 0.01))
  I[198].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[198], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[198].Rate = 0
  I[198].Parent = I[197]
  I[199] = Instance.new("ParticleEmitter"); I[199].Name = "Pool"
  I[199]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[199], "Brightness", 2)
  soft(I[199], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[199], "Enabled", true)
  soft(I[199], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[199], "LightEmission", 0.8)
  soft(I[199], "LightInfluence", 0)
  soft(I[199], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[199], "Rate", 0)
  soft(I[199], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[199], "Speed", NumberRange.new(0.01, 0.01))
  I[199].Texture = tex(assets, "sim:glow_falloff")
  soft(I[199], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[199].Rate = 0
  I[199].Parent = I[197]
  I[200] = Instance.new("Part"); I[200].Name = "Late1"
  I[200]:SetAttribute("SimPath", "Late1")
  soft(I[200], "CFrame", CFrame.new(-1, 1.2, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[200], "Size", Vector3.new(9, 2.4, 9))
  soft(I[200], "Transparency", 1)
  I[200].Anchored = true; I[200].CanCollide = false; I[200].CanQuery = false; I[200].CanTouch = false; I[200].CastShadow = false
  I[200].Parent = folder
  I[201] = Instance.new("ParticleEmitter"); I[201].Name = "Mote"
  I[201]:SetAttribute("SimPath", "Late1.Mote")
  soft(I[201], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[201], "Brightness", 6)
  soft(I[201], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[201], "Drag", 0.6)
  soft(I[201], "Enabled", true)
  soft(I[201], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[201], "LightEmission", 1)
  soft(I[201], "LightInfluence", 0)
  soft(I[201], "Rate", 0)
  soft(I[201], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[201], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[201], "Speed", NumberRange.new(0.4, 1.6))
  I[201].Texture = tex(assets, "sim:glow_soft")
  I[201].Rate = 0
  I[201].Parent = I[200]
  I[202] = Instance.new("ParticleEmitter"); I[202].Name = "Wink"
  I[202]:SetAttribute("SimPath", "Late1.Wink")
  soft(I[202], "Brightness", 4)
  soft(I[202], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[202], "Enabled", true)
  soft(I[202], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[202], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[202], "FlipbookStartRandom", true)
  soft(I[202], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[202], "LightEmission", 0.9)
  soft(I[202], "LightInfluence", 0)
  soft(I[202], "Rate", 0)
  soft(I[202], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[202], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[202], "Speed", NumberRange.new(0.1, 0.1))
  I[202].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[202], "ZOffset", 2)
  I[202].Rate = 0
  I[202].Parent = I[200]
  I[203] = Instance.new("Part"); I[203].Name = "Late1Floor"
  I[203]:SetAttribute("SimPath", "Late1Floor")
  soft(I[203], "CFrame", CFrame.new(-1, 0.4, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[203], "Size", Vector3.new(1, 1, 1))
  soft(I[203], "Transparency", 1)
  I[203].Anchored = true; I[203].CanCollide = false; I[203].CanQuery = false; I[203].CanTouch = false; I[203].CastShadow = false
  I[203].Parent = folder
  I[204] = Instance.new("Attachment"); I[204].Name = "A"
  I[204]:SetAttribute("SimPath", "Late1Floor.A")
  soft(I[204], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[204].Parent = I[203]
  I[205] = Instance.new("ParticleEmitter"); I[205].Name = "Ring"
  I[205]:SetAttribute("SimPath", "Late1Floor.A.Ring")
  soft(I[205], "Brightness", 4)
  soft(I[205], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[205], "Enabled", true)
  soft(I[205], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[205], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[205], "FlipbookBlendFrames", false)
  soft(I[205], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[205], "LightEmission", 0.4)
  soft(I[205], "LightInfluence", 0)
  soft(I[205], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[205], "Rate", 0)
  soft(I[205], "Rotation", NumberRange.new(0, 360))
  soft(I[205], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[205], "Speed", NumberRange.new(0.01, 0.01))
  I[205].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[205], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[205].Rate = 0
  I[205].Parent = I[204]
  I[206] = Instance.new("ParticleEmitter"); I[206].Name = "Pool"
  I[206]:SetAttribute("SimPath", "Late1Floor.A.Pool")
  soft(I[206], "Brightness", 2)
  soft(I[206], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[206], "Enabled", true)
  soft(I[206], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[206], "LightEmission", 0.8)
  soft(I[206], "LightInfluence", 0)
  soft(I[206], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[206], "Rate", 0)
  soft(I[206], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[206], "Speed", NumberRange.new(0.01, 0.01))
  I[206].Texture = tex(assets, "sim:glow_falloff")
  soft(I[206], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[206].Rate = 0
  I[206].Parent = I[204]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T0" then I[52].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T1" then I[52].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T0" then I[56].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T1" then I[56].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T0" then I[60].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T1" then I[60].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T0" then I[64].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T1" then I[64].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[146].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[146].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[147].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[147].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[148].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[148].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(15.5, 7.8, 4), Vector3.new(-0.6, 4.2, -4)); cam.FieldOfView = 60 end
  task.delay(0.0767, function() local x = find(h, "Click0.A.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0767, function() local x = find(h, "Click0.Spit"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.2252, function() local x = find(h, "Click1.A.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.2252, function() local x = find(h, "Click1.Spit"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4001, function() local x = find(h, "Click2.A.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4001, function() local x = find(h, "Click2.Spit"); if x then if x:IsA("ParticleEmitter") then x:Emit(11) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4597, function() local x = find(h, "Swing0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.5313, function() local x = find(h, "Swing0"); if not x then return end; x.Transparency = 1 end)
  task.delay(0.5313, function() local x = find(h, "Swing1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.6227, function() local x = find(h, "Swing1"); if not x then return end; x.Transparency = 1 end)
  task.delay(0.6227, function() local x = find(h, "Swing2"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.6999, function() local x = find(h, "Hit.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6999, function() local x = find(h, "Hit.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6999, function() local x = find(h, "Hit.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6999, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6999, function() local x = find(h, "Hit.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6999, function() local x = find(h, "HitSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(44) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6999, function() local x = find(h, "HitSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(44) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6999, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-1.128, 5.006, -6.07), Vector3.new(-1.256, 6.022, -6.84), Vector3.new(-1.384, 6.246, -7.61), Vector3.new(-1.512, 5.679, -8.381), Vector3.new(-1.64, 4.321, -9.151), Vector3.new(-1.768, 2.172, -9.921), Vector3.new(-1.853, 0.3, -10.434)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1098, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5298); local ang = math.rad(372.796 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5298 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.6999, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-1.128, 5.006, -6.07), Vector3.new(-1.256, 6.022, -6.84), Vector3.new(-1.384, 6.246, -7.61), Vector3.new(-1.512, 5.679, -8.381), Vector3.new(-1.64, 4.321, -9.151), Vector3.new(-1.768, 2.172, -9.921), Vector3.new(-1.853, 0.3, -10.434)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1098, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5298); local ang = math.rad(372.796 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5298 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.6999, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = true task.delay(0.7529, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6999, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "Gear1"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-0.62, 4.37, -5.745), Vector3.new(-0.24, 4.973, -6.189), Vector3.new(0.14, 5.01, -6.634), Vector3.new(0.52, 4.48, -7.078), Vector3.new(0.9, 3.385, -7.523), Vector3.new(1.28, 1.723, -7.967), Vector3.new(1.533, 0.3, -8.263)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0442, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4642); local ang = math.rad(373.636 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4642 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.6999, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-0.62, 4.37, -5.745), Vector3.new(-0.24, 4.973, -6.189), Vector3.new(0.14, 5.01, -6.634), Vector3.new(0.52, 4.48, -7.078), Vector3.new(0.9, 3.385, -7.523), Vector3.new(1.28, 1.723, -7.967), Vector3.new(1.533, 0.3, -8.263)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0442, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4642); local ang = math.rad(373.636 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4642 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.6999, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = true task.delay(0.707, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6999, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "Gear2"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-0.416, 6.123, -5.593), Vector3.new(0.169, 7.861, -5.887), Vector3.new(0.753, 8.414, -6.18), Vector3.new(1.337, 7.781, -6.474), Vector3.new(1.922, 5.964, -6.767), Vector3.new(2.506, 2.961, -7.061), Vector3.new(2.896, 0.3, -7.256)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2248, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6448); local ang = math.rad(371.496 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6448 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.6999, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-0.416, 6.123, -5.593), Vector3.new(0.169, 7.861, -5.887), Vector3.new(0.753, 8.414, -6.18), Vector3.new(1.337, 7.781, -6.474), Vector3.new(1.922, 5.964, -6.767), Vector3.new(2.506, 2.961, -7.061), Vector3.new(2.896, 0.3, -7.256)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2248, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6448); local ang = math.rad(371.496 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6448 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.6999, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = true task.delay(0.8334, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6999, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "Gear3"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-0.349, 5.487, -4.922), Vector3.new(0.303, 6.813, -4.545), Vector3.new(0.954, 7.178, -4.167), Vector3.new(1.605, 6.583, -3.789), Vector3.new(2.257, 5.028, -3.411), Vector3.new(2.908, 2.511, -3.034), Vector3.new(3.342, 0.3, -2.782)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1593, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear3"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5793); local ang = math.rad(372.205 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5793 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.6999, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-0.349, 5.487, -4.922), Vector3.new(0.303, 6.813, -4.545), Vector3.new(0.954, 7.178, -4.167), Vector3.new(1.605, 6.583, -3.789), Vector3.new(2.257, 5.028, -3.411), Vector3.new(2.908, 2.511, -3.034), Vector3.new(3.342, 0.3, -2.782)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1593, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear3Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5793); local ang = math.rad(372.205 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5793 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.6999, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = true task.delay(0.7875, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6999, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "Gear4"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-0.528, 5.28, -4.518), Vector3.new(-0.055, 6.472, -3.737), Vector3.new(0.417, 6.777, -2.955), Vector3.new(0.889, 6.194, -2.174), Vector3.new(1.362, 4.723, -1.392), Vector3.new(1.834, 2.365, -0.611), Vector3.new(2.149, 0.3, -0.089)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.138, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear4"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.558); local ang = math.rad(372.451 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.558 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.6999, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-0.528, 5.28, -4.518), Vector3.new(-0.055, 6.472, -3.737), Vector3.new(0.417, 6.777, -2.955), Vector3.new(0.889, 6.194, -2.174), Vector3.new(1.362, 4.723, -1.392), Vector3.new(1.834, 2.365, -0.611), Vector3.new(2.149, 0.3, -0.089)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.138, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear4Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.558); local ang = math.rad(372.451 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.558 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.6999, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = true task.delay(0.7726, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6999, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "Gear5"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-1.063, 5.699, -4.719), Vector3.new(-1.126, 7.163, -4.138), Vector3.new(-1.188, 7.591, -3.558), Vector3.new(-1.251, 6.984, -2.977), Vector3.new(-1.314, 5.34, -2.396), Vector3.new(-1.377, 2.661, -1.815), Vector3.new(-1.419, 0.3, -1.428)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1811, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear5"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6011); local ang = math.rad(371.982 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6011 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.6999, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-1.063, 5.699, -4.719), Vector3.new(-1.126, 7.163, -4.138), Vector3.new(-1.188, 7.591, -3.558), Vector3.new(-1.251, 6.984, -2.977), Vector3.new(-1.314, 5.34, -2.396), Vector3.new(-1.377, 2.661, -1.815), Vector3.new(-1.419, 0.3, -1.428)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1811, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear5Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6011); local ang = math.rad(371.982 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6011 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.6999, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = true task.delay(0.8028, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6999, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "Gear6"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-1.275, 5.891, -4.8), Vector3.new(-1.551, 7.479, -4.3), Vector3.new(-1.826, 7.963, -3.8), Vector3.new(-2.101, 7.344, -3.3), Vector3.new(-2.377, 5.622, -2.801), Vector3.new(-2.652, 2.797, -2.301), Vector3.new(-2.836, 0.3, -1.967)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2009, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear6"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6209); local ang = math.rad(371.748 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6209 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.6999, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-1.275, 5.891, -4.8), Vector3.new(-1.551, 7.479, -4.3), Vector3.new(-1.826, 7.963, -3.8), Vector3.new(-2.101, 7.344, -3.3), Vector3.new(-2.377, 5.622, -2.801), Vector3.new(-2.652, 2.797, -2.301), Vector3.new(-2.836, 0.3, -1.967)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2009, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear6Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6209); local ang = math.rad(371.748 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6209 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.6999, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = true task.delay(0.8166, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6999, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "Gear7"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-1.903, 5.621, -5.139), Vector3.new(-2.807, 7.034, -4.977), Vector3.new(-3.71, 7.438, -4.816), Vector3.new(-4.613, 6.835, -4.655), Vector3.new(-5.517, 5.225, -4.494), Vector3.new(-6.42, 2.606, -4.332), Vector3.new(-7.022, 0.3, -4.225)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.173, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear7"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.593); local ang = math.rad(372.071 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.593 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.6999, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-1.903, 5.621, -5.139), Vector3.new(-2.807, 7.034, -4.977), Vector3.new(-3.71, 7.438, -4.816), Vector3.new(-4.613, 6.835, -4.655), Vector3.new(-5.517, 5.225, -4.494), Vector3.new(-6.42, 2.606, -4.332), Vector3.new(-7.022, 0.3, -4.225)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.173, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear7Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.593); local ang = math.rad(372.071 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.593 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.6999, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = true task.delay(0.7972, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6999, function() local x = find(h, "Gear8"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "Gear8"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-1.859, 5.14, -5.518), Vector3.new(-2.717, 6.241, -5.735), Vector3.new(-3.576, 6.505, -5.953), Vector3.new(-4.434, 5.93, -6.17), Vector3.new(-5.293, 4.517, -6.388), Vector3.new(-6.152, 2.266, -6.605), Vector3.new(-6.724, 0.3, -6.75)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1235, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear8"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5435); local ang = math.rad(372.637 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5435 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear8Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.6999, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-1.859, 5.14, -5.518), Vector3.new(-2.717, 6.241, -5.735), Vector3.new(-3.576, 6.505, -5.953), Vector3.new(-4.434, 5.93, -6.17), Vector3.new(-5.293, 4.517, -6.388), Vector3.new(-6.152, 2.266, -6.605), Vector3.new(-6.724, 0.3, -6.75)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1235, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear8Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5435); local ang = math.rad(372.637 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5435 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear8.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.6999, function() local x = find(h, "Gear8.Tail"); if not x then return end; x.Enabled = true task.delay(0.7625, function() local x = find(h, "Gear8.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6999, function() local x = find(h, "Gear9"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "Gear9"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-1.227, 4.589, -5.853), Vector3.new(-1.455, 5.334, -6.406), Vector3.new(-1.682, 5.435, -6.959), Vector3.new(-1.91, 4.893, -7.512), Vector3.new(-2.137, 3.707, -8.065), Vector3.new(-2.365, 1.877, -8.618), Vector3.new(-2.516, 0.3, -8.986)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0668, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear9"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4868); local ang = math.rad(373.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4868 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear9Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(0.6999, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-1, 3.2, -5.3), Vector3.new(-1.227, 4.589, -5.853), Vector3.new(-1.455, 5.334, -6.406), Vector3.new(-1.682, 5.435, -6.959), Vector3.new(-1.91, 4.893, -7.512), Vector3.new(-2.137, 3.707, -8.065), Vector3.new(-2.365, 1.877, -8.618), Vector3.new(-2.516, 0.3, -8.986)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0668, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear9Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4868); local ang = math.rad(373.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4868 then c:Disconnect() end end) end)
  task.delay(0.6999, function() local x = find(h, "Gear9.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.6999, function() local x = find(h, "Gear9.Tail"); if not x then return end; x.Enabled = true task.delay(0.7228, function() local x = find(h, "Gear9.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6999, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "GearBolt0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-21.84, 36.73, 2.16); x.AssemblyAngularVelocity = Vector3.new(-0.330, 1.942, -4.878) end)
  task.delay(0.6999, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "GearBolt1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.33, 37.58, 10.05); x.AssemblyAngularVelocity = Vector3.new(2.990, 5.880, -1.467) end)
  task.delay(0.6999, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "GearBolt2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-14.8, 27.02, -4.91); x.AssemblyAngularVelocity = Vector3.new(1.188, 1.176, 5.644) end)
  task.delay(0.6999, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "GearBolt3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.44, 31.47, -2.65); x.AssemblyAngularVelocity = Vector3.new(-3.003, -6.095, 4.942) end)
  task.delay(0.6999, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "GearBolt4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-5.11, 37.62, 17.61); x.AssemblyAngularVelocity = Vector3.new(6.711, 0.076, 6.960) end)
  task.delay(0.6999, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "GearBolt5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-19.76, 27.56, -8.38); x.AssemblyAngularVelocity = Vector3.new(-0.553, 0.280, 2.009) end)
  task.delay(0.6999, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "GearBolt6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(2.13, 28.3, -15.99); x.AssemblyAngularVelocity = Vector3.new(1.117, -6.701, 1.617) end)
  task.delay(0.6999, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "GearBolt7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(19.24, 29.13, -9.65); x.AssemblyAngularVelocity = Vector3.new(1.294, -2.513, -1.900) end)
  task.delay(0.6999, function() local x = find(h, "GearBolt8"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "GearBolt8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-19.16, 23.75, 3.34); x.AssemblyAngularVelocity = Vector3.new(-0.904, 2.766, -5.559) end)
  task.delay(0.6999, function() local x = find(h, "GearBolt9"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6999, function() local x = find(h, "GearBolt9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-10.44, 23.82, 1.65); x.AssemblyAngularVelocity = Vector3.new(4.283, 4.726, -4.418) end)
  task.delay(0.6999, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 1.8 end)
  task.delay(0.6999, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.18 end)
  task.delay(0.6999, function() if h.screen == false then return end; camfx("shake", {amp = 0.6, freq = 26, time = 0.49}) end)
  task.delay(0.7135, function() local x = find(h, "Hit.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7135, function() local x = find(h, "Floor.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7135, function() local x = find(h, "Floor.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(42) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7135, function() local x = find(h, "FloorDome"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(0.7135, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.659, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(28, 10.08, 28)}):Play() end)
  task.delay(0.7135, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.659, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1, 5.09, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1, 5.09, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7135, function() local x = find(h, "FloorShell"); if not x then return end; x.Transparency = 0.86 end)
  task.delay(0.7135, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.659, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(25.76, 9.2736, 25.76)}):Play() end)
  task.delay(0.7135, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.659, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1, 4.6868, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1, 4.6868, -6, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7135, function() local x = find(h, "ScarCrack0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7135, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(0.162, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(26, 0.05, 26)}):Play() end)
  task.delay(0.7135, function() local x = find(h, "ScarCrack1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7135, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(0.2295, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(18.72, 0.05, 18.72)}):Play() end)
  task.delay(0.7135, function() local x = find(h, "ScarCrack2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7135, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(0.309, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(13, 0.05, 13)}):Play() end)
  task.delay(0.7135, function() local x = find(h, "ScarCrack3"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(0.7135, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(0.3965, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(24.7, 0.05, 24.7)}):Play() end)
  task.delay(0.7270, function() local x = find(h, "ScarRim"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarRim"); x.Size = Vector3.new(5.3557, 0.05, 5.5639); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.9262, 1.8571, 9.2732)}):Play() end)
  task.delay(0.7270, function() local x = find(h, "ScarRim"); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.9704, 0.3879, -6.0322, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907) or CFrame.new(-0.9704, 0.3879, -6.0322, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907)}):Play() end)
  task.delay(0.7270, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-21.38, 23.8, 3.81); x.AssemblyAngularVelocity = Vector3.new(-5.499, -3.988, 5.969) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(14.76, 23.91, -18.82); x.AssemblyAngularVelocity = Vector3.new(-0.369, -5.734, 6.068) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-6.56, 37.88, -14.18); x.AssemblyAngularVelocity = Vector3.new(-6.378, -6.335, 1.764) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-19.78, 32.29, -15.51); x.AssemblyAngularVelocity = Vector3.new(5.645, -5.571, -6.121) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(7, 20.4, 23.94); x.AssemblyAngularVelocity = Vector3.new(-2.946, 6.507, 3.843) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-11.47, 23.73, -6.43); x.AssemblyAngularVelocity = Vector3.new(3.962, -1.917, -2.927) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-1, 22.69, -17.02); x.AssemblyAngularVelocity = Vector3.new(0.408, 3.823, -1.266) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-3.38, 24.58, 16.8); x.AssemblyAngularVelocity = Vector3.new(-3.749, 5.162, -5.003) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip8"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-9.05, 39.79, 13.71); x.AssemblyAngularVelocity = Vector3.new(5.928, -2.282, 2.191) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip9"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(5.17, 20.98, 28.16); x.AssemblyAngularVelocity = Vector3.new(5.571, -5.199, 6.542) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip10"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip10"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-2.24, 37.82, 27.15); x.AssemblyAngularVelocity = Vector3.new(3.951, 5.276, 0.707) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip11"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip11"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.72, 33.38, -17.36); x.AssemblyAngularVelocity = Vector3.new(-5.044, -1.919, 3.736) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip12"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip12"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-2.4, 22.52, -28.6); x.AssemblyAngularVelocity = Vector3.new(1.689, 5.380, 0.174) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip13"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip13"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-23.62, 23.28, 13.5); x.AssemblyAngularVelocity = Vector3.new(-0.080, -2.254, 0.585) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip14"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip14"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(15.37, 41.69, 10.82); x.AssemblyAngularVelocity = Vector3.new(1.769, 2.468, 1.529) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip15"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip15"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(18.72, 22.93, 2.49); x.AssemblyAngularVelocity = Vector3.new(-5.829, -4.972, 4.315) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7270, function() local x = find(h, "ScarChip14.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(0.7270, function() local x = find(h, "ScarChip14.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip14.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7405, function() local x = find(h, "Bell.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7405, function() local x = find(h, "FloorDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7405, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = true end)
  task.delay(0.7405, function() local x = find(h, "PillarOut"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 3.4}):Play() end)
  task.delay(0.7405, function() local x = find(h, "PillarOut"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 1.19}):Play() end)
  task.delay(0.7405, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = true end)
  task.delay(0.7405, function() local x = find(h, "PillarMid"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 1.904}):Play() end)
  task.delay(0.7405, function() local x = find(h, "PillarMid"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.6664}):Play() end)
  task.delay(0.7405, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = true end)
  task.delay(0.7405, function() local x = find(h, "PillarCore"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.68}):Play() end)
  task.delay(0.7405, function() local x = find(h, "PillarCore"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.238}):Play() end)
  task.delay(0.7450, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(0.7500, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7675, function() local x = find(h, "Swing2"); if not x then return end; x.Transparency = 1 end)
  task.delay(0.7675, function() local x = find(h, "Swing3"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(0.7675, function() local x = find(h, "Twist0"); local P = {Vector3.new(3.4, 0.5, -6), Vector3.new(3.246, 0.716, -5.097), Vector3.new(2.912, 0.931, -4.258), Vector3.new(2.417, 1.147, -3.517), Vector3.new(1.787, 1.363, -2.905), Vector3.new(1.053, 1.578, -2.444), Vector3.new(0.251, 1.794, -2.151), Vector3.new(-0.583, 2.01, -2.034), Vector3.new(-1.411, 2.225, -2.092), Vector3.new(-2.196, 2.441, -2.319), Vector3.new(-2.906, 2.657, -2.699), Vector3.new(-3.511, 2.873, -3.211), Vector3.new(-3.989, 3.088, -3.829), Vector3.new(-4.321, 3.304, -4.521), Vector3.new(-4.498, 3.52, -5.256), Vector3.new(-4.518, 3.735, -6), Vector3.new(-4.383, 3.951, -6.719), Vector3.new(-4.106, 4.167, -7.383), Vector3.new(-3.703, 4.382, -7.964), Vector3.new(-3.196, 4.598, -8.439), Vector3.new(-2.612, 4.814, -8.792), Vector3.new(-1.978, 5.029, -9.01), Vector3.new(-1.325, 5.245, -9.089), Vector3.new(-0.681, 5.461, -9.03), Vector3.new(-0.077, 5.676, -8.842), Vector3.new(0.465, 5.892, -8.537), Vector3.new(0.921, 6.108, -8.133), Vector3.new(1.275, 6.324, -7.653), Vector3.new(1.515, 6.539, -7.12), Vector3.new(1.635, 6.755, -6.56), Vector3.new(1.635, 6.971, -6), Vector3.new(1.52, 7.186, -5.464), Vector3.new(1.3, 7.402, -4.976), Vector3.new(0.989, 7.618, -4.555), Vector3.new(0.606, 7.833, -4.216), Vector3.new(0.171, 8.049, -3.972), Vector3.new(-0.295, 8.265, -3.829), Vector3.new(-0.768, 8.48, -3.789), Vector3.new(-1.226, 8.696, -3.847), Vector3.new(-1.651, 8.912, -3.997), Vector3.new(-2.024, 9.127, -4.227), Vector3.new(-2.33, 9.343, -4.522), Vector3.new(-2.561, 9.559, -4.866), Vector3.new(-2.709, 9.775, -5.239), Vector3.new(-2.772, 9.99, -5.623), Vector3.new(-2.753, 10.206, -6), Vector3.new(-2.657, 10.422, -6.352), Vector3.new(-2.494, 10.637, -6.665), Vector3.new(-2.275, 10.853, -6.927), Vector3.new(-2.016, 11.069, -7.128), Vector3.new(-1.729, 11.284, -7.263), Vector3.new(-1.433, 11.5, -7.331)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.99, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7675, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7675, function() local x = find(h, "Twist2"); local P = {Vector3.new(-5.4, 0.5, -6), Vector3.new(-5.246, 0.716, -6.903), Vector3.new(-4.912, 0.931, -7.742), Vector3.new(-4.417, 1.147, -8.483), Vector3.new(-3.787, 1.363, -9.095), Vector3.new(-3.053, 1.578, -9.556), Vector3.new(-2.251, 1.794, -9.849), Vector3.new(-1.417, 2.01, -9.966), Vector3.new(-0.589, 2.225, -9.908), Vector3.new(0.196, 2.441, -9.681), Vector3.new(0.906, 2.657, -9.301), Vector3.new(1.511, 2.873, -8.789), Vector3.new(1.989, 3.088, -8.171), Vector3.new(2.321, 3.304, -7.479), Vector3.new(2.498, 3.52, -6.744), Vector3.new(2.518, 3.735, -6), Vector3.new(2.383, 3.951, -5.281), Vector3.new(2.106, 4.167, -4.617), Vector3.new(1.703, 4.382, -4.036), Vector3.new(1.196, 4.598, -3.561), Vector3.new(0.612, 4.814, -3.208), Vector3.new(-0.022, 5.029, -2.99), Vector3.new(-0.675, 5.245, -2.911), Vector3.new(-1.319, 5.461, -2.97), Vector3.new(-1.923, 5.676, -3.158), Vector3.new(-2.465, 5.892, -3.463), Vector3.new(-2.921, 6.108, -3.867), Vector3.new(-3.275, 6.324, -4.347), Vector3.new(-3.515, 6.539, -4.88), Vector3.new(-3.635, 6.755, -5.44), Vector3.new(-3.635, 6.971, -6), Vector3.new(-3.52, 7.186, -6.536), Vector3.new(-3.3, 7.402, -7.024), Vector3.new(-2.989, 7.618, -7.445), Vector3.new(-2.606, 7.833, -7.784), Vector3.new(-2.171, 8.049, -8.028), Vector3.new(-1.705, 8.265, -8.171), Vector3.new(-1.232, 8.48, -8.211), Vector3.new(-0.774, 8.696, -8.153), Vector3.new(-0.349, 8.912, -8.003), Vector3.new(0.024, 9.127, -7.773), Vector3.new(0.33, 9.343, -7.478), Vector3.new(0.561, 9.559, -7.134), Vector3.new(0.709, 9.775, -6.761), Vector3.new(0.772, 9.99, -6.377), Vector3.new(0.753, 10.206, -6), Vector3.new(0.657, 10.422, -5.648), Vector3.new(0.494, 10.637, -5.335), Vector3.new(0.275, 10.853, -5.073), Vector3.new(0.016, 11.069, -4.872), Vector3.new(-0.271, 11.284, -4.737), Vector3.new(-0.567, 11.5, -4.669)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.99, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7675, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7810, function() local x = find(h, "Hit.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7810, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Rate = 45.17 end)
  task.delay(0.7810, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Enabled = true task.delay(2.2482, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7810, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Rate = 30.12 end)
  task.delay(0.7810, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Enabled = true task.delay(2.2482, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7810, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(1.519, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(0.7945, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7945, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.508, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.7945, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.508, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.8080, function() local x = find(h, "HitSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8200, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8350, function() local x = find(h, "Swing3"); if not x then return end; x.Transparency = 1 end)
  task.delay(0.8350, function() local x = find(h, "Swing4"); if not x then return end; x.Transparency = 0.25 end)
  task.delay(0.8350, function() local x = find(h, "Twist1"); local P = {Vector3.new(-1, 0.5, -1.6), Vector3.new(-1.903, 0.716, -1.754), Vector3.new(-2.742, 0.931, -2.088), Vector3.new(-3.483, 1.147, -2.583), Vector3.new(-4.095, 1.363, -3.213), Vector3.new(-4.556, 1.578, -3.947), Vector3.new(-4.849, 1.794, -4.749), Vector3.new(-4.966, 2.01, -5.583), Vector3.new(-4.908, 2.225, -6.411), Vector3.new(-4.681, 2.441, -7.196), Vector3.new(-4.301, 2.657, -7.906), Vector3.new(-3.789, 2.873, -8.511), Vector3.new(-3.171, 3.088, -8.989), Vector3.new(-2.479, 3.304, -9.321), Vector3.new(-1.744, 3.52, -9.498), Vector3.new(-1, 3.735, -9.518), Vector3.new(-0.281, 3.951, -9.383), Vector3.new(0.383, 4.167, -9.106), Vector3.new(0.964, 4.382, -8.703), Vector3.new(1.439, 4.598, -8.196), Vector3.new(1.792, 4.814, -7.612), Vector3.new(2.01, 5.029, -6.978), Vector3.new(2.089, 5.245, -6.325), Vector3.new(2.03, 5.461, -5.681), Vector3.new(1.842, 5.676, -5.077), Vector3.new(1.537, 5.892, -4.535), Vector3.new(1.133, 6.108, -4.079), Vector3.new(0.653, 6.324, -3.725), Vector3.new(0.12, 6.539, -3.485), Vector3.new(-0.44, 6.755, -3.365), Vector3.new(-1, 6.971, -3.365), Vector3.new(-1.536, 7.186, -3.48), Vector3.new(-2.024, 7.402, -3.7), Vector3.new(-2.445, 7.618, -4.011), Vector3.new(-2.784, 7.833, -4.394), Vector3.new(-3.028, 8.049, -4.829), Vector3.new(-3.171, 8.265, -5.295), Vector3.new(-3.211, 8.48, -5.768), Vector3.new(-3.153, 8.696, -6.226), Vector3.new(-3.003, 8.912, -6.651), Vector3.new(-2.773, 9.127, -7.024), Vector3.new(-2.478, 9.343, -7.33), Vector3.new(-2.134, 9.559, -7.561), Vector3.new(-1.761, 9.775, -7.709), Vector3.new(-1.377, 9.99, -7.772), Vector3.new(-1, 10.206, -7.753), Vector3.new(-0.648, 10.422, -7.657), Vector3.new(-0.335, 10.637, -7.494), Vector3.new(-0.073, 10.853, -7.275), Vector3.new(0.128, 11.069, -7.016), Vector3.new(0.263, 11.284, -6.729), Vector3.new(0.331, 11.5, -6.433)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.01, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8350, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.8350, function() local x = find(h, "Twist3"); local P = {Vector3.new(-1, 0.5, -10.4), Vector3.new(-0.097, 0.716, -10.246), Vector3.new(0.742, 0.931, -9.912), Vector3.new(1.483, 1.147, -9.417), Vector3.new(2.095, 1.363, -8.787), Vector3.new(2.556, 1.578, -8.053), Vector3.new(2.849, 1.794, -7.251), Vector3.new(2.966, 2.01, -6.417), Vector3.new(2.908, 2.225, -5.589), Vector3.new(2.681, 2.441, -4.804), Vector3.new(2.301, 2.657, -4.094), Vector3.new(1.789, 2.873, -3.489), Vector3.new(1.171, 3.088, -3.011), Vector3.new(0.479, 3.304, -2.679), Vector3.new(-0.256, 3.52, -2.502), Vector3.new(-1, 3.735, -2.482), Vector3.new(-1.719, 3.951, -2.617), Vector3.new(-2.383, 4.167, -2.894), Vector3.new(-2.964, 4.382, -3.297), Vector3.new(-3.439, 4.598, -3.804), Vector3.new(-3.792, 4.814, -4.388), Vector3.new(-4.01, 5.029, -5.022), Vector3.new(-4.089, 5.245, -5.675), Vector3.new(-4.03, 5.461, -6.319), Vector3.new(-3.842, 5.676, -6.923), Vector3.new(-3.537, 5.892, -7.465), Vector3.new(-3.133, 6.108, -7.921), Vector3.new(-2.653, 6.324, -8.275), Vector3.new(-2.12, 6.539, -8.515), Vector3.new(-1.56, 6.755, -8.635), Vector3.new(-1, 6.971, -8.635), Vector3.new(-0.464, 7.186, -8.52), Vector3.new(0.024, 7.402, -8.3), Vector3.new(0.445, 7.618, -7.989), Vector3.new(0.784, 7.833, -7.606), Vector3.new(1.028, 8.049, -7.171), Vector3.new(1.171, 8.265, -6.705), Vector3.new(1.211, 8.48, -6.232), Vector3.new(1.153, 8.696, -5.774), Vector3.new(1.003, 8.912, -5.349), Vector3.new(0.773, 9.127, -4.976), Vector3.new(0.478, 9.343, -4.67), Vector3.new(0.134, 9.559, -4.439), Vector3.new(-0.239, 9.775, -4.291), Vector3.new(-0.623, 9.99, -4.228), Vector3.new(-1, 10.206, -4.247), Vector3.new(-1.352, 10.422, -4.343), Vector3.new(-1.665, 10.637, -4.506), Vector3.new(-1.927, 10.853, -4.725), Vector3.new(-2.128, 11.069, -4.984), Vector3.new(-2.263, 11.284, -5.271), Vector3.new(-2.331, 11.5, -5.567)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.01, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8350, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.8485, function() local x = find(h, "Floor.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8600, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8620, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Rate = 33.88 end)
  task.delay(0.8620, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = true task.delay(2.7097, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8755, function() local x = find(h, "Bell.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8890, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9160, function() local x = find(h, "Swing4"); if not x then return end; x.Transparency = 1 end)
  task.delay(0.9874, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0224, function() local x = find(h, "Bell.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(1.0500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.1099, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.1099, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.1099, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.1099, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.1099, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(1.1099, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(1.1449, function() local x = find(h, "After.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1449, function() local x = find(h, "After.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1449, function() local x = find(h, "After.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1449, function() local x = find(h, "After.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1449, function() local x = find(h, "After.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1449, function() local x = find(h, "AfterSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1449, function() local x = find(h, "AfterSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1449, function() local x = find(h, "Floor2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1449, function() local x = find(h, "Floor2.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(22) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1449, function() if h.screen == false then return end; camfx("shake", {amp = 0.35, freq = 22, time = 0.42}) end)
  task.delay(1.1449, function() local x = find(h, "Lamp2.L"); if not x then return end; x.Brightness = 1.5 end)
  task.delay(1.1624, function() local x = find(h, "After.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1799, function() local x = find(h, "Floor2Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2499, function() local x = find(h, "After.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2499, function() local x = find(h, "Lamp2.L"); TweenService:Create(x, TweenInfo.new(1.575, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.2674, function() local x = find(h, "After.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2849, function() local x = find(h, "AfterSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(13) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7049, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = false end)
  task.delay(1.7049, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = false end)
  task.delay(1.7049, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = false end)
  task.delay(1.7441, function() local x = find(h, "Gear1"); local P = {Vector3.new(1.533, 0.3, -8.263), Vector3.new(1.692, 1.125, -8.449), Vector3.new(1.85, 1.4, -8.634), Vector3.new(2.008, 1.125, -8.819), Vector3.new(2.167, 0.3, -9.004)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.7441, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(1.533, 0.3, -8.263), Vector3.new(1.692, 1.125, -8.449), Vector3.new(1.85, 1.4, -8.634), Vector3.new(2.008, 1.125, -8.819), Vector3.new(2.167, 0.3, -9.004)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.7574, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.7574, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.7667, function() local x = find(h, "Gear9"); local P = {Vector3.new(-2.516, 0.3, -8.986), Vector3.new(-2.611, 1.125, -9.217), Vector3.new(-2.706, 1.4, -9.447), Vector3.new(-2.801, 1.125, -9.677), Vector3.new(-2.895, 0.3, -9.908)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.7667, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-2.516, 0.3, -8.986), Vector3.new(-2.611, 1.125, -9.217), Vector3.new(-2.706, 1.4, -9.447), Vector3.new(-2.801, 1.125, -9.677), Vector3.new(-2.895, 0.3, -9.908)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8098, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1.853, 0.3, -10.434), Vector3.new(-1.906, 1.125, -10.755), Vector3.new(-1.96, 1.4, -11.076), Vector3.new(-2.013, 1.125, -11.397), Vector3.new(-2.066, 0.3, -11.718)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8098, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1.853, 0.3, -10.434), Vector3.new(-1.906, 1.125, -10.755), Vector3.new(-1.96, 1.4, -11.076), Vector3.new(-2.013, 1.125, -11.397), Vector3.new(-2.066, 0.3, -11.718)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8234, function() local x = find(h, "Gear8"); local P = {Vector3.new(-6.724, 0.3, -6.75), Vector3.new(-7.082, 1.125, -6.841), Vector3.new(-7.439, 1.4, -6.932), Vector3.new(-7.797, 1.125, -7.022), Vector3.new(-8.155, 0.3, -7.113)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8234, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-6.724, 0.3, -6.75), Vector3.new(-7.082, 1.125, -6.841), Vector3.new(-7.439, 1.4, -6.932), Vector3.new(-7.797, 1.125, -7.022), Vector3.new(-8.155, 0.3, -7.113)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8379, function() local x = find(h, "Gear4"); local P = {Vector3.new(2.149, 0.3, -0.089), Vector3.new(2.346, 1.125, 0.236), Vector3.new(2.542, 1.4, 0.562), Vector3.new(2.739, 1.125, 0.887), Vector3.new(2.936, 0.3, 1.213)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8379, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(2.149, 0.3, -0.089), Vector3.new(2.346, 1.125, 0.236), Vector3.new(2.542, 1.4, 0.562), Vector3.new(2.739, 1.125, 0.887), Vector3.new(2.936, 0.3, 1.213)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8449, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.8449, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.8591, function() local x = find(h, "Gear3"); local P = {Vector3.new(3.342, 0.3, -2.782), Vector3.new(3.613, 1.125, -2.624), Vector3.new(3.885, 1.4, -2.467), Vector3.new(4.156, 1.125, -2.31), Vector3.new(4.428, 0.3, -2.152)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8591, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(3.342, 0.3, -2.782), Vector3.new(3.613, 1.125, -2.624), Vector3.new(3.885, 1.4, -2.467), Vector3.new(4.156, 1.125, -2.31), Vector3.new(4.428, 0.3, -2.152)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8729, function() local x = find(h, "Gear7"); local P = {Vector3.new(-7.022, 0.3, -4.225), Vector3.new(-7.399, 1.125, -4.158), Vector3.new(-7.775, 1.4, -4.09), Vector3.new(-8.151, 1.125, -4.023), Vector3.new(-8.528, 0.3, -3.956)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8729, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-7.022, 0.3, -4.225), Vector3.new(-7.399, 1.125, -4.158), Vector3.new(-7.775, 1.4, -4.09), Vector3.new(-8.151, 1.125, -4.023), Vector3.new(-8.528, 0.3, -3.956)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8810, function() local x = find(h, "Gear5"); local P = {Vector3.new(-1.419, 0.3, -1.428), Vector3.new(-1.445, 1.125, -1.186), Vector3.new(-1.471, 1.4, -0.944), Vector3.new(-1.497, 1.125, -0.702), Vector3.new(-1.523, 0.3, -0.46)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8810, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-1.419, 0.3, -1.428), Vector3.new(-1.445, 1.125, -1.186), Vector3.new(-1.471, 1.4, -0.944), Vector3.new(-1.497, 1.125, -0.702), Vector3.new(-1.523, 0.3, -0.46)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9008, function() local x = find(h, "Gear6"); local P = {Vector3.new(-2.836, 0.3, -1.967), Vector3.new(-2.95, 1.125, -1.759), Vector3.new(-3.065, 1.4, -1.551), Vector3.new(-3.18, 1.125, -1.343), Vector3.new(-3.294, 0.3, -1.134)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9008, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-2.836, 0.3, -1.967), Vector3.new(-2.95, 1.125, -1.759), Vector3.new(-3.065, 1.4, -1.551), Vector3.new(-3.18, 1.125, -1.343), Vector3.new(-3.294, 0.3, -1.134)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9242, function() local x = find(h, "Late1Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9247, function() local x = find(h, "Gear2"); local P = {Vector3.new(2.896, 0.3, -7.256), Vector3.new(3.139, 1.125, -7.378), Vector3.new(3.383, 1.4, -7.501), Vector3.new(3.626, 1.125, -7.623), Vector3.new(3.87, 0.3, -7.745)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9247, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(2.896, 0.3, -7.256), Vector3.new(3.139, 1.125, -7.378), Vector3.new(3.383, 1.4, -7.501), Vector3.new(3.626, 1.125, -7.623), Vector3.new(3.87, 0.3, -7.745)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.9942, function() local x = find(h, "Late1.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0342, function() local x = find(h, "Late1Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1641, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.167, 0.743, -9.004), Vector3.new(2.219, 0.743, -9.065)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1641, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.167, 0.743, -9.004), Vector3.new(2.219, 0.743, -9.065)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1867, function() local x = find(h, "Gear9"); local P = {Vector3.new(-2.895, 0.565, -9.908), Vector3.new(-2.926, 0.565, -9.982)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.1867, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-2.895, 0.565, -9.908), Vector3.new(-2.926, 0.565, -9.982)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2242, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(2.2242, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2298, function() local x = find(h, "Gear0"); local P = {Vector3.new(-2.066, 0.688, -11.718), Vector3.new(-2.079, 0.688, -11.797)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2298, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-2.066, 0.688, -11.718), Vector3.new(-2.079, 0.688, -11.797)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2434, function() local x = find(h, "Gear8"); local P = {Vector3.new(-8.155, 0.786, -7.113), Vector3.new(-8.233, 0.786, -7.133)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2434, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-8.155, 0.786, -7.113), Vector3.new(-8.233, 0.786, -7.133)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2579, function() local x = find(h, "Gear4"); local P = {Vector3.new(2.936, 0.729, 1.213), Vector3.new(2.977, 0.729, 1.282)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2579, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(2.936, 0.729, 1.213), Vector3.new(2.977, 0.729, 1.282)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2604, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.219, 0.6, -9.065), Vector3.new(2.271, 0.6, -9.126)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2604, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.219, 0.6, -9.065), Vector3.new(2.271, 0.6, -9.126)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2791, function() local x = find(h, "Gear3"); local P = {Vector3.new(4.428, 0.545, -2.152), Vector3.new(4.497, 0.545, -2.112)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2791, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(4.428, 0.545, -2.152), Vector3.new(4.497, 0.545, -2.112)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2830, function() local x = find(h, "Gear9"); local P = {Vector3.new(-2.926, 0.472, -9.982), Vector3.new(-2.956, 0.472, -10.056)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2830, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-2.926, 0.472, -9.982), Vector3.new(-2.956, 0.472, -10.056)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2929, function() local x = find(h, "Gear7"); local P = {Vector3.new(-8.528, 0.767, -3.956), Vector3.new(-8.606, 0.767, -3.942)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2929, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-8.528, 0.767, -3.956), Vector3.new(-8.606, 0.767, -3.942)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3010, function() local x = find(h, "Gear5"); local P = {Vector3.new(-1.523, 0.672, -0.46), Vector3.new(-1.532, 0.672, -0.38)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3010, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-1.523, 0.672, -0.46), Vector3.new(-1.532, 0.672, -0.38)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3208, function() local x = find(h, "Gear6"); local P = {Vector3.new(-3.294, 0.649, -1.134), Vector3.new(-3.333, 0.649, -1.064)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3208, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-3.294, 0.649, -1.134), Vector3.new(-3.333, 0.649, -1.064)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3260, function() local x = find(h, "Gear0"); local P = {Vector3.new(-2.079, 0.564, -11.797), Vector3.new(-2.093, 0.564, -11.876)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3260, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-2.079, 0.564, -11.797), Vector3.new(-2.093, 0.564, -11.876)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3397, function() local x = find(h, "Gear8"); local P = {Vector3.new(-8.233, 0.635, -7.133), Vector3.new(-8.31, 0.635, -7.152)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3397, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-8.233, 0.635, -7.133), Vector3.new(-8.31, 0.635, -7.152)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3447, function() local x = find(h, "Gear2"); local P = {Vector3.new(3.87, 0.649, -7.745), Vector3.new(3.941, 0.649, -7.781)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3447, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(3.87, 0.649, -7.745), Vector3.new(3.941, 0.649, -7.781)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3542, function() local x = find(h, "Gear4"); local P = {Vector3.new(2.977, 0.594, 1.282), Vector3.new(3.019, 0.594, 1.35)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3542, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(2.977, 0.594, 1.282), Vector3.new(3.019, 0.594, 1.35)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3566, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.271, 0.501, -9.126), Vector3.new(2.323, 0.501, -9.187)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3566, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.271, 0.501, -9.126), Vector3.new(2.323, 0.501, -9.187)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3754, function() local x = find(h, "Gear3"); local P = {Vector3.new(4.497, 0.458, -2.112), Vector3.new(4.566, 0.458, -2.072)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3754, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(4.497, 0.458, -2.112), Vector3.new(4.566, 0.458, -2.072)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3792, function() local x = find(h, "Gear9"); local P = {Vector3.new(-2.956, 0.408, -10.056), Vector3.new(-2.987, 0.408, -10.13)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3792, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-2.956, 0.408, -10.056), Vector3.new(-2.987, 0.408, -10.13)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3892, function() local x = find(h, "Gear7"); local P = {Vector3.new(-8.606, 0.617, -3.942), Vector3.new(-8.685, 0.617, -3.928)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3892, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-8.606, 0.617, -3.942), Vector3.new(-8.685, 0.617, -3.928)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3972, function() local x = find(h, "Gear5"); local P = {Vector3.new(-1.532, 0.549, -0.38), Vector3.new(-1.541, 0.549, -0.301)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3972, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-1.532, 0.549, -0.38), Vector3.new(-1.541, 0.549, -0.301)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4170, function() local x = find(h, "Gear6"); local P = {Vector3.new(-3.333, 0.536, -1.064), Vector3.new(-3.372, 0.536, -0.994)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4170, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-3.333, 0.536, -1.064), Vector3.new(-3.372, 0.536, -0.994)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4223, function() local x = find(h, "Gear0"); local P = {Vector3.new(-2.093, 0.478, -11.876), Vector3.new(-2.106, 0.478, -11.955)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4223, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-2.093, 0.478, -11.876), Vector3.new(-2.106, 0.478, -11.955)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4359, function() local x = find(h, "Gear8"); local P = {Vector3.new(-8.31, 0.53, -7.152), Vector3.new(-8.388, 0.53, -7.172)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4359, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-8.31, 0.53, -7.152), Vector3.new(-8.388, 0.53, -7.172)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4410, function() local x = find(h, "Gear2"); local P = {Vector3.new(3.941, 0.535, -7.781), Vector3.new(4.013, 0.535, -7.817)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4410, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(3.941, 0.535, -7.781), Vector3.new(4.013, 0.535, -7.817)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4504, function() local x = find(h, "Gear4"); local P = {Vector3.new(3.019, 0.5, 1.35), Vector3.new(3.06, 0.5, 1.419)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4504, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(3.019, 0.5, 1.35), Vector3.new(3.06, 0.5, 1.419)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4529, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.323, 0.384, -9.187), Vector3.new(2.375, 0.384, -9.248)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4529, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.323, 0.384, -9.187), Vector3.new(2.375, 0.384, -9.248)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4716, function() local x = find(h, "Gear3"); local P = {Vector3.new(4.566, 0.398, -2.072), Vector3.new(4.635, 0.398, -2.032)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4716, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(4.566, 0.398, -2.072), Vector3.new(4.635, 0.398, -2.032)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4755, function() local x = find(h, "Gear9"); local P = {Vector3.new(-2.987, 0.333, -10.13), Vector3.new(-3.017, 0.333, -10.204)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4755, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-2.987, 0.333, -10.13), Vector3.new(-3.017, 0.333, -10.204)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4854, function() local x = find(h, "Gear7"); local P = {Vector3.new(-8.685, 0.513, -3.928), Vector3.new(-8.764, 0.513, -3.914)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4854, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-8.685, 0.513, -3.928), Vector3.new(-8.764, 0.513, -3.914)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4935, function() local x = find(h, "Gear5"); local P = {Vector3.new(-1.541, 0.464, -0.301), Vector3.new(-1.549, 0.464, -0.221)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4935, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-1.541, 0.464, -0.301), Vector3.new(-1.549, 0.464, -0.221)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5133, function() local x = find(h, "Gear6"); local P = {Vector3.new(-3.372, 0.457, -0.994), Vector3.new(-3.41, 0.457, -0.924)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5133, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-3.372, 0.457, -0.994), Vector3.new(-3.41, 0.457, -0.924)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5185, function() local x = find(h, "Gear0"); local P = {Vector3.new(-2.106, 0.377, -11.955), Vector3.new(-2.119, 0.377, -12.034)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5185, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-2.106, 0.377, -11.955), Vector3.new(-2.119, 0.377, -12.034)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5322, function() local x = find(h, "Gear8"); local P = {Vector3.new(-8.388, 0.407, -7.172), Vector3.new(-8.465, 0.407, -7.192)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5322, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-8.388, 0.407, -7.172), Vector3.new(-8.465, 0.407, -7.192)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5372, function() local x = find(h, "Gear2"); local P = {Vector3.new(4.013, 0.457, -7.817), Vector3.new(4.084, 0.457, -7.853)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5372, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(4.013, 0.457, -7.817), Vector3.new(4.084, 0.457, -7.853)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5467, function() local x = find(h, "Gear4"); local P = {Vector3.new(3.06, 0.39, 1.419), Vector3.new(3.101, 0.39, 1.487)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5467, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(3.06, 0.39, 1.419), Vector3.new(3.101, 0.39, 1.487)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5679, function() local x = find(h, "Gear3"); local P = {Vector3.new(4.635, 0.327, -2.032), Vector3.new(4.704, 0.327, -1.992)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5679, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(4.635, 0.327, -2.032), Vector3.new(4.704, 0.327, -1.992)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5817, function() local x = find(h, "Gear7"); local P = {Vector3.new(-8.764, 0.391, -3.914), Vector3.new(-8.843, 0.391, -3.9)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5817, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-8.764, 0.391, -3.914), Vector3.new(-8.843, 0.391, -3.9)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5897, function() local x = find(h, "Gear5"); local P = {Vector3.new(-1.549, 0.364, -0.221), Vector3.new(-1.558, 0.364, -0.142)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5897, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-1.549, 0.364, -0.221), Vector3.new(-1.558, 0.364, -0.142)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6095, function() local x = find(h, "Gear6"); local P = {Vector3.new(-3.41, 0.365, -0.924), Vector3.new(-3.449, 0.365, -0.854)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6095, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-3.41, 0.365, -0.924), Vector3.new(-3.449, 0.365, -0.854)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6335, function() local x = find(h, "Gear2"); local P = {Vector3.new(4.084, 0.365, -7.853), Vector3.new(4.156, 0.365, -7.889)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6335, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(4.084, 0.365, -7.853), Vector3.new(4.156, 0.365, -7.889)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9441, function() local x = find(h, "GearBolt9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0159, 0.0242, 0.0183)}):Play() end)
  task.delay(2.9660, function() local x = find(h, "GearBolt4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0138, 0.021, 0.0159)}):Play() end)
  task.delay(2.9681, function() local x = find(h, "GearBolt7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0135, 0.0206, 0.0156)}):Play() end)
  task.delay(2.9746, function() local x = find(h, "GearBolt8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0162, 0.0247, 0.0187)}):Play() end)
  task.delay(3.0117, function() local x = find(h, "ScarRim"); TweenService:Create(x, TweenInfo.new(2.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.9704, -1.8406, -6.0322, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907) or CFrame.new(-0.9704, -1.8406, -6.0322, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907)}):Play() end)
  task.delay(3.0475, function() local x = find(h, "ScarChip7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0714, 0.0346, 0.0437)}):Play() end)
  task.delay(3.0796, function() local x = find(h, "ScarChip5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0746, 0.0644, 0.0615)}):Play() end)
  task.delay(3.1361, function() local x = find(h, "ScarChip15"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0732, 0.0631, 0.0602)}):Play() end)
  task.delay(3.1662, function() local x = find(h, "GearBolt5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0137, 0.0208, 0.0158)}):Play() end)
  task.delay(3.1718, function() local x = find(h, "ScarChip3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0495, 0.0636, 0.0699)}):Play() end)
  task.delay(3.1917, function() local x = find(h, "GearBolt6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0178, 0.0272, 0.0206)}):Play() end)
  task.delay(3.1935, function() local x = find(h, "GearBolt0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0151, 0.0229, 0.0174)}):Play() end)
  task.delay(3.2080, function() local x = find(h, "ScarChip2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0761, 0.0369, 0.0466)}):Play() end)
  task.delay(3.2266, function() local x = find(h, "GearBolt2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0168, 0.0257, 0.0194)}):Play() end)
  task.delay(3.2309, function() local x = find(h, "ScarChip14"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0977, 0.0332, 0.0891)}):Play() end)
  task.delay(3.2742, function() local x = find(h, "Gear0"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0831, 0.0137, 0.0822)}):Play() end)
  task.delay(3.2742, function() local x = find(h, "Gear0Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0831, 0.0137, 0.0822)}):Play() end)
  task.delay(3.2990, function() local x = find(h, "ScarChip4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1018, 0.0346, 0.0929)}):Play() end)
  task.delay(3.3099, function() local x = find(h, "GearBolt1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0205, 0.0313, 0.0237)}):Play() end)
  task.delay(3.3155, function() local x = find(h, "ScarChip12"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.04, 0.0194, 0.0245)}):Play() end)
  task.delay(3.3442, function() local x = find(h, "Gear1"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0959, 0.0144, 0.0959)}):Play() end)
  task.delay(3.3442, function() local x = find(h, "Gear1Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0959, 0.0144, 0.0959)}):Play() end)
  task.delay(3.3617, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.3617, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.3617, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.3617, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.3778, function() local x = find(h, "ScarChip11"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.046, 0.0364, 0.0431)}):Play() end)
  task.delay(3.4142, function() local x = find(h, "Gear2"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0757, 0.0125, 0.0749)}):Play() end)
  task.delay(3.4142, function() local x = find(h, "Gear2Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0757, 0.0125, 0.0749)}):Play() end)
  task.delay(3.4420, function() local x = find(h, "GearBolt3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.021, 0.0321, 0.0243)}):Play() end)
  task.delay(3.4787, function() local x = find(h, "ScarChip9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0926, 0.0314, 0.0844)}):Play() end)
  task.delay(3.4842, function() local x = find(h, "Gear3"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0582, 0.0087, 0.0582)}):Play() end)
  task.delay(3.4842, function() local x = find(h, "Gear3Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0582, 0.0087, 0.0582)}):Play() end)
  task.delay(3.5542, function() local x = find(h, "Gear4"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0906, 0.015, 0.0897)}):Play() end)
  task.delay(3.5542, function() local x = find(h, "Gear4Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0906, 0.015, 0.0897)}):Play() end)
  task.delay(3.5713, function() local x = find(h, "ScarChip8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0669, 0.086, 0.0946)}):Play() end)
  task.delay(3.5920, function() local x = find(h, "ScarChip0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0401, 0.0346, 0.033)}):Play() end)
  task.delay(3.6175, function() local x = find(h, "ScarChip1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0814, 0.0644, 0.0764)}):Play() end)
  task.delay(3.6242, function() local x = find(h, "Gear5"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0823, 0.0124, 0.0823)}):Play() end)
  task.delay(3.6242, function() local x = find(h, "Gear5Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0823, 0.0124, 0.0823)}):Play() end)
  task.delay(3.6268, function() local x = find(h, "ScarChip10"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0315, 0.0272, 0.0259)}):Play() end)
  task.delay(3.6445, function() local x = find(h, "ScarChip13"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0638, 0.082, 0.0902)}):Play() end)
  task.delay(3.6942, function() local x = find(h, "Gear6"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0759, 0.0125, 0.0751)}):Play() end)
  task.delay(3.6942, function() local x = find(h, "Gear6Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0759, 0.0125, 0.0751)}):Play() end)
  task.delay(3.7031, function() local x = find(h, "ScarChip6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0917, 0.0725, 0.086)}):Play() end)
  task.delay(3.7642, function() local x = find(h, "Gear7"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1005, 0.0151, 0.1005)}):Play() end)
  task.delay(3.7642, function() local x = find(h, "Gear7Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1005, 0.0151, 0.1005)}):Play() end)
  task.delay(3.7992, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.7992, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8342, function() local x = find(h, "Gear8"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1013, 0.0167, 0.1002)}):Play() end)
  task.delay(3.8342, function() local x = find(h, "Gear8Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1013, 0.0167, 0.1002)}):Play() end)
  task.delay(3.8692, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8692, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.9042, function() local x = find(h, "Gear9"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0618, 0.0093, 0.0618)}):Play() end)
  task.delay(3.9042, function() local x = find(h, "Gear9Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0618, 0.0093, 0.0618)}):Play() end)
  task.delay(3.9392, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.9392, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.0092, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.0092, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.0792, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.0792, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.1492, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.1492, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2192, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2192, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2892, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2892, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3592, function() local x = find(h, "Gear8"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.3592, function() local x = find(h, "Gear8Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4292, function() local x = find(h, "Gear9"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4292, function() local x = find(h, "Gear9Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.6742, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.6742, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.6742, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.6742, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.6742, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.6742, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.6742, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.6742, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.6742, function() local x = find(h, "GearBolt8"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.6742, function() local x = find(h, "GearBolt9"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip6"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip7"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip8"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip9"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip10"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip11"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip12"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip13"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip14"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9367, function() local x = find(h, "ScarChip15"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1117, function() local x = find(h, "ScarRim"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.46 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M