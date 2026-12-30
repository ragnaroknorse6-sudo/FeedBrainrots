-- EvolveGrownToApex: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "EvolveGrownToApex", DURATION = 8.595}
M.NEEDS = {textures = {"sim:beam_energy__vt", "sim:beam_paint__vt", "sim:bolt_2x2", "sim:crack_glow", "sim:crack_glow__em", "sim:fire_cel_4x4", "sim:flame_tongue", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:of_apex_color", "sim:of_clock_gear", "sim:of_clock_gear__em", "sim:of_clock_ring", "sim:of_clock_ring__em", "sim:ring_paint_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle", "sim:stone_cel", "sim:stone_cel__em"}, meshes = {"sim:crater_rim", "sim:dome", "sim:of_anvil", "sim:of_bolt", "sim:of_gear_a", "sim:of_gear_b", "sim:of_hammer", "sim:of_hoop", "sim:of_ring", "sim:plane", "sim:rock_0", "sim:rock_1", "sim:rock_2", "sim:rock_3", "sim:rock_4"}}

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
  I[7] = meshPart(assets, "sim:plane"); I[7].Name = "Sky0"
  I[7]:SetAttribute("SimPath", "Sky0")
  soft(I[7], "CFrame", CFrame.new(0, 18, 0, 1, 0, 0, 0, -1, 0, 0, 0, -1))
  soft(I[7], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[7], "Color", Color3.new(1, 1, 1))
  soft(I[7], "Material", Enum.Material.SmoothPlastic)
  soft(I[7], "Transparency", 1)
  pcall(function() I[7].DoubleSided = true end)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("SurfaceAppearance"); I[8].Name = "Look"
  I[8]:SetAttribute("SimPath", "Sky0.Look")
  soft(I[8], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[8], "Color", Color3.new(1, 0.62, 0.12))
  I[8].ColorMap = tex(assets, "sim:of_clock_ring")
  emissiveMask(I[8], tex(assets, "sim:of_clock_ring__em"))
  soft(I[8], "EmissiveStrength", 2.6)
  soft(I[8], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[8].Parent = I[7]
  I[9] = meshPart(assets, "sim:plane"); I[9].Name = "Sky1"
  I[9]:SetAttribute("SimPath", "Sky1")
  soft(I[9], "CFrame", CFrame.new(0, 18.03, 0, 1, 0, 0, 0, -1, 0, 0, 0, -1))
  soft(I[9], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[9], "Color", Color3.new(1, 1, 1))
  soft(I[9], "Material", Enum.Material.SmoothPlastic)
  soft(I[9], "Transparency", 1)
  pcall(function() I[9].DoubleSided = true end)
  I[9].Anchored = true; I[9].CanCollide = false; I[9].CanQuery = false; I[9].CanTouch = false; I[9].CastShadow = false
  I[9].Parent = folder
  I[10] = Instance.new("SurfaceAppearance"); I[10].Name = "Look"
  I[10]:SetAttribute("SimPath", "Sky1.Look")
  soft(I[10], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[10], "Color", Color3.new(0.12, 0.8, 0.72))
  I[10].ColorMap = tex(assets, "sim:of_clock_gear")
  emissiveMask(I[10], tex(assets, "sim:of_clock_gear__em"))
  soft(I[10], "EmissiveStrength", 2.6)
  soft(I[10], "EmissiveTint", Color3.new(0.12, 0.8, 0.72))
  I[10].Parent = I[9]
  I[11] = meshPart(assets, "sim:plane"); I[11].Name = "Sky2"
  I[11]:SetAttribute("SimPath", "Sky2")
  soft(I[11], "CFrame", CFrame.new(0, 18.06, 0, 1, 0, 0, 0, -1, 0, 0, 0, -1))
  soft(I[11], "Size", Vector3.new(0.2, 0.05, 0.2))
  soft(I[11], "Color", Color3.new(1, 1, 1))
  soft(I[11], "Material", Enum.Material.SmoothPlastic)
  soft(I[11], "Transparency", 1)
  pcall(function() I[11].DoubleSided = true end)
  I[11].Anchored = true; I[11].CanCollide = false; I[11].CanQuery = false; I[11].CanTouch = false; I[11].CastShadow = false
  I[11].Parent = folder
  I[12] = Instance.new("SurfaceAppearance"); I[12].Name = "Look"
  I[12]:SetAttribute("SimPath", "Sky2.Look")
  soft(I[12], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[12], "Color", Color3.new(1, 0.62, 0.12))
  I[12].ColorMap = tex(assets, "sim:of_clock_gear")
  emissiveMask(I[12], tex(assets, "sim:of_clock_gear__em"))
  soft(I[12], "EmissiveStrength", 2.6)
  soft(I[12], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[12].Parent = I[11]
  I[13] = Instance.new("Part"); I[13].Name = "Throw"
  I[13]:SetAttribute("SimPath", "Throw")
  soft(I[13], "CFrame", CFrame.new(1, 1.6, -0.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[13], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[13], "Transparency", 1)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("Attachment"); I[14].Name = "T0"
  I[14]:SetAttribute("SimPath", "Throw.T0")
  soft(I[14], "CFrame", CFrame.new(0, 1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[14].Parent = I[13]
  I[15] = Instance.new("Attachment"); I[15].Name = "T1"
  I[15]:SetAttribute("SimPath", "Throw.T1")
  soft(I[15], "CFrame", CFrame.new(0, -1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[15].Parent = I[13]
  I[16] = Instance.new("Trail"); I[16].Name = "Trail"
  I[16]:SetAttribute("SimPath", "Throw.Trail")
  soft(I[16], "Brightness", 4)
  soft(I[16], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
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
  I[17] = Instance.new("Attachment"); I[17].Name = "H"
  I[17]:SetAttribute("SimPath", "Throw.H")
  soft(I[17], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[17].Parent = I[13]
  I[18] = Instance.new("ParticleEmitter"); I[18].Name = "Head"
  I[18]:SetAttribute("SimPath", "Throw.H.Head")
  soft(I[18], "Brightness", 3)
  soft(I[18], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[18], "Enabled", true)
  soft(I[18], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[18], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[18], "FlipbookStartRandom", true)
  soft(I[18], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[18], "LightEmission", 1)
  soft(I[18], "LightInfluence", 0)
  soft(I[18], "LockedToPart", true)
  soft(I[18], "Rate", 0)
  soft(I[18], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.32, 0)}))
  soft(I[18], "Speed", NumberRange.new(0, 0))
  I[18].Texture = tex(assets, "sim:impact_star4_2x2")
  I[18].Rate = 0
  I[18].Parent = I[17]
  I[19] = Instance.new("Part"); I[19].Name = "Toss"
  I[19]:SetAttribute("SimPath", "Toss")
  soft(I[19], "CFrame", CFrame.new(1, 1.2, -0.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[19], "Size", Vector3.new(0.72, 0.72, 0.72))
  soft(I[19], "Transparency", 1)
  soft(I[19], "Shape", Enum.PartType.Ball)
  I[19].Anchored = true; I[19].CanCollide = false; I[19].CanQuery = false; I[19].CanTouch = false; I[19].CastShadow = false
  I[19].Parent = folder
  I[20] = Instance.new("Attachment"); I[20].Name = "A"
  I[20]:SetAttribute("SimPath", "Toss.A")
  soft(I[20], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[20].Parent = I[19]
  I[21] = Instance.new("ParticleEmitter"); I[21].Name = "Flash"
  I[21]:SetAttribute("SimPath", "Toss.A.Flash")
  soft(I[21], "Brightness", 4)
  soft(I[21], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[21], "Enabled", true)
  soft(I[21], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[21], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[21], "FlipbookStartRandom", true)
  soft(I[21], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[21], "LightEmission", 1)
  soft(I[21], "LightInfluence", 0)
  soft(I[21], "Rate", 0)
  soft(I[21], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.125, 0), NumberSequenceKeypoint.new(1, 2.025, 0)}))
  soft(I[21], "Speed", NumberRange.new(0, 0))
  I[21].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[21], "ZOffset", 6)
  I[21].Rate = 0
  I[21].Parent = I[20]
  I[22] = Instance.new("ParticleEmitter"); I[22].Name = "Burst"
  I[22]:SetAttribute("SimPath", "Toss.A.Burst")
  soft(I[22], "Brightness", 8)
  soft(I[22], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[22], "Enabled", true)
  soft(I[22], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[22], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[22], "FlipbookBlendFrames", false)
  soft(I[22], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[22], "LightInfluence", 0)
  soft(I[22], "Rate", 0)
  soft(I[22], "Rotation", NumberRange.new(0, 360))
  soft(I[22], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.35, 0), NumberSequenceKeypoint.new(1, 3.375, 0)}))
  soft(I[22], "Speed", NumberRange.new(0, 0))
  I[22].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[22], "ZOffset", 3)
  I[22].Rate = 0
  I[22].Parent = I[20]
  I[23] = Instance.new("ParticleEmitter"); I[23].Name = "Dark"
  I[23]:SetAttribute("SimPath", "Toss.A.Dark")
  soft(I[23], "Brightness", 3)
  soft(I[23], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[23], "Enabled", true)
  soft(I[23], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[23], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[23], "FlipbookBlendFrames", false)
  soft(I[23], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[23], "LightInfluence", 0)
  soft(I[23], "Rate", 0)
  soft(I[23], "Rotation", NumberRange.new(0, 360))
  soft(I[23], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 3.825, 0)}))
  soft(I[23], "Speed", NumberRange.new(0, 0))
  I[23].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[23], "ZOffset", 0.5)
  I[23].Rate = 0
  I[23].Parent = I[20]
  I[24] = Instance.new("ParticleEmitter"); I[24].Name = "Bolt"
  I[24]:SetAttribute("SimPath", "Toss.A.Bolt")
  soft(I[24], "Brightness", 6)
  soft(I[24], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[24], "Enabled", true)
  soft(I[24], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[24], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[24], "FlipbookStartRandom", true)
  soft(I[24], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[24], "LightEmission", 1)
  soft(I[24], "LightInfluence", 0)
  soft(I[24], "Rate", 0)
  soft(I[24], "Rotation", NumberRange.new(0, 360))
  soft(I[24], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.575, 0.45), NumberSequenceKeypoint.new(1, 2.7, 0.675)}))
  soft(I[24], "Speed", NumberRange.new(0, 0))
  I[24].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[24], "ZOffset", 4)
  I[24].Rate = 0
  I[24].Parent = I[20]
  I[25] = Instance.new("ParticleEmitter"); I[25].Name = "Needles"
  I[25]:SetAttribute("SimPath", "Toss.Needles")
  soft(I[25], "Brightness", 4.5)
  soft(I[25], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[25], "Drag", 3.689)
  soft(I[25], "Enabled", true)
  soft(I[25], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[25], "LightEmission", 0.5)
  soft(I[25], "LightInfluence", 0)
  soft(I[25], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[25], "Rate", 0)
  soft(I[25], "Rotation", NumberRange.new(90, 90))
  soft(I[25], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[25], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.5625, 0.2025), NumberSequenceKeypoint.new(0.6, 0.3825, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[25], "Speed", NumberRange.new(13.9442, 27.2244))
  soft(I[25], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[25].Texture = tex(assets, "sim:spark_needle")
  soft(I[25], "ZOffset", 2)
  I[25].Rate = 0
  I[25].Parent = I[19]
  I[26] = Instance.new("ParticleEmitter"); I[26].Name = "Fire"
  I[26]:SetAttribute("SimPath", "Toss.Fire")
  soft(I[26], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[26], "Brightness", 7)
  soft(I[26], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[26], "Drag", 2.951)
  soft(I[26], "Enabled", true)
  soft(I[26], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[26], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[26], "FlipbookBlendFrames", false)
  soft(I[26], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[26], "LightInfluence", 0)
  soft(I[26], "Rate", 0)
  soft(I[26], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[26], "Rotation", NumberRange.new(0, 360))
  soft(I[26], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[26], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.3, 1.125, 0.315), NumberSequenceKeypoint.new(1, 0.27, 0)}))
  soft(I[26], "Speed", NumberRange.new(2.988, 7.9681))
  I[26].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[26], "ZOffset", 1.5)
  I[26].Rate = 0
  I[26].Parent = I[19]
  I[27] = Instance.new("ParticleEmitter"); I[27].Name = "Smoke"
  I[27]:SetAttribute("SimPath", "Toss.Smoke")
  soft(I[27], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[27], "Brightness", 3)
  soft(I[27], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[27], "Drag", 2.213)
  soft(I[27], "Enabled", true)
  soft(I[27], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[27], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[27], "FlipbookBlendFrames", false)
  soft(I[27], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[27], "LightInfluence", 0.1)
  soft(I[27], "Rate", 0)
  soft(I[27], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[27], "Rotation", NumberRange.new(0, 360))
  soft(I[27], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[27], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(1, 1.4625, 0.3375)}))
  soft(I[27], "Speed", NumberRange.new(1.992, 4.9801))
  I[27].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[27], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[27], "ZOffset", -1)
  I[27].Rate = 0
  I[27].Parent = I[19]
  I[28] = Instance.new("Part"); I[28].Name = "TossSky"
  I[28]:SetAttribute("SimPath", "TossSky")
  soft(I[28], "CFrame", CFrame.new(1, 1.2, -0.9, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[28], "Size", Vector3.new(1, 1, 1))
  soft(I[28], "Transparency", 1)
  I[28].Anchored = true; I[28].CanCollide = false; I[28].CanQuery = false; I[28].CanTouch = false; I[28].CastShadow = false
  I[28].Parent = folder
  I[29] = Instance.new("Attachment"); I[29].Name = "A"
  I[29]:SetAttribute("SimPath", "TossSky.A")
  soft(I[29], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[29].Parent = I[28]
  I[30] = Instance.new("ParticleEmitter"); I[30].Name = "Up"
  I[30]:SetAttribute("SimPath", "TossSky.A.Up")
  soft(I[30], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[30], "Brightness", 4)
  soft(I[30], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[30], "Drag", 1.623)
  soft(I[30], "Enabled", true)
  soft(I[30], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[30], "LightEmission", 1)
  soft(I[30], "LightInfluence", 0)
  soft(I[30], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[30], "Rate", 0)
  soft(I[30], "Rotation", NumberRange.new(90, 90))
  soft(I[30], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.54, 0.4), NumberSequenceKeypoint.new(0.4, 0.3375, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[30], "Speed", NumberRange.new(11.2882, 24.5683))
  soft(I[30], "SpreadAngle", Vector2.new(40, 40))
  soft(I[30], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[30].Texture = tex(assets, "sim:spark_needle")
  soft(I[30], "ZOffset", 1)
  I[30].Rate = 0
  I[30].Parent = I[29]
  I[31] = Instance.new("ParticleEmitter"); I[31].Name = "Drops"
  I[31]:SetAttribute("SimPath", "TossSky.A.Drops")
  soft(I[31], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[31], "Brightness", 9)
  soft(I[31], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[31], "Drag", 0.738)
  soft(I[31], "Enabled", true)
  soft(I[31], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[31], "LightEmission", 1)
  soft(I[31], "LightInfluence", 0)
  soft(I[31], "Rate", 0)
  soft(I[31], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[31], "Speed", NumberRange.new(5.3121, 15.2722))
  soft(I[31], "SpreadAngle", Vector2.new(65, 65))
  I[31].Texture = tex(assets, "sim:glow_soft")
  I[31].Rate = 0
  I[31].Parent = I[29]
  I[32] = Instance.new("Part"); I[32].Name = "Pull"
  I[32]:SetAttribute("SimPath", "Pull")
  soft(I[32], "CFrame", CFrame.new(0, 3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[32], "Size", Vector3.new(16, 16, 16))
  soft(I[32], "Transparency", 1)
  soft(I[32], "Shape", Enum.PartType.Ball)
  I[32].Anchored = true; I[32].CanCollide = false; I[32].CanQuery = false; I[32].CanTouch = false; I[32].CastShadow = false
  I[32].Parent = folder
  I[33] = Instance.new("ParticleEmitter"); I[33].Name = "Pull"
  I[33]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[33], "Brightness", 4)
  soft(I[33], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[33], "Enabled", true)
  soft(I[33], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[33], "LightEmission", 1)
  soft(I[33], "LightInfluence", 0)
  soft(I[33], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[33], "Rate", 0)
  soft(I[33], "Rotation", NumberRange.new(90, 90))
  soft(I[33], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[33], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[33], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[33], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[33], "Speed", NumberRange.new(14.1655, 18.8874))
  soft(I[33], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[33].Texture = tex(assets, "sim:spark_needle")
  I[33].Rate = 0
  I[33].Parent = I[32]
  I[34] = Instance.new("Part"); I[34].Name = "Wind0"
  I[34]:SetAttribute("SimPath", "Wind0")
  soft(I[34], "CFrame", CFrame.new(8, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[34], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[34], "Transparency", 1)
  I[34].Anchored = true; I[34].CanCollide = false; I[34].CanQuery = false; I[34].CanTouch = false; I[34].CastShadow = false
  I[34].Parent = folder
  I[35] = Instance.new("Attachment"); I[35].Name = "T0"
  I[35]:SetAttribute("SimPath", "Wind0.T0")
  soft(I[35], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[35].Parent = I[34]
  I[36] = Instance.new("Attachment"); I[36].Name = "T1"
  I[36]:SetAttribute("SimPath", "Wind0.T1")
  soft(I[36], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[36].Parent = I[34]
  I[37] = Instance.new("Trail"); I[37].Name = "Trail"
  I[37]:SetAttribute("SimPath", "Wind0.Trail")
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
  I[38] = Instance.new("Part"); I[38].Name = "Wind1"
  I[38]:SetAttribute("SimPath", "Wind1")
  soft(I[38], "CFrame", CFrame.new(4.988, 0.4, 6.255, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[38], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[38], "Transparency", 1)
  I[38].Anchored = true; I[38].CanCollide = false; I[38].CanQuery = false; I[38].CanTouch = false; I[38].CastShadow = false
  I[38].Parent = folder
  I[39] = Instance.new("Attachment"); I[39].Name = "T0"
  I[39]:SetAttribute("SimPath", "Wind1.T0")
  soft(I[39], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[39].Parent = I[38]
  I[40] = Instance.new("Attachment"); I[40].Name = "T1"
  I[40]:SetAttribute("SimPath", "Wind1.T1")
  soft(I[40], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[40].Parent = I[38]
  I[41] = Instance.new("Trail"); I[41].Name = "Trail"
  I[41]:SetAttribute("SimPath", "Wind1.Trail")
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
  I[42] = Instance.new("Part"); I[42].Name = "Wind2"
  I[42]:SetAttribute("SimPath", "Wind2")
  soft(I[42], "CFrame", CFrame.new(-1.78, 0.4, 7.799, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[42], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[42], "Transparency", 1)
  I[42].Anchored = true; I[42].CanCollide = false; I[42].CanQuery = false; I[42].CanTouch = false; I[42].CastShadow = false
  I[42].Parent = folder
  I[43] = Instance.new("Attachment"); I[43].Name = "T0"
  I[43]:SetAttribute("SimPath", "Wind2.T0")
  soft(I[43], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[43].Parent = I[42]
  I[44] = Instance.new("Attachment"); I[44].Name = "T1"
  I[44]:SetAttribute("SimPath", "Wind2.T1")
  soft(I[44], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[44].Parent = I[42]
  I[45] = Instance.new("Trail"); I[45].Name = "Trail"
  I[45]:SetAttribute("SimPath", "Wind2.Trail")
  soft(I[45], "Brightness", 4)
  soft(I[45], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[45], "Enabled", true)
  soft(I[45], "FaceCamera", true)
  soft(I[45], "Lifetime", 0.465)
  soft(I[45], "LightEmission", 0.3)
  soft(I[45], "LightInfluence", 0)
  soft(I[45], "MinLength", 0.05)
  I[45].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[45], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[45], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[45].Parent = I[42]
  I[46] = Instance.new("Part"); I[46].Name = "Wind3"
  I[46]:SetAttribute("SimPath", "Wind3")
  soft(I[46], "CFrame", CFrame.new(-7.208, 0.4, 3.471, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[46], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[46], "Transparency", 1)
  I[46].Anchored = true; I[46].CanCollide = false; I[46].CanQuery = false; I[46].CanTouch = false; I[46].CastShadow = false
  I[46].Parent = folder
  I[47] = Instance.new("Attachment"); I[47].Name = "T0"
  I[47]:SetAttribute("SimPath", "Wind3.T0")
  soft(I[47], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[47].Parent = I[46]
  I[48] = Instance.new("Attachment"); I[48].Name = "T1"
  I[48]:SetAttribute("SimPath", "Wind3.T1")
  soft(I[48], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[48].Parent = I[46]
  I[49] = Instance.new("Trail"); I[49].Name = "Trail"
  I[49]:SetAttribute("SimPath", "Wind3.Trail")
  soft(I[49], "Brightness", 4)
  soft(I[49], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[49], "Enabled", true)
  soft(I[49], "FaceCamera", true)
  soft(I[49], "Lifetime", 0.465)
  soft(I[49], "LightEmission", 0.3)
  soft(I[49], "LightInfluence", 0)
  soft(I[49], "MinLength", 0.05)
  I[49].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[49], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[49], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[49].Parent = I[46]
  I[50] = Instance.new("Part"); I[50].Name = "Wind4"
  I[50]:SetAttribute("SimPath", "Wind4")
  soft(I[50], "CFrame", CFrame.new(-7.208, 0.4, -3.471, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[50], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[50], "Transparency", 1)
  I[50].Anchored = true; I[50].CanCollide = false; I[50].CanQuery = false; I[50].CanTouch = false; I[50].CastShadow = false
  I[50].Parent = folder
  I[51] = Instance.new("Attachment"); I[51].Name = "T0"
  I[51]:SetAttribute("SimPath", "Wind4.T0")
  soft(I[51], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[51].Parent = I[50]
  I[52] = Instance.new("Attachment"); I[52].Name = "T1"
  I[52]:SetAttribute("SimPath", "Wind4.T1")
  soft(I[52], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[52].Parent = I[50]
  I[53] = Instance.new("Trail"); I[53].Name = "Trail"
  I[53]:SetAttribute("SimPath", "Wind4.Trail")
  soft(I[53], "Brightness", 4)
  soft(I[53], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[53], "Enabled", true)
  soft(I[53], "FaceCamera", true)
  soft(I[53], "Lifetime", 0.465)
  soft(I[53], "LightEmission", 0.3)
  soft(I[53], "LightInfluence", 0)
  soft(I[53], "MinLength", 0.05)
  I[53].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[53], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[53], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[53].Parent = I[50]
  I[54] = Instance.new("Part"); I[54].Name = "Wind5"
  I[54]:SetAttribute("SimPath", "Wind5")
  soft(I[54], "CFrame", CFrame.new(-1.78, 0.4, -7.799, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[54], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[54], "Transparency", 1)
  I[54].Anchored = true; I[54].CanCollide = false; I[54].CanQuery = false; I[54].CanTouch = false; I[54].CastShadow = false
  I[54].Parent = folder
  I[55] = Instance.new("Attachment"); I[55].Name = "T0"
  I[55]:SetAttribute("SimPath", "Wind5.T0")
  soft(I[55], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[55].Parent = I[54]
  I[56] = Instance.new("Attachment"); I[56].Name = "T1"
  I[56]:SetAttribute("SimPath", "Wind5.T1")
  soft(I[56], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[56].Parent = I[54]
  I[57] = Instance.new("Trail"); I[57].Name = "Trail"
  I[57]:SetAttribute("SimPath", "Wind5.Trail")
  soft(I[57], "Brightness", 4)
  soft(I[57], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[57], "Enabled", true)
  soft(I[57], "FaceCamera", true)
  soft(I[57], "Lifetime", 0.465)
  soft(I[57], "LightEmission", 0.3)
  soft(I[57], "LightInfluence", 0)
  soft(I[57], "MinLength", 0.05)
  I[57].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[57], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[57], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[57].Parent = I[54]
  I[58] = Instance.new("Part"); I[58].Name = "Wind6"
  I[58]:SetAttribute("SimPath", "Wind6")
  soft(I[58], "CFrame", CFrame.new(4.988, 0.4, -6.255, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[58], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[58], "Transparency", 1)
  I[58].Anchored = true; I[58].CanCollide = false; I[58].CanQuery = false; I[58].CanTouch = false; I[58].CastShadow = false
  I[58].Parent = folder
  I[59] = Instance.new("Attachment"); I[59].Name = "T0"
  I[59]:SetAttribute("SimPath", "Wind6.T0")
  soft(I[59], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[59].Parent = I[58]
  I[60] = Instance.new("Attachment"); I[60].Name = "T1"
  I[60]:SetAttribute("SimPath", "Wind6.T1")
  soft(I[60], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[60].Parent = I[58]
  I[61] = Instance.new("Trail"); I[61].Name = "Trail"
  I[61]:SetAttribute("SimPath", "Wind6.Trail")
  soft(I[61], "Brightness", 4)
  soft(I[61], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[61], "Enabled", true)
  soft(I[61], "FaceCamera", true)
  soft(I[61], "Lifetime", 0.465)
  soft(I[61], "LightEmission", 0.3)
  soft(I[61], "LightInfluence", 0)
  soft(I[61], "MinLength", 0.05)
  I[61].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[61], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[61], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[61].Parent = I[58]
  I[62] = meshPart(assets, "sim:of_hammer"); I[62].Name = "Giant"
  I[62]:SetAttribute("SimPath", "Giant")
  soft(I[62], "CFrame", CFrame.new(0, 30, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[62], "Size", Vector3.new(3.06, 9.74, 3.496))
  soft(I[62], "Color", Color3.new(1, 1, 1))
  soft(I[62], "Material", Enum.Material.SmoothPlastic)
  soft(I[62], "Transparency", 1)
  pcall(function() I[62].DoubleSided = true end)
  I[62].Anchored = true; I[62].CanCollide = false; I[62].CanQuery = false; I[62].CanTouch = false; I[62].CastShadow = false
  I[62].Parent = folder
  I[63] = Instance.new("SurfaceAppearance"); I[63].Name = "Look"
  I[63]:SetAttribute("SimPath", "Giant.Look")
  I[63].ColorMap = tex(assets, "sim:of_apex_color")
  I[63].Parent = I[62]
  I[64] = meshPart(assets, "sim:of_hammer"); I[64].Name = "GiantGlow"
  I[64]:SetAttribute("SimPath", "GiantGlow")
  soft(I[64], "CFrame", CFrame.new(0, 30, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[64], "Size", Vector3.new(3.213, 10.227, 3.6708))
  soft(I[64], "Color", Color3.new(1, 0.33, 0.03))
  soft(I[64], "Material", Enum.Material.Neon)
  soft(I[64], "Transparency", 1)
  pcall(function() I[64].DoubleSided = true end)
  I[64].Anchored = true; I[64].CanCollide = false; I[64].CanQuery = false; I[64].CanTouch = false; I[64].CastShadow = false
  I[64].Parent = folder
  I[65] = Instance.new("Part"); I[65].Name = "GiantTail"
  I[65]:SetAttribute("SimPath", "GiantTail")
  soft(I[65], "CFrame", CFrame.new(0, 32, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[65], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[65], "Transparency", 1)
  I[65].Anchored = true; I[65].CanCollide = false; I[65].CanQuery = false; I[65].CanTouch = false; I[65].CastShadow = false
  I[65].Parent = folder
  I[66] = Instance.new("Attachment"); I[66].Name = "T0"
  I[66]:SetAttribute("SimPath", "GiantTail.T0")
  soft(I[66], "CFrame", CFrame.new(0, 3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[66].Parent = I[65]
  I[67] = Instance.new("Attachment"); I[67].Name = "T1"
  I[67]:SetAttribute("SimPath", "GiantTail.T1")
  soft(I[67], "CFrame", CFrame.new(0, -3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[67].Parent = I[65]
  I[68] = Instance.new("Trail"); I[68].Name = "Trail"
  I[68]:SetAttribute("SimPath", "GiantTail.Trail")
  soft(I[68], "Brightness", 4)
  soft(I[68], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[68], "Enabled", true)
  soft(I[68], "FaceCamera", true)
  soft(I[68], "Lifetime", 0.398)
  soft(I[68], "LightEmission", 0.3)
  soft(I[68], "LightInfluence", 0)
  soft(I[68], "MinLength", 0.05)
  I[68].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[68], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[68], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[68].Parent = I[65]
  I[69] = Instance.new("Part"); I[69].Name = "Swap"
  I[69]:SetAttribute("SimPath", "Swap")
  soft(I[69], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[69], "Size", Vector3.new(2.24, 2.24, 2.24))
  soft(I[69], "Transparency", 1)
  soft(I[69], "Shape", Enum.PartType.Ball)
  I[69].Anchored = true; I[69].CanCollide = false; I[69].CanQuery = false; I[69].CanTouch = false; I[69].CastShadow = false
  I[69].Parent = folder
  I[70] = Instance.new("Attachment"); I[70].Name = "A"
  I[70]:SetAttribute("SimPath", "Swap.A")
  soft(I[70], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[70].Parent = I[69]
  I[71] = Instance.new("ParticleEmitter"); I[71].Name = "Flash"
  I[71]:SetAttribute("SimPath", "Swap.A.Flash")
  soft(I[71], "Brightness", 4)
  soft(I[71], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[71], "Enabled", true)
  soft(I[71], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[71], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[71], "FlipbookStartRandom", true)
  soft(I[71], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[71], "LightEmission", 1)
  soft(I[71], "LightInfluence", 0)
  soft(I[71], "Rate", 0)
  soft(I[71], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.5, 0), NumberSequenceKeypoint.new(1, 6.3, 0)}))
  soft(I[71], "Speed", NumberRange.new(0, 0))
  I[71].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[71], "ZOffset", 6)
  I[71].Rate = 0
  I[71].Parent = I[70]
  I[72] = Instance.new("ParticleEmitter"); I[72].Name = "Burst"
  I[72]:SetAttribute("SimPath", "Swap.A.Burst")
  soft(I[72], "Brightness", 8)
  soft(I[72], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[72], "Enabled", true)
  soft(I[72], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[72], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[72], "FlipbookBlendFrames", false)
  soft(I[72], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[72], "LightInfluence", 0)
  soft(I[72], "Rate", 0)
  soft(I[72], "Rotation", NumberRange.new(0, 360))
  soft(I[72], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.2, 0), NumberSequenceKeypoint.new(1, 10.5, 0)}))
  soft(I[72], "Speed", NumberRange.new(0, 0))
  I[72].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[72], "ZOffset", 3)
  I[72].Rate = 0
  I[72].Parent = I[70]
  I[73] = Instance.new("ParticleEmitter"); I[73].Name = "Dark"
  I[73]:SetAttribute("SimPath", "Swap.A.Dark")
  soft(I[73], "Brightness", 3)
  soft(I[73], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[73], "Enabled", true)
  soft(I[73], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[73], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[73], "FlipbookBlendFrames", false)
  soft(I[73], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[73], "LightInfluence", 0)
  soft(I[73], "Rate", 0)
  soft(I[73], "Rotation", NumberRange.new(0, 360))
  soft(I[73], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 5.6, 0), NumberSequenceKeypoint.new(1, 11.9, 0)}))
  soft(I[73], "Speed", NumberRange.new(0, 0))
  I[73].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[73], "ZOffset", 0.5)
  I[73].Rate = 0
  I[73].Parent = I[70]
  I[74] = Instance.new("ParticleEmitter"); I[74].Name = "Bolt"
  I[74]:SetAttribute("SimPath", "Swap.A.Bolt")
  soft(I[74], "Brightness", 6)
  soft(I[74], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[74], "Enabled", true)
  soft(I[74], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[74], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[74], "FlipbookStartRandom", true)
  soft(I[74], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[74], "LightEmission", 1)
  soft(I[74], "LightInfluence", 0)
  soft(I[74], "Rate", 0)
  soft(I[74], "Rotation", NumberRange.new(0, 360))
  soft(I[74], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.9, 1.4), NumberSequenceKeypoint.new(1, 8.4, 2.1)}))
  soft(I[74], "Speed", NumberRange.new(0, 0))
  I[74].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[74], "ZOffset", 4)
  I[74].Rate = 0
  I[74].Parent = I[70]
  I[75] = Instance.new("ParticleEmitter"); I[75].Name = "Needles"
  I[75]:SetAttribute("SimPath", "Swap.Needles")
  soft(I[75], "Brightness", 4.5)
  soft(I[75], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[75], "Drag", 3.689)
  soft(I[75], "Enabled", true)
  soft(I[75], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[75], "LightEmission", 0.5)
  soft(I[75], "LightInfluence", 0)
  soft(I[75], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[75], "Rate", 0)
  soft(I[75], "Rotation", NumberRange.new(90, 90))
  soft(I[75], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[75], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.75, 0.63), NumberSequenceKeypoint.new(0.6, 1.19, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[75], "Speed", NumberRange.new(43.3819, 84.6981))
  soft(I[75], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[75].Texture = tex(assets, "sim:spark_needle")
  soft(I[75], "ZOffset", 2)
  I[75].Rate = 0
  I[75].Parent = I[69]
  I[76] = Instance.new("ParticleEmitter"); I[76].Name = "Fire"
  I[76]:SetAttribute("SimPath", "Swap.Fire")
  soft(I[76], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[76], "Brightness", 7)
  soft(I[76], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[76], "Drag", 2.951)
  soft(I[76], "Enabled", true)
  soft(I[76], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[76], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[76], "FlipbookBlendFrames", false)
  soft(I[76], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[76], "LightInfluence", 0)
  soft(I[76], "Rate", 0)
  soft(I[76], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[76], "Rotation", NumberRange.new(0, 360))
  soft(I[76], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[76], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.12, 0), NumberSequenceKeypoint.new(0.3, 3.5, 0.98), NumberSequenceKeypoint.new(1, 0.84, 0)}))
  soft(I[76], "Speed", NumberRange.new(9.2961, 24.7897))
  I[76].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[76], "ZOffset", 1.5)
  I[76].Rate = 0
  I[76].Parent = I[69]
  I[77] = Instance.new("ParticleEmitter"); I[77].Name = "Smoke"
  I[77]:SetAttribute("SimPath", "Swap.Smoke")
  soft(I[77], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[77], "Brightness", 3)
  soft(I[77], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[77], "Drag", 2.213)
  soft(I[77], "Enabled", true)
  soft(I[77], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[77], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[77], "FlipbookBlendFrames", false)
  soft(I[77], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[77], "LightInfluence", 0.1)
  soft(I[77], "Rate", 0)
  soft(I[77], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[77], "Rotation", NumberRange.new(0, 360))
  soft(I[77], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[77], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(1, 4.55, 1.05)}))
  soft(I[77], "Speed", NumberRange.new(6.1974, 15.4935))
  I[77].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[77], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[77], "ZOffset", -1)
  I[77].Rate = 0
  I[77].Parent = I[69]
  I[78] = Instance.new("Part"); I[78].Name = "SwapSky"
  I[78]:SetAttribute("SimPath", "SwapSky")
  soft(I[78], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[78], "Size", Vector3.new(1, 1, 1))
  soft(I[78], "Transparency", 1)
  I[78].Anchored = true; I[78].CanCollide = false; I[78].CanQuery = false; I[78].CanTouch = false; I[78].CastShadow = false
  I[78].Parent = folder
  I[79] = Instance.new("Attachment"); I[79].Name = "A"
  I[79]:SetAttribute("SimPath", "SwapSky.A")
  soft(I[79], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[79].Parent = I[78]
  I[80] = Instance.new("ParticleEmitter"); I[80].Name = "Up"
  I[80]:SetAttribute("SimPath", "SwapSky.A.Up")
  soft(I[80], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[80], "Brightness", 4)
  soft(I[80], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[80], "Drag", 1.623)
  soft(I[80], "Enabled", true)
  soft(I[80], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[80], "LightEmission", 1)
  soft(I[80], "LightInfluence", 0)
  soft(I[80], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[80], "Rate", 0)
  soft(I[80], "Rotation", NumberRange.new(90, 90))
  soft(I[80], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.68, 0.4), NumberSequenceKeypoint.new(0.4, 1.05, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[80], "Speed", NumberRange.new(35.1187, 76.4348))
  soft(I[80], "SpreadAngle", Vector2.new(40, 40))
  soft(I[80], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[80].Texture = tex(assets, "sim:spark_needle")
  soft(I[80], "ZOffset", 1)
  I[80].Rate = 0
  I[80].Parent = I[79]
  I[81] = Instance.new("ParticleEmitter"); I[81].Name = "Drops"
  I[81]:SetAttribute("SimPath", "SwapSky.A.Drops")
  soft(I[81], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[81], "Brightness", 9)
  soft(I[81], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[81], "Drag", 0.738)
  soft(I[81], "Enabled", true)
  soft(I[81], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[81], "LightEmission", 1)
  soft(I[81], "LightInfluence", 0)
  soft(I[81], "Rate", 0)
  soft(I[81], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[81], "Speed", NumberRange.new(16.5265, 47.5135))
  soft(I[81], "SpreadAngle", Vector2.new(65, 65))
  I[81].Texture = tex(assets, "sim:glow_soft")
  I[81].Rate = 0
  I[81].Parent = I[79]
  I[82] = Instance.new("Part"); I[82].Name = "Floor"
  I[82]:SetAttribute("SimPath", "Floor")
  soft(I[82], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[82], "Size", Vector3.new(5.76, 0.1, 5.76))
  soft(I[82], "Transparency", 1)
  I[82].Anchored = true; I[82].CanCollide = false; I[82].CanQuery = false; I[82].CanTouch = false; I[82].CastShadow = false
  I[82].Parent = folder
  I[83] = Instance.new("Attachment"); I[83].Name = "A"
  I[83]:SetAttribute("SimPath", "Floor.A")
  soft(I[83], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[83].Parent = I[82]
  I[84] = Instance.new("ParticleEmitter"); I[84].Name = "Ring0"
  I[84]:SetAttribute("SimPath", "Floor.A.Ring0")
  soft(I[84], "Brightness", 5)
  soft(I[84], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[84], "Enabled", true)
  soft(I[84], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[84], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[84], "FlipbookBlendFrames", false)
  soft(I[84], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[84], "LightEmission", 0.2)
  soft(I[84], "LightInfluence", 0)
  soft(I[84], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[84], "Rate", 0)
  soft(I[84], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.8, 0), NumberSequenceKeypoint.new(1, 24, 0)}))
  soft(I[84], "Speed", NumberRange.new(0.0074, 0.0074))
  I[84].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[84], "ZOffset", 0.3)
  I[84].Rate = 0
  I[84].Parent = I[83]
  I[85] = Instance.new("ParticleEmitter"); I[85].Name = "Ring1"
  I[85]:SetAttribute("SimPath", "Floor.A.Ring1")
  soft(I[85], "Brightness", 5)
  soft(I[85], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[85], "Enabled", true)
  soft(I[85], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[85], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[85], "FlipbookBlendFrames", false)
  soft(I[85], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[85], "LightEmission", 0.2)
  soft(I[85], "LightInfluence", 0)
  soft(I[85], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[85], "Rate", 0)
  soft(I[85], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.8, 0), NumberSequenceKeypoint.new(1, 18.72, 0)}))
  soft(I[85], "Speed", NumberRange.new(0.0074, 0.0074))
  I[85].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[85], "ZOffset", 0.25)
  I[85].Rate = 0
  I[85].Parent = I[83]
  I[86] = Instance.new("ParticleEmitter"); I[86].Name = "Ring2"
  I[86]:SetAttribute("SimPath", "Floor.A.Ring2")
  soft(I[86], "Brightness", 5)
  soft(I[86], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[86], "Enabled", true)
  soft(I[86], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[86], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[86], "FlipbookBlendFrames", false)
  soft(I[86], "Lifetime", NumberRange.new(0.93, 0.93))
  soft(I[86], "LightEmission", 0.2)
  soft(I[86], "LightInfluence", 0)
  soft(I[86], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[86], "Rate", 0)
  soft(I[86], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.8, 0), NumberSequenceKeypoint.new(1, 13.44, 0)}))
  soft(I[86], "Speed", NumberRange.new(0.0074, 0.0074))
  I[86].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[86], "ZOffset", 0.2)
  I[86].Rate = 0
  I[86].Parent = I[83]
  I[87] = Instance.new("ParticleEmitter"); I[87].Name = "Race"
  I[87]:SetAttribute("SimPath", "Floor.Race")
  soft(I[87], "Brightness", 4)
  soft(I[87], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[87], "Drag", 3.689)
  soft(I[87], "Enabled", true)
  soft(I[87], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[87], "LightEmission", 0.6)
  soft(I[87], "LightInfluence", 0)
  soft(I[87], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[87], "Rate", 0)
  soft(I[87], "Rotation", NumberRange.new(90, 90))
  soft(I[87], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[87], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[87], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.072, 1.152), NumberSequenceKeypoint.new(0.5, 2.304, 0.768), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[87], "Speed", NumberRange.new(42.4966, 93.4925))
  soft(I[87], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[87].Texture = tex(assets, "sim:spark_needle")
  I[87].Rate = 0
  I[87].Parent = I[82]
  I[88] = Instance.new("Part"); I[88].Name = "FloorDust"
  I[88]:SetAttribute("SimPath", "FloorDust")
  soft(I[88], "CFrame", CFrame.new(0, 3.42, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[88], "Size", Vector3.new(7.68, 0.5, 7.68))
  soft(I[88], "Transparency", 1)
  I[88].Anchored = true; I[88].CanCollide = false; I[88].CanQuery = false; I[88].CanTouch = false; I[88].CastShadow = false
  I[88].Parent = folder
  I[89] = Instance.new("ParticleEmitter"); I[89].Name = "Puffs"
  I[89]:SetAttribute("SimPath", "FloorDust.Puffs")
  soft(I[89], "Brightness", 4)
  soft(I[89], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[89], "Drag", 2.213)
  soft(I[89], "Enabled", true)
  soft(I[89], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[89], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[89], "FlipbookBlendFrames", false)
  soft(I[89], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[89], "LightInfluence", 0.2)
  soft(I[89], "Rate", 0)
  soft(I[89], "Rotation", NumberRange.new(0, 360))
  soft(I[89], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[89], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[89], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.344, 0.384), NumberSequenceKeypoint.new(1, 3.648, 0.768)}))
  soft(I[89], "Speed", NumberRange.new(19.8317, 39.6635))
  I[89].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[89], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[89].Rate = 0
  I[89].Parent = I[88]
  I[90] = meshPart(assets, "sim:dome"); I[90].Name = "FloorDome"
  I[90]:SetAttribute("SimPath", "FloorDome")
  soft(I[90], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[90], "Size", Vector3.new(2, 1, 2))
  soft(I[90], "Color", Color3.new(1, 1, 1))
  soft(I[90], "Material", Enum.Material.SmoothPlastic)
  soft(I[90], "Transparency", 1)
  pcall(function() I[90].DoubleSided = true end)
  I[90].Anchored = true; I[90].CanCollide = false; I[90].CanQuery = false; I[90].CanTouch = false; I[90].CastShadow = false
  I[90].Parent = folder
  I[91] = Instance.new("SurfaceAppearance"); I[91].Name = "Look"
  I[91]:SetAttribute("SimPath", "FloorDome.Look")
  soft(I[91], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[91], "Color", Color3.new(1, 0.62, 0.12))
  I[91].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[91], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[91], "EmissiveStrength", 2.5)
  soft(I[91], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[91].Parent = I[90]
  I[92] = meshPart(assets, "sim:dome"); I[92].Name = "FloorShell"
  I[92]:SetAttribute("SimPath", "FloorShell")
  soft(I[92], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[92], "Size", Vector3.new(2, 1, 2))
  soft(I[92], "Color", Color3.new(0.75, 0.2, 0.01))
  soft(I[92], "Material", Enum.Material.Neon)
  soft(I[92], "Transparency", 1)
  pcall(function() I[92].DoubleSided = true end)
  I[92].Anchored = true; I[92].CanCollide = false; I[92].CanQuery = false; I[92].CanTouch = false; I[92].CastShadow = false
  I[92].Parent = folder
  I[93] = meshPart(assets, "sim:plane"); I[93].Name = "ScarCrack0"
  I[93]:SetAttribute("SimPath", "ScarCrack0")
  soft(I[93], "CFrame", CFrame.new(0, 0.24, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[93], "Size", Vector3.new(8, 0.05, 8))
  soft(I[93], "Color", Color3.new(1, 1, 1))
  soft(I[93], "Material", Enum.Material.SmoothPlastic)
  soft(I[93], "Transparency", 1)
  pcall(function() I[93].DoubleSided = true end)
  I[93].Anchored = true; I[93].CanCollide = false; I[93].CanQuery = false; I[93].CanTouch = false; I[93].CastShadow = false
  I[93].Parent = folder
  I[94] = Instance.new("SurfaceAppearance"); I[94].Name = "Look"
  I[94]:SetAttribute("SimPath", "ScarCrack0.Look")
  soft(I[94], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[94], "Color", Color3.new(1, 0.33, 0.03))
  I[94].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[94], tex(assets, "sim:crack_glow__em"))
  soft(I[94], "EmissiveStrength", 3.5)
  soft(I[94], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[94].Parent = I[93]
  I[95] = meshPart(assets, "sim:plane"); I[95].Name = "ScarCrack1"
  I[95]:SetAttribute("SimPath", "ScarCrack1")
  soft(I[95], "CFrame", CFrame.new(0, 0.26, 0, 0.225, 0, 0.9744, 0, 1, 0, -0.9744, 0, 0.225))
  soft(I[95], "Size", Vector3.new(5.76, 0.05, 5.76))
  soft(I[95], "Color", Color3.new(1, 1, 1))
  soft(I[95], "Material", Enum.Material.SmoothPlastic)
  soft(I[95], "Transparency", 1)
  pcall(function() I[95].DoubleSided = true end)
  I[95].Anchored = true; I[95].CanCollide = false; I[95].CanQuery = false; I[95].CanTouch = false; I[95].CastShadow = false
  I[95].Parent = folder
  I[96] = Instance.new("SurfaceAppearance"); I[96].Name = "Look"
  I[96]:SetAttribute("SimPath", "ScarCrack1.Look")
  soft(I[96], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[96], "Color", Color3.new(1, 0.33, 0.03))
  I[96].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[96], tex(assets, "sim:crack_glow__em"))
  soft(I[96], "EmissiveStrength", 3.5)
  soft(I[96], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[96].Parent = I[95]
  I[97] = meshPart(assets, "sim:plane"); I[97].Name = "ScarCrack2"
  I[97]:SetAttribute("SimPath", "ScarCrack2")
  soft(I[97], "CFrame", CFrame.new(0, 0.28, 0, -0.8988, 0, 0.4384, 0, 1, 0, -0.4384, 0, -0.8988))
  soft(I[97], "Size", Vector3.new(4, 0.05, 4))
  soft(I[97], "Color", Color3.new(1, 1, 1))
  soft(I[97], "Material", Enum.Material.SmoothPlastic)
  soft(I[97], "Transparency", 1)
  pcall(function() I[97].DoubleSided = true end)
  I[97].Anchored = true; I[97].CanCollide = false; I[97].CanQuery = false; I[97].CanTouch = false; I[97].CastShadow = false
  I[97].Parent = folder
  I[98] = Instance.new("SurfaceAppearance"); I[98].Name = "Look"
  I[98]:SetAttribute("SimPath", "ScarCrack2.Look")
  soft(I[98], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[98], "Color", Color3.new(1, 0.62, 0.12))
  I[98].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[98], tex(assets, "sim:crack_glow__em"))
  soft(I[98], "EmissiveStrength", 4)
  soft(I[98], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[98].Parent = I[97]
  I[99] = meshPart(assets, "sim:plane"); I[99].Name = "ScarCrack3"
  I[99]:SetAttribute("SimPath", "ScarCrack3")
  soft(I[99], "CFrame", CFrame.new(0, 0.31, 0, -0.6293, 0, -0.7771, 0, 1, 0, 0.7771, 0, -0.6293))
  soft(I[99], "Size", Vector3.new(7.6, 0.05, 7.6))
  soft(I[99], "Color", Color3.new(1, 1, 1))
  soft(I[99], "Material", Enum.Material.SmoothPlastic)
  soft(I[99], "Transparency", 1)
  pcall(function() I[99].DoubleSided = true end)
  I[99].Anchored = true; I[99].CanCollide = false; I[99].CanQuery = false; I[99].CanTouch = false; I[99].CastShadow = false
  I[99].Parent = folder
  I[100] = Instance.new("SurfaceAppearance"); I[100].Name = "Look"
  I[100]:SetAttribute("SimPath", "ScarCrack3.Look")
  soft(I[100], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[100], "Color", Color3.new(1, 0.33, 0.03))
  I[100].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[100], tex(assets, "sim:glow_falloff__em"))
  soft(I[100], "EmissiveStrength", 1.6)
  soft(I[100], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[100].Parent = I[99]
  I[101] = meshPart(assets, "sim:crater_rim"); I[101].Name = "ScarRim"
  I[101]:SetAttribute("SimPath", "ScarRim")
  soft(I[101], "CFrame", CFrame.new(0.0364, 0, -0.0396, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907))
  soft(I[101], "Size", Vector3.new(6.5917, 0.05, 6.8479))
  soft(I[101], "Color", Color3.new(1, 1, 1))
  soft(I[101], "Material", Enum.Material.SmoothPlastic)
  soft(I[101], "Transparency", 1)
  pcall(function() I[101].DoubleSided = true end)
  I[101].Anchored = true; I[101].CanCollide = false; I[101].CanQuery = false; I[101].CanTouch = false; I[101].CastShadow = false
  I[101].Parent = folder
  I[102] = Instance.new("SurfaceAppearance"); I[102].Name = "Look"
  I[102]:SetAttribute("SimPath", "ScarRim.Look")
  soft(I[102], "Color", Color3.new(0.5, 0.44, 0.4))
  I[102].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[102], tex(assets, "sim:stone_cel__em"))
  soft(I[102], "EmissiveStrength", 0.3)
  soft(I[102], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[102].Parent = I[101]
  I[103] = meshPart(assets, "sim:rock_4"); I[103].Name = "ScarChip0"
  I[103]:SetAttribute("SimPath", "ScarChip0")
  soft(I[103], "CFrame", CFrame.new(-0.4762, 1.0376, -0.414, -0.8149, 0, 0.5797, 0.2353, 0.9139, 0.3307, -0.5298, 0.4059, -0.7447))
  soft(I[103], "Size", Vector3.new(0.9861, 0.851, 0.8119))
  soft(I[103], "Color", Color3.new(1, 1, 1))
  soft(I[103], "Material", Enum.Material.SmoothPlastic)
  soft(I[103], "Transparency", 1)
  pcall(function() I[103].DoubleSided = true end)
  I[103].Anchored = true; I[103].CanCollide = false; I[103].CanQuery = false; I[103].CanTouch = false; I[103].CastShadow = false
  I[103].Parent = folder
  I[104] = Instance.new("SurfaceAppearance"); I[104].Name = "Look"
  I[104]:SetAttribute("SimPath", "ScarChip0.Look")
  soft(I[104], "Color", Color3.new(0.5397, 0.462, 0.4165))
  I[104].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[104], tex(assets, "sim:stone_cel__em"))
  soft(I[104], "EmissiveStrength", 0.25)
  soft(I[104], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[104].Parent = I[103]
  I[105] = Instance.new("ParticleEmitter"); I[105].Name = "Tail"
  I[105]:SetAttribute("SimPath", "ScarChip0.Tail")
  soft(I[105], "Brightness", 8)
  soft(I[105], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[105], "Enabled", true)
  soft(I[105], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[105], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[105], "FlipbookBlendFrames", false)
  soft(I[105], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[105], "LightEmission", 0.3)
  soft(I[105], "LightInfluence", 0)
  soft(I[105], "Rate", 0)
  soft(I[105], "Rotation", NumberRange.new(0, 360))
  soft(I[105], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8667, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[105], "Speed", NumberRange.new(0, 0))
  I[105].Texture = tex(assets, "sim:fire_cel_4x4")
  I[105].Rate = 0
  I[105].Parent = I[103]
  I[106] = meshPart(assets, "sim:rock_0"); I[106].Name = "ScarChip1"
  I[106]:SetAttribute("SimPath", "ScarChip1")
  soft(I[106], "CFrame", CFrame.new(0.3605, 0.9161, -0.2282, -0.1135, 0, -0.9935, 0.7112, -0.6983, -0.0813, -0.6938, -0.7158, 0.0793))
  soft(I[106], "Size", Vector3.new(2.0042, 1.5854, 1.8799))
  soft(I[106], "Color", Color3.new(1, 1, 1))
  soft(I[106], "Material", Enum.Material.SmoothPlastic)
  soft(I[106], "Transparency", 1)
  pcall(function() I[106].DoubleSided = true end)
  I[106].Anchored = true; I[106].CanCollide = false; I[106].CanQuery = false; I[106].CanTouch = false; I[106].CastShadow = false
  I[106].Parent = folder
  I[107] = Instance.new("SurfaceAppearance"); I[107].Name = "Look"
  I[107]:SetAttribute("SimPath", "ScarChip1.Look")
  soft(I[107], "Color", Color3.new(0.5318, 0.4708, 0.3487))
  I[107].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[107], tex(assets, "sim:stone_cel__em"))
  soft(I[107], "EmissiveStrength", 0.25)
  soft(I[107], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[107].Parent = I[106]
  I[108] = meshPart(assets, "sim:rock_1"); I[108].Name = "ScarChip2"
  I[108]:SetAttribute("SimPath", "ScarChip2")
  soft(I[108], "CFrame", CFrame.new(-0.2397, 1.3453, 0.0868, 0.5778, 0, -0.8162, 0.55, 0.7389, 0.3894, 0.603, -0.6739, 0.4269))
  soft(I[108], "Size", Vector3.new(1.8731, 0.9078, 1.1473))
  soft(I[108], "Color", Color3.new(1, 1, 1))
  soft(I[108], "Material", Enum.Material.SmoothPlastic)
  soft(I[108], "Transparency", 1)
  pcall(function() I[108].DoubleSided = true end)
  I[108].Anchored = true; I[108].CanCollide = false; I[108].CanQuery = false; I[108].CanTouch = false; I[108].CastShadow = false
  I[108].Parent = folder
  I[109] = Instance.new("SurfaceAppearance"); I[109].Name = "Look"
  I[109]:SetAttribute("SimPath", "ScarChip2.Look")
  soft(I[109], "Color", Color3.new(0.4885, 0.4195, 0.3999))
  I[109].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[109], tex(assets, "sim:stone_cel__em"))
  soft(I[109], "EmissiveStrength", 0.25)
  soft(I[109], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[109].Parent = I[108]
  I[110] = Instance.new("ParticleEmitter"); I[110].Name = "Tail"
  I[110]:SetAttribute("SimPath", "ScarChip2.Tail")
  soft(I[110], "Brightness", 8)
  soft(I[110], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[110], "Enabled", true)
  soft(I[110], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[110], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[110], "FlipbookBlendFrames", false)
  soft(I[110], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[110], "LightEmission", 0.3)
  soft(I[110], "LightInfluence", 0)
  soft(I[110], "Rate", 0)
  soft(I[110], "Rotation", NumberRange.new(0, 360))
  soft(I[110], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8667, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[110], "Speed", NumberRange.new(0, 0))
  I[110].Texture = tex(assets, "sim:fire_cel_4x4")
  I[110].Rate = 0
  I[110].Parent = I[108]
  I[111] = meshPart(assets, "sim:rock_2"); I[111].Name = "ScarChip3"
  I[111]:SetAttribute("SimPath", "ScarChip3")
  soft(I[111], "CFrame", CFrame.new(-0.0345, 1.0057, 0.5967, -0.8536, 0, 0.5209, 0.4908, 0.3353, 0.8042, -0.1747, 0.9421, -0.2863))
  soft(I[111], "Size", Vector3.new(1.2184, 1.5651, 1.7217))
  soft(I[111], "Color", Color3.new(1, 1, 1))
  soft(I[111], "Material", Enum.Material.SmoothPlastic)
  soft(I[111], "Transparency", 1)
  pcall(function() I[111].DoubleSided = true end)
  I[111].Anchored = true; I[111].CanCollide = false; I[111].CanQuery = false; I[111].CanTouch = false; I[111].CastShadow = false
  I[111].Parent = folder
  I[112] = Instance.new("SurfaceAppearance"); I[112].Name = "Look"
  I[112]:SetAttribute("SimPath", "ScarChip3.Look")
  soft(I[112], "Color", Color3.new(0.4503, 0.4436, 0.3676))
  I[112].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[112], tex(assets, "sim:stone_cel__em"))
  soft(I[112], "EmissiveStrength", 0.25)
  soft(I[112], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[112].Parent = I[111]
  I[113] = meshPart(assets, "sim:rock_3"); I[113].Name = "ScarChip4"
  I[113]:SetAttribute("SimPath", "ScarChip4")
  soft(I[113], "CFrame", CFrame.new(0.1385, 0.9425, -0.2027, -0.967, 0, 0.2547, 0.2287, 0.4397, 0.8685, -0.112, 0.8981, -0.4252))
  soft(I[113], "Size", Vector3.new(2.5062, 0.8511, 2.2859))
  soft(I[113], "Color", Color3.new(1, 1, 1))
  soft(I[113], "Material", Enum.Material.SmoothPlastic)
  soft(I[113], "Transparency", 1)
  pcall(function() I[113].DoubleSided = true end)
  I[113].Anchored = true; I[113].CanCollide = false; I[113].CanQuery = false; I[113].CanTouch = false; I[113].CastShadow = false
  I[113].Parent = folder
  I[114] = Instance.new("SurfaceAppearance"); I[114].Name = "Look"
  I[114]:SetAttribute("SimPath", "ScarChip4.Look")
  soft(I[114], "Color", Color3.new(0.4304, 0.4507, 0.4296))
  I[114].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[114], tex(assets, "sim:stone_cel__em"))
  soft(I[114], "EmissiveStrength", 0.25)
  soft(I[114], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[114].Parent = I[113]
  I[115] = Instance.new("ParticleEmitter"); I[115].Name = "Tail"
  I[115]:SetAttribute("SimPath", "ScarChip4.Tail")
  soft(I[115], "Brightness", 8)
  soft(I[115], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[115], "Enabled", true)
  soft(I[115], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[115], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[115], "FlipbookBlendFrames", false)
  soft(I[115], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[115], "LightEmission", 0.3)
  soft(I[115], "LightInfluence", 0)
  soft(I[115], "Rate", 0)
  soft(I[115], "Rotation", NumberRange.new(0, 360))
  soft(I[115], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8667, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[115], "Speed", NumberRange.new(0, 0))
  I[115].Texture = tex(assets, "sim:fire_cel_4x4")
  I[115].Rate = 0
  I[115].Parent = I[113]
  I[116] = meshPart(assets, "sim:rock_4"); I[116].Name = "ScarChip5"
  I[116]:SetAttribute("SimPath", "ScarChip5")
  soft(I[116], "CFrame", CFrame.new(0.1446, 1.2908, -0.2479, -0.939, 0, 0.3438, 0.3208, 0.3598, 0.8761, -0.1237, 0.933, -0.3379))
  soft(I[116], "Size", Vector3.new(1.8373, 1.5856, 1.5127))
  soft(I[116], "Color", Color3.new(1, 1, 1))
  soft(I[116], "Material", Enum.Material.SmoothPlastic)
  soft(I[116], "Transparency", 1)
  pcall(function() I[116].DoubleSided = true end)
  I[116].Anchored = true; I[116].CanCollide = false; I[116].CanQuery = false; I[116].CanTouch = false; I[116].CastShadow = false
  I[116].Parent = folder
  I[117] = Instance.new("SurfaceAppearance"); I[117].Name = "Look"
  I[117]:SetAttribute("SimPath", "ScarChip5.Look")
  soft(I[117], "Color", Color3.new(0.4421, 0.416, 0.4362))
  I[117].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[117], tex(assets, "sim:stone_cel__em"))
  soft(I[117], "EmissiveStrength", 0.25)
  soft(I[117], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[117].Parent = I[116]
  I[118] = meshPart(assets, "sim:rock_0"); I[118].Name = "ScarChip6"
  I[118]:SetAttribute("SimPath", "ScarChip6")
  soft(I[118], "CFrame", CFrame.new(-0.0913, 0.9248, -0.5288, 0.4891, 0, 0.8723, 0.2969, 0.9403, -0.1664, -0.8202, 0.3403, 0.4599))
  soft(I[118], "Size", Vector3.new(2.2567, 1.7851, 2.1167))
  soft(I[118], "Color", Color3.new(1, 1, 1))
  soft(I[118], "Material", Enum.Material.SmoothPlastic)
  soft(I[118], "Transparency", 1)
  pcall(function() I[118].DoubleSided = true end)
  I[118].Anchored = true; I[118].CanCollide = false; I[118].CanQuery = false; I[118].CanTouch = false; I[118].CastShadow = false
  I[118].Parent = folder
  I[119] = Instance.new("SurfaceAppearance"); I[119].Name = "Look"
  I[119]:SetAttribute("SimPath", "ScarChip6.Look")
  soft(I[119], "Color", Color3.new(0.5096, 0.3905, 0.3441))
  I[119].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[119], tex(assets, "sim:stone_cel__em"))
  soft(I[119], "EmissiveStrength", 0.25)
  soft(I[119], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[119].Parent = I[118]
  I[120] = Instance.new("ParticleEmitter"); I[120].Name = "Tail"
  I[120]:SetAttribute("SimPath", "ScarChip6.Tail")
  soft(I[120], "Brightness", 8)
  soft(I[120], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[120], "Enabled", true)
  soft(I[120], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[120], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[120], "FlipbookBlendFrames", false)
  soft(I[120], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[120], "LightEmission", 0.3)
  soft(I[120], "LightInfluence", 0)
  soft(I[120], "Rate", 0)
  soft(I[120], "Rotation", NumberRange.new(0, 360))
  soft(I[120], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8667, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[120], "Speed", NumberRange.new(0, 0))
  I[120].Texture = tex(assets, "sim:fire_cel_4x4")
  I[120].Rate = 0
  I[120].Parent = I[118]
  I[121] = meshPart(assets, "sim:rock_1"); I[121].Name = "ScarChip7"
  I[121]:SetAttribute("SimPath", "ScarChip7")
  soft(I[121], "CFrame", CFrame.new(-0.3098, 1.0464, -0.5558, 0.0089, 0, 1, 0.475, -0.88, -0.0042, 0.8799, 0.475, -0.0078))
  soft(I[121], "Size", Vector3.new(1.7573, 0.8517, 1.0765))
  soft(I[121], "Color", Color3.new(1, 1, 1))
  soft(I[121], "Material", Enum.Material.SmoothPlastic)
  soft(I[121], "Transparency", 1)
  pcall(function() I[121].DoubleSided = true end)
  I[121].Anchored = true; I[121].CanCollide = false; I[121].CanQuery = false; I[121].CanTouch = false; I[121].CastShadow = false
  I[121].Parent = folder
  I[122] = Instance.new("SurfaceAppearance"); I[122].Name = "Look"
  I[122]:SetAttribute("SimPath", "ScarChip7.Look")
  soft(I[122], "Color", Color3.new(0.5362, 0.4654, 0.3899))
  I[122].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[122], tex(assets, "sim:stone_cel__em"))
  soft(I[122], "EmissiveStrength", 0.25)
  soft(I[122], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[122].Parent = I[121]
  I[123] = meshPart(assets, "sim:rock_2"); I[123].Name = "ScarChip8"
  I[123]:SetAttribute("SimPath", "ScarChip8")
  soft(I[123], "CFrame", CFrame.new(0.0784, 1.3943, -0.1164, -0.5674, 0, -0.8234, 0.48, 0.8125, -0.3308, 0.6691, -0.5829, -0.461))
  soft(I[123], "Size", Vector3.new(1.6471, 2.1159, 2.3276))
  soft(I[123], "Color", Color3.new(1, 1, 1))
  soft(I[123], "Material", Enum.Material.SmoothPlastic)
  soft(I[123], "Transparency", 1)
  pcall(function() I[123].DoubleSided = true end)
  I[123].Anchored = true; I[123].CanCollide = false; I[123].CanQuery = false; I[123].CanTouch = false; I[123].CastShadow = false
  I[123].Parent = folder
  I[124] = Instance.new("SurfaceAppearance"); I[124].Name = "Look"
  I[124]:SetAttribute("SimPath", "ScarChip8.Look")
  soft(I[124], "Color", Color3.new(0.5239, 0.4559, 0.3894))
  I[124].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[124], tex(assets, "sim:stone_cel__em"))
  soft(I[124], "EmissiveStrength", 0.25)
  soft(I[124], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[124].Parent = I[123]
  I[125] = Instance.new("ParticleEmitter"); I[125].Name = "Tail"
  I[125]:SetAttribute("SimPath", "ScarChip8.Tail")
  soft(I[125], "Brightness", 8)
  soft(I[125], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[125], "Enabled", true)
  soft(I[125], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[125], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[125], "FlipbookBlendFrames", false)
  soft(I[125], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[125], "LightEmission", 0.3)
  soft(I[125], "LightInfluence", 0)
  soft(I[125], "Rate", 0)
  soft(I[125], "Rotation", NumberRange.new(0, 360))
  soft(I[125], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8667, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[125], "Speed", NumberRange.new(0, 0))
  I[125].Texture = tex(assets, "sim:fire_cel_4x4")
  I[125].Rate = 0
  I[125].Parent = I[123]
  I[126] = meshPart(assets, "sim:rock_3"); I[126].Name = "ScarChip9"
  I[126]:SetAttribute("SimPath", "ScarChip9")
  soft(I[126], "CFrame", CFrame.new(0.3778, 1.1168, 0.1857, -0.1147, 0, 0.9934, -0.9141, -0.3916, -0.1056, 0.389, -0.9201, 0.0449))
  soft(I[126], "Size", Vector3.new(2.2782, 0.7736, 2.0779))
  soft(I[126], "Color", Color3.new(1, 1, 1))
  soft(I[126], "Material", Enum.Material.SmoothPlastic)
  soft(I[126], "Transparency", 1)
  pcall(function() I[126].DoubleSided = true end)
  I[126].Anchored = true; I[126].CanCollide = false; I[126].CanQuery = false; I[126].CanTouch = false; I[126].CastShadow = false
  I[126].Parent = folder
  I[127] = Instance.new("SurfaceAppearance"); I[127].Name = "Look"
  I[127]:SetAttribute("SimPath", "ScarChip9.Look")
  soft(I[127], "Color", Color3.new(0.5403, 0.4792, 0.3474))
  I[127].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[127], tex(assets, "sim:stone_cel__em"))
  soft(I[127], "EmissiveStrength", 0.25)
  soft(I[127], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[127].Parent = I[126]
  I[128] = meshPart(assets, "sim:rock_4"); I[128].Name = "ScarChip10"
  I[128]:SetAttribute("SimPath", "ScarChip10")
  soft(I[128], "CFrame", CFrame.new(-0.3993, 1.1811, 0.083, 0.898, 0, -0.44, 0.4399, -0.022, 0.8978, -0.0097, -0.9998, -0.0198))
  soft(I[128], "Size", Vector3.new(0.7748, 0.6687, 0.6379))
  soft(I[128], "Color", Color3.new(1, 1, 1))
  soft(I[128], "Material", Enum.Material.SmoothPlastic)
  soft(I[128], "Transparency", 1)
  pcall(function() I[128].DoubleSided = true end)
  I[128].Anchored = true; I[128].CanCollide = false; I[128].CanQuery = false; I[128].CanTouch = false; I[128].CastShadow = false
  I[128].Parent = folder
  I[129] = Instance.new("SurfaceAppearance"); I[129].Name = "Look"
  I[129]:SetAttribute("SimPath", "ScarChip10.Look")
  soft(I[129], "Color", Color3.new(0.4523, 0.3744, 0.4322))
  I[129].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[129], tex(assets, "sim:stone_cel__em"))
  soft(I[129], "EmissiveStrength", 0.25)
  soft(I[129], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[129].Parent = I[128]
  I[130] = Instance.new("ParticleEmitter"); I[130].Name = "Tail"
  I[130]:SetAttribute("SimPath", "ScarChip10.Tail")
  soft(I[130], "Brightness", 8)
  soft(I[130], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[130], "Enabled", true)
  soft(I[130], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[130], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[130], "FlipbookBlendFrames", false)
  soft(I[130], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[130], "LightEmission", 0.3)
  soft(I[130], "LightInfluence", 0)
  soft(I[130], "Rate", 0)
  soft(I[130], "Rotation", NumberRange.new(0, 360))
  soft(I[130], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8667, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[130], "Speed", NumberRange.new(0, 0))
  I[130].Texture = tex(assets, "sim:fire_cel_4x4")
  I[130].Rate = 0
  I[130].Parent = I[128]
  I[131] = meshPart(assets, "sim:rock_0"); I[131].Name = "ScarChip11"
  I[131]:SetAttribute("SimPath", "ScarChip11")
  soft(I[131], "CFrame", CFrame.new(0.2058, 0.9984, 0.4701, -0.984, 0, 0.1781, -0.1761, 0.1476, -0.9732, -0.0263, -0.9891, -0.1452))
  soft(I[131], "Size", Vector3.new(1.1319, 0.8953, 1.0617))
  soft(I[131], "Color", Color3.new(1, 1, 1))
  soft(I[131], "Material", Enum.Material.SmoothPlastic)
  soft(I[131], "Transparency", 1)
  pcall(function() I[131].DoubleSided = true end)
  I[131].Anchored = true; I[131].CanCollide = false; I[131].CanQuery = false; I[131].CanTouch = false; I[131].CastShadow = false
  I[131].Parent = folder
  I[132] = Instance.new("SurfaceAppearance"); I[132].Name = "Look"
  I[132]:SetAttribute("SimPath", "ScarChip11.Look")
  soft(I[132], "Color", Color3.new(0.4908, 0.3769, 0.3434))
  I[132].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[132], tex(assets, "sim:stone_cel__em"))
  soft(I[132], "EmissiveStrength", 0.25)
  soft(I[132], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[132].Parent = I[131]
  I[133] = meshPart(assets, "sim:rock_1"); I[133].Name = "ScarChip12"
  I[133]:SetAttribute("SimPath", "ScarChip12")
  soft(I[133], "CFrame", CFrame.new(0.4052, 1.2965, -0.4978, -0.7339, 0, 0.6792, -0.1828, -0.9631, -0.1976, 0.6542, -0.2692, 0.7068))
  soft(I[133], "Size", Vector3.new(0.9836, 0.4767, 0.6025))
  soft(I[133], "Color", Color3.new(1, 1, 1))
  soft(I[133], "Material", Enum.Material.SmoothPlastic)
  soft(I[133], "Transparency", 1)
  pcall(function() I[133].DoubleSided = true end)
  I[133].Anchored = true; I[133].CanCollide = false; I[133].CanQuery = false; I[133].CanTouch = false; I[133].CastShadow = false
  I[133].Parent = folder
  I[134] = Instance.new("SurfaceAppearance"); I[134].Name = "Look"
  I[134]:SetAttribute("SimPath", "ScarChip12.Look")
  soft(I[134], "Color", Color3.new(0.5234, 0.4082, 0.3634))
  I[134].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[134], tex(assets, "sim:stone_cel__em"))
  soft(I[134], "EmissiveStrength", 0.25)
  soft(I[134], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[134].Parent = I[133]
  I[135] = Instance.new("ParticleEmitter"); I[135].Name = "Tail"
  I[135]:SetAttribute("SimPath", "ScarChip12.Tail")
  soft(I[135], "Brightness", 8)
  soft(I[135], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[135], "Enabled", true)
  soft(I[135], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[135], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[135], "FlipbookBlendFrames", false)
  soft(I[135], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[135], "LightEmission", 0.3)
  soft(I[135], "LightInfluence", 0)
  soft(I[135], "Rate", 0)
  soft(I[135], "Rotation", NumberRange.new(0, 360))
  soft(I[135], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8667, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[135], "Speed", NumberRange.new(0, 0))
  I[135].Texture = tex(assets, "sim:fire_cel_4x4")
  I[135].Rate = 0
  I[135].Parent = I[133]
  I[136] = meshPart(assets, "sim:rock_2"); I[136].Name = "ScarChip13"
  I[136]:SetAttribute("SimPath", "ScarChip13")
  soft(I[136], "CFrame", CFrame.new(0.3319, 0.8402, 0.4576, -0.3228, 0, 0.9465, 0.8922, 0.3337, 0.3043, -0.3158, 0.9427, -0.1077))
  soft(I[136], "Size", Vector3.new(1.5707, 2.0176, 2.2195))
  soft(I[136], "Color", Color3.new(1, 1, 1))
  soft(I[136], "Material", Enum.Material.SmoothPlastic)
  soft(I[136], "Transparency", 1)
  pcall(function() I[136].DoubleSided = true end)
  I[136].Anchored = true; I[136].CanCollide = false; I[136].CanQuery = false; I[136].CanTouch = false; I[136].CastShadow = false
  I[136].Parent = folder
  I[137] = Instance.new("SurfaceAppearance"); I[137].Name = "Look"
  I[137]:SetAttribute("SimPath", "ScarChip13.Look")
  soft(I[137], "Color", Color3.new(0.5296, 0.4205, 0.4198))
  I[137].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[137], tex(assets, "sim:stone_cel__em"))
  soft(I[137], "EmissiveStrength", 0.25)
  soft(I[137], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[137].Parent = I[136]
  I[138] = meshPart(assets, "sim:rock_3"); I[138].Name = "ScarChip14"
  I[138]:SetAttribute("SimPath", "ScarChip14")
  soft(I[138], "CFrame", CFrame.new(-0.5933, 0.9871, 0.0539, -0.2145, 0, -0.9767, -0.0827, -0.9964, 0.0182, -0.9732, 0.0847, 0.2138))
  soft(I[138], "Size", Vector3.new(2.4046, 0.8166, 2.1932))
  soft(I[138], "Color", Color3.new(1, 1, 1))
  soft(I[138], "Material", Enum.Material.SmoothPlastic)
  soft(I[138], "Transparency", 1)
  pcall(function() I[138].DoubleSided = true end)
  I[138].Anchored = true; I[138].CanCollide = false; I[138].CanQuery = false; I[138].CanTouch = false; I[138].CastShadow = false
  I[138].Parent = folder
  I[139] = Instance.new("SurfaceAppearance"); I[139].Name = "Look"
  I[139]:SetAttribute("SimPath", "ScarChip14.Look")
  soft(I[139], "Color", Color3.new(0.4855, 0.3823, 0.3645))
  I[139].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[139], tex(assets, "sim:stone_cel__em"))
  soft(I[139], "EmissiveStrength", 0.25)
  soft(I[139], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[139].Parent = I[138]
  I[140] = Instance.new("ParticleEmitter"); I[140].Name = "Tail"
  I[140]:SetAttribute("SimPath", "ScarChip14.Tail")
  soft(I[140], "Brightness", 8)
  soft(I[140], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[140], "Enabled", true)
  soft(I[140], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[140], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[140], "FlipbookBlendFrames", false)
  soft(I[140], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[140], "LightEmission", 0.3)
  soft(I[140], "LightInfluence", 0)
  soft(I[140], "Rate", 0)
  soft(I[140], "Rotation", NumberRange.new(0, 360))
  soft(I[140], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8667, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[140], "Speed", NumberRange.new(0, 0))
  I[140].Texture = tex(assets, "sim:fire_cel_4x4")
  I[140].Rate = 0
  I[140].Parent = I[138]
  I[141] = meshPart(assets, "sim:rock_4"); I[141].Name = "ScarChip15"
  I[141]:SetAttribute("SimPath", "ScarChip15")
  soft(I[141], "CFrame", CFrame.new(-0.0396, 1.3468, -0.2332, 0.2295, 0, -0.9733, 0.7198, 0.6731, 0.1697, 0.6552, -0.7395, 0.1545))
  soft(I[141], "Size", Vector3.new(1.8006, 1.5539, 1.4825))
  soft(I[141], "Color", Color3.new(1, 1, 1))
  soft(I[141], "Material", Enum.Material.SmoothPlastic)
  soft(I[141], "Transparency", 1)
  pcall(function() I[141].DoubleSided = true end)
  I[141].Anchored = true; I[141].CanCollide = false; I[141].CanQuery = false; I[141].CanTouch = false; I[141].CastShadow = false
  I[141].Parent = folder
  I[142] = Instance.new("SurfaceAppearance"); I[142].Name = "Look"
  I[142]:SetAttribute("SimPath", "ScarChip15.Look")
  soft(I[142], "Color", Color3.new(0.5016, 0.4226, 0.3541))
  I[142].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[142], tex(assets, "sim:stone_cel__em"))
  soft(I[142], "EmissiveStrength", 0.25)
  soft(I[142], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[142].Parent = I[141]
  I[143] = meshPart(assets, "sim:rock_0"); I[143].Name = "ScarChip16"
  I[143]:SetAttribute("SimPath", "ScarChip16")
  soft(I[143], "CFrame", CFrame.new(-0.1536, 1.1456, -0.1795, 0.8325, 0, 0.5541, -0.3814, -0.7254, 0.573, 0.4019, -0.6883, -0.6039))
  soft(I[143], "Size", Vector3.new(2.1416, 1.694, 2.0088))
  soft(I[143], "Color", Color3.new(1, 1, 1))
  soft(I[143], "Material", Enum.Material.SmoothPlastic)
  soft(I[143], "Transparency", 1)
  pcall(function() I[143].DoubleSided = true end)
  I[143].Anchored = true; I[143].CanCollide = false; I[143].CanQuery = false; I[143].CanTouch = false; I[143].CastShadow = false
  I[143].Parent = folder
  I[144] = Instance.new("SurfaceAppearance"); I[144].Name = "Look"
  I[144]:SetAttribute("SimPath", "ScarChip16.Look")
  soft(I[144], "Color", Color3.new(0.4753, 0.477, 0.358))
  I[144].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[144], tex(assets, "sim:stone_cel__em"))
  soft(I[144], "EmissiveStrength", 0.25)
  soft(I[144], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[144].Parent = I[143]
  I[145] = Instance.new("ParticleEmitter"); I[145].Name = "Tail"
  I[145]:SetAttribute("SimPath", "ScarChip16.Tail")
  soft(I[145], "Brightness", 8)
  soft(I[145], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[145], "Enabled", true)
  soft(I[145], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[145], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[145], "FlipbookBlendFrames", false)
  soft(I[145], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[145], "LightEmission", 0.3)
  soft(I[145], "LightInfluence", 0)
  soft(I[145], "Rate", 0)
  soft(I[145], "Rotation", NumberRange.new(0, 360))
  soft(I[145], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8667, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[145], "Speed", NumberRange.new(0, 0))
  I[145].Texture = tex(assets, "sim:fire_cel_4x4")
  I[145].Rate = 0
  I[145].Parent = I[143]
  I[146] = meshPart(assets, "sim:rock_1"); I[146].Name = "ScarChip17"
  I[146]:SetAttribute("SimPath", "ScarChip17")
  soft(I[146], "CFrame", CFrame.new(0.544, 0.8951, 0.101, -0.8942, 0, -0.4476, -0.0134, -0.9996, 0.0267, -0.4474, 0.0299, 0.8938))
  soft(I[146], "Size", Vector3.new(2.303, 1.1161, 1.4107))
  soft(I[146], "Color", Color3.new(1, 1, 1))
  soft(I[146], "Material", Enum.Material.SmoothPlastic)
  soft(I[146], "Transparency", 1)
  pcall(function() I[146].DoubleSided = true end)
  I[146].Anchored = true; I[146].CanCollide = false; I[146].CanQuery = false; I[146].CanTouch = false; I[146].CastShadow = false
  I[146].Parent = folder
  I[147] = Instance.new("SurfaceAppearance"); I[147].Name = "Look"
  I[147]:SetAttribute("SimPath", "ScarChip17.Look")
  soft(I[147], "Color", Color3.new(0.5422, 0.4576, 0.4368))
  I[147].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[147], tex(assets, "sim:stone_cel__em"))
  soft(I[147], "EmissiveStrength", 0.25)
  soft(I[147], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[147].Parent = I[146]
  I[148] = meshPart(assets, "sim:rock_2"); I[148].Name = "ScarChip18"
  I[148]:SetAttribute("SimPath", "ScarChip18")
  soft(I[148], "CFrame", CFrame.new(0.1188, 1.3381, 0.2443, 0.123, 0, 0.9924, 0.9235, -0.3662, -0.1145, 0.3635, 0.9305, -0.0451))
  soft(I[148], "Size", Vector3.new(1.0783, 1.3852, 1.5238))
  soft(I[148], "Color", Color3.new(1, 1, 1))
  soft(I[148], "Material", Enum.Material.SmoothPlastic)
  soft(I[148], "Transparency", 1)
  pcall(function() I[148].DoubleSided = true end)
  I[148].Anchored = true; I[148].CanCollide = false; I[148].CanQuery = false; I[148].CanTouch = false; I[148].CastShadow = false
  I[148].Parent = folder
  I[149] = Instance.new("SurfaceAppearance"); I[149].Name = "Look"
  I[149]:SetAttribute("SimPath", "ScarChip18.Look")
  soft(I[149], "Color", Color3.new(0.4658, 0.4429, 0.4396))
  I[149].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[149], tex(assets, "sim:stone_cel__em"))
  soft(I[149], "EmissiveStrength", 0.25)
  soft(I[149], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[149].Parent = I[148]
  I[150] = Instance.new("ParticleEmitter"); I[150].Name = "Tail"
  I[150]:SetAttribute("SimPath", "ScarChip18.Tail")
  soft(I[150], "Brightness", 8)
  soft(I[150], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[150], "Enabled", true)
  soft(I[150], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[150], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[150], "FlipbookBlendFrames", false)
  soft(I[150], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[150], "LightEmission", 0.3)
  soft(I[150], "LightInfluence", 0)
  soft(I[150], "Rate", 0)
  soft(I[150], "Rotation", NumberRange.new(0, 360))
  soft(I[150], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8667, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[150], "Speed", NumberRange.new(0, 0))
  I[150].Texture = tex(assets, "sim:fire_cel_4x4")
  I[150].Rate = 0
  I[150].Parent = I[148]
  I[151] = meshPart(assets, "sim:rock_3"); I[151].Name = "ScarChip19"
  I[151]:SetAttribute("SimPath", "ScarChip19")
  soft(I[151], "CFrame", CFrame.new(0.2319, 1.1689, -0.1628, -0.7149, 0, -0.6992, 0.2116, 0.9531, -0.2164, 0.6664, -0.3026, -0.6814))
  soft(I[151], "Size", Vector3.new(2.0881, 0.7091, 1.9045))
  soft(I[151], "Color", Color3.new(1, 1, 1))
  soft(I[151], "Material", Enum.Material.SmoothPlastic)
  soft(I[151], "Transparency", 1)
  pcall(function() I[151].DoubleSided = true end)
  I[151].Anchored = true; I[151].CanCollide = false; I[151].CanQuery = false; I[151].CanTouch = false; I[151].CastShadow = false
  I[151].Parent = folder
  I[152] = Instance.new("SurfaceAppearance"); I[152].Name = "Look"
  I[152]:SetAttribute("SimPath", "ScarChip19.Look")
  soft(I[152], "Color", Color3.new(0.4445, 0.3814, 0.4374))
  I[152].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[152], tex(assets, "sim:stone_cel__em"))
  soft(I[152], "EmissiveStrength", 0.25)
  soft(I[152], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[152].Parent = I[151]
  I[153] = Instance.new("Part"); I[153].Name = "ScarFlame0"
  I[153]:SetAttribute("SimPath", "ScarFlame0")
  soft(I[153], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[153], "Size", Vector3.new(9.6, 0.3, 9.6))
  soft(I[153], "Transparency", 1)
  I[153].Anchored = true; I[153].CanCollide = false; I[153].CanQuery = false; I[153].CanTouch = false; I[153].CastShadow = false
  I[153].Parent = folder
  I[154] = Instance.new("ParticleEmitter"); I[154].Name = "Fire"
  I[154]:SetAttribute("SimPath", "ScarFlame0.Fire")
  soft(I[154], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[154], "Brightness", 5)
  soft(I[154], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[154], "Enabled", true)
  soft(I[154], "Lifetime", NumberRange.new(0.33, 0.72))
  soft(I[154], "LightEmission", 0.3)
  soft(I[154], "LightInfluence", 0)
  soft(I[154], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[154], "Rate", 0)
  soft(I[154], "Rotation", NumberRange.new(-14, 14))
  soft(I[154], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[154], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[154], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.3, 2, 0.5), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[154], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[154], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[154].Texture = tex(assets, "sim:flame_tongue")
  soft(I[154], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[154], "ZOffset", 1)
  I[154].Rate = 0
  I[154].Parent = I[153]
  I[155] = Instance.new("Part"); I[155].Name = "ScarFlame1"
  I[155]:SetAttribute("SimPath", "ScarFlame1")
  soft(I[155], "CFrame", CFrame.new(0, 1.32, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[155], "Size", Vector3.new(6.4, 0.3, 6.4))
  soft(I[155], "Transparency", 1)
  I[155].Anchored = true; I[155].CanCollide = false; I[155].CanQuery = false; I[155].CanTouch = false; I[155].CastShadow = false
  I[155].Parent = folder
  I[156] = Instance.new("ParticleEmitter"); I[156].Name = "Fire"
  I[156]:SetAttribute("SimPath", "ScarFlame1.Fire")
  soft(I[156], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[156], "Brightness", 5)
  soft(I[156], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[156], "Enabled", true)
  soft(I[156], "Lifetime", NumberRange.new(0.33, 0.72))
  soft(I[156], "LightEmission", 0.3)
  soft(I[156], "LightInfluence", 0)
  soft(I[156], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[156], "Rate", 0)
  soft(I[156], "Rotation", NumberRange.new(-14, 14))
  soft(I[156], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[156], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[156], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(0.3, 1.2, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[156], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[156], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[156].Texture = tex(assets, "sim:flame_tongue")
  soft(I[156], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[156], "ZOffset", 1)
  I[156].Rate = 0
  I[156].Parent = I[155]
  I[157] = Instance.new("Part"); I[157].Name = "ScarEmbers"
  I[157]:SetAttribute("SimPath", "ScarEmbers")
  soft(I[157], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[157], "Size", Vector3.new(12.8, 0.4, 12.8))
  soft(I[157], "Transparency", 1)
  I[157].Anchored = true; I[157].CanCollide = false; I[157].CanQuery = false; I[157].CanTouch = false; I[157].CastShadow = false
  I[157].Parent = folder
  I[158] = Instance.new("ParticleEmitter"); I[158].Name = "Up"
  I[158]:SetAttribute("SimPath", "ScarEmbers.Up")
  soft(I[158], "Acceleration", Vector3.new(0, 2.091, 0))
  soft(I[158], "Brightness", 8)
  soft(I[158], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[158], "Drag", 0.738)
  soft(I[158], "Enabled", true)
  soft(I[158], "Lifetime", NumberRange.new(0.9, 1.95))
  soft(I[158], "LightEmission", 1)
  soft(I[158], "LightInfluence", 0)
  soft(I[158], "Rate", 0)
  soft(I[158], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[158], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.225, 0.09), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[158], "Speed", NumberRange.new(2.2134, 6.6401))
  I[158].Texture = tex(assets, "sim:glow_soft")
  I[158].Rate = 0
  I[158].Parent = I[157]
  I[159] = Instance.new("Part"); I[159].Name = "Pillar0"
  I[159]:SetAttribute("SimPath", "Pillar0")
  soft(I[159], "CFrame", CFrame.new(0, 0.2, 0, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[159], "Size", Vector3.new(1, 1, 1))
  soft(I[159], "Transparency", 1)
  I[159].Anchored = true; I[159].CanCollide = false; I[159].CanQuery = false; I[159].CanTouch = false; I[159].CastShadow = false
  I[159].Parent = folder
  I[160] = Instance.new("Attachment"); I[160].Name = "A"
  I[160]:SetAttribute("SimPath", "Pillar0.A")
  soft(I[160], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[160].Parent = I[159]
  I[161] = Instance.new("Part"); I[161].Name = "Pillar1"
  I[161]:SetAttribute("SimPath", "Pillar1")
  soft(I[161], "CFrame", CFrame.new(0, 36.2, 0, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[161], "Size", Vector3.new(1, 1, 1))
  soft(I[161], "Transparency", 1)
  I[161].Anchored = true; I[161].CanCollide = false; I[161].CanQuery = false; I[161].CanTouch = false; I[161].CastShadow = false
  I[161].Parent = folder
  I[162] = Instance.new("Attachment"); I[162].Name = "A"
  I[162]:SetAttribute("SimPath", "Pillar1.A")
  soft(I[162], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[162].Parent = I[161]
  I[163] = Instance.new("Beam"); I[163].Name = "PillarOut"
  I[163]:SetAttribute("SimPath", "PillarOut")
  soft(I[163], "Brightness", 4)
  soft(I[163], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[163], "Enabled", false)
  soft(I[163], "FaceCamera", true)
  soft(I[163], "LightEmission", 0.2)
  soft(I[163], "LightInfluence", 0)
  soft(I[163], "Segments", 24)
  I[163].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[163], "TextureLength", 9)
  soft(I[163], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[163], "TextureSpeed", 5)
  soft(I[163], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[163], "Width0", 3.6)
  soft(I[163], "Width1", 0.1)
  I[163].Parent = folder
  I[164] = Instance.new("Beam"); I[164].Name = "PillarMid"
  I[164]:SetAttribute("SimPath", "PillarMid")
  soft(I[164], "Brightness", 4)
  soft(I[164], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[164], "Enabled", false)
  soft(I[164], "FaceCamera", true)
  soft(I[164], "LightEmission", 0.3)
  soft(I[164], "LightInfluence", 0)
  soft(I[164], "Segments", 24)
  I[164].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[164], "TextureLength", 9)
  soft(I[164], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[164], "TextureSpeed", 5)
  soft(I[164], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[164], "Width0", 2.016)
  soft(I[164], "Width1", 0.1)
  I[164].Parent = folder
  I[165] = Instance.new("Beam"); I[165].Name = "PillarCore"
  I[165]:SetAttribute("SimPath", "PillarCore")
  soft(I[165], "Brightness", 4)
  soft(I[165], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[165], "Enabled", false)
  soft(I[165], "FaceCamera", true)
  soft(I[165], "LightEmission", 1)
  soft(I[165], "LightInfluence", 0)
  soft(I[165], "Segments", 24)
  I[165].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[165], "TextureLength", 9)
  soft(I[165], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[165], "TextureSpeed", 5)
  soft(I[165], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[165], "Width0", 0.72)
  soft(I[165], "Width1", 0.1)
  I[165].Parent = folder
  I[166] = Instance.new("Part"); I[166].Name = "Twist0"
  I[166]:SetAttribute("SimPath", "Twist0")
  soft(I[166], "CFrame", CFrame.new(8, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[166], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[166], "Transparency", 1)
  I[166].Anchored = true; I[166].CanCollide = false; I[166].CanQuery = false; I[166].CanTouch = false; I[166].CastShadow = false
  I[166].Parent = folder
  I[167] = Instance.new("Attachment"); I[167].Name = "T0"
  I[167]:SetAttribute("SimPath", "Twist0.T0")
  soft(I[167], "CFrame", CFrame.new(0, 0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[167].Parent = I[166]
  I[168] = Instance.new("Attachment"); I[168].Name = "T1"
  I[168]:SetAttribute("SimPath", "Twist0.T1")
  soft(I[168], "CFrame", CFrame.new(0, -0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[168].Parent = I[166]
  I[169] = Instance.new("Trail"); I[169].Name = "Trail"
  I[169]:SetAttribute("SimPath", "Twist0.Trail")
  soft(I[169], "Brightness", 4)
  soft(I[169], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[169], "Enabled", true)
  soft(I[169], "FaceCamera", true)
  soft(I[169], "Lifetime", 0.465)
  soft(I[169], "LightEmission", 0.3)
  soft(I[169], "LightInfluence", 0)
  soft(I[169], "MinLength", 0.05)
  I[169].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[169], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[169], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[169].Parent = I[166]
  I[170] = Instance.new("Part"); I[170].Name = "Twist1"
  I[170]:SetAttribute("SimPath", "Twist1")
  soft(I[170], "CFrame", CFrame.new(4, 0.5, 6.928, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[170], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[170], "Transparency", 1)
  I[170].Anchored = true; I[170].CanCollide = false; I[170].CanQuery = false; I[170].CanTouch = false; I[170].CastShadow = false
  I[170].Parent = folder
  I[171] = Instance.new("Attachment"); I[171].Name = "T0"
  I[171]:SetAttribute("SimPath", "Twist1.T0")
  soft(I[171], "CFrame", CFrame.new(0, 0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[171].Parent = I[170]
  I[172] = Instance.new("Attachment"); I[172].Name = "T1"
  I[172]:SetAttribute("SimPath", "Twist1.T1")
  soft(I[172], "CFrame", CFrame.new(0, -0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[172].Parent = I[170]
  I[173] = Instance.new("Trail"); I[173].Name = "Trail"
  I[173]:SetAttribute("SimPath", "Twist1.Trail")
  soft(I[173], "Brightness", 4)
  soft(I[173], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[173], "Enabled", true)
  soft(I[173], "FaceCamera", true)
  soft(I[173], "Lifetime", 0.465)
  soft(I[173], "LightEmission", 0.3)
  soft(I[173], "LightInfluence", 0)
  soft(I[173], "MinLength", 0.05)
  I[173].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[173], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[173], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[173].Parent = I[170]
  I[174] = Instance.new("Part"); I[174].Name = "Twist2"
  I[174]:SetAttribute("SimPath", "Twist2")
  soft(I[174], "CFrame", CFrame.new(-4, 0.5, 6.928, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[174], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[174], "Transparency", 1)
  I[174].Anchored = true; I[174].CanCollide = false; I[174].CanQuery = false; I[174].CanTouch = false; I[174].CastShadow = false
  I[174].Parent = folder
  I[175] = Instance.new("Attachment"); I[175].Name = "T0"
  I[175]:SetAttribute("SimPath", "Twist2.T0")
  soft(I[175], "CFrame", CFrame.new(0, 0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[175].Parent = I[174]
  I[176] = Instance.new("Attachment"); I[176].Name = "T1"
  I[176]:SetAttribute("SimPath", "Twist2.T1")
  soft(I[176], "CFrame", CFrame.new(0, -0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[176].Parent = I[174]
  I[177] = Instance.new("Trail"); I[177].Name = "Trail"
  I[177]:SetAttribute("SimPath", "Twist2.Trail")
  soft(I[177], "Brightness", 4)
  soft(I[177], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[177], "Enabled", true)
  soft(I[177], "FaceCamera", true)
  soft(I[177], "Lifetime", 0.465)
  soft(I[177], "LightEmission", 0.3)
  soft(I[177], "LightInfluence", 0)
  soft(I[177], "MinLength", 0.05)
  I[177].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[177], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[177], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[177].Parent = I[174]
  I[178] = Instance.new("Part"); I[178].Name = "Twist3"
  I[178]:SetAttribute("SimPath", "Twist3")
  soft(I[178], "CFrame", CFrame.new(-8, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[178], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[178], "Transparency", 1)
  I[178].Anchored = true; I[178].CanCollide = false; I[178].CanQuery = false; I[178].CanTouch = false; I[178].CastShadow = false
  I[178].Parent = folder
  I[179] = Instance.new("Attachment"); I[179].Name = "T0"
  I[179]:SetAttribute("SimPath", "Twist3.T0")
  soft(I[179], "CFrame", CFrame.new(0, 0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[179].Parent = I[178]
  I[180] = Instance.new("Attachment"); I[180].Name = "T1"
  I[180]:SetAttribute("SimPath", "Twist3.T1")
  soft(I[180], "CFrame", CFrame.new(0, -0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[180].Parent = I[178]
  I[181] = Instance.new("Trail"); I[181].Name = "Trail"
  I[181]:SetAttribute("SimPath", "Twist3.Trail")
  soft(I[181], "Brightness", 4)
  soft(I[181], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[181], "Enabled", true)
  soft(I[181], "FaceCamera", true)
  soft(I[181], "Lifetime", 0.465)
  soft(I[181], "LightEmission", 0.3)
  soft(I[181], "LightInfluence", 0)
  soft(I[181], "MinLength", 0.05)
  I[181].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[181], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[181], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[181].Parent = I[178]
  I[182] = Instance.new("Part"); I[182].Name = "Twist4"
  I[182]:SetAttribute("SimPath", "Twist4")
  soft(I[182], "CFrame", CFrame.new(-4, 0.5, -6.928, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[182], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[182], "Transparency", 1)
  I[182].Anchored = true; I[182].CanCollide = false; I[182].CanQuery = false; I[182].CanTouch = false; I[182].CastShadow = false
  I[182].Parent = folder
  I[183] = Instance.new("Attachment"); I[183].Name = "T0"
  I[183]:SetAttribute("SimPath", "Twist4.T0")
  soft(I[183], "CFrame", CFrame.new(0, 0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[183].Parent = I[182]
  I[184] = Instance.new("Attachment"); I[184].Name = "T1"
  I[184]:SetAttribute("SimPath", "Twist4.T1")
  soft(I[184], "CFrame", CFrame.new(0, -0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[184].Parent = I[182]
  I[185] = Instance.new("Trail"); I[185].Name = "Trail"
  I[185]:SetAttribute("SimPath", "Twist4.Trail")
  soft(I[185], "Brightness", 4)
  soft(I[185], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[185], "Enabled", true)
  soft(I[185], "FaceCamera", true)
  soft(I[185], "Lifetime", 0.465)
  soft(I[185], "LightEmission", 0.3)
  soft(I[185], "LightInfluence", 0)
  soft(I[185], "MinLength", 0.05)
  I[185].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[185], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[185], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[185].Parent = I[182]
  I[186] = Instance.new("Part"); I[186].Name = "Twist5"
  I[186]:SetAttribute("SimPath", "Twist5")
  soft(I[186], "CFrame", CFrame.new(4, 0.5, -6.928, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[186], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[186], "Transparency", 1)
  I[186].Anchored = true; I[186].CanCollide = false; I[186].CanQuery = false; I[186].CanTouch = false; I[186].CastShadow = false
  I[186].Parent = folder
  I[187] = Instance.new("Attachment"); I[187].Name = "T0"
  I[187]:SetAttribute("SimPath", "Twist5.T0")
  soft(I[187], "CFrame", CFrame.new(0, 0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[187].Parent = I[186]
  I[188] = Instance.new("Attachment"); I[188].Name = "T1"
  I[188]:SetAttribute("SimPath", "Twist5.T1")
  soft(I[188], "CFrame", CFrame.new(0, -0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[188].Parent = I[186]
  I[189] = Instance.new("Trail"); I[189].Name = "Trail"
  I[189]:SetAttribute("SimPath", "Twist5.Trail")
  soft(I[189], "Brightness", 4)
  soft(I[189], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[189], "Enabled", true)
  soft(I[189], "FaceCamera", true)
  soft(I[189], "Lifetime", 0.465)
  soft(I[189], "LightEmission", 0.3)
  soft(I[189], "LightInfluence", 0)
  soft(I[189], "MinLength", 0.05)
  I[189].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[189], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[189], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[189].Parent = I[186]
  I[190] = meshPart(assets, "sim:of_ring"); I[190].Name = "Lock0"
  I[190]:SetAttribute("SimPath", "Lock0")
  soft(I[190], "CFrame", CFrame.new(0, 24, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0))
  soft(I[190], "Size", Vector3.new(7.8, 0.35, 7.8))
  soft(I[190], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[190], "Material", Enum.Material.SmoothPlastic)
  soft(I[190], "Transparency", 1)
  pcall(function() I[190].DoubleSided = true end)
  I[190].Anchored = true; I[190].CanCollide = false; I[190].CanQuery = false; I[190].CanTouch = false; I[190].CastShadow = false
  I[190].Parent = folder
  I[191] = meshPart(assets, "sim:of_ring"); I[191].Name = "Lock0Glow"
  I[191]:SetAttribute("SimPath", "Lock0Glow")
  soft(I[191], "CFrame", CFrame.new(0, 24, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0))
  soft(I[191], "Size", Vector3.new(8.034, 0.3605, 8.034))
  soft(I[191], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[191], "Material", Enum.Material.Neon)
  soft(I[191], "Transparency", 1)
  pcall(function() I[191].DoubleSided = true end)
  I[191].Anchored = true; I[191].CanCollide = false; I[191].CanQuery = false; I[191].CanTouch = false; I[191].CastShadow = false
  I[191].Parent = folder
  I[192] = Instance.new("Part"); I[192].Name = "Clang0"
  I[192]:SetAttribute("SimPath", "Clang0")
  soft(I[192], "CFrame", CFrame.new(0, 8.3, 1.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[192], "Size", Vector3.new(0.576, 0.576, 0.576))
  soft(I[192], "Transparency", 1)
  soft(I[192], "Shape", Enum.PartType.Ball)
  I[192].Anchored = true; I[192].CanCollide = false; I[192].CanQuery = false; I[192].CanTouch = false; I[192].CastShadow = false
  I[192].Parent = folder
  I[193] = Instance.new("Attachment"); I[193].Name = "A"
  I[193]:SetAttribute("SimPath", "Clang0.A")
  soft(I[193], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[193].Parent = I[192]
  I[194] = Instance.new("ParticleEmitter"); I[194].Name = "Flash"
  I[194]:SetAttribute("SimPath", "Clang0.A.Flash")
  soft(I[194], "Brightness", 4)
  soft(I[194], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[194], "Enabled", true)
  soft(I[194], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[194], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[194], "FlipbookStartRandom", true)
  soft(I[194], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[194], "LightEmission", 1)
  soft(I[194], "LightInfluence", 0)
  soft(I[194], "Rate", 0)
  soft(I[194], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(1, 1.62, 0)}))
  soft(I[194], "Speed", NumberRange.new(0, 0))
  I[194].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[194], "ZOffset", 6)
  I[194].Rate = 0
  I[194].Parent = I[193]
  I[195] = Instance.new("ParticleEmitter"); I[195].Name = "Burst"
  I[195]:SetAttribute("SimPath", "Clang0.A.Burst")
  soft(I[195], "Brightness", 8)
  soft(I[195], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[195], "Enabled", true)
  soft(I[195], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[195], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[195], "FlipbookBlendFrames", false)
  soft(I[195], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[195], "LightInfluence", 0)
  soft(I[195], "Rate", 0)
  soft(I[195], "Rotation", NumberRange.new(0, 360))
  soft(I[195], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.08, 0), NumberSequenceKeypoint.new(1, 2.7, 0)}))
  soft(I[195], "Speed", NumberRange.new(0, 0))
  I[195].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[195], "ZOffset", 3)
  I[195].Rate = 0
  I[195].Parent = I[193]
  I[196] = Instance.new("ParticleEmitter"); I[196].Name = "Dark"
  I[196]:SetAttribute("SimPath", "Clang0.A.Dark")
  soft(I[196], "Brightness", 3)
  soft(I[196], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[196], "Enabled", true)
  soft(I[196], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[196], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[196], "FlipbookBlendFrames", false)
  soft(I[196], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[196], "LightInfluence", 0)
  soft(I[196], "Rate", 0)
  soft(I[196], "Rotation", NumberRange.new(0, 360))
  soft(I[196], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.44, 0), NumberSequenceKeypoint.new(1, 3.06, 0)}))
  soft(I[196], "Speed", NumberRange.new(0, 0))
  I[196].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[196], "ZOffset", 0.5)
  I[196].Rate = 0
  I[196].Parent = I[193]
  I[197] = Instance.new("ParticleEmitter"); I[197].Name = "Bolt"
  I[197]:SetAttribute("SimPath", "Clang0.A.Bolt")
  soft(I[197], "Brightness", 6)
  soft(I[197], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[197], "Enabled", true)
  soft(I[197], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[197], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[197], "FlipbookStartRandom", true)
  soft(I[197], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[197], "LightEmission", 1)
  soft(I[197], "LightInfluence", 0)
  soft(I[197], "Rate", 0)
  soft(I[197], "Rotation", NumberRange.new(0, 360))
  soft(I[197], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.26, 0.36), NumberSequenceKeypoint.new(1, 2.16, 0.54)}))
  soft(I[197], "Speed", NumberRange.new(0, 0))
  I[197].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[197], "ZOffset", 4)
  I[197].Rate = 0
  I[197].Parent = I[193]
  I[198] = Instance.new("ParticleEmitter"); I[198].Name = "Needles"
  I[198]:SetAttribute("SimPath", "Clang0.Needles")
  soft(I[198], "Brightness", 4.5)
  soft(I[198], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[198], "Drag", 3.689)
  soft(I[198], "Enabled", true)
  soft(I[198], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[198], "LightEmission", 0.5)
  soft(I[198], "LightInfluence", 0)
  soft(I[198], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[198], "Rate", 0)
  soft(I[198], "Rotation", NumberRange.new(90, 90))
  soft(I[198], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[198], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.45, 0.162), NumberSequenceKeypoint.new(0.6, 0.306, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[198], "Speed", NumberRange.new(11.1554, 21.7795))
  soft(I[198], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[198].Texture = tex(assets, "sim:spark_needle")
  soft(I[198], "ZOffset", 2)
  I[198].Rate = 0
  I[198].Parent = I[192]
  I[199] = Instance.new("ParticleEmitter"); I[199].Name = "Fire"
  I[199]:SetAttribute("SimPath", "Clang0.Fire")
  soft(I[199], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[199], "Brightness", 7)
  soft(I[199], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[199], "Drag", 2.951)
  soft(I[199], "Enabled", true)
  soft(I[199], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[199], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[199], "FlipbookBlendFrames", false)
  soft(I[199], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[199], "LightInfluence", 0)
  soft(I[199], "Rate", 0)
  soft(I[199], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[199], "Rotation", NumberRange.new(0, 360))
  soft(I[199], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[199], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.288, 0), NumberSequenceKeypoint.new(0.3, 0.9, 0.252), NumberSequenceKeypoint.new(1, 0.216, 0)}))
  soft(I[199], "Speed", NumberRange.new(2.3904, 6.3745))
  I[199].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[199], "ZOffset", 1.5)
  I[199].Rate = 0
  I[199].Parent = I[192]
  I[200] = Instance.new("ParticleEmitter"); I[200].Name = "Smoke"
  I[200]:SetAttribute("SimPath", "Clang0.Smoke")
  soft(I[200], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[200], "Brightness", 3)
  soft(I[200], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[200], "Drag", 2.213)
  soft(I[200], "Enabled", true)
  soft(I[200], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[200], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[200], "FlipbookBlendFrames", false)
  soft(I[200], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[200], "LightInfluence", 0.1)
  soft(I[200], "Rate", 0)
  soft(I[200], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[200], "Rotation", NumberRange.new(0, 360))
  soft(I[200], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[200], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(1, 1.17, 0.27)}))
  soft(I[200], "Speed", NumberRange.new(1.5936, 3.9841))
  I[200].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[200], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[200], "ZOffset", -1)
  I[200].Rate = 0
  I[200].Parent = I[192]
  I[201] = Instance.new("Part"); I[201].Name = "Clang0Sky"
  I[201]:SetAttribute("SimPath", "Clang0Sky")
  soft(I[201], "CFrame", CFrame.new(0, 8.3, 1.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[201], "Size", Vector3.new(1, 1, 1))
  soft(I[201], "Transparency", 1)
  I[201].Anchored = true; I[201].CanCollide = false; I[201].CanQuery = false; I[201].CanTouch = false; I[201].CastShadow = false
  I[201].Parent = folder
  I[202] = Instance.new("Attachment"); I[202].Name = "A"
  I[202]:SetAttribute("SimPath", "Clang0Sky.A")
  soft(I[202], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[202].Parent = I[201]
  I[203] = Instance.new("ParticleEmitter"); I[203].Name = "Up"
  I[203]:SetAttribute("SimPath", "Clang0Sky.A.Up")
  soft(I[203], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[203], "Brightness", 4)
  soft(I[203], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[203], "Drag", 1.623)
  soft(I[203], "Enabled", true)
  soft(I[203], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[203], "LightEmission", 1)
  soft(I[203], "LightInfluence", 0)
  soft(I[203], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[203], "Rate", 0)
  soft(I[203], "Rotation", NumberRange.new(90, 90))
  soft(I[203], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.432, 0.4), NumberSequenceKeypoint.new(0.4, 0.27, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[203], "Speed", NumberRange.new(9.0305, 19.6547))
  soft(I[203], "SpreadAngle", Vector2.new(40, 40))
  soft(I[203], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[203].Texture = tex(assets, "sim:spark_needle")
  soft(I[203], "ZOffset", 1)
  I[203].Rate = 0
  I[203].Parent = I[202]
  I[204] = Instance.new("ParticleEmitter"); I[204].Name = "Drops"
  I[204]:SetAttribute("SimPath", "Clang0Sky.A.Drops")
  soft(I[204], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[204], "Brightness", 9)
  soft(I[204], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[204], "Drag", 0.738)
  soft(I[204], "Enabled", true)
  soft(I[204], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[204], "LightEmission", 1)
  soft(I[204], "LightInfluence", 0)
  soft(I[204], "Rate", 0)
  soft(I[204], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[204], "Speed", NumberRange.new(4.2497, 12.2178))
  soft(I[204], "SpreadAngle", Vector2.new(65, 65))
  I[204].Texture = tex(assets, "sim:glow_soft")
  I[204].Rate = 0
  I[204].Parent = I[202]
  I[205] = Instance.new("Part"); I[205].Name = "ClangB0"
  I[205]:SetAttribute("SimPath", "ClangB0")
  soft(I[205], "CFrame", CFrame.new(0, 4.4, 1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[205], "Size", Vector3.new(1, 1, 1))
  soft(I[205], "Transparency", 1)
  I[205].Anchored = true; I[205].CanCollide = false; I[205].CanQuery = false; I[205].CanTouch = false; I[205].CastShadow = false
  I[205].Parent = folder
  I[206] = Instance.new("Attachment"); I[206].Name = "A"
  I[206]:SetAttribute("SimPath", "ClangB0.A")
  soft(I[206], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[206].Parent = I[205]
  I[207] = Instance.new("ParticleEmitter"); I[207].Name = "Ring0"
  I[207]:SetAttribute("SimPath", "ClangB0.A.Ring0")
  soft(I[207], "Brightness", 5)
  soft(I[207], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[207], "EmissionDirection", Enum.NormalId.Front)
  soft(I[207], "Enabled", true)
  soft(I[207], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[207], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[207], "FlipbookBlendFrames", false)
  soft(I[207], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[207], "LightEmission", 0.2)
  soft(I[207], "LightInfluence", 0)
  soft(I[207], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[207], "Rate", 0)
  soft(I[207], "Rotation", NumberRange.new(0, 360))
  soft(I[207], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.326, 0), NumberSequenceKeypoint.new(0.5, 5.6355, 0), NumberSequenceKeypoint.new(1, 6.63, 0)}))
  soft(I[207], "Speed", NumberRange.new(0.0074, 0.0074))
  I[207].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[207], "ZOffset", 0.5)
  I[207].Rate = 0
  I[207].Parent = I[206]
  I[208] = Instance.new("ParticleEmitter"); I[208].Name = "Ring1"
  I[208]:SetAttribute("SimPath", "ClangB0.A.Ring1")
  soft(I[208], "Brightness", 2.5)
  soft(I[208], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[208], "EmissionDirection", Enum.NormalId.Front)
  soft(I[208], "Enabled", true)
  soft(I[208], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[208], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[208], "FlipbookBlendFrames", false)
  soft(I[208], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[208], "LightEmission", 0.2)
  soft(I[208], "LightInfluence", 0)
  soft(I[208], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[208], "Rate", 0)
  soft(I[208], "Rotation", NumberRange.new(0, 360))
  soft(I[208], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.794, 0), NumberSequenceKeypoint.new(0.5, 7.6245, 0), NumberSequenceKeypoint.new(1, 8.97, 0)}))
  soft(I[208], "Speed", NumberRange.new(0.0074, 0.0074))
  I[208].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[208], "ZOffset", 0.5)
  I[208].Rate = 0
  I[208].Parent = I[206]
  I[209] = Instance.new("Part"); I[209].Name = "ClangF0"
  I[209]:SetAttribute("SimPath", "ClangF0")
  soft(I[209], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[209], "Size", Vector3.new(1.92, 0.1, 1.92))
  soft(I[209], "Transparency", 1)
  I[209].Anchored = true; I[209].CanCollide = false; I[209].CanQuery = false; I[209].CanTouch = false; I[209].CastShadow = false
  I[209].Parent = folder
  I[210] = Instance.new("Attachment"); I[210].Name = "A"
  I[210]:SetAttribute("SimPath", "ClangF0.A")
  soft(I[210], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[210].Parent = I[209]
  I[211] = Instance.new("ParticleEmitter"); I[211].Name = "Ring0"
  I[211]:SetAttribute("SimPath", "ClangF0.A.Ring0")
  soft(I[211], "Brightness", 5)
  soft(I[211], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[211], "Enabled", true)
  soft(I[211], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[211], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[211], "FlipbookBlendFrames", false)
  soft(I[211], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[211], "LightEmission", 0.2)
  soft(I[211], "LightInfluence", 0)
  soft(I[211], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[211], "Rate", 0)
  soft(I[211], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.6, 0), NumberSequenceKeypoint.new(1, 8, 0)}))
  soft(I[211], "Speed", NumberRange.new(0.0074, 0.0074))
  I[211].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[211], "ZOffset", 0.3)
  I[211].Rate = 0
  I[211].Parent = I[210]
  I[212] = Instance.new("ParticleEmitter"); I[212].Name = "Race"
  I[212]:SetAttribute("SimPath", "ClangF0.Race")
  soft(I[212], "Brightness", 4)
  soft(I[212], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[212], "Drag", 3.689)
  soft(I[212], "Enabled", true)
  soft(I[212], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[212], "LightEmission", 0.6)
  soft(I[212], "LightInfluence", 0)
  soft(I[212], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[212], "Rate", 0)
  soft(I[212], "Rotation", NumberRange.new(90, 90))
  soft(I[212], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[212], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[212], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.024, 0.384), NumberSequenceKeypoint.new(0.5, 0.768, 0.256), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[212], "Speed", NumberRange.new(14.1655, 31.1642))
  soft(I[212], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[212].Texture = tex(assets, "sim:spark_needle")
  I[212].Rate = 0
  I[212].Parent = I[209]
  I[213] = Instance.new("Part"); I[213].Name = "ClangF0Dust"
  I[213]:SetAttribute("SimPath", "ClangF0Dust")
  soft(I[213], "CFrame", CFrame.new(0, 2.14, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[213], "Size", Vector3.new(2.56, 0.5, 2.56))
  soft(I[213], "Transparency", 1)
  I[213].Anchored = true; I[213].CanCollide = false; I[213].CanQuery = false; I[213].CanTouch = false; I[213].CastShadow = false
  I[213].Parent = folder
  I[214] = Instance.new("ParticleEmitter"); I[214].Name = "Puffs"
  I[214]:SetAttribute("SimPath", "ClangF0Dust.Puffs")
  soft(I[214], "Brightness", 4)
  soft(I[214], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[214], "Drag", 2.213)
  soft(I[214], "Enabled", true)
  soft(I[214], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[214], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[214], "FlipbookBlendFrames", false)
  soft(I[214], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[214], "LightInfluence", 0.2)
  soft(I[214], "Rate", 0)
  soft(I[214], "Rotation", NumberRange.new(0, 360))
  soft(I[214], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[214], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[214], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.448, 0.128), NumberSequenceKeypoint.new(1, 1.216, 0.256)}))
  soft(I[214], "Speed", NumberRange.new(6.6106, 13.2212))
  I[214].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[214], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[214].Rate = 0
  I[214].Parent = I[213]
  I[215] = Instance.new("Part"); I[215].Name = "ClangL0"
  I[215]:SetAttribute("SimPath", "ClangL0")
  soft(I[215], "CFrame", CFrame.new(0, 6, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[215], "Size", Vector3.new(1, 1, 1))
  soft(I[215], "Transparency", 1)
  I[215].Anchored = true; I[215].CanCollide = false; I[215].CanQuery = false; I[215].CanTouch = false; I[215].CastShadow = false
  I[215].Parent = folder
  I[216] = Instance.new("PointLight"); I[216].Name = "L"
  I[216]:SetAttribute("SimPath", "ClangL0.L")
  soft(I[216], "Brightness", 0)
  soft(I[216], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[216], "Enabled", true)
  soft(I[216], "Range", 24)
  I[216].Parent = I[215]
  I[217] = meshPart(assets, "sim:of_ring"); I[217].Name = "Lock1"
  I[217]:SetAttribute("SimPath", "Lock1")
  soft(I[217], "CFrame", CFrame.new(0, 24, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0))
  soft(I[217], "Size", Vector3.new(6, 0.35, 6))
  soft(I[217], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[217], "Material", Enum.Material.SmoothPlastic)
  soft(I[217], "Transparency", 1)
  pcall(function() I[217].DoubleSided = true end)
  I[217].Anchored = true; I[217].CanCollide = false; I[217].CanQuery = false; I[217].CanTouch = false; I[217].CastShadow = false
  I[217].Parent = folder
  I[218] = meshPart(assets, "sim:of_ring"); I[218].Name = "Lock1Glow"
  I[218]:SetAttribute("SimPath", "Lock1Glow")
  soft(I[218], "CFrame", CFrame.new(0, 24, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0))
  soft(I[218], "Size", Vector3.new(6.18, 0.3605, 6.18))
  soft(I[218], "Color", Color3.new(0.12, 0.8, 0.72))
  soft(I[218], "Material", Enum.Material.Neon)
  soft(I[218], "Transparency", 1)
  pcall(function() I[218].DoubleSided = true end)
  I[218].Anchored = true; I[218].CanCollide = false; I[218].CanQuery = false; I[218].CanTouch = false; I[218].CastShadow = false
  I[218].Parent = folder
  I[219] = Instance.new("Part"); I[219].Name = "Clang1"
  I[219]:SetAttribute("SimPath", "Clang1")
  soft(I[219], "CFrame", CFrame.new(0, 7.4, 1.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[219], "Size", Vector3.new(0.656, 0.656, 0.656))
  soft(I[219], "Transparency", 1)
  soft(I[219], "Shape", Enum.PartType.Ball)
  I[219].Anchored = true; I[219].CanCollide = false; I[219].CanQuery = false; I[219].CanTouch = false; I[219].CastShadow = false
  I[219].Parent = folder
  I[220] = Instance.new("Attachment"); I[220].Name = "A"
  I[220]:SetAttribute("SimPath", "Clang1.A")
  soft(I[220], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[220].Parent = I[219]
  I[221] = Instance.new("ParticleEmitter"); I[221].Name = "Flash"
  I[221]:SetAttribute("SimPath", "Clang1.A.Flash")
  soft(I[221], "Brightness", 4)
  soft(I[221], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[221], "Enabled", true)
  soft(I[221], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[221], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[221], "FlipbookStartRandom", true)
  soft(I[221], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[221], "LightEmission", 1)
  soft(I[221], "LightInfluence", 0)
  soft(I[221], "Rate", 0)
  soft(I[221], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.025, 0), NumberSequenceKeypoint.new(1, 1.845, 0)}))
  soft(I[221], "Speed", NumberRange.new(0, 0))
  I[221].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[221], "ZOffset", 6)
  I[221].Rate = 0
  I[221].Parent = I[220]
  I[222] = Instance.new("ParticleEmitter"); I[222].Name = "Burst"
  I[222]:SetAttribute("SimPath", "Clang1.A.Burst")
  soft(I[222], "Brightness", 8)
  soft(I[222], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[222], "Enabled", true)
  soft(I[222], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[222], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[222], "FlipbookBlendFrames", false)
  soft(I[222], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[222], "LightInfluence", 0)
  soft(I[222], "Rate", 0)
  soft(I[222], "Rotation", NumberRange.new(0, 360))
  soft(I[222], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.23, 0), NumberSequenceKeypoint.new(1, 3.075, 0)}))
  soft(I[222], "Speed", NumberRange.new(0, 0))
  I[222].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[222], "ZOffset", 3)
  I[222].Rate = 0
  I[222].Parent = I[220]
  I[223] = Instance.new("ParticleEmitter"); I[223].Name = "Dark"
  I[223]:SetAttribute("SimPath", "Clang1.A.Dark")
  soft(I[223], "Brightness", 3)
  soft(I[223], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[223], "Enabled", true)
  soft(I[223], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[223], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[223], "FlipbookBlendFrames", false)
  soft(I[223], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[223], "LightInfluence", 0)
  soft(I[223], "Rate", 0)
  soft(I[223], "Rotation", NumberRange.new(0, 360))
  soft(I[223], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.64, 0), NumberSequenceKeypoint.new(1, 3.485, 0)}))
  soft(I[223], "Speed", NumberRange.new(0, 0))
  I[223].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[223], "ZOffset", 0.5)
  I[223].Rate = 0
  I[223].Parent = I[220]
  I[224] = Instance.new("ParticleEmitter"); I[224].Name = "Bolt"
  I[224]:SetAttribute("SimPath", "Clang1.A.Bolt")
  soft(I[224], "Brightness", 6)
  soft(I[224], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[224], "Enabled", true)
  soft(I[224], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[224], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[224], "FlipbookStartRandom", true)
  soft(I[224], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[224], "LightEmission", 1)
  soft(I[224], "LightInfluence", 0)
  soft(I[224], "Rate", 0)
  soft(I[224], "Rotation", NumberRange.new(0, 360))
  soft(I[224], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.435, 0.41), NumberSequenceKeypoint.new(1, 2.46, 0.615)}))
  soft(I[224], "Speed", NumberRange.new(0, 0))
  I[224].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[224], "ZOffset", 4)
  I[224].Rate = 0
  I[224].Parent = I[220]
  I[225] = Instance.new("ParticleEmitter"); I[225].Name = "Needles"
  I[225]:SetAttribute("SimPath", "Clang1.Needles")
  soft(I[225], "Brightness", 4.5)
  soft(I[225], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[225], "Drag", 3.689)
  soft(I[225], "Enabled", true)
  soft(I[225], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[225], "LightEmission", 0.5)
  soft(I[225], "LightInfluence", 0)
  soft(I[225], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[225], "Rate", 0)
  soft(I[225], "Rotation", NumberRange.new(90, 90))
  soft(I[225], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[225], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.5125, 0.1845), NumberSequenceKeypoint.new(0.6, 0.3485, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[225], "Speed", NumberRange.new(12.7047, 24.8044))
  soft(I[225], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[225].Texture = tex(assets, "sim:spark_needle")
  soft(I[225], "ZOffset", 2)
  I[225].Rate = 0
  I[225].Parent = I[219]
  I[226] = Instance.new("ParticleEmitter"); I[226].Name = "Fire"
  I[226]:SetAttribute("SimPath", "Clang1.Fire")
  soft(I[226], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[226], "Brightness", 7)
  soft(I[226], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[226], "Drag", 2.951)
  soft(I[226], "Enabled", true)
  soft(I[226], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[226], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[226], "FlipbookBlendFrames", false)
  soft(I[226], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[226], "LightInfluence", 0)
  soft(I[226], "Rate", 0)
  soft(I[226], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[226], "Rotation", NumberRange.new(0, 360))
  soft(I[226], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[226], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.328, 0), NumberSequenceKeypoint.new(0.3, 1.025, 0.287), NumberSequenceKeypoint.new(1, 0.246, 0)}))
  soft(I[226], "Speed", NumberRange.new(2.7224, 7.2598))
  I[226].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[226], "ZOffset", 1.5)
  I[226].Rate = 0
  I[226].Parent = I[219]
  I[227] = Instance.new("ParticleEmitter"); I[227].Name = "Smoke"
  I[227]:SetAttribute("SimPath", "Clang1.Smoke")
  soft(I[227], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[227], "Brightness", 3)
  soft(I[227], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[227], "Drag", 2.213)
  soft(I[227], "Enabled", true)
  soft(I[227], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[227], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[227], "FlipbookBlendFrames", false)
  soft(I[227], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[227], "LightInfluence", 0.1)
  soft(I[227], "Rate", 0)
  soft(I[227], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[227], "Rotation", NumberRange.new(0, 360))
  soft(I[227], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[227], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.41, 0), NumberSequenceKeypoint.new(1, 1.3325, 0.3075)}))
  soft(I[227], "Speed", NumberRange.new(1.815, 4.5374))
  I[227].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[227], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[227], "ZOffset", -1)
  I[227].Rate = 0
  I[227].Parent = I[219]
  I[228] = Instance.new("Part"); I[228].Name = "Clang1Sky"
  I[228]:SetAttribute("SimPath", "Clang1Sky")
  soft(I[228], "CFrame", CFrame.new(0, 7.4, 1.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[228], "Size", Vector3.new(1, 1, 1))
  soft(I[228], "Transparency", 1)
  I[228].Anchored = true; I[228].CanCollide = false; I[228].CanQuery = false; I[228].CanTouch = false; I[228].CastShadow = false
  I[228].Parent = folder
  I[229] = Instance.new("Attachment"); I[229].Name = "A"
  I[229]:SetAttribute("SimPath", "Clang1Sky.A")
  soft(I[229], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[229].Parent = I[228]
  I[230] = Instance.new("ParticleEmitter"); I[230].Name = "Up"
  I[230]:SetAttribute("SimPath", "Clang1Sky.A.Up")
  soft(I[230], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[230], "Brightness", 4)
  soft(I[230], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[230], "Drag", 1.623)
  soft(I[230], "Enabled", true)
  soft(I[230], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[230], "LightEmission", 1)
  soft(I[230], "LightInfluence", 0)
  soft(I[230], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[230], "Rate", 0)
  soft(I[230], "Rotation", NumberRange.new(90, 90))
  soft(I[230], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.492, 0.4), NumberSequenceKeypoint.new(0.4, 0.3075, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[230], "Speed", NumberRange.new(10.2848, 22.3845))
  soft(I[230], "SpreadAngle", Vector2.new(40, 40))
  soft(I[230], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[230].Texture = tex(assets, "sim:spark_needle")
  soft(I[230], "ZOffset", 1)
  I[230].Rate = 0
  I[230].Parent = I[229]
  I[231] = Instance.new("ParticleEmitter"); I[231].Name = "Drops"
  I[231]:SetAttribute("SimPath", "Clang1Sky.A.Drops")
  soft(I[231], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[231], "Brightness", 9)
  soft(I[231], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[231], "Drag", 0.738)
  soft(I[231], "Enabled", true)
  soft(I[231], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[231], "LightEmission", 1)
  soft(I[231], "LightInfluence", 0)
  soft(I[231], "Rate", 0)
  soft(I[231], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[231], "Speed", NumberRange.new(4.8399, 13.9147))
  soft(I[231], "SpreadAngle", Vector2.new(65, 65))
  I[231].Texture = tex(assets, "sim:glow_soft")
  I[231].Rate = 0
  I[231].Parent = I[229]
  I[232] = Instance.new("Part"); I[232].Name = "ClangB1"
  I[232]:SetAttribute("SimPath", "ClangB1")
  soft(I[232], "CFrame", CFrame.new(0, 4.4, 1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[232], "Size", Vector3.new(1, 1, 1))
  soft(I[232], "Transparency", 1)
  I[232].Anchored = true; I[232].CanCollide = false; I[232].CanQuery = false; I[232].CanTouch = false; I[232].CastShadow = false
  I[232].Parent = folder
  I[233] = Instance.new("Attachment"); I[233].Name = "A"
  I[233]:SetAttribute("SimPath", "ClangB1.A")
  soft(I[233], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[233].Parent = I[232]
  I[234] = Instance.new("ParticleEmitter"); I[234].Name = "Ring0"
  I[234]:SetAttribute("SimPath", "ClangB1.A.Ring0")
  soft(I[234], "Brightness", 5)
  soft(I[234], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[234], "EmissionDirection", Enum.NormalId.Front)
  soft(I[234], "Enabled", true)
  soft(I[234], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[234], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[234], "FlipbookBlendFrames", false)
  soft(I[234], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[234], "LightEmission", 0.2)
  soft(I[234], "LightInfluence", 0)
  soft(I[234], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[234], "Rate", 0)
  soft(I[234], "Rotation", NumberRange.new(0, 360))
  soft(I[234], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.02, 0), NumberSequenceKeypoint.new(0.5, 4.335, 0), NumberSequenceKeypoint.new(1, 5.1, 0)}))
  soft(I[234], "Speed", NumberRange.new(0.0074, 0.0074))
  I[234].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[234], "ZOffset", 0.5)
  I[234].Rate = 0
  I[234].Parent = I[233]
  I[235] = Instance.new("ParticleEmitter"); I[235].Name = "Ring1"
  I[235]:SetAttribute("SimPath", "ClangB1.A.Ring1")
  soft(I[235], "Brightness", 2.5)
  soft(I[235], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[235], "EmissionDirection", Enum.NormalId.Front)
  soft(I[235], "Enabled", true)
  soft(I[235], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[235], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[235], "FlipbookBlendFrames", false)
  soft(I[235], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[235], "LightEmission", 0.2)
  soft(I[235], "LightInfluence", 0)
  soft(I[235], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[235], "Rate", 0)
  soft(I[235], "Rotation", NumberRange.new(0, 360))
  soft(I[235], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.38, 0), NumberSequenceKeypoint.new(0.5, 5.865, 0), NumberSequenceKeypoint.new(1, 6.9, 0)}))
  soft(I[235], "Speed", NumberRange.new(0.0074, 0.0074))
  I[235].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[235], "ZOffset", 0.5)
  I[235].Rate = 0
  I[235].Parent = I[233]
  I[236] = Instance.new("Part"); I[236].Name = "ClangF1"
  I[236]:SetAttribute("SimPath", "ClangF1")
  soft(I[236], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[236], "Size", Vector3.new(2.52, 0.1, 2.52))
  soft(I[236], "Transparency", 1)
  I[236].Anchored = true; I[236].CanCollide = false; I[236].CanQuery = false; I[236].CanTouch = false; I[236].CastShadow = false
  I[236].Parent = folder
  I[237] = Instance.new("Attachment"); I[237].Name = "A"
  I[237]:SetAttribute("SimPath", "ClangF1.A")
  soft(I[237], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[237].Parent = I[236]
  I[238] = Instance.new("ParticleEmitter"); I[238].Name = "Ring0"
  I[238]:SetAttribute("SimPath", "ClangF1.A.Ring0")
  soft(I[238], "Brightness", 5)
  soft(I[238], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[238], "Enabled", true)
  soft(I[238], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[238], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[238], "FlipbookBlendFrames", false)
  soft(I[238], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[238], "LightEmission", 0.2)
  soft(I[238], "LightInfluence", 0)
  soft(I[238], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[238], "Rate", 0)
  soft(I[238], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.1, 0), NumberSequenceKeypoint.new(1, 10.5, 0)}))
  soft(I[238], "Speed", NumberRange.new(0.0074, 0.0074))
  I[238].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[238], "ZOffset", 0.3)
  I[238].Rate = 0
  I[238].Parent = I[237]
  I[239] = Instance.new("ParticleEmitter"); I[239].Name = "Race"
  I[239]:SetAttribute("SimPath", "ClangF1.Race")
  soft(I[239], "Brightness", 4)
  soft(I[239], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[239], "Drag", 3.689)
  soft(I[239], "Enabled", true)
  soft(I[239], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[239], "LightEmission", 0.6)
  soft(I[239], "LightInfluence", 0)
  soft(I[239], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[239], "Rate", 0)
  soft(I[239], "Rotation", NumberRange.new(90, 90))
  soft(I[239], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[239], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[239], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.344, 0.504), NumberSequenceKeypoint.new(0.5, 1.008, 0.336), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[239], "Speed", NumberRange.new(18.5923, 40.903))
  soft(I[239], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[239].Texture = tex(assets, "sim:spark_needle")
  I[239].Rate = 0
  I[239].Parent = I[236]
  I[240] = Instance.new("Part"); I[240].Name = "ClangF1Dust"
  I[240]:SetAttribute("SimPath", "ClangF1Dust")
  soft(I[240], "CFrame", CFrame.new(0, 2.34, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[240], "Size", Vector3.new(3.36, 0.5, 3.36))
  soft(I[240], "Transparency", 1)
  I[240].Anchored = true; I[240].CanCollide = false; I[240].CanQuery = false; I[240].CanTouch = false; I[240].CastShadow = false
  I[240].Parent = folder
  I[241] = Instance.new("ParticleEmitter"); I[241].Name = "Puffs"
  I[241]:SetAttribute("SimPath", "ClangF1Dust.Puffs")
  soft(I[241], "Brightness", 4)
  soft(I[241], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[241], "Drag", 2.213)
  soft(I[241], "Enabled", true)
  soft(I[241], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[241], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[241], "FlipbookBlendFrames", false)
  soft(I[241], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[241], "LightInfluence", 0.2)
  soft(I[241], "Rate", 0)
  soft(I[241], "Rotation", NumberRange.new(0, 360))
  soft(I[241], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[241], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[241], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.588, 0.168), NumberSequenceKeypoint.new(1, 1.596, 0.336)}))
  soft(I[241], "Speed", NumberRange.new(8.6764, 17.3528))
  I[241].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[241], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[241].Rate = 0
  I[241].Parent = I[240]
  I[242] = Instance.new("Part"); I[242].Name = "ClangL1"
  I[242]:SetAttribute("SimPath", "ClangL1")
  soft(I[242], "CFrame", CFrame.new(0, 6, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[242], "Size", Vector3.new(1, 1, 1))
  soft(I[242], "Transparency", 1)
  I[242].Anchored = true; I[242].CanCollide = false; I[242].CanQuery = false; I[242].CanTouch = false; I[242].CastShadow = false
  I[242].Parent = folder
  I[243] = Instance.new("PointLight"); I[243].Name = "L"
  I[243]:SetAttribute("SimPath", "ClangL1.L")
  soft(I[243], "Brightness", 0)
  soft(I[243], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[243], "Enabled", true)
  soft(I[243], "Range", 24)
  I[243].Parent = I[242]
  I[244] = meshPart(assets, "sim:of_ring"); I[244].Name = "Lock2"
  I[244]:SetAttribute("SimPath", "Lock2")
  soft(I[244], "CFrame", CFrame.new(0, 24, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0))
  soft(I[244], "Size", Vector3.new(4.2, 0.35, 4.2))
  soft(I[244], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[244], "Material", Enum.Material.SmoothPlastic)
  soft(I[244], "Transparency", 1)
  pcall(function() I[244].DoubleSided = true end)
  I[244].Anchored = true; I[244].CanCollide = false; I[244].CanQuery = false; I[244].CanTouch = false; I[244].CastShadow = false
  I[244].Parent = folder
  I[245] = meshPart(assets, "sim:of_ring"); I[245].Name = "Lock2Glow"
  I[245]:SetAttribute("SimPath", "Lock2Glow")
  soft(I[245], "CFrame", CFrame.new(0, 24, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0))
  soft(I[245], "Size", Vector3.new(4.326, 0.3605, 4.326))
  soft(I[245], "Color", Color3.new(1, 0.33, 0.03))
  soft(I[245], "Material", Enum.Material.Neon)
  soft(I[245], "Transparency", 1)
  pcall(function() I[245].DoubleSided = true end)
  I[245].Anchored = true; I[245].CanCollide = false; I[245].CanQuery = false; I[245].CanTouch = false; I[245].CastShadow = false
  I[245].Parent = folder
  I[246] = Instance.new("Part"); I[246].Name = "Clang2"
  I[246]:SetAttribute("SimPath", "Clang2")
  soft(I[246], "CFrame", CFrame.new(0, 6.5, 1.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[246], "Size", Vector3.new(0.736, 0.736, 0.736))
  soft(I[246], "Transparency", 1)
  soft(I[246], "Shape", Enum.PartType.Ball)
  I[246].Anchored = true; I[246].CanCollide = false; I[246].CanQuery = false; I[246].CanTouch = false; I[246].CastShadow = false
  I[246].Parent = folder
  I[247] = Instance.new("Attachment"); I[247].Name = "A"
  I[247]:SetAttribute("SimPath", "Clang2.A")
  soft(I[247], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[247].Parent = I[246]
  I[248] = Instance.new("ParticleEmitter"); I[248].Name = "Flash"
  I[248]:SetAttribute("SimPath", "Clang2.A.Flash")
  soft(I[248], "Brightness", 4)
  soft(I[248], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[248], "Enabled", true)
  soft(I[248], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[248], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[248], "FlipbookStartRandom", true)
  soft(I[248], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[248], "LightEmission", 1)
  soft(I[248], "LightInfluence", 0)
  soft(I[248], "Rate", 0)
  soft(I[248], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.15, 0), NumberSequenceKeypoint.new(1, 2.07, 0)}))
  soft(I[248], "Speed", NumberRange.new(0, 0))
  I[248].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[248], "ZOffset", 6)
  I[248].Rate = 0
  I[248].Parent = I[247]
  I[249] = Instance.new("ParticleEmitter"); I[249].Name = "Burst"
  I[249]:SetAttribute("SimPath", "Clang2.A.Burst")
  soft(I[249], "Brightness", 8)
  soft(I[249], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[249], "Enabled", true)
  soft(I[249], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[249], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[249], "FlipbookBlendFrames", false)
  soft(I[249], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[249], "LightInfluence", 0)
  soft(I[249], "Rate", 0)
  soft(I[249], "Rotation", NumberRange.new(0, 360))
  soft(I[249], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.38, 0), NumberSequenceKeypoint.new(1, 3.45, 0)}))
  soft(I[249], "Speed", NumberRange.new(0, 0))
  I[249].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[249], "ZOffset", 3)
  I[249].Rate = 0
  I[249].Parent = I[247]
  I[250] = Instance.new("ParticleEmitter"); I[250].Name = "Dark"
  I[250]:SetAttribute("SimPath", "Clang2.A.Dark")
  soft(I[250], "Brightness", 3)
  soft(I[250], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[250], "Enabled", true)
  soft(I[250], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[250], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[250], "FlipbookBlendFrames", false)
  soft(I[250], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[250], "LightInfluence", 0)
  soft(I[250], "Rate", 0)
  soft(I[250], "Rotation", NumberRange.new(0, 360))
  soft(I[250], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.84, 0), NumberSequenceKeypoint.new(1, 3.91, 0)}))
  soft(I[250], "Speed", NumberRange.new(0, 0))
  I[250].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[250], "ZOffset", 0.5)
  I[250].Rate = 0
  I[250].Parent = I[247]
  I[251] = Instance.new("ParticleEmitter"); I[251].Name = "Bolt"
  I[251]:SetAttribute("SimPath", "Clang2.A.Bolt")
  soft(I[251], "Brightness", 6)
  soft(I[251], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[251], "Enabled", true)
  soft(I[251], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[251], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[251], "FlipbookStartRandom", true)
  soft(I[251], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[251], "LightEmission", 1)
  soft(I[251], "LightInfluence", 0)
  soft(I[251], "Rate", 0)
  soft(I[251], "Rotation", NumberRange.new(0, 360))
  soft(I[251], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.61, 0.46), NumberSequenceKeypoint.new(1, 2.76, 0.69)}))
  soft(I[251], "Speed", NumberRange.new(0, 0))
  I[251].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[251], "ZOffset", 4)
  I[251].Rate = 0
  I[251].Parent = I[247]
  I[252] = Instance.new("ParticleEmitter"); I[252].Name = "Needles"
  I[252]:SetAttribute("SimPath", "Clang2.Needles")
  soft(I[252], "Brightness", 4.5)
  soft(I[252], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[252], "Drag", 3.689)
  soft(I[252], "Enabled", true)
  soft(I[252], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[252], "LightEmission", 0.5)
  soft(I[252], "LightInfluence", 0)
  soft(I[252], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[252], "Rate", 0)
  soft(I[252], "Rotation", NumberRange.new(90, 90))
  soft(I[252], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[252], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.575, 0.207), NumberSequenceKeypoint.new(0.6, 0.391, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[252], "Speed", NumberRange.new(14.2541, 27.8294))
  soft(I[252], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[252].Texture = tex(assets, "sim:spark_needle")
  soft(I[252], "ZOffset", 2)
  I[252].Rate = 0
  I[252].Parent = I[246]
  I[253] = Instance.new("ParticleEmitter"); I[253].Name = "Fire"
  I[253]:SetAttribute("SimPath", "Clang2.Fire")
  soft(I[253], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[253], "Brightness", 7)
  soft(I[253], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[253], "Drag", 2.951)
  soft(I[253], "Enabled", true)
  soft(I[253], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[253], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[253], "FlipbookBlendFrames", false)
  soft(I[253], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[253], "LightInfluence", 0)
  soft(I[253], "Rate", 0)
  soft(I[253], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[253], "Rotation", NumberRange.new(0, 360))
  soft(I[253], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[253], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.368, 0), NumberSequenceKeypoint.new(0.3, 1.15, 0.322), NumberSequenceKeypoint.new(1, 0.276, 0)}))
  soft(I[253], "Speed", NumberRange.new(3.0544, 8.1452))
  I[253].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[253], "ZOffset", 1.5)
  I[253].Rate = 0
  I[253].Parent = I[246]
  I[254] = Instance.new("ParticleEmitter"); I[254].Name = "Smoke"
  I[254]:SetAttribute("SimPath", "Clang2.Smoke")
  soft(I[254], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[254], "Brightness", 3)
  soft(I[254], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[254], "Drag", 2.213)
  soft(I[254], "Enabled", true)
  soft(I[254], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[254], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[254], "FlipbookBlendFrames", false)
  soft(I[254], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[254], "LightInfluence", 0.1)
  soft(I[254], "Rate", 0)
  soft(I[254], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[254], "Rotation", NumberRange.new(0, 360))
  soft(I[254], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[254], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.46, 0), NumberSequenceKeypoint.new(1, 1.495, 0.345)}))
  soft(I[254], "Speed", NumberRange.new(2.0363, 5.0907))
  I[254].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[254], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[254], "ZOffset", -1)
  I[254].Rate = 0
  I[254].Parent = I[246]
  I[255] = Instance.new("Part"); I[255].Name = "Clang2Sky"
  I[255]:SetAttribute("SimPath", "Clang2Sky")
  soft(I[255], "CFrame", CFrame.new(0, 6.5, 1.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[255], "Size", Vector3.new(1, 1, 1))
  soft(I[255], "Transparency", 1)
  I[255].Anchored = true; I[255].CanCollide = false; I[255].CanQuery = false; I[255].CanTouch = false; I[255].CastShadow = false
  I[255].Parent = folder
  I[256] = Instance.new("Attachment"); I[256].Name = "A"
  I[256]:SetAttribute("SimPath", "Clang2Sky.A")
  soft(I[256], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[256].Parent = I[255]
  I[257] = Instance.new("ParticleEmitter"); I[257].Name = "Up"
  I[257]:SetAttribute("SimPath", "Clang2Sky.A.Up")
  soft(I[257], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[257], "Brightness", 4)
  soft(I[257], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[257], "Drag", 1.623)
  soft(I[257], "Enabled", true)
  soft(I[257], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[257], "LightEmission", 1)
  soft(I[257], "LightInfluence", 0)
  soft(I[257], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[257], "Rate", 0)
  soft(I[257], "Rotation", NumberRange.new(90, 90))
  soft(I[257], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.552, 0.4), NumberSequenceKeypoint.new(0.4, 0.345, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[257], "Speed", NumberRange.new(11.539, 25.1143))
  soft(I[257], "SpreadAngle", Vector2.new(40, 40))
  soft(I[257], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[257].Texture = tex(assets, "sim:spark_needle")
  soft(I[257], "ZOffset", 1)
  I[257].Rate = 0
  I[257].Parent = I[256]
  I[258] = Instance.new("ParticleEmitter"); I[258].Name = "Drops"
  I[258]:SetAttribute("SimPath", "Clang2Sky.A.Drops")
  soft(I[258], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[258], "Brightness", 9)
  soft(I[258], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[258], "Drag", 0.738)
  soft(I[258], "Enabled", true)
  soft(I[258], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[258], "LightEmission", 1)
  soft(I[258], "LightInfluence", 0)
  soft(I[258], "Rate", 0)
  soft(I[258], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[258], "Speed", NumberRange.new(5.4301, 15.6116))
  soft(I[258], "SpreadAngle", Vector2.new(65, 65))
  I[258].Texture = tex(assets, "sim:glow_soft")
  I[258].Rate = 0
  I[258].Parent = I[256]
  I[259] = Instance.new("Part"); I[259].Name = "ClangB2"
  I[259]:SetAttribute("SimPath", "ClangB2")
  soft(I[259], "CFrame", CFrame.new(0, 4.4, 1.5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[259], "Size", Vector3.new(1, 1, 1))
  soft(I[259], "Transparency", 1)
  I[259].Anchored = true; I[259].CanCollide = false; I[259].CanQuery = false; I[259].CanTouch = false; I[259].CastShadow = false
  I[259].Parent = folder
  I[260] = Instance.new("Attachment"); I[260].Name = "A"
  I[260]:SetAttribute("SimPath", "ClangB2.A")
  soft(I[260], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[260].Parent = I[259]
  I[261] = Instance.new("ParticleEmitter"); I[261].Name = "Ring0"
  I[261]:SetAttribute("SimPath", "ClangB2.A.Ring0")
  soft(I[261], "Brightness", 5)
  soft(I[261], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[261], "EmissionDirection", Enum.NormalId.Front)
  soft(I[261], "Enabled", true)
  soft(I[261], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[261], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[261], "FlipbookBlendFrames", false)
  soft(I[261], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[261], "LightEmission", 0.2)
  soft(I[261], "LightInfluence", 0)
  soft(I[261], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[261], "Rate", 0)
  soft(I[261], "Rotation", NumberRange.new(0, 360))
  soft(I[261], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.714, 0), NumberSequenceKeypoint.new(0.5, 3.0345, 0), NumberSequenceKeypoint.new(1, 3.57, 0)}))
  soft(I[261], "Speed", NumberRange.new(0.0074, 0.0074))
  I[261].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[261], "ZOffset", 0.5)
  I[261].Rate = 0
  I[261].Parent = I[260]
  I[262] = Instance.new("ParticleEmitter"); I[262].Name = "Ring1"
  I[262]:SetAttribute("SimPath", "ClangB2.A.Ring1")
  soft(I[262], "Brightness", 2.5)
  soft(I[262], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[262], "EmissionDirection", Enum.NormalId.Front)
  soft(I[262], "Enabled", true)
  soft(I[262], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[262], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[262], "FlipbookBlendFrames", false)
  soft(I[262], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[262], "LightEmission", 0.2)
  soft(I[262], "LightInfluence", 0)
  soft(I[262], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[262], "Rate", 0)
  soft(I[262], "Rotation", NumberRange.new(0, 360))
  soft(I[262], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.966, 0), NumberSequenceKeypoint.new(0.5, 4.1055, 0), NumberSequenceKeypoint.new(1, 4.83, 0)}))
  soft(I[262], "Speed", NumberRange.new(0.0074, 0.0074))
  I[262].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[262], "ZOffset", 0.5)
  I[262].Rate = 0
  I[262].Parent = I[260]
  I[263] = Instance.new("Part"); I[263].Name = "ClangF2"
  I[263]:SetAttribute("SimPath", "ClangF2")
  soft(I[263], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[263], "Size", Vector3.new(3.12, 0.1, 3.12))
  soft(I[263], "Transparency", 1)
  I[263].Anchored = true; I[263].CanCollide = false; I[263].CanQuery = false; I[263].CanTouch = false; I[263].CastShadow = false
  I[263].Parent = folder
  I[264] = Instance.new("Attachment"); I[264].Name = "A"
  I[264]:SetAttribute("SimPath", "ClangF2.A")
  soft(I[264], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[264].Parent = I[263]
  I[265] = Instance.new("ParticleEmitter"); I[265].Name = "Ring0"
  I[265]:SetAttribute("SimPath", "ClangF2.A.Ring0")
  soft(I[265], "Brightness", 5)
  soft(I[265], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[265], "Enabled", true)
  soft(I[265], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[265], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[265], "FlipbookBlendFrames", false)
  soft(I[265], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[265], "LightEmission", 0.2)
  soft(I[265], "LightInfluence", 0)
  soft(I[265], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[265], "Rate", 0)
  soft(I[265], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.6, 0), NumberSequenceKeypoint.new(1, 13, 0)}))
  soft(I[265], "Speed", NumberRange.new(0.0074, 0.0074))
  I[265].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[265], "ZOffset", 0.3)
  I[265].Rate = 0
  I[265].Parent = I[264]
  I[266] = Instance.new("ParticleEmitter"); I[266].Name = "Race"
  I[266]:SetAttribute("SimPath", "ClangF2.Race")
  soft(I[266], "Brightness", 4)
  soft(I[266], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[266], "Drag", 3.689)
  soft(I[266], "Enabled", true)
  soft(I[266], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[266], "LightEmission", 0.6)
  soft(I[266], "LightInfluence", 0)
  soft(I[266], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[266], "Rate", 0)
  soft(I[266], "Rotation", NumberRange.new(90, 90))
  soft(I[266], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[266], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[266], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.664, 0.624), NumberSequenceKeypoint.new(0.5, 1.248, 0.416), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[266], "Speed", NumberRange.new(23.019, 50.6418))
  soft(I[266], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[266].Texture = tex(assets, "sim:spark_needle")
  I[266].Rate = 0
  I[266].Parent = I[263]
  I[267] = Instance.new("Part"); I[267].Name = "ClangF2Dust"
  I[267]:SetAttribute("SimPath", "ClangF2Dust")
  soft(I[267], "CFrame", CFrame.new(0, 2.54, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[267], "Size", Vector3.new(4.16, 0.5, 4.16))
  soft(I[267], "Transparency", 1)
  I[267].Anchored = true; I[267].CanCollide = false; I[267].CanQuery = false; I[267].CanTouch = false; I[267].CastShadow = false
  I[267].Parent = folder
  I[268] = Instance.new("ParticleEmitter"); I[268].Name = "Puffs"
  I[268]:SetAttribute("SimPath", "ClangF2Dust.Puffs")
  soft(I[268], "Brightness", 4)
  soft(I[268], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[268], "Drag", 2.213)
  soft(I[268], "Enabled", true)
  soft(I[268], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[268], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[268], "FlipbookBlendFrames", false)
  soft(I[268], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[268], "LightInfluence", 0.2)
  soft(I[268], "Rate", 0)
  soft(I[268], "Rotation", NumberRange.new(0, 360))
  soft(I[268], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[268], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[268], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.728, 0.208), NumberSequenceKeypoint.new(1, 1.976, 0.416)}))
  soft(I[268], "Speed", NumberRange.new(10.7422, 21.4844))
  I[268].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[268], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[268].Rate = 0
  I[268].Parent = I[267]
  I[269] = Instance.new("Part"); I[269].Name = "ClangL2"
  I[269]:SetAttribute("SimPath", "ClangL2")
  soft(I[269], "CFrame", CFrame.new(0, 6, -1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[269], "Size", Vector3.new(1, 1, 1))
  soft(I[269], "Transparency", 1)
  I[269].Anchored = true; I[269].CanCollide = false; I[269].CanQuery = false; I[269].CanTouch = false; I[269].CastShadow = false
  I[269].Parent = folder
  I[270] = Instance.new("PointLight"); I[270].Name = "L"
  I[270]:SetAttribute("SimPath", "ClangL2.L")
  soft(I[270], "Brightness", 0)
  soft(I[270], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[270], "Enabled", true)
  soft(I[270], "Range", 24)
  I[270].Parent = I[269]
  I[271] = meshPart(assets, "sim:of_anvil"); I[271].Name = "Anvil"
  I[271]:SetAttribute("SimPath", "Anvil")
  soft(I[271], "CFrame", CFrame.new(1, -2, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[271], "Size", Vector3.new(3.75, 1.75, 1.5))
  soft(I[271], "Color", Color3.new(1, 0.45, 0.06))
  soft(I[271], "Material", Enum.Material.Neon)
  soft(I[271], "Transparency", 1)
  pcall(function() I[271].DoubleSided = true end)
  I[271].Anchored = true; I[271].CanCollide = false; I[271].CanQuery = false; I[271].CanTouch = false; I[271].CastShadow = false
  I[271].Parent = folder
  I[272] = Instance.new("Part"); I[272].Name = "AnvilF"
  I[272]:SetAttribute("SimPath", "AnvilF")
  soft(I[272], "CFrame", CFrame.new(1, 0.45, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[272], "Size", Vector3.new(1.08, 0.1, 1.08))
  soft(I[272], "Transparency", 1)
  I[272].Anchored = true; I[272].CanCollide = false; I[272].CanQuery = false; I[272].CanTouch = false; I[272].CastShadow = false
  I[272].Parent = folder
  I[273] = Instance.new("Attachment"); I[273].Name = "A"
  I[273]:SetAttribute("SimPath", "AnvilF.A")
  soft(I[273], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[273].Parent = I[272]
  I[274] = Instance.new("ParticleEmitter"); I[274].Name = "Ring0"
  I[274]:SetAttribute("SimPath", "AnvilF.A.Ring0")
  soft(I[274], "Brightness", 5)
  soft(I[274], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[274], "Enabled", true)
  soft(I[274], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[274], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[274], "FlipbookBlendFrames", false)
  soft(I[274], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[274], "LightEmission", 0.2)
  soft(I[274], "LightInfluence", 0)
  soft(I[274], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[274], "Rate", 0)
  soft(I[274], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[274], "Speed", NumberRange.new(0.0074, 0.0074))
  I[274].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[274], "ZOffset", 0.3)
  I[274].Rate = 0
  I[274].Parent = I[273]
  I[275] = Instance.new("ParticleEmitter"); I[275].Name = "Race"
  I[275]:SetAttribute("SimPath", "AnvilF.Race")
  soft(I[275], "Brightness", 4)
  soft(I[275], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[275], "Drag", 3.689)
  soft(I[275], "Enabled", true)
  soft(I[275], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[275], "LightEmission", 0.6)
  soft(I[275], "LightInfluence", 0)
  soft(I[275], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[275], "Rate", 0)
  soft(I[275], "Rotation", NumberRange.new(90, 90))
  soft(I[275], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[275], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[275], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.576, 0.216), NumberSequenceKeypoint.new(0.5, 0.432, 0.144), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[275], "Speed", NumberRange.new(7.9681, 17.5298))
  soft(I[275], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[275].Texture = tex(assets, "sim:spark_needle")
  I[275].Rate = 0
  I[275].Parent = I[272]
  I[276] = Instance.new("Part"); I[276].Name = "AnvilFDust"
  I[276]:SetAttribute("SimPath", "AnvilFDust")
  soft(I[276], "CFrame", CFrame.new(1, 1.86, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[276], "Size", Vector3.new(1.44, 0.5, 1.44))
  soft(I[276], "Transparency", 1)
  I[276].Anchored = true; I[276].CanCollide = false; I[276].CanQuery = false; I[276].CanTouch = false; I[276].CastShadow = false
  I[276].Parent = folder
  I[277] = Instance.new("ParticleEmitter"); I[277].Name = "Puffs"
  I[277]:SetAttribute("SimPath", "AnvilFDust.Puffs")
  soft(I[277], "Brightness", 4)
  soft(I[277], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[277], "Drag", 2.213)
  soft(I[277], "Enabled", true)
  soft(I[277], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[277], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[277], "FlipbookBlendFrames", false)
  soft(I[277], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[277], "LightInfluence", 0.2)
  soft(I[277], "Rate", 0)
  soft(I[277], "Rotation", NumberRange.new(0, 360))
  soft(I[277], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[277], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[277], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.252, 0.072), NumberSequenceKeypoint.new(1, 0.684, 0.144)}))
  soft(I[277], "Speed", NumberRange.new(3.7185, 7.4369))
  I[277].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[277], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[277].Rate = 0
  I[277].Parent = I[276]
  I[278] = Instance.new("Part"); I[278].Name = "Swing"
  I[278]:SetAttribute("SimPath", "Swing")
  soft(I[278], "CFrame", CFrame.new(3.6, 8.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[278], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[278], "Transparency", 1)
  I[278].Anchored = true; I[278].CanCollide = false; I[278].CanQuery = false; I[278].CanTouch = false; I[278].CastShadow = false
  I[278].Parent = folder
  I[279] = Instance.new("Attachment"); I[279].Name = "T0"
  I[279]:SetAttribute("SimPath", "Swing.T0")
  soft(I[279], "CFrame", CFrame.new(0, 1.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[279].Parent = I[278]
  I[280] = Instance.new("Attachment"); I[280].Name = "T1"
  I[280]:SetAttribute("SimPath", "Swing.T1")
  soft(I[280], "CFrame", CFrame.new(0, -1.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[280].Parent = I[278]
  I[281] = Instance.new("Trail"); I[281].Name = "Trail"
  I[281]:SetAttribute("SimPath", "Swing.Trail")
  soft(I[281], "Brightness", 4)
  soft(I[281], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[281], "Enabled", true)
  soft(I[281], "FaceCamera", true)
  soft(I[281], "Lifetime", 0.266)
  soft(I[281], "LightEmission", 0.3)
  soft(I[281], "LightInfluence", 0)
  soft(I[281], "MinLength", 0.05)
  I[281].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[281], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[281], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[281].Parent = I[278]
  I[282] = Instance.new("Part"); I[282].Name = "Blow"
  I[282]:SetAttribute("SimPath", "Blow")
  soft(I[282], "CFrame", CFrame.new(1, 2, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[282], "Size", Vector3.new(1.68, 1.68, 1.68))
  soft(I[282], "Transparency", 1)
  soft(I[282], "Shape", Enum.PartType.Ball)
  I[282].Anchored = true; I[282].CanCollide = false; I[282].CanQuery = false; I[282].CanTouch = false; I[282].CastShadow = false
  I[282].Parent = folder
  I[283] = Instance.new("Attachment"); I[283].Name = "A"
  I[283]:SetAttribute("SimPath", "Blow.A")
  soft(I[283], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[283].Parent = I[282]
  I[284] = Instance.new("ParticleEmitter"); I[284].Name = "Flash"
  I[284]:SetAttribute("SimPath", "Blow.A.Flash")
  soft(I[284], "Brightness", 4)
  soft(I[284], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[284], "Enabled", true)
  soft(I[284], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[284], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[284], "FlipbookStartRandom", true)
  soft(I[284], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[284], "LightEmission", 1)
  soft(I[284], "LightInfluence", 0)
  soft(I[284], "Rate", 0)
  soft(I[284], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.625, 0), NumberSequenceKeypoint.new(1, 4.725, 0)}))
  soft(I[284], "Speed", NumberRange.new(0, 0))
  I[284].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[284], "ZOffset", 6)
  I[284].Rate = 0
  I[284].Parent = I[283]
  I[285] = Instance.new("ParticleEmitter"); I[285].Name = "Burst"
  I[285]:SetAttribute("SimPath", "Blow.A.Burst")
  soft(I[285], "Brightness", 8)
  soft(I[285], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[285], "Enabled", true)
  soft(I[285], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[285], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[285], "FlipbookBlendFrames", false)
  soft(I[285], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[285], "LightInfluence", 0)
  soft(I[285], "Rate", 0)
  soft(I[285], "Rotation", NumberRange.new(0, 360))
  soft(I[285], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.15, 0), NumberSequenceKeypoint.new(1, 7.875, 0)}))
  soft(I[285], "Speed", NumberRange.new(0, 0))
  I[285].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[285], "ZOffset", 3)
  I[285].Rate = 0
  I[285].Parent = I[283]
  I[286] = Instance.new("ParticleEmitter"); I[286].Name = "Dark"
  I[286]:SetAttribute("SimPath", "Blow.A.Dark")
  soft(I[286], "Brightness", 3)
  soft(I[286], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[286], "Enabled", true)
  soft(I[286], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[286], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[286], "FlipbookBlendFrames", false)
  soft(I[286], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[286], "LightInfluence", 0)
  soft(I[286], "Rate", 0)
  soft(I[286], "Rotation", NumberRange.new(0, 360))
  soft(I[286], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.2, 0), NumberSequenceKeypoint.new(1, 8.925, 0)}))
  soft(I[286], "Speed", NumberRange.new(0, 0))
  I[286].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[286], "ZOffset", 0.5)
  I[286].Rate = 0
  I[286].Parent = I[283]
  I[287] = Instance.new("ParticleEmitter"); I[287].Name = "Bolt"
  I[287]:SetAttribute("SimPath", "Blow.A.Bolt")
  soft(I[287], "Brightness", 6)
  soft(I[287], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[287], "Enabled", true)
  soft(I[287], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[287], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[287], "FlipbookStartRandom", true)
  soft(I[287], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[287], "LightEmission", 1)
  soft(I[287], "LightInfluence", 0)
  soft(I[287], "Rate", 0)
  soft(I[287], "Rotation", NumberRange.new(0, 360))
  soft(I[287], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.675, 1.05), NumberSequenceKeypoint.new(1, 6.3, 1.575)}))
  soft(I[287], "Speed", NumberRange.new(0, 0))
  I[287].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[287], "ZOffset", 4)
  I[287].Rate = 0
  I[287].Parent = I[283]
  I[288] = Instance.new("ParticleEmitter"); I[288].Name = "Needles"
  I[288]:SetAttribute("SimPath", "Blow.Needles")
  soft(I[288], "Brightness", 4.5)
  soft(I[288], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[288], "Drag", 3.689)
  soft(I[288], "Enabled", true)
  soft(I[288], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[288], "LightEmission", 0.5)
  soft(I[288], "LightInfluence", 0)
  soft(I[288], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[288], "Rate", 0)
  soft(I[288], "Rotation", NumberRange.new(90, 90))
  soft(I[288], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[288], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.3125, 0.4725), NumberSequenceKeypoint.new(0.6, 0.8925, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[288], "Speed", NumberRange.new(32.5364, 63.5235))
  soft(I[288], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[288].Texture = tex(assets, "sim:spark_needle")
  soft(I[288], "ZOffset", 2)
  I[288].Rate = 0
  I[288].Parent = I[282]
  I[289] = Instance.new("ParticleEmitter"); I[289].Name = "Fire"
  I[289]:SetAttribute("SimPath", "Blow.Fire")
  soft(I[289], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[289], "Brightness", 7)
  soft(I[289], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[289], "Drag", 2.951)
  soft(I[289], "Enabled", true)
  soft(I[289], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[289], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[289], "FlipbookBlendFrames", false)
  soft(I[289], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[289], "LightInfluence", 0)
  soft(I[289], "Rate", 0)
  soft(I[289], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[289], "Rotation", NumberRange.new(0, 360))
  soft(I[289], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[289], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.84, 0), NumberSequenceKeypoint.new(0.3, 2.625, 0.735), NumberSequenceKeypoint.new(1, 0.63, 0)}))
  soft(I[289], "Speed", NumberRange.new(6.9721, 18.5923))
  I[289].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[289], "ZOffset", 1.5)
  I[289].Rate = 0
  I[289].Parent = I[282]
  I[290] = Instance.new("ParticleEmitter"); I[290].Name = "Smoke"
  I[290]:SetAttribute("SimPath", "Blow.Smoke")
  soft(I[290], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[290], "Brightness", 3)
  soft(I[290], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[290], "Drag", 2.213)
  soft(I[290], "Enabled", true)
  soft(I[290], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[290], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[290], "FlipbookBlendFrames", false)
  soft(I[290], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[290], "LightInfluence", 0.1)
  soft(I[290], "Rate", 0)
  soft(I[290], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[290], "Rotation", NumberRange.new(0, 360))
  soft(I[290], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[290], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.05, 0), NumberSequenceKeypoint.new(1, 3.4125, 0.7875)}))
  soft(I[290], "Speed", NumberRange.new(4.6481, 11.6202))
  I[290].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[290], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[290], "ZOffset", -1)
  I[290].Rate = 0
  I[290].Parent = I[282]
  I[291] = Instance.new("Part"); I[291].Name = "BlowSky"
  I[291]:SetAttribute("SimPath", "BlowSky")
  soft(I[291], "CFrame", CFrame.new(1, 2, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[291], "Size", Vector3.new(1, 1, 1))
  soft(I[291], "Transparency", 1)
  I[291].Anchored = true; I[291].CanCollide = false; I[291].CanQuery = false; I[291].CanTouch = false; I[291].CastShadow = false
  I[291].Parent = folder
  I[292] = Instance.new("Attachment"); I[292].Name = "A"
  I[292]:SetAttribute("SimPath", "BlowSky.A")
  soft(I[292], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[292].Parent = I[291]
  I[293] = Instance.new("ParticleEmitter"); I[293].Name = "Up"
  I[293]:SetAttribute("SimPath", "BlowSky.A.Up")
  soft(I[293], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[293], "Brightness", 4)
  soft(I[293], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[293], "Drag", 1.623)
  soft(I[293], "Enabled", true)
  soft(I[293], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[293], "LightEmission", 1)
  soft(I[293], "LightInfluence", 0)
  soft(I[293], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[293], "Rate", 0)
  soft(I[293], "Rotation", NumberRange.new(90, 90))
  soft(I[293], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.26, 0.4), NumberSequenceKeypoint.new(0.4, 0.7875, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[293], "Speed", NumberRange.new(26.339, 57.3261))
  soft(I[293], "SpreadAngle", Vector2.new(40, 40))
  soft(I[293], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[293].Texture = tex(assets, "sim:spark_needle")
  soft(I[293], "ZOffset", 1)
  I[293].Rate = 0
  I[293].Parent = I[292]
  I[294] = Instance.new("ParticleEmitter"); I[294].Name = "Drops"
  I[294]:SetAttribute("SimPath", "BlowSky.A.Drops")
  soft(I[294], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[294], "Brightness", 9)
  soft(I[294], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[294], "Drag", 0.738)
  soft(I[294], "Enabled", true)
  soft(I[294], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[294], "LightEmission", 1)
  soft(I[294], "LightInfluence", 0)
  soft(I[294], "Rate", 0)
  soft(I[294], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[294], "Speed", NumberRange.new(12.3948, 35.6352))
  soft(I[294], "SpreadAngle", Vector2.new(65, 65))
  I[294].Texture = tex(assets, "sim:glow_soft")
  I[294].Rate = 0
  I[294].Parent = I[292]
  I[295] = Instance.new("Part"); I[295].Name = "BlowF"
  I[295]:SetAttribute("SimPath", "BlowF")
  soft(I[295], "CFrame", CFrame.new(1, 0.45, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[295], "Size", Vector3.new(4.56, 0.1, 4.56))
  soft(I[295], "Transparency", 1)
  I[295].Anchored = true; I[295].CanCollide = false; I[295].CanQuery = false; I[295].CanTouch = false; I[295].CastShadow = false
  I[295].Parent = folder
  I[296] = Instance.new("Attachment"); I[296].Name = "A"
  I[296]:SetAttribute("SimPath", "BlowF.A")
  soft(I[296], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[296].Parent = I[295]
  I[297] = Instance.new("ParticleEmitter"); I[297].Name = "Ring0"
  I[297]:SetAttribute("SimPath", "BlowF.A.Ring0")
  soft(I[297], "Brightness", 5)
  soft(I[297], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[297], "Enabled", true)
  soft(I[297], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[297], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[297], "FlipbookBlendFrames", false)
  soft(I[297], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[297], "LightEmission", 0.2)
  soft(I[297], "LightInfluence", 0)
  soft(I[297], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[297], "Rate", 0)
  soft(I[297], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.8, 0), NumberSequenceKeypoint.new(1, 19, 0)}))
  soft(I[297], "Speed", NumberRange.new(0.0074, 0.0074))
  I[297].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[297], "ZOffset", 0.3)
  I[297].Rate = 0
  I[297].Parent = I[296]
  I[298] = Instance.new("ParticleEmitter"); I[298].Name = "Ring1"
  I[298]:SetAttribute("SimPath", "BlowF.A.Ring1")
  soft(I[298], "Brightness", 5)
  soft(I[298], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[298], "Enabled", true)
  soft(I[298], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[298], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[298], "FlipbookBlendFrames", false)
  soft(I[298], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[298], "LightEmission", 0.2)
  soft(I[298], "LightInfluence", 0)
  soft(I[298], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[298], "Rate", 0)
  soft(I[298], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.8, 0), NumberSequenceKeypoint.new(1, 14.82, 0)}))
  soft(I[298], "Speed", NumberRange.new(0.0074, 0.0074))
  I[298].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[298], "ZOffset", 0.25)
  I[298].Rate = 0
  I[298].Parent = I[296]
  I[299] = Instance.new("ParticleEmitter"); I[299].Name = "Race"
  I[299]:SetAttribute("SimPath", "BlowF.Race")
  soft(I[299], "Brightness", 4)
  soft(I[299], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[299], "Drag", 3.689)
  soft(I[299], "Enabled", true)
  soft(I[299], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[299], "LightEmission", 0.6)
  soft(I[299], "LightInfluence", 0)
  soft(I[299], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[299], "Rate", 0)
  soft(I[299], "Rotation", NumberRange.new(90, 90))
  soft(I[299], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[299], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[299], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.432, 0.912), NumberSequenceKeypoint.new(0.5, 1.824, 0.608), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[299], "Speed", NumberRange.new(33.6431, 74.0149))
  soft(I[299], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[299].Texture = tex(assets, "sim:spark_needle")
  I[299].Rate = 0
  I[299].Parent = I[295]
  I[300] = Instance.new("Part"); I[300].Name = "BlowFDust"
  I[300]:SetAttribute("SimPath", "BlowFDust")
  soft(I[300], "CFrame", CFrame.new(1, 3.02, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[300], "Size", Vector3.new(6.08, 0.5, 6.08))
  soft(I[300], "Transparency", 1)
  I[300].Anchored = true; I[300].CanCollide = false; I[300].CanQuery = false; I[300].CanTouch = false; I[300].CastShadow = false
  I[300].Parent = folder
  I[301] = Instance.new("ParticleEmitter"); I[301].Name = "Puffs"
  I[301]:SetAttribute("SimPath", "BlowFDust.Puffs")
  soft(I[301], "Brightness", 4)
  soft(I[301], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[301], "Drag", 2.213)
  soft(I[301], "Enabled", true)
  soft(I[301], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[301], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[301], "FlipbookBlendFrames", false)
  soft(I[301], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[301], "LightInfluence", 0.2)
  soft(I[301], "Rate", 0)
  soft(I[301], "Rotation", NumberRange.new(0, 360))
  soft(I[301], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[301], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[301], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.064, 0.304), NumberSequenceKeypoint.new(1, 2.888, 0.608)}))
  soft(I[301], "Speed", NumberRange.new(15.7001, 31.4003))
  I[301].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[301], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[301].Rate = 0
  I[301].Parent = I[300]
  I[302] = meshPart(assets, "sim:dome"); I[302].Name = "BlowFDome"
  I[302]:SetAttribute("SimPath", "BlowFDome")
  soft(I[302], "CFrame", CFrame.new(1, 0.1, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[302], "Size", Vector3.new(2, 1, 2))
  soft(I[302], "Color", Color3.new(1, 1, 1))
  soft(I[302], "Material", Enum.Material.SmoothPlastic)
  soft(I[302], "Transparency", 1)
  pcall(function() I[302].DoubleSided = true end)
  I[302].Anchored = true; I[302].CanCollide = false; I[302].CanQuery = false; I[302].CanTouch = false; I[302].CastShadow = false
  I[302].Parent = folder
  I[303] = Instance.new("SurfaceAppearance"); I[303].Name = "Look"
  I[303]:SetAttribute("SimPath", "BlowFDome.Look")
  soft(I[303], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[303], "Color", Color3.new(1, 0.62, 0.12))
  I[303].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[303], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[303], "EmissiveStrength", 2.5)
  soft(I[303], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[303].Parent = I[302]
  I[304] = meshPart(assets, "sim:dome"); I[304].Name = "BlowFShell"
  I[304]:SetAttribute("SimPath", "BlowFShell")
  soft(I[304], "CFrame", CFrame.new(1, 0.1, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[304], "Size", Vector3.new(2, 1, 2))
  soft(I[304], "Color", Color3.new(0.75, 0.2, 0.01))
  soft(I[304], "Material", Enum.Material.Neon)
  soft(I[304], "Transparency", 1)
  pcall(function() I[304].DoubleSided = true end)
  I[304].Anchored = true; I[304].CanCollide = false; I[304].CanQuery = false; I[304].CanTouch = false; I[304].CastShadow = false
  I[304].Parent = folder
  I[305] = Instance.new("Part"); I[305].Name = "BlowB"
  I[305]:SetAttribute("SimPath", "BlowB")
  soft(I[305], "CFrame", CFrame.new(1, 2.4, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[305], "Size", Vector3.new(1, 1, 1))
  soft(I[305], "Transparency", 1)
  I[305].Anchored = true; I[305].CanCollide = false; I[305].CanQuery = false; I[305].CanTouch = false; I[305].CastShadow = false
  I[305].Parent = folder
  I[306] = Instance.new("Attachment"); I[306].Name = "A"
  I[306]:SetAttribute("SimPath", "BlowB.A")
  soft(I[306], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[306].Parent = I[305]
  I[307] = Instance.new("ParticleEmitter"); I[307].Name = "Ring0"
  I[307]:SetAttribute("SimPath", "BlowB.A.Ring0")
  soft(I[307], "Brightness", 5)
  soft(I[307], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[307], "EmissionDirection", Enum.NormalId.Front)
  soft(I[307], "Enabled", true)
  soft(I[307], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[307], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[307], "FlipbookBlendFrames", false)
  soft(I[307], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[307], "LightEmission", 0.2)
  soft(I[307], "LightInfluence", 0)
  soft(I[307], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[307], "Rate", 0)
  soft(I[307], "Rotation", NumberRange.new(0, 360))
  soft(I[307], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(0.5, 6.375, 0), NumberSequenceKeypoint.new(1, 7.5, 0)}))
  soft(I[307], "Speed", NumberRange.new(0.0074, 0.0074))
  I[307].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[307], "ZOffset", 0.5)
  I[307].Rate = 0
  I[307].Parent = I[306]
  I[308] = Instance.new("ParticleEmitter"); I[308].Name = "Ring1"
  I[308]:SetAttribute("SimPath", "BlowB.A.Ring1")
  soft(I[308], "Brightness", 5)
  soft(I[308], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[308], "EmissionDirection", Enum.NormalId.Front)
  soft(I[308], "Enabled", true)
  soft(I[308], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[308], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[308], "FlipbookBlendFrames", false)
  soft(I[308], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[308], "LightEmission", 0.2)
  soft(I[308], "LightInfluence", 0)
  soft(I[308], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[308], "Rate", 0)
  soft(I[308], "Rotation", NumberRange.new(0, 360))
  soft(I[308], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.1, 0), NumberSequenceKeypoint.new(0.5, 8.925, 0), NumberSequenceKeypoint.new(1, 10.5, 0)}))
  soft(I[308], "Speed", NumberRange.new(0.0074, 0.0074))
  I[308].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[308], "ZOffset", 0.5)
  I[308].Rate = 0
  I[308].Parent = I[306]
  I[309] = Instance.new("ParticleEmitter"); I[309].Name = "Ring2"
  I[309]:SetAttribute("SimPath", "BlowB.A.Ring2")
  soft(I[309], "Brightness", 2.5)
  soft(I[309], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[309], "EmissionDirection", Enum.NormalId.Front)
  soft(I[309], "Enabled", true)
  soft(I[309], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[309], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[309], "FlipbookBlendFrames", false)
  soft(I[309], "Lifetime", NumberRange.new(0.75, 0.75))
  soft(I[309], "LightEmission", 0.2)
  soft(I[309], "LightInfluence", 0)
  soft(I[309], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[309], "Rate", 0)
  soft(I[309], "Rotation", NumberRange.new(0, 360))
  soft(I[309], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.7, 0), NumberSequenceKeypoint.new(0.5, 11.475, 0), NumberSequenceKeypoint.new(1, 13.5, 0)}))
  soft(I[309], "Speed", NumberRange.new(0.0074, 0.0074))
  I[309].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[309], "ZOffset", 0.5)
  I[309].Rate = 0
  I[309].Parent = I[306]
  I[310] = Instance.new("Part"); I[310].Name = "BlowP0"
  I[310]:SetAttribute("SimPath", "BlowP0")
  soft(I[310], "CFrame", CFrame.new(1, 0.4, -4.6, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[310], "Size", Vector3.new(1, 1, 1))
  soft(I[310], "Transparency", 1)
  I[310].Anchored = true; I[310].CanCollide = false; I[310].CanQuery = false; I[310].CanTouch = false; I[310].CastShadow = false
  I[310].Parent = folder
  I[311] = Instance.new("Attachment"); I[311].Name = "A"
  I[311]:SetAttribute("SimPath", "BlowP0.A")
  soft(I[311], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[311].Parent = I[310]
  I[312] = Instance.new("Part"); I[312].Name = "BlowP1"
  I[312]:SetAttribute("SimPath", "BlowP1")
  soft(I[312], "CFrame", CFrame.new(1, 26.4, -4.6, 0, -1, 0, 1, 0, 0, 0, 0, 1))
  soft(I[312], "Size", Vector3.new(1, 1, 1))
  soft(I[312], "Transparency", 1)
  I[312].Anchored = true; I[312].CanCollide = false; I[312].CanQuery = false; I[312].CanTouch = false; I[312].CastShadow = false
  I[312].Parent = folder
  I[313] = Instance.new("Attachment"); I[313].Name = "A"
  I[313]:SetAttribute("SimPath", "BlowP1.A")
  soft(I[313], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[313].Parent = I[312]
  I[314] = Instance.new("Beam"); I[314].Name = "BlowPOut"
  I[314]:SetAttribute("SimPath", "BlowPOut")
  soft(I[314], "Brightness", 4)
  soft(I[314], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[314], "Enabled", false)
  soft(I[314], "FaceCamera", true)
  soft(I[314], "LightEmission", 0.2)
  soft(I[314], "LightInfluence", 0)
  soft(I[314], "Segments", 24)
  I[314].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[314], "TextureLength", 9)
  soft(I[314], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[314], "TextureSpeed", 5)
  soft(I[314], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[314], "Width0", 2.16)
  soft(I[314], "Width1", 0.1)
  I[314].Parent = folder
  I[315] = Instance.new("Beam"); I[315].Name = "BlowPMid"
  I[315]:SetAttribute("SimPath", "BlowPMid")
  soft(I[315], "Brightness", 4)
  soft(I[315], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[315], "Enabled", false)
  soft(I[315], "FaceCamera", true)
  soft(I[315], "LightEmission", 0.3)
  soft(I[315], "LightInfluence", 0)
  soft(I[315], "Segments", 24)
  I[315].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[315], "TextureLength", 9)
  soft(I[315], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[315], "TextureSpeed", 5)
  soft(I[315], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[315], "Width0", 1.2096)
  soft(I[315], "Width1", 0.1)
  I[315].Parent = folder
  I[316] = Instance.new("Beam"); I[316].Name = "BlowPCore"
  I[316]:SetAttribute("SimPath", "BlowPCore")
  soft(I[316], "Brightness", 4)
  soft(I[316], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[316], "Enabled", false)
  soft(I[316], "FaceCamera", true)
  soft(I[316], "LightEmission", 1)
  soft(I[316], "LightInfluence", 0)
  soft(I[316], "Segments", 24)
  I[316].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[316], "TextureLength", 9)
  soft(I[316], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[316], "TextureSpeed", 5)
  soft(I[316], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[316], "Width0", 0.432)
  soft(I[316], "Width1", 0.1)
  I[316].Parent = folder
  I[317] = Instance.new("Part"); I[317].Name = "Born0"
  I[317]:SetAttribute("SimPath", "Born0")
  soft(I[317], "CFrame", CFrame.new(1, 2, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[317], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[317], "Transparency", 1)
  I[317].Anchored = true; I[317].CanCollide = false; I[317].CanQuery = false; I[317].CanTouch = false; I[317].CastShadow = false
  I[317].Parent = folder
  I[318] = Instance.new("Attachment"); I[318].Name = "T0"
  I[318]:SetAttribute("SimPath", "Born0.T0")
  soft(I[318], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[318].Parent = I[317]
  I[319] = Instance.new("Attachment"); I[319].Name = "T1"
  I[319]:SetAttribute("SimPath", "Born0.T1")
  soft(I[319], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[319].Parent = I[317]
  I[320] = Instance.new("Trail"); I[320].Name = "Trail"
  I[320]:SetAttribute("SimPath", "Born0.Trail")
  soft(I[320], "Brightness", 4)
  soft(I[320], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.85, 0.2, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.85, 0.2, 0.03))}))
  soft(I[320], "Enabled", true)
  soft(I[320], "FaceCamera", true)
  soft(I[320], "Lifetime", 0.465)
  soft(I[320], "LightEmission", 0.3)
  soft(I[320], "LightInfluence", 0)
  soft(I[320], "MinLength", 0.05)
  I[320].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[320], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[320], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[320].Parent = I[317]
  I[321] = Instance.new("Attachment"); I[321].Name = "H"
  I[321]:SetAttribute("SimPath", "Born0.H")
  soft(I[321], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[321].Parent = I[317]
  I[322] = Instance.new("ParticleEmitter"); I[322].Name = "Head"
  I[322]:SetAttribute("SimPath", "Born0.H.Head")
  soft(I[322], "Brightness", 3)
  soft(I[322], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[322], "Enabled", true)
  soft(I[322], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[322], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[322], "FlipbookStartRandom", true)
  soft(I[322], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[322], "LightEmission", 1)
  soft(I[322], "LightInfluence", 0)
  soft(I[322], "LockedToPart", true)
  soft(I[322], "Rate", 0)
  soft(I[322], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 0.55, 0)}))
  soft(I[322], "Speed", NumberRange.new(0, 0))
  I[322].Texture = tex(assets, "sim:impact_star4_2x2")
  I[322].Rate = 0
  I[322].Parent = I[321]
  I[323] = Instance.new("Part"); I[323].Name = "Born1"
  I[323]:SetAttribute("SimPath", "Born1")
  soft(I[323], "CFrame", CFrame.new(1, 2, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[323], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[323], "Transparency", 1)
  I[323].Anchored = true; I[323].CanCollide = false; I[323].CanQuery = false; I[323].CanTouch = false; I[323].CastShadow = false
  I[323].Parent = folder
  I[324] = Instance.new("Attachment"); I[324].Name = "T0"
  I[324]:SetAttribute("SimPath", "Born1.T0")
  soft(I[324], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[324].Parent = I[323]
  I[325] = Instance.new("Attachment"); I[325].Name = "T1"
  I[325]:SetAttribute("SimPath", "Born1.T1")
  soft(I[325], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[325].Parent = I[323]
  I[326] = Instance.new("Trail"); I[326].Name = "Trail"
  I[326]:SetAttribute("SimPath", "Born1.Trail")
  soft(I[326], "Brightness", 4)
  soft(I[326], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.02, 0.5, 0.46)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.5, 0.46))}))
  soft(I[326], "Enabled", true)
  soft(I[326], "FaceCamera", true)
  soft(I[326], "Lifetime", 0.465)
  soft(I[326], "LightEmission", 0.3)
  soft(I[326], "LightInfluence", 0)
  soft(I[326], "MinLength", 0.05)
  I[326].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[326], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[326], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[326].Parent = I[323]
  I[327] = Instance.new("Attachment"); I[327].Name = "H"
  I[327]:SetAttribute("SimPath", "Born1.H")
  soft(I[327], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[327].Parent = I[323]
  I[328] = Instance.new("ParticleEmitter"); I[328].Name = "Head"
  I[328]:SetAttribute("SimPath", "Born1.H.Head")
  soft(I[328], "Brightness", 3)
  soft(I[328], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[328], "Enabled", true)
  soft(I[328], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[328], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[328], "FlipbookStartRandom", true)
  soft(I[328], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[328], "LightEmission", 1)
  soft(I[328], "LightInfluence", 0)
  soft(I[328], "LockedToPart", true)
  soft(I[328], "Rate", 0)
  soft(I[328], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 0.55, 0)}))
  soft(I[328], "Speed", NumberRange.new(0, 0))
  I[328].Texture = tex(assets, "sim:impact_star4_2x2")
  I[328].Rate = 0
  I[328].Parent = I[327]
  I[329] = Instance.new("Part"); I[329].Name = "Born2"
  I[329]:SetAttribute("SimPath", "Born2")
  soft(I[329], "CFrame", CFrame.new(1, 2, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[329], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[329], "Transparency", 1)
  I[329].Anchored = true; I[329].CanCollide = false; I[329].CanQuery = false; I[329].CanTouch = false; I[329].CastShadow = false
  I[329].Parent = folder
  I[330] = Instance.new("Attachment"); I[330].Name = "T0"
  I[330]:SetAttribute("SimPath", "Born2.T0")
  soft(I[330], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[330].Parent = I[329]
  I[331] = Instance.new("Attachment"); I[331].Name = "T1"
  I[331]:SetAttribute("SimPath", "Born2.T1")
  soft(I[331], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[331].Parent = I[329]
  I[332] = Instance.new("Trail"); I[332].Name = "Trail"
  I[332]:SetAttribute("SimPath", "Born2.Trail")
  soft(I[332], "Brightness", 4)
  soft(I[332], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.85, 0.42, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(0.85, 0.42, 0.06))}))
  soft(I[332], "Enabled", true)
  soft(I[332], "FaceCamera", true)
  soft(I[332], "Lifetime", 0.465)
  soft(I[332], "LightEmission", 0.3)
  soft(I[332], "LightInfluence", 0)
  soft(I[332], "MinLength", 0.05)
  I[332].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[332], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[332], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[332].Parent = I[329]
  I[333] = Instance.new("Attachment"); I[333].Name = "H"
  I[333]:SetAttribute("SimPath", "Born2.H")
  soft(I[333], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[333].Parent = I[329]
  I[334] = Instance.new("ParticleEmitter"); I[334].Name = "Head"
  I[334]:SetAttribute("SimPath", "Born2.H.Head")
  soft(I[334], "Brightness", 3)
  soft(I[334], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[334], "Enabled", true)
  soft(I[334], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[334], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[334], "FlipbookStartRandom", true)
  soft(I[334], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[334], "LightEmission", 1)
  soft(I[334], "LightInfluence", 0)
  soft(I[334], "LockedToPart", true)
  soft(I[334], "Rate", 0)
  soft(I[334], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0), NumberSequenceKeypoint.new(1, 0.55, 0)}))
  soft(I[334], "Speed", NumberRange.new(0, 0))
  I[334].Texture = tex(assets, "sim:impact_star4_2x2")
  I[334].Rate = 0
  I[334].Parent = I[333]
  I[335] = meshPart(assets, "sim:of_hoop"); I[335].Name = "World0Rail"
  I[335]:SetAttribute("SimPath", "World0Rail")
  soft(I[335], "CFrame", CFrame.new(0, 3.6, 0, 0.9511, -0.309, 0, 0.309, 0.9511, 0, 0, 0, 1))
  soft(I[335], "Size", Vector3.new(7.4, 0.09, 7.4))
  soft(I[335], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[335], "Material", Enum.Material.Neon)
  soft(I[335], "Transparency", 1)
  pcall(function() I[335].DoubleSided = true end)
  I[335].Anchored = true; I[335].CanCollide = false; I[335].CanQuery = false; I[335].CanTouch = false; I[335].CastShadow = false
  I[335].Parent = folder
  I[336] = Instance.new("Part"); I[336].Name = "World0"
  I[336]:SetAttribute("SimPath", "World0")
  soft(I[336], "CFrame", CFrame.new(3.519, 4.743, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[336], "Size", Vector3.new(0.7, 0.7, 0.7))
  soft(I[336], "Color", Color3.new(0.85, 0.2, 0.03))
  soft(I[336], "Material", Enum.Material.Neon)
  soft(I[336], "Transparency", 1)
  soft(I[336], "Shape", Enum.PartType.Ball)
  I[336].Anchored = true; I[336].CanCollide = false; I[336].CanQuery = false; I[336].CanTouch = false; I[336].CastShadow = false
  I[336].Parent = folder
  I[337] = Instance.new("Attachment"); I[337].Name = "T0"
  I[337]:SetAttribute("SimPath", "World0.T0")
  soft(I[337], "CFrame", CFrame.new(0, 0.28, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[337].Parent = I[336]
  I[338] = Instance.new("Attachment"); I[338].Name = "T1"
  I[338]:SetAttribute("SimPath", "World0.T1")
  soft(I[338], "CFrame", CFrame.new(0, -0.28, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[338].Parent = I[336]
  I[339] = Instance.new("Trail"); I[339].Name = "Trail"
  I[339]:SetAttribute("SimPath", "World0.Trail")
  soft(I[339], "Brightness", 3)
  soft(I[339], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.85, 0.2, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.85, 0.2, 0.03))}))
  soft(I[339], "Enabled", true)
  soft(I[339], "FaceCamera", true)
  soft(I[339], "Lifetime", 0.664)
  soft(I[339], "LightEmission", 0.3)
  soft(I[339], "LightInfluence", 0)
  soft(I[339], "MinLength", 0.05)
  I[339].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[339], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[339], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[339].Parent = I[336]
  I[340] = Instance.new("Attachment"); I[340].Name = "A"
  I[340]:SetAttribute("SimPath", "World0.A")
  soft(I[340], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[340].Parent = I[336]
  I[341] = Instance.new("ParticleEmitter"); I[341].Name = "Halo"
  I[341]:SetAttribute("SimPath", "World0.A.Halo")
  soft(I[341], "Brightness", 1.2)
  soft(I[341], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.2, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.85, 0.2, 0.03))}))
  soft(I[341], "Enabled", true)
  soft(I[341], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[341], "LightEmission", 1)
  soft(I[341], "LightInfluence", 0)
  soft(I[341], "LockedToPart", true)
  soft(I[341], "Rate", 0)
  soft(I[341], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.84, 0), NumberSequenceKeypoint.new(1, 0.84, 0)}))
  soft(I[341], "Speed", NumberRange.new(0, 0))
  I[341].Texture = tex(assets, "sim:glow_soft")
  soft(I[341], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.5, 0.6, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[341], "ZOffset", -1)
  I[341].Rate = 0
  I[341].Parent = I[340]
  I[342] = Instance.new("ParticleEmitter"); I[342].Name = "Dust"
  I[342]:SetAttribute("SimPath", "World0.A.Dust")
  soft(I[342], "Brightness", 6)
  soft(I[342], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.85, 0.2, 0.03))}))
  soft(I[342], "Enabled", true)
  soft(I[342], "Lifetime", NumberRange.new(0.75, 1.35))
  soft(I[342], "LightEmission", 1)
  soft(I[342], "LightInfluence", 0)
  soft(I[342], "Rate", 0)
  soft(I[342], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.175, 0.07), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[342], "Speed", NumberRange.new(0.2213, 0.8853))
  soft(I[342], "SpreadAngle", Vector2.new(180, 180))
  I[342].Texture = tex(assets, "sim:glow_soft")
  I[342].Rate = 0
  I[342].Parent = I[340]
  I[343] = meshPart(assets, "sim:of_hoop"); I[343].Name = "World1Rail"
  I[343]:SetAttribute("SimPath", "World1Rail")
  soft(I[343], "CFrame", CFrame.new(0, 3.6, 0, 0.9272, 0.3746, 0, -0.3746, 0.9272, 0, 0, 0, 1))
  soft(I[343], "Size", Vector3.new(8.8, 0.09, 8.8))
  soft(I[343], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[343], "Material", Enum.Material.Neon)
  soft(I[343], "Transparency", 1)
  pcall(function() I[343].DoubleSided = true end)
  I[343].Anchored = true; I[343].CanCollide = false; I[343].CanQuery = false; I[343].CanTouch = false; I[343].CastShadow = false
  I[343].Parent = folder
  I[344] = Instance.new("Part"); I[344].Name = "World1"
  I[344]:SetAttribute("SimPath", "World1")
  soft(I[344], "CFrame", CFrame.new(-2.622, 4.659, 3.371, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[344], "Size", Vector3.new(0.55, 0.55, 0.55))
  soft(I[344], "Color", Color3.new(0.02, 0.5, 0.46))
  soft(I[344], "Material", Enum.Material.Neon)
  soft(I[344], "Transparency", 1)
  soft(I[344], "Shape", Enum.PartType.Ball)
  I[344].Anchored = true; I[344].CanCollide = false; I[344].CanQuery = false; I[344].CanTouch = false; I[344].CastShadow = false
  I[344].Parent = folder
  I[345] = Instance.new("Attachment"); I[345].Name = "T0"
  I[345]:SetAttribute("SimPath", "World1.T0")
  soft(I[345], "CFrame", CFrame.new(0, 0.22, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[345].Parent = I[344]
  I[346] = Instance.new("Attachment"); I[346].Name = "T1"
  I[346]:SetAttribute("SimPath", "World1.T1")
  soft(I[346], "CFrame", CFrame.new(0, -0.22, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[346].Parent = I[344]
  I[347] = Instance.new("Trail"); I[347].Name = "Trail"
  I[347]:SetAttribute("SimPath", "World1.Trail")
  soft(I[347], "Brightness", 3)
  soft(I[347], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.02, 0.5, 0.46)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.5, 0.46))}))
  soft(I[347], "Enabled", true)
  soft(I[347], "FaceCamera", true)
  soft(I[347], "Lifetime", 0.664)
  soft(I[347], "LightEmission", 0.3)
  soft(I[347], "LightInfluence", 0)
  soft(I[347], "MinLength", 0.05)
  I[347].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[347], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[347], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[347].Parent = I[344]
  I[348] = Instance.new("Attachment"); I[348].Name = "A"
  I[348]:SetAttribute("SimPath", "World1.A")
  soft(I[348], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[348].Parent = I[344]
  I[349] = Instance.new("ParticleEmitter"); I[349].Name = "Halo"
  I[349]:SetAttribute("SimPath", "World1.A.Halo")
  soft(I[349], "Brightness", 1.2)
  soft(I[349], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.02, 0.5, 0.46)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.5, 0.46))}))
  soft(I[349], "Enabled", true)
  soft(I[349], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[349], "LightEmission", 1)
  soft(I[349], "LightInfluence", 0)
  soft(I[349], "LockedToPart", true)
  soft(I[349], "Rate", 0)
  soft(I[349], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.66, 0), NumberSequenceKeypoint.new(1, 0.66, 0)}))
  soft(I[349], "Speed", NumberRange.new(0, 0))
  I[349].Texture = tex(assets, "sim:glow_soft")
  soft(I[349], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.5, 0.6, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[349], "ZOffset", -1)
  I[349].Rate = 0
  I[349].Parent = I[348]
  I[350] = Instance.new("ParticleEmitter"); I[350].Name = "Dust"
  I[350]:SetAttribute("SimPath", "World1.A.Dust")
  soft(I[350], "Brightness", 6)
  soft(I[350], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.5, 0.46))}))
  soft(I[350], "Enabled", true)
  soft(I[350], "Lifetime", NumberRange.new(0.75, 1.35))
  soft(I[350], "LightEmission", 1)
  soft(I[350], "LightInfluence", 0)
  soft(I[350], "Rate", 0)
  soft(I[350], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1375, 0.055), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[350], "Speed", NumberRange.new(0.2213, 0.8853))
  soft(I[350], "SpreadAngle", Vector2.new(180, 180))
  I[350].Texture = tex(assets, "sim:glow_soft")
  I[350].Rate = 0
  I[350].Parent = I[348]
  I[351] = meshPart(assets, "sim:of_hoop"); I[351].Name = "World2Rail"
  I[351]:SetAttribute("SimPath", "World2Rail")
  soft(I[351], "CFrame", CFrame.new(0, 3.6, 0, 0.9903, -0.1392, 0, 0.1392, 0.9903, 0, 0, 0, 1))
  soft(I[351], "Size", Vector3.new(10.2, 0.09, 10.2))
  soft(I[351], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[351], "Material", Enum.Material.Neon)
  soft(I[351], "Transparency", 1)
  pcall(function() I[351].DoubleSided = true end)
  I[351].Anchored = true; I[351].CanCollide = false; I[351].CanQuery = false; I[351].CanTouch = false; I[351].CastShadow = false
  I[351].Parent = folder
  I[352] = Instance.new("Part"); I[352].Name = "World2"
  I[352]:SetAttribute("SimPath", "World2")
  soft(I[352], "CFrame", CFrame.new(-1.727, 3.357, -4.792, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[352], "Size", Vector3.new(0.85, 0.85, 0.85))
  soft(I[352], "Color", Color3.new(0.85, 0.42, 0.06))
  soft(I[352], "Material", Enum.Material.Neon)
  soft(I[352], "Transparency", 1)
  soft(I[352], "Shape", Enum.PartType.Ball)
  I[352].Anchored = true; I[352].CanCollide = false; I[352].CanQuery = false; I[352].CanTouch = false; I[352].CastShadow = false
  I[352].Parent = folder
  I[353] = Instance.new("Attachment"); I[353].Name = "T0"
  I[353]:SetAttribute("SimPath", "World2.T0")
  soft(I[353], "CFrame", CFrame.new(0, 0.34, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[353].Parent = I[352]
  I[354] = Instance.new("Attachment"); I[354].Name = "T1"
  I[354]:SetAttribute("SimPath", "World2.T1")
  soft(I[354], "CFrame", CFrame.new(0, -0.34, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[354].Parent = I[352]
  I[355] = Instance.new("Trail"); I[355].Name = "Trail"
  I[355]:SetAttribute("SimPath", "World2.Trail")
  soft(I[355], "Brightness", 3)
  soft(I[355], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.85, 0.42, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(0.85, 0.42, 0.06))}))
  soft(I[355], "Enabled", true)
  soft(I[355], "FaceCamera", true)
  soft(I[355], "Lifetime", 0.664)
  soft(I[355], "LightEmission", 0.3)
  soft(I[355], "LightInfluence", 0)
  soft(I[355], "MinLength", 0.05)
  I[355].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[355], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[355], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[355].Parent = I[352]
  I[356] = Instance.new("Attachment"); I[356].Name = "A"
  I[356]:SetAttribute("SimPath", "World2.A")
  soft(I[356], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[356].Parent = I[352]
  I[357] = Instance.new("ParticleEmitter"); I[357].Name = "Halo"
  I[357]:SetAttribute("SimPath", "World2.A.Halo")
  soft(I[357], "Brightness", 1.2)
  soft(I[357], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.42, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(0.85, 0.42, 0.06))}))
  soft(I[357], "Enabled", true)
  soft(I[357], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[357], "LightEmission", 1)
  soft(I[357], "LightInfluence", 0)
  soft(I[357], "LockedToPart", true)
  soft(I[357], "Rate", 0)
  soft(I[357], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.02, 0), NumberSequenceKeypoint.new(1, 1.02, 0)}))
  soft(I[357], "Speed", NumberRange.new(0, 0))
  I[357].Texture = tex(assets, "sim:glow_soft")
  soft(I[357], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.5, 0.6, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[357], "ZOffset", -1)
  I[357].Rate = 0
  I[357].Parent = I[356]
  I[358] = Instance.new("ParticleEmitter"); I[358].Name = "Dust"
  I[358]:SetAttribute("SimPath", "World2.A.Dust")
  soft(I[358], "Brightness", 6)
  soft(I[358], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.85, 0.42, 0.06))}))
  soft(I[358], "Enabled", true)
  soft(I[358], "Lifetime", NumberRange.new(0.75, 1.35))
  soft(I[358], "LightEmission", 1)
  soft(I[358], "LightInfluence", 0)
  soft(I[358], "Rate", 0)
  soft(I[358], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2125, 0.085), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[358], "Speed", NumberRange.new(0.2213, 0.8853))
  soft(I[358], "SpreadAngle", Vector2.new(180, 180))
  I[358].Texture = tex(assets, "sim:glow_soft")
  I[358].Rate = 0
  I[358].Parent = I[356]
  I[359] = meshPart(assets, "sim:of_gear_a"); I[359].Name = "Gear0"
  I[359]:SetAttribute("SimPath", "Gear0")
  soft(I[359], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[359], "Size", Vector3.new(1.9933, 0.3295, 1.9727))
  soft(I[359], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[359], "Material", Enum.Material.SmoothPlastic)
  soft(I[359], "Transparency", 1)
  pcall(function() I[359].DoubleSided = true end)
  I[359].Anchored = true; I[359].CanCollide = false; I[359].CanQuery = false; I[359].CanTouch = false; I[359].CastShadow = false
  I[359].Parent = folder
  I[360] = Instance.new("ParticleEmitter"); I[360].Name = "Tail"
  I[360]:SetAttribute("SimPath", "Gear0.Tail")
  soft(I[360], "Brightness", 3)
  soft(I[360], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[360], "Enabled", true)
  soft(I[360], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[360], "LightEmission", 1)
  soft(I[360], "LightInfluence", 0)
  soft(I[360], "Rate", 0)
  soft(I[360], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3994, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[360], "Speed", NumberRange.new(0, 0))
  I[360].Texture = tex(assets, "sim:glow_soft")
  I[360].Rate = 0
  I[360].Parent = I[359]
  I[361] = meshPart(assets, "sim:of_gear_a"); I[361].Name = "Gear0Glow"
  I[361]:SetAttribute("SimPath", "Gear0Glow")
  soft(I[361], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[361], "Size", Vector3.new(2.0929, 0.346, 2.0713))
  soft(I[361], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[361], "Material", Enum.Material.Neon)
  soft(I[361], "Transparency", 1)
  pcall(function() I[361].DoubleSided = true end)
  I[361].Anchored = true; I[361].CanCollide = false; I[361].CanQuery = false; I[361].CanTouch = false; I[361].CastShadow = false
  I[361].Parent = folder
  I[362] = meshPart(assets, "sim:of_gear_b"); I[362].Name = "Gear1"
  I[362]:SetAttribute("SimPath", "Gear1")
  soft(I[362], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[362], "Size", Vector3.new(2.301, 0.3458, 2.301))
  soft(I[362], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[362], "Material", Enum.Material.SmoothPlastic)
  soft(I[362], "Transparency", 1)
  pcall(function() I[362].DoubleSided = true end)
  I[362].Anchored = true; I[362].CanCollide = false; I[362].CanQuery = false; I[362].CanTouch = false; I[362].CastShadow = false
  I[362].Parent = folder
  I[363] = Instance.new("ParticleEmitter"); I[363].Name = "Tail"
  I[363]:SetAttribute("SimPath", "Gear1.Tail")
  soft(I[363], "Brightness", 3)
  soft(I[363], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[363], "Enabled", true)
  soft(I[363], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[363], "LightEmission", 1)
  soft(I[363], "LightInfluence", 0)
  soft(I[363], "Rate", 0)
  soft(I[363], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4611, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[363], "Speed", NumberRange.new(0, 0))
  I[363].Texture = tex(assets, "sim:glow_soft")
  I[363].Rate = 0
  I[363].Parent = I[362]
  I[364] = meshPart(assets, "sim:of_gear_b"); I[364].Name = "Gear1Glow"
  I[364]:SetAttribute("SimPath", "Gear1Glow")
  soft(I[364], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[364], "Size", Vector3.new(2.416, 0.3631, 2.416))
  soft(I[364], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[364], "Material", Enum.Material.Neon)
  soft(I[364], "Transparency", 1)
  pcall(function() I[364].DoubleSided = true end)
  I[364].Anchored = true; I[364].CanCollide = false; I[364].CanQuery = false; I[364].CanTouch = false; I[364].CastShadow = false
  I[364].Parent = folder
  I[365] = meshPart(assets, "sim:of_gear_a"); I[365].Name = "Gear2"
  I[365]:SetAttribute("SimPath", "Gear2")
  soft(I[365], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[365], "Size", Vector3.new(1.8172, 0.3004, 1.7984))
  soft(I[365], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[365], "Material", Enum.Material.SmoothPlastic)
  soft(I[365], "Transparency", 1)
  pcall(function() I[365].DoubleSided = true end)
  I[365].Anchored = true; I[365].CanCollide = false; I[365].CanQuery = false; I[365].CanTouch = false; I[365].CastShadow = false
  I[365].Parent = folder
  I[366] = Instance.new("ParticleEmitter"); I[366].Name = "Tail"
  I[366]:SetAttribute("SimPath", "Gear2.Tail")
  soft(I[366], "Brightness", 3)
  soft(I[366], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[366], "Enabled", true)
  soft(I[366], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[366], "LightEmission", 1)
  soft(I[366], "LightInfluence", 0)
  soft(I[366], "Rate", 0)
  soft(I[366], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3641, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[366], "Speed", NumberRange.new(0, 0))
  I[366].Texture = tex(assets, "sim:glow_soft")
  I[366].Rate = 0
  I[366].Parent = I[365]
  I[367] = meshPart(assets, "sim:of_gear_a"); I[367].Name = "Gear2Glow"
  I[367]:SetAttribute("SimPath", "Gear2Glow")
  soft(I[367], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[367], "Size", Vector3.new(1.9081, 0.3154, 1.8884))
  soft(I[367], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[367], "Material", Enum.Material.Neon)
  soft(I[367], "Transparency", 1)
  pcall(function() I[367].DoubleSided = true end)
  I[367].Anchored = true; I[367].CanCollide = false; I[367].CanQuery = false; I[367].CanTouch = false; I[367].CastShadow = false
  I[367].Parent = folder
  I[368] = meshPart(assets, "sim:of_gear_b"); I[368].Name = "Gear3"
  I[368]:SetAttribute("SimPath", "Gear3")
  soft(I[368], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[368], "Size", Vector3.new(1.3961, 0.2098, 1.3961))
  soft(I[368], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[368], "Material", Enum.Material.SmoothPlastic)
  soft(I[368], "Transparency", 1)
  pcall(function() I[368].DoubleSided = true end)
  I[368].Anchored = true; I[368].CanCollide = false; I[368].CanQuery = false; I[368].CanTouch = false; I[368].CastShadow = false
  I[368].Parent = folder
  I[369] = Instance.new("ParticleEmitter"); I[369].Name = "Tail"
  I[369]:SetAttribute("SimPath", "Gear3.Tail")
  soft(I[369], "Brightness", 3)
  soft(I[369], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[369], "Enabled", true)
  soft(I[369], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[369], "LightEmission", 1)
  soft(I[369], "LightInfluence", 0)
  soft(I[369], "Rate", 0)
  soft(I[369], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2798, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[369], "Speed", NumberRange.new(0, 0))
  I[369].Texture = tex(assets, "sim:glow_soft")
  I[369].Rate = 0
  I[369].Parent = I[368]
  I[370] = meshPart(assets, "sim:of_gear_b"); I[370].Name = "Gear3Glow"
  I[370]:SetAttribute("SimPath", "Gear3Glow")
  soft(I[370], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[370], "Size", Vector3.new(1.4659, 0.2203, 1.4659))
  soft(I[370], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[370], "Material", Enum.Material.Neon)
  soft(I[370], "Transparency", 1)
  pcall(function() I[370].DoubleSided = true end)
  I[370].Anchored = true; I[370].CanCollide = false; I[370].CanQuery = false; I[370].CanTouch = false; I[370].CastShadow = false
  I[370].Parent = folder
  I[371] = meshPart(assets, "sim:of_gear_a"); I[371].Name = "Gear4"
  I[371]:SetAttribute("SimPath", "Gear4")
  soft(I[371], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[371], "Size", Vector3.new(2.1742, 0.3594, 2.1518))
  soft(I[371], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[371], "Material", Enum.Material.SmoothPlastic)
  soft(I[371], "Transparency", 1)
  pcall(function() I[371].DoubleSided = true end)
  I[371].Anchored = true; I[371].CanCollide = false; I[371].CanQuery = false; I[371].CanTouch = false; I[371].CastShadow = false
  I[371].Parent = folder
  I[372] = Instance.new("ParticleEmitter"); I[372].Name = "Tail"
  I[372]:SetAttribute("SimPath", "Gear4.Tail")
  soft(I[372], "Brightness", 3)
  soft(I[372], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[372], "Enabled", true)
  soft(I[372], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[372], "LightEmission", 1)
  soft(I[372], "LightInfluence", 0)
  soft(I[372], "Rate", 0)
  soft(I[372], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4357, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[372], "Speed", NumberRange.new(0, 0))
  I[372].Texture = tex(assets, "sim:glow_soft")
  I[372].Rate = 0
  I[372].Parent = I[371]
  I[373] = meshPart(assets, "sim:of_gear_a"); I[373].Name = "Gear4Glow"
  I[373]:SetAttribute("SimPath", "Gear4Glow")
  soft(I[373], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[373], "Size", Vector3.new(2.2829, 0.3774, 2.2594))
  soft(I[373], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[373], "Material", Enum.Material.Neon)
  soft(I[373], "Transparency", 1)
  pcall(function() I[373].DoubleSided = true end)
  I[373].Anchored = true; I[373].CanCollide = false; I[373].CanQuery = false; I[373].CanTouch = false; I[373].CastShadow = false
  I[373].Parent = folder
  I[374] = meshPart(assets, "sim:of_gear_b"); I[374].Name = "Gear5"
  I[374]:SetAttribute("SimPath", "Gear5")
  soft(I[374], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[374], "Size", Vector3.new(1.9764, 0.297, 1.9764))
  soft(I[374], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[374], "Material", Enum.Material.SmoothPlastic)
  soft(I[374], "Transparency", 1)
  pcall(function() I[374].DoubleSided = true end)
  I[374].Anchored = true; I[374].CanCollide = false; I[374].CanQuery = false; I[374].CanTouch = false; I[374].CastShadow = false
  I[374].Parent = folder
  I[375] = Instance.new("ParticleEmitter"); I[375].Name = "Tail"
  I[375]:SetAttribute("SimPath", "Gear5.Tail")
  soft(I[375], "Brightness", 3)
  soft(I[375], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[375], "Enabled", true)
  soft(I[375], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[375], "LightEmission", 1)
  soft(I[375], "LightInfluence", 0)
  soft(I[375], "Rate", 0)
  soft(I[375], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3961, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[375], "Speed", NumberRange.new(0, 0))
  I[375].Texture = tex(assets, "sim:glow_soft")
  I[375].Rate = 0
  I[375].Parent = I[374]
  I[376] = meshPart(assets, "sim:of_gear_b"); I[376].Name = "Gear5Glow"
  I[376]:SetAttribute("SimPath", "Gear5Glow")
  soft(I[376], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[376], "Size", Vector3.new(2.0752, 0.3119, 2.0752))
  soft(I[376], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[376], "Material", Enum.Material.Neon)
  soft(I[376], "Transparency", 1)
  pcall(function() I[376].DoubleSided = true end)
  I[376].Anchored = true; I[376].CanCollide = false; I[376].CanQuery = false; I[376].CanTouch = false; I[376].CastShadow = false
  I[376].Parent = folder
  I[377] = meshPart(assets, "sim:of_gear_a"); I[377].Name = "Gear6"
  I[377]:SetAttribute("SimPath", "Gear6")
  soft(I[377], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[377], "Size", Vector3.new(1.8205, 0.301, 1.8017))
  soft(I[377], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[377], "Material", Enum.Material.SmoothPlastic)
  soft(I[377], "Transparency", 1)
  pcall(function() I[377].DoubleSided = true end)
  I[377].Anchored = true; I[377].CanCollide = false; I[377].CanQuery = false; I[377].CanTouch = false; I[377].CastShadow = false
  I[377].Parent = folder
  I[378] = Instance.new("ParticleEmitter"); I[378].Name = "Tail"
  I[378]:SetAttribute("SimPath", "Gear6.Tail")
  soft(I[378], "Brightness", 3)
  soft(I[378], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[378], "Enabled", true)
  soft(I[378], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[378], "LightEmission", 1)
  soft(I[378], "LightInfluence", 0)
  soft(I[378], "Rate", 0)
  soft(I[378], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3648, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[378], "Speed", NumberRange.new(0, 0))
  I[378].Texture = tex(assets, "sim:glow_soft")
  I[378].Rate = 0
  I[378].Parent = I[377]
  I[379] = meshPart(assets, "sim:of_gear_a"); I[379].Name = "Gear6Glow"
  I[379]:SetAttribute("SimPath", "Gear6Glow")
  soft(I[379], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[379], "Size", Vector3.new(1.9115, 0.316, 1.8918))
  soft(I[379], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[379], "Material", Enum.Material.Neon)
  soft(I[379], "Transparency", 1)
  pcall(function() I[379].DoubleSided = true end)
  I[379].Anchored = true; I[379].CanCollide = false; I[379].CanQuery = false; I[379].CanTouch = false; I[379].CastShadow = false
  I[379].Parent = folder
  I[380] = meshPart(assets, "sim:of_gear_b"); I[380].Name = "Gear7"
  I[380]:SetAttribute("SimPath", "Gear7")
  soft(I[380], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[380], "Size", Vector3.new(2.4111, 0.3624, 2.4111))
  soft(I[380], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[380], "Material", Enum.Material.SmoothPlastic)
  soft(I[380], "Transparency", 1)
  pcall(function() I[380].DoubleSided = true end)
  I[380].Anchored = true; I[380].CanCollide = false; I[380].CanQuery = false; I[380].CanTouch = false; I[380].CastShadow = false
  I[380].Parent = folder
  I[381] = Instance.new("ParticleEmitter"); I[381].Name = "Tail"
  I[381]:SetAttribute("SimPath", "Gear7.Tail")
  soft(I[381], "Brightness", 3)
  soft(I[381], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[381], "Enabled", true)
  soft(I[381], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[381], "LightEmission", 1)
  soft(I[381], "LightInfluence", 0)
  soft(I[381], "Rate", 0)
  soft(I[381], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4832, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[381], "Speed", NumberRange.new(0, 0))
  I[381].Texture = tex(assets, "sim:glow_soft")
  I[381].Rate = 0
  I[381].Parent = I[380]
  I[382] = meshPart(assets, "sim:of_gear_b"); I[382].Name = "Gear7Glow"
  I[382]:SetAttribute("SimPath", "Gear7Glow")
  soft(I[382], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[382], "Size", Vector3.new(2.5317, 0.3805, 2.5317))
  soft(I[382], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[382], "Material", Enum.Material.Neon)
  soft(I[382], "Transparency", 1)
  pcall(function() I[382].DoubleSided = true end)
  I[382].Anchored = true; I[382].CanCollide = false; I[382].CanQuery = false; I[382].CanTouch = false; I[382].CastShadow = false
  I[382].Parent = folder
  I[383] = meshPart(assets, "sim:of_gear_a"); I[383].Name = "Gear8"
  I[383]:SetAttribute("SimPath", "Gear8")
  soft(I[383], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[383], "Size", Vector3.new(2.4302, 0.4018, 2.4051))
  soft(I[383], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[383], "Material", Enum.Material.SmoothPlastic)
  soft(I[383], "Transparency", 1)
  pcall(function() I[383].DoubleSided = true end)
  I[383].Anchored = true; I[383].CanCollide = false; I[383].CanQuery = false; I[383].CanTouch = false; I[383].CastShadow = false
  I[383].Parent = folder
  I[384] = Instance.new("ParticleEmitter"); I[384].Name = "Tail"
  I[384]:SetAttribute("SimPath", "Gear8.Tail")
  soft(I[384], "Brightness", 3)
  soft(I[384], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[384], "Enabled", true)
  soft(I[384], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[384], "LightEmission", 1)
  soft(I[384], "LightInfluence", 0)
  soft(I[384], "Rate", 0)
  soft(I[384], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.487, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[384], "Speed", NumberRange.new(0, 0))
  I[384].Texture = tex(assets, "sim:glow_soft")
  I[384].Rate = 0
  I[384].Parent = I[383]
  I[385] = meshPart(assets, "sim:of_gear_a"); I[385].Name = "Gear8Glow"
  I[385]:SetAttribute("SimPath", "Gear8Glow")
  soft(I[385], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[385], "Size", Vector3.new(2.5517, 0.4219, 2.5254))
  soft(I[385], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[385], "Material", Enum.Material.Neon)
  soft(I[385], "Transparency", 1)
  pcall(function() I[385].DoubleSided = true end)
  I[385].Anchored = true; I[385].CanCollide = false; I[385].CanQuery = false; I[385].CanTouch = false; I[385].CastShadow = false
  I[385].Parent = folder
  I[386] = meshPart(assets, "sim:of_gear_b"); I[386].Name = "Gear9"
  I[386]:SetAttribute("SimPath", "Gear9")
  soft(I[386], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[386], "Size", Vector3.new(1.4835, 0.223, 1.4835))
  soft(I[386], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[386], "Material", Enum.Material.SmoothPlastic)
  soft(I[386], "Transparency", 1)
  pcall(function() I[386].DoubleSided = true end)
  I[386].Anchored = true; I[386].CanCollide = false; I[386].CanQuery = false; I[386].CanTouch = false; I[386].CastShadow = false
  I[386].Parent = folder
  I[387] = Instance.new("ParticleEmitter"); I[387].Name = "Tail"
  I[387]:SetAttribute("SimPath", "Gear9.Tail")
  soft(I[387], "Brightness", 3)
  soft(I[387], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[387], "Enabled", true)
  soft(I[387], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[387], "LightEmission", 1)
  soft(I[387], "LightInfluence", 0)
  soft(I[387], "Rate", 0)
  soft(I[387], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2973, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[387], "Speed", NumberRange.new(0, 0))
  I[387].Texture = tex(assets, "sim:glow_soft")
  I[387].Rate = 0
  I[387].Parent = I[386]
  I[388] = meshPart(assets, "sim:of_gear_b"); I[388].Name = "Gear9Glow"
  I[388]:SetAttribute("SimPath", "Gear9Glow")
  soft(I[388], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[388], "Size", Vector3.new(1.5577, 0.2341, 1.5577))
  soft(I[388], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[388], "Material", Enum.Material.Neon)
  soft(I[388], "Transparency", 1)
  pcall(function() I[388].DoubleSided = true end)
  I[388].Anchored = true; I[388].CanCollide = false; I[388].CanQuery = false; I[388].CanTouch = false; I[388].CastShadow = false
  I[388].Parent = folder
  I[389] = meshPart(assets, "sim:of_gear_a"); I[389].Name = "Gear10"
  I[389]:SetAttribute("SimPath", "Gear10")
  soft(I[389], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[389], "Size", Vector3.new(1.5942, 0.2636, 1.5778))
  soft(I[389], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[389], "Material", Enum.Material.SmoothPlastic)
  soft(I[389], "Transparency", 1)
  pcall(function() I[389].DoubleSided = true end)
  I[389].Anchored = true; I[389].CanCollide = false; I[389].CanQuery = false; I[389].CanTouch = false; I[389].CastShadow = false
  I[389].Parent = folder
  I[390] = Instance.new("ParticleEmitter"); I[390].Name = "Tail"
  I[390]:SetAttribute("SimPath", "Gear10.Tail")
  soft(I[390], "Brightness", 3)
  soft(I[390], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[390], "Enabled", true)
  soft(I[390], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[390], "LightEmission", 1)
  soft(I[390], "LightInfluence", 0)
  soft(I[390], "Rate", 0)
  soft(I[390], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3195, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[390], "Speed", NumberRange.new(0, 0))
  I[390].Texture = tex(assets, "sim:glow_soft")
  I[390].Rate = 0
  I[390].Parent = I[389]
  I[391] = meshPart(assets, "sim:of_gear_a"); I[391].Name = "Gear10Glow"
  I[391]:SetAttribute("SimPath", "Gear10Glow")
  soft(I[391], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[391], "Size", Vector3.new(1.674, 0.2767, 1.6567))
  soft(I[391], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[391], "Material", Enum.Material.Neon)
  soft(I[391], "Transparency", 1)
  pcall(function() I[391].DoubleSided = true end)
  I[391].Anchored = true; I[391].CanCollide = false; I[391].CanQuery = false; I[391].CanTouch = false; I[391].CastShadow = false
  I[391].Parent = folder
  I[392] = meshPart(assets, "sim:of_gear_b"); I[392].Name = "Gear11"
  I[392]:SetAttribute("SimPath", "Gear11")
  soft(I[392], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[392], "Size", Vector3.new(1.9685, 0.2958, 1.9685))
  soft(I[392], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[392], "Material", Enum.Material.SmoothPlastic)
  soft(I[392], "Transparency", 1)
  pcall(function() I[392].DoubleSided = true end)
  I[392].Anchored = true; I[392].CanCollide = false; I[392].CanQuery = false; I[392].CanTouch = false; I[392].CastShadow = false
  I[392].Parent = folder
  I[393] = Instance.new("ParticleEmitter"); I[393].Name = "Tail"
  I[393]:SetAttribute("SimPath", "Gear11.Tail")
  soft(I[393], "Brightness", 3)
  soft(I[393], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[393], "Enabled", true)
  soft(I[393], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[393], "LightEmission", 1)
  soft(I[393], "LightInfluence", 0)
  soft(I[393], "Rate", 0)
  soft(I[393], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3945, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[393], "Speed", NumberRange.new(0, 0))
  I[393].Texture = tex(assets, "sim:glow_soft")
  I[393].Rate = 0
  I[393].Parent = I[392]
  I[394] = meshPart(assets, "sim:of_gear_b"); I[394].Name = "Gear11Glow"
  I[394]:SetAttribute("SimPath", "Gear11Glow")
  soft(I[394], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[394], "Size", Vector3.new(2.0669, 0.3106, 2.0669))
  soft(I[394], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[394], "Material", Enum.Material.Neon)
  soft(I[394], "Transparency", 1)
  pcall(function() I[394].DoubleSided = true end)
  I[394].Anchored = true; I[394].CanCollide = false; I[394].CanQuery = false; I[394].CanTouch = false; I[394].CastShadow = false
  I[394].Parent = folder
  I[395] = meshPart(assets, "sim:of_bolt"); I[395].Name = "GearBolt0"
  I[395]:SetAttribute("SimPath", "GearBolt0")
  soft(I[395], "CFrame", CFrame.new(0.0531, 3.622, 0.1247, 0.9164, 0, 0.4002, -0.2843, -0.7039, 0.6509, 0.2817, -0.7103, -0.6451))
  soft(I[395], "Size", Vector3.new(0.3612, 0.5506, 0.4171))
  soft(I[395], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[395], "Material", Enum.Material.SmoothPlastic)
  soft(I[395], "Transparency", 1)
  pcall(function() I[395].DoubleSided = true end)
  I[395].Anchored = true; I[395].CanCollide = false; I[395].CanQuery = false; I[395].CanTouch = false; I[395].CastShadow = false
  I[395].Parent = folder
  I[396] = meshPart(assets, "sim:of_bolt"); I[396].Name = "GearBolt1"
  I[396]:SetAttribute("SimPath", "GearBolt1")
  soft(I[396], "CFrame", CFrame.new(0.0278, 3.8448, 0.2057, 0.0517, 0, -0.9987, -0.391, 0.9202, -0.0202, 0.9189, 0.3916, 0.0476))
  soft(I[396], "Size", Vector3.new(0.4922, 0.7502, 0.5683))
  soft(I[396], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[396], "Material", Enum.Material.SmoothPlastic)
  soft(I[396], "Transparency", 1)
  pcall(function() I[396].DoubleSided = true end)
  I[396].Anchored = true; I[396].CanCollide = false; I[396].CanQuery = false; I[396].CanTouch = false; I[396].CastShadow = false
  I[396].Parent = folder
  I[397] = meshPart(assets, "sim:of_bolt"); I[397].Name = "GearBolt2"
  I[397]:SetAttribute("SimPath", "GearBolt2")
  soft(I[397], "CFrame", CFrame.new(0.5227, 3.9273, -0.4831, 0.2059, 0, 0.9786, 0.738, 0.6567, -0.1553, -0.6427, 0.7541, 0.1352))
  soft(I[397], "Size", Vector3.new(0.4042, 0.6161, 0.4667))
  soft(I[397], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[397], "Material", Enum.Material.SmoothPlastic)
  soft(I[397], "Transparency", 1)
  pcall(function() I[397].DoubleSided = true end)
  I[397].Anchored = true; I[397].CanCollide = false; I[397].CanQuery = false; I[397].CanTouch = false; I[397].CastShadow = false
  I[397].Parent = folder
  I[398] = meshPart(assets, "sim:of_bolt"); I[398].Name = "GearBolt3"
  I[398]:SetAttribute("SimPath", "GearBolt3")
  soft(I[398], "CFrame", CFrame.new(0.4277, 3.9946, 0.2055, 0.6405, 0, -0.768, -0.6563, 0.5193, -0.5474, 0.3988, 0.8546, 0.3326))
  soft(I[398], "Size", Vector3.new(0.5048, 0.7695, 0.5829))
  soft(I[398], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[398], "Material", Enum.Material.SmoothPlastic)
  soft(I[398], "Transparency", 1)
  pcall(function() I[398].DoubleSided = true end)
  I[398].Anchored = true; I[398].CanCollide = false; I[398].CanQuery = false; I[398].CanTouch = false; I[398].CastShadow = false
  I[398].Parent = folder
  I[399] = meshPart(assets, "sim:of_bolt"); I[399].Name = "GearBolt4"
  I[399]:SetAttribute("SimPath", "GearBolt4")
  soft(I[399], "CFrame", CFrame.new(0.3607, 3.6463, -0.4191, 0.1178, 0, -0.993, -0.9555, -0.2723, -0.1133, -0.2704, 0.9622, -0.0321))
  soft(I[399], "Size", Vector3.new(0.3302, 0.5032, 0.3812))
  soft(I[399], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[399], "Material", Enum.Material.SmoothPlastic)
  soft(I[399], "Transparency", 1)
  pcall(function() I[399].DoubleSided = true end)
  I[399].Anchored = true; I[399].CanCollide = false; I[399].CanQuery = false; I[399].CanTouch = false; I[399].CastShadow = false
  I[399].Parent = folder
  I[400] = meshPart(assets, "sim:of_bolt"); I[400].Name = "GearBolt5"
  I[400]:SetAttribute("SimPath", "GearBolt5")
  soft(I[400], "CFrame", CFrame.new(0.1197, 3.4188, -0.3631, -0.7686, 0, -0.6397, -0.3497, -0.8373, 0.4202, -0.5356, 0.5467, 0.6436))
  soft(I[400], "Size", Vector3.new(0.3278, 0.4996, 0.3785))
  soft(I[400], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[400], "Material", Enum.Material.SmoothPlastic)
  soft(I[400], "Transparency", 1)
  pcall(function() I[400].DoubleSided = true end)
  I[400].Anchored = true; I[400].CanCollide = false; I[400].CanQuery = false; I[400].CanTouch = false; I[400].CastShadow = false
  I[400].Parent = folder
  I[401] = meshPart(assets, "sim:of_bolt"); I[401].Name = "GearBolt6"
  I[401]:SetAttribute("SimPath", "GearBolt6")
  soft(I[401], "CFrame", CFrame.new(0.1442, 3.9644, 0.0084, -0.1855, 0, -0.9827, -0.4117, -0.908, 0.0777, -0.8922, 0.419, 0.1684))
  soft(I[401], "Size", Vector3.new(0.428, 0.6524, 0.4942))
  soft(I[401], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[401], "Material", Enum.Material.SmoothPlastic)
  soft(I[401], "Transparency", 1)
  pcall(function() I[401].DoubleSided = true end)
  I[401].Anchored = true; I[401].CanCollide = false; I[401].CanQuery = false; I[401].CanTouch = false; I[401].CastShadow = false
  I[401].Parent = folder
  I[402] = meshPart(assets, "sim:of_bolt"); I[402].Name = "GearBolt7"
  I[402]:SetAttribute("SimPath", "GearBolt7")
  soft(I[402], "CFrame", CFrame.new(0.1528, 3.6798, 0.2151, -0.2672, 0, -0.9636, -0.7703, -0.6008, 0.2136, -0.579, 0.7994, 0.1605))
  soft(I[402], "Size", Vector3.new(0.3242, 0.4942, 0.3744))
  soft(I[402], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[402], "Material", Enum.Material.SmoothPlastic)
  soft(I[402], "Transparency", 1)
  pcall(function() I[402].DoubleSided = true end)
  I[402].Anchored = true; I[402].CanCollide = false; I[402].CanQuery = false; I[402].CanTouch = false; I[402].CastShadow = false
  I[402].Parent = folder
  I[403] = meshPart(assets, "sim:of_bolt"); I[403].Name = "GearBolt8"
  I[403]:SetAttribute("SimPath", "GearBolt8")
  soft(I[403], "CFrame", CFrame.new(0.1147, 3.5802, -0.1474, 0.9857, 0, 0.1683, -0.1667, 0.1395, 0.9761, -0.0235, -0.9902, 0.1375))
  soft(I[403], "Size", Vector3.new(0.3885, 0.5921, 0.4486))
  soft(I[403], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[403], "Material", Enum.Material.SmoothPlastic)
  soft(I[403], "Transparency", 1)
  pcall(function() I[403].DoubleSided = true end)
  I[403].Anchored = true; I[403].CanCollide = false; I[403].CanQuery = false; I[403].CanTouch = false; I[403].CastShadow = false
  I[403].Parent = folder
  I[404] = meshPart(assets, "sim:of_bolt"); I[404].Name = "GearBolt9"
  I[404]:SetAttribute("SimPath", "GearBolt9")
  soft(I[404], "CFrame", CFrame.new(0.4002, 3.6631, 0.4266, -0.5183, 0, 0.8552, 0.7476, 0.4857, 0.453, -0.4154, 0.8741, -0.2517))
  soft(I[404], "Size", Vector3.new(0.3811, 0.5809, 0.4401))
  soft(I[404], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[404], "Material", Enum.Material.SmoothPlastic)
  soft(I[404], "Transparency", 1)
  pcall(function() I[404].DoubleSided = true end)
  I[404].Anchored = true; I[404].CanCollide = false; I[404].CanQuery = false; I[404].CanTouch = false; I[404].CastShadow = false
  I[404].Parent = folder
  I[405] = meshPart(assets, "sim:of_bolt"); I[405].Name = "GearBolt10"
  I[405]:SetAttribute("SimPath", "GearBolt10")
  soft(I[405], "CFrame", CFrame.new(0.1703, 3.8838, -0.1857, -0.2605, 0, 0.9655, 0.7025, 0.686, 0.1895, -0.6623, 0.7276, -0.1787))
  soft(I[405], "Size", Vector3.new(0.4795, 0.7309, 0.5537))
  soft(I[405], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[405], "Material", Enum.Material.SmoothPlastic)
  soft(I[405], "Transparency", 1)
  pcall(function() I[405].DoubleSided = true end)
  I[405].Anchored = true; I[405].CanCollide = false; I[405].CanQuery = false; I[405].CanTouch = false; I[405].CastShadow = false
  I[405].Parent = folder
  I[406] = meshPart(assets, "sim:of_bolt"); I[406].Name = "GearBolt11"
  I[406]:SetAttribute("SimPath", "GearBolt11")
  soft(I[406], "CFrame", CFrame.new(-0.0788, 3.9701, 0.5129, -0.0281, 0, -0.9996, -0.9843, 0.1745, 0.0277, 0.1744, 0.9847, -0.0049))
  soft(I[406], "Size", Vector3.new(0.5169, 0.7879, 0.5969))
  soft(I[406], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[406], "Material", Enum.Material.SmoothPlastic)
  soft(I[406], "Transparency", 1)
  pcall(function() I[406].DoubleSided = true end)
  I[406].Anchored = true; I[406].CanCollide = false; I[406].CanQuery = false; I[406].CanTouch = false; I[406].CastShadow = false
  I[406].Parent = folder
  I[407] = Instance.new("Part"); I[407].Name = "Lamp"
  I[407]:SetAttribute("SimPath", "Lamp")
  soft(I[407], "CFrame", CFrame.new(0, 8, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[407], "Size", Vector3.new(1, 1, 1))
  soft(I[407], "Transparency", 1)
  I[407].Anchored = true; I[407].CanCollide = false; I[407].CanQuery = false; I[407].CanTouch = false; I[407].CastShadow = false
  I[407].Parent = folder
  I[408] = Instance.new("PointLight"); I[408].Name = "L"
  I[408]:SetAttribute("SimPath", "Lamp.L")
  soft(I[408], "Brightness", 0)
  soft(I[408], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[408], "Enabled", true)
  soft(I[408], "Range", 46)
  I[408].Parent = I[407]
  I[409] = Instance.new("Part"); I[409].Name = "Lamp2"
  I[409]:SetAttribute("SimPath", "Lamp2")
  soft(I[409], "CFrame", CFrame.new(1, 5, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[409], "Size", Vector3.new(1, 1, 1))
  soft(I[409], "Transparency", 1)
  I[409].Anchored = true; I[409].CanCollide = false; I[409].CanQuery = false; I[409].CanTouch = false; I[409].CastShadow = false
  I[409].Parent = folder
  I[410] = Instance.new("PointLight"); I[410].Name = "L"
  I[410]:SetAttribute("SimPath", "Lamp2.L")
  soft(I[410], "Brightness", 0)
  soft(I[410], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[410], "Enabled", true)
  soft(I[410], "Range", 34)
  I[410].Parent = I[409]
  I[411] = Instance.new("Part"); I[411].Name = "Late0"
  I[411]:SetAttribute("SimPath", "Late0")
  soft(I[411], "CFrame", CFrame.new(0, 1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[411], "Size", Vector3.new(10.8, 2.4, 10.8))
  soft(I[411], "Transparency", 1)
  I[411].Anchored = true; I[411].CanCollide = false; I[411].CanQuery = false; I[411].CanTouch = false; I[411].CastShadow = false
  I[411].Parent = folder
  I[412] = Instance.new("ParticleEmitter"); I[412].Name = "Mote"
  I[412]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[412], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[412], "Brightness", 6)
  soft(I[412], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[412], "Drag", 0.6)
  soft(I[412], "Enabled", true)
  soft(I[412], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[412], "LightEmission", 1)
  soft(I[412], "LightInfluence", 0)
  soft(I[412], "Rate", 0)
  soft(I[412], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[412], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.252, 0.096), NumberSequenceKeypoint.new(0.7, 0.18, 0.072), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[412], "Speed", NumberRange.new(0.4, 1.6))
  I[412].Texture = tex(assets, "sim:glow_soft")
  I[412].Rate = 0
  I[412].Parent = I[411]
  I[413] = Instance.new("ParticleEmitter"); I[413].Name = "Wink"
  I[413]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[413], "Brightness", 4)
  soft(I[413], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[413], "Enabled", true)
  soft(I[413], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[413], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[413], "FlipbookStartRandom", true)
  soft(I[413], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[413], "LightEmission", 0.9)
  soft(I[413], "LightInfluence", 0)
  soft(I[413], "Rate", 0)
  soft(I[413], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[413], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.9, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[413], "Speed", NumberRange.new(0.1, 0.1))
  I[413].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[413], "ZOffset", 2)
  I[413].Rate = 0
  I[413].Parent = I[411]
  I[414] = Instance.new("Part"); I[414].Name = "Late0Floor"
  I[414]:SetAttribute("SimPath", "Late0Floor")
  soft(I[414], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[414], "Size", Vector3.new(1, 1, 1))
  soft(I[414], "Transparency", 1)
  I[414].Anchored = true; I[414].CanCollide = false; I[414].CanQuery = false; I[414].CanTouch = false; I[414].CastShadow = false
  I[414].Parent = folder
  I[415] = Instance.new("Attachment"); I[415].Name = "A"
  I[415]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[415], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[415].Parent = I[414]
  I[416] = Instance.new("ParticleEmitter"); I[416].Name = "Ring"
  I[416]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[416], "Brightness", 4)
  soft(I[416], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[416], "Enabled", true)
  soft(I[416], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[416], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[416], "FlipbookBlendFrames", false)
  soft(I[416], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[416], "LightEmission", 0.4)
  soft(I[416], "LightInfluence", 0)
  soft(I[416], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[416], "Rate", 0)
  soft(I[416], "Rotation", NumberRange.new(0, 360))
  soft(I[416], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(0.4, 10.2, 0), NumberSequenceKeypoint.new(1, 14.4, 0)}))
  soft(I[416], "Speed", NumberRange.new(0.01, 0.01))
  I[416].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[416], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[416].Rate = 0
  I[416].Parent = I[415]
  I[417] = Instance.new("ParticleEmitter"); I[417].Name = "Pool"
  I[417]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[417], "Brightness", 2)
  soft(I[417], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[417], "Enabled", true)
  soft(I[417], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[417], "LightEmission", 0.8)
  soft(I[417], "LightInfluence", 0)
  soft(I[417], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[417], "Rate", 0)
  soft(I[417], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 7.2, 0), NumberSequenceKeypoint.new(1, 10.2, 0)}))
  soft(I[417], "Speed", NumberRange.new(0.01, 0.01))
  I[417].Texture = tex(assets, "sim:glow_falloff")
  soft(I[417], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[417].Rate = 0
  I[417].Parent = I[415]
  I[418] = Instance.new("Part"); I[418].Name = "Late1"
  I[418]:SetAttribute("SimPath", "Late1")
  soft(I[418], "CFrame", CFrame.new(0, 1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[418], "Size", Vector3.new(10.8, 2.4, 10.8))
  soft(I[418], "Transparency", 1)
  I[418].Anchored = true; I[418].CanCollide = false; I[418].CanQuery = false; I[418].CanTouch = false; I[418].CastShadow = false
  I[418].Parent = folder
  I[419] = Instance.new("ParticleEmitter"); I[419].Name = "Mote"
  I[419]:SetAttribute("SimPath", "Late1.Mote")
  soft(I[419], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[419], "Brightness", 6)
  soft(I[419], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[419], "Drag", 0.6)
  soft(I[419], "Enabled", true)
  soft(I[419], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[419], "LightEmission", 1)
  soft(I[419], "LightInfluence", 0)
  soft(I[419], "Rate", 0)
  soft(I[419], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[419], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.252, 0.096), NumberSequenceKeypoint.new(0.7, 0.18, 0.072), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[419], "Speed", NumberRange.new(0.4, 1.6))
  I[419].Texture = tex(assets, "sim:glow_soft")
  I[419].Rate = 0
  I[419].Parent = I[418]
  I[420] = Instance.new("ParticleEmitter"); I[420].Name = "Wink"
  I[420]:SetAttribute("SimPath", "Late1.Wink")
  soft(I[420], "Brightness", 4)
  soft(I[420], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[420], "Enabled", true)
  soft(I[420], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[420], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[420], "FlipbookStartRandom", true)
  soft(I[420], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[420], "LightEmission", 0.9)
  soft(I[420], "LightInfluence", 0)
  soft(I[420], "Rate", 0)
  soft(I[420], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[420], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.9, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[420], "Speed", NumberRange.new(0.1, 0.1))
  I[420].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[420], "ZOffset", 2)
  I[420].Rate = 0
  I[420].Parent = I[418]
  I[421] = Instance.new("Part"); I[421].Name = "Late1Floor"
  I[421]:SetAttribute("SimPath", "Late1Floor")
  soft(I[421], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[421], "Size", Vector3.new(1, 1, 1))
  soft(I[421], "Transparency", 1)
  I[421].Anchored = true; I[421].CanCollide = false; I[421].CanQuery = false; I[421].CanTouch = false; I[421].CastShadow = false
  I[421].Parent = folder
  I[422] = Instance.new("Attachment"); I[422].Name = "A"
  I[422]:SetAttribute("SimPath", "Late1Floor.A")
  soft(I[422], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[422].Parent = I[421]
  I[423] = Instance.new("ParticleEmitter"); I[423].Name = "Ring"
  I[423]:SetAttribute("SimPath", "Late1Floor.A.Ring")
  soft(I[423], "Brightness", 4)
  soft(I[423], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[423], "Enabled", true)
  soft(I[423], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[423], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[423], "FlipbookBlendFrames", false)
  soft(I[423], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[423], "LightEmission", 0.4)
  soft(I[423], "LightInfluence", 0)
  soft(I[423], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[423], "Rate", 0)
  soft(I[423], "Rotation", NumberRange.new(0, 360))
  soft(I[423], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(0.4, 10.2, 0), NumberSequenceKeypoint.new(1, 14.4, 0)}))
  soft(I[423], "Speed", NumberRange.new(0.01, 0.01))
  I[423].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[423], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[423].Rate = 0
  I[423].Parent = I[422]
  I[424] = Instance.new("ParticleEmitter"); I[424].Name = "Pool"
  I[424]:SetAttribute("SimPath", "Late1Floor.A.Pool")
  soft(I[424], "Brightness", 2)
  soft(I[424], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[424], "Enabled", true)
  soft(I[424], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[424], "LightEmission", 0.8)
  soft(I[424], "LightInfluence", 0)
  soft(I[424], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[424], "Rate", 0)
  soft(I[424], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 7.2, 0), NumberSequenceKeypoint.new(1, 10.2, 0)}))
  soft(I[424], "Speed", NumberRange.new(0.01, 0.01))
  I[424].Texture = tex(assets, "sim:glow_falloff")
  soft(I[424], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[424].Rate = 0
  I[424].Parent = I[422]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Throw.T0" then I[16].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Throw.T1" then I[16].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind0.T0" then I[37].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind0.T1" then I[37].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind1.T0" then I[41].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind1.T1" then I[41].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind2.T0" then I[45].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind2.T1" then I[45].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind3.T0" then I[49].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind3.T1" then I[49].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind4.T0" then I[53].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind4.T1" then I[53].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind5.T0" then I[57].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind5.T1" then I[57].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind6.T0" then I[61].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Wind6.T1" then I[61].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "GiantTail.T0" then I[68].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "GiantTail.T1" then I[68].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[163].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[163].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[164].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[164].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[165].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[165].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T0" then I[169].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist0.T1" then I[169].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T0" then I[173].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist1.T1" then I[173].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T0" then I[177].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist2.T1" then I[177].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T0" then I[181].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist3.T1" then I[181].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist4.T0" then I[185].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist4.T1" then I[185].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist5.T0" then I[189].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Twist5.T1" then I[189].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Swing.T0" then I[281].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Swing.T1" then I[281].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "BlowP0.A" then I[314].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "BlowP1.A" then I[314].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "BlowP0.A" then I[315].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "BlowP1.A" then I[315].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "BlowP0.A" then I[316].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "BlowP1.A" then I[316].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Born0.T0" then I[320].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Born0.T1" then I[320].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Born1.T0" then I[326].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Born1.T1" then I[326].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Born2.T0" then I[332].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Born2.T1" then I[332].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "World0.T0" then I[339].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "World0.T1" then I[339].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "World1.T0" then I[347].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "World1.T1" then I[347].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "World2.T0" then I[355].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "World2.T1" then I[355].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(12.5, 8.6, -22), Vector3.new(0, 6.4, 0)); cam.FieldOfView = 58 end
  task.delay(0.0440, function() local x = find(h, "Dial0"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.0440, function() local x = find(h, "Dial0"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.572, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(24, 0.05, 24)}):Play() end)
  task.delay(0.0440, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(65.455 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.1100, function() local x = find(h, "Throw.H.Head"); if not x then return end; x.Rate = 30 end)
  task.delay(0.1100, function() local x = find(h, "Throw.H.Head"); if not x then return end; x.Enabled = true task.delay(0.924, function() local x = find(h, "Throw.H.Head"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.1100, function() local x = find(h, "Throw"); local P = {Vector3.new(1, 1.6, -0.9), Vector3.new(1, 9, -0.6), Vector3.new(0.4, 21, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.924, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1100, function() local x = find(h, "Throw.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1100, function() local x = find(h, "Toss.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.1100, function() local x = find(h, "Toss.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.1100, function() local x = find(h, "Toss.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.1100, function() local x = find(h, "Toss.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.1100, function() local x = find(h, "Toss.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.1100, function() local x = find(h, "TossSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.1100, function() local x = find(h, "TossSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.1320, function() local x = find(h, "Toss.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.1980, function() local x = find(h, "Dial1"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.1980, function() local x = find(h, "Dial1"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.572, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(17.28, 0.05, 17.28)}):Play() end)
  task.delay(0.1980, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-163.636 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.2420, function() local x = find(h, "Toss.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.2640, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(65.455 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.2860, function() local x = find(h, "TossSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.3520, function() local x = find(h, "Dial2"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.3520, function() local x = find(h, "Dial2"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.572, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.64, 0.05, 8.64)}):Play() end)
  task.delay(0.3520, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(327.273 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.4180, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-163.636 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.4840, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(65.455 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.5720, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(327.273 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.6380, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-163.636 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.6600, function() local x = find(h, "Sky0"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.6600, function() local x = find(h, "Sky0"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.572, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(26, 0.05, 26)}):Play() end)
  task.delay(0.6600, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(81.818 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.7040, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(65.455 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.7700, function() local x = find(h, "Wind0"); local P = {Vector3.new(8, 0.4, 0), Vector3.new(7.612, 0.491, 1.618), Vector3.new(6.91, 0.582, 3.076), Vector3.new(5.943, 0.673, 4.318), Vector3.new(4.769, 0.764, 5.297), Vector3.new(3.455, 0.855, 5.983), Vector3.new(2.068, 0.945, 6.363), Vector3.new(0.677, 1.036, 6.437), Vector3.new(-0.654, 1.127, 6.22), Vector3.new(-1.865, 1.218, 5.741), Vector3.new(-2.909, 1.309, 5.039), Vector3.new(-3.747, 1.4, 4.162), Vector3.new(-4.354, 1.491, 3.163), Vector3.new(-4.717, 1.582, 2.1), Vector3.new(-4.837, 1.673, 1.028), Vector3.new(-4.727, 1.764, 0), Vector3.new(-4.411, 1.855, -0.937), Vector3.new(-3.92, 1.945, -1.745), Vector3.new(-3.295, 2.036, -2.394), Vector3.new(-2.579, 2.127, -2.864), Vector3.new(-1.818, 2.218, -3.149), Vector3.new(-1.056, 2.309, -3.251), Vector3.new(-0.334, 2.4, -3.182), Vector3.new(0.312, 2.491, -2.965), Vector3.new(0.854, 2.582, -2.628), Vector3.new(1.273, 2.673, -2.204), Vector3.new(1.557, 2.764, -1.73), Vector3.new(1.706, 2.855, -1.24), Vector3.new(1.727, 2.945, -0.769), Vector3.new(1.636, 3.036, -0.348), Vector3.new(1.455, 3.127, 0), Vector3.new(1.209, 3.218, 0.257), Vector3.new(0.93, 3.309, 0.414), Vector3.new(0.647, 3.4, 0.47)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.408, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7700, function() local x = find(h, "Wind0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7700, function() local x = find(h, "Wind2"); local P = {Vector3.new(-1.78, 0.4, 7.799), Vector3.new(-3.271, 0.491, 7.061), Vector3.new(-4.537, 0.582, 6.052), Vector3.new(-5.532, 0.673, 4.833), Vector3.new(-6.225, 0.764, 3.471), Vector3.new(-6.602, 0.855, 2.036), Vector3.new(-6.664, 0.945, 0.6), Vector3.new(-6.426, 1.036, -0.773), Vector3.new(-5.919, 1.127, -2.022), Vector3.new(-5.182, 1.218, -3.096), Vector3.new(-4.265, 1.309, -3.957), Vector3.new(-3.223, 1.4, -4.579), Vector3.new(-2.115, 1.491, -4.949), Vector3.new(-0.998, 1.582, -5.066), Vector3.new(0.074, 1.673, -4.945), Vector3.new(1.052, 1.764, -4.609), Vector3.new(1.895, 1.855, -4.091), Vector3.new(2.574, 1.945, -3.433), Vector3.new(3.067, 2.036, -2.68), Vector3.new(3.367, 2.127, -1.877), Vector3.new(3.475, 2.218, -1.072), Vector3.new(3.404, 2.309, -0.306), Vector3.new(3.177, 2.4, 0.382), Vector3.new(2.822, 2.491, 0.964), Vector3.new(2.372, 2.582, 1.417), Vector3.new(1.866, 2.673, 1.731), Vector3.new(1.34, 2.764, 1.903), Vector3.new(0.829, 2.855, 1.939), Vector3.new(0.365, 2.945, 1.855), Vector3.new(-0.025, 3.036, 1.673), Vector3.new(-0.324, 3.127, 1.418), Vector3.new(-0.52, 3.218, 1.122), Vector3.new(-0.611, 3.309, 0.815), Vector3.new(-0.602, 3.4, 0.526)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.408, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7700, function() local x = find(h, "Wind2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7700, function() local x = find(h, "Wind4"); local P = {Vector3.new(-7.208, 0.4, -3.471), Vector3.new(-6.156, 0.491, -4.76), Vector3.new(-4.891, 0.582, -5.77), Vector3.new(-3.481, 0.673, -6.468), Vector3.new(-1.999, 0.764, -6.841), Vector3.new(-0.516, 0.855, -6.89), Vector3.new(0.898, 0.945, -6.63), Vector3.new(2.183, 1.036, -6.093), Vector3.new(3.288, 1.127, -5.321), Vector3.new(4.172, 1.218, -4.363), Vector3.new(4.807, 1.309, -3.277), Vector3.new(5.182, 1.4, -2.124), Vector3.new(5.295, 1.491, -0.961), Vector3.new(5.161, 1.582, 0.154), Vector3.new(4.804, 1.673, 1.172), Vector3.new(4.259, 1.764, 2.051), Vector3.new(3.567, 1.855, 2.758), Vector3.new(2.775, 1.945, 3.273), Vector3.new(1.93, 2.036, 3.586), Vector3.new(1.081, 2.127, 3.7), Vector3.new(0.272, 2.218, 3.626), Vector3.new(-0.459, 2.309, 3.387), Vector3.new(-1.079, 2.4, 3.012), Vector3.new(-1.567, 2.491, 2.537), Vector3.new(-1.91, 2.582, 1.998), Vector3.new(-2.103, 2.673, 1.434), Vector3.new(-2.153, 2.764, 0.883), Vector3.new(-2.075, 2.855, 0.377), Vector3.new(-1.89, 2.945, -0.057), Vector3.new(-1.625, 3.036, -0.397), Vector3.new(-1.311, 3.127, -0.631), Vector3.new(-0.978, 3.218, -0.756), Vector3.new(-0.658, 3.309, -0.777), Vector3.new(-0.379, 3.4, -0.704)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.408, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7700, function() local x = find(h, "Wind4.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7700, function() local x = find(h, "Wind6"); local P = {Vector3.new(4.988, 0.4, -6.255), Vector3.new(6.011, 0.491, -4.942), Vector3.new(6.713, 0.582, -3.484), Vector3.new(7.081, 0.673, -1.954), Vector3.new(7.115, 0.764, -0.426), Vector3.new(6.832, 0.855, 1.03), Vector3.new(6.264, 0.945, 2.351), Vector3.new(5.455, 1.036, 3.485), Vector3.new(4.456, 1.127, 4.389), Vector3.new(3.325, 1.218, 5.038), Vector3.new(2.126, 1.309, 5.416), Vector3.new(0.917, 1.4, 5.524), Vector3.new(-0.241, 1.491, 5.376), Vector3.new(-1.299, 1.582, 4.998), Vector3.new(-2.212, 1.673, 4.423), Vector3.new(-2.947, 1.764, 3.696), Vector3.new(-3.483, 1.855, 2.864), Vector3.new(-3.809, 1.945, 1.977), Vector3.new(-3.926, 2.036, 1.083), Vector3.new(-3.848, 2.127, 0.231), Vector3.new(-3.596, 2.218, -0.542), Vector3.new(-3.2, 2.309, -1.201), Vector3.new(-2.697, 2.4, -1.723), Vector3.new(-2.124, 2.491, -2.093), Vector3.new(-1.522, 2.582, -2.306), Vector3.new(-0.93, 2.673, -2.369), Vector3.new(-0.381, 2.764, -2.296), Vector3.new(0.095, 2.855, -2.107), Vector3.new(0.476, 2.945, -1.83), Vector3.new(0.748, 3.036, -1.496), Vector3.new(0.907, 3.127, -1.137), Vector3.new(0.955, 3.218, -0.785), Vector3.new(0.904, 3.309, -0.469), Vector3.new(0.771, 3.4, -0.213)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.408, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7700, function() local x = find(h, "Wind6.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7920, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(327.273 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.8140, function() local x = find(h, "Sky1"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.8140, function() local x = find(h, "Sky1"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.572, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(18.72, 0.05, 18.72)}):Play() end)
  task.delay(0.8140, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-204.545 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.8360, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(81.818 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.8580, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-163.636 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.8800, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 97.88 end)
  task.delay(0.8800, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(1.232, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.8800, function() local x = find(h, "Wind1"); local P = {Vector3.new(4.988, 0.4, 6.255), Vector3.new(3.481, 0.491, 6.96), Vector3.new(1.903, 0.582, 7.32), Vector3.new(0.33, 0.673, 7.338), Vector3.new(-1.168, 0.764, 7.031), Vector3.new(-2.524, 0.855, 6.431), Vector3.new(-3.686, 0.945, 5.584), Vector3.new(-4.611, 1.036, 4.543), Vector3.new(-5.271, 1.127, 3.367), Vector3.new(-5.651, 1.218, 2.121), Vector3.new(-5.753, 1.309, 0.867), Vector3.new(-5.59, 1.4, -0.335), Vector3.new(-5.188, 1.491, -1.432), Vector3.new(-4.583, 1.582, -2.379), Vector3.new(-3.82, 1.673, -3.141), Vector3.new(-2.947, 1.764, -3.696), Vector3.new(-2.017, 1.855, -4.033), Vector3.new(-1.08, 1.945, -4.153), Vector3.new(-0.183, 2.036, -4.069), Vector3.new(0.631, 2.127, -3.802), Vector3.new(1.329, 2.218, -3.385), Vector3.new(1.883, 2.309, -2.853), Vector3.new(2.28, 2.4, -2.246), Vector3.new(2.513, 2.491, -1.605), Vector3.new(2.587, 2.582, -0.971), Vector3.new(2.517, 2.673, -0.379), Vector3.new(2.323, 2.764, 0.139), Vector3.new(2.033, 2.855, 0.561), Vector3.new(1.678, 2.945, 0.871), Vector3.new(1.292, 3.036, 1.062), Vector3.new(0.907, 3.127, 1.137), Vector3.new(0.553, 3.218, 1.106), Vector3.new(0.256, 3.309, 0.985), Vector3.new(0.036, 3.4, 0.799)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.374, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8800, function() local x = find(h, "Wind1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.8800, function() local x = find(h, "Wind3"); local P = {Vector3.new(-7.208, 0.4, 3.471), Vector3.new(-7.56, 0.491, 1.845), Vector3.new(-7.56, 0.582, 0.226), Vector3.new(-7.227, 0.673, -1.312), Vector3.new(-6.595, 0.764, -2.703), Vector3.new(-5.709, 0.855, -3.892), Vector3.new(-4.624, 0.945, -4.836), Vector3.new(-3.403, 1.036, -5.506), Vector3.new(-2.11, 1.127, -5.888), Vector3.new(-0.81, 1.218, -5.982), Vector3.new(0.435, 1.309, -5.802), Vector3.new(1.57, 1.4, -5.375), Vector3.new(2.55, 1.491, -4.739), Vector3.new(3.339, 1.582, -3.939), Vector3.new(3.912, 1.673, -3.025), Vector3.new(4.259, 1.764, -2.051), Vector3.new(4.381, 1.855, -1.069), Vector3.new(4.289, 1.945, -0.128), Vector3.new(4.007, 2.036, 0.727), Vector3.new(3.567, 2.127, 1.462), Vector3.new(3.005, 2.218, 2.048), Vector3.new(2.362, 2.309, 2.471), Vector3.new(1.682, 2.4, 2.722), Vector3.new(1.006, 2.491, 2.807), Vector3.new(0.371, 2.582, 2.739), Vector3.new(-0.19, 2.673, 2.538), Vector3.new(-0.653, 2.764, 2.234), Vector3.new(-0.999, 2.855, 1.857), Vector3.new(-1.223, 2.945, 1.442), Vector3.new(-1.323, 3.036, 1.023), Vector3.new(-1.311, 3.127, 0.631), Vector3.new(-1.201, 3.218, 0.293), Vector3.new(-1.018, 3.309, 0.03), Vector3.new(-0.787, 3.4, -0.143)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.374, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8800, function() local x = find(h, "Wind3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.8800, function() local x = find(h, "Wind5"); local P = {Vector3.new(-1.78, 0.4, -7.799), Vector3.new(-0.116, 0.491, -7.781), Vector3.new(1.462, 0.582, -7.421), Vector3.new(2.887, 0.673, -6.754), Vector3.new(4.103, 0.764, -5.828), Vector3.new(5.065, 0.855, -4.699), Vector3.new(5.744, 0.945, -3.432), Vector3.new(6.125, 1.036, -2.092), Vector3.new(6.21, 1.127, -0.747), Vector3.new(6.012, 1.218, 0.541), Vector3.new(5.56, 1.309, 1.715), Vector3.new(4.891, 1.4, 2.727), Vector3.new(4.053, 1.491, 3.541), Vector3.new(3.097, 1.582, 4.132), Vector3.new(2.079, 1.673, 4.487), Vector3.new(1.052, 1.764, 4.609), Vector3.new(0.067, 1.855, 4.509), Vector3.new(-0.829, 1.945, 4.21), Vector3.new(-1.601, 2.036, 3.745), Vector3.new(-2.219, 2.127, 3.152), Vector3.new(-2.666, 2.218, 2.473), Vector3.new(-2.934, 2.309, 1.753), Vector3.new(-3.028, 2.4, 1.034), Vector3.new(-2.96, 2.491, 0.356), Vector3.new(-2.753, 2.582, -0.248), Vector3.new(-2.432, 2.673, -0.75), Vector3.new(-2.033, 2.764, -1.133), Vector3.new(-1.588, 2.855, -1.388), Vector3.new(-1.134, 2.945, -1.513), Vector3.new(-0.703, 3.036, -1.518), Vector3.new(-0.324, 3.127, -1.418), Vector3.new(-0.018, 3.218, -1.236), Vector3.new(0.197, 3.309, -0.999), Vector3.new(0.314, 3.4, -0.736)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.374, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.8800, function() local x = find(h, "Wind5.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.9240, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(65.455 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.9680, function() local x = find(h, "Sky2"); if not x then return end; x.Transparency = 0.02 end)
  task.delay(0.9680, function() local x = find(h, "Sky2"); x.Size = Vector3.new(0.2, 0.05, 0.2); TweenService:Create(x, TweenInfo.new(0.572, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(9.36, 0.05, 9.36)}):Play() end)
  task.delay(0.9680, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(409.091 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(0.9900, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-204.545 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.0120, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(327.273 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.0120, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(81.818 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.0340, function() local x = find(h, "Throw.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.0780, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-163.636 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.1440, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(65.455 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.1440, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(409.091 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.1660, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-204.545 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.1880, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(81.818 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.2320, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(327.273 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.2980, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-163.636 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.3200, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(409.091 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.3420, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-204.545 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.3640, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(65.455 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.3640, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(81.818 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.3640, function() local x = find(h, "Giant"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3640, function() local x = find(h, "Giant"); TweenService:Create(x, TweenInfo.new(0.836, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.87, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 4.87, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.3640, function() local x = find(h, "GiantGlow"); if not x then return end; x.Transparency = 0.88 end)
  task.delay(1.3640, function() local x = find(h, "GiantGlow"); TweenService:Create(x, TweenInfo.new(0.836, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.87, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 4.87, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.3640, function() local x = find(h, "GiantTail"); local P = {Vector3.new(0, 32, 0), Vector3.new(0, 18, 0), Vector3.new(0, 4, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.836, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3640, function() local x = find(h, "GiantTail.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(1.4520, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(327.273 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.4960, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(409.091 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.5180, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-163.636 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.5180, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-204.545 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.5400, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(81.818 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.5840, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(65.455 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.6720, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(327.273 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.6720, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(409.091 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.6940, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-204.545 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.7160, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(81.818 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.7380, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-163.636 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.8040, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(65.455 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.8480, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(409.091 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.8700, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-204.545 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.8920, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(327.273 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.8920, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(81.818 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(1.9580, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-163.636 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(2.0240, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(65.455 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(2.0240, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(409.091 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(2.0460, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(-204.545 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(2.0680, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.11); local ang = math.rad(81.818 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.11 then c:Disconnect() end end) end)
  task.delay(2.1120, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.1015); local ang = math.rad(354.68 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.1015 then c:Disconnect() end end) end)
  task.delay(2.1780, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.076); local ang = math.rad(-236.842 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.076 then c:Disconnect() end end) end)
  task.delay(2.1780, function() local x = find(h, "Wind0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.1780, function() local x = find(h, "Wind2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.1780, function() local x = find(h, "Wind4.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.1780, function() local x = find(h, "Wind6.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.2000, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(666.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "GiantTail.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.2000, function() local x = find(h, "Swap.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Swap.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Swap.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Swap.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Swap.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(40) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "SwapSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(64) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "SwapSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(64) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Floor.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "Floor.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(60) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2000, function() local x = find(h, "FloorDome"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(2.2000, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(48, 17.28, 48)}):Play() end)
  task.delay(2.2000, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 8.69, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 8.69, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2000, function() local x = find(h, "FloorShell"); if not x then return end; x.Transparency = 0.86 end)
  task.delay(2.2000, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(44.16, 15.8976, 44.16)}):Play() end)
  task.delay(2.2000, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.655, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 7.9988, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 7.9988, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2000, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = true end)
  task.delay(2.2000, function() local x = find(h, "PillarOut"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 6}):Play() end)
  task.delay(2.2000, function() local x = find(h, "PillarOut"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 2.1}):Play() end)
  task.delay(2.2000, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = true end)
  task.delay(2.2000, function() local x = find(h, "PillarMid"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 3.36}):Play() end)
  task.delay(2.2000, function() local x = find(h, "PillarMid"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 1.176}):Play() end)
  task.delay(2.2000, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = true end)
  task.delay(2.2000, function() local x = find(h, "PillarCore"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 1.2}):Play() end)
  task.delay(2.2000, function() local x = find(h, "PillarCore"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1485, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.42}):Play() end)
  task.delay(2.2000, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "Gear0"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(-0.186, 5.512, -1.118), Vector3.new(-0.371, 6.715, -2.236), Vector3.new(-0.557, 7.008, -3.354), Vector3.new(-0.743, 6.392, -4.472), Vector3.new(-0.929, 4.865, -5.59), Vector3.new(-1.114, 2.429, -6.708), Vector3.new(-1.238, 0.3, -7.453)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1496, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5696); local ang = math.rad(372.337 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5696 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.2000, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(-0.186, 5.512, -1.118), Vector3.new(-0.371, 6.715, -2.236), Vector3.new(-0.557, 7.008, -3.354), Vector3.new(-0.743, 6.392, -4.472), Vector3.new(-0.929, 4.865, -5.59), Vector3.new(-1.114, 2.429, -6.708), Vector3.new(-1.238, 0.3, -7.453)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1496, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5696); local ang = math.rad(372.337 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5696 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.2000, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = true task.delay(0.7807, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2000, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "Gear1"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(0.481, 4.748, -0.699), Vector3.new(0.962, 5.456, -1.399), Vector3.new(1.443, 5.525, -2.098), Vector3.new(1.925, 4.953, -2.798), Vector3.new(2.406, 3.741, -3.497), Vector3.new(2.887, 1.89, -4.196), Vector3.new(3.208, 0.3, -4.663)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0709, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4909); local ang = math.rad(373.297 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4909 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.2000, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(0.481, 4.748, -0.699), Vector3.new(0.962, 5.456, -1.399), Vector3.new(1.443, 5.525, -2.098), Vector3.new(1.925, 4.953, -2.798), Vector3.new(2.406, 3.741, -3.497), Vector3.new(2.887, 1.89, -4.196), Vector3.new(3.208, 0.3, -4.663)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0709, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4909); local ang = math.rad(373.297 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.4909 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.2000, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = true task.delay(0.7256, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2000, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "Gear2"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(0.741, 6.853, -0.593), Vector3.new(1.482, 8.923, -1.186), Vector3.new(2.223, 9.61, -1.779), Vector3.new(2.965, 8.914, -2.372), Vector3.new(3.706, 6.836, -2.965), Vector3.new(4.447, 3.375, -3.558), Vector3.new(4.941, 0.3, -3.953)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.7075); local ang = math.rad(370.893 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.7075 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.2000, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(0.741, 6.853, -0.593), Vector3.new(1.482, 8.923, -1.186), Vector3.new(2.223, 9.61, -1.779), Vector3.new(2.965, 8.914, -2.372), Vector3.new(3.706, 6.836, -2.965), Vector3.new(4.447, 3.375, -3.558), Vector3.new(4.941, 0.3, -3.953)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.7075); local ang = math.rad(370.893 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.7075 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.2000, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = true task.delay(0.8773, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2000, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "Gear3"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(1.069, 6.089, 0.229), Vector3.new(2.137, 7.665, 0.459), Vector3.new(3.206, 8.127, 0.688), Vector3.new(4.274, 7.477, 0.917), Vector3.new(5.343, 5.713, 1.147), Vector3.new(6.412, 2.836, 1.376), Vector3.new(7.124, 0.3, 1.529)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2089, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear3"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6289); local ang = math.rad(371.689 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6289 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.2000, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(1.069, 6.089, 0.229), Vector3.new(2.137, 7.665, 0.459), Vector3.new(3.206, 8.127, 0.688), Vector3.new(4.274, 7.477, 0.917), Vector3.new(5.343, 5.713, 1.147), Vector3.new(6.412, 2.836, 1.376), Vector3.new(7.124, 0.3, 1.529)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2089, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear3Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6289); local ang = math.rad(371.689 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6289 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.2000, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = true task.delay(0.8222, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2000, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "Gear4"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(1.088, 5.841, 0.758), Vector3.new(2.176, 7.256, 1.515), Vector3.new(3.263, 7.645, 2.273), Vector3.new(4.351, 7.009, 3.03), Vector3.new(5.439, 5.348, 3.788), Vector3.new(6.527, 2.661, 4.546), Vector3.new(7.252, 0.3, 5.051)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1834, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear4"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6034); local ang = math.rad(371.954 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6034 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.2000, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(1.088, 5.841, 0.758), Vector3.new(2.176, 7.256, 1.515), Vector3.new(3.263, 7.645, 2.273), Vector3.new(4.351, 7.009, 3.03), Vector3.new(5.439, 5.348, 3.788), Vector3.new(6.527, 2.661, 4.546), Vector3.new(7.252, 0.3, 5.051)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1834, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear4Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6034); local ang = math.rad(371.954 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6034 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.2000, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = true task.delay(0.8044, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2000, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "Gear5"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(0.343, 6.344, 0.776), Vector3.new(0.685, 8.085, 1.551), Vector3.new(1.028, 8.623, 2.327), Vector3.new(1.37, 7.957, 3.103), Vector3.new(1.713, 6.088, 3.879), Vector3.new(2.056, 3.016, 4.654), Vector3.new(2.284, 0.3, 5.172)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2352, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear5"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6552); local ang = math.rad(371.407 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6552 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.2000, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(0.343, 6.344, 0.776), Vector3.new(0.685, 8.085, 1.551), Vector3.new(1.028, 8.623, 2.327), Vector3.new(1.37, 7.957, 3.103), Vector3.new(1.713, 6.088, 3.879), Vector3.new(2.056, 3.016, 4.654), Vector3.new(2.284, 0.3, 5.172)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2352, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear5Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6552); local ang = math.rad(371.407 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6552 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.2000, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = true task.delay(0.8406, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2000, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "Gear6"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(0.103, 6.574, 0.822), Vector3.new(0.206, 8.464, 1.644), Vector3.new(0.31, 9.069, 2.466), Vector3.new(0.413, 8.39, 3.288), Vector3.new(0.516, 6.426, 4.11), Vector3.new(0.619, 3.179, 4.932), Vector3.new(0.688, 0.3, 5.48)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2588, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear6"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6788); local ang = math.rad(371.179 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6788 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.2000, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(0.103, 6.574, 0.822), Vector3.new(0.206, 8.464, 1.644), Vector3.new(0.31, 9.069, 2.466), Vector3.new(0.413, 8.39, 3.288), Vector3.new(0.516, 6.426, 4.11), Vector3.new(0.619, 3.179, 4.932), Vector3.new(0.688, 0.3, 5.48)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2588, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear6Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6788); local ang = math.rad(371.179 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6788 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.2000, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = true task.delay(0.8572, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2000, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "Gear7"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(-0.818, 6.25, 1.051), Vector3.new(-1.636, 7.929, 2.103), Vector3.new(-2.453, 8.439, 3.154), Vector3.new(-3.271, 7.779, 4.206), Vector3.new(-4.089, 5.95, 5.257), Vector3.new(-4.907, 2.95, 6.308), Vector3.new(-5.452, 0.3, 7.009)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2255, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear7"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6455); local ang = math.rad(371.503 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6455 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.2000, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(-0.818, 6.25, 1.051), Vector3.new(-1.636, 7.929, 2.103), Vector3.new(-2.453, 8.439, 3.154), Vector3.new(-3.271, 7.779, 4.206), Vector3.new(-4.089, 5.95, 5.257), Vector3.new(-4.907, 2.95, 6.308), Vector3.new(-5.452, 0.3, 7.009)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2255, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear7Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6455); local ang = math.rad(371.503 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6455 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.2000, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = true task.delay(0.8338, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2000, function() local x = find(h, "Gear8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "Gear8"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(-1.069, 5.672, 0.715), Vector3.new(-2.137, 6.979, 1.43), Vector3.new(-3.206, 7.319, 2.145), Vector3.new(-4.275, 6.693, 2.86), Vector3.new(-5.343, 5.101, 3.575), Vector3.new(-6.412, 2.542, 4.289), Vector3.new(-7.124, 0.3, 4.766)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.166, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear8"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.586); local ang = math.rad(372.165 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.586 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear8Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.2000, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(-1.069, 5.672, 0.715), Vector3.new(-2.137, 6.979, 1.43), Vector3.new(-3.206, 7.319, 2.145), Vector3.new(-4.275, 6.693, 2.86), Vector3.new(-5.343, 5.101, 3.575), Vector3.new(-6.412, 2.542, 4.289), Vector3.new(-7.124, 0.3, 4.766)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.166, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear8Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.586); local ang = math.rad(372.165 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.586 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear8.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.2000, function() local x = find(h, "Gear8.Tail"); if not x then return end; x.Enabled = true task.delay(0.7922, function() local x = find(h, "Gear8.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2000, function() local x = find(h, "Gear9"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "Gear9"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(-0.843, 5.011, -0.205), Vector3.new(-1.687, 5.89, -0.409), Vector3.new(-2.53, 6.035, -0.614), Vector3.new(-3.374, 5.448, -0.819), Vector3.new(-4.217, 4.128, -1.023), Vector3.new(-5.06, 2.076, -1.228), Vector3.new(-5.623, 0.3, -1.364)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.098, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear9"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.518); local ang = math.rad(372.952 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.518 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear9Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.2000, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(-0.843, 5.011, -0.205), Vector3.new(-1.687, 5.89, -0.409), Vector3.new(-2.53, 6.035, -0.614), Vector3.new(-3.374, 5.448, -0.819), Vector3.new(-4.217, 4.128, -1.023), Vector3.new(-5.06, 2.076, -1.228), Vector3.new(-5.623, 0.3, -1.364)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.098, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear9Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.518); local ang = math.rad(372.952 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.518 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear9.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.2000, function() local x = find(h, "Gear9.Tail"); if not x then return end; x.Enabled = true task.delay(0.7446, function() local x = find(h, "Gear9.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2000, function() local x = find(h, "Gear10"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "Gear10"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(-0.732, 6.062, -0.779), Vector3.new(-1.465, 7.621, -1.558), Vector3.new(-2.197, 8.076, -2.336), Vector3.new(-2.93, 7.427, -3.115), Vector3.new(-3.662, 5.674, -3.894), Vector3.new(-4.394, 2.817, -4.673), Vector3.new(-4.883, 0.3, -5.192)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2062, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear10"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6262); local ang = math.rad(371.709 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6262 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear10Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.2000, function() local x = find(h, "Gear10Glow"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(-0.732, 6.062, -0.779), Vector3.new(-1.465, 7.621, -1.558), Vector3.new(-2.197, 8.076, -2.336), Vector3.new(-2.93, 7.427, -3.115), Vector3.new(-3.662, 5.674, -3.894), Vector3.new(-4.394, 2.817, -4.673), Vector3.new(-4.883, 0.3, -5.192)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2062, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear10Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6262); local ang = math.rad(371.709 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6262 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear10.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.2000, function() local x = find(h, "Gear10.Tail"); if not x then return end; x.Enabled = true task.delay(0.8203, function() local x = find(h, "Gear10.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2000, function() local x = find(h, "Gear11"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "Gear11"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(-0.516, 5.472, -0.902), Vector3.new(-1.031, 6.648, -1.805), Vector3.new(-1.547, 6.929, -2.707), Vector3.new(-2.062, 6.315, -3.609), Vector3.new(-2.578, 4.805, -4.512), Vector3.new(-3.093, 2.401, -5.414), Vector3.new(-3.437, 0.3, -6.016)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1454, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear11"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5654); local ang = math.rad(372.386 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5654 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear11Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(2.2000, function() local x = find(h, "Gear11Glow"); local P = {Vector3.new(0, 3.4, 0), Vector3.new(-0.516, 5.472, -0.902), Vector3.new(-1.031, 6.648, -1.805), Vector3.new(-1.547, 6.929, -2.707), Vector3.new(-2.062, 6.315, -3.609), Vector3.new(-2.578, 4.805, -4.512), Vector3.new(-3.093, 2.401, -5.414), Vector3.new(-3.437, 0.3, -6.016)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1454, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear11Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5654); local ang = math.rad(372.386 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5654 then c:Disconnect() end end) end)
  task.delay(2.2000, function() local x = find(h, "Gear11.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.2000, function() local x = find(h, "Gear11.Tail"); if not x then return end; x.Enabled = true task.delay(0.7778, function() local x = find(h, "Gear11.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2000, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "GearBolt0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-21.84, 36.73, 2.16); x.AssemblyAngularVelocity = Vector3.new(-0.330, 1.942, -4.878) end)
  task.delay(2.2000, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "GearBolt1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.33, 37.58, 10.05); x.AssemblyAngularVelocity = Vector3.new(2.990, 5.880, -1.467) end)
  task.delay(2.2000, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "GearBolt2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-14.8, 27.02, -4.91); x.AssemblyAngularVelocity = Vector3.new(1.188, 1.176, 5.644) end)
  task.delay(2.2000, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "GearBolt3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(11.44, 31.47, -2.65); x.AssemblyAngularVelocity = Vector3.new(-3.003, -6.095, 4.942) end)
  task.delay(2.2000, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "GearBolt4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-5.11, 37.62, 17.61); x.AssemblyAngularVelocity = Vector3.new(6.711, 0.076, 6.960) end)
  task.delay(2.2000, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "GearBolt5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-19.76, 27.56, -8.38); x.AssemblyAngularVelocity = Vector3.new(-0.553, 0.280, 2.009) end)
  task.delay(2.2000, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "GearBolt6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(2.13, 28.3, -15.99); x.AssemblyAngularVelocity = Vector3.new(1.117, -6.701, 1.617) end)
  task.delay(2.2000, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "GearBolt7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(19.24, 29.13, -9.65); x.AssemblyAngularVelocity = Vector3.new(1.294, -2.513, -1.900) end)
  task.delay(2.2000, function() local x = find(h, "GearBolt8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "GearBolt8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-19.16, 23.75, 3.34); x.AssemblyAngularVelocity = Vector3.new(-0.904, 2.766, -5.559) end)
  task.delay(2.2000, function() local x = find(h, "GearBolt9"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "GearBolt9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-10.44, 23.82, 1.65); x.AssemblyAngularVelocity = Vector3.new(4.283, 4.726, -4.418) end)
  task.delay(2.2000, function() local x = find(h, "GearBolt10"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "GearBolt10"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-7.21, 38.41, -12.53); x.AssemblyAngularVelocity = Vector3.new(-4.803, -6.916, 6.189) end)
  task.delay(2.2000, function() local x = find(h, "GearBolt11"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2000, function() local x = find(h, "GearBolt11"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-13.03, 21.36, -3.26); x.AssemblyAngularVelocity = Vector3.new(1.238, -2.974, 4.331) end)
  task.delay(2.2000, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 2.4 end)
  task.delay(2.2000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.3 end)
  task.delay(2.2000, function() if h.screen == false then return end; camfx("shake", {amp = 0.8, freq = 22, time = 0.7}) end)
  task.delay(2.2135, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(-333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.2135, function() local x = find(h, "Swap.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(13) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2135, function() local x = find(h, "ScarCrack0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2135, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(0.162, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(32, 0.05, 32)}):Play() end)
  task.delay(2.2135, function() local x = find(h, "ScarCrack1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2135, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(0.2295, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(23.04, 0.05, 23.04)}):Play() end)
  task.delay(2.2135, function() local x = find(h, "ScarCrack2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2135, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(0.309, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(16, 0.05, 16)}):Play() end)
  task.delay(2.2135, function() local x = find(h, "ScarCrack3"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(2.2135, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(0.3965, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(30.4, 0.05, 30.4)}):Play() end)
  task.delay(2.2270, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(106.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.2270, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(133.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.2270, function() local x = find(h, "FloorDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2270, function() local x = find(h, "ScarRim"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarRim"); x.Size = Vector3.new(6.5917, 0.05, 6.8479); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(10.9861, 2.2857, 11.4131)}):Play() end)
  task.delay(2.2270, function() local x = find(h, "ScarRim"); TweenService:Create(x, TweenInfo.new(0.243, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0364, 0.4774, -0.0396, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907) or CFrame.new(0.0364, 0.4774, -0.0396, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907)}):Play() end)
  task.delay(2.2270, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip0"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-26.32, 23.8, 4.69); x.AssemblyAngularVelocity = Vector3.new(-5.499, -3.988, 5.969) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip1"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(18.16, 23.91, -23.16); x.AssemblyAngularVelocity = Vector3.new(-0.369, -5.734, 6.068) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip2"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-8.07, 37.88, -17.45); x.AssemblyAngularVelocity = Vector3.new(-6.378, -6.335, 1.764) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip3"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-24.35, 32.29, -19.09); x.AssemblyAngularVelocity = Vector3.new(5.645, -5.571, -6.121) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip4"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(8.61, 20.4, 29.46); x.AssemblyAngularVelocity = Vector3.new(-2.946, 6.507, 3.843) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip5"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-14.12, 23.73, -7.91); x.AssemblyAngularVelocity = Vector3.new(3.962, -1.917, -2.927) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip6"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-1.23, 22.69, -20.95); x.AssemblyAngularVelocity = Vector3.new(0.408, 3.823, -1.266) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip7"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-4.17, 24.58, 20.67); x.AssemblyAngularVelocity = Vector3.new(-3.749, 5.162, -5.003) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip8"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-11.14, 39.79, 16.87); x.AssemblyAngularVelocity = Vector3.new(5.928, -2.282, 2.191) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip9"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip9"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(6.37, 20.98, 34.66); x.AssemblyAngularVelocity = Vector3.new(5.571, -5.199, 6.542) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip10"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip10"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-2.76, 37.82, 33.41); x.AssemblyAngularVelocity = Vector3.new(3.951, 5.276, 0.707) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip11"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip11"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(14.42, 33.38, -21.37); x.AssemblyAngularVelocity = Vector3.new(-5.044, -1.919, 3.736) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip12"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip12"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-2.96, 22.52, -35.2); x.AssemblyAngularVelocity = Vector3.new(1.689, 5.380, 0.174) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip13"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip13"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-29.07, 23.28, 16.61); x.AssemblyAngularVelocity = Vector3.new(-0.080, -2.254, 0.585) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip14"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip14"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(18.92, 41.69, 13.31); x.AssemblyAngularVelocity = Vector3.new(1.769, 2.468, 1.529) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip15"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip15"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(23.04, 22.93, 3.06); x.AssemblyAngularVelocity = Vector3.new(-5.829, -4.972, 4.315) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip16"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip16"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(18.58, 20.51, -12.75); x.AssemblyAngularVelocity = Vector3.new(-6.701, 6.275, 4.605) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip17"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip17"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(-19.45, 36.39, 21.56); x.AssemblyAngularVelocity = Vector3.new(1.646, 4.625, -2.753) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip18"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip18"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(14.23, 37.98, 19.33); x.AssemblyAngularVelocity = Vector3.new(-3.019, -1.235, -6.797) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip19"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip19"); x.Anchored = false; x.CanCollide = true; x.AssemblyLinearVelocity = Vector3.new(2.63, 26.87, 34.3); x.AssemblyAngularVelocity = Vector3.new(-5.706, -3.380, -3.879) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip14.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip14.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip14.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip16.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip16.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip16.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2270, function() local x = find(h, "ScarChip18.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(2.2270, function() local x = find(h, "ScarChip18.Tail"); if not x then return end; x.Enabled = true task.delay(0.978, function() local x = find(h, "ScarChip18.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2500, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2540, function() local x = find(h, "Wind1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.2540, function() local x = find(h, "Wind3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.2540, function() local x = find(h, "Wind5.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.2675, function() local x = find(h, "Giant"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.2675, function() local x = find(h, "GiantGlow"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.2675, function() local x = find(h, "Twist0"); local P = {Vector3.new(8, 0.5, 0), Vector3.new(7.733, 0.816, 1.644), Vector3.new(7.135, 1.132, 3.177), Vector3.new(6.242, 1.447, 4.535), Vector3.new(5.099, 1.763, 5.664), Vector3.new(3.763, 2.079, 6.518), Vector3.new(2.296, 2.395, 7.068), Vector3.new(0.767, 2.711, 7.297), Vector3.new(-0.757, 3.026, 7.202), Vector3.new(-2.209, 3.342, 6.798), Vector3.new(-3.526, 3.658, 6.108), Vector3.new(-4.656, 3.974, 5.171), Vector3.new(-5.552, 4.289, 4.034), Vector3.new(-6.183, 4.605, 2.753), Vector3.new(-6.528, 4.921, 1.388), Vector3.new(-6.579, 5.237, 0), Vector3.new(-6.343, 5.553, -1.348), Vector3.new(-5.837, 5.868, -2.599), Vector3.new(-5.093, 6.184, -3.7), Vector3.new(-4.149, 6.5, -4.607), Vector3.new(-3.053, 6.816, -5.287), Vector3.new(-1.857, 7.132, -5.716), Vector3.new(-0.618, 7.447, -5.883), Vector3.new(0.608, 7.763, -5.789), Vector3.new(1.77, 8.079, -5.446), Vector3.new(2.816, 8.395, -4.877), Vector3.new(3.705, 8.711, -4.115), Vector3.new(4.403, 9.026, -3.199), Vector3.new(4.885, 9.342, -2.175), Vector3.new(5.138, 9.658, -1.092), Vector3.new(5.158, 9.974, 0), Vector3.new(4.953, 10.289, 1.053), Vector3.new(4.539, 10.605, 2.021), Vector3.new(3.943, 10.921, 2.865), Vector3.new(3.198, 11.237, 3.551), Vector3.new(2.342, 11.553, 4.057), Vector3.new(1.418, 11.868, 4.365), Vector3.new(0.47, 12.184, 4.47), Vector3.new(-0.46, 12.5, 4.376), Vector3.new(-1.33, 12.816, 4.095), Vector3.new(-2.105, 13.132, 3.646), Vector3.new(-2.754, 13.447, 3.059), Vector3.new(-3.253, 13.763, 2.364), Vector3.new(-3.587, 14.079, 1.597), Vector3.new(-3.748, 14.395, 0.797), Vector3.new(-3.737, 14.711, 0), Vector3.new(-3.563, 15.026, -0.757), Vector3.new(-3.241, 15.342, -1.443), Vector3.new(-2.793, 15.658, -2.029), Vector3.new(-2.247, 15.974, -2.495), Vector3.new(-1.632, 16.289, -2.826), Vector3.new(-0.979, 16.605, -3.013), Vector3.new(-0.321, 16.921, -3.057), Vector3.new(0.311, 17.237, -2.963), Vector3.new(0.891, 17.553, -2.743), Vector3.new(1.395, 17.868, -2.416), Vector3.new(1.803, 18.184, -2.003), Vector3.new(2.103, 18.5, -1.528)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.69, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2675, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.2675, function() local x = find(h, "Twist2"); local P = {Vector3.new(-4, 0.5, 6.928), Vector3.new(-5.29, 0.816, 5.875), Vector3.new(-6.319, 1.132, 4.591), Vector3.new(-7.049, 1.447, 3.138), Vector3.new(-7.455, 1.763, 1.585), Vector3.new(-7.526, 2.079, 0), Vector3.new(-7.269, 2.395, -1.545), Vector3.new(-6.703, 2.711, -2.984), Vector3.new(-5.859, 3.026, -4.257), Vector3.new(-4.783, 3.342, -5.312), Vector3.new(-3.526, 3.658, -6.108), Vector3.new(-2.15, 3.974, -6.617), Vector3.new(-0.717, 4.289, -6.826), Vector3.new(0.707, 4.605, -6.731), Vector3.new(2.062, 4.921, -6.347), Vector3.new(3.289, 5.237, -5.698), Vector3.new(4.339, 5.553, -4.819), Vector3.new(5.169, 5.868, -3.756), Vector3.new(5.751, 6.184, -2.56), Vector3.new(6.065, 6.5, -1.289), Vector3.new(6.105, 6.816, 0), Vector3.new(5.879, 7.132, 1.25), Vector3.new(5.404, 7.447, 2.406), Vector3.new(4.709, 7.763, 3.422), Vector3.new(3.832, 8.079, 4.255), Vector3.new(2.816, 8.395, 4.877), Vector3.new(1.711, 8.711, 5.266), Vector3.new(0.569, 9.026, 5.412), Vector3.new(-0.559, 9.342, 5.318), Vector3.new(-1.623, 9.658, 4.996), Vector3.new(-2.579, 9.974, 4.467), Vector3.new(-3.388, 10.289, 3.763), Vector3.new(-4.02, 10.605, 2.92), Vector3.new(-4.452, 10.921, 1.982), Vector3.new(-4.675, 11.237, 0.994), Vector3.new(-4.684, 11.553, 0), Vector3.new(-4.489, 11.868, -0.954), Vector3.new(-4.106, 12.184, -1.828), Vector3.new(-3.56, 12.5, -2.586), Vector3.new(-2.881, 12.816, -3.199), Vector3.new(-2.105, 13.132, -3.646), Vector3.new(-1.272, 13.447, -3.914), Vector3.new(-0.42, 13.763, -3.999), Vector3.new(0.41, 14.079, -3.905), Vector3.new(1.184, 14.395, -3.644), Vector3.new(1.868, 14.711, -3.236), Vector3.new(2.437, 15.026, -2.707), Vector3.new(2.87, 15.342, -2.085), Vector3.new(3.154, 15.658, -1.404), Vector3.new(3.285, 15.974, -0.698), Vector3.new(3.263, 16.289, 0), Vector3.new(3.099, 16.605, 0.659), Vector3.new(2.808, 16.921, 1.25), Vector3.new(2.41, 17.237, 1.751), Vector3.new(1.93, 17.553, 2.143), Vector3.new(1.395, 17.868, 2.416), Vector3.new(0.833, 18.184, 2.563), Vector3.new(0.272, 18.5, 2.586)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.69, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2675, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.2675, function() local x = find(h, "Twist4"); local P = {Vector3.new(-4, 0.5, -6.928), Vector3.new(-2.443, 0.816, -7.518), Vector3.new(-0.816, 1.132, -7.768), Vector3.new(0.807, 1.447, -7.674), Vector3.new(2.355, 1.763, -7.248), Vector3.new(3.763, 2.079, -6.518), Vector3.new(4.973, 2.395, -5.523), Vector3.new(5.936, 2.711, -4.312), Vector3.new(6.616, 3.026, -2.946), Vector3.new(6.991, 3.342, -1.486), Vector3.new(7.053, 3.658, 0), Vector3.new(6.806, 3.974, 1.447), Vector3.new(6.27, 4.289, 2.791), Vector3.new(5.476, 4.605, 3.978), Vector3.new(4.466, 4.921, 4.96), Vector3.new(3.289, 5.237, 5.698), Vector3.new(2.004, 5.553, 6.167), Vector3.new(0.668, 5.868, 6.354), Vector3.new(-0.658, 6.184, 6.26), Vector3.new(-1.916, 6.5, 5.897), Vector3.new(-3.053, 6.816, 5.287), Vector3.new(-4.022, 7.132, 4.467), Vector3.new(-4.786, 7.447, 3.477), Vector3.new(-5.318, 7.763, 2.368), Vector3.new(-5.601, 8.079, 1.191), Vector3.new(-5.632, 8.395, 0), Vector3.new(-5.416, 8.711, -1.151), Vector3.new(-4.972, 9.026, -2.214), Vector3.new(-4.326, 9.342, -3.143), Vector3.new(-3.515, 9.658, -3.903), Vector3.new(-2.579, 9.974, -4.467), Vector3.new(-1.565, 10.289, -4.815), Vector3.new(-0.519, 10.605, -4.941), Vector3.new(0.509, 10.921, -4.847), Vector3.new(1.477, 11.237, -4.545), Vector3.new(2.342, 11.553, -4.057), Vector3.new(3.071, 11.868, -3.411), Vector3.new(3.636, 12.184, -2.642), Vector3.new(4.02, 12.5, -1.79), Vector3.new(4.211, 12.816, -0.895), Vector3.new(4.211, 13.132, 0), Vector3.new(4.026, 13.447, 0.856), Vector3.new(3.673, 13.763, 1.636), Vector3.new(3.176, 14.079, 2.308), Vector3.new(2.564, 14.395, 2.847), Vector3.new(1.868, 14.711, 3.236), Vector3.new(1.125, 15.026, 3.464), Vector3.new(0.371, 15.342, 3.528), Vector3.new(-0.361, 15.658, 3.434), Vector3.new(-1.038, 15.974, 3.194), Vector3.new(-1.632, 16.289, 2.826), Vector3.new(-2.12, 16.605, 2.355), Vector3.new(-2.487, 16.921, 1.807), Vector3.new(-2.721, 17.237, 1.212), Vector3.new(-2.821, 17.553, 0.6), Vector3.new(-2.789, 17.868, 0), Vector3.new(-2.636, 18.184, -0.56), Vector3.new(-2.375, 18.5, -1.058)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.69, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.2675, function() local x = find(h, "Twist4.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.2675, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(2.2810, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(533.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.2810, function() local x = find(h, "Swap.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2810, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.2810, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.504, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.2810, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Rate = 45.17 end)
  task.delay(2.2810, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Enabled = true task.delay(3.0065, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2810, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Rate = 30.12 end)
  task.delay(2.2810, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Enabled = true task.delay(3.0065, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.2810, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(2.044, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.2945, function() local x = find(h, "Swap.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3080, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(666.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.3080, function() local x = find(h, "SwapSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(32) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3200, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(31) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3215, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(-266.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.3215, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(-333.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.3260, function() local x = find(h, "Lock0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.3260, function() local x = find(h, "Lock0Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(2.3260, function() local x = find(h, "Lock0"); TweenService:Create(x, TweenInfo.new(0.3773, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.4, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(0, 4.4, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(2.3260, function() local x = find(h, "Lock0Glow"); TweenService:Create(x, TweenInfo.new(0.3773, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.4, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(0, 4.4, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(2.3350, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(133.333 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.3350, function() local x = find(h, "Floor.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3350, function() local x = find(h, "Twist1"); local P = {Vector3.new(4, 0.5, 6.928), Vector3.new(2.443, 0.816, 7.518), Vector3.new(0.816, 1.132, 7.768), Vector3.new(-0.807, 1.447, 7.674), Vector3.new(-2.355, 1.763, 7.248), Vector3.new(-3.763, 2.079, 6.518), Vector3.new(-4.973, 2.395, 5.523), Vector3.new(-5.936, 2.711, 4.312), Vector3.new(-6.616, 3.026, 2.946), Vector3.new(-6.991, 3.342, 1.486), Vector3.new(-7.053, 3.658, 0), Vector3.new(-6.806, 3.974, -1.447), Vector3.new(-6.27, 4.289, -2.791), Vector3.new(-5.476, 4.605, -3.978), Vector3.new(-4.466, 4.921, -4.96), Vector3.new(-3.289, 5.237, -5.698), Vector3.new(-2.004, 5.553, -6.167), Vector3.new(-0.668, 5.868, -6.354), Vector3.new(0.658, 6.184, -6.26), Vector3.new(1.916, 6.5, -5.897), Vector3.new(3.053, 6.816, -5.287), Vector3.new(4.022, 7.132, -4.467), Vector3.new(4.786, 7.447, -3.477), Vector3.new(5.318, 7.763, -2.368), Vector3.new(5.601, 8.079, -1.191), Vector3.new(5.632, 8.395, 0), Vector3.new(5.416, 8.711, 1.151), Vector3.new(4.972, 9.026, 2.214), Vector3.new(4.326, 9.342, 3.143), Vector3.new(3.515, 9.658, 3.903), Vector3.new(2.579, 9.974, 4.467), Vector3.new(1.565, 10.289, 4.815), Vector3.new(0.519, 10.605, 4.941), Vector3.new(-0.509, 10.921, 4.847), Vector3.new(-1.477, 11.237, 4.545), Vector3.new(-2.342, 11.553, 4.057), Vector3.new(-3.071, 11.868, 3.411), Vector3.new(-3.636, 12.184, 2.642), Vector3.new(-4.02, 12.5, 1.79), Vector3.new(-4.211, 12.816, 0.895), Vector3.new(-4.211, 13.132, 0), Vector3.new(-4.026, 13.447, -0.856), Vector3.new(-3.673, 13.763, -1.636), Vector3.new(-3.176, 14.079, -2.308), Vector3.new(-2.564, 14.395, -2.847), Vector3.new(-1.868, 14.711, -3.236), Vector3.new(-1.125, 15.026, -3.464), Vector3.new(-0.371, 15.342, -3.528), Vector3.new(0.361, 15.658, -3.434), Vector3.new(1.038, 15.974, -3.194), Vector3.new(1.632, 16.289, -2.826), Vector3.new(2.12, 16.605, -2.355), Vector3.new(2.487, 16.921, -1.807), Vector3.new(2.721, 17.237, -1.212), Vector3.new(2.821, 17.553, -0.6), Vector3.new(2.789, 17.868, 0), Vector3.new(2.636, 18.184, 0.56), Vector3.new(2.375, 18.5, 1.058)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.71, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3350, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.3350, function() local x = find(h, "Twist3"); local P = {Vector3.new(-8, 0.5, 0), Vector3.new(-7.733, 0.816, -1.644), Vector3.new(-7.135, 1.132, -3.177), Vector3.new(-6.242, 1.447, -4.535), Vector3.new(-5.099, 1.763, -5.664), Vector3.new(-3.763, 2.079, -6.518), Vector3.new(-2.296, 2.395, -7.068), Vector3.new(-0.767, 2.711, -7.297), Vector3.new(0.757, 3.026, -7.202), Vector3.new(2.209, 3.342, -6.798), Vector3.new(3.526, 3.658, -6.108), Vector3.new(4.656, 3.974, -5.171), Vector3.new(5.552, 4.289, -4.034), Vector3.new(6.183, 4.605, -2.753), Vector3.new(6.528, 4.921, -1.388), Vector3.new(6.579, 5.237, 0), Vector3.new(6.343, 5.553, 1.348), Vector3.new(5.837, 5.868, 2.599), Vector3.new(5.093, 6.184, 3.7), Vector3.new(4.149, 6.5, 4.607), Vector3.new(3.053, 6.816, 5.287), Vector3.new(1.857, 7.132, 5.716), Vector3.new(0.618, 7.447, 5.883), Vector3.new(-0.608, 7.763, 5.789), Vector3.new(-1.77, 8.079, 5.446), Vector3.new(-2.816, 8.395, 4.877), Vector3.new(-3.705, 8.711, 4.115), Vector3.new(-4.403, 9.026, 3.199), Vector3.new(-4.885, 9.342, 2.175), Vector3.new(-5.138, 9.658, 1.092), Vector3.new(-5.158, 9.974, 0), Vector3.new(-4.953, 10.289, -1.053), Vector3.new(-4.539, 10.605, -2.021), Vector3.new(-3.943, 10.921, -2.865), Vector3.new(-3.198, 11.237, -3.551), Vector3.new(-2.342, 11.553, -4.057), Vector3.new(-1.418, 11.868, -4.365), Vector3.new(-0.47, 12.184, -4.47), Vector3.new(0.46, 12.5, -4.376), Vector3.new(1.33, 12.816, -4.095), Vector3.new(2.105, 13.132, -3.646), Vector3.new(2.754, 13.447, -3.059), Vector3.new(3.253, 13.763, -2.364), Vector3.new(3.587, 14.079, -1.597), Vector3.new(3.748, 14.395, -0.797), Vector3.new(3.737, 14.711, 0), Vector3.new(3.563, 15.026, 0.757), Vector3.new(3.241, 15.342, 1.443), Vector3.new(2.793, 15.658, 2.029), Vector3.new(2.247, 15.974, 2.495), Vector3.new(1.632, 16.289, 2.826), Vector3.new(0.979, 16.605, 3.013), Vector3.new(0.321, 16.921, 3.057), Vector3.new(-0.311, 17.237, 2.963), Vector3.new(-0.891, 17.553, 2.743), Vector3.new(-1.395, 17.868, 2.416), Vector3.new(-1.803, 18.184, 2.003), Vector3.new(-2.103, 18.5, 1.528)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.71, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3350, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.3350, function() local x = find(h, "Twist5"); local P = {Vector3.new(4, 0.5, -6.928), Vector3.new(5.29, 0.816, -5.875), Vector3.new(6.319, 1.132, -4.591), Vector3.new(7.049, 1.447, -3.138), Vector3.new(7.455, 1.763, -1.585), Vector3.new(7.526, 2.079, 0), Vector3.new(7.269, 2.395, 1.545), Vector3.new(6.703, 2.711, 2.984), Vector3.new(5.859, 3.026, 4.257), Vector3.new(4.783, 3.342, 5.312), Vector3.new(3.526, 3.658, 6.108), Vector3.new(2.15, 3.974, 6.617), Vector3.new(0.717, 4.289, 6.826), Vector3.new(-0.707, 4.605, 6.731), Vector3.new(-2.062, 4.921, 6.347), Vector3.new(-3.289, 5.237, 5.698), Vector3.new(-4.339, 5.553, 4.819), Vector3.new(-5.169, 5.868, 3.756), Vector3.new(-5.751, 6.184, 2.56), Vector3.new(-6.065, 6.5, 1.289), Vector3.new(-6.105, 6.816, 0), Vector3.new(-5.879, 7.132, -1.25), Vector3.new(-5.404, 7.447, -2.406), Vector3.new(-4.709, 7.763, -3.422), Vector3.new(-3.832, 8.079, -4.255), Vector3.new(-2.816, 8.395, -4.877), Vector3.new(-1.711, 8.711, -5.266), Vector3.new(-0.569, 9.026, -5.412), Vector3.new(0.559, 9.342, -5.318), Vector3.new(1.623, 9.658, -4.996), Vector3.new(2.579, 9.974, -4.467), Vector3.new(3.388, 10.289, -3.763), Vector3.new(4.02, 10.605, -2.92), Vector3.new(4.452, 10.921, -1.982), Vector3.new(4.675, 11.237, -0.994), Vector3.new(4.684, 11.553, 0), Vector3.new(4.489, 11.868, 0.954), Vector3.new(4.106, 12.184, 1.828), Vector3.new(3.56, 12.5, 2.586), Vector3.new(2.881, 12.816, 3.199), Vector3.new(2.105, 13.132, 3.646), Vector3.new(1.272, 13.447, 3.914), Vector3.new(0.42, 13.763, 3.999), Vector3.new(-0.41, 14.079, 3.905), Vector3.new(-1.184, 14.395, 3.644), Vector3.new(-1.868, 14.711, 3.236), Vector3.new(-2.437, 15.026, 2.707), Vector3.new(-2.87, 15.342, 2.085), Vector3.new(-3.154, 15.658, 1.404), Vector3.new(-3.285, 15.974, 0.698), Vector3.new(-3.263, 16.289, 0), Vector3.new(-3.099, 16.605, -0.659), Vector3.new(-2.808, 16.921, -1.25), Vector3.new(-2.41, 17.237, -1.751), Vector3.new(-1.93, 17.553, -2.143), Vector3.new(-1.395, 17.868, -2.416), Vector3.new(-0.833, 18.184, -2.563), Vector3.new(-0.272, 18.5, -2.586)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.71, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.3350, function() local x = find(h, "Twist5.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.3485, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.524, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(2.3485, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.454, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(2.3485, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.524, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(2.3485, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.454, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(2.3485, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.524, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(2.3485, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.454, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(2.3600, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.3620, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0675); local ang = math.rad(106.667 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0675 then c:Disconnect() end end) end)
  task.delay(2.3620, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Rate = 33.88 end)
  task.delay(2.3620, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = true task.delay(3.468, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.3890, function() local x = find(h, "Swap.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4160, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0715); local ang = math.rad(503.497 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0715 then c:Disconnect() end end) end)
  task.delay(2.4160, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0715); local ang = math.rad(629.371 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0715 then c:Disconnect() end end) end)
  task.delay(2.4295, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0755); local ang = math.rad(-298.013 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0755 then c:Disconnect() end end) end)
  task.delay(2.4430, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0795); local ang = math.rad(113.208 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0795 then c:Disconnect() end end) end)
  task.delay(2.4565, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0835); local ang = math.rad(-215.569 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0835 then c:Disconnect() end end) end)
  task.delay(2.4700, function() local x = find(h, "Floor.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.4875, function() local x = find(h, "Swap.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5050, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.5400, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(514.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.5500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(2.5500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5575, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-257.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.5750, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.5750, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(102.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.6100, function() local x = find(h, "Swap.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6275, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.6800, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.6800, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(514.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.6975, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-257.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.7033, function() local x = find(h, "Lock0"); x.Size = Vector3.new(9.75, 0.4375, 9.75); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(7.8, 0.35, 7.8)}):Play() end)
  task.delay(2.7033, function() local x = find(h, "Lock0Glow"); x.Size = Vector3.new(10.0425, 0.4506, 10.0425); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.034, 0.3605, 8.034)}):Play() end)
  task.delay(2.7033, function() local x = find(h, "Clang0.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7033, function() local x = find(h, "Clang0.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7033, function() local x = find(h, "Clang0.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7033, function() local x = find(h, "Clang0.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7033, function() local x = find(h, "Clang0.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7033, function() local x = find(h, "Clang0Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7033, function() local x = find(h, "Clang0Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7033, function() local x = find(h, "ClangB0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7033, function() local x = find(h, "ClangF0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7033, function() local x = find(h, "ClangF0.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7033, function() local x = find(h, "ClangL0.L"); if not x then return end; x.Brightness = 1.2 end)
  task.delay(2.7033, function() if h.screen == false then return end; camfx("shake", {amp = 0.3, freq = 26, time = 0.28}) end)
  task.delay(2.7150, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(102.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.7208, function() local x = find(h, "Clang0.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7383, function() local x = find(h, "ClangF0Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7500, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.7500, function() local x = find(h, "Lock1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.7500, function() local x = find(h, "Lock1Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(2.7500, function() local x = find(h, "Lock1"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.4, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(0, 4.4, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(2.7500, function() local x = find(h, "Lock1Glow"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.4, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(0, 4.4, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(2.7908, function() local x = find(h, "Lock0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 2.975); local ang = math.rad(85.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 2.975 then c:Disconnect() end end) end)
  task.delay(2.7908, function() local x = find(h, "Lock0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 2.975); local ang = math.rad(85.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 2.975 then c:Disconnect() end end) end)
  task.delay(2.8025, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.8083, function() local x = find(h, "Clang0.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8083, function() local x = find(h, "ClangL0.L"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.8200, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(514.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.8258, function() local x = find(h, "Clang0.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8258, function() local x = find(h, "ClangB0.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8375, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-257.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.8433, function() local x = find(h, "Clang0Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8550, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.8550, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(102.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9075, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = false end)
  task.delay(2.9075, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = false end)
  task.delay(2.9075, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = false end)
  task.delay(2.9250, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9600, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(514.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9775, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9775, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-257.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(2.9950, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(102.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.0300, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1000, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1000, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(514.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1175, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-257.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1350, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(102.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1525, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.1700, function() local x = find(h, "Lock1"); x.Size = Vector3.new(7.5, 0.4375, 7.5); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(6, 0.35, 6)}):Play() end)
  task.delay(3.1700, function() local x = find(h, "Lock1Glow"); x.Size = Vector3.new(7.725, 0.4506, 7.725); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(6.18, 0.3605, 6.18)}):Play() end)
  task.delay(3.1700, function() local x = find(h, "Clang1.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1700, function() local x = find(h, "Clang1.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1700, function() local x = find(h, "Clang1.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1700, function() local x = find(h, "Clang1.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1700, function() local x = find(h, "Clang1.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1700, function() local x = find(h, "Clang1Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1700, function() local x = find(h, "Clang1Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1700, function() local x = find(h, "ClangB1.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1700, function() local x = find(h, "ClangF1.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1700, function() local x = find(h, "ClangF1.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1700, function() local x = find(h, "ClangL1.L"); if not x then return end; x.Brightness = 1.2 end)
  task.delay(3.1700, function() if h.screen == false then return end; camfx("shake", {amp = 0.38, freq = 26, time = 0.28}) end)
  task.delay(3.1875, function() local x = find(h, "Clang1.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2050, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.2050, function() local x = find(h, "ClangF1Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2167, function() local x = find(h, "Lock2"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.2167, function() local x = find(h, "Lock2Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(3.2167, function() local x = find(h, "Lock2"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.4, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(0, 4.4, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(3.2167, function() local x = find(h, "Lock2Glow"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.4, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(0, 4.4, 1.5, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(3.2400, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(514.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.2575, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-257.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.2575, function() local x = find(h, "Lock1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 2.975); local ang = math.rad(-120 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 2.975 then c:Disconnect() end end) end)
  task.delay(3.2575, function() local x = find(h, "Lock1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 2.975); local ang = math.rad(-120 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 2.975 then c:Disconnect() end end) end)
  task.delay(3.2710, function() local x = find(h, "Gear1"); local P = {Vector3.new(3.208, 0.3, -4.663), Vector3.new(3.408, 1.125, -4.954), Vector3.new(3.609, 1.4, -5.246), Vector3.new(3.809, 1.125, -5.537), Vector3.new(4.01, 0.3, -5.828)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2710, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(3.208, 0.3, -4.663), Vector3.new(3.408, 1.125, -4.954), Vector3.new(3.609, 1.4, -5.246), Vector3.new(3.809, 1.125, -5.537), Vector3.new(4.01, 0.3, -5.828)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2750, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.2750, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(102.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.2750, function() local x = find(h, "Clang1.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2750, function() local x = find(h, "ClangL1.L"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(3.2925, function() local x = find(h, "Clang1.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2925, function() local x = find(h, "ClangB1.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2979, function() local x = find(h, "Gear9"); local P = {Vector3.new(-5.623, 0.3, -1.364), Vector3.new(-5.974, 1.125, -1.45), Vector3.new(-6.326, 1.4, -1.535), Vector3.new(-6.677, 1.125, -1.62), Vector3.new(-7.028, 0.3, -1.705)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2979, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-5.623, 0.3, -1.364), Vector3.new(-5.974, 1.125, -1.45), Vector3.new(-6.326, 1.4, -1.535), Vector3.new(-6.677, 1.125, -1.62), Vector3.new(-7.028, 0.3, -1.705)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3100, function() local x = find(h, "Clang1Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3275, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.3454, function() local x = find(h, "Gear11"); local P = {Vector3.new(-3.437, 0.3, -6.016), Vector3.new(-3.651, 1.125, -6.392), Vector3.new(-3.866, 1.4, -6.767), Vector3.new(-4.081, 1.125, -7.143), Vector3.new(-4.296, 0.3, -7.519)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3454, function() local x = find(h, "Gear11Glow"); local P = {Vector3.new(-3.437, 0.3, -6.016), Vector3.new(-3.651, 1.125, -6.392), Vector3.new(-3.866, 1.4, -6.767), Vector3.new(-4.081, 1.125, -7.143), Vector3.new(-4.296, 0.3, -7.519)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3495, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1.238, 0.3, -7.453), Vector3.new(-1.316, 1.125, -7.919), Vector3.new(-1.393, 1.4, -8.385), Vector3.new(-1.47, 1.125, -8.85), Vector3.new(-1.548, 0.3, -9.316)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3495, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1.238, 0.3, -7.453), Vector3.new(-1.316, 1.125, -7.919), Vector3.new(-1.393, 1.4, -8.385), Vector3.new(-1.47, 1.125, -8.85), Vector3.new(-1.548, 0.3, -9.316)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3660, function() local x = find(h, "Gear8"); local P = {Vector3.new(-7.124, 0.3, 4.766), Vector3.new(-7.57, 1.125, 5.064), Vector3.new(-8.015, 1.4, 5.362), Vector3.new(-8.46, 1.125, 5.66), Vector3.new(-8.906, 0.3, 5.958)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3660, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-7.124, 0.3, 4.766), Vector3.new(-7.57, 1.125, 5.064), Vector3.new(-8.015, 1.4, 5.362), Vector3.new(-8.46, 1.125, 5.66), Vector3.new(-8.906, 0.3, 5.958)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3800, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.3800, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(514.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.3833, function() local x = find(h, "Gear4"); local P = {Vector3.new(7.252, 0.3, 5.051), Vector3.new(7.705, 1.125, 5.366), Vector3.new(8.159, 1.4, 5.682), Vector3.new(8.612, 1.125, 5.998), Vector3.new(9.065, 0.3, 6.313)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3833, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(7.252, 0.3, 5.051), Vector3.new(7.705, 1.125, 5.366), Vector3.new(8.159, 1.4, 5.682), Vector3.new(8.612, 1.125, 5.998), Vector3.new(9.065, 0.3, 6.313)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.3975, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-257.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.4063, function() local x = find(h, "Gear10"); local P = {Vector3.new(-4.883, 0.3, -5.192), Vector3.new(-5.188, 1.125, -5.516), Vector3.new(-5.493, 1.4, -5.841), Vector3.new(-5.798, 1.125, -6.165), Vector3.new(-6.103, 0.3, -6.49)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4063, function() local x = find(h, "Gear10Glow"); local P = {Vector3.new(-4.883, 0.3, -5.192), Vector3.new(-5.188, 1.125, -5.516), Vector3.new(-5.493, 1.4, -5.841), Vector3.new(-5.798, 1.125, -6.165), Vector3.new(-6.103, 0.3, -6.49)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4089, function() local x = find(h, "Gear3"); local P = {Vector3.new(7.124, 0.3, 1.529), Vector3.new(7.569, 1.125, 1.624), Vector3.new(8.015, 1.4, 1.72), Vector3.new(8.46, 1.125, 1.816), Vector3.new(8.905, 0.3, 1.911)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4089, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(7.124, 0.3, 1.529), Vector3.new(7.569, 1.125, 1.624), Vector3.new(8.015, 1.4, 1.72), Vector3.new(8.46, 1.125, 1.816), Vector3.new(8.905, 0.3, 1.911)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4150, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(102.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.4255, function() local x = find(h, "Gear7"); local P = {Vector3.new(-5.452, 0.3, 7.009), Vector3.new(-5.793, 1.125, 7.447), Vector3.new(-6.134, 1.4, 7.885), Vector3.new(-6.474, 1.125, 8.324), Vector3.new(-6.815, 0.3, 8.762)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4255, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-5.452, 0.3, 7.009), Vector3.new(-5.793, 1.125, 7.447), Vector3.new(-6.134, 1.4, 7.885), Vector3.new(-6.474, 1.125, 8.324), Vector3.new(-6.815, 0.3, 8.762)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4351, function() local x = find(h, "Gear5"); local P = {Vector3.new(2.284, 0.3, 5.172), Vector3.new(2.427, 1.125, 5.495), Vector3.new(2.57, 1.4, 5.818), Vector3.new(2.712, 1.125, 6.141), Vector3.new(2.855, 0.3, 6.465)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4351, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(2.284, 0.3, 5.172), Vector3.new(2.427, 1.125, 5.495), Vector3.new(2.57, 1.4, 5.818), Vector3.new(2.712, 1.125, 6.141), Vector3.new(2.855, 0.3, 6.465)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4500, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.4589, function() local x = find(h, "Gear6"); local P = {Vector3.new(0.688, 0.3, 5.48), Vector3.new(0.731, 1.125, 5.822), Vector3.new(0.774, 1.4, 6.165), Vector3.new(0.817, 1.125, 6.507), Vector3.new(0.86, 0.3, 6.85)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4589, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(0.688, 0.3, 5.48), Vector3.new(0.731, 1.125, 5.822), Vector3.new(0.774, 1.4, 6.165), Vector3.new(0.817, 1.125, 6.507), Vector3.new(0.86, 0.3, 6.85)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4876, function() local x = find(h, "Gear2"); local P = {Vector3.new(4.941, 0.3, -3.953), Vector3.new(5.25, 1.125, -4.2), Vector3.new(5.559, 1.4, -4.448), Vector3.new(5.868, 1.125, -4.695), Vector3.new(6.176, 0.3, -4.942)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.4876, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(4.941, 0.3, -3.953), Vector3.new(5.25, 1.125, -4.2), Vector3.new(5.559, 1.4, -4.448), Vector3.new(5.868, 1.125, -4.695), Vector3.new(6.176, 0.3, -4.942)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5025, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.5200, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(514.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.5375, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-257.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.5550, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.5550, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(102.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.6250, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.6367, function() local x = find(h, "Lock2"); x.Size = Vector3.new(5.25, 0.4375, 5.25); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.2, 0.35, 4.2)}):Play() end)
  task.delay(3.6367, function() local x = find(h, "Lock2Glow"); x.Size = Vector3.new(5.4075, 0.4506, 5.4075); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(4.326, 0.3605, 4.326)}):Play() end)
  task.delay(3.6367, function() local x = find(h, "Clang2.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6367, function() local x = find(h, "Clang2.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6367, function() local x = find(h, "Clang2.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6367, function() local x = find(h, "Clang2.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6367, function() local x = find(h, "Clang2.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6367, function() local x = find(h, "Clang2Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6367, function() local x = find(h, "Clang2Sky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6367, function() local x = find(h, "ClangB2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6367, function() local x = find(h, "ClangF2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6367, function() local x = find(h, "ClangF2.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6367, function() local x = find(h, "ClangL2.L"); if not x then return end; x.Brightness = 1.2 end)
  task.delay(3.6367, function() if h.screen == false then return end; camfx("shake", {amp = 0.45999999999999996, freq = 26, time = 0.28}) end)
  task.delay(3.6542, function() local x = find(h, "Clang2.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6600, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(514.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.6717, function() local x = find(h, "ClangF2Dust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.6775, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.6775, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-257.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.6910, function() local x = find(h, "Gear1"); local P = {Vector3.new(4.01, 0.844, -5.828), Vector3.new(4.055, 0.844, -5.894)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6910, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(4.01, 0.844, -5.828), Vector3.new(4.055, 0.844, -5.894)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6950, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(102.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.7179, function() local x = find(h, "Gear9"); local P = {Vector3.new(-7.028, 0.629, -1.705), Vector3.new(-7.106, 0.629, -1.724)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7179, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-7.028, 0.629, -1.705), Vector3.new(-7.106, 0.629, -1.724)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7242, function() local x = find(h, "Lock2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 2.975); local ang = math.rad(160 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 2.975 then c:Disconnect() end end) end)
  task.delay(3.7242, function() local x = find(h, "Lock2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 2.975); local ang = math.rad(160 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 2.975 then c:Disconnect() end end) end)
  task.delay(3.7300, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.7417, function() local x = find(h, "Clang2.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7417, function() local x = find(h, "ClangL2.L"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(3.7592, function() local x = find(h, "Clang2.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7592, function() local x = find(h, "ClangB2.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7654, function() local x = find(h, "Gear11"); local P = {Vector3.new(-4.296, 0.757, -7.519), Vector3.new(-4.336, 0.757, -7.589)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7654, function() local x = find(h, "Gear11Glow"); local P = {Vector3.new(-4.296, 0.757, -7.519), Vector3.new(-4.336, 0.757, -7.589)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7696, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1.548, 0.778, -9.316), Vector3.new(-1.561, 0.778, -9.395)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7696, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1.548, 0.778, -9.316), Vector3.new(-1.561, 0.778, -9.395)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7767, function() local x = find(h, "Clang2Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.7860, function() local x = find(h, "Gear8"); local P = {Vector3.new(-8.906, 0.896, 5.958), Vector3.new(-8.972, 0.896, 6.002)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7860, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-8.906, 0.896, 5.958), Vector3.new(-8.972, 0.896, 6.002)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7872, function() local x = find(h, "Gear1"); local P = {Vector3.new(4.055, 0.672, -5.894), Vector3.new(4.1, 0.672, -5.96)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.7872, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(4.055, 0.672, -5.894), Vector3.new(4.1, 0.672, -5.96)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8000, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.8000, function() local x = find(h, "Sky2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(514.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.8033, function() local x = find(h, "Gear4"); local P = {Vector3.new(9.065, 0.827, 6.313), Vector3.new(9.131, 0.827, 6.359)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8033, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(9.065, 0.827, 6.313), Vector3.new(9.131, 0.827, 6.359)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8142, function() local x = find(h, "Gear9"); local P = {Vector3.new(-7.106, 0.518, -1.724), Vector3.new(-7.184, 0.518, -1.743)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8142, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-7.106, 0.518, -1.724), Vector3.new(-7.184, 0.518, -1.743)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8175, function() local x = find(h, "Sky1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-257.143 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.8263, function() local x = find(h, "Gear10"); local P = {Vector3.new(-6.103, 0.671, -6.49), Vector3.new(-6.158, 0.671, -6.548)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8263, function() local x = find(h, "Gear10Glow"); local P = {Vector3.new(-6.103, 0.671, -6.49), Vector3.new(-6.158, 0.671, -6.548)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8289, function() local x = find(h, "Gear3"); local P = {Vector3.new(8.905, 0.606, 1.911), Vector3.new(8.983, 0.606, 1.928)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8289, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(8.905, 0.606, 1.911), Vector3.new(8.983, 0.606, 1.928)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8350, function() local x = find(h, "Sky0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(102.857 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.8455, function() local x = find(h, "Gear7"); local P = {Vector3.new(-6.815, 0.873, 8.762), Vector3.new(-6.864, 0.873, 8.825)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8455, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-6.815, 0.873, 8.762), Vector3.new(-6.864, 0.873, 8.825)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8525, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.8551, function() local x = find(h, "Gear5"); local P = {Vector3.new(2.855, 0.759, 6.465), Vector3.new(2.887, 0.759, 6.538)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8551, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(2.855, 0.759, 6.465), Vector3.new(2.887, 0.759, 6.538)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8616, function() local x = find(h, "Gear11"); local P = {Vector3.new(-4.336, 0.609, -7.589), Vector3.new(-4.375, 0.609, -7.658)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8616, function() local x = find(h, "Gear11Glow"); local P = {Vector3.new(-4.336, 0.609, -7.589), Vector3.new(-4.375, 0.609, -7.658)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8658, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1.561, 0.629, -9.395), Vector3.new(-1.574, 0.629, -9.474)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8658, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1.561, 0.629, -9.395), Vector3.new(-1.574, 0.629, -9.474)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8700, function() local x = find(h, "Sky0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.8700, function() local x = find(h, "Sky0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(33.8, 0.05, 33.8)}):Play() end)
  task.delay(3.8700, function() local x = find(h, "Sky1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.8700, function() local x = find(h, "Sky1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(24.336, 0.05, 24.336)}):Play() end)
  task.delay(3.8700, function() local x = find(h, "Sky2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.8700, function() local x = find(h, "Sky2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12.168, 0.05, 12.168)}):Play() end)
  task.delay(3.8789, function() local x = find(h, "Gear6"); local P = {Vector3.new(0.86, 0.731, 6.85), Vector3.new(0.87, 0.731, 6.929)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8789, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(0.86, 0.731, 6.85), Vector3.new(0.87, 0.731, 6.929)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8823, function() local x = find(h, "Gear8"); local P = {Vector3.new(-8.972, 0.714, 6.002), Vector3.new(-9.039, 0.714, 6.046)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8823, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-8.972, 0.714, 6.002), Vector3.new(-9.039, 0.714, 6.046)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8835, function() local x = find(h, "Gear1"); local P = {Vector3.new(4.1, 0.553, -5.96), Vector3.new(4.146, 0.553, -6.026)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8835, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(4.1, 0.553, -5.96), Vector3.new(4.146, 0.553, -6.026)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8996, function() local x = find(h, "Gear4"); local P = {Vector3.new(9.131, 0.665, 6.359), Vector3.new(9.196, 0.665, 6.405)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.8996, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(9.131, 0.665, 6.359), Vector3.new(9.196, 0.665, 6.405)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9050, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.9076, function() local x = find(h, "Gear2"); local P = {Vector3.new(6.176, 0.73, -4.942), Vector3.new(6.239, 0.73, -4.992)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9076, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(6.176, 0.73, -4.942), Vector3.new(6.239, 0.73, -4.992)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9104, function() local x = find(h, "Gear9"); local P = {Vector3.new(-7.184, 0.441, -1.743), Vector3.new(-7.262, 0.441, -1.762)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9104, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-7.184, 0.441, -1.743), Vector3.new(-7.262, 0.441, -1.762)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9200, function() local x = find(h, "Late1Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9225, function() local x = find(h, "Gear10"); local P = {Vector3.new(-6.158, 0.551, -6.548), Vector3.new(-6.213, 0.551, -6.606)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9225, function() local x = find(h, "Gear10Glow"); local P = {Vector3.new(-6.158, 0.551, -6.548), Vector3.new(-6.213, 0.551, -6.606)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9251, function() local x = find(h, "Gear3"); local P = {Vector3.new(8.983, 0.502, 1.928), Vector3.new(9.062, 0.502, 1.945)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9251, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(8.983, 0.502, 1.928), Vector3.new(9.062, 0.502, 1.945)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9417, function() local x = find(h, "Gear7"); local P = {Vector3.new(-6.864, 0.692, 8.825), Vector3.new(-6.913, 0.692, 8.888)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9417, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-6.864, 0.692, 8.825), Vector3.new(-6.913, 0.692, 8.888)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9514, function() local x = find(h, "Gear5"); local P = {Vector3.new(2.887, 0.611, 6.538), Vector3.new(2.92, 0.611, 6.611)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9514, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(2.887, 0.611, 6.538), Vector3.new(2.92, 0.611, 6.611)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9575, function() local x = find(h, "Twist0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.9575, function() local x = find(h, "Twist2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.9575, function() local x = find(h, "Twist4.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.9578, function() local x = find(h, "Gear11"); local P = {Vector3.new(-4.375, 0.508, -7.658), Vector3.new(-4.415, 0.508, -7.728)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9578, function() local x = find(h, "Gear11Glow"); local P = {Vector3.new(-4.375, 0.508, -7.658), Vector3.new(-4.415, 0.508, -7.728)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9621, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1.574, 0.526, -9.474), Vector3.new(-1.587, 0.526, -9.553)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9621, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1.574, 0.526, -9.474), Vector3.new(-1.587, 0.526, -9.553)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9750, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(3.9752, function() local x = find(h, "Gear6"); local P = {Vector3.new(0.87, 0.595, 6.929), Vector3.new(0.88, 0.595, 7.009)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9752, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(0.87, 0.595, 6.929), Vector3.new(0.88, 0.595, 7.009)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9785, function() local x = find(h, "Gear8"); local P = {Vector3.new(-9.039, 0.589, 6.046), Vector3.new(-9.105, 0.589, 6.091)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9785, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-9.039, 0.589, 6.046), Vector3.new(-9.105, 0.589, 6.091)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9797, function() local x = find(h, "Gear1"); local P = {Vector3.new(4.146, 0.413, -6.026), Vector3.new(4.191, 0.413, -6.092)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9797, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(4.146, 0.413, -6.026), Vector3.new(4.191, 0.413, -6.092)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9900, function() local x = find(h, "Late1.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(31) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9958, function() local x = find(h, "Gear4"); local P = {Vector3.new(9.196, 0.552, 6.405), Vector3.new(9.262, 0.552, 6.45)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.9958, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(9.196, 0.552, 6.405), Vector3.new(9.262, 0.552, 6.45)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0039, function() local x = find(h, "Gear2"); local P = {Vector3.new(6.239, 0.594, -4.992), Vector3.new(6.301, 0.594, -5.042)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0039, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(6.239, 0.594, -4.992), Vector3.new(6.301, 0.594, -5.042)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0067, function() local x = find(h, "Gear9"); local P = {Vector3.new(-7.262, 0.351, -1.762), Vector3.new(-7.339, 0.351, -1.781)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0067, function() local x = find(h, "Gear9Glow"); local P = {Vector3.new(-7.262, 0.351, -1.762), Vector3.new(-7.339, 0.351, -1.781)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0100, function() local x = find(h, "Anvil"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(4.0100, function() local x = find(h, "Anvil"); TweenService:Create(x, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 0.875, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1, 0.875, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(4.0188, function() local x = find(h, "Gear10"); local P = {Vector3.new(-6.213, 0.469, -6.606), Vector3.new(-6.268, 0.469, -6.665)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0188, function() local x = find(h, "Gear10Glow"); local P = {Vector3.new(-6.213, 0.469, -6.606), Vector3.new(-6.268, 0.469, -6.665)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0214, function() local x = find(h, "Gear3"); local P = {Vector3.new(9.062, 0.43, 1.945), Vector3.new(9.14, 0.43, 1.962)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0214, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(9.062, 0.43, 1.945), Vector3.new(9.14, 0.43, 1.962)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0275, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.0300, function() local x = find(h, "Late1Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.0380, function() local x = find(h, "Gear7"); local P = {Vector3.new(-6.913, 0.568, 8.888), Vector3.new(-6.963, 0.568, 8.951)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0380, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-6.913, 0.568, 8.888), Vector3.new(-6.963, 0.568, 8.951)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0450, function() local x = find(h, "Twist1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(4.0450, function() local x = find(h, "Twist3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(4.0450, function() local x = find(h, "Twist5.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(4.0450, function() local x = find(h, "AnvilF.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.0450, function() local x = find(h, "AnvilF.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.0476, function() local x = find(h, "Gear5"); local P = {Vector3.new(2.92, 0.509, 6.611), Vector3.new(2.952, 0.509, 6.684)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0476, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(2.92, 0.509, 6.611), Vector3.new(2.952, 0.509, 6.684)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0541, function() local x = find(h, "Gear11"); local P = {Vector3.new(-4.415, 0.388, -7.728), Vector3.new(-4.455, 0.388, -7.797)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0541, function() local x = find(h, "Gear11Glow"); local P = {Vector3.new(-4.415, 0.388, -7.728), Vector3.new(-4.455, 0.388, -7.797)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0583, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1.587, 0.405, -9.553), Vector3.new(-1.6, 0.405, -9.632)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0583, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1.587, 0.405, -9.553), Vector3.new(-1.6, 0.405, -9.632)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0714, function() local x = find(h, "Gear6"); local P = {Vector3.new(0.88, 0.501, 7.009), Vector3.new(0.89, 0.501, 7.088)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0714, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(0.88, 0.501, 7.009), Vector3.new(0.89, 0.501, 7.088)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0747, function() local x = find(h, "Gear8"); local P = {Vector3.new(-9.105, 0.441, 6.091), Vector3.new(-9.171, 0.441, 6.135)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0747, function() local x = find(h, "Gear8Glow"); local P = {Vector3.new(-9.105, 0.441, 6.091), Vector3.new(-9.171, 0.441, 6.135)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0800, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.0800, function() local x = find(h, "AnvilFDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.0921, function() local x = find(h, "Gear4"); local P = {Vector3.new(9.262, 0.42, 6.45), Vector3.new(9.328, 0.42, 6.496)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0921, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(9.262, 0.42, 6.45), Vector3.new(9.328, 0.42, 6.496)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1001, function() local x = find(h, "Gear2"); local P = {Vector3.new(6.301, 0.501, -5.042), Vector3.new(6.364, 0.501, -5.092)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1001, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(6.301, 0.501, -5.042), Vector3.new(6.364, 0.501, -5.092)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1150, function() local x = find(h, "Gear10"); local P = {Vector3.new(-6.268, 0.372, -6.665), Vector3.new(-6.323, 0.372, -6.723)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1150, function() local x = find(h, "Gear10Glow"); local P = {Vector3.new(-6.268, 0.372, -6.665), Vector3.new(-6.323, 0.372, -6.723)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1176, function() local x = find(h, "Gear3"); local P = {Vector3.new(9.14, 0.345, 1.962), Vector3.new(9.218, 0.345, 1.978)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1176, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(9.14, 0.345, 1.962), Vector3.new(9.218, 0.345, 1.978)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1342, function() local x = find(h, "Gear7"); local P = {Vector3.new(-6.963, 0.421, 8.951), Vector3.new(-7.012, 0.421, 9.014)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1342, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-6.963, 0.421, 8.951), Vector3.new(-7.012, 0.421, 9.014)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1439, function() local x = find(h, "Gear5"); local P = {Vector3.new(2.952, 0.389, 6.684), Vector3.new(2.984, 0.389, 6.757)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1439, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(2.952, 0.389, 6.684), Vector3.new(2.984, 0.389, 6.757)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1500, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.1677, function() local x = find(h, "Gear6"); local P = {Vector3.new(0.89, 0.39, 7.088), Vector3.new(0.9, 0.39, 7.167)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1677, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(0.89, 0.39, 7.088), Vector3.new(0.9, 0.39, 7.167)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1964, function() local x = find(h, "Gear2"); local P = {Vector3.new(6.364, 0.39, -5.092), Vector3.new(6.426, 0.39, -5.142)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.1964, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(6.364, 0.39, -5.092), Vector3.new(6.426, 0.39, -5.142)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.2025, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.2200, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(4.2200, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(4.2550, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.3250, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.3600, function() local x = find(h, "Swing"); local P = {Vector3.new(3.6, 8.5, 0), Vector3.new(2.6, 7.6, -3.6), Vector3.new(1, 2, -4.6)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.245, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.3600, function() local x = find(h, "Swing.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(4.3775, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.4300, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.5000, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.5525, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.6050, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.6050, function() local x = find(h, "Swing.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(4.6050, function() local x = find(h, "Blow.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6050, function() local x = find(h, "Blow.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6050, function() local x = find(h, "Blow.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6050, function() local x = find(h, "Blow.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6050, function() local x = find(h, "Blow.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(34) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6050, function() local x = find(h, "BlowSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(60) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6050, function() local x = find(h, "BlowSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(60) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6050, function() local x = find(h, "BlowF.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6050, function() local x = find(h, "BlowF.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(46) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6050, function() local x = find(h, "BlowFDome"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(4.6050, function() local x = find(h, "BlowFDome"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(38, 13.68, 38)}):Play() end)
  task.delay(4.6050, function() local x = find(h, "BlowFDome"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 6.89, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1, 6.89, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(4.6050, function() local x = find(h, "BlowFShell"); if not x then return end; x.Transparency = 0.86 end)
  task.delay(4.6050, function() local x = find(h, "BlowFShell"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(34.96, 12.5856, 34.96)}):Play() end)
  task.delay(4.6050, function() local x = find(h, "BlowFShell"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 6.3428, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1, 6.3428, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(4.6050, function() local x = find(h, "Born0.H.Head"); if not x then return end; x.Rate = 30 end)
  task.delay(4.6050, function() local x = find(h, "Born0.H.Head"); if not x then return end; x.Enabled = true task.delay(0.735, function() local x = find(h, "Born0.H.Head"); if not x then return end; x.Enabled = false end) end)
  task.delay(4.6050, function() local x = find(h, "Born0"); local P = {Vector3.new(1, 2, -4.6), Vector3.new(-0.5367636227955526, 10, -2), Vector3.new(3.518909110292068, 4.7433628791873055, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.735, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6050, function() local x = find(h, "Born0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(4.6050, function() local x = find(h, "Born1.H.Head"); if not x then return end; x.Rate = 30 end)
  task.delay(4.6050, function() local x = find(h, "Born1.H.Head"); if not x then return end; x.Enabled = true task.delay(0.735, function() local x = find(h, "Born1.H.Head"); if not x then return end; x.Enabled = false end) end)
  task.delay(4.6050, function() local x = find(h, "Born1"); local P = {Vector3.new(1, 2, -4.6), Vector3.new(-1.8356254643401666, 11, 0.02235732983410177), Vector3.new(-2.622322091914524, 4.659486897720378, 3.3705955497235034)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.735, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6050, function() local x = find(h, "Born1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(4.6050, function() local x = find(h, "Born2.H.Head"); if not x then return end; x.Rate = 30 end)
  task.delay(4.6050, function() local x = find(h, "Born2.H.Head"); if not x then return end; x.Enabled = true task.delay(0.735, function() local x = find(h, "Born2.H.Head"); if not x then return end; x.Enabled = false end) end)
  task.delay(4.6050, function() local x = find(h, "Born2"); local P = {Vector3.new(1, 2, -4.6), Vector3.new(1.7908708923174854, 12, -4.87545941960488), Vector3.new(-1.7273272966893067, 3.3572399799190595, -4.792432366008133)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.735, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.6050, function() local x = find(h, "Born2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(4.6050, function() local x = find(h, "Lamp2.L"); if not x then return end; x.Brightness = 2 end)
  task.delay(4.6050, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.18 end)
  task.delay(4.6050, function() if h.screen == false then return end; camfx("shake", {amp = 0.6, freq = 24, time = 0.56}) end)
  task.delay(4.6225, function() local x = find(h, "Blow.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(13) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6400, function() local x = find(h, "BlowFDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(15) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6400, function() local x = find(h, "BlowPOut"); if not x then return end; x.Enabled = true end)
  task.delay(4.6400, function() local x = find(h, "BlowPOut"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 3.6}):Play() end)
  task.delay(4.6400, function() local x = find(h, "BlowPOut"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1925, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 1.26}):Play() end)
  task.delay(4.6400, function() local x = find(h, "BlowPMid"); if not x then return end; x.Enabled = true end)
  task.delay(4.6400, function() local x = find(h, "BlowPMid"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 2.016}):Play() end)
  task.delay(4.6400, function() local x = find(h, "BlowPMid"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1925, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.7056}):Play() end)
  task.delay(4.6400, function() local x = find(h, "BlowPCore"); if not x then return end; x.Enabled = true end)
  task.delay(4.6400, function() local x = find(h, "BlowPCore"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.72}):Play() end)
  task.delay(4.6400, function() local x = find(h, "BlowPCore"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1925, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.252}):Play() end)
  task.delay(4.6575, function() local x = find(h, "BlowB.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.6633, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(4.6750, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.6925, function() local x = find(h, "Anvil"); TweenService:Create(x, TweenInfo.new(0.875, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.7100, function() local x = find(h, "Blow.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.7100, function() local x = find(h, "BlowFDome"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.7100, function() local x = find(h, "BlowFShell"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.7100, function() local x = find(h, "Lamp2.L"); TweenService:Create(x, TweenInfo.new(1.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(4.7275, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.7275, function() local x = find(h, "Blow.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.7450, function() local x = find(h, "BlowSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.7800, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.7800, function() local x = find(h, "BlowF.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.8325, function() local x = find(h, "BlowB.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.8500, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.8500, function() local x = find(h, "Blow.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.9025, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.9550, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(4.9725, function() local x = find(h, "Blow.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.0075, function() local x = find(h, "BlowB.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.0075, function() local x = find(h, "BlowPOut"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(5.0075, function() local x = find(h, "BlowPOut"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(5.0075, function() local x = find(h, "BlowPMid"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(5.0075, function() local x = find(h, "BlowPMid"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(5.0075, function() local x = find(h, "BlowPCore"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(5.0075, function() local x = find(h, "BlowPCore"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(5.0250, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.0775, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.0950, function() local x = find(h, "Blow.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(5.1265, function() local x = find(h, "GearBolt11"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0258, 0.0394, 0.0298)}):Play() end)
  task.delay(5.1300, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.2000, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.2525, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.2700, function() local x = find(h, "ScarRim"); TweenService:Create(x, TweenInfo.new(2.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0364, -2.2654, -0.0396, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907) or CFrame.new(0.0364, -2.2654, -0.0396, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907)}):Play() end)
  task.delay(5.2900, function() local x = find(h, "GearBolt9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0191, 0.029, 0.022)}):Play() end)
  task.delay(5.3050, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.3059, function() local x = find(h, "ScarChip7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0879, 0.0426, 0.0538)}):Play() end)
  task.delay(5.3118, function() local x = find(h, "GearBolt4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0165, 0.0252, 0.0191)}):Play() end)
  task.delay(5.3139, function() local x = find(h, "GearBolt7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0162, 0.0247, 0.0187)}):Play() end)
  task.delay(5.3204, function() local x = find(h, "GearBolt8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0194, 0.0296, 0.0224)}):Play() end)
  task.delay(5.3379, function() local x = find(h, "ScarChip5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0919, 0.0793, 0.0756)}):Play() end)
  task.delay(5.3400, function() local x = find(h, "Born0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(5.3400, function() local x = find(h, "Born1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(5.3400, function() local x = find(h, "Born2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(5.3400, function() local x = find(h, "World0Rail"); if not x then return end; x.Transparency = 0.8 end)
  task.delay(5.3400, function() local x = find(h, "World0"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.3400, function() local x = find(h, "World0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(5.3400, function() local x = find(h, "World0"); local P = {Vector3.new(3.519, 4.743, 0), Vector3.new(3.465, 4.726, 0.642), Vector3.new(3.307, 4.674, 1.265), Vector3.new(3.047, 4.59, 1.85), Vector3.new(2.696, 4.476, 2.378), Vector3.new(2.262, 4.335, 2.834), Vector3.new(1.759, 4.172, 3.204), Vector3.new(1.204, 3.991, 3.477), Vector3.new(0.611, 3.799, 3.644), Vector3.new(0, 3.6, 3.7), Vector3.new(-0.611, 3.401, 3.644), Vector3.new(-1.204, 3.209, 3.477), Vector3.new(-1.759, 3.028, 3.204), Vector3.new(-2.262, 2.865, 2.834), Vector3.new(-2.696, 2.724, 2.378), Vector3.new(-3.047, 2.61, 1.85), Vector3.new(-3.307, 2.526, 1.265), Vector3.new(-3.465, 2.474, 0.642), Vector3.new(-3.519, 2.457, 0)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 3.0625, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(5.3400, function() local x = find(h, "World0.A.Halo"); if not x then return end; x.Rate = 6.78 end)
  task.delay(5.3400, function() local x = find(h, "World0.A.Halo"); if not x then return end; x.Enabled = true task.delay(3.0625, function() local x = find(h, "World0.A.Halo"); if not x then return end; x.Enabled = false end) end)
  task.delay(5.3400, function() local x = find(h, "World0.A.Dust"); if not x then return end; x.Rate = 10.54 end)
  task.delay(5.3400, function() local x = find(h, "World0.A.Dust"); if not x then return end; x.Enabled = true task.delay(3.0625, function() local x = find(h, "World0.A.Dust"); if not x then return end; x.Enabled = false end) end)
  task.delay(5.3400, function() local x = find(h, "World1Rail"); if not x then return end; x.Transparency = 0.8 end)
  task.delay(5.3400, function() local x = find(h, "World1"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.3400, function() local x = find(h, "World1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(5.3400, function() local x = find(h, "World1"); local P = {Vector3.new(-2.622, 4.659, 3.371), Vector3.new(-2.04, 4.424, 3.811), Vector3.new(-1.395, 4.164, 4.135), Vector3.new(-0.708, 3.886, 4.333), Vector3.new(0, 3.6, 4.4), Vector3.new(0.708, 3.314, 4.333), Vector3.new(1.395, 3.036, 4.135), Vector3.new(2.04, 2.776, 3.811), Vector3.new(2.622, 2.541, 3.371), Vector3.new(3.125, 2.337, 2.828), Vector3.new(3.533, 2.173, 2.2), Vector3.new(3.834, 2.051, 1.505), Vector3.new(4.018, 1.977, 0.764), Vector3.new(4.08, 1.952, 0), Vector3.new(4.018, 1.977, -0.764), Vector3.new(3.834, 2.051, -1.505), Vector3.new(3.533, 2.173, -2.2), Vector3.new(3.125, 2.337, -2.828), Vector3.new(2.622, 2.541, -3.371)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 3.0625, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(5.3400, function() local x = find(h, "World1.A.Halo"); if not x then return end; x.Rate = 6.78 end)
  task.delay(5.3400, function() local x = find(h, "World1.A.Halo"); if not x then return end; x.Enabled = true task.delay(3.0625, function() local x = find(h, "World1.A.Halo"); if not x then return end; x.Enabled = false end) end)
  task.delay(5.3400, function() local x = find(h, "World1.A.Dust"); if not x then return end; x.Rate = 10.54 end)
  task.delay(5.3400, function() local x = find(h, "World1.A.Dust"); if not x then return end; x.Enabled = true task.delay(3.0625, function() local x = find(h, "World1.A.Dust"); if not x then return end; x.Enabled = false end) end)
  task.delay(5.3400, function() local x = find(h, "World2Rail"); if not x then return end; x.Transparency = 0.8 end)
  task.delay(5.3400, function() local x = find(h, "World2"); if not x then return end; x.Transparency = 0 end)
  task.delay(5.3400, function() local x = find(h, "World2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(5.3400, function() local x = find(h, "World2"); local P = {Vector3.new(-1.727, 3.357, -4.792), Vector3.new(-0.877, 3.477, -5.023), Vector3.new(0, 3.6, -5.1), Vector3.new(0.877, 3.723, -5.023), Vector3.new(1.727, 3.843, -4.792), Vector3.new(2.525, 3.955, -4.417), Vector3.new(3.246, 4.056, -3.907), Vector3.new(3.869, 4.144, -3.278), Vector3.new(4.374, 4.215, -2.55), Vector3.new(4.746, 4.267, -1.744), Vector3.new(4.974, 4.299, -0.886), Vector3.new(5.05, 4.31, 0), Vector3.new(4.974, 4.299, 0.886), Vector3.new(4.746, 4.267, 1.744), Vector3.new(4.374, 4.215, 2.55), Vector3.new(3.869, 4.144, 3.278), Vector3.new(3.246, 4.056, 3.907), Vector3.new(2.525, 3.955, 4.417), Vector3.new(1.727, 3.843, 4.792)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 3.0625, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(5.3400, function() local x = find(h, "World2.A.Halo"); if not x then return end; x.Rate = 6.78 end)
  task.delay(5.3400, function() local x = find(h, "World2.A.Halo"); if not x then return end; x.Enabled = true task.delay(3.0625, function() local x = find(h, "World2.A.Halo"); if not x then return end; x.Enabled = false end) end)
  task.delay(5.3400, function() local x = find(h, "World2.A.Dust"); if not x then return end; x.Rate = 10.54 end)
  task.delay(5.3400, function() local x = find(h, "World2.A.Dust"); if not x then return end; x.Enabled = true task.delay(3.0625, function() local x = find(h, "World2.A.Dust"); if not x then return end; x.Enabled = false end) end)
  task.delay(5.3750, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.3944, function() local x = find(h, "ScarChip15"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.09, 0.0777, 0.0741)}):Play() end)
  task.delay(5.3988, function() local x = find(h, "ScarChip18"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0539, 0.0693, 0.0762)}):Play() end)
  task.delay(5.4275, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.4301, function() local x = find(h, "ScarChip3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0609, 0.0783, 0.0861)}):Play() end)
  task.delay(5.4664, function() local x = find(h, "ScarChip2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0937, 0.0454, 0.0574)}):Play() end)
  task.delay(5.4800, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.4893, function() local x = find(h, "ScarChip14"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1202, 0.0408, 0.1097)}):Play() end)
  task.delay(5.5120, function() local x = find(h, "GearBolt5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0164, 0.025, 0.0189)}):Play() end)
  task.delay(5.5376, function() local x = find(h, "GearBolt6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0214, 0.0326, 0.0247)}):Play() end)
  task.delay(5.5393, function() local x = find(h, "GearBolt0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0181, 0.0275, 0.0209)}):Play() end)
  task.delay(5.5500, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.5573, function() local x = find(h, "ScarChip4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1253, 0.0426, 0.1143)}):Play() end)
  task.delay(5.5724, function() local x = find(h, "GearBolt2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0202, 0.0308, 0.0233)}):Play() end)
  task.delay(5.5738, function() local x = find(h, "ScarChip12"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0492, 0.0238, 0.0301)}):Play() end)
  task.delay(5.6025, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.6025, function() local x = find(h, "BlowPOut"); if not x then return end; x.Enabled = false end)
  task.delay(5.6025, function() local x = find(h, "BlowPMid"); if not x then return end; x.Enabled = false end)
  task.delay(5.6025, function() local x = find(h, "BlowPCore"); if not x then return end; x.Enabled = false end)
  task.delay(5.6200, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.6200, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.6200, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.6200, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(5.6200, function() local x = find(h, "Gear0"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0997, 0.0165, 0.0986)}):Play() end)
  task.delay(5.6200, function() local x = find(h, "Gear0Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0997, 0.0165, 0.0986)}):Play() end)
  task.delay(5.6361, function() local x = find(h, "ScarChip11"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0566, 0.0448, 0.0531)}):Play() end)
  task.delay(5.6550, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.6557, function() local x = find(h, "GearBolt1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0246, 0.0375, 0.0284)}):Play() end)
  task.delay(5.6900, function() local x = find(h, "Gear1"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.115, 0.0173, 0.115)}):Play() end)
  task.delay(5.6900, function() local x = find(h, "Gear1Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.115, 0.0173, 0.115)}):Play() end)
  task.delay(5.7110, function() local x = find(h, "GearBolt10"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.024, 0.0365, 0.0277)}):Play() end)
  task.delay(5.7250, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.7371, function() local x = find(h, "ScarChip9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1139, 0.0387, 0.1039)}):Play() end)
  task.delay(5.7600, function() local x = find(h, "Gear2"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0909, 0.015, 0.0899)}):Play() end)
  task.delay(5.7600, function() local x = find(h, "Gear2Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0909, 0.015, 0.0899)}):Play() end)
  task.delay(5.7775, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.7878, function() local x = find(h, "GearBolt3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0252, 0.0385, 0.0291)}):Play() end)
  task.delay(5.8297, function() local x = find(h, "ScarChip8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0824, 0.1058, 0.1164)}):Play() end)
  task.delay(5.8300, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.8300, function() local x = find(h, "Gear3"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0698, 0.0105, 0.0698)}):Play() end)
  task.delay(5.8300, function() local x = find(h, "Gear3Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0698, 0.0105, 0.0698)}):Play() end)
  task.delay(5.8307, function() local x = find(h, "ScarChip16"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1071, 0.0847, 0.1004)}):Play() end)
  task.delay(5.8503, function() local x = find(h, "ScarChip0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0493, 0.0426, 0.0406)}):Play() end)
  task.delay(5.8758, function() local x = find(h, "ScarChip1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1002, 0.0793, 0.094)}):Play() end)
  task.delay(5.8851, function() local x = find(h, "ScarChip10"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0387, 0.0334, 0.0319)}):Play() end)
  task.delay(5.9000, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.9000, function() local x = find(h, "Gear4"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1087, 0.018, 0.1076)}):Play() end)
  task.delay(5.9000, function() local x = find(h, "Gear4Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1087, 0.018, 0.1076)}):Play() end)
  task.delay(5.9028, function() local x = find(h, "ScarChip13"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0785, 0.1009, 0.111)}):Play() end)
  task.delay(5.9194, function() local x = find(h, "ScarChip17"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1152, 0.0558, 0.0705)}):Play() end)
  task.delay(5.9198, function() local x = find(h, "ScarChip19"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1044, 0.0355, 0.0952)}):Play() end)
  task.delay(5.9525, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(5.9614, function() local x = find(h, "ScarChip6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1128, 0.0893, 0.1058)}):Play() end)
  task.delay(5.9700, function() local x = find(h, "Gear5"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0988, 0.0149, 0.0988)}):Play() end)
  task.delay(5.9700, function() local x = find(h, "Gear5Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0988, 0.0149, 0.0988)}):Play() end)
  task.delay(6.0050, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(6.0400, function() local x = find(h, "Gear6"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.091, 0.015, 0.0901)}):Play() end)
  task.delay(6.0400, function() local x = find(h, "Gear6Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.091, 0.015, 0.0901)}):Play() end)
  task.delay(6.0750, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(6.1100, function() local x = find(h, "Gear7"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1206, 0.0181, 0.1206)}):Play() end)
  task.delay(6.1100, function() local x = find(h, "Gear7Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1206, 0.0181, 0.1206)}):Play() end)
  task.delay(6.1275, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(6.1450, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.1450, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.1800, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(6.1800, function() local x = find(h, "Gear8"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1215, 0.0201, 0.1203)}):Play() end)
  task.delay(6.1800, function() local x = find(h, "Gear8Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1215, 0.0201, 0.1203)}):Play() end)
  task.delay(6.2150, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2150, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2325, function() local x = find(h, "Lock0"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.2325, function() local x = find(h, "Lock0Glow"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.2325, function() local x = find(h, "Lock1"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.2325, function() local x = find(h, "Lock1Glow"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.2325, function() local x = find(h, "Lock2"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.2325, function() local x = find(h, "Lock2Glow"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.2500, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(6.2500, function() local x = find(h, "Gear9"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0742, 0.0111, 0.0742)}):Play() end)
  task.delay(6.2500, function() local x = find(h, "Gear9Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0742, 0.0111, 0.0742)}):Play() end)
  task.delay(6.2850, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2850, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3025, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(6.3200, function() local x = find(h, "Gear10"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0797, 0.0132, 0.0789)}):Play() end)
  task.delay(6.3200, function() local x = find(h, "Gear10Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0797, 0.0132, 0.0789)}):Play() end)
  task.delay(6.3550, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(6.3550, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3550, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.3900, function() local x = find(h, "Gear11"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0984, 0.0148, 0.0984)}):Play() end)
  task.delay(6.3900, function() local x = find(h, "Gear11Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0984, 0.0148, 0.0984)}):Play() end)
  task.delay(6.4250, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(6.4250, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.4250, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.4775, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(6.4950, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.4950, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.5300, function() local x = find(h, "Dial0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(82.286 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(6.5650, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.5650, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6000, function() local x = find(h, "Dial2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(411.429 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(6.6350, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6350, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6525, function() local x = find(h, "Dial1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.0875); local ang = math.rad(-205.714 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.0875 then c:Disconnect() end end) end)
  task.delay(6.6700, function() local x = find(h, "Dial0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.6700, function() local x = find(h, "Dial0"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(31.2, 0.05, 31.2)}):Play() end)
  task.delay(6.6700, function() local x = find(h, "Dial1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.6700, function() local x = find(h, "Dial1"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(22.464, 0.05, 22.464)}):Play() end)
  task.delay(6.6700, function() local x = find(h, "Dial2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(6.6700, function() local x = find(h, "Dial2"); TweenService:Create(x, TweenInfo.new(0.4375, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(11.232, 0.05, 11.232)}):Play() end)
  task.delay(6.7050, function() local x = find(h, "Gear8"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7050, function() local x = find(h, "Gear8Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7750, function() local x = find(h, "Gear9"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.7750, function() local x = find(h, "Gear9Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.8450, function() local x = find(h, "Gear10"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.8450, function() local x = find(h, "Gear10Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.9150, function() local x = find(h, "Gear11"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.9150, function() local x = find(h, "Gear11Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0200, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0200, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0200, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0200, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0200, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0200, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0200, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0200, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0200, function() local x = find(h, "GearBolt8"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0200, function() local x = find(h, "GearBolt9"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0200, function() local x = find(h, "GearBolt10"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.0200, function() local x = find(h, "GearBolt11"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip6"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip7"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip8"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip9"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip10"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip11"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip12"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip13"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip14"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip15"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip16"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip17"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip18"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1950, function() local x = find(h, "ScarChip19"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.3700, function() local x = find(h, "ScarRim"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.7900, function() local x = find(h, "World0Rail"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(7.7900, function() local x = find(h, "World0"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(7.7900, function() local x = find(h, "World1Rail"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(7.7900, function() local x = find(h, "World1"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(7.7900, function() local x = find(h, "World2Rail"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(7.7900, function() local x = find(h, "World2"); TweenService:Create(x, TweenInfo.new(0.6125, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(8.0525, function() local x = find(h, "World0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(8.0525, function() local x = find(h, "World1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(8.0525, function() local x = find(h, "World2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(8.60 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M