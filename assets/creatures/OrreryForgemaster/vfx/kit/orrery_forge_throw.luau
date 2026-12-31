-- ForgeThrow: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "ForgeThrow", DURATION = 6.62}
M.NEEDS = {textures = {"sim:beam_energy__vt", "sim:beam_paint__vt", "sim:bolt_2x2", "sim:crack_glow", "sim:crack_glow__em", "sim:fire_cel_4x4", "sim:flame_tongue", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:mesh_shock_ring", "sim:mesh_shock_ring__em", "sim:ring_paint_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle", "sim:stone_cel", "sim:stone_cel__em"}, meshes = {"sim:crater_rim", "sim:dome", "sim:of_bolt", "sim:of_gear_a", "sim:of_gear_b", "sim:plane", "sim:rock_0", "sim:rock_1", "sim:rock_2", "sim:rock_3", "sim:rock_4"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[ForgeThrow] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[ForgeThrow] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[ForgeThrow] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[ForgeThrow] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[ForgeThrow] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = Instance.new("Part"); I[1].Name = "Pull"
  I[1]:SetAttribute("SimPath", "Pull")
  soft(I[1], "CFrame", CFrame.new(-0.3, 4.2, -1.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(9, 9, 9))
  soft(I[1], "Transparency", 1)
  soft(I[1], "Shape", Enum.PartType.Ball)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("ParticleEmitter"); I[2].Name = "Pull"
  I[2]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[2], "Brightness", 4)
  soft(I[2], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.95, 0.72))}))
  soft(I[2], "Enabled", true)
  soft(I[2], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[2], "LightEmission", 1)
  soft(I[2], "LightInfluence", 0)
  soft(I[2], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[2], "Rate", 82.82)
  soft(I[2], "Rotation", NumberRange.new(90, 90))
  soft(I[2], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[2], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[2], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[2], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[2], "Speed", NumberRange.new(7.9681, 10.6241))
  soft(I[2], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[2].Texture = tex(assets, "sim:spark_needle")
  I[2].Rate = 82.82
  I[2].Parent = I[1]
  I[3] = Instance.new("Part"); I[3].Name = "Heart"
  I[3]:SetAttribute("SimPath", "Heart")
  soft(I[3], "CFrame", CFrame.new(-0.3, 4.2, -1.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[3], "Size", Vector3.new(1, 1, 1))
  soft(I[3], "Transparency", 1)
  I[3].Anchored = true; I[3].CanCollide = false; I[3].CanQuery = false; I[3].CanTouch = false; I[3].CastShadow = false
  I[3].Parent = folder
  I[4] = Instance.new("Attachment"); I[4].Name = "A"
  I[4]:SetAttribute("SimPath", "Heart.A")
  soft(I[4], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[4].Parent = I[3]
  I[5] = Instance.new("ParticleEmitter"); I[5].Name = "Core"
  I[5]:SetAttribute("SimPath", "Heart.A.Core")
  soft(I[5], "Brightness", 2)
  soft(I[5], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[5], "Enabled", true)
  soft(I[5], "Lifetime", NumberRange.new(0.12, 0.12))
  soft(I[5], "LightEmission", 1)
  soft(I[5], "LightInfluence", 0)
  soft(I[5], "LockedToPart", true)
  soft(I[5], "Rate", 0)
  soft(I[5], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.3, 0)}))
  soft(I[5], "Speed", NumberRange.new(0, 0))
  I[5].Texture = tex(assets, "sim:glow_soft")
  soft(I[5], "ZOffset", 1)
  I[5].Rate = 0
  I[5].Parent = I[4]
  I[6] = Instance.new("ParticleEmitter"); I[6].Name = "Bolt"
  I[6]:SetAttribute("SimPath", "Heart.A.Bolt")
  soft(I[6], "Brightness", 5)
  soft(I[6], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[6], "Enabled", true)
  soft(I[6], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[6], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[6], "FlipbookStartRandom", true)
  soft(I[6], "Lifetime", NumberRange.new(0.06, 0.1))
  soft(I[6], "LightEmission", 1)
  soft(I[6], "LightInfluence", 0)
  soft(I[6], "Rate", 0)
  soft(I[6], "Rotation", NumberRange.new(0, 360))
  soft(I[6], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[6], "Speed", NumberRange.new(0, 0))
  I[6].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[6], "ZOffset", 2)
  I[6].Rate = 0
  I[6].Parent = I[4]
  I[7] = Instance.new("Part"); I[7].Name = "Suck0"
  I[7]:SetAttribute("SimPath", "Suck0")
  soft(I[7], "CFrame", CFrame.new(4.3, 0.6, -1.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[7], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[7], "Transparency", 1)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("Attachment"); I[8].Name = "T0"
  I[8]:SetAttribute("SimPath", "Suck0.T0")
  soft(I[8], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[8].Parent = I[7]
  I[9] = Instance.new("Attachment"); I[9].Name = "T1"
  I[9]:SetAttribute("SimPath", "Suck0.T1")
  soft(I[9], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[9].Parent = I[7]
  I[10] = Instance.new("Trail"); I[10].Name = "Trail"
  I[10]:SetAttribute("SimPath", "Suck0.Trail")
  soft(I[10], "Brightness", 4)
  soft(I[10], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[10], "Enabled", true)
  soft(I[10], "FaceCamera", true)
  soft(I[10], "Lifetime", 0.465)
  soft(I[10], "LightEmission", 0.3)
  soft(I[10], "LightInfluence", 0)
  soft(I[10], "MinLength", 0.05)
  I[10].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[10], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[10], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[10].Parent = I[7]
  I[11] = Instance.new("Part"); I[11].Name = "Suck1"
  I[11]:SetAttribute("SimPath", "Suck1")
  soft(I[11], "CFrame", CFrame.new(1.121, 0.6, 3.075, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[11], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[11], "Transparency", 1)
  I[11].Anchored = true; I[11].CanCollide = false; I[11].CanQuery = false; I[11].CanTouch = false; I[11].CastShadow = false
  I[11].Parent = folder
  I[12] = Instance.new("Attachment"); I[12].Name = "T0"
  I[12]:SetAttribute("SimPath", "Suck1.T0")
  soft(I[12], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[12].Parent = I[11]
  I[13] = Instance.new("Attachment"); I[13].Name = "T1"
  I[13]:SetAttribute("SimPath", "Suck1.T1")
  soft(I[13], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[13].Parent = I[11]
  I[14] = Instance.new("Trail"); I[14].Name = "Trail"
  I[14]:SetAttribute("SimPath", "Suck1.Trail")
  soft(I[14], "Brightness", 4)
  soft(I[14], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[14], "Enabled", true)
  soft(I[14], "FaceCamera", true)
  soft(I[14], "Lifetime", 0.465)
  soft(I[14], "LightEmission", 0.3)
  soft(I[14], "LightInfluence", 0)
  soft(I[14], "MinLength", 0.05)
  I[14].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[14], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[14], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[14].Parent = I[11]
  I[15] = Instance.new("Part"); I[15].Name = "Suck2"
  I[15]:SetAttribute("SimPath", "Suck2")
  soft(I[15], "CFrame", CFrame.new(-4.021, 0.6, 1.404, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[15], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[15], "Transparency", 1)
  I[15].Anchored = true; I[15].CanCollide = false; I[15].CanQuery = false; I[15].CanTouch = false; I[15].CastShadow = false
  I[15].Parent = folder
  I[16] = Instance.new("Attachment"); I[16].Name = "T0"
  I[16]:SetAttribute("SimPath", "Suck2.T0")
  soft(I[16], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[16].Parent = I[15]
  I[17] = Instance.new("Attachment"); I[17].Name = "T1"
  I[17]:SetAttribute("SimPath", "Suck2.T1")
  soft(I[17], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[17].Parent = I[15]
  I[18] = Instance.new("Trail"); I[18].Name = "Trail"
  I[18]:SetAttribute("SimPath", "Suck2.Trail")
  soft(I[18], "Brightness", 4)
  soft(I[18], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[18], "Enabled", true)
  soft(I[18], "FaceCamera", true)
  soft(I[18], "Lifetime", 0.465)
  soft(I[18], "LightEmission", 0.3)
  soft(I[18], "LightInfluence", 0)
  soft(I[18], "MinLength", 0.05)
  I[18].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[18], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[18], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[18].Parent = I[15]
  I[19] = Instance.new("Part"); I[19].Name = "Suck3"
  I[19]:SetAttribute("SimPath", "Suck3")
  soft(I[19], "CFrame", CFrame.new(-4.021, 0.6, -4.004, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[19], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[19], "Transparency", 1)
  I[19].Anchored = true; I[19].CanCollide = false; I[19].CanQuery = false; I[19].CanTouch = false; I[19].CastShadow = false
  I[19].Parent = folder
  I[20] = Instance.new("Attachment"); I[20].Name = "T0"
  I[20]:SetAttribute("SimPath", "Suck3.T0")
  soft(I[20], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[20].Parent = I[19]
  I[21] = Instance.new("Attachment"); I[21].Name = "T1"
  I[21]:SetAttribute("SimPath", "Suck3.T1")
  soft(I[21], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[21].Parent = I[19]
  I[22] = Instance.new("Trail"); I[22].Name = "Trail"
  I[22]:SetAttribute("SimPath", "Suck3.Trail")
  soft(I[22], "Brightness", 4)
  soft(I[22], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[22], "Enabled", true)
  soft(I[22], "FaceCamera", true)
  soft(I[22], "Lifetime", 0.465)
  soft(I[22], "LightEmission", 0.3)
  soft(I[22], "LightInfluence", 0)
  soft(I[22], "MinLength", 0.05)
  I[22].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[22], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[22], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[22].Parent = I[19]
  I[23] = Instance.new("Part"); I[23].Name = "Suck4"
  I[23]:SetAttribute("SimPath", "Suck4")
  soft(I[23], "CFrame", CFrame.new(1.121, 0.6, -5.675, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[23], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[23], "Transparency", 1)
  I[23].Anchored = true; I[23].CanCollide = false; I[23].CanQuery = false; I[23].CanTouch = false; I[23].CastShadow = false
  I[23].Parent = folder
  I[24] = Instance.new("Attachment"); I[24].Name = "T0"
  I[24]:SetAttribute("SimPath", "Suck4.T0")
  soft(I[24], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[24].Parent = I[23]
  I[25] = Instance.new("Attachment"); I[25].Name = "T1"
  I[25]:SetAttribute("SimPath", "Suck4.T1")
  soft(I[25], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[25].Parent = I[23]
  I[26] = Instance.new("Trail"); I[26].Name = "Trail"
  I[26]:SetAttribute("SimPath", "Suck4.Trail")
  soft(I[26], "Brightness", 4)
  soft(I[26], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[26], "Enabled", true)
  soft(I[26], "FaceCamera", true)
  soft(I[26], "Lifetime", 0.465)
  soft(I[26], "LightEmission", 0.3)
  soft(I[26], "LightInfluence", 0)
  soft(I[26], "MinLength", 0.05)
  I[26].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[26], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[26], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[26].Parent = I[23]
  I[27] = Instance.new("Part"); I[27].Name = "Muzzle"
  I[27]:SetAttribute("SimPath", "Muzzle")
  soft(I[27], "CFrame", CFrame.new(-0.3, 5, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[27], "Size", Vector3.new(0.96, 0.96, 0.96))
  soft(I[27], "Transparency", 1)
  soft(I[27], "Shape", Enum.PartType.Ball)
  I[27].Anchored = true; I[27].CanCollide = false; I[27].CanQuery = false; I[27].CanTouch = false; I[27].CastShadow = false
  I[27].Parent = folder
  I[28] = Instance.new("Attachment"); I[28].Name = "A"
  I[28]:SetAttribute("SimPath", "Muzzle.A")
  soft(I[28], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[28].Parent = I[27]
  I[29] = Instance.new("ParticleEmitter"); I[29].Name = "Flash"
  I[29]:SetAttribute("SimPath", "Muzzle.A.Flash")
  soft(I[29], "Brightness", 4)
  soft(I[29], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[29], "Enabled", true)
  soft(I[29], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[29], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[29], "FlipbookStartRandom", true)
  soft(I[29], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[29], "LightEmission", 1)
  soft(I[29], "LightInfluence", 0)
  soft(I[29], "Rate", 0)
  soft(I[29], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 2.7, 0)}))
  soft(I[29], "Speed", NumberRange.new(0, 0))
  I[29].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[29], "ZOffset", 6)
  I[29].Rate = 0
  I[29].Parent = I[28]
  I[30] = Instance.new("ParticleEmitter"); I[30].Name = "Burst"
  I[30]:SetAttribute("SimPath", "Muzzle.A.Burst")
  soft(I[30], "Brightness", 8)
  soft(I[30], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[30], "Enabled", true)
  soft(I[30], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[30], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[30], "FlipbookBlendFrames", false)
  soft(I[30], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[30], "LightInfluence", 0)
  soft(I[30], "Rate", 0)
  soft(I[30], "Rotation", NumberRange.new(0, 360))
  soft(I[30], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[30], "Speed", NumberRange.new(0, 0))
  I[30].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[30], "ZOffset", 3)
  I[30].Rate = 0
  I[30].Parent = I[28]
  I[31] = Instance.new("ParticleEmitter"); I[31].Name = "Dark"
  I[31]:SetAttribute("SimPath", "Muzzle.A.Dark")
  soft(I[31], "Brightness", 3)
  soft(I[31], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[31], "Enabled", true)
  soft(I[31], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[31], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[31], "FlipbookBlendFrames", false)
  soft(I[31], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[31], "LightInfluence", 0)
  soft(I[31], "Rate", 0)
  soft(I[31], "Rotation", NumberRange.new(0, 360))
  soft(I[31], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.4, 0), NumberSequenceKeypoint.new(1, 5.1, 0)}))
  soft(I[31], "Speed", NumberRange.new(0, 0))
  I[31].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[31], "ZOffset", 0.5)
  I[31].Rate = 0
  I[31].Parent = I[28]
  I[32] = Instance.new("ParticleEmitter"); I[32].Name = "Bolt"
  I[32]:SetAttribute("SimPath", "Muzzle.A.Bolt")
  soft(I[32], "Brightness", 6)
  soft(I[32], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[32], "Enabled", true)
  soft(I[32], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[32], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[32], "FlipbookStartRandom", true)
  soft(I[32], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[32], "LightEmission", 1)
  soft(I[32], "LightInfluence", 0)
  soft(I[32], "Rate", 0)
  soft(I[32], "Rotation", NumberRange.new(0, 360))
  soft(I[32], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.1, 0.6), NumberSequenceKeypoint.new(1, 3.6, 0.9)}))
  soft(I[32], "Speed", NumberRange.new(0, 0))
  I[32].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[32], "ZOffset", 4)
  I[32].Rate = 0
  I[32].Parent = I[28]
  I[33] = Instance.new("ParticleEmitter"); I[33].Name = "Needles"
  I[33]:SetAttribute("SimPath", "Muzzle.Needles")
  soft(I[33], "Brightness", 4.5)
  soft(I[33], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[33], "Drag", 3.689)
  soft(I[33], "Enabled", true)
  soft(I[33], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[33], "LightEmission", 0.5)
  soft(I[33], "LightInfluence", 0)
  soft(I[33], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[33], "Rate", 0)
  soft(I[33], "Rotation", NumberRange.new(90, 90))
  soft(I[33], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[33], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.75, 0.27), NumberSequenceKeypoint.new(0.6, 0.51, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[33], "Speed", NumberRange.new(18.5923, 36.2992))
  soft(I[33], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[33].Texture = tex(assets, "sim:spark_needle")
  soft(I[33], "ZOffset", 2)
  I[33].Rate = 0
  I[33].Parent = I[27]
  I[34] = Instance.new("ParticleEmitter"); I[34].Name = "Fire"
  I[34]:SetAttribute("SimPath", "Muzzle.Fire")
  soft(I[34], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[34], "Brightness", 7)
  soft(I[34], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[34], "Drag", 2.951)
  soft(I[34], "Enabled", true)
  soft(I[34], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[34], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[34], "FlipbookBlendFrames", false)
  soft(I[34], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[34], "LightInfluence", 0)
  soft(I[34], "Rate", 0)
  soft(I[34], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[34], "Rotation", NumberRange.new(0, 360))
  soft(I[34], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[34], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.48, 0), NumberSequenceKeypoint.new(0.3, 1.5, 0.42), NumberSequenceKeypoint.new(1, 0.36, 0)}))
  soft(I[34], "Speed", NumberRange.new(3.9841, 10.6241))
  I[34].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[34], "ZOffset", 1.5)
  I[34].Rate = 0
  I[34].Parent = I[27]
  I[35] = Instance.new("ParticleEmitter"); I[35].Name = "Smoke"
  I[35]:SetAttribute("SimPath", "Muzzle.Smoke")
  soft(I[35], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[35], "Brightness", 3)
  soft(I[35], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[35], "Drag", 2.213)
  soft(I[35], "Enabled", true)
  soft(I[35], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[35], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[35], "FlipbookBlendFrames", false)
  soft(I[35], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[35], "LightInfluence", 0.1)
  soft(I[35], "Rate", 0)
  soft(I[35], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[35], "Rotation", NumberRange.new(0, 360))
  soft(I[35], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[35], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(1, 1.95, 0.45)}))
  soft(I[35], "Speed", NumberRange.new(2.656, 6.6401))
  I[35].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[35], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[35], "ZOffset", -1)
  I[35].Rate = 0
  I[35].Parent = I[27]
  I[36] = Instance.new("Part"); I[36].Name = "MuzzleSky"
  I[36]:SetAttribute("SimPath", "MuzzleSky")
  soft(I[36], "CFrame", CFrame.new(-0.3, 5, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[36], "Size", Vector3.new(1, 1, 1))
  soft(I[36], "Transparency", 1)
  I[36].Anchored = true; I[36].CanCollide = false; I[36].CanQuery = false; I[36].CanTouch = false; I[36].CastShadow = false
  I[36].Parent = folder
  I[37] = Instance.new("Attachment"); I[37].Name = "A"
  I[37]:SetAttribute("SimPath", "MuzzleSky.A")
  soft(I[37], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[37].Parent = I[36]
  I[38] = Instance.new("ParticleEmitter"); I[38].Name = "Up"
  I[38]:SetAttribute("SimPath", "MuzzleSky.A.Up")
  soft(I[38], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[38], "Brightness", 4)
  soft(I[38], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[38], "Drag", 1.623)
  soft(I[38], "Enabled", true)
  soft(I[38], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[38], "LightEmission", 1)
  soft(I[38], "LightInfluence", 0)
  soft(I[38], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[38], "Rate", 0)
  soft(I[38], "Rotation", NumberRange.new(90, 90))
  soft(I[38], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72, 0.4), NumberSequenceKeypoint.new(0.4, 0.45, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[38], "Speed", NumberRange.new(15.0509, 32.7578))
  soft(I[38], "SpreadAngle", Vector2.new(40, 40))
  soft(I[38], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[38].Texture = tex(assets, "sim:spark_needle")
  soft(I[38], "ZOffset", 1)
  I[38].Rate = 0
  I[38].Parent = I[37]
  I[39] = Instance.new("ParticleEmitter"); I[39].Name = "Drops"
  I[39]:SetAttribute("SimPath", "MuzzleSky.A.Drops")
  soft(I[39], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[39], "Brightness", 9)
  soft(I[39], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[39], "Drag", 0.738)
  soft(I[39], "Enabled", true)
  soft(I[39], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[39], "LightEmission", 1)
  soft(I[39], "LightInfluence", 0)
  soft(I[39], "Rate", 0)
  soft(I[39], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[39], "Speed", NumberRange.new(7.0828, 20.3629))
  soft(I[39], "SpreadAngle", Vector2.new(65, 65))
  I[39].Texture = tex(assets, "sim:glow_soft")
  I[39].Rate = 0
  I[39].Parent = I[37]
  I[40] = Instance.new("Part"); I[40].Name = "Sonic"
  I[40]:SetAttribute("SimPath", "Sonic")
  soft(I[40], "CFrame", CFrame.new(-0.3, 5, -3.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[40], "Size", Vector3.new(1, 1, 1))
  soft(I[40], "Transparency", 1)
  I[40].Anchored = true; I[40].CanCollide = false; I[40].CanQuery = false; I[40].CanTouch = false; I[40].CastShadow = false
  I[40].Parent = folder
  I[41] = Instance.new("Attachment"); I[41].Name = "A"
  I[41]:SetAttribute("SimPath", "Sonic.A")
  soft(I[41], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[41].Parent = I[40]
  I[42] = Instance.new("ParticleEmitter"); I[42].Name = "Ring0"
  I[42]:SetAttribute("SimPath", "Sonic.A.Ring0")
  soft(I[42], "Brightness", 5)
  soft(I[42], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[42], "EmissionDirection", Enum.NormalId.Front)
  soft(I[42], "Enabled", true)
  soft(I[42], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[42], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[42], "FlipbookBlendFrames", false)
  soft(I[42], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[42], "LightEmission", 0.2)
  soft(I[42], "LightInfluence", 0)
  soft(I[42], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[42], "Rate", 0)
  soft(I[42], "Rotation", NumberRange.new(0, 360))
  soft(I[42], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(0.5, 3.825, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[42], "Speed", NumberRange.new(0.0074, 0.0074))
  I[42].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[42], "ZOffset", 0.5)
  I[42].Rate = 0
  I[42].Parent = I[41]
  I[43] = Instance.new("ParticleEmitter"); I[43].Name = "Ring1"
  I[43]:SetAttribute("SimPath", "Sonic.A.Ring1")
  soft(I[43], "Brightness", 5)
  soft(I[43], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[43], "EmissionDirection", Enum.NormalId.Front)
  soft(I[43], "Enabled", true)
  soft(I[43], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[43], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[43], "FlipbookBlendFrames", false)
  soft(I[43], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[43], "LightEmission", 0.2)
  soft(I[43], "LightInfluence", 0)
  soft(I[43], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[43], "Rate", 0)
  soft(I[43], "Rotation", NumberRange.new(0, 360))
  soft(I[43], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 2.55, 0), NumberSequenceKeypoint.new(1, 3, 0)}))
  soft(I[43], "Speed", NumberRange.new(0.0074, 0.0074))
  I[43].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[43], "ZOffset", 0.5)
  I[43].Rate = 0
  I[43].Parent = I[41]
  I[44] = Instance.new("Part"); I[44].Name = "Air0"
  I[44]:SetAttribute("SimPath", "Air0")
  soft(I[44], "CFrame", CFrame.new(-0.195, 4.37, -7.73, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[44], "Size", Vector3.new(1, 1, 1))
  soft(I[44], "Transparency", 1)
  I[44].Anchored = true; I[44].CanCollide = false; I[44].CanQuery = false; I[44].CanTouch = false; I[44].CastShadow = false
  I[44].Parent = folder
  I[45] = Instance.new("Attachment"); I[45].Name = "A"
  I[45]:SetAttribute("SimPath", "Air0.A")
  soft(I[45], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[45].Parent = I[44]
  I[46] = Instance.new("ParticleEmitter"); I[46].Name = "Ring0"
  I[46]:SetAttribute("SimPath", "Air0.A.Ring0")
  soft(I[46], "Brightness", 5)
  soft(I[46], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[46], "EmissionDirection", Enum.NormalId.Front)
  soft(I[46], "Enabled", true)
  soft(I[46], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[46], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[46], "FlipbookBlendFrames", false)
  soft(I[46], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[46], "LightEmission", 0.2)
  soft(I[46], "LightInfluence", 0)
  soft(I[46], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[46], "Rate", 0)
  soft(I[46], "Rotation", NumberRange.new(0, 360))
  soft(I[46], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(0.5, 3.4, 0), NumberSequenceKeypoint.new(1, 4, 0)}))
  soft(I[46], "Speed", NumberRange.new(0.0074, 0.0074))
  I[46].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[46], "ZOffset", 0.5)
  I[46].Rate = 0
  I[46].Parent = I[45]
  I[47] = Instance.new("ParticleEmitter"); I[47].Name = "Ring1"
  I[47]:SetAttribute("SimPath", "Air0.A.Ring1")
  soft(I[47], "Brightness", 2.5)
  soft(I[47], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[47], "EmissionDirection", Enum.NormalId.Front)
  soft(I[47], "Enabled", true)
  soft(I[47], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[47], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[47], "FlipbookBlendFrames", false)
  soft(I[47], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[47], "LightEmission", 0.2)
  soft(I[47], "LightInfluence", 0)
  soft(I[47], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[47], "Rate", 0)
  soft(I[47], "Rotation", NumberRange.new(0, 360))
  soft(I[47], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.5, 2.125, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[47], "Speed", NumberRange.new(0.0074, 0.0074))
  I[47].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[47], "ZOffset", 0.5)
  I[47].Rate = 0
  I[47].Parent = I[45]
  I[48] = Instance.new("Part"); I[48].Name = "Air1"
  I[48]:SetAttribute("SimPath", "Air1")
  soft(I[48], "CFrame", CFrame.new(-0.105, 3.83, -12.47, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[48], "Size", Vector3.new(1, 1, 1))
  soft(I[48], "Transparency", 1)
  I[48].Anchored = true; I[48].CanCollide = false; I[48].CanQuery = false; I[48].CanTouch = false; I[48].CastShadow = false
  I[48].Parent = folder
  I[49] = Instance.new("Attachment"); I[49].Name = "A"
  I[49]:SetAttribute("SimPath", "Air1.A")
  soft(I[49], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[49].Parent = I[48]
  I[50] = Instance.new("ParticleEmitter"); I[50].Name = "Ring0"
  I[50]:SetAttribute("SimPath", "Air1.A.Ring0")
  soft(I[50], "Brightness", 5)
  soft(I[50], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[50], "EmissionDirection", Enum.NormalId.Front)
  soft(I[50], "Enabled", true)
  soft(I[50], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[50], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[50], "FlipbookBlendFrames", false)
  soft(I[50], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[50], "LightEmission", 0.2)
  soft(I[50], "LightInfluence", 0)
  soft(I[50], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[50], "Rate", 0)
  soft(I[50], "Rotation", NumberRange.new(0, 360))
  soft(I[50], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(0.5, 3.4, 0), NumberSequenceKeypoint.new(1, 4, 0)}))
  soft(I[50], "Speed", NumberRange.new(0.0074, 0.0074))
  I[50].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[50], "ZOffset", 0.5)
  I[50].Rate = 0
  I[50].Parent = I[49]
  I[51] = Instance.new("ParticleEmitter"); I[51].Name = "Ring1"
  I[51]:SetAttribute("SimPath", "Air1.A.Ring1")
  soft(I[51], "Brightness", 2.5)
  soft(I[51], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.8, 0.72))}))
  soft(I[51], "EmissionDirection", Enum.NormalId.Front)
  soft(I[51], "Enabled", true)
  soft(I[51], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[51], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[51], "FlipbookBlendFrames", false)
  soft(I[51], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[51], "LightEmission", 0.2)
  soft(I[51], "LightInfluence", 0)
  soft(I[51], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[51], "Rate", 0)
  soft(I[51], "Rotation", NumberRange.new(0, 360))
  soft(I[51], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5, 0), NumberSequenceKeypoint.new(0.5, 2.125, 0), NumberSequenceKeypoint.new(1, 2.5, 0)}))
  soft(I[51], "Speed", NumberRange.new(0.0074, 0.0074))
  I[51].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[51], "ZOffset", 0.5)
  I[51].Rate = 0
  I[51].Parent = I[49]
  I[52] = meshPart(assets, "sim:of_gear_b"); I[52].Name = "Shot"
  I[52]:SetAttribute("SimPath", "Shot")
  soft(I[52], "CFrame", CFrame.new(-0.3, 5, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[52], "Size", Vector3.new(2.4951, 0.375, 2.4951))
  soft(I[52], "Color", Color3.new(1, 0.5, 0.1))
  soft(I[52], "Material", Enum.Material.Neon)
  soft(I[52], "Transparency", 1)
  pcall(function() I[52].DoubleSided = true end)
  I[52].Anchored = true; I[52].CanCollide = false; I[52].CanQuery = false; I[52].CanTouch = false; I[52].CastShadow = false
  I[52].Parent = folder
  I[53] = Instance.new("Attachment"); I[53].Name = "T0"
  I[53]:SetAttribute("SimPath", "Shot.T0")
  soft(I[53], "CFrame", CFrame.new(0, 2.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[53].Parent = I[52]
  I[54] = Instance.new("Attachment"); I[54].Name = "T1"
  I[54]:SetAttribute("SimPath", "Shot.T1")
  soft(I[54], "CFrame", CFrame.new(0, -2.3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[54].Parent = I[52]
  I[55] = Instance.new("Trail"); I[55].Name = "Trail"
  I[55]:SetAttribute("SimPath", "Shot.Trail")
  soft(I[55], "Brightness", 5)
  soft(I[55], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[55], "Enabled", true)
  soft(I[55], "FaceCamera", true)
  soft(I[55], "Lifetime", 0.398)
  soft(I[55], "LightEmission", 0.2)
  soft(I[55], "LightInfluence", 0)
  soft(I[55], "MinLength", 0.05)
  I[55].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[55], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[55], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[55].Parent = I[52]
  I[56] = Instance.new("Attachment"); I[56].Name = "A"
  I[56]:SetAttribute("SimPath", "Shot.A")
  soft(I[56], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[56].Parent = I[52]
  I[57] = Instance.new("ParticleEmitter"); I[57].Name = "Flame"
  I[57]:SetAttribute("SimPath", "Shot.A.Flame")
  soft(I[57], "Brightness", 8)
  soft(I[57], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.6, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[57], "Enabled", true)
  soft(I[57], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[57], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[57], "FlipbookBlendFrames", false)
  soft(I[57], "Lifetime", NumberRange.new(0.375, 0.675))
  soft(I[57], "LightInfluence", 0)
  soft(I[57], "Rate", 0)
  soft(I[57], "Rotation", NumberRange.new(0, 360))
  soft(I[57], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0.5), NumberSequenceKeypoint.new(0.4, 1.3, 0.4), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[57], "Speed", NumberRange.new(0.7378, 3.6889))
  I[57].Texture = tex(assets, "sim:fire_cel_4x4")
  I[57].Rate = 0
  I[57].Parent = I[56]
  I[58] = Instance.new("ParticleEmitter"); I[58].Name = "Halo"
  I[58]:SetAttribute("SimPath", "Shot.A.Halo")
  soft(I[58], "Brightness", 1.6)
  soft(I[58], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[58], "Enabled", true)
  soft(I[58], "Lifetime", NumberRange.new(0.1, 0.1))
  soft(I[58], "LightEmission", 1)
  soft(I[58], "LightInfluence", 0)
  soft(I[58], "LockedToPart", true)
  soft(I[58], "Rate", 0)
  soft(I[58], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(1, 2, 0)}))
  soft(I[58], "Speed", NumberRange.new(0, 0))
  I[58].Texture = tex(assets, "sim:glow_soft")
  soft(I[58], "ZOffset", -2)
  I[58].Rate = 0
  I[58].Parent = I[56]
  I[59] = Instance.new("ParticleEmitter"); I[59].Name = "Spill"
  I[59]:SetAttribute("SimPath", "Shot.A.Spill")
  soft(I[59], "Acceleration", Vector3.new(0, -15.681, 0))
  soft(I[59], "Brightness", 8)
  soft(I[59], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[59], "Enabled", true)
  soft(I[59], "Lifetime", NumberRange.new(0.6, 1.2))
  soft(I[59], "LightEmission", 1)
  soft(I[59], "LightInfluence", 0)
  soft(I[59], "Rate", 0)
  soft(I[59], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[59], "Speed", NumberRange.new(2.2134, 6.6401))
  soft(I[59], "SpreadAngle", Vector2.new(180, 180))
  I[59].Texture = tex(assets, "sim:glow_soft")
  I[59].Rate = 0
  I[59].Parent = I[56]
  I[60] = Instance.new("Part"); I[60].Name = "Cork0"
  I[60]:SetAttribute("SimPath", "Cork0")
  soft(I[60], "CFrame", CFrame.new(0.135, 5, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[60], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[60], "Transparency", 1)
  I[60].Anchored = true; I[60].CanCollide = false; I[60].CanQuery = false; I[60].CanTouch = false; I[60].CastShadow = false
  I[60].Parent = folder
  I[61] = Instance.new("Attachment"); I[61].Name = "T0"
  I[61]:SetAttribute("SimPath", "Cork0.T0")
  soft(I[61], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[61].Parent = I[60]
  I[62] = Instance.new("Attachment"); I[62].Name = "T1"
  I[62]:SetAttribute("SimPath", "Cork0.T1")
  soft(I[62], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[62].Parent = I[60]
  I[63] = Instance.new("Trail"); I[63].Name = "Trail"
  I[63]:SetAttribute("SimPath", "Cork0.Trail")
  soft(I[63], "Brightness", 4)
  soft(I[63], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[63], "Enabled", true)
  soft(I[63], "FaceCamera", true)
  soft(I[63], "Lifetime", 0.398)
  soft(I[63], "LightEmission", 0.3)
  soft(I[63], "LightInfluence", 0)
  soft(I[63], "MinLength", 0.05)
  I[63].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[63], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[63], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[63].Parent = I[60]
  I[64] = Instance.new("Part"); I[64].Name = "Cork1"
  I[64]:SetAttribute("SimPath", "Cork1")
  soft(I[64], "CFrame", CFrame.new(-0.517, 5.376, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[64], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[64], "Transparency", 1)
  I[64].Anchored = true; I[64].CanCollide = false; I[64].CanQuery = false; I[64].CanTouch = false; I[64].CastShadow = false
  I[64].Parent = folder
  I[65] = Instance.new("Attachment"); I[65].Name = "T0"
  I[65]:SetAttribute("SimPath", "Cork1.T0")
  soft(I[65], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[65].Parent = I[64]
  I[66] = Instance.new("Attachment"); I[66].Name = "T1"
  I[66]:SetAttribute("SimPath", "Cork1.T1")
  soft(I[66], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[66].Parent = I[64]
  I[67] = Instance.new("Trail"); I[67].Name = "Trail"
  I[67]:SetAttribute("SimPath", "Cork1.Trail")
  soft(I[67], "Brightness", 4)
  soft(I[67], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[67], "Enabled", true)
  soft(I[67], "FaceCamera", true)
  soft(I[67], "Lifetime", 0.398)
  soft(I[67], "LightEmission", 0.3)
  soft(I[67], "LightInfluence", 0)
  soft(I[67], "MinLength", 0.05)
  I[67].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[67], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[67], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[67].Parent = I[64]
  I[68] = Instance.new("Part"); I[68].Name = "Cork2"
  I[68]:SetAttribute("SimPath", "Cork2")
  soft(I[68], "CFrame", CFrame.new(-0.517, 4.624, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[68], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[68], "Transparency", 1)
  I[68].Anchored = true; I[68].CanCollide = false; I[68].CanQuery = false; I[68].CanTouch = false; I[68].CastShadow = false
  I[68].Parent = folder
  I[69] = Instance.new("Attachment"); I[69].Name = "T0"
  I[69]:SetAttribute("SimPath", "Cork2.T0")
  soft(I[69], "CFrame", CFrame.new(0, 0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[69].Parent = I[68]
  I[70] = Instance.new("Attachment"); I[70].Name = "T1"
  I[70]:SetAttribute("SimPath", "Cork2.T1")
  soft(I[70], "CFrame", CFrame.new(0, -0.35, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[70].Parent = I[68]
  I[71] = Instance.new("Trail"); I[71].Name = "Trail"
  I[71]:SetAttribute("SimPath", "Cork2.Trail")
  soft(I[71], "Brightness", 4)
  soft(I[71], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.12, 0.8, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[71], "Enabled", true)
  soft(I[71], "FaceCamera", true)
  soft(I[71], "Lifetime", 0.398)
  soft(I[71], "LightEmission", 0.3)
  soft(I[71], "LightInfluence", 0)
  soft(I[71], "MinLength", 0.05)
  I[71].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[71], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[71], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[71].Parent = I[68]
  I[72] = Instance.new("Part"); I[72].Name = "Hit"
  I[72]:SetAttribute("SimPath", "Hit")
  soft(I[72], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[72], "Size", Vector3.new(1.84, 1.84, 1.84))
  soft(I[72], "Transparency", 1)
  soft(I[72], "Shape", Enum.PartType.Ball)
  I[72].Anchored = true; I[72].CanCollide = false; I[72].CanQuery = false; I[72].CanTouch = false; I[72].CastShadow = false
  I[72].Parent = folder
  I[73] = Instance.new("Attachment"); I[73].Name = "A"
  I[73]:SetAttribute("SimPath", "Hit.A")
  soft(I[73], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[73].Parent = I[72]
  I[74] = Instance.new("ParticleEmitter"); I[74].Name = "Flash"
  I[74]:SetAttribute("SimPath", "Hit.A.Flash")
  soft(I[74], "Brightness", 4)
  soft(I[74], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[74], "Enabled", true)
  soft(I[74], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[74], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[74], "FlipbookStartRandom", true)
  soft(I[74], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[74], "LightEmission", 1)
  soft(I[74], "LightInfluence", 0)
  soft(I[74], "Rate", 0)
  soft(I[74], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.875, 0), NumberSequenceKeypoint.new(1, 5.175, 0)}))
  soft(I[74], "Speed", NumberRange.new(0, 0))
  I[74].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[74], "ZOffset", 6)
  I[74].Rate = 0
  I[74].Parent = I[73]
  I[75] = Instance.new("ParticleEmitter"); I[75].Name = "Burst"
  I[75]:SetAttribute("SimPath", "Hit.A.Burst")
  soft(I[75], "Brightness", 8)
  soft(I[75], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[75], "Enabled", true)
  soft(I[75], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[75], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[75], "FlipbookBlendFrames", false)
  soft(I[75], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[75], "LightInfluence", 0)
  soft(I[75], "Rate", 0)
  soft(I[75], "Rotation", NumberRange.new(0, 360))
  soft(I[75], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.45, 0), NumberSequenceKeypoint.new(1, 8.625, 0)}))
  soft(I[75], "Speed", NumberRange.new(0, 0))
  I[75].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[75], "ZOffset", 3)
  I[75].Rate = 0
  I[75].Parent = I[73]
  I[76] = Instance.new("ParticleEmitter"); I[76].Name = "Dark"
  I[76]:SetAttribute("SimPath", "Hit.A.Dark")
  soft(I[76], "Brightness", 3)
  soft(I[76], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[76], "Enabled", true)
  soft(I[76], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[76], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[76], "FlipbookBlendFrames", false)
  soft(I[76], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[76], "LightInfluence", 0)
  soft(I[76], "Rate", 0)
  soft(I[76], "Rotation", NumberRange.new(0, 360))
  soft(I[76], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.6, 0), NumberSequenceKeypoint.new(1, 9.775, 0)}))
  soft(I[76], "Speed", NumberRange.new(0, 0))
  I[76].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[76], "ZOffset", 0.5)
  I[76].Rate = 0
  I[76].Parent = I[73]
  I[77] = Instance.new("ParticleEmitter"); I[77].Name = "Bolt"
  I[77]:SetAttribute("SimPath", "Hit.A.Bolt")
  soft(I[77], "Brightness", 6)
  soft(I[77], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[77], "Enabled", true)
  soft(I[77], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[77], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[77], "FlipbookStartRandom", true)
  soft(I[77], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[77], "LightEmission", 1)
  soft(I[77], "LightInfluence", 0)
  soft(I[77], "Rate", 0)
  soft(I[77], "Rotation", NumberRange.new(0, 360))
  soft(I[77], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 4.025, 1.15), NumberSequenceKeypoint.new(1, 6.9, 1.725)}))
  soft(I[77], "Speed", NumberRange.new(0, 0))
  I[77].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[77], "ZOffset", 4)
  I[77].Rate = 0
  I[77].Parent = I[73]
  I[78] = Instance.new("ParticleEmitter"); I[78].Name = "Needles"
  I[78]:SetAttribute("SimPath", "Hit.Needles")
  soft(I[78], "Brightness", 4.5)
  soft(I[78], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[78], "Drag", 3.689)
  soft(I[78], "Enabled", true)
  soft(I[78], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[78], "LightEmission", 0.5)
  soft(I[78], "LightInfluence", 0)
  soft(I[78], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[78], "Rate", 0)
  soft(I[78], "Rotation", NumberRange.new(90, 90))
  soft(I[78], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[78], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1.4375, 0.5175), NumberSequenceKeypoint.new(0.6, 0.9775, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[78], "Speed", NumberRange.new(35.6352, 69.5734))
  soft(I[78], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[78].Texture = tex(assets, "sim:spark_needle")
  soft(I[78], "ZOffset", 2)
  I[78].Rate = 0
  I[78].Parent = I[72]
  I[79] = Instance.new("ParticleEmitter"); I[79].Name = "Fire"
  I[79]:SetAttribute("SimPath", "Hit.Fire")
  soft(I[79], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[79], "Brightness", 7)
  soft(I[79], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[79], "Drag", 2.951)
  soft(I[79], "Enabled", true)
  soft(I[79], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[79], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[79], "FlipbookBlendFrames", false)
  soft(I[79], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[79], "LightInfluence", 0)
  soft(I[79], "Rate", 0)
  soft(I[79], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[79], "Rotation", NumberRange.new(0, 360))
  soft(I[79], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[79], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.92, 0), NumberSequenceKeypoint.new(0.3, 2.875, 0.805), NumberSequenceKeypoint.new(1, 0.69, 0)}))
  soft(I[79], "Speed", NumberRange.new(7.6361, 20.3629))
  I[79].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[79], "ZOffset", 1.5)
  I[79].Rate = 0
  I[79].Parent = I[72]
  I[80] = Instance.new("ParticleEmitter"); I[80].Name = "Smoke"
  I[80]:SetAttribute("SimPath", "Hit.Smoke")
  soft(I[80], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[80], "Brightness", 3)
  soft(I[80], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[80], "Drag", 2.213)
  soft(I[80], "Enabled", true)
  soft(I[80], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[80], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[80], "FlipbookBlendFrames", false)
  soft(I[80], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[80], "LightInfluence", 0.1)
  soft(I[80], "Rate", 0)
  soft(I[80], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[80], "Rotation", NumberRange.new(0, 360))
  soft(I[80], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[80], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.15, 0), NumberSequenceKeypoint.new(1, 3.7375, 0.8625)}))
  soft(I[80], "Speed", NumberRange.new(5.0907, 12.7268))
  I[80].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[80], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[80], "ZOffset", -1)
  I[80].Rate = 0
  I[80].Parent = I[72]
  I[81] = Instance.new("Part"); I[81].Name = "HitSky"
  I[81]:SetAttribute("SimPath", "HitSky")
  soft(I[81], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[81], "Size", Vector3.new(1, 1, 1))
  soft(I[81], "Transparency", 1)
  I[81].Anchored = true; I[81].CanCollide = false; I[81].CanQuery = false; I[81].CanTouch = false; I[81].CastShadow = false
  I[81].Parent = folder
  I[82] = Instance.new("Attachment"); I[82].Name = "A"
  I[82]:SetAttribute("SimPath", "HitSky.A")
  soft(I[82], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[82].Parent = I[81]
  I[83] = Instance.new("ParticleEmitter"); I[83].Name = "Up"
  I[83]:SetAttribute("SimPath", "HitSky.A.Up")
  soft(I[83], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[83], "Brightness", 4)
  soft(I[83], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[83], "Drag", 1.623)
  soft(I[83], "Enabled", true)
  soft(I[83], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[83], "LightEmission", 1)
  soft(I[83], "LightInfluence", 0)
  soft(I[83], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[83], "Rate", 0)
  soft(I[83], "Rotation", NumberRange.new(90, 90))
  soft(I[83], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.38, 0.4), NumberSequenceKeypoint.new(0.4, 0.8625, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[83], "Speed", NumberRange.new(28.8475, 62.7858))
  soft(I[83], "SpreadAngle", Vector2.new(40, 40))
  soft(I[83], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[83].Texture = tex(assets, "sim:spark_needle")
  soft(I[83], "ZOffset", 1)
  I[83].Rate = 0
  I[83].Parent = I[82]
  I[84] = Instance.new("ParticleEmitter"); I[84].Name = "Drops"
  I[84]:SetAttribute("SimPath", "HitSky.A.Drops")
  soft(I[84], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[84], "Brightness", 9)
  soft(I[84], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[84], "Drag", 0.738)
  soft(I[84], "Enabled", true)
  soft(I[84], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[84], "LightEmission", 1)
  soft(I[84], "LightInfluence", 0)
  soft(I[84], "Rate", 0)
  soft(I[84], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[84], "Speed", NumberRange.new(13.5753, 39.029))
  soft(I[84], "SpreadAngle", Vector2.new(65, 65))
  I[84].Texture = tex(assets, "sim:glow_soft")
  I[84].Rate = 0
  I[84].Parent = I[82]
  I[85] = Instance.new("Part"); I[85].Name = "Floor"
  I[85]:SetAttribute("SimPath", "Floor")
  soft(I[85], "CFrame", CFrame.new(0, 0.45, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[85], "Size", Vector3.new(3.36, 0.1, 3.36))
  soft(I[85], "Transparency", 1)
  I[85].Anchored = true; I[85].CanCollide = false; I[85].CanQuery = false; I[85].CanTouch = false; I[85].CastShadow = false
  I[85].Parent = folder
  I[86] = Instance.new("Attachment"); I[86].Name = "A"
  I[86]:SetAttribute("SimPath", "Floor.A")
  soft(I[86], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[86].Parent = I[85]
  I[87] = Instance.new("ParticleEmitter"); I[87].Name = "Ring0"
  I[87]:SetAttribute("SimPath", "Floor.A.Ring0")
  soft(I[87], "Brightness", 5)
  soft(I[87], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[87], "Enabled", true)
  soft(I[87], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[87], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[87], "FlipbookBlendFrames", false)
  soft(I[87], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[87], "LightEmission", 0.2)
  soft(I[87], "LightInfluence", 0)
  soft(I[87], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[87], "Rate", 0)
  soft(I[87], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.8, 0), NumberSequenceKeypoint.new(1, 14, 0)}))
  soft(I[87], "Speed", NumberRange.new(0.0074, 0.0074))
  I[87].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[87], "ZOffset", 0.3)
  I[87].Rate = 0
  I[87].Parent = I[86]
  I[88] = Instance.new("ParticleEmitter"); I[88].Name = "Ring1"
  I[88]:SetAttribute("SimPath", "Floor.A.Ring1")
  soft(I[88], "Brightness", 5)
  soft(I[88], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.1, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[88], "Enabled", true)
  soft(I[88], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[88], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[88], "FlipbookBlendFrames", false)
  soft(I[88], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[88], "LightEmission", 0.2)
  soft(I[88], "LightInfluence", 0)
  soft(I[88], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[88], "Rate", 0)
  soft(I[88], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.8, 0), NumberSequenceKeypoint.new(1, 10.92, 0)}))
  soft(I[88], "Speed", NumberRange.new(0.0074, 0.0074))
  I[88].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[88], "ZOffset", 0.25)
  I[88].Rate = 0
  I[88].Parent = I[86]
  I[89] = Instance.new("ParticleEmitter"); I[89].Name = "Race"
  I[89]:SetAttribute("SimPath", "Floor.Race")
  soft(I[89], "Brightness", 4)
  soft(I[89], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[89], "Drag", 3.689)
  soft(I[89], "Enabled", true)
  soft(I[89], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[89], "LightEmission", 0.6)
  soft(I[89], "LightInfluence", 0)
  soft(I[89], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[89], "Rate", 0)
  soft(I[89], "Rotation", NumberRange.new(90, 90))
  soft(I[89], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[89], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[89], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.792, 0.672), NumberSequenceKeypoint.new(0.5, 1.344, 0.448), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[89], "Speed", NumberRange.new(24.7897, 54.5373))
  soft(I[89], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[89].Texture = tex(assets, "sim:spark_needle")
  I[89].Rate = 0
  I[89].Parent = I[85]
  I[90] = Instance.new("Part"); I[90].Name = "FloorDust"
  I[90]:SetAttribute("SimPath", "FloorDust")
  soft(I[90], "CFrame", CFrame.new(0, 2.62, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[90], "Size", Vector3.new(4.48, 0.5, 4.48))
  soft(I[90], "Transparency", 1)
  I[90].Anchored = true; I[90].CanCollide = false; I[90].CanQuery = false; I[90].CanTouch = false; I[90].CastShadow = false
  I[90].Parent = folder
  I[91] = Instance.new("ParticleEmitter"); I[91].Name = "Puffs"
  I[91]:SetAttribute("SimPath", "FloorDust.Puffs")
  soft(I[91], "Brightness", 4)
  soft(I[91], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.85, 0.62, 0.4)), ColorSequenceKeypoint.new(1, Color3.new(0.36, 0.29, 0.27))}))
  soft(I[91], "Drag", 2.213)
  soft(I[91], "Enabled", true)
  soft(I[91], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[91], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[91], "FlipbookBlendFrames", false)
  soft(I[91], "Lifetime", NumberRange.new(1.05, 1.875))
  soft(I[91], "LightInfluence", 0.2)
  soft(I[91], "Rate", 0)
  soft(I[91], "Rotation", NumberRange.new(0, 360))
  soft(I[91], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[91], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[91], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.784, 0.224), NumberSequenceKeypoint.new(1, 2.128, 0.448)}))
  soft(I[91], "Speed", NumberRange.new(11.5685, 23.137))
  I[91].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[91], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6, 0), NumberSequenceKeypoint.new(0.5, 0.78, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[91].Rate = 0
  I[91].Parent = I[90]
  I[92] = meshPart(assets, "sim:dome"); I[92].Name = "FloorDome"
  I[92]:SetAttribute("SimPath", "FloorDome")
  soft(I[92], "CFrame", CFrame.new(0, 0.1, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[92], "Size", Vector3.new(2, 1, 2))
  soft(I[92], "Color", Color3.new(1, 1, 1))
  soft(I[92], "Material", Enum.Material.SmoothPlastic)
  soft(I[92], "Transparency", 1)
  pcall(function() I[92].DoubleSided = true end)
  I[92].Anchored = true; I[92].CanCollide = false; I[92].CanQuery = false; I[92].CanTouch = false; I[92].CastShadow = false
  I[92].Parent = folder
  I[93] = Instance.new("SurfaceAppearance"); I[93].Name = "Look"
  I[93]:SetAttribute("SimPath", "FloorDome.Look")
  soft(I[93], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[93], "Color", Color3.new(1, 0.62, 0.12))
  I[93].ColorMap = tex(assets, "sim:mesh_shock_ring")
  emissiveMask(I[93], tex(assets, "sim:mesh_shock_ring__em"))
  soft(I[93], "EmissiveStrength", 2.5)
  soft(I[93], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[93].Parent = I[92]
  I[94] = meshPart(assets, "sim:dome"); I[94].Name = "FloorShell"
  I[94]:SetAttribute("SimPath", "FloorShell")
  soft(I[94], "CFrame", CFrame.new(0, 0.1, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[94], "Size", Vector3.new(2, 1, 2))
  soft(I[94], "Color", Color3.new(0.75, 0.2, 0.01))
  soft(I[94], "Material", Enum.Material.Neon)
  soft(I[94], "Transparency", 1)
  pcall(function() I[94].DoubleSided = true end)
  I[94].Anchored = true; I[94].CanCollide = false; I[94].CanQuery = false; I[94].CanTouch = false; I[94].CastShadow = false
  I[94].Parent = folder
  I[95] = meshPart(assets, "sim:plane"); I[95].Name = "ScarCrack0"
  I[95]:SetAttribute("SimPath", "ScarCrack0")
  soft(I[95], "CFrame", CFrame.new(0, 0.24, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[95], "Size", Vector3.new(6.25, 0.05, 6.25))
  soft(I[95], "Color", Color3.new(1, 1, 1))
  soft(I[95], "Material", Enum.Material.SmoothPlastic)
  soft(I[95], "Transparency", 1)
  pcall(function() I[95].DoubleSided = true end)
  I[95].Anchored = true; I[95].CanCollide = false; I[95].CanQuery = false; I[95].CanTouch = false; I[95].CastShadow = false
  I[95].Parent = folder
  I[96] = Instance.new("SurfaceAppearance"); I[96].Name = "Look"
  I[96]:SetAttribute("SimPath", "ScarCrack0.Look")
  soft(I[96], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[96], "Color", Color3.new(1, 0.33, 0.03))
  I[96].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[96], tex(assets, "sim:crack_glow__em"))
  soft(I[96], "EmissiveStrength", 3.5)
  soft(I[96], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[96].Parent = I[95]
  I[97] = meshPart(assets, "sim:plane"); I[97].Name = "ScarCrack1"
  I[97]:SetAttribute("SimPath", "ScarCrack1")
  soft(I[97], "CFrame", CFrame.new(0, 0.26, -18, 0.225, 0, 0.9744, 0, 1, 0, -0.9744, 0, 0.225))
  soft(I[97], "Size", Vector3.new(4.5, 0.05, 4.5))
  soft(I[97], "Color", Color3.new(1, 1, 1))
  soft(I[97], "Material", Enum.Material.SmoothPlastic)
  soft(I[97], "Transparency", 1)
  pcall(function() I[97].DoubleSided = true end)
  I[97].Anchored = true; I[97].CanCollide = false; I[97].CanQuery = false; I[97].CanTouch = false; I[97].CastShadow = false
  I[97].Parent = folder
  I[98] = Instance.new("SurfaceAppearance"); I[98].Name = "Look"
  I[98]:SetAttribute("SimPath", "ScarCrack1.Look")
  soft(I[98], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[98], "Color", Color3.new(1, 0.33, 0.03))
  I[98].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[98], tex(assets, "sim:crack_glow__em"))
  soft(I[98], "EmissiveStrength", 3.5)
  soft(I[98], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[98].Parent = I[97]
  I[99] = meshPart(assets, "sim:plane"); I[99].Name = "ScarCrack2"
  I[99]:SetAttribute("SimPath", "ScarCrack2")
  soft(I[99], "CFrame", CFrame.new(0, 0.28, -18, -0.8988, 0, 0.4384, 0, 1, 0, -0.4384, 0, -0.8988))
  soft(I[99], "Size", Vector3.new(3.125, 0.05, 3.125))
  soft(I[99], "Color", Color3.new(1, 1, 1))
  soft(I[99], "Material", Enum.Material.SmoothPlastic)
  soft(I[99], "Transparency", 1)
  pcall(function() I[99].DoubleSided = true end)
  I[99].Anchored = true; I[99].CanCollide = false; I[99].CanQuery = false; I[99].CanTouch = false; I[99].CastShadow = false
  I[99].Parent = folder
  I[100] = Instance.new("SurfaceAppearance"); I[100].Name = "Look"
  I[100]:SetAttribute("SimPath", "ScarCrack2.Look")
  soft(I[100], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[100], "Color", Color3.new(1, 0.62, 0.12))
  I[100].ColorMap = tex(assets, "sim:crack_glow")
  emissiveMask(I[100], tex(assets, "sim:crack_glow__em"))
  soft(I[100], "EmissiveStrength", 4)
  soft(I[100], "EmissiveTint", Color3.new(1, 0.62, 0.12))
  I[100].Parent = I[99]
  I[101] = meshPart(assets, "sim:plane"); I[101].Name = "ScarCrack3"
  I[101]:SetAttribute("SimPath", "ScarCrack3")
  soft(I[101], "CFrame", CFrame.new(0, 0.31, -18, -0.6293, 0, -0.7771, 0, 1, 0, 0.7771, 0, -0.6293))
  soft(I[101], "Size", Vector3.new(5.9375, 0.05, 5.9375))
  soft(I[101], "Color", Color3.new(1, 1, 1))
  soft(I[101], "Material", Enum.Material.SmoothPlastic)
  soft(I[101], "Transparency", 1)
  pcall(function() I[101].DoubleSided = true end)
  I[101].Anchored = true; I[101].CanCollide = false; I[101].CanQuery = false; I[101].CanTouch = false; I[101].CastShadow = false
  I[101].Parent = folder
  I[102] = Instance.new("SurfaceAppearance"); I[102].Name = "Look"
  I[102]:SetAttribute("SimPath", "ScarCrack3.Look")
  soft(I[102], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[102], "Color", Color3.new(1, 0.33, 0.03))
  I[102].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[102], tex(assets, "sim:glow_falloff__em"))
  soft(I[102], "EmissiveStrength", 1.6)
  soft(I[102], "EmissiveTint", Color3.new(1, 0.33, 0.03))
  I[102].Parent = I[101]
  I[103] = meshPart(assets, "sim:crater_rim"); I[103].Name = "ScarRim"
  I[103]:SetAttribute("SimPath", "ScarRim")
  soft(I[103], "CFrame", CFrame.new(0.0284, 0, -18.0309, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907))
  soft(I[103], "Size", Vector3.new(5.1497, 0.05, 5.3499))
  soft(I[103], "Color", Color3.new(1, 1, 1))
  soft(I[103], "Material", Enum.Material.SmoothPlastic)
  soft(I[103], "Transparency", 1)
  pcall(function() I[103].DoubleSided = true end)
  I[103].Anchored = true; I[103].CanCollide = false; I[103].CanQuery = false; I[103].CanTouch = false; I[103].CastShadow = false
  I[103].Parent = folder
  I[104] = Instance.new("SurfaceAppearance"); I[104].Name = "Look"
  I[104]:SetAttribute("SimPath", "ScarRim.Look")
  soft(I[104], "Color", Color3.new(0.5, 0.44, 0.4))
  I[104].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[104], tex(assets, "sim:stone_cel__em"))
  soft(I[104], "EmissiveStrength", 0.3)
  soft(I[104], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[104].Parent = I[103]
  I[105] = meshPart(assets, "sim:rock_4"); I[105].Name = "ScarChip0"
  I[105]:SetAttribute("SimPath", "ScarChip0")
  soft(I[105], "CFrame", CFrame.new(-0.4762, 1.0376, -18.414, -0.8149, 0, 0.5797, 0.2353, 0.9139, 0.3307, -0.5298, 0.4059, -0.7447))
  soft(I[105], "Size", Vector3.new(0.7704, 0.6649, 0.6343))
  soft(I[105], "Color", Color3.new(1, 1, 1))
  soft(I[105], "Material", Enum.Material.SmoothPlastic)
  soft(I[105], "Transparency", 1)
  pcall(function() I[105].DoubleSided = true end)
  I[105].Anchored = true; I[105].CanCollide = false; I[105].CanQuery = false; I[105].CanTouch = false; I[105].CastShadow = false
  I[105].Parent = folder
  I[106] = Instance.new("SurfaceAppearance"); I[106].Name = "Look"
  I[106]:SetAttribute("SimPath", "ScarChip0.Look")
  soft(I[106], "Color", Color3.new(0.5397, 0.462, 0.4165))
  I[106].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[106], tex(assets, "sim:stone_cel__em"))
  soft(I[106], "EmissiveStrength", 0.25)
  soft(I[106], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[106].Parent = I[105]
  I[107] = Instance.new("ParticleEmitter"); I[107].Name = "Tail"
  I[107]:SetAttribute("SimPath", "ScarChip0.Tail")
  soft(I[107], "Brightness", 8)
  soft(I[107], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[107], "Enabled", true)
  soft(I[107], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[107], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[107], "FlipbookBlendFrames", false)
  soft(I[107], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[107], "LightEmission", 0.3)
  soft(I[107], "LightInfluence", 0)
  soft(I[107], "Rate", 0)
  soft(I[107], "Rotation", NumberRange.new(0, 360))
  soft(I[107], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6771, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[107], "Speed", NumberRange.new(0, 0))
  I[107].Texture = tex(assets, "sim:fire_cel_4x4")
  I[107].Rate = 0
  I[107].Parent = I[105]
  I[108] = meshPart(assets, "sim:rock_0"); I[108].Name = "ScarChip1"
  I[108]:SetAttribute("SimPath", "ScarChip1")
  soft(I[108], "CFrame", CFrame.new(0.3605, 0.9161, -18.2282, -0.1135, 0, -0.9935, 0.7112, -0.6983, -0.0813, -0.6938, -0.7158, 0.0793))
  soft(I[108], "Size", Vector3.new(1.5658, 1.2386, 1.4687))
  soft(I[108], "Color", Color3.new(1, 1, 1))
  soft(I[108], "Material", Enum.Material.SmoothPlastic)
  soft(I[108], "Transparency", 1)
  pcall(function() I[108].DoubleSided = true end)
  I[108].Anchored = true; I[108].CanCollide = false; I[108].CanQuery = false; I[108].CanTouch = false; I[108].CastShadow = false
  I[108].Parent = folder
  I[109] = Instance.new("SurfaceAppearance"); I[109].Name = "Look"
  I[109]:SetAttribute("SimPath", "ScarChip1.Look")
  soft(I[109], "Color", Color3.new(0.5318, 0.4708, 0.3487))
  I[109].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[109], tex(assets, "sim:stone_cel__em"))
  soft(I[109], "EmissiveStrength", 0.25)
  soft(I[109], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[109].Parent = I[108]
  I[110] = meshPart(assets, "sim:rock_1"); I[110].Name = "ScarChip2"
  I[110]:SetAttribute("SimPath", "ScarChip2")
  soft(I[110], "CFrame", CFrame.new(-0.2397, 1.3453, -17.9132, 0.5778, 0, -0.8162, 0.55, 0.7389, 0.3894, 0.603, -0.6739, 0.4269))
  soft(I[110], "Size", Vector3.new(1.4633, 0.7092, 0.8964))
  soft(I[110], "Color", Color3.new(1, 1, 1))
  soft(I[110], "Material", Enum.Material.SmoothPlastic)
  soft(I[110], "Transparency", 1)
  pcall(function() I[110].DoubleSided = true end)
  I[110].Anchored = true; I[110].CanCollide = false; I[110].CanQuery = false; I[110].CanTouch = false; I[110].CastShadow = false
  I[110].Parent = folder
  I[111] = Instance.new("SurfaceAppearance"); I[111].Name = "Look"
  I[111]:SetAttribute("SimPath", "ScarChip2.Look")
  soft(I[111], "Color", Color3.new(0.4885, 0.4195, 0.3999))
  I[111].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[111], tex(assets, "sim:stone_cel__em"))
  soft(I[111], "EmissiveStrength", 0.25)
  soft(I[111], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[111].Parent = I[110]
  I[112] = Instance.new("ParticleEmitter"); I[112].Name = "Tail"
  I[112]:SetAttribute("SimPath", "ScarChip2.Tail")
  soft(I[112], "Brightness", 8)
  soft(I[112], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[112], "Enabled", true)
  soft(I[112], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[112], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[112], "FlipbookBlendFrames", false)
  soft(I[112], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[112], "LightEmission", 0.3)
  soft(I[112], "LightInfluence", 0)
  soft(I[112], "Rate", 0)
  soft(I[112], "Rotation", NumberRange.new(0, 360))
  soft(I[112], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6771, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[112], "Speed", NumberRange.new(0, 0))
  I[112].Texture = tex(assets, "sim:fire_cel_4x4")
  I[112].Rate = 0
  I[112].Parent = I[110]
  I[113] = meshPart(assets, "sim:rock_2"); I[113].Name = "ScarChip3"
  I[113]:SetAttribute("SimPath", "ScarChip3")
  soft(I[113], "CFrame", CFrame.new(-0.0345, 1.0057, -17.4033, -0.8536, 0, 0.5209, 0.4908, 0.3353, 0.8042, -0.1747, 0.9421, -0.2863))
  soft(I[113], "Size", Vector3.new(0.9519, 1.2228, 1.3451))
  soft(I[113], "Color", Color3.new(1, 1, 1))
  soft(I[113], "Material", Enum.Material.SmoothPlastic)
  soft(I[113], "Transparency", 1)
  pcall(function() I[113].DoubleSided = true end)
  I[113].Anchored = true; I[113].CanCollide = false; I[113].CanQuery = false; I[113].CanTouch = false; I[113].CastShadow = false
  I[113].Parent = folder
  I[114] = Instance.new("SurfaceAppearance"); I[114].Name = "Look"
  I[114]:SetAttribute("SimPath", "ScarChip3.Look")
  soft(I[114], "Color", Color3.new(0.4503, 0.4436, 0.3676))
  I[114].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[114], tex(assets, "sim:stone_cel__em"))
  soft(I[114], "EmissiveStrength", 0.25)
  soft(I[114], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[114].Parent = I[113]
  I[115] = meshPart(assets, "sim:rock_3"); I[115].Name = "ScarChip4"
  I[115]:SetAttribute("SimPath", "ScarChip4")
  soft(I[115], "CFrame", CFrame.new(0.1385, 0.9425, -18.2027, -0.967, 0, 0.2547, 0.2287, 0.4397, 0.8685, -0.112, 0.8981, -0.4252))
  soft(I[115], "Size", Vector3.new(1.9579, 0.6649, 1.7858))
  soft(I[115], "Color", Color3.new(1, 1, 1))
  soft(I[115], "Material", Enum.Material.SmoothPlastic)
  soft(I[115], "Transparency", 1)
  pcall(function() I[115].DoubleSided = true end)
  I[115].Anchored = true; I[115].CanCollide = false; I[115].CanQuery = false; I[115].CanTouch = false; I[115].CastShadow = false
  I[115].Parent = folder
  I[116] = Instance.new("SurfaceAppearance"); I[116].Name = "Look"
  I[116]:SetAttribute("SimPath", "ScarChip4.Look")
  soft(I[116], "Color", Color3.new(0.4304, 0.4507, 0.4296))
  I[116].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[116], tex(assets, "sim:stone_cel__em"))
  soft(I[116], "EmissiveStrength", 0.25)
  soft(I[116], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[116].Parent = I[115]
  I[117] = Instance.new("ParticleEmitter"); I[117].Name = "Tail"
  I[117]:SetAttribute("SimPath", "ScarChip4.Tail")
  soft(I[117], "Brightness", 8)
  soft(I[117], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[117], "Enabled", true)
  soft(I[117], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[117], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[117], "FlipbookBlendFrames", false)
  soft(I[117], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[117], "LightEmission", 0.3)
  soft(I[117], "LightInfluence", 0)
  soft(I[117], "Rate", 0)
  soft(I[117], "Rotation", NumberRange.new(0, 360))
  soft(I[117], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6771, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[117], "Speed", NumberRange.new(0, 0))
  I[117].Texture = tex(assets, "sim:fire_cel_4x4")
  I[117].Rate = 0
  I[117].Parent = I[115]
  I[118] = meshPart(assets, "sim:rock_4"); I[118].Name = "ScarChip5"
  I[118]:SetAttribute("SimPath", "ScarChip5")
  soft(I[118], "CFrame", CFrame.new(0.1446, 1.2908, -18.2479, -0.939, 0, 0.3438, 0.3208, 0.3598, 0.8761, -0.1237, 0.933, -0.3379))
  soft(I[118], "Size", Vector3.new(1.4354, 1.2388, 1.1818))
  soft(I[118], "Color", Color3.new(1, 1, 1))
  soft(I[118], "Material", Enum.Material.SmoothPlastic)
  soft(I[118], "Transparency", 1)
  pcall(function() I[118].DoubleSided = true end)
  I[118].Anchored = true; I[118].CanCollide = false; I[118].CanQuery = false; I[118].CanTouch = false; I[118].CastShadow = false
  I[118].Parent = folder
  I[119] = Instance.new("SurfaceAppearance"); I[119].Name = "Look"
  I[119]:SetAttribute("SimPath", "ScarChip5.Look")
  soft(I[119], "Color", Color3.new(0.4421, 0.416, 0.4362))
  I[119].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[119], tex(assets, "sim:stone_cel__em"))
  soft(I[119], "EmissiveStrength", 0.25)
  soft(I[119], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[119].Parent = I[118]
  I[120] = meshPart(assets, "sim:rock_0"); I[120].Name = "ScarChip6"
  I[120]:SetAttribute("SimPath", "ScarChip6")
  soft(I[120], "CFrame", CFrame.new(-0.0913, 0.9248, -18.5288, 0.4891, 0, 0.8723, 0.2969, 0.9403, -0.1664, -0.8202, 0.3403, 0.4599))
  soft(I[120], "Size", Vector3.new(1.7631, 1.3946, 1.6537))
  soft(I[120], "Color", Color3.new(1, 1, 1))
  soft(I[120], "Material", Enum.Material.SmoothPlastic)
  soft(I[120], "Transparency", 1)
  pcall(function() I[120].DoubleSided = true end)
  I[120].Anchored = true; I[120].CanCollide = false; I[120].CanQuery = false; I[120].CanTouch = false; I[120].CastShadow = false
  I[120].Parent = folder
  I[121] = Instance.new("SurfaceAppearance"); I[121].Name = "Look"
  I[121]:SetAttribute("SimPath", "ScarChip6.Look")
  soft(I[121], "Color", Color3.new(0.5096, 0.3905, 0.3441))
  I[121].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[121], tex(assets, "sim:stone_cel__em"))
  soft(I[121], "EmissiveStrength", 0.25)
  soft(I[121], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[121].Parent = I[120]
  I[122] = Instance.new("ParticleEmitter"); I[122].Name = "Tail"
  I[122]:SetAttribute("SimPath", "ScarChip6.Tail")
  soft(I[122], "Brightness", 8)
  soft(I[122], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[122], "Enabled", true)
  soft(I[122], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[122], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[122], "FlipbookBlendFrames", false)
  soft(I[122], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[122], "LightEmission", 0.3)
  soft(I[122], "LightInfluence", 0)
  soft(I[122], "Rate", 0)
  soft(I[122], "Rotation", NumberRange.new(0, 360))
  soft(I[122], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6771, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[122], "Speed", NumberRange.new(0, 0))
  I[122].Texture = tex(assets, "sim:fire_cel_4x4")
  I[122].Rate = 0
  I[122].Parent = I[120]
  I[123] = meshPart(assets, "sim:rock_1"); I[123].Name = "ScarChip7"
  I[123]:SetAttribute("SimPath", "ScarChip7")
  soft(I[123], "CFrame", CFrame.new(-0.3098, 1.0464, -18.5558, 0.0089, 0, 1, 0.475, -0.88, -0.0042, 0.8799, 0.475, -0.0078))
  soft(I[123], "Size", Vector3.new(1.3729, 0.6654, 0.841))
  soft(I[123], "Color", Color3.new(1, 1, 1))
  soft(I[123], "Material", Enum.Material.SmoothPlastic)
  soft(I[123], "Transparency", 1)
  pcall(function() I[123].DoubleSided = true end)
  I[123].Anchored = true; I[123].CanCollide = false; I[123].CanQuery = false; I[123].CanTouch = false; I[123].CastShadow = false
  I[123].Parent = folder
  I[124] = Instance.new("SurfaceAppearance"); I[124].Name = "Look"
  I[124]:SetAttribute("SimPath", "ScarChip7.Look")
  soft(I[124], "Color", Color3.new(0.5362, 0.4654, 0.3899))
  I[124].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[124], tex(assets, "sim:stone_cel__em"))
  soft(I[124], "EmissiveStrength", 0.25)
  soft(I[124], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[124].Parent = I[123]
  I[125] = meshPart(assets, "sim:rock_2"); I[125].Name = "ScarChip8"
  I[125]:SetAttribute("SimPath", "ScarChip8")
  soft(I[125], "CFrame", CFrame.new(0.0784, 1.3943, -18.1164, -0.5674, 0, -0.8234, 0.48, 0.8125, -0.3308, 0.6691, -0.5829, -0.461))
  soft(I[125], "Size", Vector3.new(1.2868, 1.6531, 1.8185))
  soft(I[125], "Color", Color3.new(1, 1, 1))
  soft(I[125], "Material", Enum.Material.SmoothPlastic)
  soft(I[125], "Transparency", 1)
  pcall(function() I[125].DoubleSided = true end)
  I[125].Anchored = true; I[125].CanCollide = false; I[125].CanQuery = false; I[125].CanTouch = false; I[125].CastShadow = false
  I[125].Parent = folder
  I[126] = Instance.new("SurfaceAppearance"); I[126].Name = "Look"
  I[126]:SetAttribute("SimPath", "ScarChip8.Look")
  soft(I[126], "Color", Color3.new(0.5239, 0.4559, 0.3894))
  I[126].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[126], tex(assets, "sim:stone_cel__em"))
  soft(I[126], "EmissiveStrength", 0.25)
  soft(I[126], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[126].Parent = I[125]
  I[127] = Instance.new("ParticleEmitter"); I[127].Name = "Tail"
  I[127]:SetAttribute("SimPath", "ScarChip8.Tail")
  soft(I[127], "Brightness", 8)
  soft(I[127], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[127], "Enabled", true)
  soft(I[127], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[127], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[127], "FlipbookBlendFrames", false)
  soft(I[127], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[127], "LightEmission", 0.3)
  soft(I[127], "LightInfluence", 0)
  soft(I[127], "Rate", 0)
  soft(I[127], "Rotation", NumberRange.new(0, 360))
  soft(I[127], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6771, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[127], "Speed", NumberRange.new(0, 0))
  I[127].Texture = tex(assets, "sim:fire_cel_4x4")
  I[127].Rate = 0
  I[127].Parent = I[125]
  I[128] = meshPart(assets, "sim:rock_3"); I[128].Name = "ScarChip9"
  I[128]:SetAttribute("SimPath", "ScarChip9")
  soft(I[128], "CFrame", CFrame.new(0.3778, 1.1168, -17.8143, -0.1147, 0, 0.9934, -0.9141, -0.3916, -0.1056, 0.389, -0.9201, 0.0449))
  soft(I[128], "Size", Vector3.new(1.7798, 0.6044, 1.6234))
  soft(I[128], "Color", Color3.new(1, 1, 1))
  soft(I[128], "Material", Enum.Material.SmoothPlastic)
  soft(I[128], "Transparency", 1)
  pcall(function() I[128].DoubleSided = true end)
  I[128].Anchored = true; I[128].CanCollide = false; I[128].CanQuery = false; I[128].CanTouch = false; I[128].CastShadow = false
  I[128].Parent = folder
  I[129] = Instance.new("SurfaceAppearance"); I[129].Name = "Look"
  I[129]:SetAttribute("SimPath", "ScarChip9.Look")
  soft(I[129], "Color", Color3.new(0.5403, 0.4792, 0.3474))
  I[129].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[129], tex(assets, "sim:stone_cel__em"))
  soft(I[129], "EmissiveStrength", 0.25)
  soft(I[129], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[129].Parent = I[128]
  I[130] = meshPart(assets, "sim:rock_4"); I[130].Name = "ScarChip10"
  I[130]:SetAttribute("SimPath", "ScarChip10")
  soft(I[130], "CFrame", CFrame.new(-0.3993, 1.1811, -17.917, 0.898, 0, -0.44, 0.4399, -0.022, 0.8978, -0.0097, -0.9998, -0.0198))
  soft(I[130], "Size", Vector3.new(0.6053, 0.5224, 0.4984))
  soft(I[130], "Color", Color3.new(1, 1, 1))
  soft(I[130], "Material", Enum.Material.SmoothPlastic)
  soft(I[130], "Transparency", 1)
  pcall(function() I[130].DoubleSided = true end)
  I[130].Anchored = true; I[130].CanCollide = false; I[130].CanQuery = false; I[130].CanTouch = false; I[130].CastShadow = false
  I[130].Parent = folder
  I[131] = Instance.new("SurfaceAppearance"); I[131].Name = "Look"
  I[131]:SetAttribute("SimPath", "ScarChip10.Look")
  soft(I[131], "Color", Color3.new(0.4523, 0.3744, 0.4322))
  I[131].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[131], tex(assets, "sim:stone_cel__em"))
  soft(I[131], "EmissiveStrength", 0.25)
  soft(I[131], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[131].Parent = I[130]
  I[132] = Instance.new("ParticleEmitter"); I[132].Name = "Tail"
  I[132]:SetAttribute("SimPath", "ScarChip10.Tail")
  soft(I[132], "Brightness", 8)
  soft(I[132], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[132], "Enabled", true)
  soft(I[132], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[132], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[132], "FlipbookBlendFrames", false)
  soft(I[132], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[132], "LightEmission", 0.3)
  soft(I[132], "LightInfluence", 0)
  soft(I[132], "Rate", 0)
  soft(I[132], "Rotation", NumberRange.new(0, 360))
  soft(I[132], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6771, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[132], "Speed", NumberRange.new(0, 0))
  I[132].Texture = tex(assets, "sim:fire_cel_4x4")
  I[132].Rate = 0
  I[132].Parent = I[130]
  I[133] = meshPart(assets, "sim:rock_0"); I[133].Name = "ScarChip11"
  I[133]:SetAttribute("SimPath", "ScarChip11")
  soft(I[133], "CFrame", CFrame.new(0.2058, 0.9984, -17.5299, -0.984, 0, 0.1781, -0.1761, 0.1476, -0.9732, -0.0263, -0.9891, -0.1452))
  soft(I[133], "Size", Vector3.new(0.8843, 0.6995, 0.8295))
  soft(I[133], "Color", Color3.new(1, 1, 1))
  soft(I[133], "Material", Enum.Material.SmoothPlastic)
  soft(I[133], "Transparency", 1)
  pcall(function() I[133].DoubleSided = true end)
  I[133].Anchored = true; I[133].CanCollide = false; I[133].CanQuery = false; I[133].CanTouch = false; I[133].CastShadow = false
  I[133].Parent = folder
  I[134] = Instance.new("SurfaceAppearance"); I[134].Name = "Look"
  I[134]:SetAttribute("SimPath", "ScarChip11.Look")
  soft(I[134], "Color", Color3.new(0.4908, 0.3769, 0.3434))
  I[134].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[134], tex(assets, "sim:stone_cel__em"))
  soft(I[134], "EmissiveStrength", 0.25)
  soft(I[134], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[134].Parent = I[133]
  I[135] = meshPart(assets, "sim:rock_1"); I[135].Name = "ScarChip12"
  I[135]:SetAttribute("SimPath", "ScarChip12")
  soft(I[135], "CFrame", CFrame.new(0.4052, 1.2965, -18.4978, -0.7339, 0, 0.6792, -0.1828, -0.9631, -0.1976, 0.6542, -0.2692, 0.7068))
  soft(I[135], "Size", Vector3.new(0.7684, 0.3724, 0.4707))
  soft(I[135], "Color", Color3.new(1, 1, 1))
  soft(I[135], "Material", Enum.Material.SmoothPlastic)
  soft(I[135], "Transparency", 1)
  pcall(function() I[135].DoubleSided = true end)
  I[135].Anchored = true; I[135].CanCollide = false; I[135].CanQuery = false; I[135].CanTouch = false; I[135].CastShadow = false
  I[135].Parent = folder
  I[136] = Instance.new("SurfaceAppearance"); I[136].Name = "Look"
  I[136]:SetAttribute("SimPath", "ScarChip12.Look")
  soft(I[136], "Color", Color3.new(0.5234, 0.4082, 0.3634))
  I[136].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[136], tex(assets, "sim:stone_cel__em"))
  soft(I[136], "EmissiveStrength", 0.25)
  soft(I[136], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[136].Parent = I[135]
  I[137] = Instance.new("ParticleEmitter"); I[137].Name = "Tail"
  I[137]:SetAttribute("SimPath", "ScarChip12.Tail")
  soft(I[137], "Brightness", 8)
  soft(I[137], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[137], "Enabled", true)
  soft(I[137], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[137], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[137], "FlipbookBlendFrames", false)
  soft(I[137], "Lifetime", NumberRange.new(0.3, 0.48))
  soft(I[137], "LightEmission", 0.3)
  soft(I[137], "LightInfluence", 0)
  soft(I[137], "Rate", 0)
  soft(I[137], "Rotation", NumberRange.new(0, 360))
  soft(I[137], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6771, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  soft(I[137], "Speed", NumberRange.new(0, 0))
  I[137].Texture = tex(assets, "sim:fire_cel_4x4")
  I[137].Rate = 0
  I[137].Parent = I[135]
  I[138] = meshPart(assets, "sim:rock_2"); I[138].Name = "ScarChip13"
  I[138]:SetAttribute("SimPath", "ScarChip13")
  soft(I[138], "CFrame", CFrame.new(0.3319, 0.8402, -17.5424, -0.3228, 0, 0.9465, 0.8922, 0.3337, 0.3043, -0.3158, 0.9427, -0.1077))
  soft(I[138], "Size", Vector3.new(1.2271, 1.5763, 1.734))
  soft(I[138], "Color", Color3.new(1, 1, 1))
  soft(I[138], "Material", Enum.Material.SmoothPlastic)
  soft(I[138], "Transparency", 1)
  pcall(function() I[138].DoubleSided = true end)
  I[138].Anchored = true; I[138].CanCollide = false; I[138].CanQuery = false; I[138].CanTouch = false; I[138].CastShadow = false
  I[138].Parent = folder
  I[139] = Instance.new("SurfaceAppearance"); I[139].Name = "Look"
  I[139]:SetAttribute("SimPath", "ScarChip13.Look")
  soft(I[139], "Color", Color3.new(0.5296, 0.4205, 0.4198))
  I[139].ColorMap = tex(assets, "sim:stone_cel")
  emissiveMask(I[139], tex(assets, "sim:stone_cel__em"))
  soft(I[139], "EmissiveStrength", 0.25)
  soft(I[139], "EmissiveTint", Color3.new(1, 0.5, 0.15))
  I[139].Parent = I[138]
  I[140] = Instance.new("Part"); I[140].Name = "ScarFlame0"
  I[140]:SetAttribute("SimPath", "ScarFlame0")
  soft(I[140], "CFrame", CFrame.new(0, 1.7188, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[140], "Size", Vector3.new(7.5, 0.3, 7.5))
  soft(I[140], "Transparency", 1)
  I[140].Anchored = true; I[140].CanCollide = false; I[140].CanQuery = false; I[140].CanTouch = false; I[140].CastShadow = false
  I[140].Parent = folder
  I[141] = Instance.new("ParticleEmitter"); I[141].Name = "Fire"
  I[141]:SetAttribute("SimPath", "ScarFlame0.Fire")
  soft(I[141], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[141], "Brightness", 5)
  soft(I[141], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[141], "Enabled", true)
  soft(I[141], "Lifetime", NumberRange.new(0.33, 0.72))
  soft(I[141], "LightEmission", 0.3)
  soft(I[141], "LightInfluence", 0)
  soft(I[141], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[141], "Rate", 0)
  soft(I[141], "Rotation", NumberRange.new(-14, 14))
  soft(I[141], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[141], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[141], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4688, 0), NumberSequenceKeypoint.new(0.3, 1.5625, 0.3906), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[141], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[141], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[141].Texture = tex(assets, "sim:flame_tongue")
  soft(I[141], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[141], "ZOffset", 1)
  I[141].Rate = 0
  I[141].Parent = I[140]
  I[142] = Instance.new("Part"); I[142].Name = "ScarFlame1"
  I[142]:SetAttribute("SimPath", "ScarFlame1")
  soft(I[142], "CFrame", CFrame.new(0, 1.0313, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[142], "Size", Vector3.new(5, 0.3, 5))
  soft(I[142], "Transparency", 1)
  I[142].Anchored = true; I[142].CanCollide = false; I[142].CanQuery = false; I[142].CanTouch = false; I[142].CastShadow = false
  I[142].Parent = folder
  I[143] = Instance.new("ParticleEmitter"); I[143].Name = "Fire"
  I[143]:SetAttribute("SimPath", "ScarFlame1.Fire")
  soft(I[143], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[143], "Brightness", 5)
  soft(I[143], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[143], "Enabled", true)
  soft(I[143], "Lifetime", NumberRange.new(0.33, 0.72))
  soft(I[143], "LightEmission", 0.3)
  soft(I[143], "LightInfluence", 0)
  soft(I[143], "Orientation", Enum.ParticleOrientation.FacingCameraWorldUp)
  soft(I[143], "Rate", 0)
  soft(I[143], "Rotation", NumberRange.new(-14, 14))
  soft(I[143], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[143], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[143], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2813, 0), NumberSequenceKeypoint.new(0.3, 0.9375, 0.2344), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[143], "Speed", NumberRange.new(0.1476, 0.7378))
  soft(I[143], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(1, 0.7, 0)}))
  I[143].Texture = tex(assets, "sim:flame_tongue")
  soft(I[143], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.6, 0.25, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[143], "ZOffset", 1)
  I[143].Rate = 0
  I[143].Parent = I[142]
  I[144] = Instance.new("Part"); I[144].Name = "ScarEmbers"
  I[144]:SetAttribute("SimPath", "ScarEmbers")
  soft(I[144], "CFrame", CFrame.new(0, 0.5, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[144], "Size", Vector3.new(10, 0.4, 10))
  soft(I[144], "Transparency", 1)
  I[144].Anchored = true; I[144].CanCollide = false; I[144].CanQuery = false; I[144].CanTouch = false; I[144].CastShadow = false
  I[144].Parent = folder
  I[145] = Instance.new("ParticleEmitter"); I[145].Name = "Up"
  I[145]:SetAttribute("SimPath", "ScarEmbers.Up")
  soft(I[145], "Acceleration", Vector3.new(0, 2.091, 0))
  soft(I[145], "Brightness", 8)
  soft(I[145], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[145], "Drag", 0.738)
  soft(I[145], "Enabled", true)
  soft(I[145], "Lifetime", NumberRange.new(0.9, 1.95))
  soft(I[145], "LightEmission", 1)
  soft(I[145], "LightInfluence", 0)
  soft(I[145], "Rate", 0)
  soft(I[145], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[145], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.225, 0.09), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[145], "Speed", NumberRange.new(2.2134, 6.6401))
  I[145].Texture = tex(assets, "sim:glow_soft")
  I[145].Rate = 0
  I[145].Parent = I[144]
  I[146] = Instance.new("Part"); I[146].Name = "Pop"
  I[146]:SetAttribute("SimPath", "Pop")
  soft(I[146], "CFrame", CFrame.new(0, 1.6, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[146], "Size", Vector3.new(1.28, 1.28, 1.28))
  soft(I[146], "Transparency", 1)
  soft(I[146], "Shape", Enum.PartType.Ball)
  I[146].Anchored = true; I[146].CanCollide = false; I[146].CanQuery = false; I[146].CanTouch = false; I[146].CastShadow = false
  I[146].Parent = folder
  I[147] = Instance.new("Attachment"); I[147].Name = "A"
  I[147]:SetAttribute("SimPath", "Pop.A")
  soft(I[147], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[147].Parent = I[146]
  I[148] = Instance.new("ParticleEmitter"); I[148].Name = "Flash"
  I[148]:SetAttribute("SimPath", "Pop.A.Flash")
  soft(I[148], "Brightness", 4)
  soft(I[148], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[148], "Enabled", true)
  soft(I[148], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[148], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[148], "FlipbookStartRandom", true)
  soft(I[148], "Lifetime", NumberRange.new(0.05, 0.05))
  soft(I[148], "LightEmission", 1)
  soft(I[148], "LightInfluence", 0)
  soft(I[148], "Rate", 0)
  soft(I[148], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2, 0), NumberSequenceKeypoint.new(1, 3.6, 0)}))
  soft(I[148], "Speed", NumberRange.new(0, 0))
  I[148].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[148], "ZOffset", 6)
  I[148].Rate = 0
  I[148].Parent = I[147]
  I[149] = Instance.new("ParticleEmitter"); I[149].Name = "Burst"
  I[149]:SetAttribute("SimPath", "Pop.A.Burst")
  soft(I[149], "Brightness", 8)
  soft(I[149], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.12, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[149], "Enabled", true)
  soft(I[149], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[149], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[149], "FlipbookBlendFrames", false)
  soft(I[149], "Lifetime", NumberRange.new(0.48, 0.48))
  soft(I[149], "LightInfluence", 0)
  soft(I[149], "Rate", 0)
  soft(I[149], "Rotation", NumberRange.new(0, 360))
  soft(I[149], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.4, 0), NumberSequenceKeypoint.new(1, 6, 0)}))
  soft(I[149], "Speed", NumberRange.new(0, 0))
  I[149].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[149], "ZOffset", 3)
  I[149].Rate = 0
  I[149].Parent = I[147]
  I[150] = Instance.new("ParticleEmitter"); I[150].Name = "Dark"
  I[150]:SetAttribute("SimPath", "Pop.A.Dark")
  soft(I[150], "Brightness", 3)
  soft(I[150], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.09, 0.04, 0.02)), ColorSequenceKeypoint.new(1, Color3.new(0.09, 0.04, 0.02))}))
  soft(I[150], "Enabled", true)
  soft(I[150], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[150], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[150], "FlipbookBlendFrames", false)
  soft(I[150], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[150], "LightInfluence", 0)
  soft(I[150], "Rate", 0)
  soft(I[150], "Rotation", NumberRange.new(0, 360))
  soft(I[150], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 3.2, 0), NumberSequenceKeypoint.new(1, 6.8, 0)}))
  soft(I[150], "Speed", NumberRange.new(0, 0))
  I[150].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[150], "ZOffset", 0.5)
  I[150].Rate = 0
  I[150].Parent = I[147]
  I[151] = Instance.new("ParticleEmitter"); I[151].Name = "Bolt"
  I[151]:SetAttribute("SimPath", "Pop.A.Bolt")
  soft(I[151], "Brightness", 6)
  soft(I[151], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[151], "Enabled", true)
  soft(I[151], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[151], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[151], "FlipbookStartRandom", true)
  soft(I[151], "Lifetime", NumberRange.new(0.07, 0.13))
  soft(I[151], "LightEmission", 1)
  soft(I[151], "LightInfluence", 0)
  soft(I[151], "Rate", 0)
  soft(I[151], "Rotation", NumberRange.new(0, 360))
  soft(I[151], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.8, 0.8), NumberSequenceKeypoint.new(1, 4.8, 1.2)}))
  soft(I[151], "Speed", NumberRange.new(0, 0))
  I[151].Texture = tex(assets, "sim:bolt_2x2")
  soft(I[151], "ZOffset", 4)
  I[151].Rate = 0
  I[151].Parent = I[147]
  I[152] = Instance.new("ParticleEmitter"); I[152].Name = "Needles"
  I[152]:SetAttribute("SimPath", "Pop.Needles")
  soft(I[152], "Brightness", 4.5)
  soft(I[152], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.33, 0.03))}))
  soft(I[152], "Drag", 3.689)
  soft(I[152], "Enabled", true)
  soft(I[152], "Lifetime", NumberRange.new(0.3, 0.69))
  soft(I[152], "LightEmission", 0.5)
  soft(I[152], "LightInfluence", 0)
  soft(I[152], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[152], "Rate", 0)
  soft(I[152], "Rotation", NumberRange.new(90, 90))
  soft(I[152], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[152], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 1, 0.36), NumberSequenceKeypoint.new(0.6, 0.68, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[152], "Speed", NumberRange.new(24.7897, 48.3989))
  soft(I[152], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[152].Texture = tex(assets, "sim:spark_needle")
  soft(I[152], "ZOffset", 2)
  I[152].Rate = 0
  I[152].Parent = I[146]
  I[153] = Instance.new("ParticleEmitter"); I[153].Name = "Fire"
  I[153]:SetAttribute("SimPath", "Pop.Fire")
  soft(I[153], "Acceleration", Vector3.new(0, 4.704, 0))
  soft(I[153], "Brightness", 7)
  soft(I[153], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.18, Color3.new(1, 0.45, 0.06)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[153], "Drag", 2.951)
  soft(I[153], "Enabled", true)
  soft(I[153], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[153], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[153], "FlipbookBlendFrames", false)
  soft(I[153], "Lifetime", NumberRange.new(0.525, 1.05))
  soft(I[153], "LightInfluence", 0)
  soft(I[153], "Rate", 0)
  soft(I[153], "RotSpeed", NumberRange.new(-60, 60))
  soft(I[153], "Rotation", NumberRange.new(0, 360))
  soft(I[153], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[153], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.64, 0), NumberSequenceKeypoint.new(0.3, 2, 0.56), NumberSequenceKeypoint.new(1, 0.48, 0)}))
  soft(I[153], "Speed", NumberRange.new(5.3121, 14.1655))
  I[153].Texture = tex(assets, "sim:fire_cel_4x4")
  soft(I[153], "ZOffset", 1.5)
  I[153].Rate = 0
  I[153].Parent = I[146]
  I[154] = Instance.new("ParticleEmitter"); I[154].Name = "Smoke"
  I[154]:SetAttribute("SimPath", "Pop.Smoke")
  soft(I[154], "Acceleration", Vector3.new(0, 3.659, 0))
  soft(I[154], "Brightness", 3)
  soft(I[154], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.26, 0.12)), ColorSequenceKeypoint.new(0.4, Color3.new(0.24, 0.16, 0.14)), ColorSequenceKeypoint.new(1, Color3.new(0.14, 0.11, 0.12))}))
  soft(I[154], "Drag", 2.213)
  soft(I[154], "Enabled", true)
  soft(I[154], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[154], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[154], "FlipbookBlendFrames", false)
  soft(I[154], "Lifetime", NumberRange.new(1.2, 2.25))
  soft(I[154], "LightInfluence", 0.1)
  soft(I[154], "Rate", 0)
  soft(I[154], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[154], "Rotation", NumberRange.new(0, 360))
  soft(I[154], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[154], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8, 0), NumberSequenceKeypoint.new(1, 2.6, 0.6)}))
  soft(I[154], "Speed", NumberRange.new(3.5414, 8.8535))
  I[154].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[154], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[154], "ZOffset", -1)
  I[154].Rate = 0
  I[154].Parent = I[146]
  I[155] = Instance.new("Part"); I[155].Name = "PopSky"
  I[155]:SetAttribute("SimPath", "PopSky")
  soft(I[155], "CFrame", CFrame.new(0, 1.6, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[155], "Size", Vector3.new(1, 1, 1))
  soft(I[155], "Transparency", 1)
  I[155].Anchored = true; I[155].CanCollide = false; I[155].CanQuery = false; I[155].CanTouch = false; I[155].CastShadow = false
  I[155].Parent = folder
  I[156] = Instance.new("Attachment"); I[156].Name = "A"
  I[156]:SetAttribute("SimPath", "PopSky.A")
  soft(I[156], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[156].Parent = I[155]
  I[157] = Instance.new("ParticleEmitter"); I[157].Name = "Up"
  I[157]:SetAttribute("SimPath", "PopSky.A.Up")
  soft(I[157], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[157], "Brightness", 4)
  soft(I[157], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.2, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(0.7, Color3.new(1, 0.33, 0.03)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[157], "Drag", 1.623)
  soft(I[157], "Enabled", true)
  soft(I[157], "Lifetime", NumberRange.new(0.675, 1.5))
  soft(I[157], "LightEmission", 1)
  soft(I[157], "LightInfluence", 0)
  soft(I[157], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[157], "Rate", 0)
  soft(I[157], "Rotation", NumberRange.new(90, 90))
  soft(I[157], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.96, 0.4), NumberSequenceKeypoint.new(0.4, 0.6, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[157], "Speed", NumberRange.new(20.0678, 43.677))
  soft(I[157], "SpreadAngle", Vector2.new(40, 40))
  soft(I[157], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 1.2, 0)}))
  I[157].Texture = tex(assets, "sim:spark_needle")
  soft(I[157], "ZOffset", 1)
  I[157].Rate = 0
  I[157].Parent = I[156]
  I[158] = Instance.new("ParticleEmitter"); I[158].Name = "Drops"
  I[158]:SetAttribute("SimPath", "PopSky.A.Drops")
  soft(I[158], "Acceleration", Vector3.new(0, -27.18, 0))
  soft(I[158], "Brightness", 9)
  soft(I[158], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[158], "Drag", 0.738)
  soft(I[158], "Enabled", true)
  soft(I[158], "Lifetime", NumberRange.new(1.2, 2.4))
  soft(I[158], "LightEmission", 1)
  soft(I[158], "LightInfluence", 0)
  soft(I[158], "Rate", 0)
  soft(I[158], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3, 0.1), NumberSequenceKeypoint.new(0.6, 0.21, 0.075), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[158], "Speed", NumberRange.new(9.4437, 27.1506))
  soft(I[158], "SpreadAngle", Vector2.new(65, 65))
  I[158].Texture = tex(assets, "sim:glow_soft")
  I[158].Rate = 0
  I[158].Parent = I[156]
  I[159] = Instance.new("Part"); I[159].Name = "Pillar0"
  I[159]:SetAttribute("SimPath", "Pillar0")
  soft(I[159], "CFrame", CFrame.new(0, 0.2, -18, 0, -1, 0, 1, 0, 0, 0, 0, 1))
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
  soft(I[161], "CFrame", CFrame.new(0, 18.2, -18, 0, -1, 0, 1, 0, 0, 0, 0, 1))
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
  soft(I[163], "Width0", 1.56)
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
  soft(I[164], "Width0", 0.8736)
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
  soft(I[165], "Width0", 0.312)
  soft(I[165], "Width1", 0.1)
  I[165].Parent = folder
  I[166] = Instance.new("Part"); I[166].Name = "Splash"
  I[166]:SetAttribute("SimPath", "Splash")
  soft(I[166], "CFrame", CFrame.new(0, 1.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[166], "Size", Vector3.new(1, 1, 1))
  soft(I[166], "Transparency", 1)
  I[166].Anchored = true; I[166].CanCollide = false; I[166].CanQuery = false; I[166].CanTouch = false; I[166].CastShadow = false
  I[166].Parent = folder
  I[167] = Instance.new("Attachment"); I[167].Name = "A"
  I[167]:SetAttribute("SimPath", "Splash.A")
  soft(I[167], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[167].Parent = I[166]
  I[168] = Instance.new("ParticleEmitter"); I[168].Name = "Blob"
  I[168]:SetAttribute("SimPath", "Splash.A.Blob")
  soft(I[168], "Acceleration", Vector3.new(0, -32.408, 0))
  soft(I[168], "Brightness", 9)
  soft(I[168], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.3, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[168], "Enabled", true)
  soft(I[168], "Lifetime", NumberRange.new(1.05, 1.8))
  soft(I[168], "LightEmission", 0.6)
  soft(I[168], "LightInfluence", 0)
  soft(I[168], "Rate", 0)
  soft(I[168], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.75, 0.25), NumberSequenceKeypoint.new(0.7, 0.5, 0.2), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[168], "Speed", NumberRange.new(13.2802, 28.0359))
  soft(I[168], "SpreadAngle", Vector2.new(55, 55))
  I[168].Texture = tex(assets, "sim:glow_soft")
  soft(I[168], "ZOffset", 1)
  I[168].Rate = 0
  I[168].Parent = I[167]
  I[169] = meshPart(assets, "sim:of_gear_a"); I[169].Name = "Gear0"
  I[169]:SetAttribute("SimPath", "Gear0")
  soft(I[169], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[169], "Size", Vector3.new(1.495, 0.2472, 1.4795))
  soft(I[169], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[169], "Material", Enum.Material.SmoothPlastic)
  soft(I[169], "Transparency", 1)
  pcall(function() I[169].DoubleSided = true end)
  I[169].Anchored = true; I[169].CanCollide = false; I[169].CanQuery = false; I[169].CanTouch = false; I[169].CastShadow = false
  I[169].Parent = folder
  I[170] = Instance.new("ParticleEmitter"); I[170].Name = "Tail"
  I[170]:SetAttribute("SimPath", "Gear0.Tail")
  soft(I[170], "Brightness", 3)
  soft(I[170], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[170], "Enabled", true)
  soft(I[170], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[170], "LightEmission", 1)
  soft(I[170], "LightInfluence", 0)
  soft(I[170], "Rate", 0)
  soft(I[170], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2996, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[170], "Speed", NumberRange.new(0, 0))
  I[170].Texture = tex(assets, "sim:glow_soft")
  I[170].Rate = 0
  I[170].Parent = I[169]
  I[171] = meshPart(assets, "sim:of_gear_a"); I[171].Name = "Gear0Glow"
  I[171]:SetAttribute("SimPath", "Gear0Glow")
  soft(I[171], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[171], "Size", Vector3.new(1.5697, 0.2595, 1.5535))
  soft(I[171], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[171], "Material", Enum.Material.Neon)
  soft(I[171], "Transparency", 1)
  pcall(function() I[171].DoubleSided = true end)
  I[171].Anchored = true; I[171].CanCollide = false; I[171].CanQuery = false; I[171].CanTouch = false; I[171].CastShadow = false
  I[171].Parent = folder
  I[172] = meshPart(assets, "sim:of_gear_b"); I[172].Name = "Gear1"
  I[172]:SetAttribute("SimPath", "Gear1")
  soft(I[172], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[172], "Size", Vector3.new(1.7257, 0.2594, 1.7257))
  soft(I[172], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[172], "Material", Enum.Material.SmoothPlastic)
  soft(I[172], "Transparency", 1)
  pcall(function() I[172].DoubleSided = true end)
  I[172].Anchored = true; I[172].CanCollide = false; I[172].CanQuery = false; I[172].CanTouch = false; I[172].CastShadow = false
  I[172].Parent = folder
  I[173] = Instance.new("ParticleEmitter"); I[173].Name = "Tail"
  I[173]:SetAttribute("SimPath", "Gear1.Tail")
  soft(I[173], "Brightness", 3)
  soft(I[173], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[173], "Enabled", true)
  soft(I[173], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[173], "LightEmission", 1)
  soft(I[173], "LightInfluence", 0)
  soft(I[173], "Rate", 0)
  soft(I[173], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3458, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[173], "Speed", NumberRange.new(0, 0))
  I[173].Texture = tex(assets, "sim:glow_soft")
  I[173].Rate = 0
  I[173].Parent = I[172]
  I[174] = meshPart(assets, "sim:of_gear_b"); I[174].Name = "Gear1Glow"
  I[174]:SetAttribute("SimPath", "Gear1Glow")
  soft(I[174], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[174], "Size", Vector3.new(1.812, 0.2723, 1.812))
  soft(I[174], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[174], "Material", Enum.Material.Neon)
  soft(I[174], "Transparency", 1)
  pcall(function() I[174].DoubleSided = true end)
  I[174].Anchored = true; I[174].CanCollide = false; I[174].CanQuery = false; I[174].CanTouch = false; I[174].CastShadow = false
  I[174].Parent = folder
  I[175] = meshPart(assets, "sim:of_gear_a"); I[175].Name = "Gear2"
  I[175]:SetAttribute("SimPath", "Gear2")
  soft(I[175], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[175], "Size", Vector3.new(1.3629, 0.2253, 1.3488))
  soft(I[175], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[175], "Material", Enum.Material.SmoothPlastic)
  soft(I[175], "Transparency", 1)
  pcall(function() I[175].DoubleSided = true end)
  I[175].Anchored = true; I[175].CanCollide = false; I[175].CanQuery = false; I[175].CanTouch = false; I[175].CastShadow = false
  I[175].Parent = folder
  I[176] = Instance.new("ParticleEmitter"); I[176].Name = "Tail"
  I[176]:SetAttribute("SimPath", "Gear2.Tail")
  soft(I[176], "Brightness", 3)
  soft(I[176], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[176], "Enabled", true)
  soft(I[176], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[176], "LightEmission", 1)
  soft(I[176], "LightInfluence", 0)
  soft(I[176], "Rate", 0)
  soft(I[176], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2731, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[176], "Speed", NumberRange.new(0, 0))
  I[176].Texture = tex(assets, "sim:glow_soft")
  I[176].Rate = 0
  I[176].Parent = I[175]
  I[177] = meshPart(assets, "sim:of_gear_a"); I[177].Name = "Gear2Glow"
  I[177]:SetAttribute("SimPath", "Gear2Glow")
  soft(I[177], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[177], "Size", Vector3.new(1.431, 0.2366, 1.4163))
  soft(I[177], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[177], "Material", Enum.Material.Neon)
  soft(I[177], "Transparency", 1)
  pcall(function() I[177].DoubleSided = true end)
  I[177].Anchored = true; I[177].CanCollide = false; I[177].CanQuery = false; I[177].CanTouch = false; I[177].CastShadow = false
  I[177].Parent = folder
  I[178] = meshPart(assets, "sim:of_gear_b"); I[178].Name = "Gear3"
  I[178]:SetAttribute("SimPath", "Gear3")
  soft(I[178], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[178], "Size", Vector3.new(1.0471, 0.1574, 1.0471))
  soft(I[178], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[178], "Material", Enum.Material.SmoothPlastic)
  soft(I[178], "Transparency", 1)
  pcall(function() I[178].DoubleSided = true end)
  I[178].Anchored = true; I[178].CanCollide = false; I[178].CanQuery = false; I[178].CanTouch = false; I[178].CastShadow = false
  I[178].Parent = folder
  I[179] = Instance.new("ParticleEmitter"); I[179].Name = "Tail"
  I[179]:SetAttribute("SimPath", "Gear3.Tail")
  soft(I[179], "Brightness", 3)
  soft(I[179], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[179], "Enabled", true)
  soft(I[179], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[179], "LightEmission", 1)
  soft(I[179], "LightInfluence", 0)
  soft(I[179], "Rate", 0)
  soft(I[179], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2098, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[179], "Speed", NumberRange.new(0, 0))
  I[179].Texture = tex(assets, "sim:glow_soft")
  I[179].Rate = 0
  I[179].Parent = I[178]
  I[180] = meshPart(assets, "sim:of_gear_b"); I[180].Name = "Gear3Glow"
  I[180]:SetAttribute("SimPath", "Gear3Glow")
  soft(I[180], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[180], "Size", Vector3.new(1.0994, 0.1652, 1.0994))
  soft(I[180], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[180], "Material", Enum.Material.Neon)
  soft(I[180], "Transparency", 1)
  pcall(function() I[180].DoubleSided = true end)
  I[180].Anchored = true; I[180].CanCollide = false; I[180].CanQuery = false; I[180].CanTouch = false; I[180].CastShadow = false
  I[180].Parent = folder
  I[181] = meshPart(assets, "sim:of_gear_a"); I[181].Name = "Gear4"
  I[181]:SetAttribute("SimPath", "Gear4")
  soft(I[181], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[181], "Size", Vector3.new(1.6307, 0.2696, 1.6138))
  soft(I[181], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[181], "Material", Enum.Material.SmoothPlastic)
  soft(I[181], "Transparency", 1)
  pcall(function() I[181].DoubleSided = true end)
  I[181].Anchored = true; I[181].CanCollide = false; I[181].CanQuery = false; I[181].CanTouch = false; I[181].CastShadow = false
  I[181].Parent = folder
  I[182] = Instance.new("ParticleEmitter"); I[182].Name = "Tail"
  I[182]:SetAttribute("SimPath", "Gear4.Tail")
  soft(I[182], "Brightness", 3)
  soft(I[182], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[182], "Enabled", true)
  soft(I[182], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[182], "LightEmission", 1)
  soft(I[182], "LightInfluence", 0)
  soft(I[182], "Rate", 0)
  soft(I[182], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3268, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[182], "Speed", NumberRange.new(0, 0))
  I[182].Texture = tex(assets, "sim:glow_soft")
  I[182].Rate = 0
  I[182].Parent = I[181]
  I[183] = meshPart(assets, "sim:of_gear_a"); I[183].Name = "Gear4Glow"
  I[183]:SetAttribute("SimPath", "Gear4Glow")
  soft(I[183], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[183], "Size", Vector3.new(1.7122, 0.2831, 1.6945))
  soft(I[183], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[183], "Material", Enum.Material.Neon)
  soft(I[183], "Transparency", 1)
  pcall(function() I[183].DoubleSided = true end)
  I[183].Anchored = true; I[183].CanCollide = false; I[183].CanQuery = false; I[183].CanTouch = false; I[183].CastShadow = false
  I[183].Parent = folder
  I[184] = meshPart(assets, "sim:of_gear_b"); I[184].Name = "Gear5"
  I[184]:SetAttribute("SimPath", "Gear5")
  soft(I[184], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[184], "Size", Vector3.new(1.4823, 0.2228, 1.4823))
  soft(I[184], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[184], "Material", Enum.Material.SmoothPlastic)
  soft(I[184], "Transparency", 1)
  pcall(function() I[184].DoubleSided = true end)
  I[184].Anchored = true; I[184].CanCollide = false; I[184].CanQuery = false; I[184].CanTouch = false; I[184].CastShadow = false
  I[184].Parent = folder
  I[185] = Instance.new("ParticleEmitter"); I[185].Name = "Tail"
  I[185]:SetAttribute("SimPath", "Gear5.Tail")
  soft(I[185], "Brightness", 3)
  soft(I[185], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[185], "Enabled", true)
  soft(I[185], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[185], "LightEmission", 1)
  soft(I[185], "LightInfluence", 0)
  soft(I[185], "Rate", 0)
  soft(I[185], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.297, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[185], "Speed", NumberRange.new(0, 0))
  I[185].Texture = tex(assets, "sim:glow_soft")
  I[185].Rate = 0
  I[185].Parent = I[184]
  I[186] = meshPart(assets, "sim:of_gear_b"); I[186].Name = "Gear5Glow"
  I[186]:SetAttribute("SimPath", "Gear5Glow")
  soft(I[186], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[186], "Size", Vector3.new(1.5564, 0.2339, 1.5564))
  soft(I[186], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[186], "Material", Enum.Material.Neon)
  soft(I[186], "Transparency", 1)
  pcall(function() I[186].DoubleSided = true end)
  I[186].Anchored = true; I[186].CanCollide = false; I[186].CanQuery = false; I[186].CanTouch = false; I[186].CastShadow = false
  I[186].Parent = folder
  I[187] = meshPart(assets, "sim:of_gear_a"); I[187].Name = "Gear6"
  I[187]:SetAttribute("SimPath", "Gear6")
  soft(I[187], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[187], "Size", Vector3.new(1.3654, 0.2257, 1.3513))
  soft(I[187], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[187], "Material", Enum.Material.SmoothPlastic)
  soft(I[187], "Transparency", 1)
  pcall(function() I[187].DoubleSided = true end)
  I[187].Anchored = true; I[187].CanCollide = false; I[187].CanQuery = false; I[187].CanTouch = false; I[187].CastShadow = false
  I[187].Parent = folder
  I[188] = Instance.new("ParticleEmitter"); I[188].Name = "Tail"
  I[188]:SetAttribute("SimPath", "Gear6.Tail")
  soft(I[188], "Brightness", 3)
  soft(I[188], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[188], "Enabled", true)
  soft(I[188], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[188], "LightEmission", 1)
  soft(I[188], "LightInfluence", 0)
  soft(I[188], "Rate", 0)
  soft(I[188], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2736, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[188], "Speed", NumberRange.new(0, 0))
  I[188].Texture = tex(assets, "sim:glow_soft")
  I[188].Rate = 0
  I[188].Parent = I[187]
  I[189] = meshPart(assets, "sim:of_gear_a"); I[189].Name = "Gear6Glow"
  I[189]:SetAttribute("SimPath", "Gear6Glow")
  soft(I[189], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[189], "Size", Vector3.new(1.4336, 0.237, 1.4188))
  soft(I[189], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[189], "Material", Enum.Material.Neon)
  soft(I[189], "Transparency", 1)
  pcall(function() I[189].DoubleSided = true end)
  I[189].Anchored = true; I[189].CanCollide = false; I[189].CanQuery = false; I[189].CanTouch = false; I[189].CastShadow = false
  I[189].Parent = folder
  I[190] = meshPart(assets, "sim:of_gear_b"); I[190].Name = "Gear7"
  I[190]:SetAttribute("SimPath", "Gear7")
  soft(I[190], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[190], "Size", Vector3.new(1.8084, 0.2718, 1.8084))
  soft(I[190], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[190], "Material", Enum.Material.SmoothPlastic)
  soft(I[190], "Transparency", 1)
  pcall(function() I[190].DoubleSided = true end)
  I[190].Anchored = true; I[190].CanCollide = false; I[190].CanQuery = false; I[190].CanTouch = false; I[190].CastShadow = false
  I[190].Parent = folder
  I[191] = Instance.new("ParticleEmitter"); I[191].Name = "Tail"
  I[191]:SetAttribute("SimPath", "Gear7.Tail")
  soft(I[191], "Brightness", 3)
  soft(I[191], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.4, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[191], "Enabled", true)
  soft(I[191], "Lifetime", NumberRange.new(0.21, 0.36))
  soft(I[191], "LightEmission", 1)
  soft(I[191], "LightInfluence", 0)
  soft(I[191], "Rate", 0)
  soft(I[191], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3624, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[191], "Speed", NumberRange.new(0, 0))
  I[191].Texture = tex(assets, "sim:glow_soft")
  I[191].Rate = 0
  I[191].Parent = I[190]
  I[192] = meshPart(assets, "sim:of_gear_b"); I[192].Name = "Gear7Glow"
  I[192]:SetAttribute("SimPath", "Gear7Glow")
  soft(I[192], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[192], "Size", Vector3.new(1.8988, 0.2854, 1.8988))
  soft(I[192], "Color", Color3.new(1, 0.62, 0.12))
  soft(I[192], "Material", Enum.Material.Neon)
  soft(I[192], "Transparency", 1)
  pcall(function() I[192].DoubleSided = true end)
  I[192].Anchored = true; I[192].CanCollide = false; I[192].CanQuery = false; I[192].CanTouch = false; I[192].CastShadow = false
  I[192].Parent = folder
  I[193] = meshPart(assets, "sim:of_bolt"); I[193].Name = "GearBolt0"
  I[193]:SetAttribute("SimPath", "GearBolt0")
  soft(I[193], "CFrame", CFrame.new(0.0531, 3.422, -17.8753, 0.9164, 0, 0.4002, -0.2843, -0.7039, 0.6509, 0.2817, -0.7103, -0.6451))
  soft(I[193], "Size", Vector3.new(0.2709, 0.4129, 0.3128))
  soft(I[193], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[193], "Material", Enum.Material.SmoothPlastic)
  soft(I[193], "Transparency", 1)
  pcall(function() I[193].DoubleSided = true end)
  I[193].Anchored = true; I[193].CanCollide = false; I[193].CanQuery = false; I[193].CanTouch = false; I[193].CastShadow = false
  I[193].Parent = folder
  I[194] = meshPart(assets, "sim:of_bolt"); I[194].Name = "GearBolt1"
  I[194]:SetAttribute("SimPath", "GearBolt1")
  soft(I[194], "CFrame", CFrame.new(0.0278, 3.6448, -17.7943, 0.0517, 0, -0.9987, -0.391, 0.9202, -0.0202, 0.9189, 0.3916, 0.0476))
  soft(I[194], "Size", Vector3.new(0.3691, 0.5626, 0.4262))
  soft(I[194], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[194], "Material", Enum.Material.SmoothPlastic)
  soft(I[194], "Transparency", 1)
  pcall(function() I[194].DoubleSided = true end)
  I[194].Anchored = true; I[194].CanCollide = false; I[194].CanQuery = false; I[194].CanTouch = false; I[194].CastShadow = false
  I[194].Parent = folder
  I[195] = meshPart(assets, "sim:of_bolt"); I[195].Name = "GearBolt2"
  I[195]:SetAttribute("SimPath", "GearBolt2")
  soft(I[195], "CFrame", CFrame.new(0.5227, 3.7273, -18.4831, 0.2059, 0, 0.9786, 0.738, 0.6567, -0.1553, -0.6427, 0.7541, 0.1352))
  soft(I[195], "Size", Vector3.new(0.3031, 0.462, 0.35))
  soft(I[195], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[195], "Material", Enum.Material.SmoothPlastic)
  soft(I[195], "Transparency", 1)
  pcall(function() I[195].DoubleSided = true end)
  I[195].Anchored = true; I[195].CanCollide = false; I[195].CanQuery = false; I[195].CanTouch = false; I[195].CastShadow = false
  I[195].Parent = folder
  I[196] = meshPart(assets, "sim:of_bolt"); I[196].Name = "GearBolt3"
  I[196]:SetAttribute("SimPath", "GearBolt3")
  soft(I[196], "CFrame", CFrame.new(0.4277, 3.7946, -17.7945, 0.6405, 0, -0.768, -0.6563, 0.5193, -0.5474, 0.3988, 0.8546, 0.3326))
  soft(I[196], "Size", Vector3.new(0.3786, 0.5771, 0.4372))
  soft(I[196], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[196], "Material", Enum.Material.SmoothPlastic)
  soft(I[196], "Transparency", 1)
  pcall(function() I[196].DoubleSided = true end)
  I[196].Anchored = true; I[196].CanCollide = false; I[196].CanQuery = false; I[196].CanTouch = false; I[196].CastShadow = false
  I[196].Parent = folder
  I[197] = meshPart(assets, "sim:of_bolt"); I[197].Name = "GearBolt4"
  I[197]:SetAttribute("SimPath", "GearBolt4")
  soft(I[197], "CFrame", CFrame.new(0.3607, 3.4463, -18.4191, 0.1178, 0, -0.993, -0.9555, -0.2723, -0.1133, -0.2704, 0.9622, -0.0321))
  soft(I[197], "Size", Vector3.new(0.2476, 0.3774, 0.2859))
  soft(I[197], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[197], "Material", Enum.Material.SmoothPlastic)
  soft(I[197], "Transparency", 1)
  pcall(function() I[197].DoubleSided = true end)
  I[197].Anchored = true; I[197].CanCollide = false; I[197].CanQuery = false; I[197].CanTouch = false; I[197].CastShadow = false
  I[197].Parent = folder
  I[198] = meshPart(assets, "sim:of_bolt"); I[198].Name = "GearBolt5"
  I[198]:SetAttribute("SimPath", "GearBolt5")
  soft(I[198], "CFrame", CFrame.new(0.1197, 3.2188, -18.3631, -0.7686, 0, -0.6397, -0.3497, -0.8373, 0.4202, -0.5356, 0.5467, 0.6436))
  soft(I[198], "Size", Vector3.new(0.2458, 0.3747, 0.2839))
  soft(I[198], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[198], "Material", Enum.Material.SmoothPlastic)
  soft(I[198], "Transparency", 1)
  pcall(function() I[198].DoubleSided = true end)
  I[198].Anchored = true; I[198].CanCollide = false; I[198].CanQuery = false; I[198].CanTouch = false; I[198].CastShadow = false
  I[198].Parent = folder
  I[199] = meshPart(assets, "sim:of_bolt"); I[199].Name = "GearBolt6"
  I[199]:SetAttribute("SimPath", "GearBolt6")
  soft(I[199], "CFrame", CFrame.new(0.1442, 3.7644, -17.9916, -0.1855, 0, -0.9827, -0.4117, -0.908, 0.0777, -0.8922, 0.419, 0.1684))
  soft(I[199], "Size", Vector3.new(0.321, 0.4893, 0.3707))
  soft(I[199], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[199], "Material", Enum.Material.SmoothPlastic)
  soft(I[199], "Transparency", 1)
  pcall(function() I[199].DoubleSided = true end)
  I[199].Anchored = true; I[199].CanCollide = false; I[199].CanQuery = false; I[199].CanTouch = false; I[199].CastShadow = false
  I[199].Parent = folder
  I[200] = meshPart(assets, "sim:of_bolt"); I[200].Name = "GearBolt7"
  I[200]:SetAttribute("SimPath", "GearBolt7")
  soft(I[200], "CFrame", CFrame.new(0.1528, 3.4798, -17.7849, -0.2672, 0, -0.9636, -0.7703, -0.6008, 0.2136, -0.579, 0.7994, 0.1605))
  soft(I[200], "Size", Vector3.new(0.2432, 0.3707, 0.2808))
  soft(I[200], "Color", Color3.new(1, 0.7, 0.3))
  soft(I[200], "Material", Enum.Material.SmoothPlastic)
  soft(I[200], "Transparency", 1)
  pcall(function() I[200].DoubleSided = true end)
  I[200].Anchored = true; I[200].CanCollide = false; I[200].CanQuery = false; I[200].CanTouch = false; I[200].CastShadow = false
  I[200].Parent = folder
  I[201] = Instance.new("Part"); I[201].Name = "Lamp0"
  I[201]:SetAttribute("SimPath", "Lamp0")
  soft(I[201], "CFrame", CFrame.new(-0.3, 5, -2.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[201], "Size", Vector3.new(1, 1, 1))
  soft(I[201], "Transparency", 1)
  I[201].Anchored = true; I[201].CanCollide = false; I[201].CanQuery = false; I[201].CanTouch = false; I[201].CastShadow = false
  I[201].Parent = folder
  I[202] = Instance.new("PointLight"); I[202].Name = "L"
  I[202]:SetAttribute("SimPath", "Lamp0.L")
  soft(I[202], "Brightness", 0)
  soft(I[202], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[202], "Enabled", true)
  soft(I[202], "Range", 20)
  I[202].Parent = I[201]
  I[203] = Instance.new("Part"); I[203].Name = "Lamp1"
  I[203]:SetAttribute("SimPath", "Lamp1")
  soft(I[203], "CFrame", CFrame.new(0, 3.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[203], "Size", Vector3.new(1, 1, 1))
  soft(I[203], "Transparency", 1)
  I[203].Anchored = true; I[203].CanCollide = false; I[203].CanQuery = false; I[203].CanTouch = false; I[203].CastShadow = false
  I[203].Parent = folder
  I[204] = Instance.new("PointLight"); I[204].Name = "L"
  I[204]:SetAttribute("SimPath", "Lamp1.L")
  soft(I[204], "Brightness", 0)
  soft(I[204], "Color", Color3.new(1, 0.68, 0.32))
  soft(I[204], "Enabled", true)
  soft(I[204], "Range", 28)
  I[204].Parent = I[203]
  I[205] = Instance.new("Part"); I[205].Name = "Late0"
  I[205]:SetAttribute("SimPath", "Late0")
  soft(I[205], "CFrame", CFrame.new(0, 1.2, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[205], "Size", Vector3.new(9, 2.4, 9))
  soft(I[205], "Transparency", 1)
  I[205].Anchored = true; I[205].CanCollide = false; I[205].CanQuery = false; I[205].CanTouch = false; I[205].CastShadow = false
  I[205].Parent = folder
  I[206] = Instance.new("ParticleEmitter"); I[206].Name = "Mote"
  I[206]:SetAttribute("SimPath", "Late0.Mote")
  soft(I[206], "Acceleration", Vector3.new(0, 1.4, 0))
  soft(I[206], "Brightness", 6)
  soft(I[206], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[206], "Drag", 0.6)
  soft(I[206], "Enabled", true)
  soft(I[206], "Lifetime", NumberRange.new(1.1, 2.1))
  soft(I[206], "LightEmission", 1)
  soft(I[206], "LightInfluence", 0)
  soft(I[206], "Rate", 0)
  soft(I[206], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[206], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.08), NumberSequenceKeypoint.new(0.7, 0.15, 0.06), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[206], "Speed", NumberRange.new(0.4, 1.6))
  I[206].Texture = tex(assets, "sim:glow_soft")
  I[206].Rate = 0
  I[206].Parent = I[205]
  I[207] = Instance.new("ParticleEmitter"); I[207].Name = "Wink"
  I[207]:SetAttribute("SimPath", "Late0.Wink")
  soft(I[207], "Brightness", 4)
  soft(I[207], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.95, 0.72)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.62, 0.12))}))
  soft(I[207], "Enabled", true)
  soft(I[207], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[207], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[207], "FlipbookStartRandom", true)
  soft(I[207], "Lifetime", NumberRange.new(0.35, 0.6))
  soft(I[207], "LightEmission", 0.9)
  soft(I[207], "LightInfluence", 0)
  soft(I[207], "Rate", 0)
  soft(I[207], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[207], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.45, 0.75, 0.25), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[207], "Speed", NumberRange.new(0.1, 0.1))
  I[207].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[207], "ZOffset", 2)
  I[207].Rate = 0
  I[207].Parent = I[205]
  I[208] = Instance.new("Part"); I[208].Name = "Late0Floor"
  I[208]:SetAttribute("SimPath", "Late0Floor")
  soft(I[208], "CFrame", CFrame.new(0, 0.4, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[208], "Size", Vector3.new(1, 1, 1))
  soft(I[208], "Transparency", 1)
  I[208].Anchored = true; I[208].CanCollide = false; I[208].CanQuery = false; I[208].CanTouch = false; I[208].CastShadow = false
  I[208].Parent = folder
  I[209] = Instance.new("Attachment"); I[209].Name = "A"
  I[209]:SetAttribute("SimPath", "Late0Floor.A")
  soft(I[209], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[209].Parent = I[208]
  I[210] = Instance.new("ParticleEmitter"); I[210].Name = "Ring"
  I[210]:SetAttribute("SimPath", "Late0Floor.A.Ring")
  soft(I[210], "Brightness", 4)
  soft(I[210], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[210], "Enabled", true)
  soft(I[210], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[210], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[210], "FlipbookBlendFrames", false)
  soft(I[210], "Lifetime", NumberRange.new(1.05, 1.05))
  soft(I[210], "LightEmission", 0.4)
  soft(I[210], "LightInfluence", 0)
  soft(I[210], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[210], "Rate", 0)
  soft(I[210], "Rotation", NumberRange.new(0, 360))
  soft(I[210], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.5, 0), NumberSequenceKeypoint.new(0.4, 8.5, 0), NumberSequenceKeypoint.new(1, 12, 0)}))
  soft(I[210], "Speed", NumberRange.new(0.01, 0.01))
  I[210].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[210], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35, 0), NumberSequenceKeypoint.new(0.5, 0.55, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[210].Rate = 0
  I[210].Parent = I[209]
  I[211] = Instance.new("ParticleEmitter"); I[211].Name = "Pool"
  I[211]:SetAttribute("SimPath", "Late0Floor.A.Pool")
  soft(I[211], "Brightness", 2)
  soft(I[211], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 0.62, 0.12)), ColorSequenceKeypoint.new(1, Color3.new(0.75, 0.16, 0.02))}))
  soft(I[211], "Enabled", true)
  soft(I[211], "Lifetime", NumberRange.new(1.8, 1.8))
  soft(I[211], "LightEmission", 0.8)
  soft(I[211], "LightInfluence", 0)
  soft(I[211], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[211], "Rate", 0)
  soft(I[211], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 6, 0), NumberSequenceKeypoint.new(1, 8.5, 0)}))
  soft(I[211], "Speed", NumberRange.new(0.01, 0.01))
  I[211].Texture = tex(assets, "sim:glow_falloff")
  soft(I[211], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.12, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.65, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  I[211].Rate = 0
  I[211].Parent = I[209]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck0.T0" then I[10].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck0.T1" then I[10].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck1.T0" then I[14].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck1.T1" then I[14].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck2.T0" then I[18].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck2.T1" then I[18].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck3.T0" then I[22].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck3.T1" then I[22].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck4.T0" then I[26].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Suck4.T1" then I[26].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Shot.T0" then I[55].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Shot.T1" then I[55].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Cork0.T0" then I[63].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Cork0.T1" then I[63].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Cork1.T0" then I[67].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Cork1.T1" then I[67].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Cork2.T0" then I[71].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Cork2.T1" then I[71].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[163].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[163].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[164].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[164].Attachment1 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar0.A" then I[165].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Pillar1.A" then I[165].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(28, 10.5, -9.5), Vector3.new(0, 4.4, -11.2)); cam.FieldOfView = 60 end
  task.delay(0.0000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 82.82 end)
  task.delay(0.0000, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(0.6502, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.0480, function() local x = find(h, "Suck0"); local P = {Vector3.new(4.3, 0.6, -1.3), Vector3.new(3.971, 0.789, -0.392), Vector3.new(3.476, 0.978, 0.381), Vector3.new(2.855, 1.167, 0.992), Vector3.new(2.153, 1.356, 1.425), Vector3.new(1.417, 1.544, 1.673), Vector3.new(0.689, 1.733, 1.743), Vector3.new(0.01, 1.922, 1.65), Vector3.new(-0.586, 2.111, 1.418), Vector3.new(-1.073, 2.3, 1.078), Vector3.new(-1.433, 2.489, 0.663), Vector3.new(-1.661, 2.678, 0.211), Vector3.new(-1.756, 2.867, -0.242), Vector3.new(-1.731, 3.056, -0.663), Vector3.new(-1.604, 3.244, -1.023), Vector3.new(-1.4, 3.433, -1.3), Vector3.new(-1.148, 3.622, -1.48), Vector3.new(-0.879, 3.811, -1.558), Vector3.new(-0.624, 4, -1.535)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.639, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0480, function() local x = find(h, "Suck0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0480, function() local x = find(h, "Suck2"); local P = {Vector3.new(-4.021, 0.6, 1.404), Vector3.new(-4.289, 0.789, 0.476), Vector3.new(-4.343, 0.978, -0.441), Vector3.new(-4.2, 1.167, -1.3), Vector3.new(-3.887, 1.356, -2.062), Vector3.new(-3.437, 1.544, -2.696), Vector3.new(-2.889, 1.733, -3.181), Vector3.new(-2.285, 1.922, -3.505), Vector3.new(-1.667, 2.111, -3.667), Vector3.new(-1.073, 2.3, -3.678), Vector3.new(-0.537, 2.489, -3.554), Vector3.new(-0.087, 2.678, -3.322), Vector3.new(0.256, 2.867, -3.012), Vector3.new(0.483, 3.056, -2.657), Vector3.new(0.592, 3.244, -2.291), Vector3.new(0.59, 3.433, -1.947), Vector3.new(0.492, 3.622, -1.653), Vector3.new(0.319, 3.811, -1.432), Vector3.new(0.1, 4, -1.3)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.639, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0480, function() local x = find(h, "Suck2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0480, function() local x = find(h, "Suck4"); local P = {Vector3.new(1.121, 0.6, -5.675), Vector3.new(1.883, 0.789, -5.082), Vector3.new(2.466, 0.978, -4.372), Vector3.new(2.855, 1.167, -3.592), Vector3.new(3.05, 1.356, -2.791), Vector3.new(3.058, 1.544, -2.014), Vector3.new(2.9, 1.733, -1.3), Vector3.new(2.602, 1.922, -0.683), Vector3.new(2.197, 2.111, -0.188), Vector3.new(1.723, 2.3, 0.169), Vector3.new(1.217, 2.489, 0.384), Vector3.new(0.717, 2.678, 0.461), Vector3.new(0.256, 2.867, 0.412), Vector3.new(-0.136, 3.056, 0.258), Vector3.new(-0.439, 3.244, 0.026), Vector3.new(-0.64, 3.433, -0.254), Vector3.new(-0.733, 3.622, -0.549), Vector3.new(-0.724, 3.811, -0.829), Vector3.new(-0.624, 4, -1.065)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.639, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.0480, function() local x = find(h, "Suck4.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.0960, function() local x = find(h, "Heart.A.Core"); if not x then return end; x.Rate = 22 end)
  task.delay(0.0960, function() local x = find(h, "Heart.A.Core"); if not x then return end; x.Enabled = true task.delay(0.654, function() local x = find(h, "Heart.A.Core"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.1680, function() local x = find(h, "Suck1"); local P = {Vector3.new(1.121, 0.6, 3.075), Vector3.new(0.156, 0.789, 3.043), Vector3.new(-0.732, 0.978, 2.811), Vector3.new(-1.505, 1.167, 2.409), Vector3.new(-2.133, 1.356, 1.875), Vector3.new(-2.597, 1.544, 1.251), Vector3.new(-2.889, 1.733, 0.581), Vector3.new(-3.01, 1.922, -0.093), Vector3.new(-2.974, 2.111, -0.732), Vector3.new(-2.8, 2.3, -1.3), Vector3.new(-2.517, 2.489, -1.771), Vector3.new(-2.158, 2.678, -2.127), Vector3.new(-1.756, 2.867, -2.358), Vector3.new(-1.348, 3.056, -2.464), Vector3.new(-0.967, 3.244, -2.455), Vector3.new(-0.64, 3.433, -2.346), Vector3.new(-0.391, 3.622, -2.162), Vector3.new(-0.234, 3.811, -1.93), Vector3.new(-0.176, 4, -1.68)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.6225, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1680, function() local x = find(h, "Suck1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1680, function() local x = find(h, "Suck3"); local P = {Vector3.new(-4.021, 0.6, -4.004), Vector3.new(-3.222, 0.789, -4.545), Vector3.new(-2.367, 0.978, -4.88), Vector3.new(-1.505, 1.167, -5.009), Vector3.new(-0.683, 1.356, -4.947), Vector3.new(0.059, 1.544, -4.715), Vector3.new(0.689, 1.733, -4.343), Vector3.new(1.183, 1.922, -3.869), Vector3.new(1.529, 2.111, -3.331), Vector3.new(1.723, 2.3, -2.769), Vector3.new(1.771, 2.489, -2.222), Vector3.new(1.689, 2.678, -1.723), Vector3.new(1.5, 2.867, -1.3), Vector3.new(1.232, 3.056, -0.974), Vector3.new(0.918, 3.244, -0.758), Vector3.new(0.59, 3.433, -0.653), Vector3.new(0.28, 3.622, -0.656), Vector3.new(0.017, 3.811, -0.752), Vector3.new(-0.176, 4, -0.92)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.6225, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.1680, function() local x = find(h, "Suck3.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.1920, function() local x = find(h, "Heart.A.Bolt"); if not x then return end; x.Rate = 26 end)
  task.delay(0.1920, function() local x = find(h, "Heart.A.Bolt"); if not x then return end; x.Enabled = true task.delay(0.558, function() local x = find(h, "Heart.A.Bolt"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.6870, function() local x = find(h, "Suck0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.6870, function() local x = find(h, "Suck2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.6870, function() local x = find(h, "Suck4.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.6870, function() local x = find(h, "Shot"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7500, function() local x = find(h, "Muzzle.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "Muzzle.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "Muzzle.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "Muzzle.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "Muzzle.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(16) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "MuzzleSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "MuzzleSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7500, function() local x = find(h, "Shot"); local P = {Vector3.new(-0.3, 5, -2.2), Vector3.new(-0.2, 5.4, -7), Vector3.new(0, 4.7, -13), Vector3.new(0, 3.2, -18)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.55, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 1, 0, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7500, function() local x = find(h, "Shot"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 0.55); local ang = math.rad(981.818 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 0.55 then c:Disconnect() end end) end)
  task.delay(0.7500, function() local x = find(h, "Shot.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7500, function() local x = find(h, "Shot.A.Flame"); if not x then return end; x.Rate = 97.88 end)
  task.delay(0.7500, function() local x = find(h, "Shot.A.Flame"); if not x then return end; x.Enabled = true task.delay(0.55, function() local x = find(h, "Shot.A.Flame"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7500, function() local x = find(h, "Shot.A.Halo"); if not x then return end; x.Rate = 30 end)
  task.delay(0.7500, function() local x = find(h, "Shot.A.Halo"); if not x then return end; x.Enabled = true task.delay(0.55, function() local x = find(h, "Shot.A.Halo"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7500, function() local x = find(h, "Shot.A.Spill"); if not x then return end; x.Rate = 52.7 end)
  task.delay(0.7500, function() local x = find(h, "Shot.A.Spill"); if not x then return end; x.Enabled = true task.delay(0.55, function() local x = find(h, "Shot.A.Spill"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.7500, function() local x = find(h, "Cork0"); local P = {Vector3.new(0.135, 5, -2.2), Vector3.new(0.24, 5.09, -2.529), Vector3.new(0.323, 5.211, -2.858), Vector3.new(0.377, 5.357, -3.188), Vector3.new(0.396, 5.52, -3.517), Vector3.new(0.375, 5.693, -3.846), Vector3.new(0.312, 5.864, -4.175), Vector3.new(0.206, 6.024, -4.504), Vector3.new(0.062, 6.163, -4.833), Vector3.new(-0.118, 6.271, -5.163), Vector3.new(-0.326, 6.341, -5.492), Vector3.new(-0.554, 6.365, -5.821), Vector3.new(-0.791, 6.341, -6.15), Vector3.new(-1.028, 6.265, -6.479), Vector3.new(-1.253, 6.138, -6.808), Vector3.new(-1.456, 5.962, -7.138), Vector3.new(-1.628, 5.744, -7.467), Vector3.new(-1.76, 5.49, -7.796), Vector3.new(-1.845, 5.209, -8.125), Vector3.new(-1.879, 4.911, -8.454), Vector3.new(-1.86, 4.608, -8.783), Vector3.new(-1.789, 4.31, -9.113), Vector3.new(-1.668, 4.028, -9.442), Vector3.new(-1.503, 3.771, -9.771), Vector3.new(-1.3, 3.55, -10.1), Vector3.new(-1.07, 3.369, -10.429), Vector3.new(-0.821, 3.234, -10.758), Vector3.new(-0.565, 3.146, -11.088), Vector3.new(-0.312, 3.106, -11.417), Vector3.new(-0.074, 3.11, -11.746), Vector3.new(0.141, 3.153, -12.075), Vector3.new(0.325, 3.229, -12.404), Vector3.new(0.472, 3.329, -12.733), Vector3.new(0.577, 3.444, -13.062), Vector3.new(0.639, 3.563, -13.392), Vector3.new(0.659, 3.678, -13.721), Vector3.new(0.64, 3.778, -14.05), Vector3.new(0.587, 3.855, -14.379), Vector3.new(0.506, 3.903, -14.708), Vector3.new(0.405, 3.916, -15.038), Vector3.new(0.295, 3.892, -15.367), Vector3.new(0.183, 3.831, -15.696), Vector3.new(0.129, 3.766, -16.025), Vector3.new(0.115, 3.717, -16.354), Vector3.new(0.097, 3.664, -16.683), Vector3.new(0.076, 3.606, -17.012), Vector3.new(0.052, 3.543, -17.342), Vector3.new(0.026, 3.474, -17.671), Vector3.new(0, 3.4, -18)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.55, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7500, function() local x = find(h, "Cork0.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7500, function() local x = find(h, "Cork1"); local P = {Vector3.new(-0.517, 5.376, -2.2), Vector3.new(-0.637, 5.42, -2.529), Vector3.new(-0.772, 5.428, -2.858), Vector3.new(-0.915, 5.399, -3.188), Vector3.new(-1.056, 5.329, -3.517), Vector3.new(-1.186, 5.219, -3.846), Vector3.new(-1.294, 5.072, -4.175), Vector3.new(-1.372, 4.893, -4.504), Vector3.new(-1.413, 4.688, -4.833), Vector3.new(-1.411, 4.467, -5.163), Vector3.new(-1.363, 4.238, -5.492), Vector3.new(-1.267, 4.013, -5.821), Vector3.new(-1.125, 3.801, -6.15), Vector3.new(-0.941, 3.612, -6.479), Vector3.new(-0.72, 3.457, -6.808), Vector3.new(-0.47, 3.341, -7.138), Vector3.new(-0.2, 3.271, -7.467), Vector3.new(0.079, 3.25, -7.796), Vector3.new(0.356, 3.279, -8.125), Vector3.new(0.619, 3.358, -8.454), Vector3.new(0.86, 3.481, -8.783), Vector3.new(1.067, 3.644, -9.113), Vector3.new(1.233, 3.837, -9.442), Vector3.new(1.352, 4.053, -9.771), Vector3.new(1.421, 4.279, -10.1), Vector3.new(1.438, 4.505, -10.429), Vector3.new(1.405, 4.721, -10.758), Vector3.new(1.324, 4.915, -11.088), Vector3.new(1.202, 5.079, -11.417), Vector3.new(1.046, 5.205, -11.746), Vector3.new(0.866, 5.287, -12.075), Vector3.new(0.671, 5.323, -12.404), Vector3.new(0.472, 5.31, -12.733), Vector3.new(0.279, 5.251, -13.062), Vector3.new(0.101, 5.149, -13.392), Vector3.new(-0.053, 5.01, -13.721), Vector3.new(-0.176, 4.842, -14.05), Vector3.new(-0.264, 4.652, -14.379), Vector3.new(-0.314, 4.451, -14.708), Vector3.new(-0.326, 4.248, -15.038), Vector3.new(-0.302, 4.052, -15.367), Vector3.new(-0.246, 3.873, -15.696), Vector3.new(-0.217, 3.743, -16.025), Vector3.new(-0.223, 3.638, -16.354), Vector3.new(-0.223, 3.531, -16.683), Vector3.new(-0.219, 3.423, -17.012), Vector3.new(-0.209, 3.314, -17.342), Vector3.new(-0.193, 3.206, -17.671), Vector3.new(-0.173, 3.1, -18)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.55, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7500, function() local x = find(h, "Cork1.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7500, function() local x = find(h, "Cork2"); local P = {Vector3.new(-0.517, 4.624, -2.2), Vector3.new(-0.484, 4.496, -2.529), Vector3.new(-0.413, 4.371, -2.858), Vector3.new(-0.306, 4.258, -3.188), Vector3.new(-0.165, 4.167, -3.517), Vector3.new(0.005, 4.104, -3.846), Vector3.new(0.195, 4.078, -4.175), Vector3.new(0.397, 4.092, -4.504), Vector3.new(0.601, 4.149, -4.833), Vector3.new(0.798, 4.25, -5.163), Vector3.new(0.976, 4.392, -5.492), Vector3.new(1.127, 4.571, -5.821), Vector3.new(1.241, 4.781, -6.15), Vector3.new(1.312, 5.014, -6.479), Vector3.new(1.335, 5.259, -6.808), Vector3.new(1.307, 5.506, -7.138), Vector3.new(1.228, 5.744, -7.467), Vector3.new(1.1, 5.962, -7.796), Vector3.new(0.927, 6.15, -8.125), Vector3.new(0.716, 6.298, -8.454), Vector3.new(0.475, 6.4, -8.783), Vector3.new(0.216, 6.45, -9.113), Vector3.new(-0.053, 6.445, -9.442), Vector3.new(-0.319, 6.384, -9.771), Vector3.new(-0.571, 6.271, -10.1), Vector3.new(-0.8, 6.109, -10.429), Vector3.new(-0.996, 5.905, -10.758), Vector3.new(-1.153, 5.666, -11.088), Vector3.new(-1.264, 5.404, -11.417), Vector3.new(-1.329, 5.127, -11.746), Vector3.new(-1.345, 4.848, -12.075), Vector3.new(-1.315, 4.575, -12.404), Vector3.new(-1.244, 4.32, -12.733), Vector3.new(-1.137, 4.089, -13.062), Vector3.new(-1.003, 3.89, -13.392), Vector3.new(-0.85, 3.727, -13.721), Vector3.new(-0.689, 3.603, -14.05), Vector3.new(-0.529, 3.517, -14.379), Vector3.new(-0.379, 3.467, -14.708), Vector3.new(-0.248, 3.448, -15.038), Vector3.new(-0.142, 3.455, -15.367), Vector3.new(-0.068, 3.48, -15.696), Vector3.new(-0.024, 3.455, -16.025), Vector3.new(0.014, 3.386, -16.354), Vector3.new(0.052, 3.321, -16.683), Vector3.new(0.087, 3.26, -17.012), Vector3.new(0.119, 3.203, -17.342), Vector3.new(0.148, 3.15, -17.671), Vector3.new(0.173, 3.1, -18)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.55, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Quad, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(0.7500, function() local x = find(h, "Cork2.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.7500, function() local x = find(h, "Lamp0.L"); if not x then return end; x.Brightness = 1.3 end)
  task.delay(0.7500, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.08 end)
  task.delay(0.7635, function() local x = find(h, "Muzzle.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7725, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(0.7770, function() local x = find(h, "Sonic.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7905, function() local x = find(h, "Suck1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.7905, function() local x = find(h, "Suck3.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.8310, function() local x = find(h, "Muzzle.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8310, function() local x = find(h, "Lamp0.L"); TweenService:Create(x, TweenInfo.new(0.644, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(0.8445, function() local x = find(h, "Muzzle.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8445, function() local x = find(h, "Sonic.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.8580, function() local x = find(h, "MuzzleSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9201, function() local x = find(h, "Air0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.9876, function() local x = find(h, "Air0.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0795, function() local x = find(h, "Air1.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1670, function() local x = find(h, "Air1.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3000, function() local x = find(h, "Shot"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.3000, function() local x = find(h, "Shot.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.3000, function() local x = find(h, "Cork0.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.3000, function() local x = find(h, "Cork1.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.3000, function() local x = find(h, "Cork2.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(1.3000, function() local x = find(h, "Hit.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3000, function() local x = find(h, "Hit.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3000, function() local x = find(h, "Hit.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3000, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3000, function() local x = find(h, "Hit.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3000, function() local x = find(h, "HitSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(46) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3000, function() local x = find(h, "HitSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(46) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3000, function() local x = find(h, "Splash.A.Blob"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3000, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() local x = find(h, "Gear0"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(-0.124, 4.864, -18.745), Vector3.new(-0.248, 5.787, -19.491), Vector3.new(-0.371, 5.969, -20.236), Vector3.new(-0.495, 5.411, -20.981), Vector3.new(-0.619, 4.112, -21.726), Vector3.new(-0.743, 2.072, -22.472), Vector3.new(-0.826, 0.3, -22.969)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1751, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear0"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5951); local ang = math.rad(354.276 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5951 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.3000, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(-0.124, 4.864, -18.745), Vector3.new(-0.248, 5.787, -19.491), Vector3.new(-0.371, 5.969, -20.236), Vector3.new(-0.495, 5.411, -20.981), Vector3.new(-0.619, 4.112, -21.726), Vector3.new(-0.743, 2.072, -22.472), Vector3.new(-0.826, 0.3, -22.969)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1751, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear0Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5951); local ang = math.rad(354.276 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5951 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.3000, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = true task.delay(0.8225, function() local x = find(h, "Gear0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3000, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() local x = find(h, "Gear1"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(0.431, 4.291, -18.367), Vector3.new(0.861, 4.843, -18.735), Vector3.new(1.292, 4.857, -19.102), Vector3.new(1.722, 4.332, -19.469), Vector3.new(2.153, 3.269, -19.837), Vector3.new(2.583, 1.667, -20.204), Vector3.new(2.87, 0.3, -20.449)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1161, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear1"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5361); local ang = math.rad(354.275 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5361 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.3000, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(0.431, 4.291, -18.367), Vector3.new(0.861, 4.843, -18.735), Vector3.new(1.292, 4.857, -19.102), Vector3.new(1.722, 4.332, -19.469), Vector3.new(2.153, 3.269, -19.837), Vector3.new(2.583, 1.667, -20.204), Vector3.new(2.87, 0.3, -20.449)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.1161, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear1Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.5361); local ang = math.rad(354.275 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.5361 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.3000, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = true task.delay(0.7812, function() local x = find(h, "Gear1.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3000, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() local x = find(h, "Gear2"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(0.626, 5.869, -18.095), Vector3.new(1.251, 7.442, -18.191), Vector3.new(1.877, 7.92, -18.286), Vector3.new(2.502, 7.303, -18.381), Vector3.new(3.128, 5.59, -18.477), Vector3.new(3.753, 2.781, -18.572), Vector3.new(4.171, 0.3, -18.635)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2785, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear2"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6985); local ang = math.rad(354.292 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6985 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.3000, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(0.626, 5.869, -18.095), Vector3.new(1.251, 7.442, -18.191), Vector3.new(1.877, 7.92, -18.286), Vector3.new(2.502, 7.303, -18.381), Vector3.new(3.128, 5.59, -18.477), Vector3.new(3.753, 2.781, -18.572), Vector3.new(4.171, 0.3, -18.635)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2785, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear2Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6985); local ang = math.rad(354.292 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6985 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.3000, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = true task.delay(0.895, function() local x = find(h, "Gear2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3000, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() local x = find(h, "Gear3"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(0.396, 5.296, -17.388), Vector3.new(0.791, 6.499, -16.776), Vector3.new(1.187, 6.808, -16.164), Vector3.new(1.583, 6.225, -15.553), Vector3.new(1.978, 4.747, -14.941), Vector3.new(2.374, 2.377, -14.329), Vector3.new(2.638, 0.3, -13.921)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2196, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear3"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6396); local ang = math.rad(354.277 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6396 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.3000, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(0.396, 5.296, -17.388), Vector3.new(0.791, 6.499, -16.776), Vector3.new(1.187, 6.808, -16.164), Vector3.new(1.583, 6.225, -15.553), Vector3.new(1.978, 4.747, -14.941), Vector3.new(2.374, 2.377, -14.329), Vector3.new(2.638, 0.3, -13.921)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2196, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear3Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6396); local ang = math.rad(354.277 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6396 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.3000, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = true task.delay(0.8537, function() local x = find(h, "Gear3.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3000, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() local x = find(h, "Gear4"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(-0.075, 5.11, -17.119), Vector3.new(-0.15, 6.192, -16.239), Vector3.new(-0.224, 6.447, -15.358), Vector3.new(-0.299, 5.874, -14.478), Vector3.new(-0.374, 4.474, -13.597), Vector3.new(-0.449, 2.245, -12.717), Vector3.new(-0.499, 0.3, -12.129)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2004, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear4"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6204); local ang = math.rad(354.285 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6204 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.3000, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(-0.075, 5.11, -17.119), Vector3.new(-0.15, 6.192, -16.239), Vector3.new(-0.224, 6.447, -15.358), Vector3.new(-0.299, 5.874, -14.478), Vector3.new(-0.374, 4.474, -13.597), Vector3.new(-0.449, 2.245, -12.717), Vector3.new(-0.499, 0.3, -12.129)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2004, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear4Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6204); local ang = math.rad(354.285 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6204 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.3000, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = true task.delay(0.8403, function() local x = find(h, "Gear4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3000, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() local x = find(h, "Gear5"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(-0.44, 5.488, -17.646), Vector3.new(-0.881, 6.814, -17.291), Vector3.new(-1.321, 7.18, -16.937), Vector3.new(-1.762, 6.585, -16.582), Vector3.new(-2.202, 5.029, -16.228), Vector3.new(-2.643, 2.512, -15.873), Vector3.new(-2.936, 0.3, -15.637)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2393, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear5"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6593); local ang = math.rad(354.279 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6593 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.3000, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(-0.44, 5.488, -17.646), Vector3.new(-0.881, 6.814, -17.291), Vector3.new(-1.321, 7.18, -16.937), Vector3.new(-1.762, 6.585, -16.582), Vector3.new(-2.202, 5.029, -16.228), Vector3.new(-2.643, 2.512, -15.873), Vector3.new(-2.936, 0.3, -15.637)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.2393, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear5Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.6593); local ang = math.rad(354.279 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.6593 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.3000, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = true task.delay(0.8675, function() local x = find(h, "Gear5.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3000, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() local x = find(h, "Gear6"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(-0.548, 5.66, -17.931), Vector3.new(-1.096, 7.098, -17.862), Vector3.new(-1.644, 7.515, -17.794), Vector3.new(-2.192, 6.909, -17.725), Vector3.new(-2.74, 5.282, -17.656), Vector3.new(-3.288, 2.634, -17.587), Vector3.new(-3.653, 0.3, -17.541)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.257, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear6"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.677); local ang = math.rad(354.288 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.677 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.3000, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(-0.548, 5.66, -17.931), Vector3.new(-1.096, 7.098, -17.862), Vector3.new(-1.644, 7.515, -17.794), Vector3.new(-2.192, 6.909, -17.725), Vector3.new(-2.74, 5.282, -17.656), Vector3.new(-3.288, 2.634, -17.587), Vector3.new(-3.653, 0.3, -17.541)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.257, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear6Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.677); local ang = math.rad(354.288 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.677 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.3000, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = true task.delay(0.8799, function() local x = find(h, "Gear6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3000, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() local x = find(h, "Gear7"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(-0.536, 5.417, -18.708), Vector3.new(-1.072, 6.698, -19.416), Vector3.new(-1.608, 7.043, -20.124), Vector3.new(-2.144, 6.452, -20.832), Vector3.new(-2.68, 4.925, -21.54), Vector3.new(-3.216, 2.462, -22.248), Vector3.new(-3.573, 0.3, -22.72)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.232, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear7"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.652); local ang = math.rad(354.28 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.652 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 0.84 end)
  task.delay(1.3000, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(0, 3.2, -18), Vector3.new(-0.536, 5.417, -18.708), Vector3.new(-1.072, 6.698, -19.416), Vector3.new(-1.608, 7.043, -20.124), Vector3.new(-2.144, 6.452, -20.832), Vector3.new(-2.68, 4.925, -21.54), Vector3.new(-3.216, 2.462, -22.248), Vector3.new(-3.573, 0.3, -22.72)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 1.232, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0, -1, 0, 0.9063, 0, -0.4226, 0.4226, 0, 0.9063) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear7Glow"); if not x then return end; local t0 = os.clock(); local last, prev = nil, 0; local c; c = RunService.Heartbeat:Connect(function() if not x.Parent then c:Disconnect() return end; local a = math.min(os.clock() - t0, 1.652); local ang = math.rad(354.28 * a); local cur = x.CFrame; local base = cur; if last and (cur.Position - last.Position).Magnitude < 1e-3 and cur.LookVector:Dot(last.LookVector) > 0.99999 and cur.UpVector:Dot(last.UpVector) > 0.99999 then base = cur * CFrame.Angles(0, -prev, 0) end; local out = base * CFrame.Angles(0, ang, 0); x.CFrame = out; last = out; prev = ang; if a >= 1.652 then c:Disconnect() end end) end)
  task.delay(1.3000, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.3000, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = true task.delay(0.8624, function() local x = find(h, "Gear7.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3000, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() toss(h, "GearBolt0", Vector3.new(-21.84, 36.73, 2.16), Vector3.new(-0.330, 1.942, -4.878)) end)
  task.delay(1.3000, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() toss(h, "GearBolt1", Vector3.new(11.33, 37.58, 10.05), Vector3.new(2.990, 5.880, -1.467)) end)
  task.delay(1.3000, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() toss(h, "GearBolt2", Vector3.new(-14.8, 27.02, -4.91), Vector3.new(1.188, 1.176, 5.644)) end)
  task.delay(1.3000, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() toss(h, "GearBolt3", Vector3.new(11.44, 31.47, -2.65), Vector3.new(-3.003, -6.095, 4.942)) end)
  task.delay(1.3000, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() toss(h, "GearBolt4", Vector3.new(-5.11, 37.62, 17.61), Vector3.new(6.711, 0.076, 6.960)) end)
  task.delay(1.3000, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() toss(h, "GearBolt5", Vector3.new(-19.76, 27.56, -8.38), Vector3.new(-0.553, 0.280, 2.009)) end)
  task.delay(1.3000, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() toss(h, "GearBolt6", Vector3.new(2.13, 28.3, -15.99), Vector3.new(1.117, -6.701, 1.617)) end)
  task.delay(1.3000, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3000, function() toss(h, "GearBolt7", Vector3.new(19.24, 29.13, -9.65), Vector3.new(1.294, -2.513, -1.900)) end)
  task.delay(1.3000, function() local x = find(h, "Lamp1.L"); if not x then return end; x.Brightness = 2 end)
  task.delay(1.3000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.18 end)
  task.delay(1.3000, function() if h.screen == false then return end; camfx("shake", {amp = 0.6, freq = 24, time = 0.56}) end)
  task.delay(1.3175, function() local x = find(h, "Hit.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3175, function() local x = find(h, "Floor.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3175, function() local x = find(h, "Floor.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(40) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3175, function() local x = find(h, "FloorDome"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(1.3175, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(28, 10.08, 28)}):Play() end)
  task.delay(1.3175, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 5.09, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 5.09, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.3175, function() local x = find(h, "FloorShell"); if not x then return end; x.Transparency = 0.86 end)
  task.delay(1.3175, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(25.76, 9.2736, 25.76)}):Play() end)
  task.delay(1.3175, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.735, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0, 4.6868, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0, 4.6868, -18, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.3175, function() local x = find(h, "ScarCrack0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3175, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(0.21, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(25, 0.05, 25)}):Play() end)
  task.delay(1.3175, function() local x = find(h, "ScarCrack1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3175, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(0.2975, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(18, 0.05, 18)}):Play() end)
  task.delay(1.3175, function() local x = find(h, "ScarCrack2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3175, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(0.385, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(12.5, 0.05, 12.5)}):Play() end)
  task.delay(1.3175, function() local x = find(h, "ScarCrack3"); if not x then return end; x.Transparency = 0.2 end)
  task.delay(1.3175, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(0.4725, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(23.75, 0.05, 23.75)}):Play() end)
  task.delay(1.3350, function() local x = find(h, "ScarRim"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3350, function() local x = find(h, "ScarRim"); x.Size = Vector3.new(5.1497, 0.05, 5.3499); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(8.5829, 1.7857, 8.9165)}):Play() end)
  task.delay(1.3350, function() local x = find(h, "ScarRim"); TweenService:Create(x, TweenInfo.new(0.315, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0284, 0.3729, -18.0309, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907) or CFrame.new(0.0284, 0.3729, -18.0309, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907)}):Play() end)
  task.delay(1.3350, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3350, function() toss(h, "ScarChip0", Vector3.new(-20.56, 23.8, 3.66), Vector3.new(-5.499, -3.988, 5.969)) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3350, function() toss(h, "ScarChip1", Vector3.new(14.19, 23.91, -18.09), Vector3.new(-0.369, -5.734, 6.068)) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3350, function() toss(h, "ScarChip2", Vector3.new(-6.31, 37.88, -13.63), Vector3.new(-6.378, -6.335, 1.764)) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3350, function() toss(h, "ScarChip3", Vector3.new(-19.02, 32.29, -14.91), Vector3.new(5.645, -5.571, -6.121)) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3350, function() toss(h, "ScarChip4", Vector3.new(6.73, 20.4, 23.02), Vector3.new(-2.946, 6.507, 3.843)) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3350, function() toss(h, "ScarChip5", Vector3.new(-11.03, 23.73, -6.18), Vector3.new(3.962, -1.917, -2.927)) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip6"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3350, function() toss(h, "ScarChip6", Vector3.new(-0.96, 22.69, -16.36), Vector3.new(0.408, 3.823, -1.266)) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip7"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3350, function() toss(h, "ScarChip7", Vector3.new(-3.25, 24.58, 16.15), Vector3.new(-3.749, 5.162, -5.003)) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip8"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3350, function() toss(h, "ScarChip8", Vector3.new(-8.71, 39.79, 13.18), Vector3.new(5.928, -2.282, 2.191)) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip9"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3350, function() toss(h, "ScarChip9", Vector3.new(4.97, 20.98, 27.07), Vector3.new(5.571, -5.199, 6.542)) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip10"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3350, function() toss(h, "ScarChip10", Vector3.new(-2.16, 37.82, 26.11), Vector3.new(3.951, 5.276, 0.707)) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip11"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3350, function() toss(h, "ScarChip11", Vector3.new(11.27, 33.38, -16.69), Vector3.new(-5.044, -1.919, 3.736)) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip12"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3350, function() toss(h, "ScarChip12", Vector3.new(-2.31, 22.52, -27.5), Vector3.new(1.689, 5.380, 0.174)) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip13"); if not x then return end; x.Transparency = 0 end)
  task.delay(1.3350, function() toss(h, "ScarChip13", Vector3.new(-22.71, 23.28, 12.98), Vector3.new(-0.080, -2.254, 0.585)) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(1.3350, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = true task.delay(1.05, function() local x = find(h, "ScarChip0.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(1.3350, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = true task.delay(1.05, function() local x = find(h, "ScarChip2.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(1.3350, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = true task.delay(1.05, function() local x = find(h, "ScarChip4.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(1.3350, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Enabled = true task.delay(1.05, function() local x = find(h, "ScarChip6.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(1.3350, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Enabled = true task.delay(1.05, function() local x = find(h, "ScarChip8.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(1.3350, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Enabled = true task.delay(1.05, function() local x = find(h, "ScarChip10.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3350, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Rate = 24.09 end)
  task.delay(1.3350, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Enabled = true task.delay(1.05, function() local x = find(h, "ScarChip12.Tail"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3500, function() local x = find(h, "Late0Floor.A.Pool"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3525, function() local x = find(h, "FloorDust.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(13) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3583, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(1.4050, function() local x = find(h, "Hit.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(11) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4050, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Rate = 45.17 end)
  task.delay(1.4050, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Enabled = true task.delay(2.7825, function() local x = find(h, "ScarFlame0.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.4050, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Rate = 30.12 end)
  task.delay(1.4050, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Enabled = true task.delay(2.7825, function() local x = find(h, "ScarFlame1.Fire"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.4050, function() local x = find(h, "Lamp1.L"); TweenService:Create(x, TweenInfo.new(2.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.4200, function() local x = find(h, "Late0.Mote"); if x then if x:IsA("ParticleEmitter") then x:Emit(26) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4225, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4225, function() local x = find(h, "FloorDome"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.4225, function() local x = find(h, "FloorShell"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(1.4400, function() local x = find(h, "HitSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(23) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4600, function() local x = find(h, "Late0Floor.A.Ring"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.4925, function() local x = find(h, "Floor.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.5100, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Rate = 33.88 end)
  task.delay(1.5100, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = true task.delay(3.22, function() local x = find(h, "ScarEmbers.Up"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.5450, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.6500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Rate = 7 end)
  task.delay(1.6500, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = true task.delay(1.1, function() local x = find(h, "Late0.Wink"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.6675, function() local x = find(h, "Hit.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7550, function() local x = find(h, "Pop.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7550, function() local x = find(h, "Pop.A.Burst"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7550, function() local x = find(h, "Pop.A.Dark"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7550, function() local x = find(h, "Pop.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7550, function() local x = find(h, "Pop.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7550, function() local x = find(h, "PopSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7550, function() local x = find(h, "PopSky.A.Drops"); if x then if x:IsA("ParticleEmitter") then x:Emit(30) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.7550, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = true end)
  task.delay(1.7550, function() local x = find(h, "PillarOut"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 2.6}):Play() end)
  task.delay(1.7550, function() local x = find(h, "PillarOut"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1925, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.91}):Play() end)
  task.delay(1.7550, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = true end)
  task.delay(1.7550, function() local x = find(h, "PillarMid"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 1.456}):Play() end)
  task.delay(1.7550, function() local x = find(h, "PillarMid"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1925, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.5096}):Play() end)
  task.delay(1.7550, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = true end)
  task.delay(1.7550, function() local x = find(h, "PillarCore"); x.Width0 = 0.2; TweenService:Create(x, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width0 = 0.52}):Play() end)
  task.delay(1.7550, function() local x = find(h, "PillarCore"); x.Width1 = 0.1; TweenService:Create(x, TweenInfo.new(0.1925, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Width1 = 0.182}):Play() end)
  task.delay(1.7725, function() local x = find(h, "Pop.Fire"); if x then if x:IsA("ParticleEmitter") then x:Emit(18) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8600, function() local x = find(h, "Pop.Smoke"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8775, function() local x = find(h, "Pop.A.Bolt"); if x then if x:IsA("ParticleEmitter") then x:Emit(2) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8950, function() local x = find(h, "PopSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(15) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.0350, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(2.0350, function() local x = find(h, "PillarOut"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(2.0350, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(2.0350, function() local x = find(h, "PillarMid"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(2.0350, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.56, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width0 = 0}):Play() end)
  task.delay(2.0350, function() local x = find(h, "PillarCore"); TweenService:Create(x, TweenInfo.new(0.49, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Width1 = 0}):Play() end)
  task.delay(2.4160, function() local x = find(h, "Gear1"); local P = {Vector3.new(2.87, 0.3, -20.449), Vector3.new(3.049, 1.125, -20.602), Vector3.new(3.229, 1.4, -20.755), Vector3.new(3.408, 1.125, -20.908), Vector3.new(3.588, 0.3, -21.061)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4160, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(2.87, 0.3, -20.449), Vector3.new(3.049, 1.125, -20.602), Vector3.new(3.229, 1.4, -20.755), Vector3.new(3.408, 1.125, -20.908), Vector3.new(3.588, 0.3, -21.061)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4751, function() local x = find(h, "Gear0"); local P = {Vector3.new(-0.826, 0.3, -22.969), Vector3.new(-0.877, 1.125, -23.279), Vector3.new(-0.929, 1.4, -23.59), Vector3.new(-0.98, 1.125, -23.9), Vector3.new(-1.032, 0.3, -24.211)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.4751, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-0.826, 0.3, -22.969), Vector3.new(-0.877, 1.125, -23.279), Vector3.new(-0.929, 1.4, -23.59), Vector3.new(-0.98, 1.125, -23.9), Vector3.new(-1.032, 0.3, -24.211)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5003, function() local x = find(h, "Gear4"); local P = {Vector3.new(-0.499, 0.3, -12.129), Vector3.new(-0.53, 1.125, -11.763), Vector3.new(-0.561, 1.4, -11.396), Vector3.new(-0.592, 1.125, -11.029), Vector3.new(-0.623, 0.3, -10.662)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5003, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-0.499, 0.3, -12.129), Vector3.new(-0.53, 1.125, -11.763), Vector3.new(-0.561, 1.4, -11.396), Vector3.new(-0.592, 1.125, -11.029), Vector3.new(-0.623, 0.3, -10.662)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5196, function() local x = find(h, "Gear3"); local P = {Vector3.new(2.638, 0.3, -13.921), Vector3.new(2.802, 1.125, -13.666), Vector3.new(2.967, 1.4, -13.411), Vector3.new(3.132, 1.125, -13.156), Vector3.new(3.297, 0.3, -12.901)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5196, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(2.638, 0.3, -13.921), Vector3.new(2.802, 1.125, -13.666), Vector3.new(2.967, 1.4, -13.411), Vector3.new(3.132, 1.125, -13.156), Vector3.new(3.297, 0.3, -12.901)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5320, function() local x = find(h, "Gear7"); local P = {Vector3.new(-3.573, 0.3, -22.72), Vector3.new(-3.796, 1.125, -23.015), Vector3.new(-4.019, 1.4, -23.31), Vector3.new(-4.243, 1.125, -23.605), Vector3.new(-4.466, 0.3, -23.9)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5320, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-3.573, 0.3, -22.72), Vector3.new(-3.796, 1.125, -23.015), Vector3.new(-4.019, 1.4, -23.31), Vector3.new(-4.243, 1.125, -23.605), Vector3.new(-4.466, 0.3, -23.9)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5393, function() local x = find(h, "Gear5"); local P = {Vector3.new(-2.936, 0.3, -15.637), Vector3.new(-3.12, 1.125, -15.489), Vector3.new(-3.303, 1.4, -15.341), Vector3.new(-3.487, 1.125, -15.194), Vector3.new(-3.67, 0.3, -15.046)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5393, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-2.936, 0.3, -15.637), Vector3.new(-3.12, 1.125, -15.489), Vector3.new(-3.303, 1.4, -15.341), Vector3.new(-3.487, 1.125, -15.194), Vector3.new(-3.67, 0.3, -15.046)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5570, function() local x = find(h, "Gear6"); local P = {Vector3.new(-3.653, 0.3, -17.541), Vector3.new(-3.882, 1.125, -17.513), Vector3.new(-4.11, 1.4, -17.484), Vector3.new(-4.338, 1.125, -17.455), Vector3.new(-4.567, 0.3, -17.427)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5570, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-3.653, 0.3, -17.541), Vector3.new(-3.882, 1.125, -17.513), Vector3.new(-4.11, 1.4, -17.484), Vector3.new(-4.338, 1.125, -17.455), Vector3.new(-4.567, 0.3, -17.427)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5785, function() local x = find(h, "Gear2"); local P = {Vector3.new(4.171, 0.3, -18.635), Vector3.new(4.431, 1.125, -18.675), Vector3.new(4.692, 1.4, -18.715), Vector3.new(4.952, 1.125, -18.755), Vector3.new(5.213, 0.3, -18.794)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.5785, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(4.171, 0.3, -18.635), Vector3.new(4.431, 1.125, -18.675), Vector3.new(4.692, 1.4, -18.715), Vector3.new(4.952, 1.125, -18.755), Vector3.new(5.213, 0.3, -18.794)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.42, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.5, -0.866, 0, 0.5567, 0.3214, -0.766, 0.6634, 0.383, 0.6428) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.6300, function() local x = find(h, "PillarOut"); if not x then return end; x.Enabled = false end)
  task.delay(2.6300, function() local x = find(h, "PillarMid"); if not x then return end; x.Enabled = false end)
  task.delay(2.6300, function() local x = find(h, "PillarCore"); if not x then return end; x.Enabled = false end)
  task.delay(2.8360, function() local x = find(h, "Gear1"); local P = {Vector3.new(3.588, 0.693, -21.061), Vector3.new(3.649, 0.693, -21.113)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.8360, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(3.588, 0.693, -21.061), Vector3.new(3.649, 0.693, -21.113)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.8951, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1.032, 0.644, -24.211), Vector3.new(-1.045, 0.644, -24.29)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.8951, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1.032, 0.644, -24.211), Vector3.new(-1.045, 0.644, -24.29)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9203, function() local x = find(h, "Gear4"); local P = {Vector3.new(-0.623, 0.68, -10.662), Vector3.new(-0.63, 0.68, -10.582)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9203, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-0.623, 0.68, -10.662), Vector3.new(-0.63, 0.68, -10.582)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9322, function() local x = find(h, "Gear1"); local P = {Vector3.new(3.649, 0.564, -21.113), Vector3.new(3.709, 0.564, -21.165)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9322, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(3.649, 0.564, -21.113), Vector3.new(3.709, 0.564, -21.165)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9396, function() local x = find(h, "Gear3"); local P = {Vector3.new(3.297, 0.515, -12.901), Vector3.new(3.34, 0.515, -12.834)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9396, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(3.297, 0.515, -12.901), Vector3.new(3.34, 0.515, -12.834)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9520, function() local x = find(h, "Gear7"); local P = {Vector3.new(-4.466, 0.715, -23.9), Vector3.new(-4.514, 0.715, -23.964)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9520, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-4.466, 0.715, -23.9), Vector3.new(-4.514, 0.715, -23.964)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9593, function() local x = find(h, "Gear5"); local P = {Vector3.new(-3.67, 0.629, -15.046), Vector3.new(-3.733, 0.629, -14.996)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9593, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-3.67, 0.629, -15.046), Vector3.new(-3.733, 0.629, -14.996)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9770, function() local x = find(h, "Gear6"); local P = {Vector3.new(-4.567, 0.609, -17.427), Vector3.new(-4.646, 0.609, -17.417)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9770, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-4.567, 0.609, -17.427), Vector3.new(-4.646, 0.609, -17.417)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9914, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1.045, 0.532, -24.29), Vector3.new(-1.058, 0.532, -24.369)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9914, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1.045, 0.532, -24.29), Vector3.new(-1.058, 0.532, -24.369)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9985, function() local x = find(h, "Gear2"); local P = {Vector3.new(5.213, 0.608, -18.794), Vector3.new(5.292, 0.608, -18.806)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(2.9985, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(5.213, 0.608, -18.794), Vector3.new(5.292, 0.608, -18.806)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9703, 0.2419, 0, -0.2243, 0.8996, -0.3746, -0.0906, 0.3635, 0.9272) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0166, function() local x = find(h, "Gear4"); local P = {Vector3.new(-0.63, 0.558, -10.582), Vector3.new(-0.637, 0.558, -10.502)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0166, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-0.63, 0.558, -10.582), Vector3.new(-0.637, 0.558, -10.502)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0285, function() local x = find(h, "Gear1"); local P = {Vector3.new(3.709, 0.475, -21.165), Vector3.new(3.77, 0.475, -21.217)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0285, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(3.709, 0.475, -21.165), Vector3.new(3.77, 0.475, -21.217)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0358, function() local x = find(h, "Gear3"); local P = {Vector3.new(3.34, 0.437, -12.834), Vector3.new(3.384, 0.437, -12.767)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0358, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(3.34, 0.437, -12.834), Vector3.new(3.384, 0.437, -12.767)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0482, function() local x = find(h, "Gear7"); local P = {Vector3.new(-4.514, 0.579, -23.964), Vector3.new(-4.563, 0.579, -24.028)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0482, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-4.514, 0.579, -23.964), Vector3.new(-4.563, 0.579, -24.028)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0556, function() local x = find(h, "Gear5"); local P = {Vector3.new(-3.733, 0.518, -14.996), Vector3.new(-3.795, 0.518, -14.946)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0556, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-3.733, 0.518, -14.996), Vector3.new(-3.795, 0.518, -14.946)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0733, function() local x = find(h, "Gear6"); local P = {Vector3.new(-4.646, 0.507, -17.417), Vector3.new(-4.725, 0.507, -17.407)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0733, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-4.646, 0.507, -17.417), Vector3.new(-4.725, 0.507, -17.407)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0876, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1.058, 0.455, -24.369), Vector3.new(-1.071, 0.455, -24.448)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0876, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1.058, 0.455, -24.369), Vector3.new(-1.071, 0.455, -24.448)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0948, function() local x = find(h, "Gear2"); local P = {Vector3.new(5.292, 0.506, -18.806), Vector3.new(5.371, 0.506, -18.818)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.0948, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(5.292, 0.506, -18.806), Vector3.new(5.371, 0.506, -18.818)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9848, -0.1736, 0, 0.1692, 0.9596, 0.225, -0.0391, -0.2215, 0.9744) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1128, function() local x = find(h, "Gear4"); local P = {Vector3.new(-0.637, 0.474, -10.502), Vector3.new(-0.644, 0.474, -10.423)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1128, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-0.637, 0.474, -10.502), Vector3.new(-0.644, 0.474, -10.423)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1247, function() local x = find(h, "Gear1"); local P = {Vector3.new(3.77, 0.37, -21.217), Vector3.new(3.831, 0.37, -21.269)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1247, function() local x = find(h, "Gear1Glow"); local P = {Vector3.new(3.77, 0.37, -21.217), Vector3.new(3.831, 0.37, -21.269)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1321, function() local x = find(h, "Gear3"); local P = {Vector3.new(3.384, 0.383, -12.767), Vector3.new(3.427, 0.383, -12.7)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1321, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(3.384, 0.383, -12.767), Vector3.new(3.427, 0.383, -12.7)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1445, function() local x = find(h, "Gear7"); local P = {Vector3.new(-4.563, 0.486, -24.028), Vector3.new(-4.611, 0.486, -24.092)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1445, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-4.563, 0.486, -24.028), Vector3.new(-4.611, 0.486, -24.092)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1518, function() local x = find(h, "Gear5"); local P = {Vector3.new(-3.795, 0.441, -14.946), Vector3.new(-3.857, 0.441, -14.896)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1518, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-3.795, 0.441, -14.946), Vector3.new(-3.857, 0.441, -14.896)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1695, function() local x = find(h, "Gear6"); local P = {Vector3.new(-4.725, 0.436, -17.407), Vector3.new(-4.805, 0.436, -17.397)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1695, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-4.725, 0.436, -17.407), Vector3.new(-4.805, 0.436, -17.397)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1839, function() local x = find(h, "Gear0"); local P = {Vector3.new(-1.071, 0.364, -24.448), Vector3.new(-1.084, 0.364, -24.526)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1839, function() local x = find(h, "Gear0Glow"); local P = {Vector3.new(-1.071, 0.364, -24.448), Vector3.new(-1.084, 0.364, -24.526)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1910, function() local x = find(h, "Gear2"); local P = {Vector3.new(5.371, 0.436, -18.818), Vector3.new(5.45, 0.436, -18.83)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.1910, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(5.371, 0.436, -18.818), Vector3.new(5.45, 0.436, -18.83)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 0.9962, 0.0872, 0, -0.0865, 0.9888, -0.1219, -0.0106, 0.1214, 0.9925) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2091, function() local x = find(h, "Gear4"); local P = {Vector3.new(-0.644, 0.375, -10.423), Vector3.new(-0.65, 0.375, -10.343)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2091, function() local x = find(h, "Gear4Glow"); local P = {Vector3.new(-0.644, 0.375, -10.423), Vector3.new(-0.65, 0.375, -10.343)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2283, function() local x = find(h, "Gear3"); local P = {Vector3.new(3.427, 0.319, -12.7), Vector3.new(3.471, 0.319, -12.632)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2283, function() local x = find(h, "Gear3Glow"); local P = {Vector3.new(3.427, 0.319, -12.7), Vector3.new(3.471, 0.319, -12.632)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2407, function() local x = find(h, "Gear7"); local P = {Vector3.new(-4.611, 0.376, -24.092), Vector3.new(-4.659, 0.376, -24.156)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2407, function() local x = find(h, "Gear7Glow"); local P = {Vector3.new(-4.611, 0.376, -24.092), Vector3.new(-4.659, 0.376, -24.156)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2481, function() local x = find(h, "Gear5"); local P = {Vector3.new(-3.857, 0.351, -14.896), Vector3.new(-3.919, 0.351, -14.845)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2481, function() local x = find(h, "Gear5Glow"); local P = {Vector3.new(-3.857, 0.351, -14.896), Vector3.new(-3.919, 0.351, -14.845)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2658, function() local x = find(h, "Gear6"); local P = {Vector3.new(-4.805, 0.353, -17.397), Vector3.new(-4.884, 0.353, -17.387)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2658, function() local x = find(h, "Gear6Glow"); local P = {Vector3.new(-4.805, 0.353, -17.397), Vector3.new(-4.884, 0.353, -17.387)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2873, function() local x = find(h, "Gear2"); local P = {Vector3.new(5.45, 0.353, -18.83), Vector3.new(5.529, 0.353, -18.843)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(3.2873, function() local x = find(h, "Gear2Glow"); local P = {Vector3.new(5.45, 0.353, -18.83), Vector3.new(5.529, 0.353, -18.843)}; local pts, cum = {}, {0}; for i = 1, #P - 1 do local p0, p1, p2, p3 = P[math.max(i - 1, 1)], P[i], P[i + 1], P[math.min(i + 2, #P)]; for s = 0, 15 do local u = s / 16; pts[#pts + 1] = 0.5 * ((2 * p1) + (p2 - p0) * u + (2 * p0 - 5 * p1 + 4 * p2 - p3) * u * u + (3 * p1 - p0 - 3 * p2 + p3) * u * u * u) end end; pts[#pts + 1] = P[#P]; for i = 2, #pts do cum[i] = cum[i - 1] + (pts[i] - pts[i - 1]).Magnitude end; local total = cum[#pts]; local function at(d) d = math.clamp(d, 0, total); for i = 2, #pts do if cum[i] >= d then local f = (d - cum[i - 1]) / math.max(cum[i] - cum[i - 1], 1e-6); return pts[i - 1]:Lerp(pts[i], f) end end; return pts[#pts] end; local hv = x:FindFirstChild("Hinge") or Instance.new("NumberValue"); hv.Name = "Hinge"; hv.Parent = x; local pid = (x:GetAttribute("RvfxPath") or 0) + 1; x:SetAttribute("RvfxPath", pid); local t0 = os.clock(); local c; c = RunService.Heartbeat:Connect(function() if not x.Parent or x:GetAttribute("RvfxPath") ~= pid then c:Disconnect() return end; local a = math.clamp((os.clock() - t0) / 0.0875, 0, 1); local d = TweenService:GetValue(a, Enum.EasingStyle.Linear, Enum.EasingDirection.In) * total - 0; local p = at(d); local q = at(d + 0.5) - at(d - 0.5); if q.Magnitude > 1e-5 then local cf = CFrame.lookAt(p, p + q) * CFrame.Angles(0, 0, math.rad(0 + 0 * (os.clock() - t0))) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1) * CFrame.Angles(math.rad(hv.Value), 0, 0) * CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1); x.CFrame = h.origin and h.origin * cf or cf end end) end)
  task.delay(4.0368, function() local x = find(h, "GearBolt4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0124, 0.0189, 0.0143)}):Play() end)
  task.delay(4.0389, function() local x = find(h, "GearBolt7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0122, 0.0185, 0.014)}):Play() end)
  task.delay(4.1700, function() local x = find(h, "ScarRim"); TweenService:Create(x, TweenInfo.new(2.1, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.0284, -1.7699, -18.0309, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907) or CFrame.new(0.0284, -1.7699, -18.0309, 0.3907, 0, -0.9205, 0, 1, 0, 0.9205, 0, 0.3907)}):Play() end)
  task.delay(4.2059, function() local x = find(h, "ScarChip7"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0686, 0.0333, 0.0421)}):Play() end)
  task.delay(4.2370, function() local x = find(h, "GearBolt5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0123, 0.0187, 0.0142)}):Play() end)
  task.delay(4.2379, function() local x = find(h, "ScarChip5"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0718, 0.0619, 0.0591)}):Play() end)
  task.delay(4.2626, function() local x = find(h, "GearBolt6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0161, 0.0245, 0.0185)}):Play() end)
  task.delay(4.2643, function() local x = find(h, "GearBolt0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0135, 0.0206, 0.0156)}):Play() end)
  task.delay(4.2974, function() local x = find(h, "GearBolt2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0152, 0.0231, 0.0175)}):Play() end)
  task.delay(4.3301, function() local x = find(h, "ScarChip3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0476, 0.0611, 0.0673)}):Play() end)
  task.delay(4.3450, function() local x = find(h, "Gear0"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0747, 0.0124, 0.074)}):Play() end)
  task.delay(4.3450, function() local x = find(h, "Gear0Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0747, 0.0124, 0.074)}):Play() end)
  task.delay(4.3663, function() local x = find(h, "ScarChip2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0732, 0.0355, 0.0448)}):Play() end)
  task.delay(4.3807, function() local x = find(h, "GearBolt1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0185, 0.0281, 0.0213)}):Play() end)
  task.delay(4.4150, function() local x = find(h, "Gear1"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0863, 0.013, 0.0863)}):Play() end)
  task.delay(4.4150, function() local x = find(h, "Gear1Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0863, 0.013, 0.0863)}):Play() end)
  task.delay(4.4573, function() local x = find(h, "ScarChip4"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0979, 0.0332, 0.0893)}):Play() end)
  task.delay(4.4738, function() local x = find(h, "ScarChip12"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0384, 0.0186, 0.0235)}):Play() end)
  task.delay(4.4850, function() local x = find(h, "Gear2"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0681, 0.0113, 0.0674)}):Play() end)
  task.delay(4.4850, function() local x = find(h, "Gear2Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0681, 0.0113, 0.0674)}):Play() end)
  task.delay(4.5128, function() local x = find(h, "GearBolt3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0189, 0.0289, 0.0219)}):Play() end)
  task.delay(4.5200, function() local x = find(h, "ScarCrack0"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.5200, function() local x = find(h, "ScarCrack1"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.5200, function() local x = find(h, "ScarCrack2"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.5200, function() local x = find(h, "ScarCrack3"); TweenService:Create(x, TweenInfo.new(1.225, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(4.5361, function() local x = find(h, "ScarChip11"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0442, 0.035, 0.0415)}):Play() end)
  task.delay(4.5550, function() local x = find(h, "Gear3"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0524, 0.0079, 0.0524)}):Play() end)
  task.delay(4.5550, function() local x = find(h, "Gear3Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0524, 0.0079, 0.0524)}):Play() end)
  task.delay(4.6250, function() local x = find(h, "Gear4"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0815, 0.0135, 0.0807)}):Play() end)
  task.delay(4.6250, function() local x = find(h, "Gear4Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0815, 0.0135, 0.0807)}):Play() end)
  task.delay(4.6371, function() local x = find(h, "ScarChip9"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.089, 0.0302, 0.0812)}):Play() end)
  task.delay(4.6950, function() local x = find(h, "Gear5"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0741, 0.0111, 0.0741)}):Play() end)
  task.delay(4.6950, function() local x = find(h, "Gear5Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0741, 0.0111, 0.0741)}):Play() end)
  task.delay(4.7296, function() local x = find(h, "ScarChip8"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0643, 0.0827, 0.0909)}):Play() end)
  task.delay(4.7503, function() local x = find(h, "ScarChip0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0385, 0.0332, 0.0317)}):Play() end)
  task.delay(4.7650, function() local x = find(h, "Gear6"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0683, 0.0113, 0.0676)}):Play() end)
  task.delay(4.7650, function() local x = find(h, "Gear6Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0683, 0.0113, 0.0676)}):Play() end)
  task.delay(4.7758, function() local x = find(h, "ScarChip1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0783, 0.0619, 0.0734)}):Play() end)
  task.delay(4.7851, function() local x = find(h, "ScarChip10"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0303, 0.0261, 0.0249)}):Play() end)
  task.delay(4.8028, function() local x = find(h, "ScarChip13"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0614, 0.0788, 0.0867)}):Play() end)
  task.delay(4.8350, function() local x = find(h, "Gear7"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0904, 0.0136, 0.0904)}):Play() end)
  task.delay(4.8350, function() local x = find(h, "Gear7Glow"); TweenService:Create(x, TweenInfo.new(0.525, Enum.EasingStyle.Back, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0904, 0.0136, 0.0904)}):Play() end)
  task.delay(4.8614, function() local x = find(h, "ScarChip6"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0882, 0.0697, 0.0827)}):Play() end)
  task.delay(4.8700, function() local x = find(h, "Gear0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.8700, function() local x = find(h, "Gear0Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9400, function() local x = find(h, "Gear1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.9400, function() local x = find(h, "Gear1Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0100, function() local x = find(h, "Gear2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0100, function() local x = find(h, "Gear2Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0800, function() local x = find(h, "Gear3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.0800, function() local x = find(h, "Gear3Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1500, function() local x = find(h, "Gear4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.1500, function() local x = find(h, "Gear4Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2200, function() local x = find(h, "Gear5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2200, function() local x = find(h, "Gear5Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2900, function() local x = find(h, "Gear6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.2900, function() local x = find(h, "Gear6Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.3600, function() local x = find(h, "Gear7"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.3600, function() local x = find(h, "Gear7Glow"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7450, function() local x = find(h, "GearBolt0"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7450, function() local x = find(h, "GearBolt1"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7450, function() local x = find(h, "GearBolt2"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7450, function() local x = find(h, "GearBolt3"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7450, function() local x = find(h, "GearBolt4"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7450, function() local x = find(h, "GearBolt5"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7450, function() local x = find(h, "GearBolt6"); if not x then return end; x.Transparency = 1 end)
  task.delay(5.7450, function() local x = find(h, "GearBolt7"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0950, function() local x = find(h, "ScarChip0"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0950, function() local x = find(h, "ScarChip1"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0950, function() local x = find(h, "ScarChip2"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0950, function() local x = find(h, "ScarChip3"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0950, function() local x = find(h, "ScarChip4"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0950, function() local x = find(h, "ScarChip5"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0950, function() local x = find(h, "ScarChip6"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0950, function() local x = find(h, "ScarChip7"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0950, function() local x = find(h, "ScarChip8"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0950, function() local x = find(h, "ScarChip9"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0950, function() local x = find(h, "ScarChip10"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0950, function() local x = find(h, "ScarChip11"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0950, function() local x = find(h, "ScarChip12"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.0950, function() local x = find(h, "ScarChip13"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.2700, function() local x = find(h, "ScarRim"); if not x then return end; x.Transparency = 1 end)
  task.delay(6.62 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M