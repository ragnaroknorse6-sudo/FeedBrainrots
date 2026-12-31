-- EggHatch: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "EggHatch", DURATION = 3.77}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:glow_falloff", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_cel_4x4", "sim:ring_paint_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:dome", "sim:rock_0", "sim:rock_1", "sim:rock_2", "sim:rock_3", "sim:rock_4", "sim:star5"}}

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
  soft(I[0], "Brightness", 0.2)
  soft(I[0], "Enabled", true)
  I[0]:SetAttribute("InLighting", true)
  I[0].Parent = folder
  I[1] = Instance.new("Part"); I[1].Name = "Pop"
  I[1]:SetAttribute("SimPath", "Pop")
  soft(I[1], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(1.25, 1.25, 1.25))
  soft(I[1], "Transparency", 1)
  soft(I[1], "Shape", Enum.PartType.Ball)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("Attachment"); I[2].Name = "A"
  I[2]:SetAttribute("SimPath", "Pop.A")
  soft(I[2], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[2].Parent = I[1]
  I[3] = Instance.new("ParticleEmitter"); I[3].Name = "Flash"
  I[3]:SetAttribute("SimPath", "Pop.A.Flash")
  soft(I[3], "Brightness", 5)
  soft(I[3], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[3], "Enabled", true)
  soft(I[3], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[3], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[3], "FlipbookStartRandom", true)
  soft(I[3], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[3], "LightEmission", 1)
  soft(I[3], "LightInfluence", 0)
  soft(I[3], "Rate", 0)
  soft(I[3], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.125, 0), NumberSequenceKeypoint.new(1, 4.6875, 0)}))
  soft(I[3], "Speed", NumberRange.new(0, 0))
  I[3].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[3], "ZOffset", 4)
  I[3].Rate = 0
  I[3].Parent = I[2]
  I[4] = Instance.new("ParticleEmitter"); I[4].Name = "Burst"
  I[4]:SetAttribute("SimPath", "Pop.A.Burst")
  soft(I[4], "Brightness", 9)
  soft(I[4], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.6, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[4], "Enabled", true)
  soft(I[4], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[4], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[4], "FlipbookBlendFrames", false)
  soft(I[4], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[4], "LightInfluence", 0)
  soft(I[4], "Rate", 0)
  soft(I[4], "Rotation", NumberRange.new(0, 360))
  soft(I[4], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.125, 0), NumberSequenceKeypoint.new(1, 4.125, 0)}))
  soft(I[4], "Speed", NumberRange.new(0, 0))
  I[4].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[4], "ZOffset", 2)
  I[4].Rate = 0
  I[4].Parent = I[2]
  I[5] = Instance.new("ParticleEmitter"); I[5].Name = "Dark"
  I[5]:SetAttribute("SimPath", "Pop.A.Dark")
  soft(I[5], "Brightness", 3)
  soft(I[5], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.03, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.03, 0.14))}))
  soft(I[5], "Enabled", true)
  soft(I[5], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[5], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[5], "FlipbookBlendFrames", false)
  soft(I[5], "Lifetime", NumberRange.new(0.54, 0.54))
  soft(I[5], "LightInfluence", 0)
  soft(I[5], "Rate", 0)
  soft(I[5], "Rotation", NumberRange.new(0, 360))
  soft(I[5], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.625, 0), NumberSequenceKeypoint.new(1, 5, 0)}))
  soft(I[5], "Speed", NumberRange.new(0, 0))
  I[5].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[5], "ZOffset", 1)
  I[5].Rate = 0
  I[5].Parent = I[2]
  I[6] = Instance.new("ParticleEmitter"); I[6].Name = "Bits"
  I[6]:SetAttribute("SimPath", "Pop.Bits")
  soft(I[6], "Acceleration", Vector3.new(0, -7.318, 0))
  soft(I[6], "Brightness", 5)
  soft(I[6], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[6], "Drag", 2.213)
  soft(I[6], "Enabled", true)
  soft(I[6], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[6], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[6], "FlipbookStartRandom", true)
  soft(I[6], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[6], "LightEmission", 0.6)
  soft(I[6], "LightInfluence", 0)
  soft(I[6], "Rate", 0)
  soft(I[6], "RotSpeed", NumberRange.new(-173.3333, 173.3333))
  soft(I[6], "Rotation", NumberRange.new(0, 360))
  soft(I[6], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[6], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6875, 0.1875), NumberSequenceKeypoint.new(0.6, 0.5, 0.125), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[6], "Speed", NumberRange.new(8.3001, 18.4447))
  I[6].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[6], "ZOffset", 3)
  I[6].Rate = 0
  I[6].Parent = I[1]
  I[7] = Instance.new("ParticleEmitter"); I[7].Name = "Streaks"
  I[7]:SetAttribute("SimPath", "Pop.Streaks")
  soft(I[7], "Brightness", 5)
  soft(I[7], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[7], "Drag", 2.951)
  soft(I[7], "Enabled", true)
  soft(I[7], "Lifetime", NumberRange.new(0.24, 0.48))
  soft(I[7], "LightEmission", 1)
  soft(I[7], "LightInfluence", 0)
  soft(I[7], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[7], "Rate", 0)
  soft(I[7], "Rotation", NumberRange.new(90, 90))
  soft(I[7], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[7], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.625, 0.1875), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[7], "Speed", NumberRange.new(22.1336, 38.7339))
  soft(I[7], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(1, 1.4, 0)}))
  I[7].Texture = tex(assets, "sim:spark_needle")
  I[7].Rate = 0
  I[7].Parent = I[1]
  I[8] = Instance.new("ParticleEmitter"); I[8].Name = "Puffs"
  I[8]:SetAttribute("SimPath", "Pop.Puffs")
  soft(I[8], "Brightness", 4)
  soft(I[8], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.8, 0.78, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.42, 0.36, 0.75))}))
  soft(I[8], "Drag", 2.951)
  soft(I[8], "Enabled", true)
  soft(I[8], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[8], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[8], "FlipbookBlendFrames", false)
  soft(I[8], "Lifetime", NumberRange.new(0.525, 0.9))
  soft(I[8], "LightInfluence", 0.1)
  soft(I[8], "Rate", 0)
  soft(I[8], "Rotation", NumberRange.new(0, 360))
  soft(I[8], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[8], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[8], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(1, 1.375, 0)}))
  soft(I[8], "Speed", NumberRange.new(6.4556, 11.0668))
  I[8].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[8], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(0.6, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[8].Rate = 0
  I[8].Parent = I[1]
  I[9] = Instance.new("Part"); I[9].Name = "Ring"
  I[9]:SetAttribute("SimPath", "Ring")
  soft(I[9], "CFrame", CFrame.new(0, 0.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[9], "Size", Vector3.new(1, 0.1, 1))
  soft(I[9], "Transparency", 1)
  I[9].Anchored = true; I[9].CanCollide = false; I[9].CanQuery = false; I[9].CanTouch = false; I[9].CastShadow = false
  I[9].Parent = folder
  I[10] = Instance.new("Attachment"); I[10].Name = "A"
  I[10]:SetAttribute("SimPath", "Ring.A")
  soft(I[10], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[10].Parent = I[9]
  I[11] = Instance.new("ParticleEmitter"); I[11].Name = "Ring"
  I[11]:SetAttribute("SimPath", "Ring.A.Ring")
  soft(I[11], "Brightness", 7)
  soft(I[11], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[11], "Enabled", true)
  soft(I[11], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[11], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[11], "FlipbookBlendFrames", false)
  soft(I[11], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[11], "LightEmission", 0.5)
  soft(I[11], "LightInfluence", 0)
  soft(I[11], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[11], "Rate", 0)
  soft(I[11], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(1, 8, 0)}))
  soft(I[11], "Speed", NumberRange.new(0.0074, 0.0074))
  I[11].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[11], "ZOffset", 0.3)
  I[11].Rate = 0
  I[11].Parent = I[10]
  I[12] = Instance.new("ParticleEmitter"); I[12].Name = "Ring2"
  I[12]:SetAttribute("SimPath", "Ring.A.Ring2")
  soft(I[12], "Brightness", 7)
  soft(I[12], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[12], "Enabled", true)
  soft(I[12], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[12], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[12], "FlipbookBlendFrames", false)
  soft(I[12], "Lifetime", NumberRange.new(0.8775, 0.8775))
  soft(I[12], "LightEmission", 0.2)
  soft(I[12], "LightInfluence", 0)
  soft(I[12], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[12], "Rate", 0)
  soft(I[12], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 5.6, 0)}))
  soft(I[12], "Speed", NumberRange.new(0.0074, 0.0074))
  I[12].Texture = tex(assets, "sim:ring_cel_4x4")
  soft(I[12], "ZOffset", 0.2)
  I[12].Rate = 0
  I[12].Parent = I[10]
  I[13] = meshPart(assets, "sim:dome"); I[13].Name = "Dome"
  I[13]:SetAttribute("SimPath", "Dome")
  soft(I[13], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[13], "Size", Vector3.new(2, 1, 2))
  soft(I[13], "Color", Color3.new(1, 1, 1))
  soft(I[13], "Material", Enum.Material.SmoothPlastic)
  soft(I[13], "Transparency", 0.1)
  pcall(function() I[13].DoubleSided = true end)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("SurfaceAppearance"); I[14].Name = "Look"
  I[14]:SetAttribute("SimPath", "Dome.Look")
  soft(I[14], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[14], "Color", Color3.new(0.28, 0.52, 1))
  I[14].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[14], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[14], "EmissiveStrength", 3)
  soft(I[14], "EmissiveTint", Color3.new(0.7, 0.8, 1))
  I[14].Parent = I[13]
  I[15] = meshPart(assets, "sim:dome"); I[15].Name = "DomeShell"
  I[15]:SetAttribute("SimPath", "DomeShell")
  soft(I[15], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[15], "Size", Vector3.new(2, 1, 2))
  soft(I[15], "Color", Color3.new(0.12, 0.2, 0.7))
  soft(I[15], "Material", Enum.Material.Neon)
  soft(I[15], "Transparency", 0.6)
  pcall(function() I[15].DoubleSided = true end)
  I[15].Anchored = true; I[15].CanCollide = false; I[15].CanQuery = false; I[15].CanTouch = false; I[15].CastShadow = false
  I[15].Parent = folder
  I[16] = meshPart(assets, "sim:rock_0"); I[16].Name = "HShell0"
  I[16]:SetAttribute("SimPath", "HShell0")
  soft(I[16], "CFrame", CFrame.new(1.0998, 2.0139, 0.0195, -0.7039, 0, -0.7103, 0.4315, -0.7943, -0.4276, -0.5642, -0.6075, 0.5591))
  soft(I[16], "Size", Vector3.new(0.9666, 0.2294, 0.7706))
  soft(I[16], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[16], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[16].DoubleSided = true end)
  I[16].Anchored = true; I[16].CanCollide = false; I[16].CanQuery = false; I[16].CanTouch = false; I[16].CastShadow = false
  I[16].Parent = folder
  I[17] = meshPart(assets, "sim:rock_1"); I[17].Name = "HShell1"
  I[17]:SetAttribute("SimPath", "HShell1")
  soft(I[17], "CFrame", CFrame.new(0.9181, 2.248, 0.6059, 0.5846, 0, 0.8113, -0.6221, -0.6419, 0.4483, 0.5208, -0.7668, -0.3753))
  soft(I[17], "Size", Vector3.new(1.1292, 0.1642, 0.5879))
  soft(I[17], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[17], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[17].DoubleSided = true end)
  I[17].Anchored = true; I[17].CanCollide = false; I[17].CanQuery = false; I[17].CanTouch = false; I[17].CastShadow = false
  I[17].Parent = folder
  I[18] = meshPart(assets, "sim:rock_2"); I[18].Name = "HShell2"
  I[18]:SetAttribute("SimPath", "HShell2")
  soft(I[18], "CFrame", CFrame.new(0.6541, 1.8628, 0.8844, 0.6638, 0, -0.7479, -0.1448, 0.9811, -0.1285, 0.7338, 0.1936, 0.6512))
  soft(I[18], "Size", Vector3.new(0.9417, 0.3629, 1.1311))
  soft(I[18], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[18], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[18].DoubleSided = true end)
  I[18].Anchored = true; I[18].CanCollide = false; I[18].CanQuery = false; I[18].CanTouch = false; I[18].CastShadow = false
  I[18].Parent = folder
  I[19] = meshPart(assets, "sim:rock_3"); I[19].Name = "HShell3"
  I[19]:SetAttribute("SimPath", "HShell3")
  soft(I[19], "CFrame", CFrame.new(0.2685, 3.2583, 1.0667, 0.8183, 0, 0.5748, -0.3964, 0.7241, 0.5644, -0.4162, -0.6897, 0.5925))
  soft(I[19], "Size", Vector3.new(1.3606, 0.1386, 1.0549))
  soft(I[19], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[19], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[19].DoubleSided = true end)
  I[19].Anchored = true; I[19].CanCollide = false; I[19].CanQuery = false; I[19].CanTouch = false; I[19].CastShadow = false
  I[19].Parent = folder
  I[20] = meshPart(assets, "sim:rock_4"); I[20].Name = "HShell4"
  I[20]:SetAttribute("SimPath", "HShell4")
  soft(I[20], "CFrame", CFrame.new(-0.1956, 1.972, 1.0825, -0.8631, 0, -0.505, 0.2573, -0.8605, -0.4397, -0.4345, -0.5094, 0.7427))
  soft(I[20], "Size", Vector3.new(1.1551, 0.299, 0.8083))
  soft(I[20], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[20], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[20].DoubleSided = true end)
  I[20].Anchored = true; I[20].CanCollide = false; I[20].CanQuery = false; I[20].CanTouch = false; I[20].CastShadow = false
  I[20].Parent = folder
  I[21] = meshPart(assets, "sim:rock_0"); I[21].Name = "HShell5"
  I[21]:SetAttribute("SimPath", "HShell5")
  soft(I[21], "CFrame", CFrame.new(-0.8023, 3.3222, 0.7525, -0.9072, 0, -0.4207, 0.2371, 0.826, -0.5114, 0.3475, -0.5637, -0.7494))
  soft(I[21], "Size", Vector3.new(0.9142, 0.2169, 0.7288))
  soft(I[21], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[21], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[21].DoubleSided = true end)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = meshPart(assets, "sim:rock_1"); I[22].Name = "HShell6"
  I[22]:SetAttribute("SimPath", "HShell6")
  soft(I[22], "CFrame", CFrame.new(-1.065, 1.3947, 0.2752, -0.8459, 0, 0.5334, -0.5066, 0.3126, -0.8035, -0.1667, -0.9499, -0.2644))
  soft(I[22], "Size", Vector3.new(1.3978, 0.2032, 0.7278))
  soft(I[22], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[22], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[22].DoubleSided = true end)
  I[22].Anchored = true; I[22].CanCollide = false; I[22].CanQuery = false; I[22].CanTouch = false; I[22].CastShadow = false
  I[22].Parent = folder
  I[23] = meshPart(assets, "sim:rock_2"); I[23].Name = "HShell7"
  I[23]:SetAttribute("SimPath", "HShell7")
  soft(I[23], "CFrame", CFrame.new(-1.0958, 1.9281, -0.096, 0.9926, 0, -0.1214, 0.0826, 0.7329, 0.6754, 0.0889, -0.6804, 0.7274))
  soft(I[23], "Size", Vector3.new(0.5884, 0.2267, 0.7067))
  soft(I[23], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[23], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[23].DoubleSided = true end)
  I[23].Anchored = true; I[23].CanCollide = false; I[23].CanQuery = false; I[23].CanTouch = false; I[23].CastShadow = false
  I[23].Parent = folder
  I[24] = meshPart(assets, "sim:rock_3"); I[24].Name = "HShell8"
  I[24]:SetAttribute("SimPath", "HShell8")
  soft(I[24], "CFrame", CFrame.new(-1.008, 2.543, -0.4405, 0.9647, 0, 0.2635, 0.219, 0.5558, -0.8019, -0.1465, 0.8313, 0.5362))
  soft(I[24], "Size", Vector3.new(0.9382, 0.0956, 0.7273))
  soft(I[24], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[24], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[24].DoubleSided = true end)
  I[24].Anchored = true; I[24].CanCollide = false; I[24].CanQuery = false; I[24].CanTouch = false; I[24].CastShadow = false
  I[24].Parent = folder
  I[25] = meshPart(assets, "sim:rock_4"); I[25].Name = "HShell9"
  I[25]:SetAttribute("SimPath", "HShell9")
  soft(I[25], "CFrame", CFrame.new(-0.6352, 2.5104, -0.898, -0.7284, 0, -0.6851, 0.2493, -0.9315, -0.265, -0.6382, -0.3638, 0.6785))
  soft(I[25], "Size", Vector3.new(1.1641, 0.3014, 0.8146))
  soft(I[25], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[25], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[25].DoubleSided = true end)
  I[25].Anchored = true; I[25].CanCollide = false; I[25].CanQuery = false; I[25].CanTouch = false; I[25].CastShadow = false
  I[25].Parent = folder
  I[26] = meshPart(assets, "sim:rock_0"); I[26].Name = "HShell10"
  I[26]:SetAttribute("SimPath", "HShell10")
  soft(I[26], "CFrame", CFrame.new(-0.2357, 2.4065, -1.0745, -0.8614, 0, 0.5079, 0.0365, 0.9974, 0.062, -0.5066, 0.0719, -0.8592))
  soft(I[26], "Size", Vector3.new(1.4845, 0.3523, 1.1835))
  soft(I[26], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[26], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[26].DoubleSided = true end)
  I[26].Anchored = true; I[26].CanCollide = false; I[26].CanQuery = false; I[26].CanTouch = false; I[26].CastShadow = false
  I[26].Parent = folder
  I[27] = meshPart(assets, "sim:rock_1"); I[27].Name = "HShell11"
  I[27]:SetAttribute("SimPath", "HShell11")
  soft(I[27], "CFrame", CFrame.new(0.321, 1.9757, -1.0521, -0.0751, 0, -0.9972, 0.9609, -0.2672, -0.0724, -0.2664, -0.9636, 0.0201))
  soft(I[27], "Size", Vector3.new(1.1264, 0.1638, 0.5865))
  soft(I[27], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[27], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[27].DoubleSided = true end)
  I[27].Anchored = true; I[27].CanCollide = false; I[27].CanQuery = false; I[27].CanTouch = false; I[27].CastShadow = false
  I[27].Parent = folder
  I[28] = meshPart(assets, "sim:rock_2"); I[28].Name = "HShell12"
  I[28]:SetAttribute("SimPath", "HShell12")
  soft(I[28], "CFrame", CFrame.new(0.6222, 2.0007, -0.9071, -0.6807, 0, 0.7326, 0.6765, -0.3837, 0.6286, 0.2811, 0.9235, 0.2612))
  soft(I[28], "Size", Vector3.new(0.8597, 0.3313, 1.0326))
  soft(I[28], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[28], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[28].DoubleSided = true end)
  I[28].Anchored = true; I[28].CanCollide = false; I[28].CanQuery = false; I[28].CanTouch = false; I[28].CastShadow = false
  I[28].Parent = folder
  I[29] = meshPart(assets, "sim:rock_3"); I[29].Name = "HShell13"
  I[29]:SetAttribute("SimPath", "HShell13")
  soft(I[29], "CFrame", CFrame.new(0.952, 1.6896, -0.5511, 0.071, 0, 0.9975, -0.941, 0.3317, 0.067, -0.3308, -0.9434, 0.0235))
  soft(I[29], "Size", Vector3.new(1.3146, 0.1339, 1.0192))
  soft(I[29], "Color", Color3.new(0.5, 0.4, 0.85))
  soft(I[29], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[29].DoubleSided = true end)
  I[29].Anchored = true; I[29].CanCollide = false; I[29].CanQuery = false; I[29].CanTouch = false; I[29].CastShadow = false
  I[29].Parent = folder
  I[30] = meshPart(assets, "sim:star5"); I[30].Name = "HShoot0"
  I[30]:SetAttribute("SimPath", "HShoot0")
  soft(I[30], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[30], "Size", Vector3.new(1.3278, 1.2614, 0.4913))
  soft(I[30], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[30], "Material", Enum.Material.SmoothPlastic)
  soft(I[30], "Transparency", 1)
  pcall(function() I[30].DoubleSided = true end)
  I[30].Anchored = true; I[30].CanCollide = false; I[30].CanQuery = false; I[30].CanTouch = false; I[30].CastShadow = false
  I[30].Parent = folder
  I[31] = Instance.new("Attachment"); I[31].Name = "T0"
  I[31]:SetAttribute("SimPath", "HShoot0.T0")
  soft(I[31], "CFrame", CFrame.new(0, 0.5975, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[31].Parent = I[30]
  I[32] = Instance.new("Attachment"); I[32].Name = "T1"
  I[32]:SetAttribute("SimPath", "HShoot0.T1")
  soft(I[32], "CFrame", CFrame.new(0, -0.5975, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[32].Parent = I[30]
  I[33] = Instance.new("Trail"); I[33].Name = "Trail"
  I[33]:SetAttribute("SimPath", "HShoot0.Trail")
  soft(I[33], "Brightness", 5)
  soft(I[33], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[33], "Enabled", true)
  soft(I[33], "FaceCamera", true)
  soft(I[33], "Lifetime", 0.398)
  soft(I[33], "LightEmission", 0.5)
  soft(I[33], "LightInfluence", 0)
  soft(I[33], "MinLength", 0.05)
  I[33].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[33], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[33], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[33].Parent = I[30]
  I[34] = meshPart(assets, "sim:star5"); I[34].Name = "HShoot0Glow"
  I[34]:SetAttribute("SimPath", "HShoot0Glow")
  soft(I[34], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[34], "Size", Vector3.new(1.3809, 1.3118, 0.5109))
  soft(I[34], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[34], "Material", Enum.Material.Neon)
  soft(I[34], "Transparency", 1)
  pcall(function() I[34].DoubleSided = true end)
  I[34].Anchored = true; I[34].CanCollide = false; I[34].CanQuery = false; I[34].CanTouch = false; I[34].CastShadow = false
  I[34].Parent = folder
  I[35] = meshPart(assets, "sim:star5"); I[35].Name = "HShoot1"
  I[35]:SetAttribute("SimPath", "HShoot1")
  soft(I[35], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[35], "Size", Vector3.new(1.3424, 1.2753, 0.4967))
  soft(I[35], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[35], "Material", Enum.Material.SmoothPlastic)
  soft(I[35], "Transparency", 1)
  pcall(function() I[35].DoubleSided = true end)
  I[35].Anchored = true; I[35].CanCollide = false; I[35].CanQuery = false; I[35].CanTouch = false; I[35].CastShadow = false
  I[35].Parent = folder
  I[36] = Instance.new("Attachment"); I[36].Name = "T0"
  I[36]:SetAttribute("SimPath", "HShoot1.T0")
  soft(I[36], "CFrame", CFrame.new(0, 0.6041, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[36].Parent = I[35]
  I[37] = Instance.new("Attachment"); I[37].Name = "T1"
  I[37]:SetAttribute("SimPath", "HShoot1.T1")
  soft(I[37], "CFrame", CFrame.new(0, -0.6041, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[37].Parent = I[35]
  I[38] = Instance.new("Trail"); I[38].Name = "Trail"
  I[38]:SetAttribute("SimPath", "HShoot1.Trail")
  soft(I[38], "Brightness", 5)
  soft(I[38], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[38], "Enabled", true)
  soft(I[38], "FaceCamera", true)
  soft(I[38], "Lifetime", 0.398)
  soft(I[38], "LightEmission", 0.5)
  soft(I[38], "LightInfluence", 0)
  soft(I[38], "MinLength", 0.05)
  I[38].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[38], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[38], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[38].Parent = I[35]
  I[39] = meshPart(assets, "sim:star5"); I[39].Name = "HShoot1Glow"
  I[39]:SetAttribute("SimPath", "HShoot1Glow")
  soft(I[39], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[39], "Size", Vector3.new(1.3961, 1.3263, 0.5166))
  soft(I[39], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[39], "Material", Enum.Material.Neon)
  soft(I[39], "Transparency", 1)
  pcall(function() I[39].DoubleSided = true end)
  I[39].Anchored = true; I[39].CanCollide = false; I[39].CanQuery = false; I[39].CanTouch = false; I[39].CastShadow = false
  I[39].Parent = folder
  I[40] = meshPart(assets, "sim:star5"); I[40].Name = "HShoot2"
  I[40]:SetAttribute("SimPath", "HShoot2")
  soft(I[40], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[40], "Size", Vector3.new(1.1648, 1.1066, 0.431))
  soft(I[40], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[40], "Material", Enum.Material.SmoothPlastic)
  soft(I[40], "Transparency", 1)
  pcall(function() I[40].DoubleSided = true end)
  I[40].Anchored = true; I[40].CanCollide = false; I[40].CanQuery = false; I[40].CanTouch = false; I[40].CastShadow = false
  I[40].Parent = folder
  I[41] = Instance.new("Attachment"); I[41].Name = "T0"
  I[41]:SetAttribute("SimPath", "HShoot2.T0")
  soft(I[41], "CFrame", CFrame.new(0, 0.5242, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[41].Parent = I[40]
  I[42] = Instance.new("Attachment"); I[42].Name = "T1"
  I[42]:SetAttribute("SimPath", "HShoot2.T1")
  soft(I[42], "CFrame", CFrame.new(0, -0.5242, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[42].Parent = I[40]
  I[43] = Instance.new("Trail"); I[43].Name = "Trail"
  I[43]:SetAttribute("SimPath", "HShoot2.Trail")
  soft(I[43], "Brightness", 5)
  soft(I[43], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[43], "Enabled", true)
  soft(I[43], "FaceCamera", true)
  soft(I[43], "Lifetime", 0.398)
  soft(I[43], "LightEmission", 0.5)
  soft(I[43], "LightInfluence", 0)
  soft(I[43], "MinLength", 0.05)
  I[43].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[43], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[43], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[43].Parent = I[40]
  I[44] = meshPart(assets, "sim:star5"); I[44].Name = "HShoot2Glow"
  I[44]:SetAttribute("SimPath", "HShoot2Glow")
  soft(I[44], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[44], "Size", Vector3.new(1.2114, 1.1508, 0.4482))
  soft(I[44], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[44], "Material", Enum.Material.Neon)
  soft(I[44], "Transparency", 1)
  pcall(function() I[44].DoubleSided = true end)
  I[44].Anchored = true; I[44].CanCollide = false; I[44].CanQuery = false; I[44].CanTouch = false; I[44].CastShadow = false
  I[44].Parent = folder
  I[45] = meshPart(assets, "sim:star5"); I[45].Name = "HShoot3"
  I[45]:SetAttribute("SimPath", "HShoot3")
  soft(I[45], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[45], "Size", Vector3.new(0.9918, 0.9422, 0.367))
  soft(I[45], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[45], "Material", Enum.Material.SmoothPlastic)
  soft(I[45], "Transparency", 1)
  pcall(function() I[45].DoubleSided = true end)
  I[45].Anchored = true; I[45].CanCollide = false; I[45].CanQuery = false; I[45].CanTouch = false; I[45].CastShadow = false
  I[45].Parent = folder
  I[46] = Instance.new("Attachment"); I[46].Name = "T0"
  I[46]:SetAttribute("SimPath", "HShoot3.T0")
  soft(I[46], "CFrame", CFrame.new(0, 0.4463, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[46].Parent = I[45]
  I[47] = Instance.new("Attachment"); I[47].Name = "T1"
  I[47]:SetAttribute("SimPath", "HShoot3.T1")
  soft(I[47], "CFrame", CFrame.new(0, -0.4463, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[47].Parent = I[45]
  I[48] = Instance.new("Trail"); I[48].Name = "Trail"
  I[48]:SetAttribute("SimPath", "HShoot3.Trail")
  soft(I[48], "Brightness", 5)
  soft(I[48], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[48], "Enabled", true)
  soft(I[48], "FaceCamera", true)
  soft(I[48], "Lifetime", 0.398)
  soft(I[48], "LightEmission", 0.5)
  soft(I[48], "LightInfluence", 0)
  soft(I[48], "MinLength", 0.05)
  I[48].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[48], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[48], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[48].Parent = I[45]
  I[49] = meshPart(assets, "sim:star5"); I[49].Name = "HShoot3Glow"
  I[49]:SetAttribute("SimPath", "HShoot3Glow")
  soft(I[49], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[49], "Size", Vector3.new(1.0315, 0.9799, 0.3816))
  soft(I[49], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[49], "Material", Enum.Material.Neon)
  soft(I[49], "Transparency", 1)
  pcall(function() I[49].DoubleSided = true end)
  I[49].Anchored = true; I[49].CanCollide = false; I[49].CanQuery = false; I[49].CanTouch = false; I[49].CastShadow = false
  I[49].Parent = folder
  I[50] = meshPart(assets, "sim:star5"); I[50].Name = "HShoot4"
  I[50]:SetAttribute("SimPath", "HShoot4")
  soft(I[50], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[50], "Size", Vector3.new(1.3031, 1.238, 0.4822))
  soft(I[50], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[50], "Material", Enum.Material.SmoothPlastic)
  soft(I[50], "Transparency", 1)
  pcall(function() I[50].DoubleSided = true end)
  I[50].Anchored = true; I[50].CanCollide = false; I[50].CanQuery = false; I[50].CanTouch = false; I[50].CastShadow = false
  I[50].Parent = folder
  I[51] = Instance.new("Attachment"); I[51].Name = "T0"
  I[51]:SetAttribute("SimPath", "HShoot4.T0")
  soft(I[51], "CFrame", CFrame.new(0, 0.5864, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[51].Parent = I[50]
  I[52] = Instance.new("Attachment"); I[52].Name = "T1"
  I[52]:SetAttribute("SimPath", "HShoot4.T1")
  soft(I[52], "CFrame", CFrame.new(0, -0.5864, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[52].Parent = I[50]
  I[53] = Instance.new("Trail"); I[53].Name = "Trail"
  I[53]:SetAttribute("SimPath", "HShoot4.Trail")
  soft(I[53], "Brightness", 5)
  soft(I[53], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[53], "Enabled", true)
  soft(I[53], "FaceCamera", true)
  soft(I[53], "Lifetime", 0.398)
  soft(I[53], "LightEmission", 0.5)
  soft(I[53], "LightInfluence", 0)
  soft(I[53], "MinLength", 0.05)
  I[53].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[53], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[53], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[53].Parent = I[50]
  I[54] = meshPart(assets, "sim:star5"); I[54].Name = "HShoot4Glow"
  I[54]:SetAttribute("SimPath", "HShoot4Glow")
  soft(I[54], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[54], "Size", Vector3.new(1.3553, 1.2875, 0.5014))
  soft(I[54], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[54], "Material", Enum.Material.Neon)
  soft(I[54], "Transparency", 1)
  pcall(function() I[54].DoubleSided = true end)
  I[54].Anchored = true; I[54].CanCollide = false; I[54].CanQuery = false; I[54].CanTouch = false; I[54].CastShadow = false
  I[54].Parent = folder
  I[55] = meshPart(assets, "sim:star5"); I[55].Name = "HShoot5"
  I[55]:SetAttribute("SimPath", "HShoot5")
  soft(I[55], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[55], "Size", Vector3.new(1.2969, 1.2321, 0.4799))
  soft(I[55], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[55], "Material", Enum.Material.SmoothPlastic)
  soft(I[55], "Transparency", 1)
  pcall(function() I[55].DoubleSided = true end)
  I[55].Anchored = true; I[55].CanCollide = false; I[55].CanQuery = false; I[55].CanTouch = false; I[55].CastShadow = false
  I[55].Parent = folder
  I[56] = Instance.new("Attachment"); I[56].Name = "T0"
  I[56]:SetAttribute("SimPath", "HShoot5.T0")
  soft(I[56], "CFrame", CFrame.new(0, 0.5836, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[56].Parent = I[55]
  I[57] = Instance.new("Attachment"); I[57].Name = "T1"
  I[57]:SetAttribute("SimPath", "HShoot5.T1")
  soft(I[57], "CFrame", CFrame.new(0, -0.5836, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[57].Parent = I[55]
  I[58] = Instance.new("Trail"); I[58].Name = "Trail"
  I[58]:SetAttribute("SimPath", "HShoot5.Trail")
  soft(I[58], "Brightness", 5)
  soft(I[58], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[58], "Enabled", true)
  soft(I[58], "FaceCamera", true)
  soft(I[58], "Lifetime", 0.398)
  soft(I[58], "LightEmission", 0.5)
  soft(I[58], "LightInfluence", 0)
  soft(I[58], "MinLength", 0.05)
  I[58].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[58], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[58], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[58].Parent = I[55]
  I[59] = meshPart(assets, "sim:star5"); I[59].Name = "HShoot5Glow"
  I[59]:SetAttribute("SimPath", "HShoot5Glow")
  soft(I[59], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[59], "Size", Vector3.new(1.3488, 1.2814, 0.4991))
  soft(I[59], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[59], "Material", Enum.Material.Neon)
  soft(I[59], "Transparency", 1)
  pcall(function() I[59].DoubleSided = true end)
  I[59].Anchored = true; I[59].CanCollide = false; I[59].CanQuery = false; I[59].CanTouch = false; I[59].CastShadow = false
  I[59].Parent = folder
  I[60] = meshPart(assets, "sim:star5"); I[60].Name = "HShoot6"
  I[60]:SetAttribute("SimPath", "HShoot6")
  soft(I[60], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[60], "Size", Vector3.new(1.1099, 1.0544, 0.4107))
  soft(I[60], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[60], "Material", Enum.Material.SmoothPlastic)
  soft(I[60], "Transparency", 1)
  pcall(function() I[60].DoubleSided = true end)
  I[60].Anchored = true; I[60].CanCollide = false; I[60].CanQuery = false; I[60].CanTouch = false; I[60].CastShadow = false
  I[60].Parent = folder
  I[61] = Instance.new("Attachment"); I[61].Name = "T0"
  I[61]:SetAttribute("SimPath", "HShoot6.T0")
  soft(I[61], "CFrame", CFrame.new(0, 0.4994, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[61].Parent = I[60]
  I[62] = Instance.new("Attachment"); I[62].Name = "T1"
  I[62]:SetAttribute("SimPath", "HShoot6.T1")
  soft(I[62], "CFrame", CFrame.new(0, -0.4994, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[62].Parent = I[60]
  I[63] = Instance.new("Trail"); I[63].Name = "Trail"
  I[63]:SetAttribute("SimPath", "HShoot6.Trail")
  soft(I[63], "Brightness", 5)
  soft(I[63], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[63], "Enabled", true)
  soft(I[63], "FaceCamera", true)
  soft(I[63], "Lifetime", 0.398)
  soft(I[63], "LightEmission", 0.5)
  soft(I[63], "LightInfluence", 0)
  soft(I[63], "MinLength", 0.05)
  I[63].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[63], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[63], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[63].Parent = I[60]
  I[64] = meshPart(assets, "sim:star5"); I[64].Name = "HShoot6Glow"
  I[64]:SetAttribute("SimPath", "HShoot6Glow")
  soft(I[64], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[64], "Size", Vector3.new(1.1543, 1.0966, 0.4271))
  soft(I[64], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[64], "Material", Enum.Material.Neon)
  soft(I[64], "Transparency", 1)
  pcall(function() I[64].DoubleSided = true end)
  I[64].Anchored = true; I[64].CanCollide = false; I[64].CanQuery = false; I[64].CanTouch = false; I[64].CastShadow = false
  I[64].Parent = folder
  I[65] = meshPart(assets, "sim:star5"); I[65].Name = "HShoot7"
  I[65]:SetAttribute("SimPath", "HShoot7")
  soft(I[65], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[65], "Size", Vector3.new(0.9023, 0.8572, 0.3339))
  soft(I[65], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[65], "Material", Enum.Material.SmoothPlastic)
  soft(I[65], "Transparency", 1)
  pcall(function() I[65].DoubleSided = true end)
  I[65].Anchored = true; I[65].CanCollide = false; I[65].CanQuery = false; I[65].CanTouch = false; I[65].CastShadow = false
  I[65].Parent = folder
  I[66] = Instance.new("Attachment"); I[66].Name = "T0"
  I[66]:SetAttribute("SimPath", "HShoot7.T0")
  soft(I[66], "CFrame", CFrame.new(0, 0.406, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[66].Parent = I[65]
  I[67] = Instance.new("Attachment"); I[67].Name = "T1"
  I[67]:SetAttribute("SimPath", "HShoot7.T1")
  soft(I[67], "CFrame", CFrame.new(0, -0.406, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[67].Parent = I[65]
  I[68] = Instance.new("Trail"); I[68].Name = "Trail"
  I[68]:SetAttribute("SimPath", "HShoot7.Trail")
  soft(I[68], "Brightness", 5)
  soft(I[68], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[68], "Enabled", true)
  soft(I[68], "FaceCamera", true)
  soft(I[68], "Lifetime", 0.398)
  soft(I[68], "LightEmission", 0.5)
  soft(I[68], "LightInfluence", 0)
  soft(I[68], "MinLength", 0.05)
  I[68].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[68], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[68], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[68].Parent = I[65]
  I[69] = meshPart(assets, "sim:star5"); I[69].Name = "HShoot7Glow"
  I[69]:SetAttribute("SimPath", "HShoot7Glow")
  soft(I[69], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[69], "Size", Vector3.new(0.9384, 0.8915, 0.3472))
  soft(I[69], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[69], "Material", Enum.Material.Neon)
  soft(I[69], "Transparency", 1)
  pcall(function() I[69].DoubleSided = true end)
  I[69].Anchored = true; I[69].CanCollide = false; I[69].CanQuery = false; I[69].CanTouch = false; I[69].CastShadow = false
  I[69].Parent = folder
  I[70] = meshPart(assets, "sim:star5"); I[70].Name = "HShoot8"
  I[70]:SetAttribute("SimPath", "HShoot8")
  soft(I[70], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[70], "Size", Vector3.new(1.1172, 1.0613, 0.4134))
  soft(I[70], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[70], "Material", Enum.Material.SmoothPlastic)
  soft(I[70], "Transparency", 1)
  pcall(function() I[70].DoubleSided = true end)
  I[70].Anchored = true; I[70].CanCollide = false; I[70].CanQuery = false; I[70].CanTouch = false; I[70].CastShadow = false
  I[70].Parent = folder
  I[71] = Instance.new("Attachment"); I[71].Name = "T0"
  I[71]:SetAttribute("SimPath", "HShoot8.T0")
  soft(I[71], "CFrame", CFrame.new(0, 0.5027, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[71].Parent = I[70]
  I[72] = Instance.new("Attachment"); I[72].Name = "T1"
  I[72]:SetAttribute("SimPath", "HShoot8.T1")
  soft(I[72], "CFrame", CFrame.new(0, -0.5027, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[72].Parent = I[70]
  I[73] = Instance.new("Trail"); I[73].Name = "Trail"
  I[73]:SetAttribute("SimPath", "HShoot8.Trail")
  soft(I[73], "Brightness", 5)
  soft(I[73], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[73], "Enabled", true)
  soft(I[73], "FaceCamera", true)
  soft(I[73], "Lifetime", 0.398)
  soft(I[73], "LightEmission", 0.5)
  soft(I[73], "LightInfluence", 0)
  soft(I[73], "MinLength", 0.05)
  I[73].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[73], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[73], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[73].Parent = I[70]
  I[74] = meshPart(assets, "sim:star5"); I[74].Name = "HShoot8Glow"
  I[74]:SetAttribute("SimPath", "HShoot8Glow")
  soft(I[74], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[74], "Size", Vector3.new(1.1619, 1.1038, 0.4299))
  soft(I[74], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[74], "Material", Enum.Material.Neon)
  soft(I[74], "Transparency", 1)
  pcall(function() I[74].DoubleSided = true end)
  I[74].Anchored = true; I[74].CanCollide = false; I[74].CanQuery = false; I[74].CanTouch = false; I[74].CastShadow = false
  I[74].Parent = folder
  I[75] = Instance.new("Part"); I[75].Name = "Cloud"
  I[75]:SetAttribute("SimPath", "Cloud")
  soft(I[75], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[75], "Size", Vector3.new(3, 2, 3))
  soft(I[75], "Transparency", 1)
  soft(I[75], "Shape", Enum.PartType.Ball)
  I[75].Anchored = true; I[75].CanCollide = false; I[75].CanQuery = false; I[75].CanTouch = false; I[75].CastShadow = false
  I[75].Parent = folder
  I[76] = Instance.new("ParticleEmitter"); I[76].Name = "Cloud"
  I[76]:SetAttribute("SimPath", "Cloud.Cloud")
  soft(I[76], "Brightness", 2.2)
  soft(I[76], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.55, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[76], "Drag", 1.476)
  soft(I[76], "Enabled", true)
  soft(I[76], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[76], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[76], "FlipbookBlendFrames", false)
  soft(I[76], "Lifetime", NumberRange.new(1.35, 2.25))
  soft(I[76], "LightEmission", 0.3)
  soft(I[76], "LightInfluence", 0)
  soft(I[76], "Rate", 0)
  soft(I[76], "RotSpeed", NumberRange.new(-20, 20))
  soft(I[76], "Rotation", NumberRange.new(0, 360))
  soft(I[76], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[76], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.25, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[76], "Speed", NumberRange.new(0.7378, 2.9512))
  I[76].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[76], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.2, 0.72, 0), NumberSequenceKeypoint.new(0.7, 0.8, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[76], "ZOffset", -1)
  I[76].Rate = 0
  I[76].Parent = I[75]
  I[77] = Instance.new("ParticleEmitter"); I[77].Name = "Mist"
  I[77]:SetAttribute("SimPath", "Cloud.Mist")
  soft(I[77], "Brightness", 1.4)
  soft(I[77], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[77], "Enabled", true)
  soft(I[77], "Lifetime", NumberRange.new(1.35, 2.25))
  soft(I[77], "LightEmission", 0.6)
  soft(I[77], "LightInfluence", 0)
  soft(I[77], "Rate", 0)
  soft(I[77], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[77], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(1, 3.5, 0)}))
  soft(I[77], "Speed", NumberRange.new(0.3689, 1.4756))
  I[77].Texture = tex(assets, "sim:glow_soft")
  soft(I[77], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.25, 0.8, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[77], "ZOffset", -2)
  I[77].Rate = 0
  I[77].Parent = I[75]
  I[78] = Instance.new("Part"); I[78].Name = "Twinkle"
  I[78]:SetAttribute("SimPath", "Twinkle")
  soft(I[78], "CFrame", CFrame.new(0, 2.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[78], "Size", Vector3.new(6, 3, 6))
  soft(I[78], "Transparency", 1)
  soft(I[78], "Shape", Enum.PartType.Ball)
  I[78].Anchored = true; I[78].CanCollide = false; I[78].CanQuery = false; I[78].CanTouch = false; I[78].CastShadow = false
  I[78].Parent = folder
  I[79] = Instance.new("ParticleEmitter"); I[79].Name = "Up"
  I[79]:SetAttribute("SimPath", "Twinkle.Up")
  soft(I[79], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[79], "Brightness", 5)
  soft(I[79], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[79], "Enabled", false)
  soft(I[79], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[79], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[79], "FlipbookStartRandom", true)
  soft(I[79], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[79], "LightEmission", 0.7)
  soft(I[79], "LightInfluence", 0)
  soft(I[79], "Rate", 0)
  soft(I[79], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[79], "Rotation", NumberRange.new(-20, 20))
  soft(I[79], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[79], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.25, 0.45, 0.1575), NumberSequenceKeypoint.new(0.5, 0.225, 0.09), NumberSequenceKeypoint.new(0.7, 0.405, 0.135), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[79], "Speed", NumberRange.new(0.2951, 1.1805))
  I[79].Texture = tex(assets, "sim:impact_star4_2x2")
  I[79].Rate = 0
  I[79].Parent = I[78]
  I[80] = Instance.new("Part"); I[80].Name = "Lamp"
  I[80]:SetAttribute("SimPath", "Lamp")
  soft(I[80], "CFrame", CFrame.new(0, 3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[80], "Size", Vector3.new(1, 1, 1))
  soft(I[80], "Transparency", 1)
  I[80].Anchored = true; I[80].CanCollide = false; I[80].CanQuery = false; I[80].CanTouch = false; I[80].CastShadow = false
  I[80].Parent = folder
  I[81] = Instance.new("PointLight"); I[81].Name = "L"
  I[81]:SetAttribute("SimPath", "Lamp.L")
  soft(I[81], "Brightness", 0.63)
  soft(I[81], "Color", Color3.new(0.62, 0.66, 1))
  soft(I[81], "Enabled", true)
  soft(I[81], "Range", 20)
  I[81].Parent = I[80]
  I[82] = Instance.new("Part"); I[82].Name = "Late0"
  I[82]:SetAttribute("SimPath", "Late0")
  soft(I[82], "CFrame", CFrame.new(0, 1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[82], "Size", Vector3.new(7.2, 2.4, 7.2))
  soft(I[82], "Transparency", 1)
  I[82].Anchored = true; I[82].CanCollide = false; I[82].CanQuery = false; I[82].CanTouch = false; I[82].CastShadow = false
  I[82].Parent = folder
  I[83] = Instance.new("ParticleEmitter"); I[83].Name = "Mote"
  I[83]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[83], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[83], "Brightness", 6)
  soft(I[83], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.5, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[83], "Drag", 0.6)
  soft(I[83], "Enabled", true)
  soft(I[83], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[83], "LightEmission", 1)
  soft(I[83], "LightInfluence", 0)
  soft(I[83], "Rate", 0)
  soft(I[83], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[83], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.168, 0.064), NumberSequenceKeypoint.new(0.7, 0.12, 0.048), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[83], "Speed", NumberRange.new(0.4, 1.6))
  I[83].Texture = tex(assets, "sim:glow_soft")
  I[83].Rate = 0
  I[83].Parent = I[82]
  I[84] = Instance.new("ParticleEmitter"); I[84].Name = "Wink"
  I[84]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[84], "Brightness", 4)
  soft(I[84], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[84], "Enabled", true)
  soft(I[84], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[84], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[84], "FlipbookStartRandom", true)
  soft(I[84], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[84], "LightEmission", 0.9)
  soft(I[84], "LightInfluence", 0)
  soft(I[84], "Rate", 0)
  soft(I[84], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[84], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.6, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[84], "Speed", NumberRange.new(0.1, 0.1))
  I[84].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[84], "ZOffset", 2)
  I[84].Rate = 0
  I[84].Parent = I[82]
  I[85] = Instance.new("Part"); I[85].Name = "Late0Floor"
  I[85]:SetAttribute("SimPath", "Late0Floor")
  soft(I[85], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[85], "Size", Vector3.new(1, 1, 1))
  soft(I[85], "Transparency", 1)
  I[85].Anchored = true; I[85].CanCollide = false; I[85].CanQuery = false; I[85].CanTouch = false; I[85].CastShadow = false
  I[85].Parent = folder
  I[86] = Instance.new("Attachment"); I[86].Name = "A"
  I[86]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[86], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[86].Parent = I[85]
  I[87] = Instance.new("ParticleEmitter"); I[87].Name = "Ring"
  I[87]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[87], "Brightness", 4)
  soft(I[87], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[87], "Enabled", true)
  soft(I[87], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[87], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[87], "FlipbookBlendFrames", false)
  soft(I[87], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[87], "LightEmission", 0.4)
  soft(I[87], "LightInfluence", 0)
  soft(I[87], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[87], "Rate", 0)
  soft(I[87], "Rotation", NumberRange.new(0, 360))
  soft(I[87], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(0.4, 6.8, 0), NumberSequenceKeypoint.new(1, 9.6, 0)}))
  soft(I[87], "Speed", NumberRange.new(0.01, 0.01))
  I[87].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[87], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[87].Rate = 0
  I[87].Parent = I[86]
  I[88] = Instance.new("ParticleEmitter"); I[88].Name = "Pool"
  I[88]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[88], "Brightness", 2)
  soft(I[88], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[88], "Enabled", true)
  soft(I[88], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[88], "LightEmission", 0.8)
  soft(I[88], "LightInfluence", 0)
  soft(I[88], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[88], "Rate", 0)
  soft(I[88], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.8, 0), NumberSequenceKeypoint.new(1, 6.8, 0)}))
  soft(I[88], "Speed", NumberRange.new(0.01, 0.01))
  I[88].Texture = tex(assets, "sim:glow_falloff")
  soft(I[88], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[88].Rate = 0
  I[88].Parent = I[86]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot0.T0" then I[33].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot0.T1" then I[33].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot1.T0" then I[38].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot1.T1" then I[38].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot2.T0" then I[43].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot2.T1" then I[43].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot3.T0" then I[48].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot3.T1" then I[48].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot4.T0" then I[53].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot4.T1" then I[53].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot5.T0" then I[58].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot5.T1" then I[58].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot6.T0" then I[63].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot6.T1" then I[63].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot7.T0" then I[68].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot7.T1" then I[68].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot8.T0" then I[73].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "HShoot8.T1" then I[73].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(6, 7, 14), Vector3.new(0, 3, 0)); cam.FieldOfView = 50 end
  task.delay(0.0000, function() local x = find(h, "Pop.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0000, function() local x = find(h, "Pop.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0000, function() local x = find(h, "Pop.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0000, function() local x = find(h, "Pop.Bits"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0000, function() local x = find(h, "Pop.Streaks"); if x then if x:IsA("ParticleEmitter") then x:Emit(28) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0000, function() local x = find(h, "Pop.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0000, function() local x = find(h, "Ring.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0000, function() local x = find(h, "Dome"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(0.0000, function() local x = find(h, "Dome"); TweenService:Create(x, TweenInfo.new(0.5325, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12, 5.4, 12)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "DomeShell"); if not x then return end; x.Transparency = 0.6 end)
  task.delay(0.0000, function() local x = find(h, "DomeShell"); TweenService:Create(x, TweenInfo.new(0.5325, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(10.8, 4.86, 10.8)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "HShell0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() toss(h, "HShell0", Vector3.new(9.52, 14.16, 0.17), Vector3.new(5.890, -4.200, -4.637)) end)
  task.delay(0.0000, function() local x = find(h, "HShell1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() toss(h, "HShell1", Vector3.new(11.75, 24.42, 7.76), Vector3.new(0.405, 4.211, 2.992)) end)
  task.delay(0.0000, function() local x = find(h, "HShell2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() toss(h, "HShell2", Vector3.new(7.6, 22.63, 10.28), Vector3.new(6.612, 3.737, 7.350)) end)
  task.delay(0.0000, function() local x = find(h, "HShell3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() toss(h, "HShell3", Vector3.new(2.46, 16.6, 9.78), Vector3.new(8.124, -1.114, 2.210)) end)
  task.delay(0.0000, function() local x = find(h, "HShell4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() toss(h, "HShell4", Vector3.new(-2.89, 22.18, 15.97), Vector3.new(7.487, 6.220, 8.569)) end)
  task.delay(0.0000, function() local x = find(h, "HShell5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() toss(h, "HShell5", Vector3.new(-10.73, 16.53, 10.06), Vector3.new(5.788, 1.283, -3.753)) end)
  task.delay(0.0000, function() local x = find(h, "HShell6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() toss(h, "HShell6", Vector3.new(-9.88, 17.53, 2.55), Vector3.new(4.691, 6.506, -7.955)) end)
  task.delay(0.0000, function() local x = find(h, "HShell7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() toss(h, "HShell7", Vector3.new(-12.99, 25.98, -1.14), Vector3.new(-3.322, -7.383, 1.741)) end)
  task.delay(0.0000, function() local x = find(h, "HShell8"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() toss(h, "HShell8", Vector3.new(-14.61, 17.77, -6.38), Vector3.new(8.005, 6.923, -2.133)) end)
  task.delay(0.0000, function() local x = find(h, "HShell9"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() toss(h, "HShell9", Vector3.new(-9.54, 20.08, -13.49), Vector3.new(-1.201, 3.845, -4.579)) end)
  task.delay(0.0000, function() local x = find(h, "HShell10"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() toss(h, "HShell10", Vector3.new(-2.92, 14.24, -13.32), Vector3.new(2.021, 2.307, -7.678)) end)
  task.delay(0.0000, function() local x = find(h, "HShell11"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() toss(h, "HShell11", Vector3.new(2.68, 14.73, -8.78), Vector3.new(3.072, 8.086, -4.344)) end)
  task.delay(0.0000, function() local x = find(h, "HShell12"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() toss(h, "HShell12", Vector3.new(7.79, 17.6, -11.35), Vector3.new(-2.144, 4.752, -8.257)) end)
  task.delay(0.0000, function() local x = find(h, "HShell13"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() toss(h, "HShell13", Vector3.new(9.09, 19.22, -5.26), Vector3.new(3.457, -6.949, -3.107)) end)
  task.delay(0.0000, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 0.63 end)
  task.delay(0.0000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.2 end)
  task.delay(0.0000, function() if h.screen == false then return end; camfx("shake", {amp = 0.25, freq = 24, time = 0.35}) end)
  task.delay(0.0270, function() local x = find(h, "HShoot0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0270, function() local x = find(h, "HShoot0Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.0270, function() local x = find(h, "HShoot0"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(4.9919571781800975, 6.734507563964855, 1.544193311710069), Vector3.new(9.076285778509268, 3.5603522691894565, 2.8076242031092162)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0521, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0270, function() local x = find(h, "HShoot0Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(4.9919571781800975, 6.734507563964855, 1.544193311710069), Vector3.new(9.076285778509268, 3.5603522691894565, 2.8076242031092162)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0521, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0270, function() local x = find(h, "HShoot0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.0521); local ang = math.rad(305.257 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.0521 then c:Disconnect() end end) end)
  task.delay(0.0270, function() local x = find(h, "HShoot0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.0521); local ang = math.rad(305.257 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.0521 then c:Disconnect() end end) end)
  task.delay(0.0270, function() local x = find(h, "HShoot0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0270, function() local x = find(h, "HShoot4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0270, function() local x = find(h, "HShoot4Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.0270, function() local x = find(h, "HShoot4"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-5.175687210417828, 7.446780397738286, 0.25415348170274404), Vector3.new(-9.410340382577868, 3.774034119321486, 0.46209723945953457)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1291, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0270, function() local x = find(h, "HShoot4Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-5.175687210417828, 7.446780397738286, 0.25415348170274404), Vector3.new(-9.410340382577868, 3.774034119321486, 0.46209723945953457)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1291, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0270, function() local x = find(h, "HShoot4"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1291); local ang = math.rad(303.924 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1291 then c:Disconnect() end end) end)
  task.delay(0.0270, function() local x = find(h, "HShoot4Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1291); local ang = math.rad(303.924 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1291 then c:Disconnect() end end) end)
  task.delay(0.0270, function() local x = find(h, "HShoot4.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0270, function() local x = find(h, "HShoot8"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0270, function() local x = find(h, "HShoot8Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.0270, function() local x = find(h, "HShoot8"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(4.88728125682069, 8.654197792600785, -2.055554765852082), Vector3.new(8.885965921492163, 4.136259337780236, -3.73737230154924)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3937, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0270, function() local x = find(h, "HShoot8Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(4.88728125682069, 8.654197792600785, -2.055554765852082), Vector3.new(8.885965921492163, 4.136259337780236, -3.73737230154924)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3937, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0270, function() local x = find(h, "HShoot8"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3937); local ang = math.rad(300.474 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.3937 then c:Disconnect() end end) end)
  task.delay(0.0270, function() local x = find(h, "HShoot8Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3937); local ang = math.rad(300.474 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.3937 then c:Disconnect() end end) end)
  task.delay(0.0270, function() local x = find(h, "HShoot8.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0450, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(0.0500, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0675, function() local x = find(h, "HShoot1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0675, function() local x = find(h, "HShoot1Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.0675, function() local x = find(h, "HShoot1"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(2.3872625770720433, 7.475813317023732, 3.7027072591412007), Vector3.new(4.34047741285826, 3.78274399510712, 6.732195016620365)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1874, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0675, function() local x = find(h, "HShoot1Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(2.3872625770720433, 7.475813317023732, 3.7027072591412007), Vector3.new(4.34047741285826, 3.78274399510712, 6.732195016620365)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1874, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0675, function() local x = find(h, "HShoot1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1874); local ang = math.rad(300.141 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1874 then c:Disconnect() end end) end)
  task.delay(0.0675, function() local x = find(h, "HShoot1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1874); local ang = math.rad(300.141 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1874 then c:Disconnect() end end) end)
  task.delay(0.0675, function() local x = find(h, "HShoot1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0675, function() local x = find(h, "HShoot5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0675, function() local x = find(h, "HShoot5Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.0675, function() local x = find(h, "HShoot5"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-3.2375703705297094, 6.221800118046937, -2.4564464294680364), Vector3.new(-5.886491582781289, 3.406540035414081, -4.4662662353964295)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1086, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0675, function() local x = find(h, "HShoot5Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-3.2375703705297094, 6.221800118046937, -2.4564464294680364), Vector3.new(-5.886491582781289, 3.406540035414081, -4.4662662353964295)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1086, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0675, function() local x = find(h, "HShoot5"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1086); local ang = math.rad(301.188 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1086 then c:Disconnect() end end) end)
  task.delay(0.0675, function() local x = find(h, "HShoot5Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1086); local ang = math.rad(301.188 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1086 then c:Disconnect() end end) end)
  task.delay(0.0675, function() local x = find(h, "HShoot5.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0675, function() local x = find(h, "Cloud.Cloud"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0675, function() local x = find(h, "Cloud.Mist"); if x then if x:IsA("ParticleEmitter") then x:Emit(3) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0675, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(1.515, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Brightness = 0}):Play() end)
  task.delay(0.0945, function() local x = find(h, "Ring.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.1080, function() local x = find(h, "HShoot2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1080, function() local x = find(h, "HShoot2Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.1080, function() local x = find(h, "HShoot2"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-0.528245165847272, 5.623217636486003, 4.188113711682104), Vector3.new(-0.960445756085949, 3.2269652909458006, 7.614752203058369)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0855, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1080, function() local x = find(h, "HShoot2Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-0.528245165847272, 5.623217636486003, 4.188113711682104), Vector3.new(-0.960445756085949, 3.2269652909458006, 7.614752203058369)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.0855, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1080, function() local x = find(h, "HShoot2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.0855); local ang = math.rad(298.342 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.0855 then c:Disconnect() end end) end)
  task.delay(0.1080, function() local x = find(h, "HShoot2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.0855); local ang = math.rad(298.342 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.0855 then c:Disconnect() end end) end)
  task.delay(0.1080, function() local x = find(h, "HShoot2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1080, function() local x = find(h, "HShoot6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1080, function() local x = find(h, "HShoot6Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.1080, function() local x = find(h, "HShoot6"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-0.9804210404956348, 6.659169935557213, -4.31141511862263), Vector3.new(-1.7825837099920632, 3.5377509806671643, -7.838936579313873)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1812, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1080, function() local x = find(h, "HShoot6Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-0.9804210404956348, 6.659169935557213, -4.31141511862263), Vector3.new(-1.7825837099920632, 3.5377509806671643, -7.838936579313873)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1812, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1080, function() local x = find(h, "HShoot6"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1812); local ang = math.rad(297.317 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1812 then c:Disconnect() end end) end)
  task.delay(0.1080, function() local x = find(h, "HShoot6Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1812); local ang = math.rad(297.317 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1812 then c:Disconnect() end end) end)
  task.delay(0.1080, function() local x = find(h, "HShoot6.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1181, function() local x = find(h, "Dome"); TweenService:Create(x, TweenInfo.new(0.4144, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.1181, function() local x = find(h, "DomeShell"); TweenService:Create(x, TweenInfo.new(0.4144, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(0.1200, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(21) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.1485, function() local x = find(h, "HShoot3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1485, function() local x = find(h, "HShoot3Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.1485, function() local x = find(h, "HShoot3"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-3.800896014549339, 8.134667326598791, 3.521056799417158), Vector3.new(-6.910720026453343, 3.980400197979637, 6.401921453485741)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1359, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1485, function() local x = find(h, "HShoot3Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(-3.800896014549339, 8.134667326598791, 3.521056799417158), Vector3.new(-6.910720026453343, 3.980400197979637, 6.401921453485741)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1359, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1485, function() local x = find(h, "HShoot3"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1359); local ang = math.rad(294.765 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1359 then c:Disconnect() end end) end)
  task.delay(0.1485, function() local x = find(h, "HShoot3Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1359); local ang = math.rad(294.765 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1359 then c:Disconnect() end end) end)
  task.delay(0.1485, function() local x = find(h, "HShoot3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1485, function() local x = find(h, "HShoot7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1485, function() local x = find(h, "HShoot7Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.1485, function() local x = find(h, "HShoot7"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(2.453224520496288, 5.745992506284257, -4.775768259683936), Vector3.new(4.46040821908416, 3.263797751885277, -8.683215017607155)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4267, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1485, function() local x = find(h, "HShoot7Glow"); local P = {Vector3.new(0, 2.2, 0), Vector3.new(2.453224520496288, 5.745992506284257, -4.775768259683936), Vector3.new(4.46040821908416, 3.263797751885277, -8.683215017607155)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4267, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1485, function() local x = find(h, "HShoot7"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4267); local ang = math.rad(292.92 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.4267 then c:Disconnect() end end) end)
  task.delay(0.1485, function() local x = find(h, "HShoot7Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4267); local ang = math.rad(292.92 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.4267 then c:Disconnect() end end) end)
  task.delay(0.1485, function() local x = find(h, "HShoot7.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1600, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.2700, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Rate = 19.58 end)
  task.delay(0.2700, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Enabled = true task.delay(1.575, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.3500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(0.3500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.5733, function() local x = find(h, "HShoot0"); TweenService:Create(x, TweenInfo.new(0.5058, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1328, 0.1261, 0.0491)}):Play() end)
  task.delay(0.5733, function() local x = find(h, "HShoot0Glow"); TweenService:Create(x, TweenInfo.new(0.5058, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1381, 0.1312, 0.0511)}):Play() end)
  task.delay(0.6156, function() local x = find(h, "HShoot4"); TweenService:Create(x, TweenInfo.new(0.5405, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1303, 0.1238, 0.0482)}):Play() end)
  task.delay(0.6156, function() local x = find(h, "HShoot4Glow"); TweenService:Create(x, TweenInfo.new(0.5405, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1355, 0.1287, 0.0501)}):Play() end)
  task.delay(0.6503, function() local x = find(h, "HShoot5"); TweenService:Create(x, TweenInfo.new(0.5259, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1297, 0.1232, 0.048)}):Play() end)
  task.delay(0.6503, function() local x = find(h, "HShoot5Glow"); TweenService:Create(x, TweenInfo.new(0.5259, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1349, 0.1281, 0.0499)}):Play() end)
  task.delay(0.6833, function() local x = find(h, "HShoot2"); TweenService:Create(x, TweenInfo.new(0.5101, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1165, 0.1107, 0.0431)}):Play() end)
  task.delay(0.6833, function() local x = find(h, "HShoot2Glow"); TweenService:Create(x, TweenInfo.new(0.5101, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1211, 0.1151, 0.0448)}):Play() end)
  task.delay(0.6935, function() local x = find(h, "HShoot1"); TweenService:Create(x, TweenInfo.new(0.5613, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1342, 0.1275, 0.0497)}):Play() end)
  task.delay(0.6935, function() local x = find(h, "HShoot1Glow"); TweenService:Create(x, TweenInfo.new(0.5613, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1396, 0.1326, 0.0517)}):Play() end)
  task.delay(0.7360, function() local x = find(h, "HShoot6"); TweenService:Create(x, TweenInfo.new(0.5531, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.111, 0.1054, 0.0411)}):Play() end)
  task.delay(0.7360, function() local x = find(h, "HShoot6Glow"); TweenService:Create(x, TweenInfo.new(0.5531, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1154, 0.1097, 0.0427)}):Play() end)
  task.delay(0.7570, function() local x = find(h, "HShoot3"); TweenService:Create(x, TweenInfo.new(0.5273, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0992, 0.0942, 0.0367)}):Play() end)
  task.delay(0.7570, function() local x = find(h, "HShoot3Glow"); TweenService:Create(x, TweenInfo.new(0.5273, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1031, 0.098, 0.0382)}):Play() end)
  task.delay(0.7611, function() local x = find(h, "HShoot8"); TweenService:Create(x, TweenInfo.new(0.6596, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1117, 0.1061, 0.0413)}):Play() end)
  task.delay(0.7611, function() local x = find(h, "HShoot8Glow"); TweenService:Create(x, TweenInfo.new(0.6596, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1162, 0.1104, 0.043)}):Play() end)
  task.delay(0.9170, function() local x = find(h, "HShoot7"); TweenService:Create(x, TweenInfo.new(0.6582, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0902, 0.0857, 0.0334)}):Play() end)
  task.delay(0.9170, function() local x = find(h, "HShoot7Glow"); TweenService:Create(x, TweenInfo.new(0.6582, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0938, 0.0892, 0.0347)}):Play() end)
  task.delay(1.0790, function() local x = find(h, "HShoot0"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.0790, function() local x = find(h, "HShoot0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.0790, function() local x = find(h, "HShoot0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.1560, function() local x = find(h, "HShoot4"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.1560, function() local x = find(h, "HShoot4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.1560, function() local x = find(h, "HShoot4.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.1762, function() local x = find(h, "HShoot5"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.1762, function() local x = find(h, "HShoot5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.1762, function() local x = find(h, "HShoot5.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.1935, function() local x = find(h, "HShoot2"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.1935, function() local x = find(h, "HShoot2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.1935, function() local x = find(h, "HShoot2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.2549, function() local x = find(h, "HShoot1"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2549, function() local x = find(h, "HShoot1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2549, function() local x = find(h, "HShoot1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.2843, function() local x = find(h, "HShoot3"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2843, function() local x = find(h, "HShoot3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2843, function() local x = find(h, "HShoot3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.2892, function() local x = find(h, "HShoot6"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2892, function() local x = find(h, "HShoot6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.2892, function() local x = find(h, "HShoot6.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.4206, function() local x = find(h, "HShoot8"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.4206, function() local x = find(h, "HShoot8Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.4206, function() local x = find(h, "HShoot8.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.4211, function() local x = find(h, "HShell7"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0294, 0.0113, 0.0353)}):Play() end)
  task.delay(1.4353, function() local x = find(h, "HShell5"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0457, 0.0108, 0.0364)}):Play() end)
  task.delay(1.4355, function() local x = find(h, "HShell1"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0565, 0.0082, 0.0294)}):Play() end)
  task.delay(1.5393, function() local x = find(h, "HShell3"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.068, 0.0069, 0.0527)}):Play() end)
  task.delay(1.5393, function() local x = find(h, "HShell9"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0582, 0.0151, 0.0407)}):Play() end)
  task.delay(1.5535, function() local x = find(h, "HShell13"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0657, 0.0067, 0.051)}):Play() end)
  task.delay(1.5752, function() local x = find(h, "HShoot7"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.5752, function() local x = find(h, "HShoot7Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.5752, function() local x = find(h, "HShoot7.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.5802, function() local x = find(h, "HShell2"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0471, 0.0181, 0.0566)}):Play() end)
  task.delay(1.6072, function() local x = find(h, "HShell11"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0563, 0.0082, 0.0293)}):Play() end)
  task.delay(1.6089, function() local x = find(h, "HShell8"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0469, 0.0048, 0.0364)}):Play() end)
  task.delay(1.6565, function() local x = find(h, "HShell12"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.043, 0.0166, 0.0516)}):Play() end)
  task.delay(1.6763, function() local x = find(h, "HShell6"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0699, 0.0102, 0.0364)}):Play() end)
  task.delay(1.6819, function() local x = find(h, "HShell10"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0742, 0.0176, 0.0592)}):Play() end)
  task.delay(1.7012, function() local x = find(h, "HShell4"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0578, 0.015, 0.0404)}):Play() end)
  task.delay(1.8431, function() local x = find(h, "HShell0"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0483, 0.0115, 0.0385)}):Play() end)
  task.delay(2.4050, function() local x = find(h, "HShell0"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4050, function() local x = find(h, "HShell1"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4050, function() local x = find(h, "HShell2"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4050, function() local x = find(h, "HShell3"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4050, function() local x = find(h, "HShell4"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4050, function() local x = find(h, "HShell5"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4050, function() local x = find(h, "HShell6"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4050, function() local x = find(h, "HShell7"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4050, function() local x = find(h, "HShell8"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4050, function() local x = find(h, "HShell9"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4050, function() local x = find(h, "HShell10"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4050, function() local x = find(h, "HShell11"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4050, function() local x = find(h, "HShell12"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4050, function() local x = find(h, "HShell13"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.77 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M