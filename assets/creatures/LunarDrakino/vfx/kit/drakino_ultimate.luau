-- Ultimate: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "Ultimate", DURATION = 6.643}
M.NEEDS = {textures = {"sim:beam_energy__vt", "sim:beam_paint__vt", "sim:flame_tongue", "sim:glow_falloff", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_cel_4x4", "sim:ring_paint_4x4", "sim:sigil_outer", "sim:smoke_wisp_4x4", "sim:spark_needle", "sim:stone_cel", "sim:stone_cel__em"}, meshes = {"sim:crater_rim", "sim:dome", "sim:rock_0", "sim:rock_1", "sim:rock_2", "sim:rock_3", "sim:rock_4", "sim:star5"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[Ultimate] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[Ultimate] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[Ultimate] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[Ultimate] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[Ultimate] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = meshPart(assets, "sim:star5"); I[1].Name = "Iris0"
  I[1]:SetAttribute("SimPath", "Iris0")
  soft(I[1], "CFrame", CFrame.new(0, 11.5, 3.3362, 0.9375, 0, 0.3479, -0.112, 0.9467, 0.3019, -0.3294, -0.322, 0.8876))
  soft(I[1], "Size", Vector3.new(0.2, 0.084, 0.06))
  soft(I[1], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[1], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[1].DoubleSided = true end)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("Attachment"); I[2].Name = "A"
  I[2]:SetAttribute("SimPath", "Iris0.A")
  soft(I[2], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[2].Parent = I[1]
  I[3] = Instance.new("ParticleEmitter"); I[3].Name = "Click"
  I[3]:SetAttribute("SimPath", "Iris0.A.Click")
  soft(I[3], "Brightness", 5)
  soft(I[3], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[3], "Enabled", true)
  soft(I[3], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[3], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[3], "FlipbookStartRandom", true)
  soft(I[3], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[3], "LightEmission", 1)
  soft(I[3], "LightInfluence", 0)
  soft(I[3], "Rate", 0)
  soft(I[3], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 2.6, 0)}))
  soft(I[3], "Speed", NumberRange.new(0, 0))
  I[3].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[3], "ZOffset", 2)
  I[3].Rate = 0
  I[3].Parent = I[2]
  I[4] = meshPart(assets, "sim:star5"); I[4].Name = "Iris1"
  I[4]:SetAttribute("SimPath", "Iris1")
  soft(I[4], "CFrame", CFrame.new(-3.8088, 10.4687, -1.8908, -0.088, 0, -0.9961, 0.8558, 0.5117, -0.0756, 0.5097, -0.8591, -0.0451))
  soft(I[4], "Size", Vector3.new(2, 0.84, 0.6))
  soft(I[4], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[4], "Material", Enum.Material.SmoothPlastic)
  soft(I[4], "Transparency", 1)
  pcall(function() I[4].DoubleSided = true end)
  I[4].Anchored = true; I[4].CanCollide = false; I[4].CanQuery = false; I[4].CanTouch = false; I[4].CastShadow = false
  I[4].Parent = folder
  I[5] = Instance.new("Attachment"); I[5].Name = "A"
  I[5]:SetAttribute("SimPath", "Iris1.A")
  soft(I[5], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[5].Parent = I[4]
  I[6] = Instance.new("ParticleEmitter"); I[6].Name = "Click"
  I[6]:SetAttribute("SimPath", "Iris1.A.Click")
  soft(I[6], "Brightness", 5)
  soft(I[6], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[6], "Enabled", true)
  soft(I[6], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[6], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[6], "FlipbookStartRandom", true)
  soft(I[6], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[6], "LightEmission", 1)
  soft(I[6], "LightInfluence", 0)
  soft(I[6], "Rate", 0)
  soft(I[6], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 2.6, 0)}))
  soft(I[6], "Speed", NumberRange.new(0, 0))
  I[6].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[6], "ZOffset", 2)
  I[6].Rate = 0
  I[6].Parent = I[5]
  I[7] = meshPart(assets, "sim:star5"); I[7].Name = "Iris2"
  I[7]:SetAttribute("SimPath", "Iris2")
  soft(I[7], "CFrame", CFrame.new(-6.1628, 7.7687, 1.6184, -0.7865, 0, -0.6176, -0.5768, -0.3572, 0.7346, -0.2206, 0.934, 0.2809))
  soft(I[7], "Size", Vector3.new(2, 0.84, 0.6))
  soft(I[7], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[7], "Material", Enum.Material.SmoothPlastic)
  soft(I[7], "Transparency", 1)
  pcall(function() I[7].DoubleSided = true end)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("Attachment"); I[8].Name = "A"
  I[8]:SetAttribute("SimPath", "Iris2.A")
  soft(I[8], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[8].Parent = I[7]
  I[9] = Instance.new("ParticleEmitter"); I[9].Name = "Click"
  I[9]:SetAttribute("SimPath", "Iris2.A.Click")
  soft(I[9], "Brightness", 5)
  soft(I[9], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[9], "Enabled", true)
  soft(I[9], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[9], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[9], "FlipbookStartRandom", true)
  soft(I[9], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[9], "LightEmission", 1)
  soft(I[9], "LightInfluence", 0)
  soft(I[9], "Rate", 0)
  soft(I[9], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 2.6, 0)}))
  soft(I[9], "Speed", NumberRange.new(0, 0))
  I[9].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[9], "ZOffset", 2)
  I[9].Rate = 0
  I[9].Parent = I[8]
  I[10] = meshPart(assets, "sim:star5"); I[10].Name = "Iris3"
  I[10]:SetAttribute("SimPath", "Iris3")
  soft(I[10], "CFrame", CFrame.new(-6.1628, 4.4313, 1.2408, 0.5444, 0, 0.8388, -0.4097, -0.8726, 0.2659, 0.732, -0.4884, -0.475))
  soft(I[10], "Size", Vector3.new(2, 0.84, 0.6))
  soft(I[10], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[10], "Material", Enum.Material.SmoothPlastic)
  soft(I[10], "Transparency", 1)
  pcall(function() I[10].DoubleSided = true end)
  I[10].Anchored = true; I[10].CanCollide = false; I[10].CanQuery = false; I[10].CanTouch = false; I[10].CastShadow = false
  I[10].Parent = folder
  I[11] = Instance.new("Attachment"); I[11].Name = "A"
  I[11]:SetAttribute("SimPath", "Iris3.A")
  soft(I[11], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[11].Parent = I[10]
  I[12] = Instance.new("ParticleEmitter"); I[12].Name = "Click"
  I[12]:SetAttribute("SimPath", "Iris3.A.Click")
  soft(I[12], "Brightness", 5)
  soft(I[12], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[12], "Enabled", true)
  soft(I[12], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[12], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[12], "FlipbookStartRandom", true)
  soft(I[12], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[12], "LightEmission", 1)
  soft(I[12], "LightInfluence", 0)
  soft(I[12], "Rate", 0)
  soft(I[12], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 2.6, 0)}))
  soft(I[12], "Speed", NumberRange.new(0, 0))
  I[12].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[12], "ZOffset", 2)
  I[12].Rate = 0
  I[12].Parent = I[11]
  I[13] = meshPart(assets, "sim:star5"); I[13].Name = "Iris4"
  I[13]:SetAttribute("SimPath", "Iris4")
  soft(I[13], "CFrame", CFrame.new(-3.8088, 1.7313, 0.184, -0.1688, 0, -0.9857, -0.6113, -0.7845, 0.1047, -0.7732, 0.6202, 0.1324))
  soft(I[13], "Size", Vector3.new(2, 0.84, 0.6))
  soft(I[13], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[13], "Material", Enum.Material.SmoothPlastic)
  soft(I[13], "Transparency", 1)
  pcall(function() I[13].DoubleSided = true end)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("Attachment"); I[14].Name = "A"
  I[14]:SetAttribute("SimPath", "Iris4.A")
  soft(I[14], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[14].Parent = I[13]
  I[15] = Instance.new("ParticleEmitter"); I[15].Name = "Click"
  I[15]:SetAttribute("SimPath", "Iris4.A.Click")
  soft(I[15], "Brightness", 5)
  soft(I[15], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[15], "Enabled", true)
  soft(I[15], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[15], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[15], "FlipbookStartRandom", true)
  soft(I[15], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[15], "LightEmission", 1)
  soft(I[15], "LightInfluence", 0)
  soft(I[15], "Rate", 0)
  soft(I[15], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 2.6, 0)}))
  soft(I[15], "Speed", NumberRange.new(0, 0))
  I[15].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[15], "ZOffset", 2)
  I[15].Rate = 0
  I[15].Parent = I[14]
  I[16] = meshPart(assets, "sim:star5"); I[16].Name = "Iris5"
  I[16]:SetAttribute("SimPath", "Iris5")
  soft(I[16], "CFrame", CFrame.new(0, 0.7, 3.5689, -0.9617, 0, -0.274, 0.0857, 0.9499, -0.3007, 0.2603, -0.3126, -0.9135))
  soft(I[16], "Size", Vector3.new(2, 0.84, 0.6))
  soft(I[16], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[16], "Material", Enum.Material.SmoothPlastic)
  soft(I[16], "Transparency", 1)
  pcall(function() I[16].DoubleSided = true end)
  I[16].Anchored = true; I[16].CanCollide = false; I[16].CanQuery = false; I[16].CanTouch = false; I[16].CastShadow = false
  I[16].Parent = folder
  I[17] = Instance.new("Attachment"); I[17].Name = "A"
  I[17]:SetAttribute("SimPath", "Iris5.A")
  soft(I[17], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[17].Parent = I[16]
  I[18] = Instance.new("ParticleEmitter"); I[18].Name = "Click"
  I[18]:SetAttribute("SimPath", "Iris5.A.Click")
  soft(I[18], "Brightness", 5)
  soft(I[18], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[18], "Enabled", true)
  soft(I[18], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[18], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[18], "FlipbookStartRandom", true)
  soft(I[18], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[18], "LightEmission", 1)
  soft(I[18], "LightInfluence", 0)
  soft(I[18], "Rate", 0)
  soft(I[18], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 2.6, 0)}))
  soft(I[18], "Speed", NumberRange.new(0, 0))
  I[18].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[18], "ZOffset", 2)
  I[18].Rate = 0
  I[18].Parent = I[17]
  I[19] = meshPart(assets, "sim:star5"); I[19].Name = "Iris6"
  I[19]:SetAttribute("SimPath", "Iris6")
  soft(I[19], "CFrame", CFrame.new(3.8088, 1.7313, 0.2691, 0.9746, 0, 0.2238, 0.2223, -0.1144, -0.9682, 0.0256, 0.9934, -0.1115))
  soft(I[19], "Size", Vector3.new(2, 0.84, 0.6))
  soft(I[19], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[19], "Material", Enum.Material.SmoothPlastic)
  soft(I[19], "Transparency", 1)
  pcall(function() I[19].DoubleSided = true end)
  I[19].Anchored = true; I[19].CanCollide = false; I[19].CanQuery = false; I[19].CanTouch = false; I[19].CastShadow = false
  I[19].Parent = folder
  I[20] = Instance.new("Attachment"); I[20].Name = "A"
  I[20]:SetAttribute("SimPath", "Iris6.A")
  soft(I[20], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[20].Parent = I[19]
  I[21] = Instance.new("ParticleEmitter"); I[21].Name = "Click"
  I[21]:SetAttribute("SimPath", "Iris6.A.Click")
  soft(I[21], "Brightness", 5)
  soft(I[21], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[21], "Enabled", true)
  soft(I[21], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[21], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[21], "FlipbookStartRandom", true)
  soft(I[21], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[21], "LightEmission", 1)
  soft(I[21], "LightInfluence", 0)
  soft(I[21], "Rate", 0)
  soft(I[21], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 2.6, 0)}))
  soft(I[21], "Speed", NumberRange.new(0, 0))
  I[21].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[21], "ZOffset", 2)
  I[21].Rate = 0
  I[21].Parent = I[20]
  I[22] = meshPart(assets, "sim:star5"); I[22].Name = "Iris7"
  I[22]:SetAttribute("SimPath", "Iris7")
  soft(I[22], "CFrame", CFrame.new(6.1628, 4.4313, -2.2353, -0.417, 0, 0.9089, 0.1989, -0.9758, 0.0912, 0.8869, 0.2188, 0.4069))
  soft(I[22], "Size", Vector3.new(2, 0.84, 0.6))
  soft(I[22], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[22], "Material", Enum.Material.SmoothPlastic)
  soft(I[22], "Transparency", 1)
  pcall(function() I[22].DoubleSided = true end)
  I[22].Anchored = true; I[22].CanCollide = false; I[22].CanQuery = false; I[22].CanTouch = false; I[22].CastShadow = false
  I[22].Parent = folder
  I[23] = Instance.new("Attachment"); I[23].Name = "A"
  I[23]:SetAttribute("SimPath", "Iris7.A")
  soft(I[23], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[23].Parent = I[22]
  I[24] = Instance.new("ParticleEmitter"); I[24].Name = "Click"
  I[24]:SetAttribute("SimPath", "Iris7.A.Click")
  soft(I[24], "Brightness", 5)
  soft(I[24], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[24], "Enabled", true)
  soft(I[24], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[24], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[24], "FlipbookStartRandom", true)
  soft(I[24], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[24], "LightEmission", 1)
  soft(I[24], "LightInfluence", 0)
  soft(I[24], "Rate", 0)
  soft(I[24], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 2.6, 0)}))
  soft(I[24], "Speed", NumberRange.new(0, 0))
  I[24].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[24], "ZOffset", 2)
  I[24].Rate = 0
  I[24].Parent = I[23]
  I[25] = meshPart(assets, "sim:star5"); I[25].Name = "Iris8"
  I[25]:SetAttribute("SimPath", "Iris8")
  soft(I[25], "CFrame", CFrame.new(6.1628, 7.7687, -0.1199, -0.9869, 0, -0.1611, 0.1013, 0.7776, -0.6205, 0.1253, -0.6287, -0.7675))
  soft(I[25], "Size", Vector3.new(2, 0.84, 0.6))
  soft(I[25], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[25], "Material", Enum.Material.SmoothPlastic)
  soft(I[25], "Transparency", 1)
  pcall(function() I[25].DoubleSided = true end)
  I[25].Anchored = true; I[25].CanCollide = false; I[25].CanQuery = false; I[25].CanTouch = false; I[25].CastShadow = false
  I[25].Parent = folder
  I[26] = Instance.new("Attachment"); I[26].Name = "A"
  I[26]:SetAttribute("SimPath", "Iris8.A")
  soft(I[26], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[26].Parent = I[25]
  I[27] = Instance.new("ParticleEmitter"); I[27].Name = "Click"
  I[27]:SetAttribute("SimPath", "Iris8.A.Click")
  soft(I[27], "Brightness", 5)
  soft(I[27], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[27], "Enabled", true)
  soft(I[27], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[27], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[27], "FlipbookStartRandom", true)
  soft(I[27], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[27], "LightEmission", 1)
  soft(I[27], "LightInfluence", 0)
  soft(I[27], "Rate", 0)
  soft(I[27], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 2.6, 0)}))
  soft(I[27], "Speed", NumberRange.new(0, 0))
  I[27].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[27], "ZOffset", 2)
  I[27].Rate = 0
  I[27].Parent = I[26]
  I[28] = meshPart(assets, "sim:star5"); I[28].Name = "Iris9"
  I[28]:SetAttribute("SimPath", "Iris9")
  soft(I[28], "CFrame", CFrame.new(3.8088, 10.4687, 0.9631, 0.9888, 0, 0.1493, 0.1488, 0.0871, -0.985, -0.013, 0.9962, 0.0861))
  soft(I[28], "Size", Vector3.new(2, 0.84, 0.6))
  soft(I[28], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[28], "Material", Enum.Material.SmoothPlastic)
  soft(I[28], "Transparency", 1)
  pcall(function() I[28].DoubleSided = true end)
  I[28].Anchored = true; I[28].CanCollide = false; I[28].CanQuery = false; I[28].CanTouch = false; I[28].CastShadow = false
  I[28].Parent = folder
  I[29] = Instance.new("Attachment"); I[29].Name = "A"
  I[29]:SetAttribute("SimPath", "Iris9.A")
  soft(I[29], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[29].Parent = I[28]
  I[30] = Instance.new("ParticleEmitter"); I[30].Name = "Click"
  I[30]:SetAttribute("SimPath", "Iris9.A.Click")
  soft(I[30], "Brightness", 5)
  soft(I[30], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[30], "Enabled", true)
  soft(I[30], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[30], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[30], "FlipbookStartRandom", true)
  soft(I[30], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[30], "LightEmission", 1)
  soft(I[30], "LightInfluence", 0)
  soft(I[30], "Rate", 0)
  soft(I[30], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 2.6, 0)}))
  soft(I[30], "Speed", NumberRange.new(0, 0))
  I[30].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[30], "ZOffset", 2)
  I[30].Rate = 0
  I[30].Parent = I[29]
  I[31] = Instance.new("Part"); I[31].Name = "N0"
  I[31]:SetAttribute("SimPath", "N0")
  soft(I[31], "CFrame", CFrame.new(0.3933, 5.583, -3.5429, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[31], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[31], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[31], "Material", Enum.Material.Neon)
  soft(I[31], "Transparency", 1)
  soft(I[31], "Shape", Enum.PartType.Ball)
  I[31].Anchored = true; I[31].CanCollide = false; I[31].CanQuery = false; I[31].CanTouch = false; I[31].CastShadow = false
  I[31].Parent = folder
  I[32] = Instance.new("Attachment"); I[32].Name = "A"
  I[32]:SetAttribute("SimPath", "N0.A")
  soft(I[32], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[32].Parent = I[31]
  I[33] = Instance.new("ParticleEmitter"); I[33].Name = "Tw"
  I[33]:SetAttribute("SimPath", "N0.A.Tw")
  soft(I[33], "Brightness", 4)
  soft(I[33], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[33], "Enabled", true)
  soft(I[33], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[33], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[33], "FlipbookStartRandom", true)
  soft(I[33], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[33], "LightEmission", 1)
  soft(I[33], "LightInfluence", 0)
  soft(I[33], "LockedToPart", true)
  soft(I[33], "Rate", 0)
  soft(I[33], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0), NumberSequenceKeypoint.new(0.5, 1.05, 0), NumberSequenceKeypoint.new(1, 0.42, 0)}))
  soft(I[33], "Speed", NumberRange.new(0, 0))
  I[33].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[33], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[33].Rate = 0
  I[33].Parent = I[32]
  I[34] = Instance.new("Part"); I[34].Name = "N1"
  I[34]:SetAttribute("SimPath", "N1")
  soft(I[34], "CFrame", CFrame.new(0.9446, 5.799, -6.1143, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[34], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[34], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[34], "Material", Enum.Material.Neon)
  soft(I[34], "Transparency", 1)
  soft(I[34], "Shape", Enum.PartType.Ball)
  I[34].Anchored = true; I[34].CanCollide = false; I[34].CanQuery = false; I[34].CanTouch = false; I[34].CastShadow = false
  I[34].Parent = folder
  I[35] = Instance.new("Attachment"); I[35].Name = "A"
  I[35]:SetAttribute("SimPath", "N1.A")
  soft(I[35], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[35].Parent = I[34]
  I[36] = Instance.new("ParticleEmitter"); I[36].Name = "Tw"
  I[36]:SetAttribute("SimPath", "N1.A.Tw")
  soft(I[36], "Brightness", 4)
  soft(I[36], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[36], "Enabled", true)
  soft(I[36], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[36], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[36], "FlipbookStartRandom", true)
  soft(I[36], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[36], "LightEmission", 1)
  soft(I[36], "LightInfluence", 0)
  soft(I[36], "LockedToPart", true)
  soft(I[36], "Rate", 0)
  soft(I[36], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0), NumberSequenceKeypoint.new(0.5, 1.05, 0), NumberSequenceKeypoint.new(1, 0.42, 0)}))
  soft(I[36], "Speed", NumberRange.new(0, 0))
  I[36].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[36], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[36].Rate = 0
  I[36].Parent = I[35]
  I[37] = Instance.new("Beam"); I[37].Name = "L1"
  I[37]:SetAttribute("SimPath", "L1")
  soft(I[37], "Brightness", 5)
  soft(I[37], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[37], "Enabled", false)
  soft(I[37], "FaceCamera", true)
  soft(I[37], "LightEmission", 0.8)
  soft(I[37], "LightInfluence", 0)
  soft(I[37], "Segments", 24)
  I[37].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[37], "TextureLength", 9)
  soft(I[37], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[37], "TextureSpeed", 2)
  soft(I[37], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[37], "Width0", 0)
  soft(I[37], "Width1", 0)
  I[37].Parent = folder
  I[38] = Instance.new("Part"); I[38].Name = "N2"
  I[38]:SetAttribute("SimPath", "N2")
  soft(I[38], "CFrame", CFrame.new(0.7677, 5.463, -8.6857, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[38], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[38], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[38], "Material", Enum.Material.Neon)
  soft(I[38], "Transparency", 1)
  soft(I[38], "Shape", Enum.PartType.Ball)
  I[38].Anchored = true; I[38].CanCollide = false; I[38].CanQuery = false; I[38].CanTouch = false; I[38].CastShadow = false
  I[38].Parent = folder
  I[39] = Instance.new("Attachment"); I[39].Name = "A"
  I[39]:SetAttribute("SimPath", "N2.A")
  soft(I[39], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[39].Parent = I[38]
  I[40] = Instance.new("ParticleEmitter"); I[40].Name = "Tw"
  I[40]:SetAttribute("SimPath", "N2.A.Tw")
  soft(I[40], "Brightness", 4)
  soft(I[40], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[40], "Enabled", true)
  soft(I[40], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[40], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[40], "FlipbookStartRandom", true)
  soft(I[40], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[40], "LightEmission", 1)
  soft(I[40], "LightInfluence", 0)
  soft(I[40], "LockedToPart", true)
  soft(I[40], "Rate", 0)
  soft(I[40], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0), NumberSequenceKeypoint.new(0.5, 1.05, 0), NumberSequenceKeypoint.new(1, 0.42, 0)}))
  soft(I[40], "Speed", NumberRange.new(0, 0))
  I[40].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[40], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[40].Rate = 0
  I[40].Parent = I[39]
  I[41] = Instance.new("Beam"); I[41].Name = "L2"
  I[41]:SetAttribute("SimPath", "L2")
  soft(I[41], "Brightness", 5)
  soft(I[41], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[41], "Enabled", false)
  soft(I[41], "FaceCamera", true)
  soft(I[41], "LightEmission", 0.8)
  soft(I[41], "LightInfluence", 0)
  soft(I[41], "Segments", 24)
  I[41].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[41], "TextureLength", 9)
  soft(I[41], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[41], "TextureSpeed", 2)
  soft(I[41], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[41], "Width0", 0)
  soft(I[41], "Width1", 0)
  I[41].Parent = folder
  I[42] = Instance.new("Part"); I[42].Name = "N3"
  I[42]:SetAttribute("SimPath", "N3")
  soft(I[42], "CFrame", CFrame.new(-1.5072, 4.0355, -11.2571, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[42], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[42], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[42], "Material", Enum.Material.Neon)
  soft(I[42], "Transparency", 1)
  soft(I[42], "Shape", Enum.PartType.Ball)
  I[42].Anchored = true; I[42].CanCollide = false; I[42].CanQuery = false; I[42].CanTouch = false; I[42].CastShadow = false
  I[42].Parent = folder
  I[43] = Instance.new("Attachment"); I[43].Name = "A"
  I[43]:SetAttribute("SimPath", "N3.A")
  soft(I[43], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[43].Parent = I[42]
  I[44] = Instance.new("ParticleEmitter"); I[44].Name = "Tw"
  I[44]:SetAttribute("SimPath", "N3.A.Tw")
  soft(I[44], "Brightness", 4)
  soft(I[44], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[44], "Enabled", true)
  soft(I[44], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[44], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[44], "FlipbookStartRandom", true)
  soft(I[44], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[44], "LightEmission", 1)
  soft(I[44], "LightInfluence", 0)
  soft(I[44], "LockedToPart", true)
  soft(I[44], "Rate", 0)
  soft(I[44], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0), NumberSequenceKeypoint.new(0.5, 1.05, 0), NumberSequenceKeypoint.new(1, 0.42, 0)}))
  soft(I[44], "Speed", NumberRange.new(0, 0))
  I[44].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[44], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[44].Rate = 0
  I[44].Parent = I[43]
  I[45] = Instance.new("Beam"); I[45].Name = "L3"
  I[45]:SetAttribute("SimPath", "L3")
  soft(I[45], "Brightness", 5)
  soft(I[45], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[45], "Enabled", false)
  soft(I[45], "FaceCamera", true)
  soft(I[45], "LightEmission", 0.8)
  soft(I[45], "LightInfluence", 0)
  soft(I[45], "Segments", 24)
  I[45].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[45], "TextureLength", 9)
  soft(I[45], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[45], "TextureSpeed", 2)
  soft(I[45], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[45], "Width0", 0)
  soft(I[45], "Width1", 0)
  I[45].Parent = folder
  I[46] = Instance.new("Part"); I[46].Name = "N4"
  I[46]:SetAttribute("SimPath", "N4")
  soft(I[46], "CFrame", CFrame.new(1.4187, 4.2082, -13.8286, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[46], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[46], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[46], "Material", Enum.Material.Neon)
  soft(I[46], "Transparency", 1)
  soft(I[46], "Shape", Enum.PartType.Ball)
  I[46].Anchored = true; I[46].CanCollide = false; I[46].CanQuery = false; I[46].CanTouch = false; I[46].CastShadow = false
  I[46].Parent = folder
  I[47] = Instance.new("Attachment"); I[47].Name = "A"
  I[47]:SetAttribute("SimPath", "N4.A")
  soft(I[47], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[47].Parent = I[46]
  I[48] = Instance.new("ParticleEmitter"); I[48].Name = "Tw"
  I[48]:SetAttribute("SimPath", "N4.A.Tw")
  soft(I[48], "Brightness", 4)
  soft(I[48], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[48], "Enabled", true)
  soft(I[48], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[48], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[48], "FlipbookStartRandom", true)
  soft(I[48], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[48], "LightEmission", 1)
  soft(I[48], "LightInfluence", 0)
  soft(I[48], "LockedToPart", true)
  soft(I[48], "Rate", 0)
  soft(I[48], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0), NumberSequenceKeypoint.new(0.5, 1.05, 0), NumberSequenceKeypoint.new(1, 0.42, 0)}))
  soft(I[48], "Speed", NumberRange.new(0, 0))
  I[48].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[48], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[48].Rate = 0
  I[48].Parent = I[47]
  I[49] = Instance.new("Beam"); I[49].Name = "L4"
  I[49]:SetAttribute("SimPath", "L4")
  soft(I[49], "Brightness", 5)
  soft(I[49], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[49], "Enabled", false)
  soft(I[49], "FaceCamera", true)
  soft(I[49], "LightEmission", 0.8)
  soft(I[49], "LightInfluence", 0)
  soft(I[49], "Segments", 24)
  I[49].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[49], "TextureLength", 9)
  soft(I[49], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[49], "TextureSpeed", 2)
  soft(I[49], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[49], "Width0", 0)
  soft(I[49], "Width1", 0)
  I[49].Parent = folder
  I[50] = Instance.new("Part"); I[50].Name = "N5"
  I[50]:SetAttribute("SimPath", "N5")
  soft(I[50], "CFrame", CFrame.new(1.2829, 2.583, -16.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[50], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[50], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[50], "Material", Enum.Material.Neon)
  soft(I[50], "Transparency", 1)
  soft(I[50], "Shape", Enum.PartType.Ball)
  I[50].Anchored = true; I[50].CanCollide = false; I[50].CanQuery = false; I[50].CanTouch = false; I[50].CastShadow = false
  I[50].Parent = folder
  I[51] = Instance.new("Attachment"); I[51].Name = "A"
  I[51]:SetAttribute("SimPath", "N5.A")
  soft(I[51], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[51].Parent = I[50]
  I[52] = Instance.new("ParticleEmitter"); I[52].Name = "Tw"
  I[52]:SetAttribute("SimPath", "N5.A.Tw")
  soft(I[52], "Brightness", 4)
  soft(I[52], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[52], "Enabled", true)
  soft(I[52], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[52], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[52], "FlipbookStartRandom", true)
  soft(I[52], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[52], "LightEmission", 1)
  soft(I[52], "LightInfluence", 0)
  soft(I[52], "LockedToPart", true)
  soft(I[52], "Rate", 0)
  soft(I[52], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0), NumberSequenceKeypoint.new(0.5, 1.05, 0), NumberSequenceKeypoint.new(1, 0.42, 0)}))
  soft(I[52], "Speed", NumberRange.new(0, 0))
  I[52].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[52], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[52].Rate = 0
  I[52].Parent = I[51]
  I[53] = Instance.new("Beam"); I[53].Name = "L5"
  I[53]:SetAttribute("SimPath", "L5")
  soft(I[53], "Brightness", 5)
  soft(I[53], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[53], "Enabled", false)
  soft(I[53], "FaceCamera", true)
  soft(I[53], "LightEmission", 0.8)
  soft(I[53], "LightInfluence", 0)
  soft(I[53], "Segments", 24)
  I[53].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[53], "TextureLength", 9)
  soft(I[53], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[53], "TextureSpeed", 2)
  soft(I[53], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[53], "Width0", 0)
  soft(I[53], "Width1", 0)
  I[53].Parent = folder
  I[54] = Instance.new("Part"); I[54].Name = "N6"
  I[54]:SetAttribute("SimPath", "N6")
  soft(I[54], "CFrame", CFrame.new(-0.099, 2.6307, -18.9714, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[54], "Size", Vector3.new(0.05, 0.05, 0.05))
  soft(I[54], "Color", Color3.new(0.5, 0.75, 1))
  soft(I[54], "Material", Enum.Material.Neon)
  soft(I[54], "Transparency", 1)
  soft(I[54], "Shape", Enum.PartType.Ball)
  I[54].Anchored = true; I[54].CanCollide = false; I[54].CanQuery = false; I[54].CanTouch = false; I[54].CastShadow = false
  I[54].Parent = folder
  I[55] = Instance.new("Attachment"); I[55].Name = "A"
  I[55]:SetAttribute("SimPath", "N6.A")
  soft(I[55], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[55].Parent = I[54]
  I[56] = Instance.new("ParticleEmitter"); I[56].Name = "Tw"
  I[56]:SetAttribute("SimPath", "N6.A.Tw")
  soft(I[56], "Brightness", 4)
  soft(I[56], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[56], "Enabled", true)
  soft(I[56], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[56], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[56], "FlipbookStartRandom", true)
  soft(I[56], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[56], "LightEmission", 1)
  soft(I[56], "LightInfluence", 0)
  soft(I[56], "LockedToPart", true)
  soft(I[56], "Rate", 0)
  soft(I[56], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.42, 0), NumberSequenceKeypoint.new(0.5, 1.05, 0), NumberSequenceKeypoint.new(1, 0.42, 0)}))
  soft(I[56], "Speed", NumberRange.new(0, 0))
  I[56].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[56], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.5, 0, 0), NumberSequenceKeypoint.new(1, 0.6, 0)}))
  I[56].Rate = 0
  I[56].Parent = I[55]
  I[57] = Instance.new("Beam"); I[57].Name = "L6"
  I[57]:SetAttribute("SimPath", "L6")
  soft(I[57], "Brightness", 5)
  soft(I[57], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[57], "Enabled", false)
  soft(I[57], "FaceCamera", true)
  soft(I[57], "LightEmission", 0.8)
  soft(I[57], "LightInfluence", 0)
  soft(I[57], "Segments", 24)
  I[57].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[57], "TextureLength", 9)
  soft(I[57], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[57], "TextureSpeed", 2)
  soft(I[57], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[57], "Width0", 0)
  soft(I[57], "Width1", 0)
  I[57].Parent = folder
  I[58] = Instance.new("Part"); I[58].Name = "Core"
  I[58]:SetAttribute("SimPath", "Core")
  soft(I[58], "CFrame", CFrame.new(0, 5, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[58], "Size", Vector3.new(0.1, 0.1, 0.1))
  soft(I[58], "Color", Color3.new(0.01, 0, 0.03))
  soft(I[58], "Material", Enum.Material.SmoothPlastic)
  soft(I[58], "Transparency", 1)
  soft(I[58], "Shape", Enum.PartType.Ball)
  I[58].Anchored = true; I[58].CanCollide = false; I[58].CanQuery = false; I[58].CanTouch = false; I[58].CastShadow = false
  I[58].Parent = folder
  I[59] = Instance.new("Attachment"); I[59].Name = "A"
  I[59]:SetAttribute("SimPath", "Core.A")
  soft(I[59], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[59].Parent = I[58]
  I[60] = Instance.new("ParticleEmitter"); I[60].Name = "Rim"
  I[60]:SetAttribute("SimPath", "Core.A.Rim")
  soft(I[60], "Brightness", 3)
  soft(I[60], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[60], "Enabled", true)
  soft(I[60], "Lifetime", NumberRange.new(0.21, 0.21))
  soft(I[60], "LightEmission", 1)
  soft(I[60], "LightInfluence", 0)
  soft(I[60], "LockedToPart", true)
  soft(I[60], "Rate", 0)
  soft(I[60], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.95, 0), NumberSequenceKeypoint.new(1, 1.65, 0)}))
  soft(I[60], "Speed", NumberRange.new(0, 0))
  I[60].Texture = tex(assets, "sim:glow_soft")
  soft(I[60], "ZOffset", -1)
  I[60].Rate = 0
  I[60].Parent = I[59]
  I[61] = Instance.new("ParticleEmitter"); I[61].Name = "Edge"
  I[61]:SetAttribute("SimPath", "Core.A.Edge")
  soft(I[61], "Brightness", 5)
  soft(I[61], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[61], "Enabled", true)
  soft(I[61], "Lifetime", NumberRange.new(0.3, 0.3))
  soft(I[61], "LightEmission", 1)
  soft(I[61], "LightInfluence", 0)
  soft(I[61], "LockedToPart", true)
  soft(I[61], "Rate", 0)
  soft(I[61], "RotSpeed", NumberRange.new(200, 280))
  soft(I[61], "Rotation", NumberRange.new(0, 360))
  soft(I[61], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.125, 0), NumberSequenceKeypoint.new(1, 0.975, 0)}))
  soft(I[61], "Speed", NumberRange.new(0, 0))
  I[61].Texture = tex(assets, "sim:sigil_outer")
  soft(I[61], "ZOffset", 1)
  I[61].Rate = 0
  I[61].Parent = I[59]
  I[62] = Instance.new("Part"); I[62].Name = "Pull"
  I[62]:SetAttribute("SimPath", "Pull")
  soft(I[62], "CFrame", CFrame.new(0, 5, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[62], "Size", Vector3.new(9, 9, 9))
  soft(I[62], "Transparency", 1)
  soft(I[62], "Shape", Enum.PartType.Ball)
  I[62].Anchored = true; I[62].CanCollide = false; I[62].CanQuery = false; I[62].CanTouch = false; I[62].CastShadow = false
  I[62].Parent = folder
  I[63] = Instance.new("ParticleEmitter"); I[63].Name = "Pull"
  I[63]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[63], "Brightness", 6)
  soft(I[63], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[63], "Enabled", true)
  soft(I[63], "Lifetime", NumberRange.new(0.33, 0.51))
  soft(I[63], "LightEmission", 1)
  soft(I[63], "LightInfluence", 0)
  soft(I[63], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[63], "Rate", 0)
  soft(I[63], "Rotation", NumberRange.new(90, 90))
  soft(I[63], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[63], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[63], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[63], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.45, 0.15), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[63], "Speed", NumberRange.new(7.3041, 9.9601))
  I[63].Texture = tex(assets, "sim:spark_needle")
  I[63].Rate = 0
  I[63].Parent = I[62]
  I[64] = Instance.new("Part"); I[64].Name = "Muzzle"
  I[64]:SetAttribute("SimPath", "Muzzle")
  soft(I[64], "CFrame", CFrame.new(0, 5, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[64], "Size", Vector3.new(1, 1, 1))
  soft(I[64], "Transparency", 1)
  I[64].Anchored = true; I[64].CanCollide = false; I[64].CanQuery = false; I[64].CanTouch = false; I[64].CastShadow = false
  I[64].Parent = folder
  I[65] = Instance.new("Attachment"); I[65].Name = "A"
  I[65]:SetAttribute("SimPath", "Muzzle.A")
  soft(I[65], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[65].Parent = I[64]
  I[66] = Instance.new("ParticleEmitter"); I[66].Name = "Ball"
  I[66]:SetAttribute("SimPath", "Muzzle.A.Ball")
  soft(I[66], "Brightness", 2.2)
  soft(I[66], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[66], "Enabled", true)
  soft(I[66], "Lifetime", NumberRange.new(0.1, 0.1))
  soft(I[66], "LightEmission", 1)
  soft(I[66], "LightInfluence", 0)
  soft(I[66], "Rate", 0)
  soft(I[66], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.25, 0), NumberSequenceKeypoint.new(1, 2.75, 0)}))
  soft(I[66], "Speed", NumberRange.new(0, 0))
  I[66].Texture = tex(assets, "sim:glow_soft")
  soft(I[66], "ZOffset", 2)
  I[66].Rate = 0
  I[66].Parent = I[65]
  I[67] = Instance.new("ParticleEmitter"); I[67].Name = "Flare"
  I[67]:SetAttribute("SimPath", "Muzzle.A.Flare")
  soft(I[67], "Brightness", 3)
  soft(I[67], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[67], "Enabled", true)
  soft(I[67], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[67], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[67], "FlipbookStartRandom", true)
  soft(I[67], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[67], "LightEmission", 1)
  soft(I[67], "LightInfluence", 0)
  soft(I[67], "Rate", 0)
  soft(I[67], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(1, 4, 0)}))
  soft(I[67], "Speed", NumberRange.new(0, 0))
  I[67].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[67], "ZOffset", 3)
  I[67].Rate = 0
  I[67].Parent = I[65]
  I[68] = Instance.new("Part"); I[68].Name = "B0"
  I[68]:SetAttribute("SimPath", "B0")
  soft(I[68], "CFrame", CFrame.new(0, 5, -2, 0, 0, 1, 0, 1, 0, -1, 0, 0))
  soft(I[68], "Size", Vector3.new(1, 1, 1))
  soft(I[68], "Transparency", 1)
  I[68].Anchored = true; I[68].CanCollide = false; I[68].CanQuery = false; I[68].CanTouch = false; I[68].CastShadow = false
  I[68].Parent = folder
  I[69] = Instance.new("Attachment"); I[69].Name = "A"
  I[69]:SetAttribute("SimPath", "B0.A")
  soft(I[69], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[69].Parent = I[68]
  I[70] = Instance.new("Part"); I[70].Name = "B1"
  I[70]:SetAttribute("SimPath", "B1")
  soft(I[70], "CFrame", CFrame.new(0, 5, -2, 0, 0, 1, 0, 1, 0, -1, 0, 0))
  soft(I[70], "Size", Vector3.new(1, 1, 1))
  soft(I[70], "Transparency", 1)
  I[70].Anchored = true; I[70].CanCollide = false; I[70].CanQuery = false; I[70].CanTouch = false; I[70].CastShadow = false
  I[70].Parent = folder
  I[71] = Instance.new("Attachment"); I[71].Name = "A"
  I[71]:SetAttribute("SimPath", "B1.A")
  soft(I[71], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[71].Parent = I[70]
  I[72] = Instance.new("Beam"); I[72].Name = "BeamDark"
  I[72]:SetAttribute("SimPath", "BeamDark")
  soft(I[72], "Brightness", 3)
  soft(I[72], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.03, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.03, 0.14))}))
  soft(I[72], "Enabled", false)
  soft(I[72], "FaceCamera", true)
  soft(I[72], "LightInfluence", 0)
  soft(I[72], "Segments", 24)
  I[72].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[72], "TextureLength", 9)
  soft(I[72], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[72], "TextureSpeed", 6)
  soft(I[72], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[72], "Width0", 3.6)
  soft(I[72], "Width1", 6)
  soft(I[72], "ZOffset", -1)
  I[72].Parent = folder
  I[73] = Instance.new("Beam"); I[73].Name = "BeamOut"
  I[73]:SetAttribute("SimPath", "BeamOut")
  soft(I[73], "Brightness", 5)
  soft(I[73], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.3, 0.08, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[73], "Enabled", false)
  soft(I[73], "FaceCamera", true)
  soft(I[73], "LightEmission", 0.2)
  soft(I[73], "LightInfluence", 0)
  soft(I[73], "Segments", 24)
  I[73].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[73], "TextureLength", 9)
  soft(I[73], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[73], "TextureSpeed", 6)
  soft(I[73], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[73], "Width0", 3)
  soft(I[73], "Width1", 5)
  I[73].Parent = folder
  I[74] = Instance.new("Beam"); I[74].Name = "BeamMid"
  I[74]:SetAttribute("SimPath", "BeamMid")
  soft(I[74], "Brightness", 6)
  soft(I[74], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[74], "Enabled", false)
  soft(I[74], "FaceCamera", true)
  soft(I[74], "LightEmission", 0.4)
  soft(I[74], "LightInfluence", 0)
  soft(I[74], "Segments", 24)
  I[74].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[74], "TextureLength", 9)
  soft(I[74], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[74], "TextureSpeed", 6)
  soft(I[74], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[74], "Width0", 2.04)
  soft(I[74], "Width1", 3.4)
  soft(I[74], "ZOffset", 0.5)
  I[74].Parent = folder
  I[75] = Instance.new("Beam"); I[75].Name = "BeamCore"
  I[75]:SetAttribute("SimPath", "BeamCore")
  soft(I[75], "Brightness", 6)
  soft(I[75], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[75], "Enabled", false)
  soft(I[75], "FaceCamera", true)
  soft(I[75], "LightEmission", 1)
  soft(I[75], "LightInfluence", 0)
  soft(I[75], "Segments", 24)
  I[75].Texture = tex(assets, "sim:beam_energy__vt")
  soft(I[75], "TextureLength", 9)
  soft(I[75], "TextureMode", Enum.TextureMode.Wrap)
  soft(I[75], "TextureSpeed", 6)
  soft(I[75], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.05, 0), NumberSequenceKeypoint.new(0.92, 0.05, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[75], "Width0", 0.78)
  soft(I[75], "Width1", 1.3)
  soft(I[75], "ZOffset", 1)
  I[75].Parent = folder
  I[76] = Instance.new("Part"); I[76].Name = "Coil0"
  I[76]:SetAttribute("SimPath", "Coil0")
  soft(I[76], "CFrame", CFrame.new(0.6, 5, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[76], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[76], "Transparency", 1)
  I[76].Anchored = true; I[76].CanCollide = false; I[76].CanQuery = false; I[76].CanTouch = false; I[76].CastShadow = false
  I[76].Parent = folder
  I[77] = Instance.new("Attachment"); I[77].Name = "T0"
  I[77]:SetAttribute("SimPath", "Coil0.T0")
  soft(I[77], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[77].Parent = I[76]
  I[78] = Instance.new("Attachment"); I[78].Name = "T1"
  I[78]:SetAttribute("SimPath", "Coil0.T1")
  soft(I[78], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[78].Parent = I[76]
  I[79] = Instance.new("Trail"); I[79].Name = "Trail"
  I[79]:SetAttribute("SimPath", "Coil0.Trail")
  soft(I[79], "Brightness", 5)
  soft(I[79], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[79], "Enabled", true)
  soft(I[79], "FaceCamera", true)
  soft(I[79], "Lifetime", 0.319)
  soft(I[79], "LightEmission", 0.4)
  soft(I[79], "LightInfluence", 0)
  soft(I[79], "MinLength", 0.05)
  I[79].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[79], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[79], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[79].Parent = I[76]
  I[80] = Instance.new("Part"); I[80].Name = "Coil1"
  I[80]:SetAttribute("SimPath", "Coil1")
  soft(I[80], "CFrame", CFrame.new(-0.6, 5, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[80], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[80], "Transparency", 1)
  I[80].Anchored = true; I[80].CanCollide = false; I[80].CanQuery = false; I[80].CanTouch = false; I[80].CastShadow = false
  I[80].Parent = folder
  I[81] = Instance.new("Attachment"); I[81].Name = "T0"
  I[81]:SetAttribute("SimPath", "Coil1.T0")
  soft(I[81], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[81].Parent = I[80]
  I[82] = Instance.new("Attachment"); I[82].Name = "T1"
  I[82]:SetAttribute("SimPath", "Coil1.T1")
  soft(I[82], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[82].Parent = I[80]
  I[83] = Instance.new("Trail"); I[83].Name = "Trail"
  I[83]:SetAttribute("SimPath", "Coil1.Trail")
  soft(I[83], "Brightness", 5)
  soft(I[83], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[83], "Enabled", true)
  soft(I[83], "FaceCamera", true)
  soft(I[83], "Lifetime", 0.319)
  soft(I[83], "LightEmission", 0.4)
  soft(I[83], "LightInfluence", 0)
  soft(I[83], "MinLength", 0.05)
  I[83].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[83], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[83], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[83].Parent = I[80]
  I[84] = Instance.new("Part"); I[84].Name = "Coil2"
  I[84]:SetAttribute("SimPath", "Coil2")
  soft(I[84], "CFrame", CFrame.new(0.6, 5, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[84], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[84], "Transparency", 1)
  I[84].Anchored = true; I[84].CanCollide = false; I[84].CanQuery = false; I[84].CanTouch = false; I[84].CastShadow = false
  I[84].Parent = folder
  I[85] = Instance.new("Attachment"); I[85].Name = "T0"
  I[85]:SetAttribute("SimPath", "Coil2.T0")
  soft(I[85], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[85].Parent = I[84]
  I[86] = Instance.new("Attachment"); I[86].Name = "T1"
  I[86]:SetAttribute("SimPath", "Coil2.T1")
  soft(I[86], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[86].Parent = I[84]
  I[87] = Instance.new("Trail"); I[87].Name = "Trail"
  I[87]:SetAttribute("SimPath", "Coil2.Trail")
  soft(I[87], "Brightness", 5)
  soft(I[87], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[87], "Enabled", true)
  soft(I[87], "FaceCamera", true)
  soft(I[87], "Lifetime", 0.319)
  soft(I[87], "LightEmission", 0.4)
  soft(I[87], "LightInfluence", 0)
  soft(I[87], "MinLength", 0.05)
  I[87].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[87], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[87], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[87].Parent = I[84]
  I[88] = Instance.new("Part"); I[88].Name = "Coil3"
  I[88]:SetAttribute("SimPath", "Coil3")
  soft(I[88], "CFrame", CFrame.new(-0.6, 5, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[88], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[88], "Transparency", 1)
  I[88].Anchored = true; I[88].CanCollide = false; I[88].CanQuery = false; I[88].CanTouch = false; I[88].CastShadow = false
  I[88].Parent = folder
  I[89] = Instance.new("Attachment"); I[89].Name = "T0"
  I[89]:SetAttribute("SimPath", "Coil3.T0")
  soft(I[89], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[89].Parent = I[88]
  I[90] = Instance.new("Attachment"); I[90].Name = "T1"
  I[90]:SetAttribute("SimPath", "Coil3.T1")
  soft(I[90], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[90].Parent = I[88]
  I[91] = Instance.new("Trail"); I[91].Name = "Trail"
  I[91]:SetAttribute("SimPath", "Coil3.Trail")
  soft(I[91], "Brightness", 5)
  soft(I[91], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[91], "Enabled", true)
  soft(I[91], "FaceCamera", true)
  soft(I[91], "Lifetime", 0.319)
  soft(I[91], "LightEmission", 0.4)
  soft(I[91], "LightInfluence", 0)
  soft(I[91], "MinLength", 0.05)
  I[91].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[91], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[91], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[91].Parent = I[88]
  I[92] = Instance.new("Part"); I[92].Name = "Hit"
  I[92]:SetAttribute("SimPath", "Hit")
  soft(I[92], "CFrame", CFrame.new(0, 3, -20, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[92], "Size", Vector3.new(1.9, 1.9, 1.9))
  soft(I[92], "Transparency", 1)
  soft(I[92], "Shape", Enum.PartType.Ball)
  I[92].Anchored = true; I[92].CanCollide = false; I[92].CanQuery = false; I[92].CanTouch = false; I[92].CastShadow = false
  I[92].Parent = folder
  I[93] = Instance.new("Attachment"); I[93].Name = "A"
  I[93]:SetAttribute("SimPath", "Hit.A")
  soft(I[93], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[93].Parent = I[92]
  I[94] = Instance.new("ParticleEmitter"); I[94].Name = "Flash"
  I[94]:SetAttribute("SimPath", "Hit.A.Flash")
  soft(I[94], "Brightness", 5)
  soft(I[94], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[94], "Enabled", true)
  soft(I[94], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[94], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[94], "FlipbookStartRandom", true)
  soft(I[94], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[94], "LightEmission", 1)
  soft(I[94], "LightInfluence", 0)
  soft(I[94], "Rate", 0)
  soft(I[94], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.75, 0), NumberSequenceKeypoint.new(1, 7.125, 0)}))
  soft(I[94], "Speed", NumberRange.new(0, 0))
  I[94].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[94], "ZOffset", 4)
  I[94].Rate = 0
  I[94].Parent = I[93]
  I[95] = Instance.new("ParticleEmitter"); I[95].Name = "Burst"
  I[95]:SetAttribute("SimPath", "Hit.A.Burst")
  soft(I[95], "Brightness", 9)
  soft(I[95], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.6, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[95], "Enabled", true)
  soft(I[95], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[95], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[95], "FlipbookBlendFrames", false)
  soft(I[95], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[95], "LightInfluence", 0)
  soft(I[95], "Rate", 0)
  soft(I[95], "Rotation", NumberRange.new(0, 360))
  soft(I[95], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.23, 0), NumberSequenceKeypoint.new(1, 6.27, 0)}))
  soft(I[95], "Speed", NumberRange.new(0, 0))
  I[95].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[95], "ZOffset", 2)
  I[95].Rate = 0
  I[95].Parent = I[93]
  I[96] = Instance.new("ParticleEmitter"); I[96].Name = "Dark"
  I[96]:SetAttribute("SimPath", "Hit.A.Dark")
  soft(I[96], "Brightness", 3)
  soft(I[96], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.03, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.03, 0.14))}))
  soft(I[96], "Enabled", true)
  soft(I[96], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[96], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[96], "FlipbookBlendFrames", false)
  soft(I[96], "Lifetime", NumberRange.new(0.54, 0.54))
  soft(I[96], "LightInfluence", 0)
  soft(I[96], "Rate", 0)
  soft(I[96], "Rotation", NumberRange.new(0, 360))
  soft(I[96], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.99, 0), NumberSequenceKeypoint.new(1, 7.6, 0)}))
  soft(I[96], "Speed", NumberRange.new(0, 0))
  I[96].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[96], "ZOffset", 1)
  I[96].Rate = 0
  I[96].Parent = I[93]
  I[97] = Instance.new("ParticleEmitter"); I[97].Name = "Bits"
  I[97]:SetAttribute("SimPath", "Hit.Bits")
  soft(I[97], "Acceleration", Vector3.new(0, -7.318, 0))
  soft(I[97], "Brightness", 5)
  soft(I[97], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[97], "Drag", 2.213)
  soft(I[97], "Enabled", true)
  soft(I[97], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[97], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[97], "FlipbookStartRandom", true)
  soft(I[97], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[97], "LightEmission", 0.6)
  soft(I[97], "LightInfluence", 0)
  soft(I[97], "Rate", 0)
  soft(I[97], "RotSpeed", NumberRange.new(-173.3333, 173.3333))
  soft(I[97], "Rotation", NumberRange.new(0, 360))
  soft(I[97], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[97], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.045, 0.285), NumberSequenceKeypoint.new(0.6, 0.76, 0.19), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[97], "Speed", NumberRange.new(12.6162, 28.0359))
  I[97].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[97], "ZOffset", 3)
  I[97].Rate = 0
  I[97].Parent = I[92]
  I[98] = Instance.new("ParticleEmitter"); I[98].Name = "Streaks"
  I[98]:SetAttribute("SimPath", "Hit.Streaks")
  soft(I[98], "Brightness", 5)
  soft(I[98], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[98], "Drag", 2.951)
  soft(I[98], "Enabled", true)
  soft(I[98], "Lifetime", NumberRange.new(0.24, 0.48))
  soft(I[98], "LightEmission", 1)
  soft(I[98], "LightInfluence", 0)
  soft(I[98], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[98], "Rate", 0)
  soft(I[98], "Rotation", NumberRange.new(90, 90))
  soft(I[98], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[98], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.95, 0.285), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[98], "Speed", NumberRange.new(33.6431, 58.8755))
  soft(I[98], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(1, 1.4, 0)}))
  I[98].Texture = tex(assets, "sim:spark_needle")
  I[98].Rate = 0
  I[98].Parent = I[92]
  I[99] = Instance.new("ParticleEmitter"); I[99].Name = "Puffs"
  I[99]:SetAttribute("SimPath", "Hit.Puffs")
  soft(I[99], "Brightness", 4)
  soft(I[99], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.8, 0.78, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.42, 0.36, 0.75))}))
  soft(I[99], "Drag", 2.951)
  soft(I[99], "Enabled", true)
  soft(I[99], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[99], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[99], "FlipbookBlendFrames", false)
  soft(I[99], "Lifetime", NumberRange.new(0.525, 0.9))
  soft(I[99], "LightInfluence", 0.1)
  soft(I[99], "Rate", 0)
  soft(I[99], "Rotation", NumberRange.new(0, 360))
  soft(I[99], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[99], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[99], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.76, 0), NumberSequenceKeypoint.new(1, 2.09, 0)}))
  soft(I[99], "Speed", NumberRange.new(9.8126, 16.8216))
  I[99].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[99], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(0.6, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[99].Rate = 0
  I[99].Parent = I[92]
  I[100] = Instance.new("Part"); I[100].Name = "Grind"
  I[100]:SetAttribute("SimPath", "Grind")
  soft(I[100], "CFrame", CFrame.new(0, 3, -20, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[100], "Size", Vector3.new(2, 2, 2))
  soft(I[100], "Transparency", 1)
  soft(I[100], "Shape", Enum.PartType.Ball)
  I[100].Anchored = true; I[100].CanCollide = false; I[100].CanQuery = false; I[100].CanTouch = false; I[100].CastShadow = false
  I[100].Parent = folder
  I[101] = Instance.new("Attachment"); I[101].Name = "A"
  I[101]:SetAttribute("SimPath", "Grind.A")
  soft(I[101], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[101].Parent = I[100]
  I[102] = Instance.new("ParticleEmitter"); I[102].Name = "Burst"
  I[102]:SetAttribute("SimPath", "Grind.A.Burst")
  soft(I[102], "Brightness", 9)
  soft(I[102], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[102], "Enabled", true)
  soft(I[102], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[102], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[102], "FlipbookBlendFrames", false)
  soft(I[102], "Lifetime", NumberRange.new(0.36, 0.36))
  soft(I[102], "LightInfluence", 0)
  soft(I[102], "Rate", 0)
  soft(I[102], "Rotation", NumberRange.new(0, 360))
  soft(I[102], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(1, 5, 0)}))
  soft(I[102], "Speed", NumberRange.new(0, 0))
  I[102].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[102], "ZOffset", 2)
  I[102].Rate = 0
  I[102].Parent = I[101]
  I[103] = Instance.new("ParticleEmitter"); I[103].Name = "Spray"
  I[103]:SetAttribute("SimPath", "Grind.Spray")
  soft(I[103], "Brightness", 5)
  soft(I[103], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[103], "Drag", 2.213)
  soft(I[103], "Enabled", true)
  soft(I[103], "Lifetime", NumberRange.new(0.3, 0.6))
  soft(I[103], "LightEmission", 1)
  soft(I[103], "LightInfluence", 0)
  soft(I[103], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[103], "Rate", 0)
  soft(I[103], "Rotation", NumberRange.new(90, 90))
  soft(I[103], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[103], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[103], "Speed", NumberRange.new(17.7069, 35.4138))
  soft(I[103], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[103].Texture = tex(assets, "sim:spark_needle")
  I[103].Rate = 0
  I[103].Parent = I[100]
  I[104] = meshPart(assets, "sim:crater_rim"); I[104].Name = "Crater"
  I[104]:SetAttribute("SimPath", "Crater")
  soft(I[104], "CFrame", CFrame.new(0.0383, 0, -19.9755, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387))
  soft(I[104], "Size", Vector3.new(5.5738, 0.05, 5.7905))
  soft(I[104], "Color", Color3.new(1, 1, 1))
  soft(I[104], "Material", Enum.Material.SmoothPlastic)
  soft(I[104], "Transparency", 1)
  pcall(function() I[104].DoubleSided = true end)
  I[104].Anchored = true; I[104].CanCollide = false; I[104].CanQuery = false; I[104].CanTouch = false; I[104].CastShadow = false
  I[104].Parent = folder
  I[105] = Instance.new("SurfaceAppearance"); I[105].Name = "Look"
  I[105]:SetAttribute("SimPath", "Crater.Look")
  soft(I[105], "Color", Color3.new(0.48, 0.44, 0.72))
  I[105].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[105], tex(assets, "sim:stone_cel__em"))
  soft(I[105], "EmissiveStrength", 0.3)
  soft(I[105], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[105].Parent = I[104]
  I[106] = meshPart(assets, "sim:rock_0"); I[106].Name = "Chunk0"
  I[106]:SetAttribute("SimPath", "Chunk0")
  soft(I[106], "CFrame", CFrame.new(0.2901, 1.4771, -19.4691, 0.8833, 0, -0.4689, 0.468, -0.0634, 0.8815, -0.0297, -0.998, -0.056))
  soft(I[106], "Size", Vector3.new(1.4626, 1.1569, 1.3718))
  soft(I[106], "Color", Color3.new(1, 1, 1))
  soft(I[106], "Material", Enum.Material.SmoothPlastic)
  soft(I[106], "Transparency", 1)
  pcall(function() I[106].DoubleSided = true end)
  I[106].Anchored = true; I[106].CanCollide = false; I[106].CanQuery = false; I[106].CanTouch = false; I[106].CastShadow = false
  I[106].Parent = folder
  I[107] = Instance.new("SurfaceAppearance"); I[107].Name = "Look"
  I[107]:SetAttribute("SimPath", "Chunk0.Look")
  soft(I[107], "Color", Color3.new(0.4115, 0.4252, 0.7818))
  I[107].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[107], tex(assets, "sim:stone_cel__em"))
  soft(I[107], "EmissiveStrength", 0.25)
  soft(I[107], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[107].Parent = I[106]
  I[108] = meshPart(assets, "sim:rock_1"); I[108].Name = "Chunk1"
  I[108]:SetAttribute("SimPath", "Chunk1")
  soft(I[108], "CFrame", CFrame.new(-0.2646, 1.5498, -19.6811, 0.2919, 0, -0.9564, -0.8063, 0.5379, -0.2461, 0.5145, 0.843, 0.157))
  soft(I[108], "Size", Vector3.new(1.2594, 0.6104, 0.7715))
  soft(I[108], "Color", Color3.new(1, 1, 1))
  soft(I[108], "Material", Enum.Material.SmoothPlastic)
  soft(I[108], "Transparency", 1)
  pcall(function() I[108].DoubleSided = true end)
  I[108].Anchored = true; I[108].CanCollide = false; I[108].CanQuery = false; I[108].CanTouch = false; I[108].CastShadow = false
  I[108].Parent = folder
  I[109] = Instance.new("SurfaceAppearance"); I[109].Name = "Look"
  I[109]:SetAttribute("SimPath", "Chunk1.Look")
  soft(I[109], "Color", Color3.new(0.4247, 0.4419, 0.6348))
  I[109].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[109], tex(assets, "sim:stone_cel__em"))
  soft(I[109], "EmissiveStrength", 0.25)
  soft(I[109], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[109].Parent = I[108]
  I[110] = meshPart(assets, "sim:rock_2"); I[110].Name = "Chunk2"
  I[110]:SetAttribute("SimPath", "Chunk2")
  soft(I[110], "CFrame", CFrame.new(0.2134, 1.1229, -19.4708, 0.978, 0, -0.2085, 0.1942, -0.3644, 0.9108, -0.076, -0.9313, -0.3564))
  soft(I[110], "Size", Vector3.new(1.0484, 1.3468, 1.4816))
  soft(I[110], "Color", Color3.new(1, 1, 1))
  soft(I[110], "Material", Enum.Material.SmoothPlastic)
  soft(I[110], "Transparency", 1)
  pcall(function() I[110].DoubleSided = true end)
  I[110].Anchored = true; I[110].CanCollide = false; I[110].CanQuery = false; I[110].CanTouch = false; I[110].CastShadow = false
  I[110].Parent = folder
  I[111] = Instance.new("SurfaceAppearance"); I[111].Name = "Look"
  I[111]:SetAttribute("SimPath", "Chunk2.Look")
  soft(I[111], "Color", Color3.new(0.5152, 0.4069, 0.677))
  I[111].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[111], tex(assets, "sim:stone_cel__em"))
  soft(I[111], "EmissiveStrength", 0.25)
  soft(I[111], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[111].Parent = I[110]
  I[112] = meshPart(assets, "sim:rock_3"); I[112].Name = "Chunk3"
  I[112]:SetAttribute("SimPath", "Chunk3")
  soft(I[112], "CFrame", CFrame.new(0.3822, 1.2884, -20.221, -0.281, 0, -0.9597, -0.113, -0.993, 0.0331, -0.953, 0.1177, 0.279))
  soft(I[112], "Size", Vector3.new(1.5216, 0.5167, 1.3878))
  soft(I[112], "Color", Color3.new(1, 1, 1))
  soft(I[112], "Material", Enum.Material.SmoothPlastic)
  soft(I[112], "Transparency", 1)
  pcall(function() I[112].DoubleSided = true end)
  I[112].Anchored = true; I[112].CanCollide = false; I[112].CanQuery = false; I[112].CanTouch = false; I[112].CastShadow = false
  I[112].Parent = folder
  I[113] = Instance.new("SurfaceAppearance"); I[113].Name = "Look"
  I[113]:SetAttribute("SimPath", "Chunk3.Look")
  soft(I[113], "Color", Color3.new(0.4148, 0.4813, 0.6161))
  I[113].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[113], tex(assets, "sim:stone_cel__em"))
  soft(I[113], "EmissiveStrength", 0.25)
  soft(I[113], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[113].Parent = I[112]
  I[114] = meshPart(assets, "sim:rock_4"); I[114].Name = "Chunk4"
  I[114]:SetAttribute("SimPath", "Chunk4")
  soft(I[114], "CFrame", CFrame.new(0.5462, 1.1179, -19.6931, 0.9344, 0, -0.3562, 0.1523, 0.9039, 0.3997, 0.3219, -0.4277, 0.8446))
  soft(I[114], "Size", Vector3.new(0.8883, 0.7666, 0.7313))
  soft(I[114], "Color", Color3.new(1, 1, 1))
  soft(I[114], "Material", Enum.Material.SmoothPlastic)
  soft(I[114], "Transparency", 1)
  pcall(function() I[114].DoubleSided = true end)
  I[114].Anchored = true; I[114].CanCollide = false; I[114].CanQuery = false; I[114].CanTouch = false; I[114].CastShadow = false
  I[114].Parent = folder
  I[115] = Instance.new("SurfaceAppearance"); I[115].Name = "Look"
  I[115]:SetAttribute("SimPath", "Chunk4.Look")
  soft(I[115], "Color", Color3.new(0.4493, 0.413, 0.7064))
  I[115].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[115], tex(assets, "sim:stone_cel__em"))
  soft(I[115], "EmissiveStrength", 0.25)
  soft(I[115], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[115].Parent = I[114]
  I[116] = meshPart(assets, "sim:rock_0"); I[116].Name = "Chunk5"
  I[116]:SetAttribute("SimPath", "Chunk5")
  soft(I[116], "CFrame", CFrame.new(0.133, 1.5509, -20.192, -0.96, 0, -0.2799, 0.1283, 0.8887, -0.4402, 0.2487, -0.4585, -0.8532))
  soft(I[116], "Size", Vector3.new(1.2083, 0.9557, 1.1333))
  soft(I[116], "Color", Color3.new(1, 1, 1))
  soft(I[116], "Material", Enum.Material.SmoothPlastic)
  soft(I[116], "Transparency", 1)
  pcall(function() I[116].DoubleSided = true end)
  I[116].Anchored = true; I[116].CanCollide = false; I[116].CanQuery = false; I[116].CanTouch = false; I[116].CastShadow = false
  I[116].Parent = folder
  I[117] = Instance.new("SurfaceAppearance"); I[117].Name = "Look"
  I[117]:SetAttribute("SimPath", "Chunk5.Look")
  soft(I[117], "Color", Color3.new(0.4455, 0.4088, 0.6439))
  I[117].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[117], tex(assets, "sim:stone_cel__em"))
  soft(I[117], "EmissiveStrength", 0.25)
  soft(I[117], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[117].Parent = I[116]
  I[118] = meshPart(assets, "sim:rock_1"); I[118].Name = "Chunk6"
  I[118]:SetAttribute("SimPath", "Chunk6")
  soft(I[118], "CFrame", CFrame.new(-0.3152, 1.3564, -19.6084, -0.8816, 0, 0.472, 0.1298, -0.9615, 0.2424, 0.4539, 0.275, 0.8476))
  soft(I[118], "Size", Vector3.new(1.4552, 0.7053, 0.8914))
  soft(I[118], "Color", Color3.new(1, 1, 1))
  soft(I[118], "Material", Enum.Material.SmoothPlastic)
  soft(I[118], "Transparency", 1)
  pcall(function() I[118].DoubleSided = true end)
  I[118].Anchored = true; I[118].CanCollide = false; I[118].CanQuery = false; I[118].CanTouch = false; I[118].CastShadow = false
  I[118].Parent = folder
  I[119] = Instance.new("SurfaceAppearance"); I[119].Name = "Look"
  I[119]:SetAttribute("SimPath", "Chunk6.Look")
  soft(I[119], "Color", Color3.new(0.4147, 0.4748, 0.6179))
  I[119].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[119], tex(assets, "sim:stone_cel__em"))
  soft(I[119], "EmissiveStrength", 0.25)
  soft(I[119], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[119].Parent = I[118]
  I[120] = meshPart(assets, "sim:rock_2"); I[120].Name = "Chunk7"
  I[120]:SetAttribute("SimPath", "Chunk7")
  soft(I[120], "CFrame", CFrame.new(-0.4209, 1.5068, -20.2462, 1, 0, -0.0044, -0.0013, -0.957, -0.2901, -0.0042, 0.2901, -0.957))
  soft(I[120], "Size", Vector3.new(0.9771, 1.2552, 1.3808))
  soft(I[120], "Color", Color3.new(1, 1, 1))
  soft(I[120], "Material", Enum.Material.SmoothPlastic)
  soft(I[120], "Transparency", 1)
  pcall(function() I[120].DoubleSided = true end)
  I[120].Anchored = true; I[120].CanCollide = false; I[120].CanQuery = false; I[120].CanTouch = false; I[120].CastShadow = false
  I[120].Parent = folder
  I[121] = Instance.new("SurfaceAppearance"); I[121].Name = "Look"
  I[121]:SetAttribute("SimPath", "Chunk7.Look")
  soft(I[121], "Color", Color3.new(0.5103, 0.4814, 0.6936))
  I[121].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[121], tex(assets, "sim:stone_cel__em"))
  soft(I[121], "EmissiveStrength", 0.25)
  soft(I[121], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[121].Parent = I[120]
  I[122] = meshPart(assets, "sim:rock_3"); I[122].Name = "Chunk8"
  I[122]:SetAttribute("SimPath", "Chunk8")
  soft(I[122], "CFrame", CFrame.new(0.1524, 1.2996, -20.1938, -0.1397, 0, 0.9902, 0.526, 0.8472, 0.0742, -0.8389, 0.5312, -0.1184))
  soft(I[122], "Size", Vector3.new(2.2764, 0.773, 2.0763))
  soft(I[122], "Color", Color3.new(1, 1, 1))
  soft(I[122], "Material", Enum.Material.SmoothPlastic)
  soft(I[122], "Transparency", 1)
  pcall(function() I[122].DoubleSided = true end)
  I[122].Anchored = true; I[122].CanCollide = false; I[122].CanQuery = false; I[122].CanTouch = false; I[122].CastShadow = false
  I[122].Parent = folder
  I[123] = Instance.new("SurfaceAppearance"); I[123].Name = "Look"
  I[123]:SetAttribute("SimPath", "Chunk8.Look")
  soft(I[123], "Color", Color3.new(0.5018, 0.4694, 0.677))
  I[123].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[123], tex(assets, "sim:stone_cel__em"))
  soft(I[123], "EmissiveStrength", 0.25)
  soft(I[123], "EmissiveTint", Color3.new(0.4, 0.5, 1))
  I[123].Parent = I[122]
  I[124] = Instance.new("Part"); I[124].Name = "Ring"
  I[124]:SetAttribute("SimPath", "Ring")
  soft(I[124], "CFrame", CFrame.new(0, 0.3, -20, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[124], "Size", Vector3.new(1, 0.1, 1))
  soft(I[124], "Transparency", 1)
  I[124].Anchored = true; I[124].CanCollide = false; I[124].CanQuery = false; I[124].CanTouch = false; I[124].CastShadow = false
  I[124].Parent = folder
  I[125] = Instance.new("Attachment"); I[125].Name = "A"
  I[125]:SetAttribute("SimPath", "Ring.A")
  soft(I[125], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[125].Parent = I[124]
  I[126] = Instance.new("ParticleEmitter"); I[126].Name = "Ring"
  I[126]:SetAttribute("SimPath", "Ring.A.Ring")
  soft(I[126], "Brightness", 7)
  soft(I[126], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[126], "Enabled", true)
  soft(I[126], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[126], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[126], "FlipbookBlendFrames", false)
  soft(I[126], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[126], "LightEmission", 0.5)
  soft(I[126], "LightInfluence", 0)
  soft(I[126], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[126], "Rate", 0)
  soft(I[126], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[126], "Speed", NumberRange.new(0.0074, 0.0074))
  I[126].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[126], "ZOffset", 0.3)
  I[126].Rate = 0
  I[126].Parent = I[125]
  I[127] = Instance.new("ParticleEmitter"); I[127].Name = "Ring2"
  I[127]:SetAttribute("SimPath", "Ring.A.Ring2")
  soft(I[127], "Brightness", 7)
  soft(I[127], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[127], "Enabled", true)
  soft(I[127], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[127], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[127], "FlipbookBlendFrames", false)
  soft(I[127], "Lifetime", NumberRange.new(0.8775, 0.8775))
  soft(I[127], "LightEmission", 0.2)
  soft(I[127], "LightInfluence", 0)
  soft(I[127], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[127], "Rate", 0)
  soft(I[127], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 8.4, 0)}))
  soft(I[127], "Speed", NumberRange.new(0.0074, 0.0074))
  I[127].Texture = tex(assets, "sim:ring_cel_4x4")
  soft(I[127], "ZOffset", 0.2)
  I[127].Rate = 0
  I[127].Parent = I[125]
  I[128] = meshPart(assets, "sim:dome"); I[128].Name = "Dome"
  I[128]:SetAttribute("SimPath", "Dome")
  soft(I[128], "CFrame", CFrame.new(0, 0.1, -20, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[128], "Size", Vector3.new(2, 1, 2))
  soft(I[128], "Color", Color3.new(1, 1, 1))
  soft(I[128], "Material", Enum.Material.SmoothPlastic)
  soft(I[128], "Transparency", 1)
  pcall(function() I[128].DoubleSided = true end)
  I[128].Anchored = true; I[128].CanCollide = false; I[128].CanQuery = false; I[128].CanTouch = false; I[128].CastShadow = false
  I[128].Parent = folder
  I[129] = Instance.new("SurfaceAppearance"); I[129].Name = "Look"
  I[129]:SetAttribute("SimPath", "Dome.Look")
  soft(I[129], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[129], "Color", Color3.new(0.28, 0.52, 1))
  I[129].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[129], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[129], "EmissiveStrength", 3)
  soft(I[129], "EmissiveTint", Color3.new(0.7, 0.8, 1))
  I[129].Parent = I[128]
  I[130] = meshPart(assets, "sim:dome"); I[130].Name = "DomeShell"
  I[130]:SetAttribute("SimPath", "DomeShell")
  soft(I[130], "CFrame", CFrame.new(0, 0.1, -20, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[130], "Size", Vector3.new(2, 1, 2))
  soft(I[130], "Color", Color3.new(0.12, 0.2, 0.7))
  soft(I[130], "Material", Enum.Material.Neon)
  soft(I[130], "Transparency", 1)
  pcall(function() I[130].DoubleSided = true end)
  I[130].Anchored = true; I[130].CanCollide = false; I[130].CanQuery = false; I[130].CanTouch = false; I[130].CastShadow = false
  I[130].Parent = folder
  I[131] = Instance.new("Part"); I[131].Name = "Burn"
  I[131]:SetAttribute("SimPath", "Burn")
  soft(I[131], "CFrame", CFrame.new(0, 2, -20, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[131], "Size", Vector3.new(8, 0.3, 8))
  soft(I[131], "Transparency", 1)
  I[131].Anchored = true; I[131].CanCollide = false; I[131].CanQuery = false; I[131].CanTouch = false; I[131].CastShadow = false
  I[131].Parent = folder
  I[132] = Instance.new("ParticleEmitter"); I[132].Name = "Fire"
  I[132]:SetAttribute("SimPath", "Burn.Fire")
  soft(I[132], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[132], "Brightness", 3)
  soft(I[132], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.1, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[132], "Enabled", true)
  soft(I[132], "Lifetime", NumberRange.new(0.375, 0.75))
  soft(I[132], "LightEmission", 0.4)
  soft(I[132], "LightInfluence", 0)
  soft(I[132], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[132], "Rate", 0)
  soft(I[132], "Rotation", NumberRange.new(-14, 14))
  soft(I[132], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[132], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[132], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.63, 0), NumberSequenceKeypoint.new(0.3, 1.8, 0.45), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[132], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[132], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[132].Texture = tex(assets, "sim:flame_tongue")
  soft(I[132], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[132], "ZOffset", 1)
  I[132].Rate = 0
  I[132].Parent = I[131]
  I[133] = Instance.new("Part"); I[133].Name = "Last"
  I[133]:SetAttribute("SimPath", "Last")
  soft(I[133], "CFrame", CFrame.new(0, 3, -20, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[133], "Size", Vector3.new(1.5, 1.5, 1.5))
  soft(I[133], "Transparency", 1)
  soft(I[133], "Shape", Enum.PartType.Ball)
  I[133].Anchored = true; I[133].CanCollide = false; I[133].CanQuery = false; I[133].CanTouch = false; I[133].CastShadow = false
  I[133].Parent = folder
  I[134] = Instance.new("Attachment"); I[134].Name = "A"
  I[134]:SetAttribute("SimPath", "Last.A")
  soft(I[134], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[134].Parent = I[133]
  I[135] = Instance.new("ParticleEmitter"); I[135].Name = "Flash"
  I[135]:SetAttribute("SimPath", "Last.A.Flash")
  soft(I[135], "Brightness", 5)
  soft(I[135], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[135], "Enabled", true)
  soft(I[135], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[135], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[135], "FlipbookStartRandom", true)
  soft(I[135], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[135], "LightEmission", 1)
  soft(I[135], "LightInfluence", 0)
  soft(I[135], "Rate", 0)
  soft(I[135], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.75, 0), NumberSequenceKeypoint.new(1, 5.625, 0)}))
  soft(I[135], "Speed", NumberRange.new(0, 0))
  I[135].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[135], "ZOffset", 4)
  I[135].Rate = 0
  I[135].Parent = I[134]
  I[136] = Instance.new("ParticleEmitter"); I[136].Name = "Burst"
  I[136]:SetAttribute("SimPath", "Last.A.Burst")
  soft(I[136], "Brightness", 9)
  soft(I[136], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.6, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[136], "Enabled", true)
  soft(I[136], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[136], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[136], "FlipbookBlendFrames", false)
  soft(I[136], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[136], "LightInfluence", 0)
  soft(I[136], "Rate", 0)
  soft(I[136], "Rotation", NumberRange.new(0, 360))
  soft(I[136], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.55, 0), NumberSequenceKeypoint.new(1, 4.95, 0)}))
  soft(I[136], "Speed", NumberRange.new(0, 0))
  I[136].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[136], "ZOffset", 2)
  I[136].Rate = 0
  I[136].Parent = I[134]
  I[137] = Instance.new("ParticleEmitter"); I[137].Name = "Dark"
  I[137]:SetAttribute("SimPath", "Last.A.Dark")
  soft(I[137], "Brightness", 3)
  soft(I[137], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.03, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.03, 0.14))}))
  soft(I[137], "Enabled", true)
  soft(I[137], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[137], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[137], "FlipbookBlendFrames", false)
  soft(I[137], "Lifetime", NumberRange.new(0.54, 0.54))
  soft(I[137], "LightInfluence", 0)
  soft(I[137], "Rate", 0)
  soft(I[137], "Rotation", NumberRange.new(0, 360))
  soft(I[137], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.15, 0), NumberSequenceKeypoint.new(1, 6, 0)}))
  soft(I[137], "Speed", NumberRange.new(0, 0))
  I[137].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[137], "ZOffset", 1)
  I[137].Rate = 0
  I[137].Parent = I[134]
  I[138] = Instance.new("ParticleEmitter"); I[138].Name = "Bits"
  I[138]:SetAttribute("SimPath", "Last.Bits")
  soft(I[138], "Acceleration", Vector3.new(0, -7.318, 0))
  soft(I[138], "Brightness", 5)
  soft(I[138], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[138], "Drag", 2.213)
  soft(I[138], "Enabled", true)
  soft(I[138], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[138], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[138], "FlipbookStartRandom", true)
  soft(I[138], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[138], "LightEmission", 0.6)
  soft(I[138], "LightInfluence", 0)
  soft(I[138], "Rate", 0)
  soft(I[138], "RotSpeed", NumberRange.new(-173.3333, 173.3333))
  soft(I[138], "Rotation", NumberRange.new(0, 360))
  soft(I[138], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[138], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.825, 0.225), NumberSequenceKeypoint.new(0.6, 0.6, 0.15), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[138], "Speed", NumberRange.new(9.9601, 22.1336))
  I[138].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[138], "ZOffset", 3)
  I[138].Rate = 0
  I[138].Parent = I[133]
  I[139] = Instance.new("ParticleEmitter"); I[139].Name = "Streaks"
  I[139]:SetAttribute("SimPath", "Last.Streaks")
  soft(I[139], "Brightness", 5)
  soft(I[139], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[139], "Drag", 2.951)
  soft(I[139], "Enabled", true)
  soft(I[139], "Lifetime", NumberRange.new(0.24, 0.48))
  soft(I[139], "LightEmission", 1)
  soft(I[139], "LightInfluence", 0)
  soft(I[139], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[139], "Rate", 0)
  soft(I[139], "Rotation", NumberRange.new(90, 90))
  soft(I[139], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[139], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0.225), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[139], "Speed", NumberRange.new(26.5604, 46.4806))
  soft(I[139], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(1, 1.4, 0)}))
  I[139].Texture = tex(assets, "sim:spark_needle")
  I[139].Rate = 0
  I[139].Parent = I[133]
  I[140] = Instance.new("ParticleEmitter"); I[140].Name = "Puffs"
  I[140]:SetAttribute("SimPath", "Last.Puffs")
  soft(I[140], "Brightness", 4)
  soft(I[140], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.8, 0.78, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.42, 0.36, 0.75))}))
  soft(I[140], "Drag", 2.951)
  soft(I[140], "Enabled", true)
  soft(I[140], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[140], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[140], "FlipbookBlendFrames", false)
  soft(I[140], "Lifetime", NumberRange.new(0.525, 0.9))
  soft(I[140], "LightInfluence", 0.1)
  soft(I[140], "Rate", 0)
  soft(I[140], "Rotation", NumberRange.new(0, 360))
  soft(I[140], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[140], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[140], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(1, 1.65, 0)}))
  soft(I[140], "Speed", NumberRange.new(7.7468, 13.2802))
  I[140].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[140], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(0.6, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[140].Rate = 0
  I[140].Parent = I[133]
  I[141] = Instance.new("Part"); I[141].Name = "Twinkle"
  I[141]:SetAttribute("SimPath", "Twinkle")
  soft(I[141], "CFrame", CFrame.new(0, 3, -13, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[141], "Size", Vector3.new(6, 4, 16))
  soft(I[141], "Transparency", 1)
  soft(I[141], "Shape", Enum.PartType.Ball)
  I[141].Anchored = true; I[141].CanCollide = false; I[141].CanQuery = false; I[141].CanTouch = false; I[141].CastShadow = false
  I[141].Parent = folder
  I[142] = Instance.new("ParticleEmitter"); I[142].Name = "Up"
  I[142]:SetAttribute("SimPath", "Twinkle.Up")
  soft(I[142], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[142], "Brightness", 5)
  soft(I[142], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[142], "Enabled", false)
  soft(I[142], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[142], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[142], "FlipbookStartRandom", true)
  soft(I[142], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[142], "LightEmission", 0.7)
  soft(I[142], "LightInfluence", 0)
  soft(I[142], "Rate", 0)
  soft(I[142], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[142], "Rotation", NumberRange.new(-20, 20))
  soft(I[142], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[142], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.25, 0.55, 0.1925), NumberSequenceKeypoint.new(0.5, 0.275, 0.11), NumberSequenceKeypoint.new(0.7, 0.495, 0.165), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[142], "Speed", NumberRange.new(0.2951, 1.1805))
  I[142].Texture = tex(assets, "sim:impact_star4_2x2")
  I[142].Rate = 0
  I[142].Parent = I[141]
  I[143] = Instance.new("Part"); I[143].Name = "LampA"
  I[143]:SetAttribute("SimPath", "LampA")
  soft(I[143], "CFrame", CFrame.new(0, 5, -2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[143], "Size", Vector3.new(1, 1, 1))
  soft(I[143], "Transparency", 1)
  I[143].Anchored = true; I[143].CanCollide = false; I[143].CanQuery = false; I[143].CanTouch = false; I[143].CastShadow = false
  I[143].Parent = folder
  I[144] = Instance.new("PointLight"); I[144].Name = "L"
  I[144]:SetAttribute("SimPath", "LampA.L")
  soft(I[144], "Brightness", 0)
  soft(I[144], "Color", Color3.new(0.62, 0.66, 1))
  soft(I[144], "Enabled", true)
  soft(I[144], "Range", 20)
  I[144].Parent = I[143]
  I[145] = Instance.new("Part"); I[145].Name = "LampB"
  I[145]:SetAttribute("SimPath", "LampB")
  soft(I[145], "CFrame", CFrame.new(0, 4, -20, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[145], "Size", Vector3.new(1, 1, 1))
  soft(I[145], "Transparency", 1)
  I[145].Anchored = true; I[145].CanCollide = false; I[145].CanQuery = false; I[145].CanTouch = false; I[145].CastShadow = false
  I[145].Parent = folder
  I[146] = Instance.new("PointLight"); I[146].Name = "L"
  I[146]:SetAttribute("SimPath", "LampB.L")
  soft(I[146], "Brightness", 0)
  soft(I[146], "Color", Color3.new(0.62, 0.66, 1))
  soft(I[146], "Enabled", true)
  soft(I[146], "Range", 26)
  I[146].Parent = I[145]
  I[147] = meshPart(assets, "sim:star5"); I[147].Name = "Iris0Glow"
  I[147]:SetAttribute("SimPath", "Iris0Glow")
  soft(I[147], "CFrame", CFrame.new(0, 11.5, 3.3362, 0.9375, 0, 0.3479, -0.112, 0.9467, 0.3019, -0.3294, -0.322, 0.8876))
  soft(I[147], "Size", Vector3.new(0.208, 0.0874, 0.0624))
  soft(I[147], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[147], "Material", Enum.Material.Neon)
  soft(I[147], "Transparency", 0.7)
  pcall(function() I[147].DoubleSided = true end)
  I[147].Anchored = true; I[147].CanCollide = false; I[147].CanQuery = false; I[147].CanTouch = false; I[147].CastShadow = false
  I[147].Parent = folder
  I[148] = meshPart(assets, "sim:star5"); I[148].Name = "Iris1Glow"
  I[148]:SetAttribute("SimPath", "Iris1Glow")
  soft(I[148], "CFrame", CFrame.new(-3.8088, 10.4687, -1.8908, -0.088, 0, -0.9961, 0.8558, 0.5117, -0.0756, 0.5097, -0.8591, -0.0451))
  soft(I[148], "Size", Vector3.new(2.08, 0.8736, 0.624))
  soft(I[148], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[148], "Material", Enum.Material.Neon)
  soft(I[148], "Transparency", 1)
  pcall(function() I[148].DoubleSided = true end)
  I[148].Anchored = true; I[148].CanCollide = false; I[148].CanQuery = false; I[148].CanTouch = false; I[148].CastShadow = false
  I[148].Parent = folder
  I[149] = meshPart(assets, "sim:star5"); I[149].Name = "Iris2Glow"
  I[149]:SetAttribute("SimPath", "Iris2Glow")
  soft(I[149], "CFrame", CFrame.new(-6.1628, 7.7687, 1.6184, -0.7865, 0, -0.6176, -0.5768, -0.3572, 0.7346, -0.2206, 0.934, 0.2809))
  soft(I[149], "Size", Vector3.new(2.08, 0.8736, 0.624))
  soft(I[149], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[149], "Material", Enum.Material.Neon)
  soft(I[149], "Transparency", 1)
  pcall(function() I[149].DoubleSided = true end)
  I[149].Anchored = true; I[149].CanCollide = false; I[149].CanQuery = false; I[149].CanTouch = false; I[149].CastShadow = false
  I[149].Parent = folder
  I[150] = meshPart(assets, "sim:star5"); I[150].Name = "Iris3Glow"
  I[150]:SetAttribute("SimPath", "Iris3Glow")
  soft(I[150], "CFrame", CFrame.new(-6.1628, 4.4313, 1.2408, 0.5444, 0, 0.8388, -0.4097, -0.8726, 0.2659, 0.732, -0.4884, -0.475))
  soft(I[150], "Size", Vector3.new(2.08, 0.8736, 0.624))
  soft(I[150], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[150], "Material", Enum.Material.Neon)
  soft(I[150], "Transparency", 1)
  pcall(function() I[150].DoubleSided = true end)
  I[150].Anchored = true; I[150].CanCollide = false; I[150].CanQuery = false; I[150].CanTouch = false; I[150].CastShadow = false
  I[150].Parent = folder
  I[151] = meshPart(assets, "sim:star5"); I[151].Name = "Iris4Glow"
  I[151]:SetAttribute("SimPath", "Iris4Glow")
  soft(I[151], "CFrame", CFrame.new(-3.8088, 1.7313, 0.184, -0.1688, 0, -0.9857, -0.6113, -0.7845, 0.1047, -0.7732, 0.6202, 0.1324))
  soft(I[151], "Size", Vector3.new(2.08, 0.8736, 0.624))
  soft(I[151], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[151], "Material", Enum.Material.Neon)
  soft(I[151], "Transparency", 1)
  pcall(function() I[151].DoubleSided = true end)
  I[151].Anchored = true; I[151].CanCollide = false; I[151].CanQuery = false; I[151].CanTouch = false; I[151].CastShadow = false
  I[151].Parent = folder
  I[152] = meshPart(assets, "sim:star5"); I[152].Name = "Iris5Glow"
  I[152]:SetAttribute("SimPath", "Iris5Glow")
  soft(I[152], "CFrame", CFrame.new(0, 0.7, 3.5689, -0.9617, 0, -0.274, 0.0857, 0.9499, -0.3007, 0.2603, -0.3126, -0.9135))
  soft(I[152], "Size", Vector3.new(2.08, 0.8736, 0.624))
  soft(I[152], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[152], "Material", Enum.Material.Neon)
  soft(I[152], "Transparency", 1)
  pcall(function() I[152].DoubleSided = true end)
  I[152].Anchored = true; I[152].CanCollide = false; I[152].CanQuery = false; I[152].CanTouch = false; I[152].CastShadow = false
  I[152].Parent = folder
  I[153] = meshPart(assets, "sim:star5"); I[153].Name = "Iris6Glow"
  I[153]:SetAttribute("SimPath", "Iris6Glow")
  soft(I[153], "CFrame", CFrame.new(3.8088, 1.7313, 0.2691, 0.9746, 0, 0.2238, 0.2223, -0.1144, -0.9682, 0.0256, 0.9934, -0.1115))
  soft(I[153], "Size", Vector3.new(2.08, 0.8736, 0.624))
  soft(I[153], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[153], "Material", Enum.Material.Neon)
  soft(I[153], "Transparency", 1)
  pcall(function() I[153].DoubleSided = true end)
  I[153].Anchored = true; I[153].CanCollide = false; I[153].CanQuery = false; I[153].CanTouch = false; I[153].CastShadow = false
  I[153].Parent = folder
  I[154] = meshPart(assets, "sim:star5"); I[154].Name = "Iris7Glow"
  I[154]:SetAttribute("SimPath", "Iris7Glow")
  soft(I[154], "CFrame", CFrame.new(6.1628, 4.4313, -2.2353, -0.417, 0, 0.9089, 0.1989, -0.9758, 0.0912, 0.8869, 0.2188, 0.4069))
  soft(I[154], "Size", Vector3.new(2.08, 0.8736, 0.624))
  soft(I[154], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[154], "Material", Enum.Material.Neon)
  soft(I[154], "Transparency", 1)
  pcall(function() I[154].DoubleSided = true end)
  I[154].Anchored = true; I[154].CanCollide = false; I[154].CanQuery = false; I[154].CanTouch = false; I[154].CastShadow = false
  I[154].Parent = folder
  I[155] = meshPart(assets, "sim:star5"); I[155].Name = "Iris8Glow"
  I[155]:SetAttribute("SimPath", "Iris8Glow")
  soft(I[155], "CFrame", CFrame.new(6.1628, 7.7687, -0.1199, -0.9869, 0, -0.1611, 0.1013, 0.7776, -0.6205, 0.1253, -0.6287, -0.7675))
  soft(I[155], "Size", Vector3.new(2.08, 0.8736, 0.624))
  soft(I[155], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[155], "Material", Enum.Material.Neon)
  soft(I[155], "Transparency", 1)
  pcall(function() I[155].DoubleSided = true end)
  I[155].Anchored = true; I[155].CanCollide = false; I[155].CanQuery = false; I[155].CanTouch = false; I[155].CastShadow = false
  I[155].Parent = folder
  I[156] = meshPart(assets, "sim:star5"); I[156].Name = "Iris9Glow"
  I[156]:SetAttribute("SimPath", "Iris9Glow")
  soft(I[156], "CFrame", CFrame.new(3.8088, 10.4687, 0.9631, 0.9888, 0, 0.1493, 0.1488, 0.0871, -0.985, -0.013, 0.9962, 0.0861))
  soft(I[156], "Size", Vector3.new(2.08, 0.8736, 0.624))
  soft(I[156], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[156], "Material", Enum.Material.Neon)
  soft(I[156], "Transparency", 1)
  pcall(function() I[156].DoubleSided = true end)
  I[156].Anchored = true; I[156].CanCollide = false; I[156].CanQuery = false; I[156].CanTouch = false; I[156].CastShadow = false
  I[156].Parent = folder
  I[157] = Instance.new("Part"); I[157].Name = "Late0"
  I[157]:SetAttribute("SimPath", "Late0")
  soft(I[157], "CFrame", CFrame.new(0, 1.2, -20, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[157], "Size", Vector3.new(9, 2.4, 9))
  soft(I[157], "Transparency", 1)
  I[157].Anchored = true; I[157].CanCollide = false; I[157].CanQuery = false; I[157].CanTouch = false; I[157].CastShadow = false
  I[157].Parent = folder
  I[158] = Instance.new("ParticleEmitter"); I[158].Name = "Mote"
  I[158]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[158], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[158], "Brightness", 6)
  soft(I[158], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.5, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[158], "Drag", 0.6)
  soft(I[158], "Enabled", true)
  soft(I[158], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[158], "LightEmission", 1)
  soft(I[158], "LightInfluence", 0)
  soft(I[158], "Rate", 0)
  soft(I[158], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[158], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[158], "Speed", NumberRange.new(0.4, 1.6))
  I[158].Texture = tex(assets, "sim:glow_soft")
  I[158].Rate = 0
  I[158].Parent = I[157]
  I[159] = Instance.new("ParticleEmitter"); I[159].Name = "Wink"
  I[159]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[159], "Brightness", 4)
  soft(I[159], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[159], "Enabled", true)
  soft(I[159], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[159], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[159], "FlipbookStartRandom", true)
  soft(I[159], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[159], "LightEmission", 0.9)
  soft(I[159], "LightInfluence", 0)
  soft(I[159], "Rate", 0)
  soft(I[159], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[159], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[159], "Speed", NumberRange.new(0.1, 0.1))
  I[159].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[159], "ZOffset", 2)
  I[159].Rate = 0
  I[159].Parent = I[157]
  I[160] = Instance.new("Part"); I[160].Name = "Late0Floor"
  I[160]:SetAttribute("SimPath", "Late0Floor")
  soft(I[160], "CFrame", CFrame.new(0, 0.4, -20, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[160], "Size", Vector3.new(1, 1, 1))
  soft(I[160], "Transparency", 1)
  I[160].Anchored = true; I[160].CanCollide = false; I[160].CanQuery = false; I[160].CanTouch = false; I[160].CastShadow = false
  I[160].Parent = folder
  I[161] = Instance.new("Attachment"); I[161].Name = "A"
  I[161]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[161], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[161].Parent = I[160]
  I[162] = Instance.new("ParticleEmitter"); I[162].Name = "Ring"
  I[162]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[162], "Brightness", 4)
  soft(I[162], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[162], "Enabled", true)
  soft(I[162], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[162], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[162], "FlipbookBlendFrames", false)
  soft(I[162], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[162], "LightEmission", 0.4)
  soft(I[162], "LightInfluence", 0)
  soft(I[162], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[162], "Rate", 0)
  soft(I[162], "Rotation", NumberRange.new(0, 360))
  soft(I[162], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[162], "Speed", NumberRange.new(0.01, 0.01))
  I[162].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[162], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[162].Rate = 0
  I[162].Parent = I[161]
  I[163] = Instance.new("ParticleEmitter"); I[163].Name = "Pool"
  I[163]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[163], "Brightness", 2)
  soft(I[163], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[163], "Enabled", true)
  soft(I[163], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[163], "LightEmission", 0.8)
  soft(I[163], "LightInfluence", 0)
  soft(I[163], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[163], "Rate", 0)
  soft(I[163], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[163], "Speed", NumberRange.new(0.01, 0.01))
  I[163].Texture = tex(assets, "sim:glow_falloff")
  soft(I[163], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[163].Rate = 0
  I[163].Parent = I[161]
  I[164] = Instance.new("Part"); I[164].Name = "Late1"
  I[164]:SetAttribute("SimPath", "Late1")
  soft(I[164], "CFrame", CFrame.new(0, 1.2, -20, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[164], "Size", Vector3.new(9, 2.4, 9))
  soft(I[164], "Transparency", 1)
  I[164].Anchored = true; I[164].CanCollide = false; I[164].CanQuery = false; I[164].CanTouch = false; I[164].CastShadow = false
  I[164].Parent = folder
  I[165] = Instance.new("ParticleEmitter"); I[165].Name = "Mote"
  I[165]:SetAttribute("SimPath", "Late1.Mote")
  soft(I[165], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[165], "Brightness", 6)
  soft(I[165], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.5, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[165], "Drag", 0.6)
  soft(I[165], "Enabled", true)
  soft(I[165], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[165], "LightEmission", 1)
  soft(I[165], "LightInfluence", 0)
  soft(I[165], "Rate", 0)
  soft(I[165], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[165], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[165], "Speed", NumberRange.new(0.4, 1.6))
  I[165].Texture = tex(assets, "sim:glow_soft")
  I[165].Rate = 0
  I[165].Parent = I[164]
  I[166] = Instance.new("ParticleEmitter"); I[166].Name = "Wink"
  I[166]:SetAttribute("SimPath", "Late1.Wink")
  soft(I[166], "Brightness", 4)
  soft(I[166], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[166], "Enabled", true)
  soft(I[166], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[166], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[166], "FlipbookStartRandom", true)
  soft(I[166], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[166], "LightEmission", 0.9)
  soft(I[166], "LightInfluence", 0)
  soft(I[166], "Rate", 0)
  soft(I[166], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[166], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[166], "Speed", NumberRange.new(0.1, 0.1))
  I[166].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[166], "ZOffset", 2)
  I[166].Rate = 0
  I[166].Parent = I[164]
  I[167] = Instance.new("Part"); I[167].Name = "Late1Floor"
  I[167]:SetAttribute("SimPath", "Late1Floor")
  soft(I[167], "CFrame", CFrame.new(0, 0.4, -20, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[167], "Size", Vector3.new(1, 1, 1))
  soft(I[167], "Transparency", 1)
  I[167].Anchored = true; I[167].CanCollide = false; I[167].CanQuery = false; I[167].CanTouch = false; I[167].CastShadow = false
  I[167].Parent = folder
  I[168] = Instance.new("Attachment"); I[168].Name = "A"
  I[168]:SetAttribute("SimPath", "Late1Floor.A")
  soft(I[168], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[168].Parent = I[167]
  I[169] = Instance.new("ParticleEmitter"); I[169].Name = "Ring"
  I[169]:SetAttribute("SimPath", "Late1Floor.A.Ring")
  soft(I[169], "Brightness", 4)
  soft(I[169], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[169], "Enabled", true)
  soft(I[169], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[169], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[169], "FlipbookBlendFrames", false)
  soft(I[169], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[169], "LightEmission", 0.4)
  soft(I[169], "LightInfluence", 0)
  soft(I[169], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[169], "Rate", 0)
  soft(I[169], "Rotation", NumberRange.new(0, 360))
  soft(I[169], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[169], "Speed", NumberRange.new(0.01, 0.01))
  I[169].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[169], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[169].Rate = 0
  I[169].Parent = I[168]
  I[170] = Instance.new("ParticleEmitter"); I[170].Name = "Pool"
  I[170]:SetAttribute("SimPath", "Late1Floor.A.Pool")
  soft(I[170], "Brightness", 2)
  soft(I[170], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[170], "Enabled", true)
  soft(I[170], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[170], "LightEmission", 0.8)
  soft(I[170], "LightInfluence", 0)
  soft(I[170], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[170], "Rate", 0)
  soft(I[170], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[170], "Speed", NumberRange.new(0.01, 0.01))
  I[170].Texture = tex(assets, "sim:glow_falloff")
  soft(I[170], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[170].Rate = 0
  I[170].Parent = I[168]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "N0.A" then I[37].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "N1.A" then I[37].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "N1.A" then I[41].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "N2.A" then I[41].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "N2.A" then I[45].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "N3.A" then I[45].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "N3.A" then I[49].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "N4.A" then I[49].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "N4.A" then I[53].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "N5.A" then I[53].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "N5.A" then I[57].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "N6.A" then I[57].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "B0.A" then I[72].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "B1.A" then I[72].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "B0.A" then I[73].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "B1.A" then I[73].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "B0.A" then I[74].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "B1.A" then I[74].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "B0.A" then I[75].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "B1.A" then I[75].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil0.T0" then I[79].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil0.T1" then I[79].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil1.T0" then I[83].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil1.T1" then I[83].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil2.T0" then I[87].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil2.T1" then I[87].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil3.T0" then I[91].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Coil3.T1" then I[91].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(16, 8, 4.5), Vector3.new(0, 3.8, -9.5)); cam.FieldOfView = 58 end
  task.delay(0.0000, function() local x = find(h, "Iris0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() local x = find(h, "Iris0"); x.Size = Vector3.new(0.2, 0.084, 0.06); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2, 0.84, 0.6)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Iris0"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 8.3, 0.6, 0, -1, 0, 1, 0, 0, 0, 0, 1) or CFrame.new(0, 8.3, 0.6, 0, -1, 0, 1, 0, 0, 0, 0, 1)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Iris0Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(0.0000, function() local x = find(h, "Iris0Glow"); x.Size = Vector3.new(0.208, 0.0874, 0.0624); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.08, 0.8736, 0.624)}):Play() end)
  task.delay(0.0000, function() local x = find(h, "Iris0Glow"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 8.3, 0.6, 0, -1, 0, 1, 0, 0, 0, 0, 1) or CFrame.new(0, 8.3, 0.6, 0, -1, 0, 1, 0, 0, 0, 0, 1)}):Play() end)
  task.delay(0.0822, function() local x = find(h, "Iris1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0822, function() local x = find(h, "Iris1"); x.Size = Vector3.new(0.2, 0.084, 0.06); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2, 0.84, 0.6)}):Play() end)
  task.delay(0.0822, function() local x = find(h, "Iris1"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.587, 7.7843, 0.6, -0.5878, -0.809, 0, 0.809, -0.5878, 0, 0, 0, 1) or CFrame.new(-1.587, 7.7843, 0.6, -0.5878, -0.809, 0, 0.809, -0.5878, 0, 0, 0, 1)}):Play() end)
  task.delay(0.0822, function() local x = find(h, "Iris1Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(0.0822, function() local x = find(h, "Iris1Glow"); x.Size = Vector3.new(0.208, 0.0874, 0.0624); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.08, 0.8736, 0.624)}):Play() end)
  task.delay(0.0822, function() local x = find(h, "Iris1Glow"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.587, 7.7843, 0.6, -0.5878, -0.809, 0, 0.809, -0.5878, 0, 0, 0, 1) or CFrame.new(-1.587, 7.7843, 0.6, -0.5878, -0.809, 0, 0.809, -0.5878, 0, 0, 0, 1)}):Play() end)
  task.delay(0.1644, function() local x = find(h, "Iris2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1644, function() local x = find(h, "Iris2"); x.Size = Vector3.new(0.2, 0.084, 0.06); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2, 0.84, 0.6)}):Play() end)
  task.delay(0.1644, function() local x = find(h, "Iris2"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.5679, 6.4343, 0.6, -0.9511, -0.309, 0, 0.309, -0.9511, 0, 0, 0, 1) or CFrame.new(-2.5679, 6.4343, 0.6, -0.9511, -0.309, 0, 0.309, -0.9511, 0, 0, 0, 1)}):Play() end)
  task.delay(0.1644, function() local x = find(h, "Iris2Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(0.1644, function() local x = find(h, "Iris2Glow"); x.Size = Vector3.new(0.208, 0.0874, 0.0624); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.08, 0.8736, 0.624)}):Play() end)
  task.delay(0.1644, function() local x = find(h, "Iris2Glow"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.5679, 6.4343, 0.6, -0.9511, -0.309, 0, 0.309, -0.9511, 0, 0, 0, 1) or CFrame.new(-2.5679, 6.4343, 0.6, -0.9511, -0.309, 0, 0.309, -0.9511, 0, 0, 0, 1)}):Play() end)
  task.delay(0.2466, function() local x = find(h, "Iris3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.2466, function() local x = find(h, "Iris3"); x.Size = Vector3.new(0.2, 0.084, 0.06); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2, 0.84, 0.6)}):Play() end)
  task.delay(0.2466, function() local x = find(h, "Iris3"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.5679, 4.7657, 0.6, -0.9511, 0.309, 0, -0.309, -0.9511, 0, 0, 0, 1) or CFrame.new(-2.5679, 4.7657, 0.6, -0.9511, 0.309, 0, -0.309, -0.9511, 0, 0, 0, 1)}):Play() end)
  task.delay(0.2466, function() local x = find(h, "Iris3Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(0.2466, function() local x = find(h, "Iris3Glow"); x.Size = Vector3.new(0.208, 0.0874, 0.0624); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.08, 0.8736, 0.624)}):Play() end)
  task.delay(0.2466, function() local x = find(h, "Iris3Glow"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.5679, 4.7657, 0.6, -0.9511, 0.309, 0, -0.309, -0.9511, 0, 0, 0, 1) or CFrame.new(-2.5679, 4.7657, 0.6, -0.9511, 0.309, 0, -0.309, -0.9511, 0, 0, 0, 1)}):Play() end)
  task.delay(0.3288, function() local x = find(h, "Iris4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.3288, function() local x = find(h, "Iris4"); x.Size = Vector3.new(0.2, 0.084, 0.06); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2, 0.84, 0.6)}):Play() end)
  task.delay(0.3288, function() local x = find(h, "Iris4"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.587, 3.4157, 0.6, -0.5878, 0.809, 0, -0.809, -0.5878, 0, 0, 0, 1) or CFrame.new(-1.587, 3.4157, 0.6, -0.5878, 0.809, 0, -0.809, -0.5878, 0, 0, 0, 1)}):Play() end)
  task.delay(0.3288, function() local x = find(h, "Iris4Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(0.3288, function() local x = find(h, "Iris4Glow"); x.Size = Vector3.new(0.208, 0.0874, 0.0624); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.08, 0.8736, 0.624)}):Play() end)
  task.delay(0.3288, function() local x = find(h, "Iris4Glow"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.587, 3.4157, 0.6, -0.5878, 0.809, 0, -0.809, -0.5878, 0, 0, 0, 1) or CFrame.new(-1.587, 3.4157, 0.6, -0.5878, 0.809, 0, -0.809, -0.5878, 0, 0, 0, 1)}):Play() end)
  task.delay(0.3945, function() local x = find(h, "Core"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.3945, function() local x = find(h, "Core"); x.Size = Vector3.new(0.1, 0.1, 0.1); TweenService:Create(x, TweenInfo.new(0.9863, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(1.5, 1.5, 1.5)}):Play() end)
  task.delay(0.3945, function() local x = find(h, "Core.A.Rim"); if not x then return end; x.Rate = 18.07 end)
  task.delay(0.3945, function() local x = find(h, "Core.A.Rim"); if not x then return end; x.Enabled = true task.delay(2.0055, function() local x = find(h, "Core.A.Rim"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.3945, function() local x = find(h, "Core.A.Edge"); if not x then return end; x.Rate = 12.05 end)
  task.delay(0.3945, function() local x = find(h, "Core.A.Edge"); if not x then return end; x.Enabled = true task.delay(2.0055, function() local x = find(h, "Core.A.Edge"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.3945, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 67.76 end)
  task.delay(0.3945, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(1.7425, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.4110, function() local x = find(h, "Iris5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.4110, function() local x = find(h, "Iris5"); x.Size = Vector3.new(0.2, 0.084, 0.06); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2, 0.84, 0.6)}):Play() end)
  task.delay(0.4110, function() local x = find(h, "Iris5"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.9, 0.6, 0, 1, 0, -1, 0, 0, 0, 0, 1) or CFrame.new(0, 2.9, 0.6, 0, 1, 0, -1, 0, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4110, function() local x = find(h, "Iris5Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(0.4110, function() local x = find(h, "Iris5Glow"); x.Size = Vector3.new(0.208, 0.0874, 0.0624); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.08, 0.8736, 0.624)}):Play() end)
  task.delay(0.4110, function() local x = find(h, "Iris5Glow"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.9, 0.6, 0, 1, 0, -1, 0, 0, 0, 0, 1) or CFrame.new(0, 2.9, 0.6, 0, 1, 0, -1, 0, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4932, function() local x = find(h, "Iris6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.4932, function() local x = find(h, "Iris6"); x.Size = Vector3.new(0.2, 0.084, 0.06); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2, 0.84, 0.6)}):Play() end)
  task.delay(0.4932, function() local x = find(h, "Iris6"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.587, 3.4157, 0.6, 0.5878, 0.809, 0, -0.809, 0.5878, 0, 0, 0, 1) or CFrame.new(1.587, 3.4157, 0.6, 0.5878, 0.809, 0, -0.809, 0.5878, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4932, function() local x = find(h, "Iris6Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(0.4932, function() local x = find(h, "Iris6Glow"); x.Size = Vector3.new(0.208, 0.0874, 0.0624); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.08, 0.8736, 0.624)}):Play() end)
  task.delay(0.4932, function() local x = find(h, "Iris6Glow"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.587, 3.4157, 0.6, 0.5878, 0.809, 0, -0.809, 0.5878, 0, 0, 0, 1) or CFrame.new(1.587, 3.4157, 0.6, 0.5878, 0.809, 0, -0.809, 0.5878, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5753, function() local x = find(h, "Iris7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.5753, function() local x = find(h, "Iris7"); x.Size = Vector3.new(0.2, 0.084, 0.06); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2, 0.84, 0.6)}):Play() end)
  task.delay(0.5753, function() local x = find(h, "Iris7"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.5679, 4.7657, 0.6, 0.9511, 0.309, 0, -0.309, 0.9511, 0, 0, 0, 1) or CFrame.new(2.5679, 4.7657, 0.6, 0.9511, 0.309, 0, -0.309, 0.9511, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5753, function() local x = find(h, "Iris7Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(0.5753, function() local x = find(h, "Iris7Glow"); x.Size = Vector3.new(0.208, 0.0874, 0.0624); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.08, 0.8736, 0.624)}):Play() end)
  task.delay(0.5753, function() local x = find(h, "Iris7Glow"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.5679, 4.7657, 0.6, 0.9511, 0.309, 0, -0.309, 0.9511, 0, 0, 0, 1) or CFrame.new(2.5679, 4.7657, 0.6, 0.9511, 0.309, 0, -0.309, 0.9511, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6575, function() local x = find(h, "Iris0.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6575, function() local x = find(h, "Iris8"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6575, function() local x = find(h, "Iris8"); x.Size = Vector3.new(0.2, 0.084, 0.06); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2, 0.84, 0.6)}):Play() end)
  task.delay(0.6575, function() local x = find(h, "Iris8"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.5679, 6.4343, 0.6, 0.9511, -0.309, 0, 0.309, 0.9511, 0, 0, 0, 1) or CFrame.new(2.5679, 6.4343, 0.6, 0.9511, -0.309, 0, 0.309, 0.9511, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6575, function() local x = find(h, "N0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6575, function() local x = find(h, "N0"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.4932, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.42, 0.42, 0.42)}):Play() end)
  task.delay(0.6575, function() local x = find(h, "N0.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(0.6575, function() local x = find(h, "N0.A.Tw"); if not x then return end; x.Enabled = true task.delay(3.185, function() local x = find(h, "N0.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6575, function() local x = find(h, "Iris8Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(0.6575, function() local x = find(h, "Iris8Glow"); x.Size = Vector3.new(0.208, 0.0874, 0.0624); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.08, 0.8736, 0.624)}):Play() end)
  task.delay(0.6575, function() local x = find(h, "Iris8Glow"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.5679, 6.4343, 0.6, 0.9511, -0.309, 0, 0.309, 0.9511, 0, 0, 0, 1) or CFrame.new(2.5679, 6.4343, 0.6, 0.9511, -0.309, 0, 0.309, 0.9511, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7397, function() local x = find(h, "Iris1.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7397, function() local x = find(h, "Iris9"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7397, function() local x = find(h, "Iris9"); x.Size = Vector3.new(0.2, 0.084, 0.06); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2, 0.84, 0.6)}):Play() end)
  task.delay(0.7397, function() local x = find(h, "Iris9"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.587, 7.7843, 0.6, 0.5878, -0.809, 0, 0.809, 0.5878, 0, 0, 0, 1) or CFrame.new(1.587, 7.7843, 0.6, 0.5878, -0.809, 0, 0.809, 0.5878, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7397, function() local x = find(h, "Iris9Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(0.7397, function() local x = find(h, "Iris9Glow"); x.Size = Vector3.new(0.208, 0.0874, 0.0624); TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(2.08, 0.8736, 0.624)}):Play() end)
  task.delay(0.7397, function() local x = find(h, "Iris9Glow"); TweenService:Create(x, TweenInfo.new(0.789, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.587, 7.7843, 0.6, 0.5878, -0.809, 0, 0.809, 0.5878, 0, 0, 0, 1) or CFrame.new(1.587, 7.7843, 0.6, 0.5878, -0.809, 0, 0.809, 0.5878, 0, 0, 0, 1)}):Play() end)
  task.delay(0.8219, function() local x = find(h, "Iris2.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8548, function() local x = find(h, "N1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.8548, function() local x = find(h, "N1"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.4932, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.42, 0.42, 0.42)}):Play() end)
  task.delay(0.8548, function() local x = find(h, "N1.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(0.8548, function() local x = find(h, "N1.A.Tw"); if not x then return end; x.Enabled = true task.delay(2.9877, function() local x = find(h, "N1.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.9041, function() local x = find(h, "Iris3.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9534, function() local x = find(h, "L1"); if not x then return end; x.Enabled = true end)
  task.delay(0.9534, function() local x = find(h, "L1"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(0.9534, function() local x = find(h, "L1"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(0.9863, function() local x = find(h, "Iris4.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0521, function() local x = find(h, "N2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.0521, function() local x = find(h, "N2"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.4932, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.42, 0.42, 0.42)}):Play() end)
  task.delay(1.0521, function() local x = find(h, "N2.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(1.0521, function() local x = find(h, "N2.A.Tw"); if not x then return end; x.Enabled = true task.delay(2.7904, function() local x = find(h, "N2.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.0685, function() local x = find(h, "Iris5.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1507, function() local x = find(h, "Iris6.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1507, function() local x = find(h, "L2"); if not x then return end; x.Enabled = true end)
  task.delay(1.1507, function() local x = find(h, "L2"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(1.1507, function() local x = find(h, "L2"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(1.2329, function() local x = find(h, "Iris7.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2493, function() local x = find(h, "N3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.2493, function() local x = find(h, "N3"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.4932, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.42, 0.42, 0.42)}):Play() end)
  task.delay(1.2493, function() local x = find(h, "N3.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(1.2493, function() local x = find(h, "N3.A.Tw"); if not x then return end; x.Enabled = true task.delay(2.5932, function() local x = find(h, "N3.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3151, function() local x = find(h, "Iris8.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3479, function() local x = find(h, "L3"); if not x then return end; x.Enabled = true end)
  task.delay(1.3479, function() local x = find(h, "L3"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(1.3479, function() local x = find(h, "L3"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(1.3973, function() local x = find(h, "Iris9.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4466, function() local x = find(h, "N4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.4466, function() local x = find(h, "N4"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.4932, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.42, 0.42, 0.42)}):Play() end)
  task.delay(1.4466, function() local x = find(h, "N4.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(1.4466, function() local x = find(h, "N4.A.Tw"); if not x then return end; x.Enabled = true task.delay(2.3959, function() local x = find(h, "N4.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.5452, function() local x = find(h, "L4"); if not x then return end; x.Enabled = true end)
  task.delay(1.5452, function() local x = find(h, "L4"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(1.5452, function() local x = find(h, "L4"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(1.6438, function() local x = find(h, "N5"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.6438, function() local x = find(h, "N5"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.4932, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.42, 0.42, 0.42)}):Play() end)
  task.delay(1.6438, function() local x = find(h, "N5.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(1.6438, function() local x = find(h, "N5.A.Tw"); if not x then return end; x.Enabled = true task.delay(2.1987, function() local x = find(h, "N5.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.7425, function() local x = find(h, "L5"); if not x then return end; x.Enabled = true end)
  task.delay(1.7425, function() local x = find(h, "L5"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(1.7425, function() local x = find(h, "L5"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(1.8411, function() local x = find(h, "N6"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.8411, function() local x = find(h, "N6"); x.Size = Vector3.new(0.05, 0.05, 0.05); TweenService:Create(x, TweenInfo.new(0.4932, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(0.42, 0.42, 0.42)}):Play() end)
  task.delay(1.8411, function() local x = find(h, "N6.A.Tw"); if not x then return end; x.Rate = 4.52 end)
  task.delay(1.8411, function() local x = find(h, "N6.A.Tw"); if not x then return end; x.Enabled = true task.delay(2.0014, function() local x = find(h, "N6.A.Tw"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.9397, function() local x = find(h, "L6"); if not x then return end; x.Enabled = true end)
  task.delay(1.9397, function() local x = find(h, "L6"); x.Width0 = 0; TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.3}):Play() end)
  task.delay(1.9397, function() local x = find(h, "L6"); x.Width1 = 0; TweenService:Create(x, TweenInfo.new(0.3945, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.3}):Play() end)
  task.delay(2.0712, function() local x = find(h, "Core"); TweenService:Create(x, TweenInfo.new(0.3288, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.05, 0.05, 0.05)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris0"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.7259, 8.7593, 0.2, -0.4794, -0.8776, 0, 0.8776, -0.4794, 0, 0, 0, 1) or CFrame.new(-1.7259, 8.7593, 0.2, -0.4794, -0.8776, 0, 0.8776, -0.4794, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris1"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.2533, 7.1414, 0.2, -0.9037, -0.4282, 0, 0.4282, -0.9037, 0, 0, 0, 1) or CFrame.new(-3.2533, 7.1414, 0.2, -0.9037, -0.4282, 0, 0.4282, -0.9037, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris2"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.538, 4.9348, 0.2, -0.9828, 0.1848, 0, -0.1848, -0.9828, 0, 0, 0, 1) or CFrame.new(-3.538, 4.9348, 0.2, -0.9828, 0.1848, 0, -0.1848, -0.9828, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris3"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.4713, 2.9823, 0.2, -0.6865, 0.7271, 0, -0.7271, -0.6865, 0, 0, 0, 1) or CFrame.new(-2.4713, 2.9823, 0.2, -0.6865, 0.7271, 0, -0.7271, -0.6865, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris4"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.4607, 2.0296, 0.2, -0.128, 0.9918, 0, -0.9918, -0.128, 0, 0, 0, 1) or CFrame.new(-0.4607, 2.0296, 0.2, -0.128, 0.9918, 0, -0.9918, -0.128, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris5"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.7259, 2.4407, 0.2, 0.4794, 0.8776, 0, -0.8776, 0.4794, 0, 0, 0, 1) or CFrame.new(1.7259, 2.4407, 0.2, 0.4794, 0.8776, 0, -0.8776, 0.4794, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris6"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.2533, 4.0586, 0.2, 0.9037, 0.4282, 0, -0.4282, 0.9037, 0, 0, 0, 1) or CFrame.new(3.2533, 4.0586, 0.2, 0.9037, 0.4282, 0, -0.4282, 0.9037, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris7"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.538, 6.2652, 0.2, 0.9828, -0.1848, 0, 0.1848, 0.9828, 0, 0, 0, 1) or CFrame.new(3.538, 6.2652, 0.2, 0.9828, -0.1848, 0, 0.1848, 0.9828, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris8"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.4713, 8.2177, 0.2, 0.6865, -0.7271, 0, 0.7271, 0.6865, 0, 0, 0, 1) or CFrame.new(2.4713, 8.2177, 0.2, 0.6865, -0.7271, 0, 0.7271, 0.6865, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris9"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.4607, 9.1704, 0.2, 0.128, -0.9918, 0, 0.9918, 0.128, 0, 0, 0, 1) or CFrame.new(0.4607, 9.1704, 0.2, 0.128, -0.9918, 0, 0.9918, 0.128, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris0Glow"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.7259, 8.7593, 0.2, -0.4794, -0.8776, 0, 0.8776, -0.4794, 0, 0, 0, 1) or CFrame.new(-1.7259, 8.7593, 0.2, -0.4794, -0.8776, 0, 0.8776, -0.4794, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris1Glow"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.2533, 7.1414, 0.2, -0.9037, -0.4282, 0, 0.4282, -0.9037, 0, 0, 0, 1) or CFrame.new(-3.2533, 7.1414, 0.2, -0.9037, -0.4282, 0, 0.4282, -0.9037, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris2Glow"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.538, 4.9348, 0.2, -0.9828, 0.1848, 0, -0.1848, -0.9828, 0, 0, 0, 1) or CFrame.new(-3.538, 4.9348, 0.2, -0.9828, 0.1848, 0, -0.1848, -0.9828, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris3Glow"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.4713, 2.9823, 0.2, -0.6865, 0.7271, 0, -0.7271, -0.6865, 0, 0, 0, 1) or CFrame.new(-2.4713, 2.9823, 0.2, -0.6865, 0.7271, 0, -0.7271, -0.6865, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris4Glow"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-0.4607, 2.0296, 0.2, -0.128, 0.9918, 0, -0.9918, -0.128, 0, 0, 0, 1) or CFrame.new(-0.4607, 2.0296, 0.2, -0.128, 0.9918, 0, -0.9918, -0.128, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris5Glow"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.7259, 2.4407, 0.2, 0.4794, 0.8776, 0, -0.8776, 0.4794, 0, 0, 0, 1) or CFrame.new(1.7259, 2.4407, 0.2, 0.4794, 0.8776, 0, -0.8776, 0.4794, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris6Glow"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.2533, 4.0586, 0.2, 0.9037, 0.4282, 0, -0.4282, 0.9037, 0, 0, 0, 1) or CFrame.new(3.2533, 4.0586, 0.2, 0.9037, 0.4282, 0, -0.4282, 0.9037, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris7Glow"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(3.538, 6.2652, 0.2, 0.9828, -0.1848, 0, 0.1848, 0.9828, 0, 0, 0, 1) or CFrame.new(3.538, 6.2652, 0.2, 0.9828, -0.1848, 0, 0.1848, 0.9828, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris8Glow"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(2.4713, 8.2177, 0.2, 0.6865, -0.7271, 0, 0.7271, 0.6865, 0, 0, 0, 1) or CFrame.new(2.4713, 8.2177, 0.2, 0.6865, -0.7271, 0, 0.7271, 0.6865, 0, 0, 0, 1)}):Play() end)
  task.delay(2.2027, function() local x = find(h, "Iris9Glow"); TweenService:Create(x, TweenInfo.new(0.3053, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.4607, 9.1704, 0.2, 0.128, -0.9918, 0, 0.9918, 0.128, 0, 0, 0, 1) or CFrame.new(0.4607, 9.1704, 0.2, 0.128, -0.9918, 0, 0.9918, 0.128, 0, 0, 0, 1)}):Play() end)
  task.delay(2.4000, function() local x = find(h, "Core"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.4000, function() local x = find(h, "Muzzle.A.Ball"); if not x then return end; x.Rate = 26 end)
  task.delay(2.4000, function() local x = find(h, "Muzzle.A.Ball"); if not x then return end; x.Enabled = true task.delay(1.4425, function() local x = find(h, "Muzzle.A.Ball"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.4000, function() local x = find(h, "Muzzle.A.Flare"); if not x then return end; x.Rate = 18 end)
  task.delay(2.4000, function() local x = find(h, "Muzzle.A.Flare"); if not x then return end; x.Enabled = true task.delay(1.4425, function() local x = find(h, "Muzzle.A.Flare"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.4000, function() local x = find(h, "B1"); TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 3, -20, 0, 0, 1, 0, 1, 0, -1, 0, 0) or CFrame.new(0, 3, -20, 0, 0, 1, 0, 1, 0, -1, 0, 0)}):Play() end)
  task.delay(2.4000, function() local x = find(h, "BeamDark"); if not x then return end; x.Enabled = true end)
  task.delay(2.4000, function() local x = find(h, "BeamDark"); x.Width0 = 0.1; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Width0 = 3}):Play() end)
  task.delay(2.4000, function() local x = find(h, "BeamDark"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.162, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Width1 = 6}):Play() end)
  task.delay(2.4000, function() local x = find(h, "BeamOut"); if not x then return end; x.Enabled = true end)
  task.delay(2.4000, function() local x = find(h, "BeamOut"); x.Width0 = 0.1; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Width0 = 2.5}):Play() end)
  task.delay(2.4000, function() local x = find(h, "BeamOut"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.162, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Width1 = 5}):Play() end)
  task.delay(2.4000, function() local x = find(h, "BeamMid"); if not x then return end; x.Enabled = true end)
  task.delay(2.4000, function() local x = find(h, "BeamMid"); x.Width0 = 0.1; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Width0 = 1.7}):Play() end)
  task.delay(2.4000, function() local x = find(h, "BeamMid"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.162, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Width1 = 3.4}):Play() end)
  task.delay(2.4000, function() local x = find(h, "BeamCore"); if not x then return end; x.Enabled = true end)
  task.delay(2.4000, function() local x = find(h, "BeamCore"); x.Width0 = 0.1; TweenService:Create(x, TweenInfo.new(0.108, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Width0 = 0.65}):Play() end)
  task.delay(2.4000, function() local x = find(h, "BeamCore"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.162, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Width1 = 1.3}):Play() end)
  task.delay(2.4000, function() local x = find(h, "LampA.L"); if not x then return end; x.Brightness = 0.63 end)
  task.delay(2.4000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.25 end)
  task.delay(2.4000, function() if h.screen == false then return end; camfx("shake", {amp = 0.45, freq = 24, time = 1.218}) end)
  task.delay(2.4000, function() if h.screen == false then return end; camfx("fov", {by = 8, i = 0.06, o = 0.5}) end)
  task.delay(2.4270, function() local x = find(h, "Coil0"); local P = {Vector3.new(0.6, 5, -2), Vector3.new(0.559, 5.559, -3.286), Vector3.new(-0.264, 5.872, -4.571), Vector3.new(-1.318, 5.206, -5.857), Vector3.new(-1.547, 3.684, -7.143), Vector3.new(-0.432, 2.391, -8.429), Vector3.new(1.332, 2.472, -9.714), Vector3.new(2.293, 4, -11), Vector3.new(1.501, 5.739, -12.286), Vector3.new(-0.551, 6.129, -13.571), Vector3.new(-2.252, 4.656, -14.857), Vector3.new(-2.252, 2.344, -16.143), Vector3.new(-0.556, 0.848, -17.429), Vector3.new(1.559, 1.188, -18.714), Vector3.new(2.5, 3, -20)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.593, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4270, function() local x = find(h, "Coil0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.4270, function() local x = find(h, "Coil1"); local P = {Vector3.new(-0.6, 5, -2), Vector3.new(-0.559, 4.156, -3.286), Vector3.new(0.264, 3.557, -4.571), Vector3.new(1.318, 3.937, -5.857), Vector3.new(1.547, 5.173, -7.143), Vector3.new(0.432, 6.18, -8.429), Vector3.new(-1.332, 5.814, -9.714), Vector3.new(-2.293, 4, -11), Vector3.new(-1.501, 1.975, -12.286), Vector3.new(0.551, 1.3, -13.571), Vector3.new(2.252, 2.487, -14.857), Vector3.new(2.252, 4.513, -16.143), Vector3.new(0.556, 5.723, -17.429), Vector3.new(-1.559, 5.097, -18.714), Vector3.new(-2.5, 3, -20)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.593, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4270, function() local x = find(h, "Coil1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.4450, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(2.4675, function() local x = find(h, "LampA.L"); TweenService:Create(x, TweenInfo.new(1.69, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.5080, function() local x = find(h, "Hit.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5080, function() local x = find(h, "Hit.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5080, function() local x = find(h, "Hit.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5080, function() local x = find(h, "Hit.Bits"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5080, function() local x = find(h, "Hit.Streaks"); if x then if x:IsA("ParticleEmitter") then x:Emit(44) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5080, function() local x = find(h, "Hit.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5080, function() local x = find(h, "Grind.Spray"); if not x then return end; x.Rate = 52.7 end)
  task.delay(2.5080, function() local x = find(h, "Grind.Spray"); if not x then return end; x.Enabled = true task.delay(1.3345, function() local x = find(h, "Grind.Spray"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.5080, function() local x = find(h, "Crater"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5080, function() local x = find(h, "Crater"); x.Size = Vector3.new(5.5738, 0.05, 5.7905); TweenService:Create(x, TweenInfo.new(0.267, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(9.2897, 1.9328, 9.6508)}):Play() end)
  task.delay(2.5080, function() local x = find(h, "Crater"); TweenService:Create(x, TweenInfo.new(0.267, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0383, 0.4037, -19.9755, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387) or CFrame.new(0.0383, 0.4037, -19.9755, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387)}):Play() end)
  task.delay(2.5080, function() local x = find(h, "Chunk0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5080, function() toss(h, "Chunk0", Vector3.new(15.31, 27.51, -11.27), Vector3.new(-3.539, 0.611, 1.032)) end)
  task.delay(2.5080, function() local x = find(h, "Chunk1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5080, function() toss(h, "Chunk1", Vector3.new(-0.21, 23.45, 18.71), Vector3.new(6.736, 5.200, -2.942)) end)
  task.delay(2.5080, function() local x = find(h, "Chunk2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5080, function() toss(h, "Chunk2", Vector3.new(-9.9, 24.82, 5.77), Vector3.new(1.440, -6.934, 2.484)) end)
  task.delay(2.5080, function() local x = find(h, "Chunk3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5080, function() toss(h, "Chunk3", Vector3.new(18.45, 32.6, -0.02), Vector3.new(-1.868, 1.096, -6.855)) end)
  task.delay(2.5080, function() local x = find(h, "Chunk4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5080, function() toss(h, "Chunk4", Vector3.new(10.94, 32.76, 1.77), Vector3.new(5.022, -6.470, 6.225)) end)
  task.delay(2.5080, function() local x = find(h, "Chunk5"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5080, function() toss(h, "Chunk5", Vector3.new(-5.42, 35.95, 10.13), Vector3.new(-4.726, -6.303, 6.796)) end)
  task.delay(2.5080, function() local x = find(h, "Chunk6"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5080, function() toss(h, "Chunk6", Vector3.new(-0.74, 31.71, -18.37), Vector3.new(6.280, 1.821, 4.021)) end)
  task.delay(2.5080, function() local x = find(h, "Chunk7"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5080, function() toss(h, "Chunk7", Vector3.new(-1.29, 24.66, -17.25), Vector3.new(-1.343, -4.936, -1.717)) end)
  task.delay(2.5080, function() local x = find(h, "Chunk8"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5080, function() toss(h, "Chunk8", Vector3.new(17.3, 30.62, 3.98), Vector3.new(3.625, -1.907, 2.855)) end)
  task.delay(2.5080, function() local x = find(h, "Ring.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5080, function() local x = find(h, "Dome"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(2.5080, function() local x = find(h, "Dome"); TweenService:Create(x, TweenInfo.new(0.652, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(17, 7.65, 17)}):Play() end)
  task.delay(2.5080, function() local x = find(h, "DomeShell"); if not x then return end; x.Transparency = 0.6 end)
  task.delay(2.5080, function() local x = find(h, "DomeShell"); TweenService:Create(x, TweenInfo.new(0.652, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(15.3, 6.885, 15.3)}):Play() end)
  task.delay(2.5080, function() local x = find(h, "LampB.L"); if not x then return end; x.Brightness = 0.81 end)
  task.delay(2.5580, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.5755, function() local x = find(h, "LampB.L"); TweenService:Create(x, TweenInfo.new(2.247, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.6025, function() local x = find(h, "Ring.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6280, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.6430, function() local x = find(h, "Grind.A.Burst"); if not x then return end; x.Rate = 6.78 end)
  task.delay(2.6430, function() local x = find(h, "Grind.A.Burst"); if not x then return end; x.Enabled = true task.delay(1.112, function() local x = find(h, "Grind.A.Burst"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.6430, function() local x = find(h, "Dome"); TweenService:Create(x, TweenInfo.new(0.517, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.6430, function() local x = find(h, "DomeShell"); TweenService:Create(x, TweenInfo.new(0.517, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.6430, function() local x = find(h, "Burn.Fire"); if not x then return end; x.Rate = 60.23 end)
  task.delay(2.6430, function() local x = find(h, "Burn.Fire"); if not x then return end; x.Enabled = true task.delay(1.917, function() local x = find(h, "Burn.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.6680, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8580, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(2.8580, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.9850, function() local x = find(h, "Coil2"); local P = {Vector3.new(0.6, 5, -2), Vector3.new(0.559, 5.559, -3.286), Vector3.new(-0.264, 5.872, -4.571), Vector3.new(-1.318, 5.206, -5.857), Vector3.new(-1.547, 3.684, -7.143), Vector3.new(-0.432, 2.391, -8.429), Vector3.new(1.332, 2.472, -9.714), Vector3.new(2.293, 4, -11), Vector3.new(1.501, 5.739, -12.286), Vector3.new(-0.551, 6.129, -13.571), Vector3.new(-2.252, 4.656, -14.857), Vector3.new(-2.252, 2.344, -16.143), Vector3.new(-0.556, 0.848, -17.429), Vector3.new(1.559, 1.188, -18.714), Vector3.new(2.5, 3, -20)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.665, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9850, function() local x = find(h, "Coil2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.9850, function() local x = find(h, "Coil3"); local P = {Vector3.new(-0.6, 5, -2), Vector3.new(-0.559, 4.156, -3.286), Vector3.new(0.264, 3.557, -4.571), Vector3.new(1.318, 3.937, -5.857), Vector3.new(1.547, 5.173, -7.143), Vector3.new(0.432, 6.18, -8.429), Vector3.new(-1.332, 5.814, -9.714), Vector3.new(-2.293, 4, -11), Vector3.new(-1.501, 1.975, -12.286), Vector3.new(0.551, 1.3, -13.571), Vector3.new(2.252, 2.487, -14.857), Vector3.new(2.252, 4.513, -16.143), Vector3.new(0.556, 5.723, -17.429), Vector3.new(-1.559, 5.097, -18.714), Vector3.new(-2.5, 3, -20)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.665, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9850, function() local x = find(h, "Coil3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(3.0200, function() local x = find(h, "Coil0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.0200, function() local x = find(h, "Coil1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.4925, function() local x = find(h, "BeamDark"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.4925, function() local x = find(h, "BeamDark"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.4925, function() local x = find(h, "BeamOut"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.4925, function() local x = find(h, "BeamOut"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.4925, function() local x = find(h, "BeamMid"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.4925, function() local x = find(h, "BeamMid"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.4925, function() local x = find(h, "BeamCore"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.4925, function() local x = find(h, "BeamCore"); TweenService:Create(x, TweenInfo.new(0.42, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.4925, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Rate = 33.13 end)
  task.delay(3.4925, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Enabled = true task.delay(1.575, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(3.5800, function() local x = find(h, "L1"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.5800, function() local x = find(h, "L1"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.5800, function() local x = find(h, "L2"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.5800, function() local x = find(h, "L2"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.5800, function() local x = find(h, "L3"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.5800, function() local x = find(h, "L3"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.5800, function() local x = find(h, "L4"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.5800, function() local x = find(h, "L4"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.5800, function() local x = find(h, "L5"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.5800, function() local x = find(h, "L5"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.5800, function() local x = find(h, "L6"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(3.5800, function() local x = find(h, "L6"); TweenService:Create(x, TweenInfo.new(0.245, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(3.6500, function() local x = find(h, "Coil2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.6500, function() local x = find(h, "Coil3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.8425, function() local x = find(h, "N0"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8425, function() local x = find(h, "N1"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8425, function() local x = find(h, "L1"); if not x then return end; x.Enabled = false end)
  task.delay(3.8425, function() local x = find(h, "N2"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8425, function() local x = find(h, "L2"); if not x then return end; x.Enabled = false end)
  task.delay(3.8425, function() local x = find(h, "N3"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8425, function() local x = find(h, "L3"); if not x then return end; x.Enabled = false end)
  task.delay(3.8425, function() local x = find(h, "N4"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8425, function() local x = find(h, "L4"); if not x then return end; x.Enabled = false end)
  task.delay(3.8425, function() local x = find(h, "N5"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8425, function() local x = find(h, "L5"); if not x then return end; x.Enabled = false end)
  task.delay(3.8425, function() local x = find(h, "N6"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.8425, function() local x = find(h, "L6"); if not x then return end; x.Enabled = false end)
  task.delay(3.8425, function() local x = find(h, "Last.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.8425, function() local x = find(h, "Last.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.8425, function() local x = find(h, "Last.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.8425, function() local x = find(h, "Last.Bits"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.8425, function() local x = find(h, "Last.Streaks"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.8925, function() local x = find(h, "Late1Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9300, function() local x = find(h, "BeamDark"); if not x then return end; x.Enabled = false end)
  task.delay(3.9300, function() local x = find(h, "BeamOut"); if not x then return end; x.Enabled = false end)
  task.delay(3.9300, function() local x = find(h, "BeamMid"); if not x then return end; x.Enabled = false end)
  task.delay(3.9300, function() local x = find(h, "BeamCore"); if not x then return end; x.Enabled = false end)
  task.delay(3.9625, function() local x = find(h, "Late1.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9650, function() local x = find(h, "Iris0"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1, 0.042, 0.03)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris1"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1, 0.042, 0.03)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris2"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1, 0.042, 0.03)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris3"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1, 0.042, 0.03)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris4"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1, 0.042, 0.03)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris5"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1, 0.042, 0.03)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris6"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1, 0.042, 0.03)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris7"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1, 0.042, 0.03)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris8"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1, 0.042, 0.03)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris9"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1, 0.042, 0.03)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris0Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.104, 0.0437, 0.0312)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris1Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.104, 0.0437, 0.0312)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris2Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.104, 0.0437, 0.0312)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris3Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.104, 0.0437, 0.0312)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris4Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.104, 0.0437, 0.0312)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris5Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.104, 0.0437, 0.0312)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris6Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.104, 0.0437, 0.0312)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris7Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.104, 0.0437, 0.0312)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris8Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.104, 0.0437, 0.0312)}):Play() end)
  task.delay(3.9650, function() local x = find(h, "Iris9Glow"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.104, 0.0437, 0.0312)}):Play() end)
  task.delay(4.0025, function() local x = find(h, "Late1Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(4.1925, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(4.1925, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late1.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(4.2800, function() local x = find(h, "Iris0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris2"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris3"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris4"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris5"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris6"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris7"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris8"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris9"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris7Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris8Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.2800, function() local x = find(h, "Iris9Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.7266, function() local x = find(h, "Chunk0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0731, 0.0578, 0.0686)}):Play() end)
  task.delay(4.7502, function() local x = find(h, "Chunk3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0761, 0.0258, 0.0694)}):Play() end)
  task.delay(4.7814, function() local x = find(h, "Chunk4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0444, 0.0383, 0.0366)}):Play() end)
  task.delay(4.7922, function() local x = find(h, "Chunk6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0728, 0.0353, 0.0446)}):Play() end)
  task.delay(4.9140, function() local x = find(h, "Chunk8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1138, 0.0387, 0.1038)}):Play() end)
  task.delay(4.9541, function() local x = find(h, "Chunk2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0524, 0.0673, 0.0741)}):Play() end)
  task.delay(5.0675, function() local x = find(h, "Crater"); TweenService:Create(x, TweenInfo.new(2.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0383, -1.9157, -19.9755, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387) or CFrame.new(0.0383, -1.9157, -19.9755, -0.8387, 0, -0.5446, 0, 1, 0, 0.5446, 0, -0.8387)}):Play() end)
  task.delay(5.0910, function() local x = find(h, "Chunk5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0604, 0.0478, 0.0567)}):Play() end)
  task.delay(5.3905, function() local x = find(h, "Chunk1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.063, 0.0305, 0.0386)}):Play() end)
  task.delay(5.4094, function() local x = find(h, "Chunk7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0489, 0.0628, 0.069)}):Play() end)
  task.delay(6.6425, function() local x = find(h, "Chunk0"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6425, function() local x = find(h, "Chunk1"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6425, function() local x = find(h, "Chunk2"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6425, function() local x = find(h, "Chunk3"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6425, function() local x = find(h, "Chunk4"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6425, function() local x = find(h, "Chunk5"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6425, function() local x = find(h, "Chunk6"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6425, function() local x = find(h, "Chunk7"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.6425, function() local x = find(h, "Chunk8"); if not x then return end; x.Transparency = 1 end)
  task.delay(7.1675, function() local x = find(h, "Crater"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.64 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M