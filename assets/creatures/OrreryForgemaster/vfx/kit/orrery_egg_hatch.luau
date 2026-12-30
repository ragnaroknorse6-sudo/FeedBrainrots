-- EggHatch: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "EggHatch", DURATION = 5.103}
M.NEEDS = {textures = {"sim:beam_energy__vt", "sim:beam_paint__vt", "sim:bolt_2x2", "sim:fire_cel_4x4", "sim:glow_falloff", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:of_clang_2x2", "sim:of_clock_gear", "sim:of_clock_gear__em", "sim:of_clock_ring", "sim:of_clock_ring__em", "sim:of_egg_color", "sim:ring_paint_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:dome", "sim:of_band", "sim:of_bolt", "sim:of_egg_low", "sim:of_egg_top", "sim:of_gear_a", "sim:of_gear_b", "sim:plane"}}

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
  I[7] = Instance.new("Part"); I[7].Name = "Pull"
  I[7]:SetAttribute("SimPath", "Pull")
  soft(I[7], "CFrame", CFrame.new(0, 1.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[7], "Size", Vector3.new(7.2, 7.2, 7.2))
  soft(I[7], "Transparency", 1)
  soft(I[7], "Shape", Enum.PartType.Ball)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("ParticleEmitter"); I[8].Name = "Pull"
  I[8]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[8], "Brightness", 4)
  soft(I[8], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[8], "Enabled", true)
  soft(I[8], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[8], "LightEmission", 1)
  soft(I[8], "LightInfluence", 0)
  soft(I[8], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[8], "Rate", 0)
  soft(I[8], "Rotation", NumberRange.new(90, 90))
  soft(I[8], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[8], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[8], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[8], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[8], "Speed", NumberRange.new(6.3745, 8.4993))
  soft(I[8], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[8].Texture = tex(assets, "sim:spark_needle")
  I[8].Rate = 0
  I[8].Parent = I[7]
  I[9] = meshPart(assets, "sim:of_band"); I[9].Name = "Band"
  I[9]:SetAttribute("SimPath", "Band")
  soft(I[9], "CFrame", CFrame.new(0, 1.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[9], "Size", Vector3.new(2.6976, 0.36, 2.6997))
  soft(I[9], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[9], "Material", Enum.Material.SmoothPlastic)
  soft(I[9], "Transparency", 1)
  pcall(function() I[9].DoubleSided = true end)
  I[9].Anchored = true; I[9].CanCollide = false; I[9].CanQuery = false; I[9].CanTouch = false; I[9].CastShadow = false
  I[9].Parent = folder
  I[10] = meshPart(assets, "sim:of_band"); I[10].Name = "BandGlow"
  I[10]:SetAttribute("SimPath", "BandGlow")
  soft(I[10], "CFrame", CFrame.new(0, 1.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[10], "Size", Vector3.new(2.7785, 0.3708, 2.7807))
  soft(I[10], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[10], "Material", Enum.Material.Neon)
  soft(I[10], "Transparency", 1)
  pcall(function() I[10].DoubleSided = true end)
  I[10].Anchored = true; I[10].CanCollide = false; I[10].CanQuery = false; I[10].CanTouch = false; I[10].CastShadow = false
  I[10].Parent = folder
  I[11] = Instance.new("Part"); I[11].Name = "Seam"
  I[11]:SetAttribute("SimPath", "Seam")
  soft(I[11], "CFrame", CFrame.new(0, 1.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[11], "Size", Vector3.new(2.2, 0.1, 2.2))
  soft(I[11], "Transparency", 1)
  I[11].Anchored = true; I[11].CanCollide = false; I[11].CanQuery = false; I[11].CanTouch = false; I[11].CastShadow = false
  I[11].Parent = folder
  I[12] = Instance.new("ParticleEmitter"); I[12].Name = "Leak"
  I[12]:SetAttribute("SimPath", "Seam.Leak")
  soft(I[12], "Brightness", 4)
  soft(I[12], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[12], "Drag", 2.213)
  soft(I[12], "Enabled", true)
  soft(I[12], "Lifetime", NumberRange.new(0.18, 0.36))
  soft(I[12], "LightEmission", 1)
  soft(I[12], "LightInfluence", 0)
  soft(I[12], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[12], "Rate", 0)
  soft(I[12], "Rotation", NumberRange.new(90, 90))
  soft(I[12], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[12], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[12], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[12], "Speed", NumberRange.new(8.8535, 19.1825))
  soft(I[12], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[12].Texture = tex(assets, "sim:spark_needle")
  I[12].Rate = 0
  I[12].Parent = I[11]
  I[13] = Instance.new("Part"); I[13].Name = "Pop"
  I[13]:SetAttribute("SimPath", "Pop")
  soft(I[13], "CFrame", CFrame.new(0, 1.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[13], "Size", Vector3.new(0.88, 0.88, 0.88))
  soft(I[13], "Transparency", 1)
  soft(I[13], "Shape", Enum.PartType.Ball)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("Attachment"); I[14].Name = "A"
  I[14]:SetAttribute("SimPath", "Pop.A")
  soft(I[14], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[14].Parent = I[13]
  I[15] = Instance.new("ParticleEmitter"); I[15].Name = "Flash"
  I[15]:SetAttribute("SimPath", "Pop.A.Flash")
  soft(I[15], "Brightness", 4)
  soft(I[15], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[15], "Enabled", true)
  soft(I[15], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[15], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[15], "FlipbookStartRandom", true)
  soft(I[15], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[15], "LightEmission", 1)
  soft(I[15], "LightInfluence", 0)
  soft(I[15], "Rate", 0)
  soft(I[15], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.375, 0), NumberSequenceKeypoint.new(1, 2.475, 0)}))
  soft(I[15], "Speed", NumberRange.new(0, 0))
  I[15].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[15], "ZOffset", 6)
  I[15].Rate = 0
  I[15].Parent = I[14]
  I[16] = Instance.new("ParticleEmitter"); I[16].Name = "Burst"
  I[16]:SetAttribute("SimPath", "Pop.A.Burst")
  soft(I[16], "Brightness", 8)
  soft(I[16], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[16], "Enabled", true)
  soft(I[16], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[16], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[16], "FlipbookBlendFrames", false)
  soft(I[16], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[16], "LightInfluence", 0)
  soft(I[16], "Rate", 0)
  soft(I[16], "Rotation", NumberRange.new(0, 360))
  soft(I[16], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.65, 0), NumberSequenceKeypoint.new(1, 4.125, 0)}))
  soft(I[16], "Speed", NumberRange.new(0, 0))
  I[16].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[16], "ZOffset", 3)
  I[16].Rate = 0
  I[16].Parent = I[14]
  I[17] = Instance.new("ParticleEmitter"); I[17].Name = "Dark"
  I[17]:SetAttribute("SimPath", "Pop.A.Dark")
  soft(I[17], "Brightness", 3)
  soft(I[17], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[17], "Enabled", true)
  soft(I[17], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[17], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[17], "FlipbookBlendFrames", false)
  soft(I[17], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[17], "LightInfluence", 0)
  soft(I[17], "Rate", 0)
  soft(I[17], "Rotation", NumberRange.new(0, 360))
  soft(I[17], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.2, 0), NumberSequenceKeypoint.new(1, 4.675, 0)}))
  soft(I[17], "Speed", NumberRange.new(0, 0))
  I[17].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[17], "ZOffset", 0.5)
  I[17].Rate = 0
  I[17].Parent = I[14]
  I[18] = Instance.new("ParticleEmitter"); I[18].Name = "Bolt"
  I[18]:SetAttribute("SimPath", "Pop.A.Bolt")
  soft(I[18], "Brightness", 6)
  soft(I[18], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[18], "Enabled", true)
  soft(I[18], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[18], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[18], "FlipbookStartRandom", true)
  soft(I[18], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[18], "LightEmission", 1)
  soft(I[18], "LightInfluence", 0)
  soft(I[18], "Rate", 0)
  soft(I[18], "Rotation", NumberRange.new(0, 360))
  soft(I[18], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.925, 0.55), NumberSequenceKeypoint.new(1, 3.3, 0.825)}))
  soft(I[18], "Speed", NumberRange.new(0, 0))
  I[18].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[18], "ZOffset", 4)
  I[18].Rate = 0
  I[18].Parent = I[14]
  I[19] = Instance.new("ParticleEmitter"); I[19].Name = "Clang"
  I[19]:SetAttribute("SimPath", "Pop.A.Clang")
  soft(I[19], "Brightness", 6)
  soft(I[19], "Enabled", true)
  soft(I[19], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[19], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[19], "FlipbookStartRandom", true)
  soft(I[19], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[19], "LightInfluence", 0)
  soft(I[19], "Rate", 0)
  soft(I[19], "Rotation", NumberRange.new(-25, 25))
  soft(I[19], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.825, 0), NumberSequenceKeypoint.new(0.25, 3.025, 0), NumberSequenceKeypoint.new(0.8, 2.6125, 0), NumberSequenceKeypoint.new(1, 0.275, 0)}))
  soft(I[19], "Speed", NumberRange.new(0, 0))
  I[19].Texture = tex(assets, "sim:of_clang_2x2")
  soft(I[19], "ZOffset", 5)
  I[19].Rate = 0
  I[19].Parent = I[14]
  I[20] = Instance.new("ParticleEmitter"); I[20].Name = "Needles"
  I[20]:SetAttribute("SimPath", "Pop.Needles")
  soft(I[20], "Brightness", 4.5)
  soft(I[20], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[20], "Drag", 3.689)
  soft(I[20], "Enabled", true)
  soft(I[20], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[20], "LightEmission", 0.5)
  soft(I[20], "LightInfluence", 0)
  soft(I[20], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[20], "Rate", 0)
  soft(I[20], "Rotation", NumberRange.new(90, 90))
  soft(I[20], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[20], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.6875, 0.2475), NumberSequenceKeypoint.new(0.6, 0.4675, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[20], "Speed", NumberRange.new(17.0429, 33.2742))
  soft(I[20], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[20].Texture = tex(assets, "sim:spark_needle")
  soft(I[20], "ZOffset", 2)
  I[20].Rate = 0
  I[20].Parent = I[13]
  I[21] = Instance.new("ParticleEmitter"); I[21].Name = "Fire"
  I[21]:SetAttribute("SimPath", "Pop.Fire")
  soft(I[21], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[21], "Brightness", 7)
  soft(I[21], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[21], "Drag", 2.951)
  soft(I[21], "Enabled", true)
  soft(I[21], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[21], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[21], "FlipbookBlendFrames", false)
  soft(I[21], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[21], "LightInfluence", 0)
  soft(I[21], "Rate", 0)
  soft(I[21], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[21], "Rotation", NumberRange.new(0, 360))
  soft(I[21], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[21], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.44, 0), NumberSequenceKeypoint.new(0.3, 1.375, 0.385), NumberSequenceKeypoint.new(1, 0.33, 0)}))
  soft(I[21], "Speed", NumberRange.new(3.6521, 9.7388))
  I[21].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[21], "ZOffset", 1.5)
  I[21].Rate = 0
  I[21].Parent = I[13]
  I[22] = Instance.new("ParticleEmitter"); I[22].Name = "Smoke"
  I[22]:SetAttribute("SimPath", "Pop.Smoke")
  soft(I[22], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[22], "Brightness", 3)
  soft(I[22], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[22], "Drag", 2.213)
  soft(I[22], "Enabled", true)
  soft(I[22], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[22], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[22], "FlipbookBlendFrames", false)
  soft(I[22], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[22], "LightInfluence", 0.1)
  soft(I[22], "Rate", 0)
  soft(I[22], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[22], "Rotation", NumberRange.new(0, 360))
  soft(I[22], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[22], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55, 0), NumberSequenceKeypoint.new(1, 1.7875, 0.4125)}))
  soft(I[22], "Speed", NumberRange.new(2.4347, 6.0868))
  I[22].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[22], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[22], "ZOffset", -1)
  I[22].Rate = 0
  I[22].Parent = I[13]
  I[23] = Instance.new("Part"); I[23].Name = "PopSky"
  I[23]:SetAttribute("SimPath", "PopSky")
  soft(I[23], "CFrame", CFrame.new(0, 1.7, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[23], "Size", Vector3.new(1, 1, 1))
  soft(I[23], "Transparency", 1)
  I[23].Anchored = true; I[23].CanCollide = false; I[23].CanQuery = false; I[23].CanTouch = false; I[23].CastShadow = false
  I[23].Parent = folder
  I[24] = Instance.new("Attachment"); I[24].Name = "A"
  I[24]:SetAttribute("SimPath", "PopSky.A")
  soft(I[24], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[24].Parent = I[23]
  I[25] = Instance.new("ParticleEmitter"); I[25].Name = "Up"
  I[25]:SetAttribute("SimPath", "PopSky.A.Up")
  soft(I[25], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[25], "Brightness", 4)
  soft(I[25], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[25], "Drag", 1.623)
  soft(I[25], "Enabled", true)
  soft(I[25], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[25], "LightEmission", 1)
  soft(I[25], "LightInfluence", 0)
  soft(I[25], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[25], "Rate", 0)
  soft(I[25], "Rotation", NumberRange.new(90, 90))
  soft(I[25], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.66, 0.4), NumberSequenceKeypoint.new(0.4, 0.4125, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[25], "Speed", NumberRange.new(13.7966, 30.028))
  soft(I[25], "SpreadAngle", Vector2.new(40, 40))
  soft(I[25], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[25].Texture = tex(assets, "sim:spark_needle")
  soft(I[25], "ZOffset", 1)
  I[25].Rate = 0
  I[25].Parent = I[24]
  I[26] = Instance.new("ParticleEmitter"); I[26].Name = "Drops"
  I[26]:SetAttribute("SimPath", "PopSky.A.Drops")
  soft(I[26], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[26], "Brightness", 9)
  soft(I[26], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[26], "Drag", 0.738)
  soft(I[26], "Enabled", true)
  soft(I[26], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[26], "LightEmission", 1)
  soft(I[26], "LightInfluence", 0)
  soft(I[26], "Rate", 0)
  soft(I[26], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[26], "Speed", NumberRange.new(6.4925, 18.666))
  soft(I[26], "SpreadAngle", Vector2.new(65, 65))
  I[26].Texture = tex(assets, "sim:glow_soft")
  I[26].Rate = 0
  I[26].Parent = I[24]
  I[27] = Instance.new("Part"); I[27].Name = "Floor"
  I[27]:SetAttribute("SimPath", "Floor")
  soft(I[27], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[27], "Size", Vector3.new(2.16, 0.1, 2.16))
  soft(I[27], "Transparency", 1)
  I[27].Anchored = true; I[27].CanCollide = false; I[27].CanQuery = false; I[27].CanTouch = false; I[27].CastShadow = false
  I[27].Parent = folder
  I[28] = Instance.new("Attachment"); I[28].Name = "A"
  I[28]:SetAttribute("SimPath", "Floor.A")
  soft(I[28], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[28].Parent = I[27]
  I[29] = Instance.new("ParticleEmitter"); I[29].Name = "Ring0"
  I[29]:SetAttribute("SimPath", "Floor.A.Ring0")
  soft(I[29], "Brightness", 5)
  soft(I[29], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[29], "Enabled", true)
  soft(I[29], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[29], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[29], "FlipbookBlendFrames", false)
  soft(I[29], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[29], "LightEmission", 0.2)
  soft(I[29], "LightInfluence", 0)
  soft(I[29], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[29], "Rate", 0)
  soft(I[29], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 9, 0)}))
  soft(I[29], "Speed", NumberRange.new(0.0074, 0.0074))
  I[29].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[29], "ZOffset", 0.3)
  I[29].Rate = 0
  I[29].Parent = I[28]
  I[30] = Instance.new("ParticleEmitter"); I[30].Name = "Ring1"
  I[30]:SetAttribute("SimPath", "Floor.A.Ring1")
  soft(I[30], "Brightness", 5)
  soft(I[30], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[30], "Enabled", true)
  soft(I[30], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[30], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[30], "FlipbookBlendFrames", false)
  soft(I[30], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[30], "LightEmission", 0.2)
  soft(I[30], "LightInfluence", 0)
  soft(I[30], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[30], "Rate", 0)
  soft(I[30], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 7.02, 0)}))
  soft(I[30], "Speed", NumberRange.new(0.0074, 0.0074))
  I[30].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[30], "ZOffset", 0.25)
  I[30].Rate = 0
  I[30].Parent = I[28]
  I[31] = Instance.new("ParticleEmitter"); I[31].Name = "Race"
  I[31]:SetAttribute("SimPath", "Floor.Race")
  soft(I[31], "Brightness", 4)
  soft(I[31], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[31], "Drag", 3.689)
  soft(I[31], "Enabled", true)
  soft(I[31], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[31], "LightEmission", 0.6)
  soft(I[31], "LightInfluence", 0)
  soft(I[31], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[31], "Rate", 0)
  soft(I[31], "Rotation", NumberRange.new(90, 90))
  soft(I[31], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[31], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[31], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.152, 0.432), NumberSequenceKeypoint.new(0.5, 0.864, 0.288), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[31], "Speed", NumberRange.new(15.9362, 35.0597))
  soft(I[31], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[31].Texture = tex(assets, "sim:spark_needle")
  I[31].Rate = 0
  I[31].Parent = I[27]
  I[32] = Instance.new("Part"); I[32].Name = "FloorDust"
  I[32]:SetAttribute("SimPath", "FloorDust")
  soft(I[32], "CFrame", CFrame.new(0, 2.22, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[32], "Size", Vector3.new(2.88, 0.5, 2.88))
  soft(I[32], "Transparency", 1)
  I[32].Anchored = true; I[32].CanCollide = false; I[32].CanQuery = false; I[32].CanTouch = false; I[32].CastShadow = false
  I[32].Parent = folder
  I[33] = Instance.new("ParticleEmitter"); I[33].Name = "Puffs"
  I[33]:SetAttribute("SimPath", "FloorDust.Puffs")
  soft(I[33], "Brightness", 4)
  soft(I[33], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[33], "Drag", 2.213)
  soft(I[33], "Enabled", true)
  soft(I[33], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[33], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[33], "FlipbookBlendFrames", false)
  soft(I[33], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[33], "LightInfluence", 0.2)
  soft(I[33], "Rate", 0)
  soft(I[33], "Rotation", NumberRange.new(0, 360))
  soft(I[33], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[33], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[33], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.504, 0.144), NumberSequenceKeypoint.new(1, 1.368, 0.288)}))
  soft(I[33], "Speed", NumberRange.new(7.4369, 14.8738))
  I[33].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[33], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[33].Rate = 0
  I[33].Parent = I[32]
  I[34] = meshPart(assets, "sim:dome"); I[34].Name = "FloorDome"
  I[34]:SetAttribute("SimPath", "FloorDome")
  soft(I[34], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[34], "Size", Vector3.new(2, 1, 2))
  soft(I[34], "Color", Color3.new(1, 1, 1))
  soft(I[34], "Material", Enum.Material.SmoothPlastic)
  soft(I[34], "Transparency", 1)
  pcall(function() I[34].DoubleSided = true end)
  I[34].Anchored = true; I[34].CanCollide = false; I[34].CanQuery = false; I[34].CanTouch = false; I[34].CastShadow = false
  I[34].Parent = folder
  I[35] = Instance.new("SurfaceAppearance"); I[35].Name = "Look"
  I[35]:SetAttribute("SimPath", "FloorDome.Look")
  soft(I[35], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[35], "Color", Color3.new(1, 0.62, 0.12))
  I[35].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[35], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[35], "EmissiveStrength", 2.5)
  soft(I[35], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[35].Parent = I[34]
  I[36] = meshPart(assets, "sim:dome"); I[36].Name = "FloorShell"
  I[36]:SetAttribute("SimPath", "FloorShell")
  soft(I[36], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[36], "Size", Vector3.new(2, 1, 2))
  soft(I[36], "Color", Color3.new(0.75, 0.2, 0.01))
  soft(I[36], "Material", Enum.Material.Neon)
  soft(I[36], "Transparency", 1)
  pcall(function() I[36].DoubleSided = true end)
  I[36].Anchored = true; I[36].CanCollide = false; I[36].CanQuery = false; I[36].CanTouch = false; I[36].CastShadow = false
  I[36].Parent = folder
  I[37] = Instance.new("Part"); I[37].Name = "Pillar0"
  I[37]:SetAttribute("SimPath", "Pillar0")
  soft(I[37], "CFrame", CFrame.new(0, 0.6, 0, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[37], "Size", Vector3.new(1, 1, 1))
  soft(I[37], "Transparency", 1)
  I[37].Anchored = true; I[37].CanCollide = false; I[37].CanQuery = false; I[37].CanTouch = false; I[37].CastShadow = false
  I[37].Parent = folder
  I[38] = Instance.new("Attachment"); I[38].Name = "A"
  I[38]:SetAttribute("SimPath", "Pillar0.A")
  soft(I[38], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[38].Parent = I[37]
  I[39] = Instance.new("Part"); I[39].Name = "Pillar1"
  I[39]:SetAttribute("SimPath", "Pillar1")
  soft(I[39], "CFrame", CFrame.new(0, 16.6, 0, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[39], "Size", Vector3.new(1, 1, 1))
  soft(I[39], "Transparency", 1)
  I[39].Anchored = true; I[39].CanCollide = false; I[39].CanQuery = false; I[39].CanTouch = false; I[39].CastShadow = false
  I[39].Parent = folder
  I[40] = Instance.new("Attachment"); I[40].Name = "A"
  I[40]:SetAttribute("SimPath", "Pillar1.A")
  soft(I[40], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[40].Parent = I[39]
  I[41] = Instance.new("Beam"); I[41].Name = "PillarOut"
  I[41]:SetAttribute("SimPath", "PillarOut")
  soft(I[41], "Brightness", 4)
  soft(I[41], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[41], "Enabled", false)
  soft(I[41], "FaceCamera", true)
  soft(I[41], "LightEmission", 0.2)
  soft(I[41], "LightInfluence", 0)
  soft(I[41], "Segments", 24)
  I[41].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[41], "TextureLength", 9)
  soft(I[41], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[41], "TextureSpeed", 5)
  soft(I[41], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[41], "Width0", 1.2)
  soft(I[41], "Width1", 0.1)
  I[41].Parent = folder
  I[42] = Instance.new("Beam"); I[42].Name = "PillarMid"
  I[42]:SetAttribute("SimPath", "PillarMid")
  soft(I[42], "Brightness", 4)
  soft(I[42], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[42], "Enabled", false)
  soft(I[42], "FaceCamera", true)
  soft(I[42], "LightEmission", 0.3)
  soft(I[42], "LightInfluence", 0)
  soft(I[42], "Segments", 24)
  I[42].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[42], "TextureLength", 9)
  soft(I[42], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[42], "TextureSpeed", 5)
  soft(I[42], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[42], "Width0", 0.672)
  soft(I[42], "Width1", 0.1)
  I[42].Parent = folder
  I[43] = Instance.new("Beam"); I[43].Name = "PillarCore"
  I[43]:SetAttribute("SimPath", "PillarCore")
  soft(I[43], "Brightness", 4)
  soft(I[43], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[43], "Enabled", false)
  soft(I[43], "FaceCamera", true)
  soft(I[43], "LightEmission", 1)
  soft(I[43], "LightInfluence", 0)
  soft(I[43], "Segments", 24)
  I[43].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[43], "TextureLength", 9)
  soft(I[43], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[43], "TextureSpeed", 5)
  soft(I[43], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[43], "Width0", 0.24)
  soft(I[43], "Width1", 0.1)
  I[43].Parent = folder
  I[44] = Instance.new("Part"); I[44].Name = "Twist0"
  I[44]:SetAttribute("SimPath", "Twist0")
  soft(I[44], "CFrame", CFrame.new(2.8, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[44], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[44], "Transparency", 1)
  I[44].Anchored = true; I[44].CanCollide = false; I[44].CanQuery = false; I[44].CanTouch = false; I[44].CastShadow = false
  I[44].Parent = folder
  I[45] = Instance.new("Attachment"); I[45].Name = "T0"
  I[45]:SetAttribute("SimPath", "Twist0.T0")
  soft(I[45], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[45].Parent = I[44]
  I[46] = Instance.new("Attachment"); I[46].Name = "T1"
  I[46]:SetAttribute("SimPath", "Twist0.T1")
  soft(I[46], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[46].Parent = I[44]
  I[47] = Instance.new("Trail"); I[47].Name = "Trail"
  I[47]:SetAttribute("SimPath", "Twist0.Trail")
  soft(I[47], "Brightness", 4)
  soft(I[47], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[47], "Enabled", true)
  soft(I[47], "FaceCamera", true)
  soft(I[47], "Lifetime", 0.465)
  soft(I[47], "LightEmission", 0.3)
  soft(I[47], "LightInfluence", 0)
  soft(I[47], "MinLength", 0.05)
  I[47].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[47], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[47], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[47].Parent = I[44]
  I[48] = Instance.new("Part"); I[48].Name = "Twist1"
  I[48]:SetAttribute("SimPath", "Twist1")
  soft(I[48], "CFrame", CFrame.new(0, 0.4, 2.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[48], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[48], "Transparency", 1)
  I[48].Anchored = true; I[48].CanCollide = false; I[48].CanQuery = false; I[48].CanTouch = false; I[48].CastShadow = false
  I[48].Parent = folder
  I[49] = Instance.new("Attachment"); I[49].Name = "T0"
  I[49]:SetAttribute("SimPath", "Twist1.T0")
  soft(I[49], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[49].Parent = I[48]
  I[50] = Instance.new("Attachment"); I[50].Name = "T1"
  I[50]:SetAttribute("SimPath", "Twist1.T1")
  soft(I[50], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[50].Parent = I[48]
  I[51] = Instance.new("Trail"); I[51].Name = "Trail"
  I[51]:SetAttribute("SimPath", "Twist1.Trail")
  soft(I[51], "Brightness", 4)
  soft(I[51], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[51], "Enabled", true)
  soft(I[51], "FaceCamera", true)
  soft(I[51], "Lifetime", 0.465)
  soft(I[51], "LightEmission", 0.3)
  soft(I[51], "LightInfluence", 0)
  soft(I[51], "MinLength", 0.05)
  I[51].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[51], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[51], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[51].Parent = I[48]
  I[52] = Instance.new("Part"); I[52].Name = "Twist2"
  I[52]:SetAttribute("SimPath", "Twist2")
  soft(I[52], "CFrame", CFrame.new(-2.8, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[52], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[52], "Transparency", 1)
  I[52].Anchored = true; I[52].CanCollide = false; I[52].CanQuery = false; I[52].CanTouch = false; I[52].CastShadow = false
  I[52].Parent = folder
  I[53] = Instance.new("Attachment"); I[53].Name = "T0"
  I[53]:SetAttribute("SimPath", "Twist2.T0")
  soft(I[53], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[53].Parent = I[52]
  I[54] = Instance.new("Attachment"); I[54].Name = "T1"
  I[54]:SetAttribute("SimPath", "Twist2.T1")
  soft(I[54], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[54].Parent = I[52]
  I[55] = Instance.new("Trail"); I[55].Name = "Trail"
  I[55]:SetAttribute("SimPath", "Twist2.Trail")
  soft(I[55], "Brightness", 4)
  soft(I[55], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[55], "Enabled", true)
  soft(I[55], "FaceCamera", true)
  soft(I[55], "Lifetime", 0.465)
  soft(I[55], "LightEmission", 0.3)
  soft(I[55], "LightInfluence", 0)
  soft(I[55], "MinLength", 0.05)
  I[55].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[55], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[55], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[55].Parent = I[52]
  I[56] = Instance.new("Part"); I[56].Name = "Twist3"
  I[56]:SetAttribute("SimPath", "Twist3")
  soft(I[56], "CFrame", CFrame.new(0, 0.4, -2.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[56], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[56], "Transparency", 1)
  I[56].Anchored = true; I[56].CanCollide = false; I[56].CanQuery = false; I[56].CanTouch = false; I[56].CastShadow = false
  I[56].Parent = folder
  I[57] = Instance.new("Attachment"); I[57].Name = "T0"
  I[57]:SetAttribute("SimPath", "Twist3.T0")
  soft(I[57], "CFrame", CFrame.new(0, 0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[57].Parent = I[56]
  I[58] = Instance.new("Attachment"); I[58].Name = "T1"
  I[58]:SetAttribute("SimPath", "Twist3.T1")
  soft(I[58], "CFrame", CFrame.new(0, -0.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[58].Parent = I[56]
  I[59] = Instance.new("Trail"); I[59].Name = "Trail"
  I[59]:SetAttribute("SimPath", "Twist3.Trail")
  soft(I[59], "Brightness", 4)
  soft(I[59], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[59], "Enabled", true)
  soft(I[59], "FaceCamera", true)
  soft(I[59], "Lifetime", 0.465)
  soft(I[59], "LightEmission", 0.3)
  soft(I[59], "LightInfluence", 0)
  soft(I[59], "MinLength", 0.05)
  I[59].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[59], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[59], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[59].Parent = I[56]
  I[60] = meshPart(assets, "sim:of_gear_a"); I[60].Name = "Gear0"
  I[60]:SetAttribute("SimPath", "Gear0")
  soft(I[60], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[60], "Size", Vector3.new(0.9136, 0.151, 0.9042))
  soft(I[60], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[60], "Material", Enum.Material.SmoothPlastic)
  soft(I[60], "Transparency", 1)
  pcall(function() I[60].DoubleSided = true end)
  I[60].Anchored = true; I[60].CanCollide = false; I[60].CanQuery = false; I[60].CanTouch = false; I[60].CastShadow = false
  I[60].Parent = folder
  I[61] = Instance.new("ParticleEmitter"); I[61].Name = "Tail"
  I[61]:SetAttribute("SimPath", "Gear0.Tail")
  soft(I[61], "Brightness", 3)
  soft(I[61], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[61], "Enabled", true)
  soft(I[61], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[61], "LightEmission", 1)
  soft(I[61], "LightInfluence", 0)
  soft(I[61], "Rate", 0)
  soft(I[61], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1831, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[61], "Speed", NumberRange.new(0, 0))
  I[61].Texture = tex(assets, "sim:glow_soft")
  I[61].Rate = 0
  I[61].Parent = I[60]
  I[62] = meshPart(assets, "sim:of_gear_a"); I[62].Name = "Gear0Glow"
  I[62]:SetAttribute("SimPath", "Gear0Glow")
  soft(I[62], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[62], "Size", Vector3.new(0.9593, 0.1586, 0.9494))
  soft(I[62], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[62], "Material", Enum.Material.Neon)
  soft(I[62], "Transparency", 1)
  pcall(function() I[62].DoubleSided = true end)
  I[62].Anchored = true; I[62].CanCollide = false; I[62].CanQuery = false; I[62].CanTouch = false; I[62].CastShadow = false
  I[62].Parent = folder
  I[63] = meshPart(assets, "sim:of_gear_b"); I[63].Name = "Gear1"
  I[63]:SetAttribute("SimPath", "Gear1")
  soft(I[63], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[63], "Size", Vector3.new(1.0546, 0.1585, 1.0546))
  soft(I[63], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[63], "Material", Enum.Material.SmoothPlastic)
  soft(I[63], "Transparency", 1)
  pcall(function() I[63].DoubleSided = true end)
  I[63].Anchored = true; I[63].CanCollide = false; I[63].CanQuery = false; I[63].CanTouch = false; I[63].CastShadow = false
  I[63].Parent = folder
  I[64] = Instance.new("ParticleEmitter"); I[64].Name = "Tail"
  I[64]:SetAttribute("SimPath", "Gear1.Tail")
  soft(I[64], "Brightness", 3)
  soft(I[64], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[64], "Enabled", true)
  soft(I[64], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[64], "LightEmission", 1)
  soft(I[64], "LightInfluence", 0)
  soft(I[64], "Rate", 0)
  soft(I[64], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2113, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[64], "Speed", NumberRange.new(0, 0))
  I[64].Texture = tex(assets, "sim:glow_soft")
  I[64].Rate = 0
  I[64].Parent = I[63]
  I[65] = meshPart(assets, "sim:of_gear_b"); I[65].Name = "Gear1Glow"
  I[65]:SetAttribute("SimPath", "Gear1Glow")
  soft(I[65], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[65], "Size", Vector3.new(1.1073, 0.1664, 1.1073))
  soft(I[65], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[65], "Material", Enum.Material.Neon)
  soft(I[65], "Transparency", 1)
  pcall(function() I[65].DoubleSided = true end)
  I[65].Anchored = true; I[65].CanCollide = false; I[65].CanQuery = false; I[65].CanTouch = false; I[65].CastShadow = false
  I[65].Parent = folder
  I[66] = meshPart(assets, "sim:of_gear_a"); I[66].Name = "Gear2"
  I[66]:SetAttribute("SimPath", "Gear2")
  soft(I[66], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[66], "Size", Vector3.new(0.8329, 0.1377, 0.8243))
  soft(I[66], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[66], "Material", Enum.Material.SmoothPlastic)
  soft(I[66], "Transparency", 1)
  pcall(function() I[66].DoubleSided = true end)
  I[66].Anchored = true; I[66].CanCollide = false; I[66].CanQuery = false; I[66].CanTouch = false; I[66].CastShadow = false
  I[66].Parent = folder
  I[67] = Instance.new("ParticleEmitter"); I[67].Name = "Tail"
  I[67]:SetAttribute("SimPath", "Gear2.Tail")
  soft(I[67], "Brightness", 3)
  soft(I[67], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[67], "Enabled", true)
  soft(I[67], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[67], "LightEmission", 1)
  soft(I[67], "LightInfluence", 0)
  soft(I[67], "Rate", 0)
  soft(I[67], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1669, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[67], "Speed", NumberRange.new(0, 0))
  I[67].Texture = tex(assets, "sim:glow_soft")
  I[67].Rate = 0
  I[67].Parent = I[66]
  I[68] = meshPart(assets, "sim:of_gear_a"); I[68].Name = "Gear2Glow"
  I[68]:SetAttribute("SimPath", "Gear2Glow")
  soft(I[68], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[68], "Size", Vector3.new(0.8745, 0.1446, 0.8655))
  soft(I[68], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[68], "Material", Enum.Material.Neon)
  soft(I[68], "Transparency", 1)
  pcall(function() I[68].DoubleSided = true end)
  I[68].Anchored = true; I[68].CanCollide = false; I[68].CanQuery = false; I[68].CanTouch = false; I[68].CastShadow = false
  I[68].Parent = folder
  I[69] = meshPart(assets, "sim:of_gear_b"); I[69].Name = "Gear3"
  I[69]:SetAttribute("SimPath", "Gear3")
  soft(I[69], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[69], "Size", Vector3.new(0.6399, 0.0962, 0.6399))
  soft(I[69], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[69], "Material", Enum.Material.SmoothPlastic)
  soft(I[69], "Transparency", 1)
  pcall(function() I[69].DoubleSided = true end)
  I[69].Anchored = true; I[69].CanCollide = false; I[69].CanQuery = false; I[69].CanTouch = false; I[69].CastShadow = false
  I[69].Parent = folder
  I[70] = Instance.new("ParticleEmitter"); I[70].Name = "Tail"
  I[70]:SetAttribute("SimPath", "Gear3.Tail")
  soft(I[70], "Brightness", 3)
  soft(I[70], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[70], "Enabled", true)
  soft(I[70], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[70], "LightEmission", 1)
  soft(I[70], "LightInfluence", 0)
  soft(I[70], "Rate", 0)
  soft(I[70], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1282, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[70], "Speed", NumberRange.new(0, 0))
  I[70].Texture = tex(assets, "sim:glow_soft")
  I[70].Rate = 0
  I[70].Parent = I[69]
  I[71] = meshPart(assets, "sim:of_gear_b"); I[71].Name = "Gear3Glow"
  I[71]:SetAttribute("SimPath", "Gear3Glow")
  soft(I[71], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[71], "Size", Vector3.new(0.6719, 0.101, 0.6719))
  soft(I[71], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[71], "Material", Enum.Material.Neon)
  soft(I[71], "Transparency", 1)
  pcall(function() I[71].DoubleSided = true end)
  I[71].Anchored = true; I[71].CanCollide = false; I[71].CanQuery = false; I[71].CanTouch = false; I[71].CastShadow = false
  I[71].Parent = folder
  I[72] = meshPart(assets, "sim:of_gear_a"); I[72].Name = "Gear4"
  I[72]:SetAttribute("SimPath", "Gear4")
  soft(I[72], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[72], "Size", Vector3.new(0.9965, 0.1647, 0.9862))
  soft(I[72], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[72], "Material", Enum.Material.SmoothPlastic)
  soft(I[72], "Transparency", 1)
  pcall(function() I[72].DoubleSided = true end)
  I[72].Anchored = true; I[72].CanCollide = false; I[72].CanQuery = false; I[72].CanTouch = false; I[72].CastShadow = false
  I[72].Parent = folder
  I[73] = Instance.new("ParticleEmitter"); I[73].Name = "Tail"
  I[73]:SetAttribute("SimPath", "Gear4.Tail")
  soft(I[73], "Brightness", 3)
  soft(I[73], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[73], "Enabled", true)
  soft(I[73], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[73], "LightEmission", 1)
  soft(I[73], "LightInfluence", 0)
  soft(I[73], "Rate", 0)
  soft(I[73], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1997, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[73], "Speed", NumberRange.new(0, 0))
  I[73].Texture = tex(assets, "sim:glow_soft")
  I[73].Rate = 0
  I[73].Parent = I[72]
  I[74] = meshPart(assets, "sim:of_gear_a"); I[74].Name = "Gear4Glow"
  I[74]:SetAttribute("SimPath", "Gear4Glow")
  soft(I[74], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[74], "Size", Vector3.new(1.0463, 0.173, 1.0355))
  soft(I[74], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[74], "Material", Enum.Material.Neon)
  soft(I[74], "Transparency", 1)
  pcall(function() I[74].DoubleSided = true end)
  I[74].Anchored = true; I[74].CanCollide = false; I[74].CanQuery = false; I[74].CanTouch = false; I[74].CastShadow = false
  I[74].Parent = folder
  I[75] = meshPart(assets, "sim:of_gear_b"); I[75].Name = "Gear5"
  I[75]:SetAttribute("SimPath", "Gear5")
  soft(I[75], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[75], "Size", Vector3.new(0.9058, 0.1361, 0.9058))
  soft(I[75], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[75], "Material", Enum.Material.SmoothPlastic)
  soft(I[75], "Transparency", 1)
  pcall(function() I[75].DoubleSided = true end)
  I[75].Anchored = true; I[75].CanCollide = false; I[75].CanQuery = false; I[75].CanTouch = false; I[75].CastShadow = false
  I[75].Parent = folder
  I[76] = Instance.new("ParticleEmitter"); I[76].Name = "Tail"
  I[76]:SetAttribute("SimPath", "Gear5.Tail")
  soft(I[76], "Brightness", 3)
  soft(I[76], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[76], "Enabled", true)
  soft(I[76], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[76], "LightEmission", 1)
  soft(I[76], "LightInfluence", 0)
  soft(I[76], "Rate", 0)
  soft(I[76], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1815, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[76], "Speed", NumberRange.new(0, 0))
  I[76].Texture = tex(assets, "sim:glow_soft")
  I[76].Rate = 0
  I[76].Parent = I[75]
  I[77] = meshPart(assets, "sim:of_gear_b"); I[77].Name = "Gear5Glow"
  I[77]:SetAttribute("SimPath", "Gear5Glow")
  soft(I[77], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[77], "Size", Vector3.new(0.9511, 0.1429, 0.9511))
  soft(I[77], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[77], "Material", Enum.Material.Neon)
  soft(I[77], "Transparency", 1)
  pcall(function() I[77].DoubleSided = true end)
  I[77].Anchored = true; I[77].CanCollide = false; I[77].CanQuery = false; I[77].CanTouch = false; I[77].CastShadow = false
  I[77].Parent = folder
  I[78] = meshPart(assets, "sim:of_gear_a"); I[78].Name = "Gear6"
  I[78]:SetAttribute("SimPath", "Gear6")
  soft(I[78], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[78], "Size", Vector3.new(0.8344, 0.1379, 0.8258))
  soft(I[78], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[78], "Material", Enum.Material.SmoothPlastic)
  soft(I[78], "Transparency", 1)
  pcall(function() I[78].DoubleSided = true end)
  I[78].Anchored = true; I[78].CanCollide = false; I[78].CanQuery = false; I[78].CanTouch = false; I[78].CastShadow = false
  I[78].Parent = folder
  I[79] = Instance.new("ParticleEmitter"); I[79].Name = "Tail"
  I[79]:SetAttribute("SimPath", "Gear6.Tail")
  soft(I[79], "Brightness", 3)
  soft(I[79], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[79], "Enabled", true)
  soft(I[79], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[79], "LightEmission", 1)
  soft(I[79], "LightInfluence", 0)
  soft(I[79], "Rate", 0)
  soft(I[79], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1672, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[79], "Speed", NumberRange.new(0, 0))
  I[79].Texture = tex(assets, "sim:glow_soft")
  I[79].Rate = 0
  I[79].Parent = I[78]
  I[80] = meshPart(assets, "sim:of_gear_a"); I[80].Name = "Gear6Glow"
  I[80]:SetAttribute("SimPath", "Gear6Glow")
  soft(I[80], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[80], "Size", Vector3.new(0.8761, 0.1448, 0.8671))
  soft(I[80], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[80], "Material", Enum.Material.Neon)
  soft(I[80], "Transparency", 1)
  pcall(function() I[80].DoubleSided = true end)
  I[80].Anchored = true; I[80].CanCollide = false; I[80].CanQuery = false; I[80].CanTouch = false; I[80].CastShadow = false
  I[80].Parent = folder
  I[81] = meshPart(assets, "sim:of_gear_b"); I[81].Name = "Gear7"
  I[81]:SetAttribute("SimPath", "Gear7")
  soft(I[81], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[81], "Size", Vector3.new(1.1051, 0.1661, 1.1051))
  soft(I[81], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[81], "Material", Enum.Material.SmoothPlastic)
  soft(I[81], "Transparency", 1)
  pcall(function() I[81].DoubleSided = true end)
  I[81].Anchored = true; I[81].CanCollide = false; I[81].CanQuery = false; I[81].CanTouch = false; I[81].CastShadow = false
  I[81].Parent = folder
  I[82] = Instance.new("ParticleEmitter"); I[82].Name = "Tail"
  I[82]:SetAttribute("SimPath", "Gear7.Tail")
  soft(I[82], "Brightness", 3)
  soft(I[82], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[82], "Enabled", true)
  soft(I[82], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[82], "LightEmission", 1)
  soft(I[82], "LightInfluence", 0)
  soft(I[82], "Rate", 0)
  soft(I[82], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2215, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[82], "Speed", NumberRange.new(0, 0))
  I[82].Texture = tex(assets, "sim:glow_soft")
  I[82].Rate = 0
  I[82].Parent = I[81]
  I[83] = meshPart(assets, "sim:of_gear_b"); I[83].Name = "Gear7Glow"
  I[83]:SetAttribute("SimPath", "Gear7Glow")
  soft(I[83], "CFrame", CFrame.new(0, 1.8, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[83], "Size", Vector3.new(1.1604, 0.1744, 1.1604))
  soft(I[83], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[83], "Material", Enum.Material.Neon)
  soft(I[83], "Transparency", 1)
  pcall(function() I[83].DoubleSided = true end)
  I[83].Anchored = true; I[83].CanCollide = false; I[83].CanQuery = false; I[83].CanTouch = false; I[83].CastShadow = false
  I[83].Parent = folder
  I[84] = meshPart(assets, "sim:of_bolt"); I[84].Name = "GearBolt0"
  I[84]:SetAttribute("SimPath", "GearBolt0")
  soft(I[84], "CFrame", CFrame.new(0.0531, 2.022, 0.1247, 0.9164, 0, 0.4002, -0.2843, -0.7039, 0.6509, 0.2817, -0.7103, -0.6451))
  soft(I[84], "Size", Vector3.new(0.1656, 0.2524, 0.1912))
  soft(I[84], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[84], "Material", Enum.Material.SmoothPlastic)
  soft(I[84], "Transparency", 1)
  pcall(function() I[84].DoubleSided = true end)
  I[84].Anchored = true; I[84].CanCollide = false; I[84].CanQuery = false; I[84].CanTouch = false; I[84].CastShadow = false
  I[84].Parent = folder
  I[85] = meshPart(assets, "sim:of_bolt"); I[85].Name = "GearBolt1"
  I[85]:SetAttribute("SimPath", "GearBolt1")
  soft(I[85], "CFrame", CFrame.new(0.0278, 2.2448, 0.2057, 0.0517, 0, -0.9987, -0.391, 0.9202, -0.0202, 0.9189, 0.3916, 0.0476))
  soft(I[85], "Size", Vector3.new(0.2256, 0.3438, 0.2605))
  soft(I[85], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[85], "Material", Enum.Material.SmoothPlastic)
  soft(I[85], "Transparency", 1)
  pcall(function() I[85].DoubleSided = true end)
  I[85].Anchored = true; I[85].CanCollide = false; I[85].CanQuery = false; I[85].CanTouch = false; I[85].CastShadow = false
  I[85].Parent = folder
  I[86] = meshPart(assets, "sim:of_bolt"); I[86].Name = "GearBolt2"
  I[86]:SetAttribute("SimPath", "GearBolt2")
  soft(I[86], "CFrame", CFrame.new(0.5227, 2.3273, -0.4831, 0.2059, 0, 0.9786, 0.738, 0.6567, -0.1553, -0.6427, 0.7541, 0.1352))
  soft(I[86], "Size", Vector3.new(0.1852, 0.2824, 0.2139))
  soft(I[86], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[86], "Material", Enum.Material.SmoothPlastic)
  soft(I[86], "Transparency", 1)
  pcall(function() I[86].DoubleSided = true end)
  I[86].Anchored = true; I[86].CanCollide = false; I[86].CanQuery = false; I[86].CanTouch = false; I[86].CastShadow = false
  I[86].Parent = folder
  I[87] = meshPart(assets, "sim:of_bolt"); I[87].Name = "GearBolt3"
  I[87]:SetAttribute("SimPath", "GearBolt3")
  soft(I[87], "CFrame", CFrame.new(0.4277, 2.3946, 0.2055, 0.6405, 0, -0.768, -0.6563, 0.5193, -0.5474, 0.3988, 0.8546, 0.3326))
  soft(I[87], "Size", Vector3.new(0.2314, 0.3527, 0.2672))
  soft(I[87], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[87], "Material", Enum.Material.SmoothPlastic)
  soft(I[87], "Transparency", 1)
  pcall(function() I[87].DoubleSided = true end)
  I[87].Anchored = true; I[87].CanCollide = false; I[87].CanQuery = false; I[87].CanTouch = false; I[87].CastShadow = false
  I[87].Parent = folder
  I[88] = meshPart(assets, "sim:of_bolt"); I[88].Name = "GearBolt4"
  I[88]:SetAttribute("SimPath", "GearBolt4")
  soft(I[88], "CFrame", CFrame.new(0.3607, 2.0463, -0.4191, 0.1178, 0, -0.993, -0.9555, -0.2723, -0.1133, -0.2704, 0.9622, -0.0321))
  soft(I[88], "Size", Vector3.new(0.1513, 0.2307, 0.1747))
  soft(I[88], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[88], "Material", Enum.Material.SmoothPlastic)
  soft(I[88], "Transparency", 1)
  pcall(function() I[88].DoubleSided = true end)
  I[88].Anchored = true; I[88].CanCollide = false; I[88].CanQuery = false; I[88].CanTouch = false; I[88].CastShadow = false
  I[88].Parent = folder
  I[89] = meshPart(assets, "sim:of_bolt"); I[89].Name = "GearBolt5"
  I[89]:SetAttribute("SimPath", "GearBolt5")
  soft(I[89], "CFrame", CFrame.new(0.1197, 1.8188, -0.3631, -0.7686, 0, -0.6397, -0.3497, -0.8373, 0.4202, -0.5356, 0.5467, 0.6436))
  soft(I[89], "Size", Vector3.new(0.1502, 0.229, 0.1735))
  soft(I[89], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[89], "Material", Enum.Material.SmoothPlastic)
  soft(I[89], "Transparency", 1)
  pcall(function() I[89].DoubleSided = true end)
  I[89].Anchored = true; I[89].CanCollide = false; I[89].CanQuery = false; I[89].CanTouch = false; I[89].CastShadow = false
  I[89].Parent = folder
  I[90] = meshPart(assets, "sim:of_bolt"); I[90].Name = "GearBolt6"
  I[90]:SetAttribute("SimPath", "GearBolt6")
  soft(I[90], "CFrame", CFrame.new(0.1442, 2.3644, 0.0084, -0.1855, 0, -0.9827, -0.4117, -0.908, 0.0777, -0.8922, 0.419, 0.1684))
  soft(I[90], "Size", Vector3.new(0.1962, 0.299, 0.2265))
  soft(I[90], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[90], "Material", Enum.Material.SmoothPlastic)
  soft(I[90], "Transparency", 1)
  pcall(function() I[90].DoubleSided = true end)
  I[90].Anchored = true; I[90].CanCollide = false; I[90].CanQuery = false; I[90].CanTouch = false; I[90].CastShadow = false
  I[90].Parent = folder
  I[91] = meshPart(assets, "sim:of_bolt"); I[91].Name = "GearBolt7"
  I[91]:SetAttribute("SimPath", "GearBolt7")
  soft(I[91], "CFrame", CFrame.new(0.1528, 2.0798, 0.2151, -0.2672, 0, -0.9636, -0.7703, -0.6008, 0.2136, -0.579, 0.7994, 0.1605))
  soft(I[91], "Size", Vector3.new(0.1486, 0.2265, 0.1716))
  soft(I[91], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[91], "Material", Enum.Material.SmoothPlastic)
  soft(I[91], "Transparency", 1)
  pcall(function() I[91].DoubleSided = true end)
  I[91].Anchored = true; I[91].CanCollide = false; I[91].CanQuery = false; I[91].CanTouch = false; I[91].CastShadow = false
  I[91].Parent = folder
  I[92] = Instance.new("Part"); I[92].Name = "Lamp"
  I[92]:SetAttribute("SimPath", "Lamp")
  soft(I[92], "CFrame", CFrame.new(0, 3, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[92], "Size", Vector3.new(1, 1, 1))
  soft(I[92], "Transparency", 1)
  I[92].Anchored = true; I[92].CanCollide = false; I[92].CanQuery = false; I[92].CanTouch = false; I[92].CastShadow = false
  I[92].Parent = folder
  I[93] = Instance.new("PointLight"); I[93].Name = "L"
  I[93]:SetAttribute("SimPath", "Lamp.L")
  soft(I[93], "Brightness", 0)
  soft(I[93], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[93], "Enabled", true)
  soft(I[93], "Range", 22)
  I[93].Parent = I[92]
  I[94] = meshPart(assets, "sim:of_egg_top"); I[94].Name = "Top"
  I[94]:SetAttribute("SimPath", "Top")
  soft(I[94], "CFrame", CFrame.new(0, 2.1967, -0.0393, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[94], "Size", Vector3.new(1.4908, 1.6065, 1.5695))
  soft(I[94], "Color", Color3.new(1, 1, 1))
  soft(I[94], "Material", Enum.Material.SmoothPlastic)
  soft(I[94], "Transparency", 1)
  pcall(function() I[94].DoubleSided = true end)
  I[94].Anchored = true; I[94].CanCollide = false; I[94].CanQuery = false; I[94].CanTouch = false; I[94].CastShadow = false
  I[94].Parent = folder
  I[95] = Instance.new("SurfaceAppearance"); I[95].Name = "Look"
  I[95]:SetAttribute("SimPath", "Top.Look")
  I[95].ColorMap = tex(assets, "sim:of_egg_color")
  I[95].Parent = I[94]
  I[96] = Instance.new("Part"); I[96].Name = "Plop"
  I[96]:SetAttribute("SimPath", "Plop")
  soft(I[96], "CFrame", CFrame.new(4, 0.45, -1.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[96], "Size", Vector3.new(0.72, 0.1, 0.72))
  soft(I[96], "Transparency", 1)
  I[96].Anchored = true; I[96].CanCollide = false; I[96].CanQuery = false; I[96].CanTouch = false; I[96].CastShadow = false
  I[96].Parent = folder
  I[97] = Instance.new("Attachment"); I[97].Name = "A"
  I[97]:SetAttribute("SimPath", "Plop.A")
  soft(I[97], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[97].Parent = I[96]
  I[98] = Instance.new("ParticleEmitter"); I[98].Name = "Ring0"
  I[98]:SetAttribute("SimPath", "Plop.A.Ring0")
  soft(I[98], "Brightness", 5)
  soft(I[98], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[98], "Enabled", true)
  soft(I[98], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[98], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[98], "FlipbookBlendFrames", false)
  soft(I[98], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[98], "LightEmission", 0.2)
  soft(I[98], "LightInfluence", 0)
  soft(I[98], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[98], "Rate", 0)
  soft(I[98], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(1, 3, 0)}))
  soft(I[98], "Speed", NumberRange.new(0.0074, 0.0074))
  I[98].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[98], "ZOffset", 0.3)
  I[98].Rate = 0
  I[98].Parent = I[97]
  I[99] = Instance.new("ParticleEmitter"); I[99].Name = "Race"
  I[99]:SetAttribute("SimPath", "Plop.Race")
  soft(I[99], "Brightness", 4)
  soft(I[99], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[99], "Drag", 3.689)
  soft(I[99], "Enabled", true)
  soft(I[99], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[99], "LightEmission", 0.6)
  soft(I[99], "LightInfluence", 0)
  soft(I[99], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[99], "Rate", 0)
  soft(I[99], "Rotation", NumberRange.new(90, 90))
  soft(I[99], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[99], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[99], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.384, 0.144), NumberSequenceKeypoint.new(0.5, 0.288, 0.096), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[99], "Speed", NumberRange.new(5.3121, 11.6866))
  soft(I[99], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[99].Texture = tex(assets, "sim:spark_needle")
  I[99].Rate = 0
  I[99].Parent = I[96]
  I[100] = Instance.new("Part"); I[100].Name = "PlopDust"
  I[100]:SetAttribute("SimPath", "PlopDust")
  soft(I[100], "CFrame", CFrame.new(4, 1.74, -1.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[100], "Size", Vector3.new(0.96, 0.5, 0.96))
  soft(I[100], "Transparency", 1)
  I[100].Anchored = true; I[100].CanCollide = false; I[100].CanQuery = false; I[100].CanTouch = false; I[100].CastShadow = false
  I[100].Parent = folder
  I[101] = Instance.new("ParticleEmitter"); I[101].Name = "Puffs"
  I[101]:SetAttribute("SimPath", "PlopDust.Puffs")
  soft(I[101], "Brightness", 4)
  soft(I[101], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[101], "Drag", 2.213)
  soft(I[101], "Enabled", true)
  soft(I[101], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[101], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[101], "FlipbookBlendFrames", false)
  soft(I[101], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[101], "LightInfluence", 0.2)
  soft(I[101], "Rate", 0)
  soft(I[101], "Rotation", NumberRange.new(0, 360))
  soft(I[101], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[101], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[101], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.168, 0.048), NumberSequenceKeypoint.new(1, 0.456, 0.096)}))
  soft(I[101], "Speed", NumberRange.new(2.479, 4.9579))
  I[101].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[101], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[101].Rate = 0
  I[101].Parent = I[100]
  I[102] = meshPart(assets, "sim:of_egg_low"); I[102].Name = "Low"
  I[102]:SetAttribute("SimPath", "Low")
  soft(I[102], "CFrame", CFrame.new(-0.0586, 0.8018, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[102], "Size", Vector3.new(2.0073, 1.6035, 1.89))
  soft(I[102], "Color", Color3.new(1, 1, 1))
  soft(I[102], "Material", Enum.Material.SmoothPlastic)
  soft(I[102], "Transparency", 1)
  pcall(function() I[102].DoubleSided = true end)
  I[102].Anchored = true; I[102].CanCollide = false; I[102].CanQuery = false; I[102].CanTouch = false; I[102].CastShadow = false
  I[102].Parent = folder
  I[103] = Instance.new("SurfaceAppearance"); I[103].Name = "Look"
  I[103]:SetAttribute("SimPath", "Low.Look")
  I[103].ColorMap = tex(assets, "sim:of_egg_color")
  I[103].Parent = I[102]
  I[104] = Instance.new("Part"); I[104].Name = "Late0"
  I[104]:SetAttribute("SimPath", "Late0")
  soft(I[104], "CFrame", CFrame.new(0, 1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[104], "Size", Vector3.new(6.3, 2.4, 6.3))
  soft(I[104], "Transparency", 1)
  I[104].Anchored = true; I[104].CanCollide = false; I[104].CanQuery = false; I[104].CanTouch = false; I[104].CastShadow = false
  I[104].Parent = folder
  I[105] = Instance.new("ParticleEmitter"); I[105].Name = "Mote"
  I[105]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[105], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[105], "Brightness", 6)
  soft(I[105], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[105], "Drag", 0.6)
  soft(I[105], "Enabled", true)
  soft(I[105], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[105], "LightEmission", 1)
  soft(I[105], "LightInfluence", 0)
  soft(I[105], "Rate", 0)
  soft(I[105], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[105], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.147, 0.056), NumberSequenceKeypoint.new(0.7, 0.105, 0.042), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[105], "Speed", NumberRange.new(0.4, 1.6))
  I[105].Texture = tex(assets, "sim:glow_soft")
  I[105].Rate = 0
  I[105].Parent = I[104]
  I[106] = Instance.new("ParticleEmitter"); I[106].Name = "Wink"
  I[106]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[106], "Brightness", 4)
  soft(I[106], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[106], "Enabled", true)
  soft(I[106], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[106], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[106], "FlipbookStartRandom", true)
  soft(I[106], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[106], "LightEmission", 0.9)
  soft(I[106], "LightInfluence", 0)
  soft(I[106], "Rate", 0)
  soft(I[106], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[106], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.525, 0.175), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[106], "Speed", NumberRange.new(0.1, 0.1))
  I[106].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[106], "ZOffset", 2)
  I[106].Rate = 0
  I[106].Parent = I[104]
  I[107] = Instance.new("Part"); I[107].Name = "Late0Floor"
  I[107]:SetAttribute("SimPath", "Late0Floor")
  soft(I[107], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[107], "Size", Vector3.new(1, 1, 1))
  soft(I[107], "Transparency", 1)
  I[107].Anchored = true; I[107].CanCollide = false; I[107].CanQuery = false; I[107].CanTouch = false; I[107].CastShadow = false
  I[107].Parent = folder
  I[108] = Instance.new("Attachment"); I[108].Name = "A"
  I[108]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[108], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[108].Parent = I[107]
  I[109] = Instance.new("ParticleEmitter"); I[109].Name = "Ring"
  I[109]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[109], "Brightness", 4)
  soft(I[109], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[109], "Enabled", true)
  soft(I[109], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[109], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[109], "FlipbookBlendFrames", false)
  soft(I[109], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[109], "LightEmission", 0.4)
  soft(I[109], "LightInfluence", 0)
  soft(I[109], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[109], "Rate", 0)
  soft(I[109], "Rotation", NumberRange.new(0, 360))
  soft(I[109], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.75, 0), NumberSequenceKeypoint.new(0.4, 5.95, 0), NumberSequenceKeypoint.new(1, 8.4, 0)}))
  soft(I[109], "Speed", NumberRange.new(0.01, 0.01))
  I[109].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[109], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[109].Rate = 0
  I[109].Parent = I[108]
  I[110] = Instance.new("ParticleEmitter"); I[110].Name = "Pool"
  I[110]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[110], "Brightness", 2)
  soft(I[110], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[110], "Enabled", true)
  soft(I[110], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[110], "LightEmission", 0.8)
  soft(I[110], "LightInfluence", 0)
  soft(I[110], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[110], "Rate", 0)
  soft(I[110], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.2, 0), NumberSequenceKeypoint.new(1, 5.95, 0)}))
  soft(I[110], "Speed", NumberRange.new(0.01, 0.01))
  I[110].Texture = tex(assets, "sim:glow_falloff")
  soft(I[110], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[110].Rate = 0
  I[110].Parent = I[108]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[41].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[41].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[42].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[42].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[43].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[43].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T0" then I[47].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T1" then I[47].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T0" then I[51].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T1" then I[51].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T0" then I[55].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T1" then I[55].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T0" then I[59].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T1" then I[59].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(5.6, 4.6, -10.2), Vector3.new(0.6, 2.6, 0)); cam.FieldOfView = 52 end
  task.delay(0.0963, function() local x = find(h, "Dial0"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.0963, function() local x = find(h, "Dial0"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.8322, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8, 0.05, 8)}):Play() end)
  task.delay(0.0963, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1602); local ang = math.rad(37.453 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1602 then c:Disconnect() end end) end)
  task.delay(0.1284, function() local x = find(h, "Band"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1284, function() local x = find(h, "BandGlow"); if not x then return end; x.Transparency = 0.88 end)
  task.delay(0.1284, function() local x = find(h, "Band"); x.Size = Vector3.new(0.8093, 0.108, 0.8099); TweenService:Create(x, TweenInfo.new(0.5759, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.6976, 0.36, 2.6997)}):Play() end)
  task.delay(0.1284, function() local x = find(h, "BandGlow"); x.Size = Vector3.new(0.8335, 0.1112, 0.8342); TweenService:Create(x, TweenInfo.new(0.5759, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.7785, 0.3708, 2.7807)}):Play() end)
  task.delay(0.1284, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0961); local ang = math.rad(208.117 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0961 then c:Disconnect() end end) end)
  task.delay(0.1284, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0961); local ang = math.rad(208.117 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0961 then c:Disconnect() end end) end)
  task.delay(0.3205, function() local x = find(h, "Dial1"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.3205, function() local x = find(h, "Dial1"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.8332, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(5.76, 0.05, 5.76)}):Play() end)
  task.delay(0.3205, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1599); local ang = math.rad(-93.809 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1599 then c:Disconnect() end end) end)
  task.delay(0.3845, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1599); local ang = math.rad(37.523 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1599 then c:Disconnect() end end) end)
  task.delay(0.4485, function() local x = find(h, "Seam.Leak"); if not x then return end; x.Rate = 30.12 end)
  task.delay(0.4485, function() local x = find(h, "Seam.Leak"); if not x then return end; x.Enabled = true task.delay(0.8455, function() local x = find(h, "Seam.Leak"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.5444, function() local x = find(h, "Dial2"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.5444, function() local x = find(h, "Dial2"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.8361, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.88, 0.05, 2.88)}):Play() end)
  task.delay(0.5444, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1599); local ang = math.rad(187.617 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1599 then c:Disconnect() end end) end)
  task.delay(0.5763, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0959); local ang = math.rad(208.551 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0959 then c:Disconnect() end end) end)
  task.delay(0.5763, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0959); local ang = math.rad(208.551 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0959 then c:Disconnect() end end) end)
  task.delay(0.6083, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.16); local ang = math.rad(-93.75 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.16 then c:Disconnect() end end) end)
  task.delay(0.6403, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 60.23 end)
  task.delay(0.6403, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(1.0302, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6723, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1601); local ang = math.rad(37.477 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1601 then c:Disconnect() end end) end)
  task.delay(0.8323, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1604); local ang = math.rad(187.032 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1604 then c:Disconnect() end end) end)
  task.delay(0.8965, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1606); local ang = math.rad(-93.4 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1606 then c:Disconnect() end end) end)
  task.delay(0.9350, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0964); local ang = math.rad(207.469 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0964 then c:Disconnect() end end) end)
  task.delay(0.9350, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0964); local ang = math.rad(207.469 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0964 then c:Disconnect() end end) end)
  task.delay(0.9607, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1609); local ang = math.rad(37.29 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1609 then c:Disconnect() end end) end)
  task.delay(0.9713, function() local x = find(h, "Seam.Leak"); if not x then return end; x.Rate = 97.88 end)
  task.delay(0.9713, function() local x = find(h, "Seam.Leak"); if not x then return end; x.Enabled = true task.delay(0.8287, function() local x = find(h, "Seam.Leak"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.1215, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1616); local ang = math.rad(185.644 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1616 then c:Disconnect() end end) end)
  task.delay(1.1861, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1619); local ang = math.rad(-92.65 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1619 then c:Disconnect() end end) end)
  task.delay(1.2236, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0972); local ang = math.rad(205.761 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0972 then c:Disconnect() end end) end)
  task.delay(1.2236, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0972); local ang = math.rad(205.761 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0972 then c:Disconnect() end end) end)
  task.delay(1.2507, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1623); local ang = math.rad(36.969 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1623 then c:Disconnect() end end) end)
  task.delay(1.4130, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1671); local ang = math.rad(179.533 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1671 then c:Disconnect() end end) end)
  task.delay(1.4564, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1002); local ang = math.rad(199.601 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1002 then c:Disconnect() end end) end)
  task.delay(1.4564, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1002); local ang = math.rad(199.601 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1002 then c:Disconnect() end end) end)
  task.delay(1.4782, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1707); local ang = math.rad(-87.873 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1707 then c:Disconnect() end end) end)
  task.delay(1.5451, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1655); local ang = math.rad(36.254 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1655 then c:Disconnect() end end) end)
  task.delay(1.6509, function() local x = find(h, "Band"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0885); local ang = math.rad(225.989 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0885 then c:Disconnect() end end) end)
  task.delay(1.6509, function() local x = find(h, "BandGlow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0885); local ang = math.rad(225.989 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0885 then c:Disconnect() end end) end)
  task.delay(1.7106, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1074); local ang = math.rad(279.33 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1074 then c:Disconnect() end end) end)
  task.delay(1.7627, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0823); local ang = math.rad(-182.26 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0823 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Band"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.6322, 0.216, 8.6391)}):Play() end)
  task.delay(1.8000, function() local x = find(h, "BandGlow"); TweenService:Create(x, TweenInfo.new(0.445, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.8912, 0.2225, 8.8983)}):Play() end)
  task.delay(1.8000, function() local x = find(h, "Pop.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Pop.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Pop.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Pop.A.Clang"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Pop.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Pop.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(24) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "PopSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(34) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "PopSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(34) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Floor.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "Floor.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8000, function() local x = find(h, "FloorDome"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(1.8000, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(18, 6.48, 18)}):Play() end)
  task.delay(1.8000, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3.29, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3.29, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.8000, function() local x = find(h, "FloorShell"); if not x then return end; x.Transparency = 0.86 end)
  task.delay(1.8000, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(16.56, 5.9616, 16.56)}):Play() end)
  task.delay(1.8000, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3.0308, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 3.0308, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.8000, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = true end)
  task.delay(1.8000, function() local x = find(h, "PillarOut"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 2}):Play() end)
  task.delay(1.8000, function() local x = find(h, "PillarOut"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.7}):Play() end)
  task.delay(1.8000, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = true end)
  task.delay(1.8000, function() local x = find(h, "PillarMid"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 1.12}):Play() end)
  task.delay(1.8000, function() local x = find(h, "PillarMid"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.392}):Play() end)
  task.delay(1.8000, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = true end)
  task.delay(1.8000, function() local x = find(h, "PillarCore"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.4}):Play() end)
  task.delay(1.8000, function() local x = find(h, "PillarCore"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.14}):Play() end)
  task.delay(1.8000, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() local x = find(h, "Gear0"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.087, 2.818, -0.522), Vector3.new(-0.173, 3.397, -1.043), Vector3.new(-0.26, 3.538, -1.565), Vector3.new(-0.347, 3.24, -2.087), Vector3.new(-0.433, 2.503, -2.609), Vector3.new(-0.52, 1.327, -3.13), Vector3.new(-0.578, 0.3, -3.478)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9702, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3902); local ang = math.rad(374.674 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.3902 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.8000, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.087, 2.818, -0.522), Vector3.new(-0.173, 3.397, -1.043), Vector3.new(-0.26, 3.538, -1.565), Vector3.new(-0.347, 3.24, -2.087), Vector3.new(-0.433, 2.503, -2.609), Vector3.new(-0.52, 1.327, -3.13), Vector3.new(-0.578, 0.3, -3.478)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9702, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3902); local ang = math.rad(374.674 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.3902 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.8000, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = true task.delay(0.6552, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.8000, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() local x = find(h, "Gear1"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(0.301, 2.468, -0.257), Vector3.new(0.603, 2.82, -0.514), Vector3.new(0.904, 2.858, -0.771), Vector3.new(1.205, 2.58, -1.029), Vector3.new(1.507, 1.988, -1.286), Vector3.new(1.808, 1.08, -1.543), Vector3.new(2.009, 0.3, -1.714)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9342, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3542); local ang = math.rad(375.2 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.3542 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.8000, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(0.301, 2.468, -0.257), Vector3.new(0.603, 2.82, -0.514), Vector3.new(0.904, 2.858, -0.771), Vector3.new(1.205, 2.58, -1.029), Vector3.new(1.507, 1.988, -1.286), Vector3.new(1.808, 1.08, -1.543), Vector3.new(2.009, 0.3, -1.714)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9342, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3542); local ang = math.rad(375.2 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.3542 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.8000, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = true task.delay(0.6299, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.8000, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() local x = find(h, "Gear2"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(0.438, 3.432, -0.067), Vector3.new(0.876, 4.409, -0.133), Vector3.new(1.314, 4.73, -0.2), Vector3.new(1.752, 4.396, -0.267), Vector3.new(2.19, 3.406, -0.334), Vector3.new(2.627, 1.761, -0.4), Vector3.new(2.919, 0.3, -0.445)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0334, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4534); local ang = math.rad(373.795 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4534 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.8000, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(0.438, 3.432, -0.067), Vector3.new(0.876, 4.409, -0.133), Vector3.new(1.314, 4.73, -0.2), Vector3.new(1.752, 4.396, -0.267), Vector3.new(2.19, 3.406, -0.334), Vector3.new(2.627, 1.761, -0.4), Vector3.new(2.919, 0.3, -0.445)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0334, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4534); local ang = math.rad(373.795 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4534 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.8000, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = true task.delay(0.6994, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.8000, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() local x = find(h, "Gear3"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(0.277, 3.082, 0.428), Vector3.new(0.554, 3.832, 0.857), Vector3.new(0.831, 4.051, 1.285), Vector3.new(1.108, 3.737, 1.713), Vector3.new(1.385, 2.891, 2.142), Vector3.new(1.662, 1.514, 2.57), Vector3.new(1.846, 0.3, 2.855)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9974, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear3"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4174); local ang = math.rad(374.282 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4174 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.8000, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(0.277, 3.082, 0.428), Vector3.new(0.554, 3.832, 0.857), Vector3.new(0.831, 4.051, 1.285), Vector3.new(1.108, 3.737, 1.713), Vector3.new(1.385, 2.891, 2.142), Vector3.new(1.662, 1.514, 2.57), Vector3.new(1.846, 0.3, 2.855)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9974, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear3Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4174); local ang = math.rad(374.282 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4174 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.8000, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = true task.delay(0.6742, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.8000, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() local x = find(h, "Gear4"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.052, 2.968, 0.616), Vector3.new(-0.105, 3.645, 1.233), Vector3.new(-0.157, 3.83, 1.849), Vector3.new(-0.209, 3.523, 2.466), Vector3.new(-0.262, 2.724, 3.082), Vector3.new(-0.314, 1.434, 3.698), Vector3.new(-0.349, 0.3, 4.109)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9857, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear4"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4057); local ang = math.rad(374.445 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4057 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.8000, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.052, 2.968, 0.616), Vector3.new(-0.105, 3.645, 1.233), Vector3.new(-0.157, 3.83, 1.849), Vector3.new(-0.209, 3.523, 2.466), Vector3.new(-0.262, 2.724, 3.082), Vector3.new(-0.314, 1.434, 3.698), Vector3.new(-0.349, 0.3, 4.109)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.9857, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear4Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4057); local ang = math.rad(374.445 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4057 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.8000, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = true task.delay(0.666, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.8000, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() local x = find(h, "Gear5"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.308, 3.199, 0.248), Vector3.new(-0.617, 4.025, 0.496), Vector3.new(-0.925, 4.278, 0.744), Vector3.new(-1.233, 3.957, 0.993), Vector3.new(-1.541, 3.063, 1.241), Vector3.new(-1.85, 1.596, 1.489), Vector3.new(-2.055, 0.3, 1.654)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0095, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear5"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4295); local ang = math.rad(374.098 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4295 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.8000, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.308, 3.199, 0.248), Vector3.new(-0.617, 4.025, 0.496), Vector3.new(-0.925, 4.278, 0.744), Vector3.new(-1.233, 3.957, 0.993), Vector3.new(-1.541, 3.063, 1.241), Vector3.new(-1.85, 1.596, 1.489), Vector3.new(-2.055, 0.3, 1.654)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0095, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear5Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4295); local ang = math.rad(374.098 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4295 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.8000, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = true task.delay(0.6826, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.8000, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() local x = find(h, "Gear6"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.384, 3.304, 0.048), Vector3.new(-0.767, 4.199, 0.096), Vector3.new(-1.151, 4.482, 0.144), Vector3.new(-1.534, 4.155, 0.193), Vector3.new(-1.918, 3.218, 0.241), Vector3.new(-2.302, 1.671, 0.289), Vector3.new(-2.557, 0.3, 0.321)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0203, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear6"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4403); local ang = math.rad(373.96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4403 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.8000, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.384, 3.304, 0.048), Vector3.new(-0.767, 4.199, 0.096), Vector3.new(-1.151, 4.482, 0.144), Vector3.new(-1.534, 4.155, 0.193), Vector3.new(-1.918, 3.218, 0.241), Vector3.new(-2.302, 1.671, 0.289), Vector3.new(-2.557, 0.3, 0.321)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0203, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear6Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4403); local ang = math.rad(373.96 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4403 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.8000, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = true task.delay(0.6902, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.8000, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() local x = find(h, "Gear7"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.375, 3.156, -0.496), Vector3.new(-0.75, 3.954, -0.991), Vector3.new(-1.125, 4.194, -1.487), Vector3.new(-1.501, 3.876, -1.983), Vector3.new(-1.876, 3, -2.478), Vector3.new(-2.251, 1.566, -2.974), Vector3.new(-2.501, 0.3, -3.304)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.005, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear7"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.425); local ang = math.rad(374.172 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.425 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.8000, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(0, 1.8, 0), Vector3.new(-0.375, 3.156, -0.496), Vector3.new(-0.75, 3.954, -0.991), Vector3.new(-1.125, 4.194, -1.487), Vector3.new(-1.501, 3.876, -1.983), Vector3.new(-1.876, 3, -2.478), Vector3.new(-2.251, 1.566, -2.974), Vector3.new(-2.501, 0.3, -3.304)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.005, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear7Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.425); local ang = math.rad(374.172 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.425 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.8000, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = true task.delay(0.6795, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.8000, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() toss(h, "GearBolt0", Vector3.new(-21.84, 36.73, 2.16), Vector3.new(-0.330, 1.942, -4.878)) end)
  task.delay(1.8000, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() toss(h, "GearBolt1", Vector3.new(11.33, 37.58, 10.05), Vector3.new(2.990, 5.880, -1.467)) end)
  task.delay(1.8000, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() toss(h, "GearBolt2", Vector3.new(-14.8, 27.02, -4.91), Vector3.new(1.188, 1.176, 5.644)) end)
  task.delay(1.8000, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() toss(h, "GearBolt3", Vector3.new(11.44, 31.47, -2.65), Vector3.new(-3.003, -6.095, 4.942)) end)
  task.delay(1.8000, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() toss(h, "GearBolt4", Vector3.new(-5.11, 37.62, 17.61), Vector3.new(6.711, 0.076, 6.960)) end)
  task.delay(1.8000, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() toss(h, "GearBolt5", Vector3.new(-19.76, 27.56, -8.38), Vector3.new(-0.553, 0.280, 2.009)) end)
  task.delay(1.8000, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() toss(h, "GearBolt6", Vector3.new(2.13, 28.3, -15.99), Vector3.new(1.117, -6.701, 1.617)) end)
  task.delay(1.8000, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() toss(h, "GearBolt7", Vector3.new(19.24, 29.13, -9.65), Vector3.new(1.294, -2.513, -1.900)) end)
  task.delay(1.8000, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 1.6 end)
  task.delay(1.8000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.2 end)
  task.delay(1.8000, function() if h.screen == false then return end; camfx("shake", {amp = 0.35, freq = 26, time = 0.42}) end)
  task.delay(1.8000, function() local x = find(h, "Top"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8000, function() local x = find(h, "Top"); local P = {Vector3.new(0, 2.1967, -0.0393), Vector3.new(0.6, 5.6, -0.4), Vector3.new(2, 6.4, -1), Vector3.new(3.4, 3.6, -1.6), Vector3.new(4, 0.75, -1.8)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.145, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8000, function() local x = find(h, "Top"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.145); local ang = math.rad(550.218 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.145 then c:Disconnect() end end) end)
  task.delay(1.8000, function() local x = find(h, "Low"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8045, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(88.889 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(1.8135, function() local x = find(h, "Pop.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8270, function() local x = find(h, "FloorDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8270, function() local x = find(h, "Twist0"); local P = {Vector3.new(2.8, 0.4, 0), Vector3.new(2.708, 0.537, 0.576), Vector3.new(2.501, 0.675, 1.113), Vector3.new(2.189, 0.812, 1.59), Vector3.new(1.79, 0.949, 1.988), Vector3.new(1.322, 1.086, 2.289), Vector3.new(0.807, 1.224, 2.484), Vector3.new(0.27, 1.361, 2.566), Vector3.new(-0.266, 1.498, 2.535), Vector3.new(-0.778, 1.635, 2.394), Vector3.new(-1.243, 1.773, 2.153), Vector3.new(-1.643, 1.91, 1.824), Vector3.new(-1.961, 2.047, 1.425), Vector3.new(-2.185, 2.184, 0.973), Vector3.new(-2.309, 2.322, 0.491), Vector3.new(-2.329, 2.459, 0), Vector3.new(-2.248, 2.596, -0.478), Vector3.new(-2.071, 2.733, -0.922), Vector3.new(-1.808, 2.871, -1.314), Vector3.new(-1.475, 3.008, -1.638), Vector3.new(-1.086, 3.145, -1.881), Vector3.new(-0.662, 3.282, -2.036), Vector3.new(-0.221, 3.42, -2.098), Vector3.new(0.217, 3.557, -2.067), Vector3.new(0.633, 3.694, -1.947), Vector3.new(1.008, 3.831, -1.746), Vector3.new(1.328, 3.969, -1.475), Vector3.new(1.58, 4.106, -1.148), Vector3.new(1.755, 4.243, -0.782), Vector3.new(1.849, 4.38, -0.393), Vector3.new(1.859, 4.518, 0), Vector3.new(1.788, 4.655, 0.38), Vector3.new(1.641, 4.792, 0.731), Vector3.new(1.428, 4.929, 1.037), Vector3.new(1.16, 5.067, 1.288), Vector3.new(0.851, 5.204, 1.474), Vector3.new(0.516, 5.341, 1.589), Vector3.new(0.171, 5.478, 1.63), Vector3.new(-0.168, 5.616, 1.599), Vector3.new(-0.487, 5.753, 1.499), Vector3.new(-0.773, 5.89, 1.338), Vector3.new(-1.013, 6.027, 1.125), Vector3.new(-1.199, 6.165, 0.871), Vector3.new(-1.326, 6.302, 0.59), Vector3.new(-1.389, 6.439, 0.295), Vector3.new(-1.388, 6.576, 0), Vector3.new(-1.327, 6.714, -0.282), Vector3.new(-1.211, 6.851, -0.539), Vector3.new(-1.047, 6.988, -0.761), Vector3.new(-0.845, 7.125, -0.938), Vector3.new(-0.616, 7.263, -1.066), Vector3.new(-0.371, 7.4, -1.141)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.978, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8270, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.8270, function() local x = find(h, "Twist2"); local P = {Vector3.new(-2.8, 0.4, 0), Vector3.new(-2.708, 0.537, -0.576), Vector3.new(-2.501, 0.675, -1.113), Vector3.new(-2.189, 0.812, -1.59), Vector3.new(-1.79, 0.949, -1.988), Vector3.new(-1.322, 1.086, -2.289), Vector3.new(-0.807, 1.224, -2.484), Vector3.new(-0.27, 1.361, -2.566), Vector3.new(0.266, 1.498, -2.535), Vector3.new(0.778, 1.635, -2.394), Vector3.new(1.243, 1.773, -2.153), Vector3.new(1.643, 1.91, -1.824), Vector3.new(1.961, 2.047, -1.425), Vector3.new(2.185, 2.184, -0.973), Vector3.new(2.309, 2.322, -0.491), Vector3.new(2.329, 2.459, 0), Vector3.new(2.248, 2.596, 0.478), Vector3.new(2.071, 2.733, 0.922), Vector3.new(1.808, 2.871, 1.314), Vector3.new(1.475, 3.008, 1.638), Vector3.new(1.086, 3.145, 1.881), Vector3.new(0.662, 3.282, 2.036), Vector3.new(0.221, 3.42, 2.098), Vector3.new(-0.217, 3.557, 2.067), Vector3.new(-0.633, 3.694, 1.947), Vector3.new(-1.008, 3.831, 1.746), Vector3.new(-1.328, 3.969, 1.475), Vector3.new(-1.58, 4.106, 1.148), Vector3.new(-1.755, 4.243, 0.782), Vector3.new(-1.849, 4.38, 0.393), Vector3.new(-1.859, 4.518, 0), Vector3.new(-1.788, 4.655, -0.38), Vector3.new(-1.641, 4.792, -0.731), Vector3.new(-1.428, 4.929, -1.037), Vector3.new(-1.16, 5.067, -1.288), Vector3.new(-0.851, 5.204, -1.474), Vector3.new(-0.516, 5.341, -1.589), Vector3.new(-0.171, 5.478, -1.63), Vector3.new(0.168, 5.616, -1.599), Vector3.new(0.487, 5.753, -1.499), Vector3.new(0.773, 5.89, -1.338), Vector3.new(1.013, 6.027, -1.125), Vector3.new(1.199, 6.165, -0.871), Vector3.new(1.326, 6.302, -0.59), Vector3.new(1.389, 6.439, -0.295), Vector3.new(1.388, 6.576, 0), Vector3.new(1.327, 6.714, 0.282), Vector3.new(1.211, 6.851, 0.539), Vector3.new(1.047, 6.988, 0.761), Vector3.new(0.845, 7.125, 0.938), Vector3.new(0.616, 7.263, 1.066), Vector3.new(0.371, 7.4, 1.141)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.978, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8270, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.8450, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(1.8500, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8675, function() local x = find(h, "Band"); TweenService:Create(x, TweenInfo.new(0.3775, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.8675, function() local x = find(h, "BandGlow"); TweenService:Create(x, TweenInfo.new(0.3775, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.8720, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(444.444 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(1.8810, function() local x = find(h, "Pop.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8810, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.8810, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.8810, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(1.519, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.8945, function() local x = find(h, "Pop.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8945, function() local x = find(h, "Twist1"); local P = {Vector3.new(0, 0.4, 2.8), Vector3.new(-0.576, 0.537, 2.708), Vector3.new(-1.113, 0.675, 2.501), Vector3.new(-1.59, 0.812, 2.189), Vector3.new(-1.988, 0.949, 1.79), Vector3.new(-2.289, 1.086, 1.322), Vector3.new(-2.484, 1.224, 0.807), Vector3.new(-2.566, 1.361, 0.27), Vector3.new(-2.535, 1.498, -0.266), Vector3.new(-2.394, 1.635, -0.778), Vector3.new(-2.153, 1.773, -1.243), Vector3.new(-1.824, 1.91, -1.643), Vector3.new(-1.425, 2.047, -1.961), Vector3.new(-0.973, 2.184, -2.185), Vector3.new(-0.491, 2.322, -2.309), Vector3.new(0, 2.459, -2.329), Vector3.new(0.478, 2.596, -2.248), Vector3.new(0.922, 2.733, -2.071), Vector3.new(1.314, 2.871, -1.808), Vector3.new(1.638, 3.008, -1.475), Vector3.new(1.881, 3.145, -1.086), Vector3.new(2.036, 3.282, -0.662), Vector3.new(2.098, 3.42, -0.221), Vector3.new(2.067, 3.557, 0.217), Vector3.new(1.947, 3.694, 0.633), Vector3.new(1.746, 3.831, 1.008), Vector3.new(1.475, 3.969, 1.328), Vector3.new(1.148, 4.106, 1.58), Vector3.new(0.782, 4.243, 1.755), Vector3.new(0.393, 4.38, 1.849), Vector3.new(0, 4.518, 1.859), Vector3.new(-0.38, 4.655, 1.788), Vector3.new(-0.731, 4.792, 1.641), Vector3.new(-1.037, 4.929, 1.428), Vector3.new(-1.288, 5.067, 1.16), Vector3.new(-1.474, 5.204, 0.851), Vector3.new(-1.589, 5.341, 0.516), Vector3.new(-1.63, 5.478, 0.171), Vector3.new(-1.599, 5.616, -0.168), Vector3.new(-1.499, 5.753, -0.487), Vector3.new(-1.338, 5.89, -0.773), Vector3.new(-1.125, 6.027, -1.013), Vector3.new(-0.871, 6.165, -1.199), Vector3.new(-0.59, 6.302, -1.326), Vector3.new(-0.295, 6.439, -1.389), Vector3.new(0, 6.576, -1.388), Vector3.new(0.282, 6.714, -1.327), Vector3.new(0.539, 6.851, -1.211), Vector3.new(0.761, 6.988, -1.047), Vector3.new(0.938, 7.125, -0.845), Vector3.new(1.066, 7.263, -0.616), Vector3.new(1.141, 7.4, -0.371)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.998, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8945, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.8945, function() local x = find(h, "Twist3"); local P = {Vector3.new(0, 0.4, -2.8), Vector3.new(0.576, 0.537, -2.708), Vector3.new(1.113, 0.675, -2.501), Vector3.new(1.59, 0.812, -2.189), Vector3.new(1.988, 0.949, -1.79), Vector3.new(2.289, 1.086, -1.322), Vector3.new(2.484, 1.224, -0.807), Vector3.new(2.566, 1.361, -0.27), Vector3.new(2.535, 1.498, 0.266), Vector3.new(2.394, 1.635, 0.778), Vector3.new(2.153, 1.773, 1.243), Vector3.new(1.824, 1.91, 1.643), Vector3.new(1.425, 2.047, 1.961), Vector3.new(0.973, 2.184, 2.185), Vector3.new(0.491, 2.322, 2.309), Vector3.new(0, 2.459, 2.329), Vector3.new(-0.478, 2.596, 2.248), Vector3.new(-0.922, 2.733, 2.071), Vector3.new(-1.314, 2.871, 1.808), Vector3.new(-1.638, 3.008, 1.475), Vector3.new(-1.881, 3.145, 1.086), Vector3.new(-2.036, 3.282, 0.662), Vector3.new(-2.098, 3.42, 0.221), Vector3.new(-2.067, 3.557, -0.217), Vector3.new(-1.947, 3.694, -0.633), Vector3.new(-1.746, 3.831, -1.008), Vector3.new(-1.475, 3.969, -1.328), Vector3.new(-1.148, 4.106, -1.58), Vector3.new(-0.782, 4.243, -1.755), Vector3.new(-0.393, 4.38, -1.849), Vector3.new(0, 4.518, -1.859), Vector3.new(0.38, 4.655, -1.788), Vector3.new(0.731, 4.792, -1.641), Vector3.new(1.037, 4.929, -1.428), Vector3.new(1.288, 5.067, -1.16), Vector3.new(1.474, 5.204, -0.851), Vector3.new(1.589, 5.341, -0.516), Vector3.new(1.63, 5.478, -0.171), Vector3.new(1.599, 5.616, 0.168), Vector3.new(1.499, 5.753, 0.487), Vector3.new(1.338, 5.89, 0.773), Vector3.new(1.125, 6.027, 1.013), Vector3.new(0.871, 6.165, 1.199), Vector3.new(0.59, 6.302, 1.326), Vector3.new(0.295, 6.439, 1.389), Vector3.new(0, 6.576, 1.388), Vector3.new(-0.282, 6.714, 1.327), Vector3.new(-0.539, 6.851, 1.211), Vector3.new(-0.761, 6.988, 1.047), Vector3.new(-0.938, 7.125, 0.845), Vector3.new(-1.066, 7.263, 0.616), Vector3.new(-1.141, 7.4, 0.371)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.998, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.8945, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.8990, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(-222.222 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(1.9080, function() local x = find(h, "PopSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(17) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9200, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9260, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(88.889 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(1.9350, function() local x = find(h, "Floor.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9600, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9890, function() local x = find(h, "Pop.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9935, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(444.444 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.0160, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.544, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(2.0160, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.474, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(2.0160, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.544, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(2.0160, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.474, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(2.0160, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.544, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(2.0160, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.474, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(2.0205, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0728); local ang = math.rad(-206.044 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0728 then c:Disconnect() end end) end)
  task.delay(2.0475, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0808); local ang = math.rad(74.257 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0808 then c:Disconnect() end end) end)
  task.delay(2.1283, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.1500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(2.1500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.1633, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.1983, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.2858, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.3208, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.3558, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.4433, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.4783, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.5133, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.5951, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = false end)
  task.delay(2.5951, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = false end)
  task.delay(2.5951, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = false end)
  task.delay(2.6008, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.6358, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.6708, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.7342, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.009, 0.3, -1.714), Vector3.new(2.135, 1.125, -1.821), Vector3.new(2.26, 1.4, -1.929), Vector3.new(2.386, 1.125, -2.036), Vector3.new(2.511, 0.3, -2.143)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7342, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.009, 0.3, -1.714), Vector3.new(2.135, 1.125, -1.821), Vector3.new(2.26, 1.4, -1.929), Vector3.new(2.386, 1.125, -2.036), Vector3.new(2.511, 0.3, -2.143)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7583, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.7702, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.578, 0.3, -3.478), Vector3.new(-0.614, 1.125, -3.695), Vector3.new(-0.65, 1.4, -3.913), Vector3.new(-0.686, 1.125, -4.13), Vector3.new(-0.722, 0.3, -4.348)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7702, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.578, 0.3, -3.478), Vector3.new(-0.614, 1.125, -3.695), Vector3.new(-0.65, 1.4, -3.913), Vector3.new(-0.686, 1.125, -4.13), Vector3.new(-0.722, 0.3, -4.348)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7856, function() local x = find(h, "Gear4"); local P = {Vector3.new(-0.349, 0.3, 4.109), Vector3.new(-0.371, 1.125, 4.366), Vector3.new(-0.393, 1.4, 4.623), Vector3.new(-0.414, 1.125, 4.88), Vector3.new(-0.436, 0.3, 5.137)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7856, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-0.349, 0.3, 4.109), Vector3.new(-0.371, 1.125, 4.366), Vector3.new(-0.393, 1.4, 4.623), Vector3.new(-0.414, 1.125, 4.88), Vector3.new(-0.436, 0.3, 5.137)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7933, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.7974, function() local x = find(h, "Gear3"); local P = {Vector3.new(1.846, 0.3, 2.855), Vector3.new(1.962, 1.125, 3.034), Vector3.new(2.077, 1.4, 3.212), Vector3.new(2.193, 1.125, 3.391), Vector3.new(2.308, 0.3, 3.569)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.7974, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(1.846, 0.3, 2.855), Vector3.new(1.962, 1.125, 3.034), Vector3.new(2.077, 1.4, 3.212), Vector3.new(2.193, 1.125, 3.391), Vector3.new(2.308, 0.3, 3.569)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.8051, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.8051, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.8051, function() local x = find(h, "Gear7"); local P = {Vector3.new(-2.501, 0.3, -3.304), Vector3.new(-2.657, 1.125, -3.511), Vector3.new(-2.814, 1.4, -3.717), Vector3.new(-2.97, 1.125, -3.924), Vector3.new(-3.126, 0.3, -4.13)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.8051, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-2.501, 0.3, -3.304), Vector3.new(-2.657, 1.125, -3.511), Vector3.new(-2.814, 1.4, -3.717), Vector3.new(-2.97, 1.125, -3.924), Vector3.new(-3.126, 0.3, -4.13)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.8094, function() local x = find(h, "Gear5"); local P = {Vector3.new(-2.055, 0.3, 1.654), Vector3.new(-2.184, 1.125, 1.758), Vector3.new(-2.312, 1.4, 1.861), Vector3.new(-2.441, 1.125, 1.964), Vector3.new(-2.569, 0.3, 2.068)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.8094, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-2.055, 0.3, 1.654), Vector3.new(-2.184, 1.125, 1.758), Vector3.new(-2.312, 1.4, 1.861), Vector3.new(-2.441, 1.125, 1.964), Vector3.new(-2.569, 0.3, 2.068)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.8203, function() local x = find(h, "Gear6"); local P = {Vector3.new(-2.557, 0.3, 0.321), Vector3.new(-2.717, 1.125, 0.341), Vector3.new(-2.877, 1.4, 0.361), Vector3.new(-3.037, 1.125, 0.381), Vector3.new(-3.197, 0.3, 0.401)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.8203, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-2.557, 0.3, 0.321), Vector3.new(-2.717, 1.125, 0.341), Vector3.new(-2.877, 1.4, 0.361), Vector3.new(-3.037, 1.125, 0.381), Vector3.new(-3.197, 0.3, 0.401)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.8283, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.8334, function() local x = find(h, "Gear2"); local P = {Vector3.new(2.919, 0.3, -0.445), Vector3.new(3.102, 1.125, -0.473), Vector3.new(3.284, 1.4, -0.5), Vector3.new(3.467, 1.125, -0.528), Vector3.new(3.649, 0.3, -0.556)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.8334, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(2.919, 0.3, -0.445), Vector3.new(3.102, 1.125, -0.473), Vector3.new(3.284, 1.4, -0.5), Vector3.new(3.467, 1.125, -0.528), Vector3.new(3.649, 0.3, -0.556)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.8926, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.8926, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.9158, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9451, function() local x = find(h, "Top"); local P = {Vector3.new(4, 0.75, -1.8), Vector3.new(4.3, 1.5, -1.9), Vector3.new(4.6, 0.8, -2)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9397, -0.342, 0, -0.3214, -0.883, -0.342, 0.117, 0.3214, -0.9397) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9451, function() local x = find(h, "Plop.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9451, function() local x = find(h, "Plop.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9508, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9801, function() local x = find(h, "PlopDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9858, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.0733, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1083, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1433, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1542, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.511, 0.517, -2.143), Vector3.new(2.572, 0.517, -2.195)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1542, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.511, 0.517, -2.143), Vector3.new(2.572, 0.517, -2.195)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1902, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.722, 0.487, -4.348), Vector3.new(-0.735, 0.487, -4.426)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1902, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.722, 0.487, -4.348), Vector3.new(-0.735, 0.487, -4.426)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2056, function() local x = find(h, "Gear4"); local P = {Vector3.new(-0.436, 0.509, 5.137), Vector3.new(-0.443, 0.509, 5.216)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2056, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-0.436, 0.509, 5.137), Vector3.new(-0.443, 0.509, 5.216)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2174, function() local x = find(h, "Gear3"); local P = {Vector3.new(2.308, 0.408, 3.569), Vector3.new(2.351, 0.408, 3.636)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2174, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(2.308, 0.408, 3.569), Vector3.new(2.351, 0.408, 3.636)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2251, function() local x = find(h, "Gear7"); local P = {Vector3.new(-3.126, 0.53, -4.13), Vector3.new(-3.175, 0.53, -4.194)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2251, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-3.126, 0.53, -4.13), Vector3.new(-3.175, 0.53, -4.194)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2294, function() local x = find(h, "Gear5"); local P = {Vector3.new(-2.569, 0.478, 2.068), Vector3.new(-2.631, 0.478, 2.118)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2294, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-2.569, 0.478, 2.068), Vector3.new(-2.631, 0.478, 2.118)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2308, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(342.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.2403, function() local x = find(h, "Gear6"); local P = {Vector3.new(-3.197, 0.465, 0.401), Vector3.new(-3.276, 0.465, 0.411)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2403, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-3.197, 0.465, 0.401), Vector3.new(-3.276, 0.465, 0.411)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2504, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.572, 0.438, -2.195), Vector3.new(2.633, 0.438, -2.247)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2504, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.572, 0.438, -2.195), Vector3.new(2.633, 0.438, -2.247)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2534, function() local x = find(h, "Gear2"); local P = {Vector3.new(3.649, 0.465, -0.556), Vector3.new(3.728, 0.465, -0.568)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2534, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(3.649, 0.465, -0.556), Vector3.new(3.728, 0.465, -0.568)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2658, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-171.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.2865, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.735, 0.419, -4.426), Vector3.new(-0.749, 0.419, -4.505)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2865, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.735, 0.419, -4.426), Vector3.new(-0.749, 0.419, -4.505)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3008, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(68.571 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.3019, function() local x = find(h, "Gear4"); local P = {Vector3.new(-0.443, 0.434, 5.216), Vector3.new(-0.45, 0.434, 5.296)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3019, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-0.443, 0.434, 5.216), Vector3.new(-0.45, 0.434, 5.296)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3136, function() local x = find(h, "Gear3"); local P = {Vector3.new(2.351, 0.36, 3.636), Vector3.new(2.395, 0.36, 3.704)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3136, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(2.351, 0.36, 3.636), Vector3.new(2.395, 0.36, 3.704)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3213, function() local x = find(h, "Gear7"); local P = {Vector3.new(-3.175, 0.447, -4.194), Vector3.new(-3.223, 0.447, -4.258)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3213, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-3.175, 0.447, -4.194), Vector3.new(-3.223, 0.447, -4.258)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3257, function() local x = find(h, "Gear5"); local P = {Vector3.new(-2.631, 0.41, 2.118), Vector3.new(-2.694, 0.41, 2.168)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3257, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-2.631, 0.41, 2.118), Vector3.new(-2.694, 0.41, 2.168)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3365, function() local x = find(h, "Gear6"); local P = {Vector3.new(-3.276, 0.403, 0.411), Vector3.new(-3.355, 0.403, 0.421)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3365, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-3.276, 0.403, 0.411), Vector3.new(-3.355, 0.403, 0.421)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3467, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.633, 0.383, -2.247), Vector3.new(2.694, 0.383, -2.299)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3467, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.633, 0.383, -2.247), Vector3.new(2.694, 0.383, -2.299)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3497, function() local x = find(h, "Gear2"); local P = {Vector3.new(3.728, 0.403, -0.568), Vector3.new(3.807, 0.403, -0.58)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3497, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(3.728, 0.403, -0.568), Vector3.new(3.807, 0.403, -0.58)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3533, function() local x = find(h, "Dial0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.3533, function() local x = find(h, "Dial0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(10.4, 0.05, 10.4)}):Play() end)
  task.delay(3.3533, function() local x = find(h, "Dial1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.3533, function() local x = find(h, "Dial1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(7.488, 0.05, 7.488)}):Play() end)
  task.delay(3.3533, function() local x = find(h, "Dial2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.3533, function() local x = find(h, "Dial2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(3.744, 0.05, 3.744)}):Play() end)
  task.delay(3.3827, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.749, 0.372, -4.505), Vector3.new(-0.762, 0.372, -4.584)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3827, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.749, 0.372, -4.505), Vector3.new(-0.762, 0.372, -4.584)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3981, function() local x = find(h, "Gear4"); local P = {Vector3.new(-0.45, 0.383, 5.296), Vector3.new(-0.457, 0.383, 5.376)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3981, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-0.45, 0.383, 5.296), Vector3.new(-0.457, 0.383, 5.376)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4099, function() local x = find(h, "Gear3"); local P = {Vector3.new(2.395, 0.327, 3.704), Vector3.new(2.438, 0.327, 3.771)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4099, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(2.395, 0.327, 3.704), Vector3.new(2.438, 0.327, 3.771)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4176, function() local x = find(h, "Gear7"); local P = {Vector3.new(-3.223, 0.39, -4.258), Vector3.new(-3.271, 0.39, -4.322)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4176, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-3.223, 0.39, -4.258), Vector3.new(-3.271, 0.39, -4.322)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4219, function() local x = find(h, "Gear5"); local P = {Vector3.new(-2.694, 0.363, 2.168), Vector3.new(-2.756, 0.363, 2.218)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4219, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-2.694, 0.363, 2.168), Vector3.new(-2.756, 0.363, 2.218)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4328, function() local x = find(h, "Gear6"); local P = {Vector3.new(-3.355, 0.36, 0.421), Vector3.new(-3.435, 0.36, 0.431)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4328, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-3.355, 0.36, 0.421), Vector3.new(-3.435, 0.36, 0.431)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4429, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.694, 0.319, -2.299), Vector3.new(2.755, 0.319, -2.351)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4429, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.694, 0.319, -2.299), Vector3.new(2.755, 0.319, -2.351)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4459, function() local x = find(h, "Gear2"); local P = {Vector3.new(3.807, 0.36, -0.58), Vector3.new(3.886, 0.36, -0.592)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4459, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(3.807, 0.36, -0.58), Vector3.new(3.886, 0.36, -0.592)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4790, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.762, 0.316, -4.584), Vector3.new(-0.775, 0.316, -4.663)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4790, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.762, 0.316, -4.584), Vector3.new(-0.775, 0.316, -4.663)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4944, function() local x = find(h, "Gear4"); local P = {Vector3.new(-0.457, 0.322, 5.376), Vector3.new(-0.463, 0.322, 5.456)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4944, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-0.457, 0.322, 5.376), Vector3.new(-0.463, 0.322, 5.456)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5061, function() local x = find(h, "Gear3"); local P = {Vector3.new(2.438, 0.288, 3.771), Vector3.new(2.482, 0.288, 3.838)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5061, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(2.438, 0.288, 3.771), Vector3.new(2.482, 0.288, 3.838)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5138, function() local x = find(h, "Gear7"); local P = {Vector3.new(-3.271, 0.323, -4.322), Vector3.new(-3.319, 0.323, -4.385)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5138, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-3.271, 0.323, -4.322), Vector3.new(-3.319, 0.323, -4.385)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5182, function() local x = find(h, "Gear5"); local P = {Vector3.new(-2.756, 0.308, 2.218), Vector3.new(-2.818, 0.308, 2.268)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5182, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-2.756, 0.308, 2.218), Vector3.new(-2.818, 0.308, 2.268)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5290, function() local x = find(h, "Gear6"); local P = {Vector3.new(-3.435, 0.309, 0.431), Vector3.new(-3.514, 0.309, 0.441)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5290, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-3.435, 0.309, 0.431), Vector3.new(-3.514, 0.309, 0.441)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5422, function() local x = find(h, "Gear2"); local P = {Vector3.new(3.886, 0.309, -0.592), Vector3.new(3.966, 0.309, -0.604)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5422, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(3.886, 0.309, -0.592), Vector3.new(3.966, 0.309, -0.604)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6867, function() local x = find(h, "GearBolt4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0076, 0.0115, 0.0087)}):Play() end)
  task.delay(3.6888, function() local x = find(h, "GearBolt7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0074, 0.0113, 0.0086)}):Play() end)
  task.delay(3.7908, function() local x = find(h, "Top"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0596, 0.0643, 0.0628)}):Play() end)
  task.delay(3.7908, function() local x = find(h, "Low"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0803, 0.0641, 0.0756)}):Play() end)
  task.delay(3.8869, function() local x = find(h, "GearBolt5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0075, 0.0115, 0.0087)}):Play() end)
  task.delay(3.9125, function() local x = find(h, "GearBolt6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0098, 0.015, 0.0113)}):Play() end)
  task.delay(3.9144, function() local x = find(h, "GearBolt0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0083, 0.0126, 0.0096)}):Play() end)
  task.delay(3.9475, function() local x = find(h, "GearBolt2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0093, 0.0141, 0.0107)}):Play() end)
  task.delay(3.9951, function() local x = find(h, "Gear0"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0457, 0.0076, 0.0452)}):Play() end)
  task.delay(3.9951, function() local x = find(h, "Gear0Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0457, 0.0076, 0.0452)}):Play() end)
  task.delay(4.0306, function() local x = find(h, "GearBolt1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0113, 0.0172, 0.013)}):Play() end)
  task.delay(4.0651, function() local x = find(h, "Gear1"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0527, 0.0079, 0.0527)}):Play() end)
  task.delay(4.0651, function() local x = find(h, "Gear1Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0527, 0.0079, 0.0527)}):Play() end)
  task.delay(4.1351, function() local x = find(h, "Gear2"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0416, 0.0069, 0.0412)}):Play() end)
  task.delay(4.1351, function() local x = find(h, "Gear2Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0416, 0.0069, 0.0412)}):Play() end)
  task.delay(4.1629, function() local x = find(h, "GearBolt3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0116, 0.0176, 0.0134)}):Play() end)
  task.delay(4.2051, function() local x = find(h, "Gear3"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.032, 0.0048, 0.032)}):Play() end)
  task.delay(4.2051, function() local x = find(h, "Gear3Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.032, 0.0048, 0.032)}):Play() end)
  task.delay(4.2283, function() local x = find(h, "Top"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2283, function() local x = find(h, "Low"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2751, function() local x = find(h, "Gear4"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0498, 0.0082, 0.0493)}):Play() end)
  task.delay(4.2751, function() local x = find(h, "Gear4Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0498, 0.0082, 0.0493)}):Play() end)
  task.delay(4.3451, function() local x = find(h, "Gear5"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0453, 0.0068, 0.0453)}):Play() end)
  task.delay(4.3451, function() local x = find(h, "Gear5Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0453, 0.0068, 0.0453)}):Play() end)
  task.delay(4.4151, function() local x = find(h, "Gear6"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0417, 0.0069, 0.0413)}):Play() end)
  task.delay(4.4151, function() local x = find(h, "Gear6Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0417, 0.0069, 0.0413)}):Play() end)
  task.delay(4.4851, function() local x = find(h, "Gear7"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0553, 0.0083, 0.0553)}):Play() end)
  task.delay(4.4851, function() local x = find(h, "Gear7Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0553, 0.0083, 0.0553)}):Play() end)
  task.delay(4.5201, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.5201, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.5901, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.5901, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.6601, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.6601, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7301, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7301, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8001, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8001, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8701, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8701, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9401, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9401, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0101, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0101, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.3951, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.3951, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.3951, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.3951, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.3951, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.3951, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.3951, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.3951, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.10 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M