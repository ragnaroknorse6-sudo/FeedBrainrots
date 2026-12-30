-- HappyBurst: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "HappyBurst", DURATION = 2.72}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:glow_falloff", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:ring_cel_4x4", "sim:ring_paint_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:star5"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[HappyBurst] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[HappyBurst] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[HappyBurst] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[HappyBurst] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[HappyBurst] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = Instance.new("Part"); I[1].Name = "Pop"
  I[1]:SetAttribute("SimPath", "Pop")
  soft(I[1], "CFrame", CFrame.new(0, 4.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(0.9, 0.9, 0.9))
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
  soft(I[3], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.25, 0), NumberSequenceKeypoint.new(1, 3.375, 0)}))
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
  soft(I[4], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.53, 0), NumberSequenceKeypoint.new(1, 2.97, 0)}))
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
  soft(I[5], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.89, 0), NumberSequenceKeypoint.new(1, 3.6, 0)}))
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
  soft(I[6], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.495, 0.135), NumberSequenceKeypoint.new(0.6, 0.36, 0.09), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[6], "Speed", NumberRange.new(5.9761, 13.2802))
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
  soft(I[7], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0.135), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[7], "Speed", NumberRange.new(15.9362, 27.8884))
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
  soft(I[8], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.36, 0), NumberSequenceKeypoint.new(1, 0.99, 0)}))
  soft(I[8], "Speed", NumberRange.new(4.6481, 7.9681))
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
  soft(I[11], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.375, 0), NumberSequenceKeypoint.new(1, 5.5, 0)}))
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
  soft(I[12], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.825, 0), NumberSequenceKeypoint.new(1, 3.85, 0)}))
  soft(I[12], "Speed", NumberRange.new(0.0074, 0.0074))
  I[12].Texture = tex(assets, "sim:ring_cel_4x4")
  soft(I[12], "ZOffset", 0.2)
  I[12].Rate = 0
  I[12].Parent = I[10]
  I[13] = meshPart(assets, "sim:star5"); I[13].Name = "Star0"
  I[13]:SetAttribute("SimPath", "Star0")
  soft(I[13], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[13], "Size", Vector3.new(0.993, 0.9433, 0.3674))
  soft(I[13], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[13], "Material", Enum.Material.SmoothPlastic)
  pcall(function() I[13].DoubleSided = true end)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("Attachment"); I[14].Name = "T0"
  I[14]:SetAttribute("SimPath", "Star0.T0")
  soft(I[14], "CFrame", CFrame.new(0, 0.3475, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[14].Parent = I[13]
  I[15] = Instance.new("Attachment"); I[15].Name = "T1"
  I[15]:SetAttribute("SimPath", "Star0.T1")
  soft(I[15], "CFrame", CFrame.new(0, -0.3475, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[15].Parent = I[13]
  I[16] = Instance.new("Trail"); I[16].Name = "Trail"
  I[16]:SetAttribute("SimPath", "Star0.Trail")
  soft(I[16], "Brightness", 5)
  soft(I[16], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[16], "Enabled", true)
  soft(I[16], "FaceCamera", true)
  soft(I[16], "Lifetime", 0.332)
  soft(I[16], "LightEmission", 0.5)
  soft(I[16], "LightInfluence", 0)
  soft(I[16], "MinLength", 0.05)
  I[16].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[16], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[16], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[16].Parent = I[13]
  I[17] = meshPart(assets, "sim:star5"); I[17].Name = "Star0Glow"
  I[17]:SetAttribute("SimPath", "Star0Glow")
  soft(I[17], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[17], "Size", Vector3.new(1.0327, 0.9811, 0.3821))
  soft(I[17], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[17], "Material", Enum.Material.Neon)
  soft(I[17], "Transparency", 0.65)
  pcall(function() I[17].DoubleSided = true end)
  I[17].Anchored = true; I[17].CanCollide = false; I[17].CanQuery = false; I[17].CanTouch = false; I[17].CastShadow = false
  I[17].Parent = folder
  I[18] = meshPart(assets, "sim:star5"); I[18].Name = "Star1"
  I[18]:SetAttribute("SimPath", "Star1")
  soft(I[18], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[18], "Size", Vector3.new(0.9353, 0.8885, 0.3461))
  soft(I[18], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[18], "Material", Enum.Material.SmoothPlastic)
  soft(I[18], "Transparency", 1)
  pcall(function() I[18].DoubleSided = true end)
  I[18].Anchored = true; I[18].CanCollide = false; I[18].CanQuery = false; I[18].CanTouch = false; I[18].CastShadow = false
  I[18].Parent = folder
  I[19] = Instance.new("Attachment"); I[19].Name = "T0"
  I[19]:SetAttribute("SimPath", "Star1.T0")
  soft(I[19], "CFrame", CFrame.new(0, 0.3274, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[19].Parent = I[18]
  I[20] = Instance.new("Attachment"); I[20].Name = "T1"
  I[20]:SetAttribute("SimPath", "Star1.T1")
  soft(I[20], "CFrame", CFrame.new(0, -0.3274, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[20].Parent = I[18]
  I[21] = Instance.new("Trail"); I[21].Name = "Trail"
  I[21]:SetAttribute("SimPath", "Star1.Trail")
  soft(I[21], "Brightness", 5)
  soft(I[21], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[21], "Enabled", true)
  soft(I[21], "FaceCamera", true)
  soft(I[21], "Lifetime", 0.332)
  soft(I[21], "LightEmission", 0.5)
  soft(I[21], "LightInfluence", 0)
  soft(I[21], "MinLength", 0.05)
  I[21].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[21], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[21], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[21].Parent = I[18]
  I[22] = meshPart(assets, "sim:star5"); I[22].Name = "Star1Glow"
  I[22]:SetAttribute("SimPath", "Star1Glow")
  soft(I[22], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[22], "Size", Vector3.new(0.9727, 0.9241, 0.3599))
  soft(I[22], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[22], "Material", Enum.Material.Neon)
  soft(I[22], "Transparency", 1)
  pcall(function() I[22].DoubleSided = true end)
  I[22].Anchored = true; I[22].CanCollide = false; I[22].CanQuery = false; I[22].CanTouch = false; I[22].CastShadow = false
  I[22].Parent = folder
  I[23] = meshPart(assets, "sim:star5"); I[23].Name = "Star2"
  I[23]:SetAttribute("SimPath", "Star2")
  soft(I[23], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[23], "Size", Vector3.new(1.0286, 0.9772, 0.3806))
  soft(I[23], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[23], "Material", Enum.Material.SmoothPlastic)
  soft(I[23], "Transparency", 1)
  pcall(function() I[23].DoubleSided = true end)
  I[23].Anchored = true; I[23].CanCollide = false; I[23].CanQuery = false; I[23].CanTouch = false; I[23].CastShadow = false
  I[23].Parent = folder
  I[24] = Instance.new("Attachment"); I[24].Name = "T0"
  I[24]:SetAttribute("SimPath", "Star2.T0")
  soft(I[24], "CFrame", CFrame.new(0, 0.36, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[24].Parent = I[23]
  I[25] = Instance.new("Attachment"); I[25].Name = "T1"
  I[25]:SetAttribute("SimPath", "Star2.T1")
  soft(I[25], "CFrame", CFrame.new(0, -0.36, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[25].Parent = I[23]
  I[26] = Instance.new("Trail"); I[26].Name = "Trail"
  I[26]:SetAttribute("SimPath", "Star2.Trail")
  soft(I[26], "Brightness", 5)
  soft(I[26], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[26], "Enabled", true)
  soft(I[26], "FaceCamera", true)
  soft(I[26], "Lifetime", 0.332)
  soft(I[26], "LightEmission", 0.5)
  soft(I[26], "LightInfluence", 0)
  soft(I[26], "MinLength", 0.05)
  I[26].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[26], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[26], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[26].Parent = I[23]
  I[27] = meshPart(assets, "sim:star5"); I[27].Name = "Star2Glow"
  I[27]:SetAttribute("SimPath", "Star2Glow")
  soft(I[27], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[27], "Size", Vector3.new(1.0698, 1.0163, 0.3958))
  soft(I[27], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[27], "Material", Enum.Material.Neon)
  soft(I[27], "Transparency", 1)
  pcall(function() I[27].DoubleSided = true end)
  I[27].Anchored = true; I[27].CanCollide = false; I[27].CanQuery = false; I[27].CanTouch = false; I[27].CastShadow = false
  I[27].Parent = folder
  I[28] = meshPart(assets, "sim:star5"); I[28].Name = "Star3"
  I[28]:SetAttribute("SimPath", "Star3")
  soft(I[28], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[28], "Size", Vector3.new(1.2762, 1.2124, 0.4722))
  soft(I[28], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[28], "Material", Enum.Material.SmoothPlastic)
  soft(I[28], "Transparency", 1)
  pcall(function() I[28].DoubleSided = true end)
  I[28].Anchored = true; I[28].CanCollide = false; I[28].CanQuery = false; I[28].CanTouch = false; I[28].CastShadow = false
  I[28].Parent = folder
  I[29] = Instance.new("Attachment"); I[29].Name = "T0"
  I[29]:SetAttribute("SimPath", "Star3.T0")
  soft(I[29], "CFrame", CFrame.new(0, 0.4467, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[29].Parent = I[28]
  I[30] = Instance.new("Attachment"); I[30].Name = "T1"
  I[30]:SetAttribute("SimPath", "Star3.T1")
  soft(I[30], "CFrame", CFrame.new(0, -0.4467, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[30].Parent = I[28]
  I[31] = Instance.new("Trail"); I[31].Name = "Trail"
  I[31]:SetAttribute("SimPath", "Star3.Trail")
  soft(I[31], "Brightness", 5)
  soft(I[31], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[31], "Enabled", true)
  soft(I[31], "FaceCamera", true)
  soft(I[31], "Lifetime", 0.332)
  soft(I[31], "LightEmission", 0.5)
  soft(I[31], "LightInfluence", 0)
  soft(I[31], "MinLength", 0.05)
  I[31].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[31], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[31], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[31].Parent = I[28]
  I[32] = meshPart(assets, "sim:star5"); I[32].Name = "Star3Glow"
  I[32]:SetAttribute("SimPath", "Star3Glow")
  soft(I[32], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[32], "Size", Vector3.new(1.3272, 1.2609, 0.4911))
  soft(I[32], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[32], "Material", Enum.Material.Neon)
  soft(I[32], "Transparency", 1)
  pcall(function() I[32].DoubleSided = true end)
  I[32].Anchored = true; I[32].CanCollide = false; I[32].CanQuery = false; I[32].CanTouch = false; I[32].CastShadow = false
  I[32].Parent = folder
  I[33] = meshPart(assets, "sim:star5"); I[33].Name = "Star4"
  I[33]:SetAttribute("SimPath", "Star4")
  soft(I[33], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[33], "Size", Vector3.new(1.2036, 1.1434, 0.4453))
  soft(I[33], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[33], "Material", Enum.Material.SmoothPlastic)
  soft(I[33], "Transparency", 1)
  pcall(function() I[33].DoubleSided = true end)
  I[33].Anchored = true; I[33].CanCollide = false; I[33].CanQuery = false; I[33].CanTouch = false; I[33].CastShadow = false
  I[33].Parent = folder
  I[34] = Instance.new("Attachment"); I[34].Name = "T0"
  I[34]:SetAttribute("SimPath", "Star4.T0")
  soft(I[34], "CFrame", CFrame.new(0, 0.4213, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[34].Parent = I[33]
  I[35] = Instance.new("Attachment"); I[35].Name = "T1"
  I[35]:SetAttribute("SimPath", "Star4.T1")
  soft(I[35], "CFrame", CFrame.new(0, -0.4213, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[35].Parent = I[33]
  I[36] = Instance.new("Trail"); I[36].Name = "Trail"
  I[36]:SetAttribute("SimPath", "Star4.Trail")
  soft(I[36], "Brightness", 5)
  soft(I[36], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[36], "Enabled", true)
  soft(I[36], "FaceCamera", true)
  soft(I[36], "Lifetime", 0.332)
  soft(I[36], "LightEmission", 0.5)
  soft(I[36], "LightInfluence", 0)
  soft(I[36], "MinLength", 0.05)
  I[36].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[36], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[36], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[36].Parent = I[33]
  I[37] = meshPart(assets, "sim:star5"); I[37].Name = "Star4Glow"
  I[37]:SetAttribute("SimPath", "Star4Glow")
  soft(I[37], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[37], "Size", Vector3.new(1.2517, 1.1891, 0.4631))
  soft(I[37], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[37], "Material", Enum.Material.Neon)
  soft(I[37], "Transparency", 1)
  pcall(function() I[37].DoubleSided = true end)
  I[37].Anchored = true; I[37].CanCollide = false; I[37].CanQuery = false; I[37].CanTouch = false; I[37].CastShadow = false
  I[37].Parent = folder
  I[38] = meshPart(assets, "sim:star5"); I[38].Name = "Star5"
  I[38]:SetAttribute("SimPath", "Star5")
  soft(I[38], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[38], "Size", Vector3.new(1.4653, 1.3921, 0.5422))
  soft(I[38], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[38], "Material", Enum.Material.SmoothPlastic)
  soft(I[38], "Transparency", 1)
  pcall(function() I[38].DoubleSided = true end)
  I[38].Anchored = true; I[38].CanCollide = false; I[38].CanQuery = false; I[38].CanTouch = false; I[38].CastShadow = false
  I[38].Parent = folder
  I[39] = Instance.new("Attachment"); I[39].Name = "T0"
  I[39]:SetAttribute("SimPath", "Star5.T0")
  soft(I[39], "CFrame", CFrame.new(0, 0.5129, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[39].Parent = I[38]
  I[40] = Instance.new("Attachment"); I[40].Name = "T1"
  I[40]:SetAttribute("SimPath", "Star5.T1")
  soft(I[40], "CFrame", CFrame.new(0, -0.5129, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[40].Parent = I[38]
  I[41] = Instance.new("Trail"); I[41].Name = "Trail"
  I[41]:SetAttribute("SimPath", "Star5.Trail")
  soft(I[41], "Brightness", 5)
  soft(I[41], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[41], "Enabled", true)
  soft(I[41], "FaceCamera", true)
  soft(I[41], "Lifetime", 0.332)
  soft(I[41], "LightEmission", 0.5)
  soft(I[41], "LightInfluence", 0)
  soft(I[41], "MinLength", 0.05)
  I[41].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[41], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[41], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[41].Parent = I[38]
  I[42] = meshPart(assets, "sim:star5"); I[42].Name = "Star5Glow"
  I[42]:SetAttribute("SimPath", "Star5Glow")
  soft(I[42], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[42], "Size", Vector3.new(1.5239, 1.4477, 0.5639))
  soft(I[42], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[42], "Material", Enum.Material.Neon)
  soft(I[42], "Transparency", 1)
  pcall(function() I[42].DoubleSided = true end)
  I[42].Anchored = true; I[42].CanCollide = false; I[42].CanQuery = false; I[42].CanTouch = false; I[42].CastShadow = false
  I[42].Parent = folder
  I[43] = meshPart(assets, "sim:star5"); I[43].Name = "Star6"
  I[43]:SetAttribute("SimPath", "Star6")
  soft(I[43], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[43], "Size", Vector3.new(1.4088, 1.3384, 0.5213))
  soft(I[43], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[43], "Material", Enum.Material.SmoothPlastic)
  soft(I[43], "Transparency", 1)
  pcall(function() I[43].DoubleSided = true end)
  I[43].Anchored = true; I[43].CanCollide = false; I[43].CanQuery = false; I[43].CanTouch = false; I[43].CastShadow = false
  I[43].Parent = folder
  I[44] = Instance.new("Attachment"); I[44].Name = "T0"
  I[44]:SetAttribute("SimPath", "Star6.T0")
  soft(I[44], "CFrame", CFrame.new(0, 0.4931, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[44].Parent = I[43]
  I[45] = Instance.new("Attachment"); I[45].Name = "T1"
  I[45]:SetAttribute("SimPath", "Star6.T1")
  soft(I[45], "CFrame", CFrame.new(0, -0.4931, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[45].Parent = I[43]
  I[46] = Instance.new("Trail"); I[46].Name = "Trail"
  I[46]:SetAttribute("SimPath", "Star6.Trail")
  soft(I[46], "Brightness", 5)
  soft(I[46], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[46], "Enabled", true)
  soft(I[46], "FaceCamera", true)
  soft(I[46], "Lifetime", 0.332)
  soft(I[46], "LightEmission", 0.5)
  soft(I[46], "LightInfluence", 0)
  soft(I[46], "MinLength", 0.05)
  I[46].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[46], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[46], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[46].Parent = I[43]
  I[47] = meshPart(assets, "sim:star5"); I[47].Name = "Star6Glow"
  I[47]:SetAttribute("SimPath", "Star6Glow")
  soft(I[47], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[47], "Size", Vector3.new(1.4652, 1.3919, 0.5421))
  soft(I[47], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[47], "Material", Enum.Material.Neon)
  soft(I[47], "Transparency", 1)
  pcall(function() I[47].DoubleSided = true end)
  I[47].Anchored = true; I[47].CanCollide = false; I[47].CanQuery = false; I[47].CanTouch = false; I[47].CastShadow = false
  I[47].Parent = folder
  I[48] = meshPart(assets, "sim:star5"); I[48].Name = "Star7"
  I[48]:SetAttribute("SimPath", "Star7")
  soft(I[48], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[48], "Size", Vector3.new(1.0399, 0.9879, 0.3848))
  soft(I[48], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[48], "Material", Enum.Material.SmoothPlastic)
  soft(I[48], "Transparency", 1)
  pcall(function() I[48].DoubleSided = true end)
  I[48].Anchored = true; I[48].CanCollide = false; I[48].CanQuery = false; I[48].CanTouch = false; I[48].CastShadow = false
  I[48].Parent = folder
  I[49] = Instance.new("Attachment"); I[49].Name = "T0"
  I[49]:SetAttribute("SimPath", "Star7.T0")
  soft(I[49], "CFrame", CFrame.new(0, 0.364, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[49].Parent = I[48]
  I[50] = Instance.new("Attachment"); I[50].Name = "T1"
  I[50]:SetAttribute("SimPath", "Star7.T1")
  soft(I[50], "CFrame", CFrame.new(0, -0.364, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[50].Parent = I[48]
  I[51] = Instance.new("Trail"); I[51].Name = "Trail"
  I[51]:SetAttribute("SimPath", "Star7.Trail")
  soft(I[51], "Brightness", 5)
  soft(I[51], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[51], "Enabled", true)
  soft(I[51], "FaceCamera", true)
  soft(I[51], "Lifetime", 0.332)
  soft(I[51], "LightEmission", 0.5)
  soft(I[51], "LightInfluence", 0)
  soft(I[51], "MinLength", 0.05)
  I[51].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[51], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[51], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[51].Parent = I[48]
  I[52] = meshPart(assets, "sim:star5"); I[52].Name = "Star7Glow"
  I[52]:SetAttribute("SimPath", "Star7Glow")
  soft(I[52], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[52], "Size", Vector3.new(1.0815, 1.0275, 0.4002))
  soft(I[52], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[52], "Material", Enum.Material.Neon)
  soft(I[52], "Transparency", 1)
  pcall(function() I[52].DoubleSided = true end)
  I[52].Anchored = true; I[52].CanCollide = false; I[52].CanQuery = false; I[52].CanTouch = false; I[52].CastShadow = false
  I[52].Parent = folder
  I[53] = meshPart(assets, "sim:star5"); I[53].Name = "Star8"
  I[53]:SetAttribute("SimPath", "Star8")
  soft(I[53], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[53], "Size", Vector3.new(1.2113, 1.1508, 0.4482))
  soft(I[53], "Color", Color3.new(1, 0.88, 0.6))
  soft(I[53], "Material", Enum.Material.SmoothPlastic)
  soft(I[53], "Transparency", 1)
  pcall(function() I[53].DoubleSided = true end)
  I[53].Anchored = true; I[53].CanCollide = false; I[53].CanQuery = false; I[53].CanTouch = false; I[53].CastShadow = false
  I[53].Parent = folder
  I[54] = Instance.new("Attachment"); I[54].Name = "T0"
  I[54]:SetAttribute("SimPath", "Star8.T0")
  soft(I[54], "CFrame", CFrame.new(0, 0.424, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[54].Parent = I[53]
  I[55] = Instance.new("Attachment"); I[55].Name = "T1"
  I[55]:SetAttribute("SimPath", "Star8.T1")
  soft(I[55], "CFrame", CFrame.new(0, -0.424, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[55].Parent = I[53]
  I[56] = Instance.new("Trail"); I[56].Name = "Trail"
  I[56]:SetAttribute("SimPath", "Star8.Trail")
  soft(I[56], "Brightness", 5)
  soft(I[56], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[56], "Enabled", true)
  soft(I[56], "FaceCamera", true)
  soft(I[56], "Lifetime", 0.332)
  soft(I[56], "LightEmission", 0.5)
  soft(I[56], "LightInfluence", 0)
  soft(I[56], "MinLength", 0.05)
  I[56].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[56], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[56], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[56].Parent = I[53]
  I[57] = meshPart(assets, "sim:star5"); I[57].Name = "Star8Glow"
  I[57]:SetAttribute("SimPath", "Star8Glow")
  soft(I[57], "CFrame", CFrame.new(0, 4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[57], "Size", Vector3.new(1.2598, 1.1968, 0.4661))
  soft(I[57], "Color", Color3.new(1, 0.85, 0.55))
  soft(I[57], "Material", Enum.Material.Neon)
  soft(I[57], "Transparency", 1)
  pcall(function() I[57].DoubleSided = true end)
  I[57].Anchored = true; I[57].CanCollide = false; I[57].CanQuery = false; I[57].CanTouch = false; I[57].CastShadow = false
  I[57].Parent = folder
  I[58] = Instance.new("Part"); I[58].Name = "Twinkle"
  I[58]:SetAttribute("SimPath", "Twinkle")
  soft(I[58], "CFrame", CFrame.new(0, 4.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[58], "Size", Vector3.new(7, 4, 4))
  soft(I[58], "Transparency", 1)
  soft(I[58], "Shape", Enum.PartType.Ball)
  I[58].Anchored = true; I[58].CanCollide = false; I[58].CanQuery = false; I[58].CanTouch = false; I[58].CastShadow = false
  I[58].Parent = folder
  I[59] = Instance.new("ParticleEmitter"); I[59].Name = "Up"
  I[59]:SetAttribute("SimPath", "Twinkle.Up")
  soft(I[59], "Acceleration", Vector3.new(0, -1.045, 0))
  soft(I[59], "Brightness", 5)
  soft(I[59], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[59], "Enabled", false)
  soft(I[59], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[59], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[59], "FlipbookStartRandom", true)
  soft(I[59], "Lifetime", NumberRange.new(0.75, 1.35))
  soft(I[59], "LightEmission", 0.7)
  soft(I[59], "LightInfluence", 0)
  soft(I[59], "Rate", 0)
  soft(I[59], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[59], "Rotation", NumberRange.new(-20, 20))
  soft(I[59], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[59], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.25, 0.45, 0.1575), NumberSequenceKeypoint.new(0.5, 0.225, 0.09), NumberSequenceKeypoint.new(0.7, 0.405, 0.135), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[59], "Speed", NumberRange.new(0.2951, 1.1805))
  I[59].Texture = tex(assets, "sim:impact_star4_2x2")
  I[59].Rate = 0
  I[59].Parent = I[58]
  I[60] = Instance.new("Part"); I[60].Name = "Lamp"
  I[60]:SetAttribute("SimPath", "Lamp")
  soft(I[60], "CFrame", CFrame.new(0, 4, 1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[60], "Size", Vector3.new(1, 1, 1))
  soft(I[60], "Transparency", 1)
  I[60].Anchored = true; I[60].CanCollide = false; I[60].CanQuery = false; I[60].CanTouch = false; I[60].CastShadow = false
  I[60].Parent = folder
  I[61] = Instance.new("PointLight"); I[61].Name = "L"
  I[61]:SetAttribute("SimPath", "Lamp.L")
  soft(I[61], "Brightness", 0.45)
  soft(I[61], "Color", Color3.new(0.62, 0.66, 1))
  soft(I[61], "Enabled", true)
  soft(I[61], "Range", 16)
  I[61].Parent = I[60]
  I[62] = Instance.new("Part"); I[62].Name = "Late0"
  I[62]:SetAttribute("SimPath", "Late0")
  soft(I[62], "CFrame", CFrame.new(0, 1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[62], "Size", Vector3.new(7.2, 2.4, 7.2))
  soft(I[62], "Transparency", 1)
  I[62].Anchored = true; I[62].CanCollide = false; I[62].CanQuery = false; I[62].CanTouch = false; I[62].CastShadow = false
  I[62].Parent = folder
  I[63] = Instance.new("ParticleEmitter"); I[63].Name = "Mote"
  I[63]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[63], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[63], "Brightness", 6)
  soft(I[63], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.5, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[63], "Drag", 0.6)
  soft(I[63], "Enabled", true)
  soft(I[63], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[63], "LightEmission", 1)
  soft(I[63], "LightInfluence", 0)
  soft(I[63], "Rate", 0)
  soft(I[63], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[63], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.168, 0.064), NumberSequenceKeypoint.new(0.7, 0.12, 0.048), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[63], "Speed", NumberRange.new(0.4, 1.6))
  I[63].Texture = tex(assets, "sim:glow_soft")
  I[63].Rate = 0
  I[63].Parent = I[62]
  I[64] = Instance.new("ParticleEmitter"); I[64].Name = "Wink"
  I[64]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[64], "Brightness", 4)
  soft(I[64], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[64], "Enabled", true)
  soft(I[64], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[64], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[64], "FlipbookStartRandom", true)
  soft(I[64], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[64], "LightEmission", 0.9)
  soft(I[64], "LightInfluence", 0)
  soft(I[64], "Rate", 0)
  soft(I[64], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[64], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.6, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[64], "Speed", NumberRange.new(0.1, 0.1))
  I[64].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[64], "ZOffset", 2)
  I[64].Rate = 0
  I[64].Parent = I[62]
  I[65] = Instance.new("Part"); I[65].Name = "Late0Floor"
  I[65]:SetAttribute("SimPath", "Late0Floor")
  soft(I[65], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[65], "Size", Vector3.new(1, 1, 1))
  soft(I[65], "Transparency", 1)
  I[65].Anchored = true; I[65].CanCollide = false; I[65].CanQuery = false; I[65].CanTouch = false; I[65].CastShadow = false
  I[65].Parent = folder
  I[66] = Instance.new("Attachment"); I[66].Name = "A"
  I[66]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[66], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[66].Parent = I[65]
  I[67] = Instance.new("ParticleEmitter"); I[67].Name = "Ring"
  I[67]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[67], "Brightness", 4)
  soft(I[67], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[67], "Enabled", true)
  soft(I[67], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[67], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[67], "FlipbookBlendFrames", false)
  soft(I[67], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[67], "LightEmission", 0.4)
  soft(I[67], "LightInfluence", 0)
  soft(I[67], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[67], "Rate", 0)
  soft(I[67], "Rotation", NumberRange.new(0, 360))
  soft(I[67], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(0.4, 6.8, 0), NumberSequenceKeypoint.new(1, 9.6, 0)}))
  soft(I[67], "Speed", NumberRange.new(0.01, 0.01))
  I[67].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[67], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[67].Rate = 0
  I[67].Parent = I[66]
  I[68] = Instance.new("ParticleEmitter"); I[68].Name = "Pool"
  I[68]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[68], "Brightness", 2)
  soft(I[68], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[68], "Enabled", true)
  soft(I[68], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[68], "LightEmission", 0.8)
  soft(I[68], "LightInfluence", 0)
  soft(I[68], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[68], "Rate", 0)
  soft(I[68], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.8, 0), NumberSequenceKeypoint.new(1, 6.8, 0)}))
  soft(I[68], "Speed", NumberRange.new(0.01, 0.01))
  I[68].Texture = tex(assets, "sim:glow_falloff")
  soft(I[68], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[68].Rate = 0
  I[68].Parent = I[66]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star0.T0" then I[16].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star0.T1" then I[16].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star1.T0" then I[21].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star1.T1" then I[21].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star2.T0" then I[26].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star2.T1" then I[26].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star3.T0" then I[31].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star3.T1" then I[31].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star4.T0" then I[36].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star4.T1" then I[36].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star5.T0" then I[41].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star5.T1" then I[41].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star6.T0" then I[46].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star6.T1" then I[46].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star7.T0" then I[51].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star7.T1" then I[51].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star8.T0" then I[56].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Star8.T1" then I[56].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(4.5, 6, 12.5), Vector3.new(0, 4.2, 0)); cam.FieldOfView = 50 end
  task.delay(0.0000, function() local x = find(h, "Pop.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0000, function() local x = find(h, "Pop.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0000, function() local x = find(h, "Pop.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0000, function() local x = find(h, "Pop.Bits"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0000, function() local x = find(h, "Pop.Streaks"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0000, function() local x = find(h, "Pop.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0000, function() local x = find(h, "Ring.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0000, function() local x = find(h, "Star0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0000, function() local x = find(h, "Star0Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.0000, function() local x = find(h, "Star0"); local P = {Vector3.new(0, 4, 0), Vector3.new(2.437306159623633, 5.741218828159376, -0.1663068118229104), Vector3.new(4.431465744770241, 2.6447312968956256, -0.3326136236458208)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1741, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0000, function() local x = find(h, "Star0Glow"); local P = {Vector3.new(0, 4, 0), Vector3.new(2.437306159623633, 5.741218828159376, -0.1663068118229104), Vector3.new(4.431465744770241, 2.6447312968956256, -0.3326136236458208)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1741, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0000, function() local x = find(h, "Star0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1741); local ang = math.rad(256.353 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1741 then c:Disconnect() end end) end)
  task.delay(0.0000, function() local x = find(h, "Star0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.1741); local ang = math.rad(256.353 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.1741 then c:Disconnect() end end) end)
  task.delay(0.0000, function() local x = find(h, "Star0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0000, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 0.45 end)
  task.delay(0.0243, function() local x = find(h, "Star1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0243, function() local x = find(h, "Star1Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.0243, function() local x = find(h, "Star1"); local P = {Vector3.new(0, 4, 0), Vector3.new(2.3302991833677402, 7.018412583101142, 0.7840397210736585), Vector3.new(4.236907606123164, 3.411047549860686, 1.568079442147317)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3798, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0243, function() local x = find(h, "Star1Glow"); local P = {Vector3.new(0, 4, 0), Vector3.new(2.3302991833677402, 7.018412583101142, 0.7840397210736585), Vector3.new(4.236907606123164, 3.411047549860686, 1.568079442147317)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.3798, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0243, function() local x = find(h, "Star1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3798); local ang = math.rad(252.671 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.3798 then c:Disconnect() end end) end)
  task.delay(0.0243, function() local x = find(h, "Star1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.3798); local ang = math.rad(252.671 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.3798 then c:Disconnect() end end) end)
  task.delay(0.0243, function() local x = find(h, "Star1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0486, function() local x = find(h, "Star2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0486, function() local x = find(h, "Star2Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.0486, function() local x = find(h, "Star2"); local P = {Vector3.new(0, 4, 0), Vector3.new(1.5878040659379273, 7.85699313554729, -0.6301067321095518), Vector3.new(2.886916483523504, 3.914195881328374, -1.2602134642191036)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.5652, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0486, function() local x = find(h, "Star2Glow"); local P = {Vector3.new(0, 4, 0), Vector3.new(1.5878040659379273, 7.85699313554729, -0.6301067321095518), Vector3.new(2.886916483523504, 3.914195881328374, -1.2602134642191036)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.5652, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0486, function() local x = find(h, "Star2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5652); local ang = math.rad(250.054 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.5652 then c:Disconnect() end end) end)
  task.delay(0.0486, function() local x = find(h, "Star2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5652); local ang = math.rad(250.054 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.5652 then c:Disconnect() end end) end)
  task.delay(0.0486, function() local x = find(h, "Star2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0500, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0675, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(0.99, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Brightness = 0}):Play() end)
  task.delay(0.0729, function() local x = find(h, "Star3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0729, function() local x = find(h, "Star3Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.0729, function() local x = find(h, "Star3"); local P = {Vector3.new(0, 4, 0), Vector3.new(0.9768339786326666, 8.496725772753397, -0.30424006832074313), Vector3.new(1.776061779332121, 4.298035463652038, -0.6084801366414863)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4868, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0729, function() local x = find(h, "Star3Glow"); local P = {Vector3.new(0, 4, 0), Vector3.new(0.9768339786326666, 8.496725772753397, -0.30424006832074313), Vector3.new(1.776061779332121, 4.298035463652038, -0.6084801366414863)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4868, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0729, function() local x = find(h, "Star3"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4868); local ang = math.rad(249.428 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.4868 then c:Disconnect() end end) end)
  task.delay(0.0729, function() local x = find(h, "Star3Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4868); local ang = math.rad(249.428 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.4868 then c:Disconnect() end end) end)
  task.delay(0.0729, function() local x = find(h, "Star3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0945, function() local x = find(h, "Ring.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.0972, function() local x = find(h, "Star4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.0972, function() local x = find(h, "Star4Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.0972, function() local x = find(h, "Star4"); local P = {Vector3.new(0, 4, 0), Vector3.new(1.4553537567642413e-16, 9.369363013951808, 0.2747223304263573), Vector3.new(2.6460977395713477e-16, 4.821617808371085, 0.5494446608527146)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2516, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0972, function() local x = find(h, "Star4Glow"); local P = {Vector3.new(0, 4, 0), Vector3.new(1.4553537567642413e-16, 9.369363013951808, 0.2747223304263573), Vector3.new(2.6460977395713477e-16, 4.821617808371085, 0.5494446608527146)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2516, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0972, function() local x = find(h, "Star4"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.2516); local ang = math.rad(249.815 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.2516 then c:Disconnect() end end) end)
  task.delay(0.0972, function() local x = find(h, "Star4Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.2516); local ang = math.rad(249.815 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.2516 then c:Disconnect() end end) end)
  task.delay(0.0972, function() local x = find(h, "Star4.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1200, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(21) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.1215, function() local x = find(h, "Star5"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1215, function() local x = find(h, "Star5Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.1215, function() local x = find(h, "Star5"); local P = {Vector3.new(0, 4, 0), Vector3.new(-0.8430619856028918, 9.629618216449103, 0.5086126192269822), Vector3.new(-1.5328399738234395, 4.977770929869461, 1.0172252384539644)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.5487, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1215, function() local x = find(h, "Star5Glow"); local P = {Vector3.new(0, 4, 0), Vector3.new(-0.8430619856028918, 9.629618216449103, 0.5086126192269822), Vector3.new(-1.5328399738234395, 4.977770929869461, 1.0172252384539644)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.5487, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1215, function() local x = find(h, "Star5"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5487); local ang = math.rad(-246.819 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.5487 then c:Disconnect() end end) end)
  task.delay(0.1215, function() local x = find(h, "Star5Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5487); local ang = math.rad(-246.819 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.5487 then c:Disconnect() end end) end)
  task.delay(0.1215, function() local x = find(h, "Star5.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1458, function() local x = find(h, "Star6"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1458, function() local x = find(h, "Star6Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.1458, function() local x = find(h, "Star6"); local P = {Vector3.new(0, 4, 0), Vector3.new(-1.8941474699051064, 8.353996346397276, 0.6117075838060639), Vector3.new(-3.443904490736557, 4.212397807838365, 1.2234151676121279)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4106, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1458, function() local x = find(h, "Star6Glow"); local P = {Vector3.new(0, 4, 0), Vector3.new(-1.8941474699051064, 8.353996346397276, 0.6117075838060639), Vector3.new(-3.443904490736557, 4.212397807838365, 1.2234151676121279)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4106, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1458, function() local x = find(h, "Star6"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4106); local ang = math.rad(246.263 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.4106 then c:Disconnect() end end) end)
  task.delay(0.1458, function() local x = find(h, "Star6Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4106); local ang = math.rad(246.263 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.4106 then c:Disconnect() end end) end)
  task.delay(0.1458, function() local x = find(h, "Star6.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1600, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.1701, function() local x = find(h, "Star7"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1701, function() local x = find(h, "Star7Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.1701, function() local x = find(h, "Star7"); local P = {Vector3.new(0, 4, 0), Vector3.new(-2.247792184499509, 7.0174326431074405, -0.07780417011594065), Vector3.new(-4.086894880908198, 3.4104595858644644, -0.1556083402318813)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.309, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1701, function() local x = find(h, "Star7Glow"); local P = {Vector3.new(0, 4, 0), Vector3.new(-2.247792184499509, 7.0174326431074405, -0.07780417011594065), Vector3.new(-4.086894880908198, 3.4104595858644644, -0.1556083402318813)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.309, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1701, function() local x = find(h, "Star7"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.309); local ang = math.rad(-245.427 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.309 then c:Disconnect() end end) end)
  task.delay(0.1701, function() local x = find(h, "Star7Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.309); local ang = math.rad(-245.427 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.309 then c:Disconnect() end end) end)
  task.delay(0.1701, function() local x = find(h, "Star7.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1944, function() local x = find(h, "Star8"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.1944, function() local x = find(h, "Star8Glow"); if not x then return end; x.Transparency = 0.65 end)
  task.delay(0.1944, function() local x = find(h, "Star8"); local P = {Vector3.new(0, 4, 0), Vector3.new(-2.320584858084757, 5.860810866240515, 0.7959551725439216), Vector3.new(-4.219245196517739, 2.716486519744309, 1.5919103450878431)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4861, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1944, function() local x = find(h, "Star8Glow"); local P = {Vector3.new(0, 4, 0), Vector3.new(-2.320584858084757, 5.860810866240515, 0.7959551725439216), Vector3.new(-4.219245196517739, 2.716486519744309, 1.5919103450878431)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.4861, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Sine, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1944, function() local x = find(h, "Star8"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4861); local ang = math.rad(243.617 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.4861 then c:Disconnect() end end) end)
  task.delay(0.1944, function() local x = find(h, "Star8Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.4861); local ang = math.rad(243.617 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, 0, -prev) end; local out = base * CFrame.Angles(0, 0, ang); x.CFrame = out; last = out; prev = ang; if a >= 1.4861 then c:Disconnect() end end) end)
  task.delay(0.1944, function() local x = find(h, "Star8.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.2700, function() local x = find(h, "Twinkle.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.3500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(0.3500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6097, function() local x = find(h, "Star0"); TweenService:Create(x, TweenInfo.new(0.5643, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0993, 0.0943, 0.0367)}):Play() end)
  task.delay(0.6097, function() local x = find(h, "Star0Glow"); TweenService:Create(x, TweenInfo.new(0.5643, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1033, 0.0981, 0.0382)}):Play() end)
  task.delay(0.6200, function() local x = find(h, "Twinkle.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7504, function() local x = find(h, "Star1"); TweenService:Create(x, TweenInfo.new(0.6537, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0935, 0.0889, 0.0346)}):Play() end)
  task.delay(0.7504, function() local x = find(h, "Star1Glow"); TweenService:Create(x, TweenInfo.new(0.6537, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0973, 0.0924, 0.036)}):Play() end)
  task.delay(0.7624, function() local x = find(h, "Star4"); TweenService:Create(x, TweenInfo.new(0.5863, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1204, 0.1143, 0.0445)}):Play() end)
  task.delay(0.7624, function() local x = find(h, "Star4Glow"); TweenService:Create(x, TweenInfo.new(0.5863, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1252, 0.1189, 0.0463)}):Play() end)
  task.delay(0.8643, function() local x = find(h, "Star3"); TweenService:Create(x, TweenInfo.new(0.6953, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1276, 0.1212, 0.0472)}):Play() end)
  task.delay(0.8643, function() local x = find(h, "Star3Glow"); TweenService:Create(x, TweenInfo.new(0.6953, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1327, 0.1261, 0.0491)}):Play() end)
  task.delay(0.8767, function() local x = find(h, "Star7"); TweenService:Create(x, TweenInfo.new(0.6024, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.104, 0.0988, 0.0385)}):Play() end)
  task.delay(0.8767, function() local x = find(h, "Star7Glow"); TweenService:Create(x, TweenInfo.new(0.6024, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1082, 0.1027, 0.04)}):Play() end)
  task.delay(0.8799, function() local x = find(h, "Star2"); TweenService:Create(x, TweenInfo.new(0.7338, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1029, 0.0977, 0.0381)}):Play() end)
  task.delay(0.8799, function() local x = find(h, "Star2Glow"); TweenService:Create(x, TweenInfo.new(0.7338, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.107, 0.1016, 0.0396)}):Play() end)
  task.delay(0.9051, function() local x = find(h, "Star6"); TweenService:Create(x, TweenInfo.new(0.6513, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1409, 0.1338, 0.0521)}):Play() end)
  task.delay(0.9051, function() local x = find(h, "Star6Glow"); TweenService:Create(x, TweenInfo.new(0.6513, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1465, 0.1392, 0.0542)}):Play() end)
  task.delay(0.9536, function() local x = find(h, "Star5"); TweenService:Create(x, TweenInfo.new(0.7167, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1465, 0.1392, 0.0542)}):Play() end)
  task.delay(0.9536, function() local x = find(h, "Star5Glow"); TweenService:Create(x, TweenInfo.new(0.7167, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1524, 0.1448, 0.0564)}):Play() end)
  task.delay(0.9700, function() local x = find(h, "Twinkle.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0017, function() local x = find(h, "Star8"); TweenService:Create(x, TweenInfo.new(0.6788, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.1211, 0.1151, 0.0448)}):Play() end)
  task.delay(1.0017, function() local x = find(h, "Star8Glow"); TweenService:Create(x, TweenInfo.new(0.6788, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.126, 0.1197, 0.0466)}):Play() end)
  task.delay(1.1740, function() local x = find(h, "Star0"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.1740, function() local x = find(h, "Star0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.1740, function() local x = find(h, "Star0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.3487, function() local x = find(h, "Star4"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.3487, function() local x = find(h, "Star4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.3487, function() local x = find(h, "Star4.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.4042, function() local x = find(h, "Star1"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.4042, function() local x = find(h, "Star1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.4042, function() local x = find(h, "Star1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.4791, function() local x = find(h, "Star7"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.4791, function() local x = find(h, "Star7Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.4791, function() local x = find(h, "Star7.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.5564, function() local x = find(h, "Star6"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.5564, function() local x = find(h, "Star6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.5564, function() local x = find(h, "Star6.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.5598, function() local x = find(h, "Star3"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.5598, function() local x = find(h, "Star3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.5598, function() local x = find(h, "Star3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.6138, function() local x = find(h, "Star2"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.6138, function() local x = find(h, "Star2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.6138, function() local x = find(h, "Star2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.6702, function() local x = find(h, "Star5"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.6702, function() local x = find(h, "Star5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.6702, function() local x = find(h, "Star5.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.6805, function() local x = find(h, "Star8"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.6805, function() local x = find(h, "Star8Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.6805, function() local x = find(h, "Star8.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.72 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M