-- EvolveBabyToGrown: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "EvolveBabyToGrown", DURATION = 5.67}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:glow_falloff", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_cel_4x4", "sim:ring_paint_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:dome", "sim:rock_3"}}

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
  I[1] = Instance.new("Part"); I[1].Name = "Ring0"
  I[1]:SetAttribute("SimPath", "Ring0")
  soft(I[1], "CFrame", CFrame.new(5, 0.791, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[1], "Transparency", 1)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("Attachment"); I[2].Name = "T0"
  I[2]:SetAttribute("SimPath", "Ring0.T0")
  soft(I[2], "CFrame", CFrame.new(0, 1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[2].Parent = I[1]
  I[3] = Instance.new("Attachment"); I[3].Name = "T1"
  I[3]:SetAttribute("SimPath", "Ring0.T1")
  soft(I[3], "CFrame", CFrame.new(0, -1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[3].Parent = I[1]
  I[4] = Instance.new("Trail"); I[4].Name = "Trail"
  I[4]:SetAttribute("SimPath", "Ring0.Trail")
  soft(I[4], "Brightness", 5)
  soft(I[4], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[4], "Enabled", true)
  soft(I[4], "FaceCamera", true)
  soft(I[4], "Lifetime", 0.558)
  soft(I[4], "LightEmission", 0.4)
  soft(I[4], "LightInfluence", 0)
  soft(I[4], "MinLength", 0.05)
  I[4].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[4], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[4], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[4].Parent = I[1]
  I[5] = Instance.new("Attachment"); I[5].Name = "H"
  I[5]:SetAttribute("SimPath", "Ring0.H")
  soft(I[5], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[5].Parent = I[1]
  I[6] = Instance.new("ParticleEmitter"); I[6].Name = "Head"
  I[6]:SetAttribute("SimPath", "Ring0.H.Head")
  soft(I[6], "Brightness", 4)
  soft(I[6], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[6], "Enabled", true)
  soft(I[6], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[6], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[6], "FlipbookStartRandom", true)
  soft(I[6], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[6], "LightEmission", 1)
  soft(I[6], "LightInfluence", 0)
  soft(I[6], "LockedToPart", true)
  soft(I[6], "Rate", 30)
  soft(I[6], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.6, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  soft(I[6], "Speed", NumberRange.new(0, 0))
  I[6].Texture = tex(assets, "sim:impact_star4_2x2")
  I[6].Rate = 30
  I[6].Parent = I[5]
  I[7] = Instance.new("Part"); I[7].Name = "Ring1"
  I[7]:SetAttribute("SimPath", "Ring1")
  soft(I[7], "CFrame", CFrame.new(-2.5, 1.4, 4.33, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[7], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[7], "Transparency", 1)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("Attachment"); I[8].Name = "T0"
  I[8]:SetAttribute("SimPath", "Ring1.T0")
  soft(I[8], "CFrame", CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[8].Parent = I[7]
  I[9] = Instance.new("Attachment"); I[9].Name = "T1"
  I[9]:SetAttribute("SimPath", "Ring1.T1")
  soft(I[9], "CFrame", CFrame.new(0, -0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[9].Parent = I[7]
  I[10] = Instance.new("Trail"); I[10].Name = "Trail"
  I[10]:SetAttribute("SimPath", "Ring1.Trail")
  soft(I[10], "Brightness", 5)
  soft(I[10], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[10], "Enabled", true)
  soft(I[10], "FaceCamera", true)
  soft(I[10], "Lifetime", 0.558)
  soft(I[10], "LightEmission", 0.4)
  soft(I[10], "LightInfluence", 0)
  soft(I[10], "MinLength", 0.05)
  I[10].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[10], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[10], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[10].Parent = I[7]
  I[11] = Instance.new("Attachment"); I[11].Name = "H"
  I[11]:SetAttribute("SimPath", "Ring1.H")
  soft(I[11], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[11].Parent = I[7]
  I[12] = Instance.new("ParticleEmitter"); I[12].Name = "Head"
  I[12]:SetAttribute("SimPath", "Ring1.H.Head")
  soft(I[12], "Brightness", 4)
  soft(I[12], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[12], "Enabled", true)
  soft(I[12], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[12], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[12], "FlipbookStartRandom", true)
  soft(I[12], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[12], "LightEmission", 1)
  soft(I[12], "LightInfluence", 0)
  soft(I[12], "LockedToPart", true)
  soft(I[12], "Rate", 30)
  soft(I[12], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 0.9, 0)}))
  soft(I[12], "Speed", NumberRange.new(0, 0))
  I[12].Texture = tex(assets, "sim:impact_star4_2x2")
  I[12].Rate = 30
  I[12].Parent = I[11]
  I[13] = Instance.new("Part"); I[13].Name = "Ring2"
  I[13]:SetAttribute("SimPath", "Ring2")
  soft(I[13], "CFrame", CFrame.new(-2.5, 1.095, -4.33, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[13], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[13], "Transparency", 1)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("Attachment"); I[14].Name = "T0"
  I[14]:SetAttribute("SimPath", "Ring2.T0")
  soft(I[14], "CFrame", CFrame.new(0, 0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[14].Parent = I[13]
  I[15] = Instance.new("Attachment"); I[15].Name = "T1"
  I[15]:SetAttribute("SimPath", "Ring2.T1")
  soft(I[15], "CFrame", CFrame.new(0, -0.55, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[15].Parent = I[13]
  I[16] = Instance.new("Trail"); I[16].Name = "Trail"
  I[16]:SetAttribute("SimPath", "Ring2.Trail")
  soft(I[16], "Brightness", 5)
  soft(I[16], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[16], "Enabled", true)
  soft(I[16], "FaceCamera", true)
  soft(I[16], "Lifetime", 0.558)
  soft(I[16], "LightEmission", 0.4)
  soft(I[16], "LightInfluence", 0)
  soft(I[16], "MinLength", 0.05)
  I[16].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[16], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[16], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[16].Parent = I[13]
  I[17] = Instance.new("Attachment"); I[17].Name = "H"
  I[17]:SetAttribute("SimPath", "Ring2.H")
  soft(I[17], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[17].Parent = I[13]
  I[18] = Instance.new("ParticleEmitter"); I[18].Name = "Head"
  I[18]:SetAttribute("SimPath", "Ring2.H.Head")
  soft(I[18], "Brightness", 4)
  soft(I[18], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[18], "Enabled", true)
  soft(I[18], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[18], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[18], "FlipbookStartRandom", true)
  soft(I[18], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[18], "LightEmission", 1)
  soft(I[18], "LightInfluence", 0)
  soft(I[18], "LockedToPart", true)
  soft(I[18], "Rate", 30)
  soft(I[18], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.88, 0), NumberSequenceKeypoint.new(1, 0.66, 0)}))
  soft(I[18], "Speed", NumberRange.new(0, 0))
  I[18].Texture = tex(assets, "sim:impact_star4_2x2")
  I[18].Rate = 30
  I[18].Parent = I[17]
  I[19] = Instance.new("Part"); I[19].Name = "Dust"
  I[19]:SetAttribute("SimPath", "Dust")
  soft(I[19], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[19], "Size", Vector3.new(8, 0.4, 8))
  soft(I[19], "Transparency", 1)
  I[19].Anchored = true; I[19].CanCollide = false; I[19].CanQuery = false; I[19].CanTouch = false; I[19].CastShadow = false
  I[19].Parent = folder
  I[20] = Instance.new("ParticleEmitter"); I[20].Name = "Kick"
  I[20]:SetAttribute("SimPath", "Dust.Kick")
  soft(I[20], "Brightness", 3.5)
  soft(I[20], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.6, 0.65, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.35, 0.3, 0.7))}))
  soft(I[20], "Drag", 2.213)
  soft(I[20], "Enabled", true)
  soft(I[20], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[20], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[20], "FlipbookBlendFrames", false)
  soft(I[20], "Lifetime", NumberRange.new(0.6, 1.05))
  soft(I[20], "LightInfluence", 0.1)
  soft(I[20], "Rate", 0)
  soft(I[20], "Rotation", NumberRange.new(0, 360))
  soft(I[20], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[20], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[20], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  soft(I[20], "Speed", NumberRange.new(2.9512, 6.6401))
  I[20].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[20], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[20].Rate = 0
  I[20].Parent = I[19]
  I[21] = Instance.new("Part"); I[21].Name = "Pull"
  I[21]:SetAttribute("SimPath", "Pull")
  soft(I[21], "CFrame", CFrame.new(0, 2.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[21], "Size", Vector3.new(12, 12, 12))
  soft(I[21], "Transparency", 1)
  soft(I[21], "Shape", Enum.PartType.Ball)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = Instance.new("ParticleEmitter"); I[22].Name = "Pull"
  I[22]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[22], "Brightness", 6)
  soft(I[22], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[22], "Enabled", true)
  soft(I[22], "Lifetime", NumberRange.new(0.33, 0.51))
  soft(I[22], "LightEmission", 1)
  soft(I[22], "LightInfluence", 0)
  soft(I[22], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[22], "Rate", 0)
  soft(I[22], "Rotation", NumberRange.new(90, 90))
  soft(I[22], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[22], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[22], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[22], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.45, 0.15), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[22], "Speed", NumberRange.new(9.7388, 13.2802))
  I[22].Texture = tex(assets, "sim:spark_needle")
  I[22].Rate = 0
  I[22].Parent = I[21]
  I[23] = Instance.new("Part"); I[23].Name = "Pop"
  I[23]:SetAttribute("SimPath", "Pop")
  soft(I[23], "CFrame", CFrame.new(0, 2.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[23], "Size", Vector3.new(2, 2, 2))
  soft(I[23], "Transparency", 1)
  soft(I[23], "Shape", Enum.PartType.Ball)
  I[23].Anchored = true; I[23].CanCollide = false; I[23].CanQuery = false; I[23].CanTouch = false; I[23].CastShadow = false
  I[23].Parent = folder
  I[24] = Instance.new("Attachment"); I[24].Name = "A"
  I[24]:SetAttribute("SimPath", "Pop.A")
  soft(I[24], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[24].Parent = I[23]
  I[25] = Instance.new("ParticleEmitter"); I[25].Name = "Flash"
  I[25]:SetAttribute("SimPath", "Pop.A.Flash")
  soft(I[25], "Brightness", 5)
  soft(I[25], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[25], "Enabled", true)
  soft(I[25], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[25], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[25], "FlipbookStartRandom", true)
  soft(I[25], "Lifetime", NumberRange.new(0.08, 0.08))
  soft(I[25], "LightEmission", 1)
  soft(I[25], "LightInfluence", 0)
  soft(I[25], "Rate", 0)
  soft(I[25], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 5, 0), NumberSequenceKeypoint.new(1, 7.5, 0)}))
  soft(I[25], "Speed", NumberRange.new(0, 0))
  I[25].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[25], "ZOffset", 4)
  I[25].Rate = 0
  I[25].Parent = I[24]
  I[26] = Instance.new("ParticleEmitter"); I[26].Name = "Burst"
  I[26]:SetAttribute("SimPath", "Pop.A.Burst")
  soft(I[26], "Brightness", 9)
  soft(I[26], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.6, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[26], "Enabled", true)
  soft(I[26], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[26], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[26], "FlipbookBlendFrames", false)
  soft(I[26], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[26], "LightInfluence", 0)
  soft(I[26], "Rate", 0)
  soft(I[26], "Rotation", NumberRange.new(0, 360))
  soft(I[26], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.4, 0), NumberSequenceKeypoint.new(1, 6.6, 0)}))
  soft(I[26], "Speed", NumberRange.new(0, 0))
  I[26].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[26], "ZOffset", 2)
  I[26].Rate = 0
  I[26].Parent = I[24]
  I[27] = Instance.new("ParticleEmitter"); I[27].Name = "Dark"
  I[27]:SetAttribute("SimPath", "Pop.A.Dark")
  soft(I[27], "Brightness", 3)
  soft(I[27], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.03, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.03, 0.14))}))
  soft(I[27], "Enabled", true)
  soft(I[27], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[27], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[27], "FlipbookBlendFrames", false)
  soft(I[27], "Lifetime", NumberRange.new(0.54, 0.54))
  soft(I[27], "LightInfluence", 0)
  soft(I[27], "Rate", 0)
  soft(I[27], "Rotation", NumberRange.new(0, 360))
  soft(I[27], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.2, 0), NumberSequenceKeypoint.new(1, 8, 0)}))
  soft(I[27], "Speed", NumberRange.new(0, 0))
  I[27].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[27], "ZOffset", 1)
  I[27].Rate = 0
  I[27].Parent = I[24]
  I[28] = Instance.new("ParticleEmitter"); I[28].Name = "Bits"
  I[28]:SetAttribute("SimPath", "Pop.Bits")
  soft(I[28], "Acceleration", Vector3.new(0, -7.318, 0))
  soft(I[28], "Brightness", 5)
  soft(I[28], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[28], "Drag", 2.213)
  soft(I[28], "Enabled", true)
  soft(I[28], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[28], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[28], "FlipbookStartRandom", true)
  soft(I[28], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[28], "LightEmission", 0.6)
  soft(I[28], "LightInfluence", 0)
  soft(I[28], "Rate", 0)
  soft(I[28], "RotSpeed", NumberRange.new(-173.3333, 173.3333))
  soft(I[28], "Rotation", NumberRange.new(0, 360))
  soft(I[28], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[28], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.1, 0.3), NumberSequenceKeypoint.new(0.6, 0.8, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[28], "Speed", NumberRange.new(13.2802, 29.5115))
  I[28].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[28], "ZOffset", 3)
  I[28].Rate = 0
  I[28].Parent = I[23]
  I[29] = Instance.new("ParticleEmitter"); I[29].Name = "Streaks"
  I[29]:SetAttribute("SimPath", "Pop.Streaks")
  soft(I[29], "Brightness", 5)
  soft(I[29], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[29], "Drag", 2.951)
  soft(I[29], "Enabled", true)
  soft(I[29], "Lifetime", NumberRange.new(0.24, 0.48))
  soft(I[29], "LightEmission", 1)
  soft(I[29], "LightInfluence", 0)
  soft(I[29], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[29], "Rate", 0)
  soft(I[29], "Rotation", NumberRange.new(90, 90))
  soft(I[29], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[29], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0.3), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[29], "Speed", NumberRange.new(35.4138, 61.9742))
  soft(I[29], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(1, 1.4, 0)}))
  I[29].Texture = tex(assets, "sim:spark_needle")
  I[29].Rate = 0
  I[29].Parent = I[23]
  I[30] = Instance.new("ParticleEmitter"); I[30].Name = "Puffs"
  I[30]:SetAttribute("SimPath", "Pop.Puffs")
  soft(I[30], "Brightness", 4)
  soft(I[30], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.8, 0.78, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.42, 0.36, 0.75))}))
  soft(I[30], "Drag", 2.951)
  soft(I[30], "Enabled", true)
  soft(I[30], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[30], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[30], "FlipbookBlendFrames", false)
  soft(I[30], "Lifetime", NumberRange.new(0.525, 0.9))
  soft(I[30], "LightInfluence", 0.1)
  soft(I[30], "Rate", 0)
  soft(I[30], "Rotation", NumberRange.new(0, 360))
  soft(I[30], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[30], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[30], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(1, 2.2, 0)}))
  soft(I[30], "Speed", NumberRange.new(10.329, 17.7069))
  I[30].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[30], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0), NumberSequenceKeypoint.new(0.6, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[30].Rate = 0
  I[30].Parent = I[23]
  I[31] = meshPart(assets, "sim:dome"); I[31].Name = "Dome"
  I[31]:SetAttribute("SimPath", "Dome")
  soft(I[31], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[31], "Size", Vector3.new(2, 1, 2))
  soft(I[31], "Color", Color3.new(1, 1, 1))
  soft(I[31], "Material", Enum.Material.SmoothPlastic)
  soft(I[31], "Transparency", 1)
  pcall(function() I[31].DoubleSided = true end)
  I[31].Anchored = true; I[31].CanCollide = false; I[31].CanQuery = false; I[31].CanTouch = false; I[31].CastShadow = false
  I[31].Parent = folder
  I[32] = Instance.new("SurfaceAppearance"); I[32].Name = "Look"
  I[32]:SetAttribute("SimPath", "Dome.Look")
  soft(I[32], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[32], "Color", Color3.new(0.28, 0.52, 1))
  I[32].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[32], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[32], "EmissiveStrength", 3)
  soft(I[32], "EmissiveTint", Color3.new(0.7, 0.8, 1))
  I[32].Parent = I[31]
  I[33] = meshPart(assets, "sim:dome"); I[33].Name = "DomeShell"
  I[33]:SetAttribute("SimPath", "DomeShell")
  soft(I[33], "CFrame", CFrame.new(0, 0.1, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[33], "Size", Vector3.new(2, 1, 2))
  soft(I[33], "Color", Color3.new(0.12, 0.2, 0.7))
  soft(I[33], "Material", Enum.Material.Neon)
  soft(I[33], "Transparency", 1)
  pcall(function() I[33].DoubleSided = true end)
  I[33].Anchored = true; I[33].CanCollide = false; I[33].CanQuery = false; I[33].CanTouch = false; I[33].CastShadow = false
  I[33].Parent = folder
  I[34] = Instance.new("Part"); I[34].Name = "Shock"
  I[34]:SetAttribute("SimPath", "Shock")
  soft(I[34], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[34], "Size", Vector3.new(1, 0.1, 1))
  soft(I[34], "Transparency", 1)
  I[34].Anchored = true; I[34].CanCollide = false; I[34].CanQuery = false; I[34].CanTouch = false; I[34].CastShadow = false
  I[34].Parent = folder
  I[35] = Instance.new("Attachment"); I[35].Name = "A"
  I[35]:SetAttribute("SimPath", "Shock.A")
  soft(I[35], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[35].Parent = I[34]
  I[36] = Instance.new("ParticleEmitter"); I[36].Name = "Ring"
  I[36]:SetAttribute("SimPath", "Shock.A.Ring")
  soft(I[36], "Brightness", 7)
  soft(I[36], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[36], "Enabled", true)
  soft(I[36], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[36], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[36], "FlipbookBlendFrames", false)
  soft(I[36], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[36], "LightEmission", 0.5)
  soft(I[36], "LightInfluence", 0)
  soft(I[36], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[36], "Rate", 0)
  soft(I[36], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.5, 0), NumberSequenceKeypoint.new(1, 14, 0)}))
  soft(I[36], "Speed", NumberRange.new(0.0074, 0.0074))
  I[36].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[36], "ZOffset", 0.3)
  I[36].Rate = 0
  I[36].Parent = I[35]
  I[37] = Instance.new("ParticleEmitter"); I[37].Name = "Ring2"
  I[37]:SetAttribute("SimPath", "Shock.A.Ring2")
  soft(I[37], "Brightness", 7)
  soft(I[37], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[37], "Enabled", true)
  soft(I[37], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[37], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[37], "FlipbookBlendFrames", false)
  soft(I[37], "Lifetime", NumberRange.new(0.8775, 0.8775))
  soft(I[37], "LightEmission", 0.2)
  soft(I[37], "LightInfluence", 0)
  soft(I[37], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[37], "Rate", 0)
  soft(I[37], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.1, 0), NumberSequenceKeypoint.new(1, 9.8, 0)}))
  soft(I[37], "Speed", NumberRange.new(0.0074, 0.0074))
  I[37].Texture = tex(assets, "sim:ring_cel_4x4")
  soft(I[37], "ZOffset", 0.2)
  I[37].Rate = 0
  I[37].Parent = I[35]
  I[38] = Instance.new("Part"); I[38].Name = "Blast"
  I[38]:SetAttribute("SimPath", "Blast")
  soft(I[38], "CFrame", CFrame.new(0, 2.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[38], "Size", Vector3.new(2, 2, 2))
  soft(I[38], "Transparency", 1)
  soft(I[38], "Shape", Enum.PartType.Ball)
  I[38].Anchored = true; I[38].CanCollide = false; I[38].CanQuery = false; I[38].CanTouch = false; I[38].CastShadow = false
  I[38].Parent = folder
  I[39] = Instance.new("ParticleEmitter"); I[39].Name = "Dust"
  I[39]:SetAttribute("SimPath", "Blast.Dust")
  soft(I[39], "Brightness", 3.5)
  soft(I[39], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.6, 0.8, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[39], "Drag", 2.951)
  soft(I[39], "Enabled", true)
  soft(I[39], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[39], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[39], "FlipbookBlendFrames", false)
  soft(I[39], "Lifetime", NumberRange.new(1.05, 1.8))
  soft(I[39], "LightInfluence", 0)
  soft(I[39], "Rate", 0)
  soft(I[39], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[39], "Rotation", NumberRange.new(0, 360))
  soft(I[39], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[39], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[39], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.3, 2.1, 0), NumberSequenceKeypoint.new(1, 2.75, 0)}))
  soft(I[39], "Speed", NumberRange.new(12.5424, 16.9691))
  I[39].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[39], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.15, 0), NumberSequenceKeypoint.new(0.5, 0.6, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[39].Rate = 0
  I[39].Parent = I[38]
  I[40] = meshPart(assets, "sim:rock_3"); I[40].Name = "Armour0"
  I[40]:SetAttribute("SimPath", "Armour0")
  soft(I[40], "CFrame", CFrame.new(0, 5.94, 7.82, 0.5, -0.866, 0, -0.8138, -0.4698, 0.342, -0.2962, -0.171, -0.9397))
  soft(I[40], "Size", Vector3.new(1.7, 0.2887, 1.3955))
  soft(I[40], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[40], "Material", Enum.Material.SmoothPlastic)
  soft(I[40], "Transparency", 1)
  pcall(function() I[40].DoubleSided = true end)
  I[40].Anchored = true; I[40].CanCollide = false; I[40].CanQuery = false; I[40].CanTouch = false; I[40].CastShadow = false
  I[40].Parent = folder
  I[41] = Instance.new("Attachment"); I[41].Name = "T0"
  I[41]:SetAttribute("SimPath", "Armour0.T0")
  soft(I[41], "CFrame", CFrame.new(0, 0.51, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[41].Parent = I[40]
  I[42] = Instance.new("Attachment"); I[42].Name = "T1"
  I[42]:SetAttribute("SimPath", "Armour0.T1")
  soft(I[42], "CFrame", CFrame.new(0, -0.51, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[42].Parent = I[40]
  I[43] = Instance.new("Trail"); I[43].Name = "Trail"
  I[43]:SetAttribute("SimPath", "Armour0.Trail")
  soft(I[43], "Brightness", 4)
  soft(I[43], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.8, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[43], "Enabled", true)
  soft(I[43], "FaceCamera", true)
  soft(I[43], "Lifetime", 0.213)
  soft(I[43], "LightEmission", 0.4)
  soft(I[43], "LightInfluence", 0)
  soft(I[43], "MinLength", 0.05)
  I[43].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[43], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[43], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[43].Parent = I[40]
  I[44] = Instance.new("Attachment"); I[44].Name = "A"
  I[44]:SetAttribute("SimPath", "Armour0.A")
  soft(I[44], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[44].Parent = I[40]
  I[45] = Instance.new("ParticleEmitter"); I[45].Name = "Click"
  I[45]:SetAttribute("SimPath", "Armour0.A.Click")
  soft(I[45], "Brightness", 5)
  soft(I[45], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[45], "Enabled", true)
  soft(I[45], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[45], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[45], "FlipbookStartRandom", true)
  soft(I[45], "Lifetime", NumberRange.new(0.24, 0.24))
  soft(I[45], "LightEmission", 1)
  soft(I[45], "LightInfluence", 0)
  soft(I[45], "Rate", 0)
  soft(I[45], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.02, 0), NumberSequenceKeypoint.new(1, 2.55, 0)}))
  soft(I[45], "Speed", NumberRange.new(0, 0))
  I[45].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[45], "ZOffset", 3)
  I[45].Rate = 0
  I[45].Parent = I[44]
  I[46] = Instance.new("ParticleEmitter"); I[46].Name = "Chips"
  I[46]:SetAttribute("SimPath", "Armour0.A.Chips")
  soft(I[46], "Brightness", 5)
  soft(I[46], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.8, 0.4))}))
  soft(I[46], "Enabled", true)
  soft(I[46], "Lifetime", NumberRange.new(0.225, 0.45))
  soft(I[46], "LightEmission", 1)
  soft(I[46], "LightInfluence", 0)
  soft(I[46], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[46], "Rate", 0)
  soft(I[46], "Rotation", NumberRange.new(90, 90))
  soft(I[46], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[46], "Speed", NumberRange.new(7.3779, 14.7558))
  soft(I[46], "SpreadAngle", Vector2.new(180, 180))
  I[46].Texture = tex(assets, "sim:spark_needle")
  I[46].Rate = 0
  I[46].Parent = I[44]
  I[47] = meshPart(assets, "sim:rock_3"); I[47].Name = "Armour1"
  I[47]:SetAttribute("SimPath", "Armour1")
  soft(I[47], "CFrame", CFrame.new(-9.5, 8.03, 3.4, 0, 0, 1, -0.9848, -0.1736, 0, 0.1736, -0.9848, 0))
  soft(I[47], "Size", Vector3.new(1.5, 0.2547, 1.2313))
  soft(I[47], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[47], "Material", Enum.Material.SmoothPlastic)
  soft(I[47], "Transparency", 1)
  pcall(function() I[47].DoubleSided = true end)
  I[47].Anchored = true; I[47].CanCollide = false; I[47].CanQuery = false; I[47].CanTouch = false; I[47].CastShadow = false
  I[47].Parent = folder
  I[48] = Instance.new("Attachment"); I[48].Name = "T0"
  I[48]:SetAttribute("SimPath", "Armour1.T0")
  soft(I[48], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[48].Parent = I[47]
  I[49] = Instance.new("Attachment"); I[49].Name = "T1"
  I[49]:SetAttribute("SimPath", "Armour1.T1")
  soft(I[49], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[49].Parent = I[47]
  I[50] = Instance.new("Trail"); I[50].Name = "Trail"
  I[50]:SetAttribute("SimPath", "Armour1.Trail")
  soft(I[50], "Brightness", 4)
  soft(I[50], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.8, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[50], "Enabled", true)
  soft(I[50], "FaceCamera", true)
  soft(I[50], "Lifetime", 0.213)
  soft(I[50], "LightEmission", 0.4)
  soft(I[50], "LightInfluence", 0)
  soft(I[50], "MinLength", 0.05)
  I[50].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[50], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[50], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[50].Parent = I[47]
  I[51] = Instance.new("Attachment"); I[51].Name = "A"
  I[51]:SetAttribute("SimPath", "Armour1.A")
  soft(I[51], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[51].Parent = I[47]
  I[52] = Instance.new("ParticleEmitter"); I[52].Name = "Click"
  I[52]:SetAttribute("SimPath", "Armour1.A.Click")
  soft(I[52], "Brightness", 5)
  soft(I[52], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[52], "Enabled", true)
  soft(I[52], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[52], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[52], "FlipbookStartRandom", true)
  soft(I[52], "Lifetime", NumberRange.new(0.24, 0.24))
  soft(I[52], "LightEmission", 1)
  soft(I[52], "LightInfluence", 0)
  soft(I[52], "Rate", 0)
  soft(I[52], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(1, 2.25, 0)}))
  soft(I[52], "Speed", NumberRange.new(0, 0))
  I[52].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[52], "ZOffset", 3)
  I[52].Rate = 0
  I[52].Parent = I[51]
  I[53] = Instance.new("ParticleEmitter"); I[53].Name = "Chips"
  I[53]:SetAttribute("SimPath", "Armour1.A.Chips")
  soft(I[53], "Brightness", 5)
  soft(I[53], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.8, 0.4))}))
  soft(I[53], "Enabled", true)
  soft(I[53], "Lifetime", NumberRange.new(0.225, 0.45))
  soft(I[53], "LightEmission", 1)
  soft(I[53], "LightInfluence", 0)
  soft(I[53], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[53], "Rate", 0)
  soft(I[53], "Rotation", NumberRange.new(90, 90))
  soft(I[53], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[53], "Speed", NumberRange.new(7.3779, 14.7558))
  soft(I[53], "SpreadAngle", Vector2.new(180, 180))
  I[53].Texture = tex(assets, "sim:spark_needle")
  I[53].Rate = 0
  I[53].Parent = I[51]
  I[54] = meshPart(assets, "sim:rock_3"); I[54].Name = "Armour2"
  I[54]:SetAttribute("SimPath", "Armour2")
  soft(I[54], "CFrame", CFrame.new(9.5, 8.03, 3.4, -0.5, 0.866, 0, -0.8138, -0.4698, -0.342, -0.2962, -0.171, 0.9397))
  soft(I[54], "Size", Vector3.new(1.5, 0.2547, 1.2313))
  soft(I[54], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[54], "Material", Enum.Material.SmoothPlastic)
  soft(I[54], "Transparency", 1)
  pcall(function() I[54].DoubleSided = true end)
  I[54].Anchored = true; I[54].CanCollide = false; I[54].CanQuery = false; I[54].CanTouch = false; I[54].CastShadow = false
  I[54].Parent = folder
  I[55] = Instance.new("Attachment"); I[55].Name = "T0"
  I[55]:SetAttribute("SimPath", "Armour2.T0")
  soft(I[55], "CFrame", CFrame.new(0, 0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[55].Parent = I[54]
  I[56] = Instance.new("Attachment"); I[56].Name = "T1"
  I[56]:SetAttribute("SimPath", "Armour2.T1")
  soft(I[56], "CFrame", CFrame.new(0, -0.45, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[56].Parent = I[54]
  I[57] = Instance.new("Trail"); I[57].Name = "Trail"
  I[57]:SetAttribute("SimPath", "Armour2.Trail")
  soft(I[57], "Brightness", 4)
  soft(I[57], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.8, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[57], "Enabled", true)
  soft(I[57], "FaceCamera", true)
  soft(I[57], "Lifetime", 0.213)
  soft(I[57], "LightEmission", 0.4)
  soft(I[57], "LightInfluence", 0)
  soft(I[57], "MinLength", 0.05)
  I[57].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[57], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[57], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[57].Parent = I[54]
  I[58] = Instance.new("Attachment"); I[58].Name = "A"
  I[58]:SetAttribute("SimPath", "Armour2.A")
  soft(I[58], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[58].Parent = I[54]
  I[59] = Instance.new("ParticleEmitter"); I[59].Name = "Click"
  I[59]:SetAttribute("SimPath", "Armour2.A.Click")
  soft(I[59], "Brightness", 5)
  soft(I[59], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[59], "Enabled", true)
  soft(I[59], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[59], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[59], "FlipbookStartRandom", true)
  soft(I[59], "Lifetime", NumberRange.new(0.24, 0.24))
  soft(I[59], "LightEmission", 1)
  soft(I[59], "LightInfluence", 0)
  soft(I[59], "Rate", 0)
  soft(I[59], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(1, 2.25, 0)}))
  soft(I[59], "Speed", NumberRange.new(0, 0))
  I[59].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[59], "ZOffset", 3)
  I[59].Rate = 0
  I[59].Parent = I[58]
  I[60] = Instance.new("ParticleEmitter"); I[60].Name = "Chips"
  I[60]:SetAttribute("SimPath", "Armour2.A.Chips")
  soft(I[60], "Brightness", 5)
  soft(I[60], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.8, 0.4))}))
  soft(I[60], "Enabled", true)
  soft(I[60], "Lifetime", NumberRange.new(0.225, 0.45))
  soft(I[60], "LightEmission", 1)
  soft(I[60], "LightInfluence", 0)
  soft(I[60], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[60], "Rate", 0)
  soft(I[60], "Rotation", NumberRange.new(90, 90))
  soft(I[60], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[60], "Speed", NumberRange.new(7.3779, 14.7558))
  soft(I[60], "SpreadAngle", Vector2.new(180, 180))
  I[60].Texture = tex(assets, "sim:spark_needle")
  I[60].Rate = 0
  I[60].Parent = I[58]
  I[61] = meshPart(assets, "sim:rock_3"); I[61].Name = "Armour3"
  I[61]:SetAttribute("SimPath", "Armour3")
  soft(I[61], "CFrame", CFrame.new(-8.5, 3.09, 5.44, 0, 0, -1, -0.6428, -0.766, 0, -0.766, 0.6428, 0))
  soft(I[61], "Size", Vector3.new(1.1, 0.1868, 0.903))
  soft(I[61], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[61], "Material", Enum.Material.SmoothPlastic)
  soft(I[61], "Transparency", 1)
  pcall(function() I[61].DoubleSided = true end)
  I[61].Anchored = true; I[61].CanCollide = false; I[61].CanQuery = false; I[61].CanTouch = false; I[61].CastShadow = false
  I[61].Parent = folder
  I[62] = Instance.new("Attachment"); I[62].Name = "T0"
  I[62]:SetAttribute("SimPath", "Armour3.T0")
  soft(I[62], "CFrame", CFrame.new(0, 0.33, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[62].Parent = I[61]
  I[63] = Instance.new("Attachment"); I[63].Name = "T1"
  I[63]:SetAttribute("SimPath", "Armour3.T1")
  soft(I[63], "CFrame", CFrame.new(0, -0.33, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[63].Parent = I[61]
  I[64] = Instance.new("Trail"); I[64].Name = "Trail"
  I[64]:SetAttribute("SimPath", "Armour3.Trail")
  soft(I[64], "Brightness", 4)
  soft(I[64], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.8, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[64], "Enabled", true)
  soft(I[64], "FaceCamera", true)
  soft(I[64], "Lifetime", 0.213)
  soft(I[64], "LightEmission", 0.4)
  soft(I[64], "LightInfluence", 0)
  soft(I[64], "MinLength", 0.05)
  I[64].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[64], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[64], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[64].Parent = I[61]
  I[65] = Instance.new("Attachment"); I[65].Name = "A"
  I[65]:SetAttribute("SimPath", "Armour3.A")
  soft(I[65], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[65].Parent = I[61]
  I[66] = Instance.new("ParticleEmitter"); I[66].Name = "Click"
  I[66]:SetAttribute("SimPath", "Armour3.A.Click")
  soft(I[66], "Brightness", 5)
  soft(I[66], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[66], "Enabled", true)
  soft(I[66], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[66], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[66], "FlipbookStartRandom", true)
  soft(I[66], "Lifetime", NumberRange.new(0.24, 0.24))
  soft(I[66], "LightEmission", 1)
  soft(I[66], "LightInfluence", 0)
  soft(I[66], "Rate", 0)
  soft(I[66], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.66, 0), NumberSequenceKeypoint.new(1, 1.65, 0)}))
  soft(I[66], "Speed", NumberRange.new(0, 0))
  I[66].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[66], "ZOffset", 3)
  I[66].Rate = 0
  I[66].Parent = I[65]
  I[67] = Instance.new("ParticleEmitter"); I[67].Name = "Chips"
  I[67]:SetAttribute("SimPath", "Armour3.A.Chips")
  soft(I[67], "Brightness", 5)
  soft(I[67], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.8, 0.4))}))
  soft(I[67], "Enabled", true)
  soft(I[67], "Lifetime", NumberRange.new(0.225, 0.45))
  soft(I[67], "LightEmission", 1)
  soft(I[67], "LightInfluence", 0)
  soft(I[67], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[67], "Rate", 0)
  soft(I[67], "Rotation", NumberRange.new(90, 90))
  soft(I[67], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[67], "Speed", NumberRange.new(7.3779, 14.7558))
  soft(I[67], "SpreadAngle", Vector2.new(180, 180))
  I[67].Texture = tex(assets, "sim:spark_needle")
  I[67].Rate = 0
  I[67].Parent = I[65]
  I[68] = meshPart(assets, "sim:rock_3"); I[68].Name = "Armour4"
  I[68]:SetAttribute("SimPath", "Armour4")
  soft(I[68], "CFrame", CFrame.new(8.5, 3.09, 5.44, 0.5, -0.866, 0, -0.8138, -0.4698, 0.342, -0.2962, -0.171, -0.9397))
  soft(I[68], "Size", Vector3.new(1.1, 0.1868, 0.903))
  soft(I[68], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[68], "Material", Enum.Material.SmoothPlastic)
  soft(I[68], "Transparency", 1)
  pcall(function() I[68].DoubleSided = true end)
  I[68].Anchored = true; I[68].CanCollide = false; I[68].CanQuery = false; I[68].CanTouch = false; I[68].CastShadow = false
  I[68].Parent = folder
  I[69] = Instance.new("Attachment"); I[69].Name = "T0"
  I[69]:SetAttribute("SimPath", "Armour4.T0")
  soft(I[69], "CFrame", CFrame.new(0, 0.33, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[69].Parent = I[68]
  I[70] = Instance.new("Attachment"); I[70].Name = "T1"
  I[70]:SetAttribute("SimPath", "Armour4.T1")
  soft(I[70], "CFrame", CFrame.new(0, -0.33, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[70].Parent = I[68]
  I[71] = Instance.new("Trail"); I[71].Name = "Trail"
  I[71]:SetAttribute("SimPath", "Armour4.Trail")
  soft(I[71], "Brightness", 4)
  soft(I[71], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.8, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[71], "Enabled", true)
  soft(I[71], "FaceCamera", true)
  soft(I[71], "Lifetime", 0.213)
  soft(I[71], "LightEmission", 0.4)
  soft(I[71], "LightInfluence", 0)
  soft(I[71], "MinLength", 0.05)
  I[71].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[71], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[71], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[71].Parent = I[68]
  I[72] = Instance.new("Attachment"); I[72].Name = "A"
  I[72]:SetAttribute("SimPath", "Armour4.A")
  soft(I[72], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[72].Parent = I[68]
  I[73] = Instance.new("ParticleEmitter"); I[73].Name = "Click"
  I[73]:SetAttribute("SimPath", "Armour4.A.Click")
  soft(I[73], "Brightness", 5)
  soft(I[73], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[73], "Enabled", true)
  soft(I[73], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[73], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[73], "FlipbookStartRandom", true)
  soft(I[73], "Lifetime", NumberRange.new(0.24, 0.24))
  soft(I[73], "LightEmission", 1)
  soft(I[73], "LightInfluence", 0)
  soft(I[73], "Rate", 0)
  soft(I[73], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.66, 0), NumberSequenceKeypoint.new(1, 1.65, 0)}))
  soft(I[73], "Speed", NumberRange.new(0, 0))
  I[73].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[73], "ZOffset", 3)
  I[73].Rate = 0
  I[73].Parent = I[72]
  I[74] = Instance.new("ParticleEmitter"); I[74].Name = "Chips"
  I[74]:SetAttribute("SimPath", "Armour4.A.Chips")
  soft(I[74], "Brightness", 5)
  soft(I[74], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.8, 0.4))}))
  soft(I[74], "Enabled", true)
  soft(I[74], "Lifetime", NumberRange.new(0.225, 0.45))
  soft(I[74], "LightEmission", 1)
  soft(I[74], "LightInfluence", 0)
  soft(I[74], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[74], "Rate", 0)
  soft(I[74], "Rotation", NumberRange.new(90, 90))
  soft(I[74], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[74], "Speed", NumberRange.new(7.3779, 14.7558))
  soft(I[74], "SpreadAngle", Vector2.new(180, 180))
  I[74].Texture = tex(assets, "sim:spark_needle")
  I[74].Rate = 0
  I[74].Parent = I[72]
  I[75] = meshPart(assets, "sim:rock_3"); I[75].Name = "Armour5"
  I[75]:SetAttribute("SimPath", "Armour5")
  soft(I[75], "CFrame", CFrame.new(0, 10.12, 3.4, 0, 0, 1, -0.9848, -0.1736, 0, 0.1736, -0.9848, 0))
  soft(I[75], "Size", Vector3.new(1.2, 0.2038, 0.9851))
  soft(I[75], "Color", Color3.new(1, 0.8, 0.4))
  soft(I[75], "Material", Enum.Material.SmoothPlastic)
  soft(I[75], "Transparency", 1)
  pcall(function() I[75].DoubleSided = true end)
  I[75].Anchored = true; I[75].CanCollide = false; I[75].CanQuery = false; I[75].CanTouch = false; I[75].CastShadow = false
  I[75].Parent = folder
  I[76] = Instance.new("Attachment"); I[76].Name = "T0"
  I[76]:SetAttribute("SimPath", "Armour5.T0")
  soft(I[76], "CFrame", CFrame.new(0, 0.36, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[76].Parent = I[75]
  I[77] = Instance.new("Attachment"); I[77].Name = "T1"
  I[77]:SetAttribute("SimPath", "Armour5.T1")
  soft(I[77], "CFrame", CFrame.new(0, -0.36, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[77].Parent = I[75]
  I[78] = Instance.new("Trail"); I[78].Name = "Trail"
  I[78]:SetAttribute("SimPath", "Armour5.Trail")
  soft(I[78], "Brightness", 4)
  soft(I[78], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.8, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[78], "Enabled", true)
  soft(I[78], "FaceCamera", true)
  soft(I[78], "Lifetime", 0.213)
  soft(I[78], "LightEmission", 0.4)
  soft(I[78], "LightInfluence", 0)
  soft(I[78], "MinLength", 0.05)
  I[78].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[78], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[78], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[78].Parent = I[75]
  I[79] = Instance.new("Attachment"); I[79].Name = "A"
  I[79]:SetAttribute("SimPath", "Armour5.A")
  soft(I[79], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[79].Parent = I[75]
  I[80] = Instance.new("ParticleEmitter"); I[80].Name = "Click"
  I[80]:SetAttribute("SimPath", "Armour5.A.Click")
  soft(I[80], "Brightness", 5)
  soft(I[80], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.9, 0.62))}))
  soft(I[80], "Enabled", true)
  soft(I[80], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[80], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[80], "FlipbookStartRandom", true)
  soft(I[80], "Lifetime", NumberRange.new(0.24, 0.24))
  soft(I[80], "LightEmission", 1)
  soft(I[80], "LightInfluence", 0)
  soft(I[80], "Rate", 0)
  soft(I[80], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72, 0), NumberSequenceKeypoint.new(1, 1.8, 0)}))
  soft(I[80], "Speed", NumberRange.new(0, 0))
  I[80].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[80], "ZOffset", 3)
  I[80].Rate = 0
  I[80].Parent = I[79]
  I[81] = Instance.new("ParticleEmitter"); I[81].Name = "Chips"
  I[81]:SetAttribute("SimPath", "Armour5.A.Chips")
  soft(I[81], "Brightness", 5)
  soft(I[81], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.8, 0.4))}))
  soft(I[81], "Enabled", true)
  soft(I[81], "Lifetime", NumberRange.new(0.225, 0.45))
  soft(I[81], "LightEmission", 1)
  soft(I[81], "LightInfluence", 0)
  soft(I[81], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[81], "Rate", 0)
  soft(I[81], "Rotation", NumberRange.new(90, 90))
  soft(I[81], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[81], "Speed", NumberRange.new(7.3779, 14.7558))
  soft(I[81], "SpreadAngle", Vector2.new(180, 180))
  I[81].Texture = tex(assets, "sim:spark_needle")
  I[81].Rate = 0
  I[81].Parent = I[79]
  I[82] = Instance.new("Part"); I[82].Name = "SnapL0"
  I[82]:SetAttribute("SimPath", "SnapL0")
  soft(I[82], "CFrame", CFrame.new(-1, 3.2, 0.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[82], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[82], "Transparency", 1)
  I[82].Anchored = true; I[82].CanCollide = false; I[82].CanQuery = false; I[82].CanTouch = false; I[82].CastShadow = false
  I[82].Parent = folder
  I[83] = Instance.new("Attachment"); I[83].Name = "T0"
  I[83]:SetAttribute("SimPath", "SnapL0.T0")
  soft(I[83], "CFrame", CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[83].Parent = I[82]
  I[84] = Instance.new("Attachment"); I[84].Name = "T1"
  I[84]:SetAttribute("SimPath", "SnapL0.T1")
  soft(I[84], "CFrame", CFrame.new(0, -0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[84].Parent = I[82]
  I[85] = Instance.new("Trail"); I[85].Name = "Trail"
  I[85]:SetAttribute("SimPath", "SnapL0.Trail")
  soft(I[85], "Brightness", 5)
  soft(I[85], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[85], "Enabled", true)
  soft(I[85], "FaceCamera", true)
  soft(I[85], "Lifetime", 0.372)
  soft(I[85], "LightEmission", 0.4)
  soft(I[85], "LightInfluence", 0)
  soft(I[85], "MinLength", 0.05)
  I[85].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[85], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[85], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[85].Parent = I[82]
  I[86] = Instance.new("Part"); I[86].Name = "SnapL1"
  I[86]:SetAttribute("SimPath", "SnapL1")
  soft(I[86], "CFrame", CFrame.new(-1, 3.2, 0.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[86], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[86], "Transparency", 1)
  I[86].Anchored = true; I[86].CanCollide = false; I[86].CanQuery = false; I[86].CanTouch = false; I[86].CastShadow = false
  I[86].Parent = folder
  I[87] = Instance.new("Attachment"); I[87].Name = "T0"
  I[87]:SetAttribute("SimPath", "SnapL1.T0")
  soft(I[87], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[87].Parent = I[86]
  I[88] = Instance.new("Attachment"); I[88].Name = "T1"
  I[88]:SetAttribute("SimPath", "SnapL1.T1")
  soft(I[88], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[88].Parent = I[86]
  I[89] = Instance.new("Trail"); I[89].Name = "Trail"
  I[89]:SetAttribute("SimPath", "SnapL1.Trail")
  soft(I[89], "Brightness", 5)
  soft(I[89], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[89], "Enabled", true)
  soft(I[89], "FaceCamera", true)
  soft(I[89], "Lifetime", 0.372)
  soft(I[89], "LightEmission", 0.4)
  soft(I[89], "LightInfluence", 0)
  soft(I[89], "MinLength", 0.05)
  I[89].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[89], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[89], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[89].Parent = I[86]
  I[90] = Instance.new("Part"); I[90].Name = "SnapR0"
  I[90]:SetAttribute("SimPath", "SnapR0")
  soft(I[90], "CFrame", CFrame.new(1, 3.2, 0.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[90], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[90], "Transparency", 1)
  I[90].Anchored = true; I[90].CanCollide = false; I[90].CanQuery = false; I[90].CanTouch = false; I[90].CastShadow = false
  I[90].Parent = folder
  I[91] = Instance.new("Attachment"); I[91].Name = "T0"
  I[91]:SetAttribute("SimPath", "SnapR0.T0")
  soft(I[91], "CFrame", CFrame.new(0, 0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[91].Parent = I[90]
  I[92] = Instance.new("Attachment"); I[92].Name = "T1"
  I[92]:SetAttribute("SimPath", "SnapR0.T1")
  soft(I[92], "CFrame", CFrame.new(0, -0.75, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[92].Parent = I[90]
  I[93] = Instance.new("Trail"); I[93].Name = "Trail"
  I[93]:SetAttribute("SimPath", "SnapR0.Trail")
  soft(I[93], "Brightness", 5)
  soft(I[93], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.56, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[93], "Enabled", true)
  soft(I[93], "FaceCamera", true)
  soft(I[93], "Lifetime", 0.372)
  soft(I[93], "LightEmission", 0.4)
  soft(I[93], "LightInfluence", 0)
  soft(I[93], "MinLength", 0.05)
  I[93].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[93], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[93], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[93].Parent = I[90]
  I[94] = Instance.new("Part"); I[94].Name = "SnapR1"
  I[94]:SetAttribute("SimPath", "SnapR1")
  soft(I[94], "CFrame", CFrame.new(1, 3.2, 0.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[94], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[94], "Transparency", 1)
  I[94].Anchored = true; I[94].CanCollide = false; I[94].CanQuery = false; I[94].CanTouch = false; I[94].CastShadow = false
  I[94].Parent = folder
  I[95] = Instance.new("Attachment"); I[95].Name = "T0"
  I[95]:SetAttribute("SimPath", "SnapR1.T0")
  soft(I[95], "CFrame", CFrame.new(0, 0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[95].Parent = I[94]
  I[96] = Instance.new("Attachment"); I[96].Name = "T1"
  I[96]:SetAttribute("SimPath", "SnapR1.T1")
  soft(I[96], "CFrame", CFrame.new(0, -0.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[96].Parent = I[94]
  I[97] = Instance.new("Trail"); I[97].Name = "Trail"
  I[97]:SetAttribute("SimPath", "SnapR1.Trail")
  soft(I[97], "Brightness", 5)
  soft(I[97], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[97], "Enabled", true)
  soft(I[97], "FaceCamera", true)
  soft(I[97], "Lifetime", 0.372)
  soft(I[97], "LightEmission", 0.4)
  soft(I[97], "LightInfluence", 0)
  soft(I[97], "MinLength", 0.05)
  I[97].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[97], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[97], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[97].Parent = I[94]
  I[98] = Instance.new("Part"); I[98].Name = "SnapRing"
  I[98]:SetAttribute("SimPath", "SnapRing")
  soft(I[98], "CFrame", CFrame.new(0, 0.25, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[98], "Size", Vector3.new(1, 0.1, 1))
  soft(I[98], "Transparency", 1)
  I[98].Anchored = true; I[98].CanCollide = false; I[98].CanQuery = false; I[98].CanTouch = false; I[98].CastShadow = false
  I[98].Parent = folder
  I[99] = Instance.new("Attachment"); I[99].Name = "A"
  I[99]:SetAttribute("SimPath", "SnapRing.A")
  soft(I[99], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[99].Parent = I[98]
  I[100] = Instance.new("ParticleEmitter"); I[100].Name = "Ring"
  I[100]:SetAttribute("SimPath", "SnapRing.A.Ring")
  soft(I[100], "Brightness", 7)
  soft(I[100], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[100], "Enabled", true)
  soft(I[100], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[100], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[100], "FlipbookBlendFrames", false)
  soft(I[100], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[100], "LightEmission", 0.5)
  soft(I[100], "LightInfluence", 0)
  soft(I[100], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[100], "Rate", 0)
  soft(I[100], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.75, 0), NumberSequenceKeypoint.new(1, 7, 0)}))
  soft(I[100], "Speed", NumberRange.new(0.0074, 0.0074))
  I[100].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[100], "ZOffset", 0.3)
  I[100].Rate = 0
  I[100].Parent = I[99]
  I[101] = Instance.new("ParticleEmitter"); I[101].Name = "Ring2"
  I[101]:SetAttribute("SimPath", "SnapRing.A.Ring2")
  soft(I[101], "Brightness", 7)
  soft(I[101], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.56, 0.3, 1))}))
  soft(I[101], "Enabled", true)
  soft(I[101], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[101], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[101], "FlipbookBlendFrames", false)
  soft(I[101], "Lifetime", NumberRange.new(0.8775, 0.8775))
  soft(I[101], "LightEmission", 0.2)
  soft(I[101], "LightInfluence", 0)
  soft(I[101], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[101], "Rate", 0)
  soft(I[101], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.05, 0), NumberSequenceKeypoint.new(1, 4.9, 0)}))
  soft(I[101], "Speed", NumberRange.new(0.0074, 0.0074))
  I[101].Texture = tex(assets, "sim:ring_cel_4x4")
  soft(I[101], "ZOffset", 0.2)
  I[101].Rate = 0
  I[101].Parent = I[99]
  I[102] = Instance.new("Part"); I[102].Name = "Twinkle"
  I[102]:SetAttribute("SimPath", "Twinkle")
  soft(I[102], "CFrame", CFrame.new(0, 3.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[102], "Size", Vector3.new(10, 5, 8))
  soft(I[102], "Transparency", 1)
  soft(I[102], "Shape", Enum.PartType.Ball)
  I[102].Anchored = true; I[102].CanCollide = false; I[102].CanQuery = false; I[102].CanTouch = false; I[102].CastShadow = false
  I[102].Parent = folder
  I[103] = Instance.new("ParticleEmitter"); I[103].Name = "Up"
  I[103]:SetAttribute("SimPath", "Twinkle.Up")
  soft(I[103], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[103], "Brightness", 5)
  soft(I[103], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[103], "Enabled", false)
  soft(I[103], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[103], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[103], "FlipbookStartRandom", true)
  soft(I[103], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[103], "LightEmission", 0.7)
  soft(I[103], "LightInfluence", 0)
  soft(I[103], "Rate", 0)
  soft(I[103], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[103], "Rotation", NumberRange.new(-20, 20))
  soft(I[103], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[103], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.25, 0.5, 0.175), NumberSequenceKeypoint.new(0.5, 0.25, 0.1), NumberSequenceKeypoint.new(0.7, 0.45, 0.15), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[103], "Speed", NumberRange.new(0.2951, 1.1805))
  I[103].Texture = tex(assets, "sim:impact_star4_2x2")
  I[103].Rate = 0
  I[103].Parent = I[102]
  I[104] = Instance.new("Part"); I[104].Name = "Lamp"
  I[104]:SetAttribute("SimPath", "Lamp")
  soft(I[104], "CFrame", CFrame.new(0, 4, 1, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[104], "Size", Vector3.new(1, 1, 1))
  soft(I[104], "Transparency", 1)
  I[104].Anchored = true; I[104].CanCollide = false; I[104].CanQuery = false; I[104].CanTouch = false; I[104].CastShadow = false
  I[104].Parent = folder
  I[105] = Instance.new("PointLight"); I[105].Name = "L"
  I[105]:SetAttribute("SimPath", "Lamp.L")
  soft(I[105], "Brightness", 0)
  soft(I[105], "Color", Color3.new(0.62, 0.66, 1))
  soft(I[105], "Enabled", true)
  soft(I[105], "Range", 26)
  I[105].Parent = I[104]
  I[106] = meshPart(assets, "sim:rock_3"); I[106].Name = "Armour0Glow"
  I[106]:SetAttribute("SimPath", "Armour0Glow")
  soft(I[106], "CFrame", CFrame.new(0, 5.94, 7.82, 0.5, -0.866, 0, -0.8138, -0.4698, 0.342, -0.2962, -0.171, -0.9397))
  soft(I[106], "Size", Vector3.new(1.768, 0.3002, 1.4513))
  soft(I[106], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[106], "Material", Enum.Material.Neon)
  soft(I[106], "Transparency", 1)
  pcall(function() I[106].DoubleSided = true end)
  I[106].Anchored = true; I[106].CanCollide = false; I[106].CanQuery = false; I[106].CanTouch = false; I[106].CastShadow = false
  I[106].Parent = folder
  I[107] = meshPart(assets, "sim:rock_3"); I[107].Name = "Armour1Glow"
  I[107]:SetAttribute("SimPath", "Armour1Glow")
  soft(I[107], "CFrame", CFrame.new(-9.5, 8.03, 3.4, 0, 0, 1, -0.9848, -0.1736, 0, 0.1736, -0.9848, 0))
  soft(I[107], "Size", Vector3.new(1.56, 0.2649, 1.2806))
  soft(I[107], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[107], "Material", Enum.Material.Neon)
  soft(I[107], "Transparency", 1)
  pcall(function() I[107].DoubleSided = true end)
  I[107].Anchored = true; I[107].CanCollide = false; I[107].CanQuery = false; I[107].CanTouch = false; I[107].CastShadow = false
  I[107].Parent = folder
  I[108] = meshPart(assets, "sim:rock_3"); I[108].Name = "Armour2Glow"
  I[108]:SetAttribute("SimPath", "Armour2Glow")
  soft(I[108], "CFrame", CFrame.new(9.5, 8.03, 3.4, -0.5, 0.866, 0, -0.8138, -0.4698, -0.342, -0.2962, -0.171, 0.9397))
  soft(I[108], "Size", Vector3.new(1.56, 0.2649, 1.2806))
  soft(I[108], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[108], "Material", Enum.Material.Neon)
  soft(I[108], "Transparency", 1)
  pcall(function() I[108].DoubleSided = true end)
  I[108].Anchored = true; I[108].CanCollide = false; I[108].CanQuery = false; I[108].CanTouch = false; I[108].CastShadow = false
  I[108].Parent = folder
  I[109] = meshPart(assets, "sim:rock_3"); I[109].Name = "Armour3Glow"
  I[109]:SetAttribute("SimPath", "Armour3Glow")
  soft(I[109], "CFrame", CFrame.new(-8.5, 3.09, 5.44, 0, 0, -1, -0.6428, -0.766, 0, -0.766, 0.6428, 0))
  soft(I[109], "Size", Vector3.new(1.144, 0.1942, 0.9391))
  soft(I[109], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[109], "Material", Enum.Material.Neon)
  soft(I[109], "Transparency", 1)
  pcall(function() I[109].DoubleSided = true end)
  I[109].Anchored = true; I[109].CanCollide = false; I[109].CanQuery = false; I[109].CanTouch = false; I[109].CastShadow = false
  I[109].Parent = folder
  I[110] = meshPart(assets, "sim:rock_3"); I[110].Name = "Armour4Glow"
  I[110]:SetAttribute("SimPath", "Armour4Glow")
  soft(I[110], "CFrame", CFrame.new(8.5, 3.09, 5.44, 0.5, -0.866, 0, -0.8138, -0.4698, 0.342, -0.2962, -0.171, -0.9397))
  soft(I[110], "Size", Vector3.new(1.144, 0.1942, 0.9391))
  soft(I[110], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[110], "Material", Enum.Material.Neon)
  soft(I[110], "Transparency", 1)
  pcall(function() I[110].DoubleSided = true end)
  I[110].Anchored = true; I[110].CanCollide = false; I[110].CanQuery = false; I[110].CanTouch = false; I[110].CastShadow = false
  I[110].Parent = folder
  I[111] = meshPart(assets, "sim:rock_3"); I[111].Name = "Armour5Glow"
  I[111]:SetAttribute("SimPath", "Armour5Glow")
  soft(I[111], "CFrame", CFrame.new(0, 10.12, 3.4, 0, 0, 1, -0.9848, -0.1736, 0, 0.1736, -0.9848, 0))
  soft(I[111], "Size", Vector3.new(1.248, 0.2119, 1.0245))
  soft(I[111], "Color", Color3.new(1, 0.55, 0.15))
  soft(I[111], "Material", Enum.Material.Neon)
  soft(I[111], "Transparency", 1)
  pcall(function() I[111].DoubleSided = true end)
  I[111].Anchored = true; I[111].CanCollide = false; I[111].CanQuery = false; I[111].CanTouch = false; I[111].CastShadow = false
  I[111].Parent = folder
  I[112] = Instance.new("Part"); I[112].Name = "Late0"
  I[112]:SetAttribute("SimPath", "Late0")
  soft(I[112], "CFrame", CFrame.new(0, 1.2, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[112], "Size", Vector3.new(9, 2.4, 9))
  soft(I[112], "Transparency", 1)
  I[112].Anchored = true; I[112].CanCollide = false; I[112].CanQuery = false; I[112].CanTouch = false; I[112].CastShadow = false
  I[112].Parent = folder
  I[113] = Instance.new("ParticleEmitter"); I[113].Name = "Mote"
  I[113]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[113], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[113], "Brightness", 6)
  soft(I[113], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(0.5, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[113], "Drag", 0.6)
  soft(I[113], "Enabled", true)
  soft(I[113], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[113], "LightEmission", 1)
  soft(I[113], "LightInfluence", 0)
  soft(I[113], "Rate", 0)
  soft(I[113], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[113], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[113], "Speed", NumberRange.new(0.4, 1.6))
  I[113].Texture = tex(assets, "sim:glow_soft")
  I[113].Rate = 0
  I[113].Parent = I[112]
  I[114] = Instance.new("ParticleEmitter"); I[114].Name = "Wink"
  I[114]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[114], "Brightness", 4)
  soft(I[114], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.9, 0.62)), ColorSequenceKeypoint.new(1, Color3.new(0.28, 0.52, 1))}))
  soft(I[114], "Enabled", true)
  soft(I[114], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[114], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[114], "FlipbookStartRandom", true)
  soft(I[114], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[114], "LightEmission", 0.9)
  soft(I[114], "LightInfluence", 0)
  soft(I[114], "Rate", 0)
  soft(I[114], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[114], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[114], "Speed", NumberRange.new(0.1, 0.1))
  I[114].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[114], "ZOffset", 2)
  I[114].Rate = 0
  I[114].Parent = I[112]
  I[115] = Instance.new("Part"); I[115].Name = "Late0Floor"
  I[115]:SetAttribute("SimPath", "Late0Floor")
  soft(I[115], "CFrame", CFrame.new(0, 0.4, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[115], "Size", Vector3.new(1, 1, 1))
  soft(I[115], "Transparency", 1)
  I[115].Anchored = true; I[115].CanCollide = false; I[115].CanQuery = false; I[115].CanTouch = false; I[115].CastShadow = false
  I[115].Parent = folder
  I[116] = Instance.new("Attachment"); I[116].Name = "A"
  I[116]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[116], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[116].Parent = I[115]
  I[117] = Instance.new("ParticleEmitter"); I[117].Name = "Ring"
  I[117]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[117], "Brightness", 4)
  soft(I[117], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[117], "Enabled", true)
  soft(I[117], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[117], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[117], "FlipbookBlendFrames", false)
  soft(I[117], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[117], "LightEmission", 0.4)
  soft(I[117], "LightInfluence", 0)
  soft(I[117], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[117], "Rate", 0)
  soft(I[117], "Rotation", NumberRange.new(0, 360))
  soft(I[117], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[117], "Speed", NumberRange.new(0.01, 0.01))
  I[117].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[117], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[117].Rate = 0
  I[117].Parent = I[116]
  I[118] = Instance.new("ParticleEmitter"); I[118].Name = "Pool"
  I[118]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[118], "Brightness", 2)
  soft(I[118], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.28, 0.52, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.08, 1))}))
  soft(I[118], "Enabled", true)
  soft(I[118], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[118], "LightEmission", 0.8)
  soft(I[118], "LightInfluence", 0)
  soft(I[118], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[118], "Rate", 0)
  soft(I[118], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[118], "Speed", NumberRange.new(0.01, 0.01))
  I[118].Texture = tex(assets, "sim:glow_falloff")
  soft(I[118], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[118].Rate = 0
  I[118].Parent = I[116]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ring0.T0" then I[4].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ring0.T1" then I[4].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ring1.T0" then I[10].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ring1.T1" then I[10].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ring2.T0" then I[16].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Ring2.T1" then I[16].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Armour0.T0" then I[43].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Armour0.T1" then I[43].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Armour1.T0" then I[50].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Armour1.T1" then I[50].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Armour2.T0" then I[57].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Armour2.T1" then I[57].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Armour3.T0" then I[64].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Armour3.T1" then I[64].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Armour4.T0" then I[71].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Armour4.T1" then I[71].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Armour5.T0" then I[78].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Armour5.T1" then I[78].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "SnapL0.T0" then I[85].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "SnapL0.T1" then I[85].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "SnapL1.T0" then I[89].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "SnapL1.T1" then I[89].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "SnapR0.T0" then I[93].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "SnapR0.T1" then I[93].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "SnapR1.T0" then I[97].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "SnapR1.T1" then I[97].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(6, 8, 16.5), Vector3.new(0, 3.2, 0)); cam.FieldOfView = 50 end
  task.delay(0.0000, function() local x = find(h, "Ring0.H.Head"); if not x then return end; x.Rate = 30 end)
  task.delay(0.0000, function() local x = find(h, "Ring0.H.Head"); if not x then return end; x.Enabled = true task.delay(1.9, function() local x = find(h, "Ring0.H.Head"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "Ring0"); local P = {Vector3.new(5, 0.791, 0), Vector3.new(4.737, 0.839, 1.539), Vector3.new(4.014, 0.944, 2.916), Vector3.new(2.905, 1.096, 3.998), Vector3.new(1.521, 1.281, 4.681), Vector3.new(0, 1.483, 4.903), Vector3.new(-1.509, 1.684, 4.644), Vector3.new(-2.859, 1.865, 3.935), Vector3.new(-3.919, 2.011, 2.847), Vector3.new(-4.589, 2.109, 1.491), Vector3.new(-4.806, 2.152, 0), Vector3.new(-4.552, 2.138, -1.479), Vector3.new(-3.856, 2.07, -2.802), Vector3.new(-2.79, 1.957, -3.841), Vector3.new(-1.461, 1.811, -4.496), Vector3.new(0, 1.65, -4.708), Vector3.new(1.449, 1.49, -4.459), Vector3.new(2.745, 1.349, -3.778), Vector3.new(3.762, 1.242, -2.733), Vector3.new(4.404, 1.18, -1.431), Vector3.new(4.611, 1.171, 0), Vector3.new(4.367, 1.218, 1.419), Vector3.new(3.699, 1.316, 2.687), Vector3.new(2.676, 1.457, 3.683), Vector3.new(1.401, 1.629, 4.311), Vector3.new(0, 1.817, 4.514), Vector3.new(-1.389, 2.003, 4.274), Vector3.new(-2.63, 2.171, 3.62), Vector3.new(-3.605, 2.306, 2.619), Vector3.new(-4.219, 2.397, 1.371), Vector3.new(-4.417, 2.438, 0), Vector3.new(-4.182, 2.426, -1.359), Vector3.new(-3.542, 2.365, -2.573), Vector3.new(-2.562, 2.262, -3.526), Vector3.new(-1.341, 2.13, -4.127), Vector3.new(0, 1.983, -4.319), Vector3.new(1.329, 1.838, -4.09), Vector3.new(2.516, 1.71, -3.463), Vector3.new(3.447, 1.613, -2.505), Vector3.new(4.034, 1.558, -1.311), Vector3.new(4.222, 1.552, 0), Vector3.new(3.997, 1.596, 1.299), Vector3.new(3.384, 1.688, 2.459), Vector3.new(2.447, 1.818, 3.369), Vector3.new(1.281, 1.977, 3.942), Vector3.new(0, 2.15, 4.125), Vector3.new(-1.269, 2.321, 3.905), Vector3.new(-2.402, 2.476, 3.306), Vector3.new(-3.29, 2.601, 2.39), Vector3.new(-3.849, 2.686, 1.251), Vector3.new(-4.028, 2.724, 0), Vector3.new(-3.812, 2.715, -1.239), Vector3.new(-3.227, 2.66, -2.345), Vector3.new(-2.333, 2.568, -3.211), Vector3.new(-1.221, 2.449, -3.757), Vector3.new(0, 2.317, -3.931), Vector3.new(1.209, 2.186, -3.72), Vector3.new(2.287, 2.071, -3.148), Vector3.new(3.133, 1.985, -2.276), Vector3.new(3.664, 1.937, -1.191), Vector3.new(3.833, 1.933, 0), Vector3.new(3.627, 1.975, 1.179), Vector3.new(3.07, 2.059, 2.23), Vector3.new(2.219, 2.18, 3.054), Vector3.new(1.161, 2.325, 3.572), Vector3.new(0, 2.483, 3.736), Vector3.new(-1.149, 2.64, 3.535), Vector3.new(-2.173, 2.782, 2.991), Vector3.new(-2.975, 2.896, 2.162), Vector3.new(-3.479, 2.974, 1.13), Vector3.new(-3.639, 3.01, 0), Vector3.new(-3.442, 3.003, -1.118), Vector3.new(-2.912, 2.955, -2.116)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.9, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0000, function() local x = find(h, "Ring0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0000, function() local x = find(h, "Ring1.H.Head"); if not x then return end; x.Rate = 30 end)
  task.delay(0.0000, function() local x = find(h, "Ring1.H.Head"); if not x then return end; x.Enabled = true task.delay(1.9, function() local x = find(h, "Ring1.H.Head"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "Ring1"); local P = {Vector3.new(-2.5, 1.4, 4.33), Vector3.new(-3.701, 1.417, 3.333), Vector3.new(-4.532, 1.433, 2.018), Vector3.new(-4.915, 1.45, 0.517), Vector3.new(-4.815, 1.467, -1.023), Vector3.new(-4.246, 1.483, -2.451), Vector3.new(-3.268, 1.5, -3.629), Vector3.new(-1.978, 1.517, -4.443), Vector3.new(-0.506, 1.533, -4.818), Vector3.new(1.003, 1.55, -4.72), Vector3.new(2.403, 1.567, -4.162), Vector3.new(3.557, 1.583, -3.203), Vector3.new(4.355, 1.6, -1.939), Vector3.new(4.721, 1.617, -0.496), Vector3.new(4.624, 1.633, 0.983), Vector3.new(4.078, 1.65, 2.354), Vector3.new(3.137, 1.667, 3.485), Vector3.new(1.899, 1.683, 4.266), Vector3.new(0.486, 1.7, 4.625), Vector3.new(-0.963, 1.717, 4.529), Vector3.new(-2.306, 1.733, 3.993), Vector3.new(-3.412, 1.75, 3.072), Vector3.new(-4.177, 1.767, 1.86), Vector3.new(-4.528, 1.783, 0.476), Vector3.new(-4.434, 1.8, -0.943), Vector3.new(-3.909, 1.817, -2.257), Vector3.new(-3.007, 1.833, -3.34), Vector3.new(-1.82, 1.85, -4.088), Vector3.new(-0.466, 1.867, -4.431), Vector3.new(0.922, 1.883, -4.339), Vector3.new(2.208, 1.9, -3.825), Vector3.new(3.268, 1.917, -2.942), Vector3.new(3.999, 1.933, -1.781), Vector3.new(4.334, 1.95, -0.456), Vector3.new(4.244, 1.967, 0.902), Vector3.new(3.741, 1.983, 2.16), Vector3.new(2.877, 2, 3.196), Vector3.new(1.741, 2.017, 3.91), Vector3.new(0.445, 2.033, 4.238), Vector3.new(-0.882, 2.05, 4.149), Vector3.new(-2.111, 2.067, 3.657), Vector3.new(-3.123, 2.083, 2.812), Vector3.new(-3.822, 2.1, 1.702), Vector3.new(-4.141, 2.117, 0.435), Vector3.new(-4.054, 2.133, -0.862), Vector3.new(-3.572, 2.15, -2.062), Vector3.new(-2.747, 2.167, -3.051), Vector3.new(-1.662, 2.183, -3.733), Vector3.new(-0.425, 2.2, -4.044), Vector3.new(0.841, 2.217, -3.959), Vector3.new(2.014, 2.233, -3.488), Vector3.new(2.979, 2.25, -2.682), Vector3.new(3.644, 2.267, -1.622), Vector3.new(3.948, 2.283, -0.415), Vector3.new(3.864, 2.3, 0.821), Vector3.new(3.404, 2.317, 1.965), Vector3.new(2.617, 2.333, 2.907), Vector3.new(1.583, 2.35, 3.555), Vector3.new(0.405, 2.367, 3.851), Vector3.new(-0.801, 2.383, 3.769), Vector3.new(-1.917, 2.4, 3.32), Vector3.new(-2.834, 2.417, 2.552), Vector3.new(-3.466, 2.433, 1.543), Vector3.new(-3.754, 2.45, 0.395), Vector3.new(-3.673, 2.467, -0.781), Vector3.new(-3.236, 2.483, -1.868), Vector3.new(-2.487, 2.5, -2.762), Vector3.new(-1.504, 2.517, -3.378), Vector3.new(-0.384, 2.533, -3.658), Vector3.new(0.761, 2.55, -3.578), Vector3.new(1.819, 2.567, -3.151), Vector3.new(2.69, 2.583, -2.422), Vector3.new(3.289, 2.6, -1.464)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.9, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0000, function() local x = find(h, "Ring1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0000, function() local x = find(h, "Ring2.H.Head"); if not x then return end; x.Rate = 30 end)
  task.delay(0.0000, function() local x = find(h, "Ring2.H.Head"); if not x then return end; x.Enabled = true task.delay(1.9, function() local x = find(h, "Ring2.H.Head"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0000, function() local x = find(h, "Ring2"); local P = {Vector3.new(-2.5, 1.095, -4.33), Vector3.new(-1.036, 1.29, -4.872), Vector3.new(0.519, 1.497, -4.934), Vector3.new(2.01, 1.695, -4.514), Vector3.new(3.294, 1.868, -3.658), Vector3.new(4.246, 2.001, -2.451), Vector3.new(4.777, 2.082, -1.015), Vector3.new(4.837, 2.106, 0.508), Vector3.new(4.426, 2.073, 1.97), Vector3.new(3.586, 1.987, 3.229), Vector3.new(2.403, 1.859, 4.162), Vector3.new(0.995, 1.705, 4.682), Vector3.new(-0.498, 1.539, 4.741), Vector3.new(-1.931, 1.381, 4.337), Vector3.new(-3.164, 1.248, 3.513), Vector3.new(-4.078, 1.153, 2.354), Vector3.new(-4.586, 1.108, 0.975), Vector3.new(-4.644, 1.117, -0.488), Vector3.new(-4.248, 1.182, -1.891), Vector3.new(-3.441, 1.297, -3.098), Vector3.new(-2.306, 1.452, -3.993), Vector3.new(-0.955, 1.634, -4.491), Vector3.new(0.478, 1.825, -4.547), Vector3.new(1.852, 2.009, -4.159), Vector3.new(3.033, 2.17, -3.369), Vector3.new(3.909, 2.293, -2.257), Vector3.new(4.396, 2.369, -0.934), Vector3.new(4.45, 2.392, 0.468), Vector3.new(4.07, 2.363, 1.812), Vector3.new(3.297, 2.285, 2.968), Vector3.new(2.208, 2.169, 3.825), Vector3.new(0.914, 2.028, 4.301), Vector3.new(-0.458, 1.878, 4.354), Vector3.new(-1.773, 1.734, 3.982), Vector3.new(-2.903, 1.613, 3.224), Vector3.new(-3.741, 1.527, 2.16), Vector3.new(-4.206, 1.487, 0.894), Vector3.new(-4.257, 1.498, -0.447), Vector3.new(-3.893, 1.559, -1.733), Vector3.new(-3.152, 1.666, -2.838), Vector3.new(-2.111, 1.809, -3.657), Vector3.new(-0.874, 1.977, -4.111), Vector3.new(0.437, 2.153, -4.16), Vector3.new(1.694, 2.323, -3.804), Vector3.new(2.773, 2.471, -3.08), Vector3.new(3.572, 2.585, -2.063), Vector3.new(4.016, 2.656, -0.854), Vector3.new(4.064, 2.679, 0.427), Vector3.new(3.715, 2.653, 1.654), Vector3.new(3.008, 2.583, 2.708), Vector3.new(2.014, 2.479, 3.488), Vector3.new(0.833, 2.352, 3.921), Vector3.new(-0.417, 2.216, 3.967), Vector3.new(-1.615, 2.087, 3.626), Vector3.new(-2.643, 1.978, 2.935), Vector3.new(-3.404, 1.902, 1.965), Vector3.new(-3.826, 1.867, 0.813), Vector3.new(-3.87, 1.878, -0.407), Vector3.new(-3.537, 1.936, -1.575), Vector3.new(-2.863, 2.034, -2.578), Vector3.new(-1.917, 2.166, -3.32), Vector3.new(-0.793, 2.32, -3.731), Vector3.new(0.397, 2.482, -3.774), Vector3.new(1.535, 2.637, -3.449), Vector3.new(2.513, 2.773, -2.791), Vector3.new(3.236, 2.878, -1.868), Vector3.new(3.635, 2.943, -0.773), Vector3.new(3.677, 2.965, 0.386), Vector3.new(3.36, 2.943, 1.496), Vector3.new(2.719, 2.881, 2.448), Vector3.new(1.819, 2.788, 3.151), Vector3.new(0.753, 2.675, 3.54), Vector3.new(-0.376, 2.554, 3.58)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.9, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0000, function() local x = find(h, "Ring2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.2850, function() local x = find(h, "Dust.Kick"); if not x then return end; x.Rate = 19.58 end)
  task.delay(0.2850, function() local x = find(h, "Dust.Kick"); if not x then return end; x.Enabled = true task.delay(1.52, function() local x = find(h, "Dust.Kick"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.0450, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 52.7 end)
  task.delay(1.0450, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(0.722, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.9000, function() local x = find(h, "Ring0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "Ring1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "Ring2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.9000, function() local x = find(h, "Pop.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Pop.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Pop.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Pop.Bits"); if x then if x:IsA("ParticleEmitter") then x:Emit(20) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Pop.Streaks"); if x then if x:IsA("ParticleEmitter") then x:Emit(44) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Dome"); if not x then return end; x.Transparency = 0.1 end)
  task.delay(1.9000, function() local x = find(h, "Dome"); TweenService:Create(x, TweenInfo.new(0.62, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(20, 9, 20)}):Play() end)
  task.delay(1.9000, function() local x = find(h, "DomeShell"); if not x then return end; x.Transparency = 0.6 end)
  task.delay(1.9000, function() local x = find(h, "DomeShell"); TweenService:Create(x, TweenInfo.new(0.62, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(18, 8.1, 18)}):Play() end)
  task.delay(1.9000, function() local x = find(h, "Shock.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Blast.Dust"); if x then if x:IsA("ParticleEmitter") then x:Emit(60) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9000, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 0.765 end)
  task.delay(1.9000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.3 end)
  task.delay(1.9000, function() if h.screen == false then return end; camfx("shake", {amp = 0.45, freq = 24, time = 0.49}) end)
  task.delay(1.9500, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9675, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(1.865, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.9675, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(1.9945, function() local x = find(h, "Shock.A.Ring2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0200, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0350, function() local x = find(h, "Dome"); TweenService:Create(x, TweenInfo.new(0.485, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0350, function() local x = find(h, "DomeShell"); TweenService:Create(x, TweenInfo.new(0.485, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.0600, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(2.2500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.3450, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Rate = 21.08 end)
  task.delay(2.3450, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Enabled = true task.delay(2.275, function() local x = find(h, "Twinkle.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.4325, function() local x = find(h, "Armour0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.4325, function() local x = find(h, "Armour0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.4325, function() local x = find(h, "Armour0"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.6, 2.3, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(0, 2.6, 2.3, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(2.4325, function() local x = find(h, "Armour0Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(2.4325, function() local x = find(h, "Armour0Glow"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 2.6, 2.3, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(0, 2.6, 2.3, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(2.5550, function() local x = find(h, "Armour1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.5550, function() local x = find(h, "Armour1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.5550, function() local x = find(h, "Armour1"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.9, 3.7, 1, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(-1.9, 3.7, 1, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(2.5550, function() local x = find(h, "Armour1Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(2.5550, function() local x = find(h, "Armour1Glow"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.9, 3.7, 1, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(-1.9, 3.7, 1, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(2.6775, function() local x = find(h, "Armour2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.6775, function() local x = find(h, "Armour2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.6775, function() local x = find(h, "Armour2"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.9, 3.7, 1, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(1.9, 3.7, 1, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(2.6775, function() local x = find(h, "Armour2Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(2.6775, function() local x = find(h, "Armour2Glow"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.9, 3.7, 1, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(1.9, 3.7, 1, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(2.7825, function() local x = find(h, "Armour0.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7825, function() local x = find(h, "Armour0.A.Chips"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.8000, function() local x = find(h, "Armour3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.8000, function() local x = find(h, "Armour3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.8000, function() local x = find(h, "Armour3"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.7, 1.1, 1.6, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(-1.7, 1.1, 1.6, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(2.8000, function() local x = find(h, "Armour3Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(2.8000, function() local x = find(h, "Armour3Glow"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.7, 1.1, 1.6, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(-1.7, 1.1, 1.6, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(2.8175, function() local x = find(h, "Armour0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(2.9050, function() local x = find(h, "Armour1.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9050, function() local x = find(h, "Armour1.A.Chips"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.9225, function() local x = find(h, "Armour4"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.9225, function() local x = find(h, "Armour4.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(2.9225, function() local x = find(h, "Armour4"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.7, 1.1, 1.6, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(1.7, 1.1, 1.6, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(2.9225, function() local x = find(h, "Armour4Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(2.9225, function() local x = find(h, "Armour4Glow"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.7, 1.1, 1.6, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(1.7, 1.1, 1.6, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(2.9400, function() local x = find(h, "Armour1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.0275, function() local x = find(h, "Armour2.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0275, function() local x = find(h, "Armour2.A.Chips"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.0450, function() local x = find(h, "Armour5"); if not x then return end; x.Transparency = 0 end)
  task.delay(3.0450, function() local x = find(h, "Armour5.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(3.0450, function() local x = find(h, "Armour5"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.8, 1, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(0, 4.8, 1, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(3.0450, function() local x = find(h, "Armour5Glow"); if not x then return end; x.Transparency = 0.7 end)
  task.delay(3.0450, function() local x = find(h, "Armour5Glow"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.8, 1, 1, 0, 0, 0, 0, -1, 0, 1, 0) or CFrame.new(0, 4.8, 1, 1, 0, 0, 0, 0, -1, 0, 1, 0)}):Play() end)
  task.delay(3.0625, function() local x = find(h, "Armour2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.1500, function() local x = find(h, "Armour3.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1500, function() local x = find(h, "Armour3.A.Chips"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.1850, function() local x = find(h, "Armour3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.2725, function() local x = find(h, "Armour4.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.2725, function() local x = find(h, "Armour4.A.Chips"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3075, function() local x = find(h, "Armour4.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.3950, function() local x = find(h, "Armour5.A.Click"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.3950, function() local x = find(h, "Armour5.A.Chips"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.4300, function() local x = find(h, "Armour5.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.5700, function() local x = find(h, "SnapL0"); local P = {Vector3.new(-1, 3.2, 0.2), Vector3.new(-3.6, 5.8, -0.4), Vector3.new(-6.4, 4.2, -0.8)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.35, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5700, function() local x = find(h, "SnapL0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(3.5700, function() local x = find(h, "SnapR0"); local P = {Vector3.new(1, 3.2, 0.2), Vector3.new(3.6, 5.8, -0.4), Vector3.new(6.4, 4.2, -0.8)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.35, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.5700, function() local x = find(h, "SnapR0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(3.6225, function() local x = find(h, "SnapL1"); local P = {Vector3.new(-1, 3.2, 0.2), Vector3.new(-3.6, 7, -0.4), Vector3.new(-7.4, 5.800000000000001, -0.8)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.35, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6225, function() local x = find(h, "SnapL1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(3.6225, function() local x = find(h, "SnapR1"); local P = {Vector3.new(1, 3.2, 0.2), Vector3.new(3.6, 7, -0.4), Vector3.new(7.4, 5.800000000000001, -0.8)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.35, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.Out) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.6225, function() local x = find(h, "SnapR1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(3.7100, function() local x = find(h, "SnapRing.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(3.9200, function() local x = find(h, "SnapL0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.9200, function() local x = find(h, "SnapR0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.9725, function() local x = find(h, "SnapL1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(3.9725, function() local x = find(h, "SnapR1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(4.0950, function() local x = find(h, "Armour0"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.085, 0.0144, 0.0698)}):Play() end)
  task.delay(4.0950, function() local x = find(h, "Armour1"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.075, 0.0127, 0.0616)}):Play() end)
  task.delay(4.0950, function() local x = find(h, "Armour2"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.075, 0.0127, 0.0616)}):Play() end)
  task.delay(4.0950, function() local x = find(h, "Armour3"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.055, 0.0093, 0.0451)}):Play() end)
  task.delay(4.0950, function() local x = find(h, "Armour4"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.055, 0.0093, 0.0451)}):Play() end)
  task.delay(4.0950, function() local x = find(h, "Armour5"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.06, 0.0102, 0.0493)}):Play() end)
  task.delay(4.0950, function() local x = find(h, "Armour0Glow"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0884, 0.015, 0.0726)}):Play() end)
  task.delay(4.0950, function() local x = find(h, "Armour1Glow"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.078, 0.0132, 0.064)}):Play() end)
  task.delay(4.0950, function() local x = find(h, "Armour2Glow"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.078, 0.0132, 0.064)}):Play() end)
  task.delay(4.0950, function() local x = find(h, "Armour3Glow"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0572, 0.0097, 0.047)}):Play() end)
  task.delay(4.0950, function() local x = find(h, "Armour4Glow"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0572, 0.0097, 0.047)}):Play() end)
  task.delay(4.0950, function() local x = find(h, "Armour5Glow"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0624, 0.0106, 0.0512)}):Play() end)
  task.delay(4.4450, function() local x = find(h, "Armour0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4450, function() local x = find(h, "Armour1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4450, function() local x = find(h, "Armour2"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4450, function() local x = find(h, "Armour3"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4450, function() local x = find(h, "Armour4"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4450, function() local x = find(h, "Armour5"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4450, function() local x = find(h, "Armour0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4450, function() local x = find(h, "Armour1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4450, function() local x = find(h, "Armour2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4450, function() local x = find(h, "Armour3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4450, function() local x = find(h, "Armour4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4450, function() local x = find(h, "Armour5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.67 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M