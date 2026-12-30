-- Bonk: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "Bonk", DURATION = 3.145}
M.NEEDS = {textures = {"sim:beam_paint__vt", "sim:cc_flake", "sim:cc_ice", "sim:cc_ice__em", "sim:cc_splinter_2x2", "sim:glow_falloff", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:ring_paint_4x4", "sim:smoke_cel_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:cc_chunk_0", "sim:cc_chunk_1", "sim:cc_chunk_2", "sim:cc_spike_0", "sim:cc_spike_1", "sim:cc_spike_2", "sim:cc_spike_3"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[Bonk] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[Bonk] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[Bonk] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[Bonk] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[Bonk] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  soft(I[1], "CFrame", CFrame.new(1.109, 1.239, 1.975, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(4.8, 4.8, 4.8))
  soft(I[1], "Transparency", 1)
  soft(I[1], "Shape", Enum.PartType.Ball)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("ParticleEmitter"); I[2].Name = "Pull"
  I[2]:SetAttribute("SimPath", "Pull.Pull")
  soft(I[2], "Brightness", 4)
  soft(I[2], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[2], "Enabled", true)
  soft(I[2], "Lifetime", NumberRange.new(0.21, 0.3))
  soft(I[2], "LightEmission", 1)
  soft(I[2], "LightInfluence", 0)
  soft(I[2], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[2], "Rate", 0)
  soft(I[2], "Rotation", NumberRange.new(90, 90))
  soft(I[2], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[2], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[2], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[2], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[2], "Speed", NumberRange.new(7.0828, 9.5617))
  soft(I[2], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[2].Texture = tex(assets, "sim:spark_needle")
  I[2].Rate = 0
  I[2].Parent = I[1]
  I[3] = Instance.new("Part"); I[3].Name = "Fist"
  I[3]:SetAttribute("SimPath", "Fist")
  soft(I[3], "CFrame", CFrame.new(1.1, 1.24, 1.97, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[3], "Size", Vector3.new(0.2, 0.2, 0.2))
  soft(I[3], "Transparency", 1)
  I[3].Anchored = true; I[3].CanCollide = false; I[3].CanQuery = false; I[3].CanTouch = false; I[3].CastShadow = false
  I[3].Parent = folder
  I[4] = Instance.new("Attachment"); I[4].Name = "T0"
  I[4]:SetAttribute("SimPath", "Fist.T0")
  soft(I[4], "CFrame", CFrame.new(0, 0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[4].Parent = I[3]
  I[5] = Instance.new("Attachment"); I[5].Name = "T1"
  I[5]:SetAttribute("SimPath", "Fist.T1")
  soft(I[5], "CFrame", CFrame.new(0, -0.85, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[5].Parent = I[3]
  I[6] = Instance.new("Trail"); I[6].Name = "Trail"
  I[6]:SetAttribute("SimPath", "Fist.Trail")
  soft(I[6], "Brightness", 5)
  soft(I[6], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[6], "Enabled", true)
  soft(I[6], "FaceCamera", true)
  soft(I[6], "Lifetime", 0.266)
  soft(I[6], "LightEmission", 0.2)
  soft(I[6], "LightInfluence", 0)
  soft(I[6], "MinLength", 0.05)
  I[6].Texture = tex(assets, "sim:beam_paint__vt")
  soft(I[6], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.5, 0.3, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[6], "WidthScale", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 0.1, 0)}))
  I[6].Parent = I[3]
  I[7] = Instance.new("Part"); I[7].Name = "Star"
  I[7]:SetAttribute("SimPath", "Star")
  soft(I[7], "CFrame", CFrame.new(-1.45, 3.2, -4.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[7], "Size", Vector3.new(1, 1, 1))
  soft(I[7], "Transparency", 1)
  I[7].Anchored = true; I[7].CanCollide = false; I[7].CanQuery = false; I[7].CanTouch = false; I[7].CastShadow = false
  I[7].Parent = folder
  I[8] = Instance.new("Attachment"); I[8].Name = "A"
  I[8]:SetAttribute("SimPath", "Star.A")
  soft(I[8], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[8].Parent = I[7]
  I[9] = Instance.new("ParticleEmitter"); I[9].Name = "S0"
  I[9]:SetAttribute("SimPath", "Star.A.S0")
  soft(I[9], "Brightness", 9)
  soft(I[9], "Enabled", true)
  soft(I[9], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[9], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[9], "Lifetime", NumberRange.new(0.39, 0.39))
  soft(I[9], "LightInfluence", 0)
  soft(I[9], "Rate", 0)
  soft(I[9], "RotSpeed", NumberRange.new(40, 40))
  soft(I[9], "Rotation", NumberRange.new(8, 8))
  soft(I[9], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9375, 0), NumberSequenceKeypoint.new(0.18, 3.5938, 0), NumberSequenceKeypoint.new(0.35, 3.125, 0), NumberSequenceKeypoint.new(0.8, 2.9688, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[9], "Speed", NumberRange.new(0, 0))
  I[9].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[9], "ZOffset", 5)
  I[9].Rate = 0
  I[9].Parent = I[8]
  I[10] = Instance.new("ParticleEmitter"); I[10].Name = "S1"
  I[10]:SetAttribute("SimPath", "Star.A.S1")
  soft(I[10], "Brightness", 7)
  soft(I[10], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[10], "Enabled", true)
  soft(I[10], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[10], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[10], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[10], "LightInfluence", 0)
  soft(I[10], "Rate", 0)
  soft(I[10], "RotSpeed", NumberRange.new(40, 40))
  soft(I[10], "Rotation", NumberRange.new(26, 26))
  soft(I[10], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.3875, 0), NumberSequenceKeypoint.new(0.18, 5.3188, 0), NumberSequenceKeypoint.new(0.35, 4.625, 0), NumberSequenceKeypoint.new(0.8, 4.3938, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[10], "Speed", NumberRange.new(0, 0))
  I[10].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[10], "ZOffset", 4)
  I[10].Rate = 0
  I[10].Parent = I[8]
  I[11] = Instance.new("ParticleEmitter"); I[11].Name = "S2"
  I[11]:SetAttribute("SimPath", "Star.A.S2")
  soft(I[11], "Brightness", 4)
  soft(I[11], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.03, 0.09, 0.45))}))
  soft(I[11], "Enabled", true)
  soft(I[11], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[11], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[11], "Lifetime", NumberRange.new(0.51, 0.51))
  soft(I[11], "LightInfluence", 0)
  soft(I[11], "Rate", 0)
  soft(I[11], "RotSpeed", NumberRange.new(40, 40))
  soft(I[11], "Rotation", NumberRange.new(44, 44))
  soft(I[11], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.6875, 0), NumberSequenceKeypoint.new(0.18, 6.4688, 0), NumberSequenceKeypoint.new(0.35, 5.625, 0), NumberSequenceKeypoint.new(0.8, 5.3437, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[11], "Speed", NumberRange.new(0, 0))
  I[11].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[11], "ZOffset", 3)
  I[11].Rate = 0
  I[11].Parent = I[8]
  I[12] = Instance.new("Part"); I[12].Name = "Snow"
  I[12]:SetAttribute("SimPath", "Snow")
  soft(I[12], "CFrame", CFrame.new(-1.45, 3, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[12], "Size", Vector3.new(1.62, 1.62, 1.62))
  soft(I[12], "Transparency", 1)
  soft(I[12], "Shape", Enum.PartType.Ball)
  I[12].Anchored = true; I[12].CanCollide = false; I[12].CanQuery = false; I[12].CanTouch = false; I[12].CastShadow = false
  I[12].Parent = folder
  I[13] = Instance.new("ParticleEmitter"); I[13].Name = "Puff"
  I[13]:SetAttribute("SimPath", "Snow.Puff")
  soft(I[13], "Acceleration", Vector3.new(0, 1.882, 0))
  soft(I[13], "Brightness", 4.5)
  soft(I[13], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[13], "Drag", 2.951)
  soft(I[13], "Enabled", true)
  soft(I[13], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[13], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[13], "FlipbookBlendFrames", false)
  soft(I[13], "Lifetime", NumberRange.new(0.675, 1.2))
  soft(I[13], "LightInfluence", 0)
  soft(I[13], "Rate", 0)
  soft(I[13], "RotSpeed", NumberRange.new(-46.6667, 46.6667))
  soft(I[13], "Rotation", NumberRange.new(0, 360))
  soft(I[13], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[13], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.54, 0), NumberSequenceKeypoint.new(0.25, 2.025, 0.6075), NumberSequenceKeypoint.new(0.6, 1.62, 0.405), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[13], "Speed", NumberRange.new(6.9721, 16.9322))
  I[13].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[13], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[13].Rate = 0
  I[13].Parent = I[12]
  I[14] = Instance.new("ParticleEmitter"); I[14].Name = "Ball"
  I[14]:SetAttribute("SimPath", "Snow.Ball")
  soft(I[14], "Acceleration", Vector3.new(0, -23.522, 0))
  soft(I[14], "Brightness", 7)
  soft(I[14], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[14], "Drag", 1.107)
  soft(I[14], "Enabled", true)
  soft(I[14], "Lifetime", NumberRange.new(0.75, 1.35))
  soft(I[14], "LightInfluence", 0)
  soft(I[14], "Rate", 0)
  soft(I[14], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[14], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5063, 0.2025), NumberSequenceKeypoint.new(0.8, 0.405, 0.135), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[14], "Speed", NumberRange.new(11.9522, 29.8804))
  I[14].Texture = tex(assets, "sim:glow_falloff")
  soft(I[14], "ZOffset", 1)
  I[14].Rate = 0
  I[14].Parent = I[12]
  I[15] = Instance.new("Part"); I[15].Name = "Snow2"
  I[15]:SetAttribute("SimPath", "Snow2")
  soft(I[15], "CFrame", CFrame.new(-1.45, 0.9, -5, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[15], "Size", Vector3.new(1.2, 1.2, 1.2))
  soft(I[15], "Transparency", 1)
  soft(I[15], "Shape", Enum.PartType.Ball)
  I[15].Anchored = true; I[15].CanCollide = false; I[15].CanQuery = false; I[15].CanTouch = false; I[15].CastShadow = false
  I[15].Parent = folder
  I[16] = Instance.new("ParticleEmitter"); I[16].Name = "Puff"
  I[16]:SetAttribute("SimPath", "Snow2.Puff")
  soft(I[16], "Acceleration", Vector3.new(0, 1.882, 0))
  soft(I[16], "Brightness", 4.5)
  soft(I[16], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[16], "Drag", 2.951)
  soft(I[16], "Enabled", true)
  soft(I[16], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[16], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[16], "FlipbookBlendFrames", false)
  soft(I[16], "Lifetime", NumberRange.new(0.675, 1.2))
  soft(I[16], "LightInfluence", 0)
  soft(I[16], "Rate", 0)
  soft(I[16], "RotSpeed", NumberRange.new(-46.6667, 46.6667))
  soft(I[16], "Rotation", NumberRange.new(0, 360))
  soft(I[16], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[16], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0), NumberSequenceKeypoint.new(0.25, 1.5, 0.45), NumberSequenceKeypoint.new(0.6, 1.2, 0.3), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[16], "Speed", NumberRange.new(5.1645, 12.5424))
  I[16].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[16], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[16].Rate = 0
  I[16].Parent = I[15]
  I[17] = Instance.new("ParticleEmitter"); I[17].Name = "Ball"
  I[17]:SetAttribute("SimPath", "Snow2.Ball")
  soft(I[17], "Acceleration", Vector3.new(0, -23.522, 0))
  soft(I[17], "Brightness", 7)
  soft(I[17], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[17], "Drag", 1.107)
  soft(I[17], "Enabled", true)
  soft(I[17], "Lifetime", NumberRange.new(0.75, 1.35))
  soft(I[17], "LightInfluence", 0)
  soft(I[17], "Rate", 0)
  soft(I[17], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[17], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.375, 0.15), NumberSequenceKeypoint.new(0.8, 0.3, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[17], "Speed", NumberRange.new(8.8535, 22.1336))
  I[17].Texture = tex(assets, "sim:glow_falloff")
  soft(I[17], "ZOffset", 1)
  I[17].Rate = 0
  I[17].Parent = I[15]
  I[18] = Instance.new("Part"); I[18].Name = "Hit"
  I[18]:SetAttribute("SimPath", "Hit")
  soft(I[18], "CFrame", CFrame.new(-1.45, 3, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[18], "Size", Vector3.new(0.96, 0.96, 0.96))
  soft(I[18], "Transparency", 1)
  soft(I[18], "Shape", Enum.PartType.Ball)
  I[18].Anchored = true; I[18].CanCollide = false; I[18].CanQuery = false; I[18].CanTouch = false; I[18].CastShadow = false
  I[18].Parent = folder
  I[19] = Instance.new("Attachment"); I[19].Name = "A"
  I[19]:SetAttribute("SimPath", "Hit.A")
  soft(I[19], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[19].Parent = I[18]
  I[20] = Instance.new("ParticleEmitter"); I[20].Name = "Flash"
  I[20]:SetAttribute("SimPath", "Hit.A.Flash")
  soft(I[20], "Brightness", 4)
  soft(I[20], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[20], "Enabled", true)
  soft(I[20], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[20], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[20], "FlipbookStartRandom", true)
  soft(I[20], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[20], "LightEmission", 1)
  soft(I[20], "LightInfluence", 0)
  soft(I[20], "Rate", 0)
  soft(I[20], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.5, 0), NumberSequenceKeypoint.new(1, 2.7, 0)}))
  soft(I[20], "Speed", NumberRange.new(0, 0))
  I[20].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[20], "ZOffset", 6)
  I[20].Rate = 0
  I[20].Parent = I[19]
  I[21] = Instance.new("ParticleEmitter"); I[21].Name = "Star"
  I[21]:SetAttribute("SimPath", "Hit.A.Star")
  soft(I[21], "Brightness", 7)
  soft(I[21], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[21], "Enabled", true)
  soft(I[21], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[21], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[21], "FlipbookBlendFrames", false)
  soft(I[21], "Lifetime", NumberRange.new(0.51, 0.51))
  soft(I[21], "LightInfluence", 0)
  soft(I[21], "Rate", 0)
  soft(I[21], "Rotation", NumberRange.new(0, 360))
  soft(I[21], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.8, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[21], "Speed", NumberRange.new(0, 0))
  I[21].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[21], "ZOffset", 3)
  I[21].Rate = 0
  I[21].Parent = I[19]
  I[22] = Instance.new("ParticleEmitter"); I[22].Name = "Dark"
  I[22]:SetAttribute("SimPath", "Hit.A.Dark")
  soft(I[22], "Brightness", 3)
  soft(I[22], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[22], "Enabled", true)
  soft(I[22], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[22], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[22], "FlipbookBlendFrames", false)
  soft(I[22], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[22], "LightInfluence", 0)
  soft(I[22], "Rate", 0)
  soft(I[22], "Rotation", NumberRange.new(0, 360))
  soft(I[22], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 2.4, 0), NumberSequenceKeypoint.new(1, 5.25, 0)}))
  soft(I[22], "Speed", NumberRange.new(0, 0))
  I[22].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[22], "ZOffset", 0.5)
  I[22].Rate = 0
  I[22].Parent = I[19]
  I[23] = Instance.new("ParticleEmitter"); I[23].Name = "Needles"
  I[23]:SetAttribute("SimPath", "Hit.Needles")
  soft(I[23], "Brightness", 4.5)
  soft(I[23], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[23], "Drag", 3.689)
  soft(I[23], "Enabled", true)
  soft(I[23], "Lifetime", NumberRange.new(0.3, 0.675))
  soft(I[23], "LightEmission", 0.5)
  soft(I[23], "LightInfluence", 0)
  soft(I[23], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[23], "Rate", 0)
  soft(I[23], "Rotation", NumberRange.new(90, 90))
  soft(I[23], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[23], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.75, 0.27), NumberSequenceKeypoint.new(0.6, 0.51, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[23], "Speed", NumberRange.new(18.5923, 37.1845))
  soft(I[23], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[23].Texture = tex(assets, "sim:spark_needle")
  soft(I[23], "ZOffset", 2)
  I[23].Rate = 0
  I[23].Parent = I[18]
  I[24] = Instance.new("ParticleEmitter"); I[24].Name = "Slivers"
  I[24]:SetAttribute("SimPath", "Hit.Slivers")
  soft(I[24], "Acceleration", Vector3.new(0, -19.863, 0))
  soft(I[24], "Brightness", 6)
  soft(I[24], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[24], "Drag", 1.771)
  soft(I[24], "Enabled", true)
  soft(I[24], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[24], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[24], "FlipbookStartRandom", true)
  soft(I[24], "Lifetime", NumberRange.new(0.675, 1.35))
  soft(I[24], "LightInfluence", 0)
  soft(I[24], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[24], "Rate", 0)
  soft(I[24], "Rotation", NumberRange.new(90, 90))
  soft(I[24], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[24], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.15, 0), NumberSequenceKeypoint.new(0.12, 0.51, 0.21), NumberSequenceKeypoint.new(0.7, 0.42, 0.15), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[24], "Speed", NumberRange.new(8.8535, 23.019))
  I[24].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[24], "ZOffset", 2.5)
  I[24].Rate = 0
  I[24].Parent = I[18]
  I[25] = Instance.new("ParticleEmitter"); I[25].Name = "Mist"
  I[25]:SetAttribute("SimPath", "Hit.Mist")
  soft(I[25], "Acceleration", Vector3.new(0, 1.045, 0))
  soft(I[25], "Brightness", 4)
  soft(I[25], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[25], "Drag", 2.213)
  soft(I[25], "Enabled", true)
  soft(I[25], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[25], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[25], "FlipbookBlendFrames", false)
  soft(I[25], "Lifetime", NumberRange.new(1.05, 1.95))
  soft(I[25], "LightInfluence", 0.1)
  soft(I[25], "Rate", 0)
  soft(I[25], "RotSpeed", NumberRange.new(-26.6667, 26.6667))
  soft(I[25], "Rotation", NumberRange.new(0, 360))
  soft(I[25], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[25], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.54, 0), NumberSequenceKeypoint.new(1, 1.8, 0.42)}))
  soft(I[25], "Speed", NumberRange.new(2.656, 7.0828))
  I[25].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[25], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[25], "ZOffset", -1)
  I[25].Rate = 0
  I[25].Parent = I[18]
  I[26] = Instance.new("Part"); I[26].Name = "HitSky"
  I[26]:SetAttribute("SimPath", "HitSky")
  soft(I[26], "CFrame", CFrame.new(-1.45, 3, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[26], "Size", Vector3.new(1, 1, 1))
  soft(I[26], "Transparency", 1)
  I[26].Anchored = true; I[26].CanCollide = false; I[26].CanQuery = false; I[26].CanTouch = false; I[26].CastShadow = false
  I[26].Parent = folder
  I[27] = Instance.new("Attachment"); I[27].Name = "A"
  I[27]:SetAttribute("SimPath", "HitSky.A")
  soft(I[27], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[27].Parent = I[26]
  I[28] = Instance.new("ParticleEmitter"); I[28].Name = "Up"
  I[28]:SetAttribute("SimPath", "HitSky.A.Up")
  soft(I[28], "Acceleration", Vector3.new(0, -31.362, 0))
  soft(I[28], "Brightness", 6)
  soft(I[28], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[28], "Drag", 1.18)
  soft(I[28], "Enabled", true)
  soft(I[28], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[28], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[28], "FlipbookStartRandom", true)
  soft(I[28], "Lifetime", NumberRange.new(0.9, 1.725))
  soft(I[28], "LightInfluence", 0)
  soft(I[28], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[28], "Rate", 0)
  soft(I[28], "Rotation", NumberRange.new(90, 90))
  soft(I[28], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.12, 0), NumberSequenceKeypoint.new(0.15, 0.45, 0.18), NumberSequenceKeypoint.new(0.7, 0.33, 0.12), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[28], "Speed", NumberRange.new(15.0509, 30.9871))
  soft(I[28], "SpreadAngle", Vector2.new(42, 42))
  I[28].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[28], "ZOffset", 1)
  I[28].Rate = 0
  I[28].Parent = I[27]
  I[29] = Instance.new("ParticleEmitter"); I[29].Name = "Glitter"
  I[29]:SetAttribute("SimPath", "HitSky.A.Glitter")
  soft(I[29], "Acceleration", Vector3.new(0, -13.59, 0))
  soft(I[29], "Brightness", 4)
  soft(I[29], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[29], "Drag", 1.18)
  soft(I[29], "Enabled", true)
  soft(I[29], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[29], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[29], "FlipbookStartRandom", true)
  soft(I[29], "Lifetime", NumberRange.new(1.05, 2.25))
  soft(I[29], "LightEmission", 1)
  soft(I[29], "LightInfluence", 0)
  soft(I[29], "Rate", 0)
  soft(I[29], "RotSpeed", NumberRange.new(-133.3333, 133.3333))
  soft(I[29], "Rotation", NumberRange.new(0, 360))
  soft(I[29], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.21, 0.075), NumberSequenceKeypoint.new(0.7, 0.12, 0.045), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[29], "Speed", NumberRange.new(6.1974, 17.7069))
  soft(I[29], "SpreadAngle", Vector2.new(70, 70))
  I[29].Texture = tex(assets, "sim:impact_star4_2x2")
  I[29].Rate = 0
  I[29].Parent = I[27]
  I[30] = Instance.new("Part"); I[30].Name = "Flakes"
  I[30]:SetAttribute("SimPath", "Flakes")
  soft(I[30], "CFrame", CFrame.new(-1.45, 3, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[30], "Size", Vector3.new(0.96, 0.96, 0.96))
  soft(I[30], "Transparency", 1)
  soft(I[30], "Shape", Enum.PartType.Ball)
  I[30].Anchored = true; I[30].CanCollide = false; I[30].CanQuery = false; I[30].CanTouch = false; I[30].CastShadow = false
  I[30].Parent = folder
  I[31] = Instance.new("ParticleEmitter"); I[31].Name = "Flake"
  I[31]:SetAttribute("SimPath", "Flakes.Flake")
  soft(I[31], "Acceleration", Vector3.new(0, -2.091, 0))
  soft(I[31], "Brightness", 6)
  soft(I[31], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[31], "Drag", 3.32)
  soft(I[31], "Enabled", true)
  soft(I[31], "Lifetime", NumberRange.new(1.35, 2.4))
  soft(I[31], "LightEmission", 0.4)
  soft(I[31], "LightInfluence", 0)
  soft(I[31], "Rate", 0)
  soft(I[31], "RotSpeed", NumberRange.new(-106.6667, 106.6667))
  soft(I[31], "Rotation", NumberRange.new(0, 360))
  soft(I[31], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[31], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.12, 0.8, 0.32), NumberSequenceKeypoint.new(0.75, 0.6, 0.24), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[31], "Speed", NumberRange.new(5.9023, 14.1655))
  I[31].Texture = tex(assets, "sim:cc_flake")
  soft(I[31], "ZOffset", 2)
  I[31].Rate = 0
  I[31].Parent = I[30]
  I[32] = Instance.new("Part"); I[32].Name = "Halo"
  I[32]:SetAttribute("SimPath", "Halo")
  soft(I[32], "CFrame", CFrame.new(-1.45, 3, -4.8, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[32], "Size", Vector3.new(1, 1, 1))
  soft(I[32], "Transparency", 1)
  I[32].Anchored = true; I[32].CanCollide = false; I[32].CanQuery = false; I[32].CanTouch = false; I[32].CastShadow = false
  I[32].Parent = folder
  I[33] = Instance.new("Attachment"); I[33].Name = "A"
  I[33]:SetAttribute("SimPath", "Halo.A")
  soft(I[33], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[33].Parent = I[32]
  I[34] = Instance.new("ParticleEmitter"); I[34].Name = "Ring0"
  I[34]:SetAttribute("SimPath", "Halo.A.Ring0")
  soft(I[34], "Brightness", 5)
  soft(I[34], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[34], "EmissionDirection", Enum.NormalId.Front)
  soft(I[34], "Enabled", true)
  soft(I[34], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[34], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[34], "FlipbookBlendFrames", false)
  soft(I[34], "Lifetime", NumberRange.new(0.6, 0.6))
  soft(I[34], "LightEmission", 0.2)
  soft(I[34], "LightInfluence", 0)
  soft(I[34], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[34], "Rate", 0)
  soft(I[34], "Rotation", NumberRange.new(0, 360))
  soft(I[34], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7, 0), NumberSequenceKeypoint.new(0.5, 2.975, 0), NumberSequenceKeypoint.new(1, 3.5, 0)}))
  soft(I[34], "Speed", NumberRange.new(0.0074, 0.0074))
  I[34].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[34], "ZOffset", 0.5)
  I[34].Rate = 0
  I[34].Parent = I[33]
  I[35] = Instance.new("ParticleEmitter"); I[35].Name = "Ring1"
  I[35]:SetAttribute("SimPath", "Halo.A.Ring1")
  soft(I[35], "Brightness", 5)
  soft(I[35], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[35], "EmissionDirection", Enum.NormalId.Front)
  soft(I[35], "Enabled", true)
  soft(I[35], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[35], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[35], "FlipbookBlendFrames", false)
  soft(I[35], "Lifetime", NumberRange.new(0.675, 0.675))
  soft(I[35], "LightEmission", 0.2)
  soft(I[35], "LightInfluence", 0)
  soft(I[35], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[35], "Rate", 0)
  soft(I[35], "Rotation", NumberRange.new(0, 360))
  soft(I[35], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(0.5, 4.25, 0), NumberSequenceKeypoint.new(1, 5, 0)}))
  soft(I[35], "Speed", NumberRange.new(0.0074, 0.0074))
  I[35].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[35], "ZOffset", 0.5)
  I[35].Rate = 0
  I[35].Parent = I[33]
  I[36] = Instance.new("Part"); I[36].Name = "Floor"
  I[36]:SetAttribute("SimPath", "Floor")
  soft(I[36], "CFrame", CFrame.new(-1.45, 0.45, -5.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[36], "Size", Vector3.new(1.68, 0.1, 1.68))
  soft(I[36], "Transparency", 1)
  I[36].Anchored = true; I[36].CanCollide = false; I[36].CanQuery = false; I[36].CanTouch = false; I[36].CastShadow = false
  I[36].Parent = folder
  I[37] = Instance.new("Attachment"); I[37].Name = "A"
  I[37]:SetAttribute("SimPath", "Floor.A")
  soft(I[37], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[37].Parent = I[36]
  I[38] = Instance.new("ParticleEmitter"); I[38].Name = "Ring0"
  I[38]:SetAttribute("SimPath", "Floor.A.Ring0")
  soft(I[38], "Brightness", 5)
  soft(I[38], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[38], "Enabled", true)
  soft(I[38], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[38], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[38], "FlipbookBlendFrames", false)
  soft(I[38], "Lifetime", NumberRange.new(0.63, 0.63))
  soft(I[38], "LightEmission", 0.2)
  soft(I[38], "LightInfluence", 0)
  soft(I[38], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[38], "Rate", 0)
  soft(I[38], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(1, 7, 0)}))
  soft(I[38], "Speed", NumberRange.new(0.0074, 0.0074))
  I[38].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[38], "ZOffset", 0.3)
  I[38].Rate = 0
  I[38].Parent = I[37]
  I[39] = Instance.new("ParticleEmitter"); I[39].Name = "Ring1"
  I[39]:SetAttribute("SimPath", "Floor.A.Ring1")
  soft(I[39], "Brightness", 5)
  soft(I[39], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[39], "Enabled", true)
  soft(I[39], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[39], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[39], "FlipbookBlendFrames", false)
  soft(I[39], "Lifetime", NumberRange.new(0.78, 0.78))
  soft(I[39], "LightEmission", 0.2)
  soft(I[39], "LightInfluence", 0)
  soft(I[39], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[39], "Rate", 0)
  soft(I[39], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.4, 0), NumberSequenceKeypoint.new(1, 5.46, 0)}))
  soft(I[39], "Speed", NumberRange.new(0.0074, 0.0074))
  I[39].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[39], "ZOffset", 0.25)
  I[39].Rate = 0
  I[39].Parent = I[37]
  I[40] = Instance.new("ParticleEmitter"); I[40].Name = "Race"
  I[40]:SetAttribute("SimPath", "Floor.Race")
  soft(I[40], "Brightness", 4)
  soft(I[40], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[40], "Drag", 3.689)
  soft(I[40], "Enabled", true)
  soft(I[40], "Lifetime", NumberRange.new(0.33, 0.69))
  soft(I[40], "LightEmission", 0.6)
  soft(I[40], "LightInfluence", 0)
  soft(I[40], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[40], "Rate", 0)
  soft(I[40], "Rotation", NumberRange.new(90, 90))
  soft(I[40], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[40], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[40], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.896, 0.336), NumberSequenceKeypoint.new(0.5, 0.672, 0.224), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[40], "Speed", NumberRange.new(12.3948, 27.2686))
  soft(I[40], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[40].Texture = tex(assets, "sim:spark_needle")
  I[40].Rate = 0
  I[40].Parent = I[36]
  I[41] = Instance.new("Part"); I[41].Name = "FloorSnow"
  I[41]:SetAttribute("SimPath", "FloorSnow")
  soft(I[41], "CFrame", CFrame.new(-1.45, 1.288, -5.2, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[41], "Size", Vector3.new(2.8, 0.5, 2.8))
  soft(I[41], "Transparency", 1)
  I[41].Anchored = true; I[41].CanCollide = false; I[41].CanQuery = false; I[41].CanTouch = false; I[41].CastShadow = false
  I[41].Parent = folder
  I[42] = Instance.new("ParticleEmitter"); I[42].Name = "Puffs"
  I[42]:SetAttribute("SimPath", "FloorSnow.Puffs")
  soft(I[42], "Acceleration", Vector3.new(0, 1.568, 0))
  soft(I[42], "Brightness", 4.5)
  soft(I[42], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[42], "Drag", 2.213)
  soft(I[42], "Enabled", true)
  soft(I[42], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[42], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[42], "FlipbookBlendFrames", false)
  soft(I[42], "Lifetime", NumberRange.new(0.825, 1.5))
  soft(I[42], "LightInfluence", 0)
  soft(I[42], "Rate", 0)
  soft(I[42], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[42], "Rotation", NumberRange.new(0, 360))
  soft(I[42], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[42], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[42], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.28, 0.112), NumberSequenceKeypoint.new(0.3, 0.952, 0.28), NumberSequenceKeypoint.new(0.6, 0.784, 0.224), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[42], "Speed", NumberRange.new(7.4369, 13.2212))
  I[42].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[42], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[42].Rate = 0
  I[42].Parent = I[41]
  I[43] = meshPart(assets, "sim:cc_spike_0"); I[43].Name = "Tooth0"
  I[43]:SetAttribute("SimPath", "Tooth0")
  soft(I[43], "CFrame", CFrame.new(-1.9161, -0.8419, -6.5804, 0.962, -0.1499, 0.2281, 0.0365, 0.8988, 0.4369, -0.2705, -0.4119, 0.8701))
  soft(I[43], "Size", Vector3.new(1.408, 1.652, 1.528))
  soft(I[43], "Color", Color3.new(1, 1, 1))
  soft(I[43], "Material", Enum.Material.SmoothPlastic)
  soft(I[43], "Transparency", 1)
  pcall(function() I[43].DoubleSided = true end)
  I[43].Anchored = true; I[43].CanCollide = false; I[43].CanQuery = false; I[43].CanTouch = false; I[43].CastShadow = false
  I[43].Parent = folder
  I[44] = Instance.new("SurfaceAppearance"); I[44].Name = "Look"
  I[44]:SetAttribute("SimPath", "Tooth0.Look")
  soft(I[44], "Color", Color3.new(0.86, 0.93, 1))
  I[44].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[44], tex(assets, "sim:cc_ice__em"))
  soft(I[44], "EmissiveStrength", 0.22)
  soft(I[44], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[44].Parent = I[43]
  I[45] = meshPart(assets, "sim:cc_spike_1"); I[45].Name = "Tooth1"
  I[45]:SetAttribute("SimPath", "Tooth1")
  soft(I[45], "CFrame", CFrame.new(-2.5781, -1.0183, -5.4484, -0.1165, -0.4381, -0.8913, -0.0736, 0.8988, -0.4321, 0.9905, 0.0153, -0.1369))
  soft(I[45], "Size", Vector3.new(1.061, 2.031, 1.087))
  soft(I[45], "Color", Color3.new(1, 1, 1))
  soft(I[45], "Material", Enum.Material.SmoothPlastic)
  soft(I[45], "Transparency", 1)
  pcall(function() I[45].DoubleSided = true end)
  I[45].Anchored = true; I[45].CanCollide = false; I[45].CanQuery = false; I[45].CanTouch = false; I[45].CastShadow = false
  I[45].Parent = folder
  I[46] = Instance.new("SurfaceAppearance"); I[46].Name = "Look"
  I[46]:SetAttribute("SimPath", "Tooth1.Look")
  soft(I[46], "Color", Color3.new(0.86, 0.93, 1))
  I[46].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[46], tex(assets, "sim:cc_ice__em"))
  soft(I[46], "EmissiveStrength", 0.22)
  soft(I[46], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[46].Parent = I[45]
  I[47] = meshPart(assets, "sim:cc_spike_2"); I[47].Name = "Tooth2"
  I[47]:SetAttribute("SimPath", "Tooth2")
  soft(I[47], "CFrame", CFrame.new(-1.714, -1.2313, -4.3674, -0.9906, -0.1208, 0.0639, -0.0819, 0.8988, 0.4307, -0.1095, 0.4214, -0.9003))
  soft(I[47], "Size", Vector3.new(1.112, 2.415, 1.436))
  soft(I[47], "Color", Color3.new(1, 1, 1))
  soft(I[47], "Material", Enum.Material.SmoothPlastic)
  soft(I[47], "Transparency", 1)
  pcall(function() I[47].DoubleSided = true end)
  I[47].Anchored = true; I[47].CanCollide = false; I[47].CanQuery = false; I[47].CanTouch = false; I[47].CastShadow = false
  I[47].Parent = folder
  I[48] = Instance.new("SurfaceAppearance"); I[48].Name = "Look"
  I[48]:SetAttribute("SimPath", "Tooth2.Look")
  soft(I[48], "Color", Color3.new(0.86, 0.93, 1))
  I[48].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[48], tex(assets, "sim:cc_ice__em"))
  soft(I[48], "EmissiveStrength", 0.22)
  soft(I[48], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[48].Parent = I[47]
  I[49] = meshPart(assets, "sim:cc_spike_3"); I[49].Name = "Tooth3"
  I[49]:SetAttribute("SimPath", "Tooth3")
  soft(I[49], "CFrame", CFrame.new(-0.3935, -0.7966, -4.7992, -0.1157, 0.3634, -0.9244, -0.2175, 0.8988, 0.3806, 0.9692, 0.2451, -0.025))
  soft(I[49], "Size", Vector3.new(0.791, 1.62, 0.362))
  soft(I[49], "Color", Color3.new(1, 1, 1))
  soft(I[49], "Material", Enum.Material.SmoothPlastic)
  soft(I[49], "Transparency", 1)
  pcall(function() I[49].DoubleSided = true end)
  I[49].Anchored = true; I[49].CanCollide = false; I[49].CanQuery = false; I[49].CanTouch = false; I[49].CastShadow = false
  I[49].Parent = folder
  I[50] = Instance.new("SurfaceAppearance"); I[50].Name = "Look"
  I[50]:SetAttribute("SimPath", "Tooth3.Look")
  soft(I[50], "Color", Color3.new(0.86, 0.93, 1))
  I[50].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[50], tex(assets, "sim:cc_ice__em"))
  soft(I[50], "EmissiveStrength", 0.22)
  soft(I[50], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[50].Parent = I[49]
  I[51] = meshPart(assets, "sim:cc_spike_0"); I[51].Name = "Tooth4"
  I[51]:SetAttribute("SimPath", "Tooth4")
  soft(I[51], "CFrame", CFrame.new(-0.4992, -1.0637, -6.1648, -0.7769, 0.3454, -0.5265, 0.4352, 0.8988, -0.0525, 0.4551, -0.2699, -0.8486))
  soft(I[51], "Size", Vector3.new(1.408, 2.037, 1.528))
  soft(I[51], "Color", Color3.new(1, 1, 1))
  soft(I[51], "Material", Enum.Material.SmoothPlastic)
  soft(I[51], "Transparency", 1)
  pcall(function() I[51].DoubleSided = true end)
  I[51].Anchored = true; I[51].CanCollide = false; I[51].CanQuery = false; I[51].CanTouch = false; I[51].CastShadow = false
  I[51].Parent = folder
  I[52] = Instance.new("SurfaceAppearance"); I[52].Name = "Look"
  I[52]:SetAttribute("SimPath", "Tooth4.Look")
  soft(I[52], "Color", Color3.new(0.86, 0.93, 1))
  I[52].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[52], tex(assets, "sim:cc_ice__em"))
  soft(I[52], "EmissiveStrength", 0.22)
  soft(I[52], "EmissiveTint", Color3.new(0.2, 0.5, 1))
  I[52].Parent = I[51]
  I[53] = Instance.new("Part"); I[53].Name = "Chip"
  I[53]:SetAttribute("SimPath", "Chip")
  soft(I[53], "CFrame", CFrame.new(-1.45, 0.7, -5.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[53], "Size", Vector3.new(3.6, 1.4, 3.6))
  soft(I[53], "Transparency", 1)
  I[53].Anchored = true; I[53].CanCollide = false; I[53].CanQuery = false; I[53].CanTouch = false; I[53].CastShadow = false
  I[53].Parent = folder
  I[54] = Instance.new("ParticleEmitter"); I[54].Name = "Slivers"
  I[54]:SetAttribute("SimPath", "Chip.Slivers")
  soft(I[54], "Acceleration", Vector3.new(0, -24.044, 0))
  soft(I[54], "Brightness", 6)
  soft(I[54], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[54], "Drag", 1.328)
  soft(I[54], "Enabled", true)
  soft(I[54], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[54], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[54], "FlipbookStartRandom", true)
  soft(I[54], "Lifetime", NumberRange.new(0.75, 1.5))
  soft(I[54], "LightInfluence", 0)
  soft(I[54], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[54], "Rate", 0)
  soft(I[54], "Rotation", NumberRange.new(90, 90))
  soft(I[54], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[54], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4125, 0.165), NumberSequenceKeypoint.new(0.7, 0.3025, 0.11), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[54], "Speed", NumberRange.new(11.8046, 33.9382))
  soft(I[54], "SpreadAngle", Vector2.new(60, 60))
  I[54].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[54], "ZOffset", 1)
  I[54].Rate = 0
  I[54].Parent = I[53]
  I[55] = Instance.new("ParticleEmitter"); I[55].Name = "Powder"
  I[55]:SetAttribute("SimPath", "Chip.Powder")
  soft(I[55], "Brightness", 4.5)
  soft(I[55], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.66, 0.87, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.25, 0.55, 1))}))
  soft(I[55], "Drag", 1.476)
  soft(I[55], "Enabled", true)
  soft(I[55], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[55], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[55], "FlipbookBlendFrames", false)
  soft(I[55], "Lifetime", NumberRange.new(0.675, 1.2))
  soft(I[55], "LightInfluence", 0)
  soft(I[55], "Rate", 0)
  soft(I[55], "Rotation", NumberRange.new(0, 360))
  soft(I[55], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[55], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.275, 0), NumberSequenceKeypoint.new(0.3, 0.935, 0.275), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[55], "Speed", NumberRange.new(2.2134, 6.6401))
  I[55].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[55], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.1, 0), NumberSequenceKeypoint.new(1, 0.5, 0)}))
  I[55].Rate = 0
  I[55].Parent = I[53]
  I[56] = Instance.new("ParticleEmitter"); I[56].Name = "Glint"
  I[56]:SetAttribute("SimPath", "Chip.Glint")
  soft(I[56], "Brightness", 4)
  soft(I[56], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[56], "Enabled", true)
  soft(I[56], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[56], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[56], "FlipbookStartRandom", true)
  soft(I[56], "Lifetime", NumberRange.new(0.18, 0.45))
  soft(I[56], "LightEmission", 1)
  soft(I[56], "LightInfluence", 0)
  soft(I[56], "Rate", 0)
  soft(I[56], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[56], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.4, 0.715, 0.22), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[56], "Speed", NumberRange.new(0.0738, 0.0738))
  I[56].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[56], "ZOffset", 4)
  I[56].Rate = 0
  I[56].Parent = I[53]
  I[57] = meshPart(assets, "sim:cc_chunk_2"); I[57].Name = "ChipBit0"
  I[57]:SetAttribute("SimPath", "ChipBit0")
  soft(I[57], "CFrame", CFrame.new(-0.9126, 0.5939, -5.8982, -0.088, 0, -0.9961, 0.8558, 0.5117, -0.0756, 0.5097, -0.8591, -0.0451))
  soft(I[57], "Size", Vector3.new(0.5427, 0.7313, 0.5018))
  soft(I[57], "Color", Color3.new(1, 1, 1))
  soft(I[57], "Material", Enum.Material.SmoothPlastic)
  soft(I[57], "Transparency", 1)
  pcall(function() I[57].DoubleSided = true end)
  I[57].Anchored = true; I[57].CanCollide = false; I[57].CanQuery = false; I[57].CanTouch = false; I[57].CastShadow = false
  I[57].Parent = folder
  I[58] = Instance.new("SurfaceAppearance"); I[58].Name = "Look"
  I[58]:SetAttribute("SimPath", "ChipBit0.Look")
  soft(I[58], "Color", Color3.new(1.0174, 0.927, 1.0015))
  I[58].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[58], tex(assets, "sim:cc_ice__em"))
  soft(I[58], "EmissiveStrength", 1.1)
  soft(I[58], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[58].Parent = I[57]
  I[59] = meshPart(assets, "sim:cc_chunk_0"); I[59].Name = "ChipBit1"
  I[59]:SetAttribute("SimPath", "ChipBit1")
  soft(I[59], "CFrame", CFrame.new(-1.5162, 0.7209, -5.9569, -0.9758, 0, 0.2188, 0.0375, 0.9852, 0.1674, -0.2155, 0.1716, -0.9613))
  soft(I[59], "Size", Vector3.new(0.3394, 0.5461, 0.3077))
  soft(I[59], "Color", Color3.new(1, 1, 1))
  soft(I[59], "Material", Enum.Material.SmoothPlastic)
  soft(I[59], "Transparency", 1)
  pcall(function() I[59].DoubleSided = true end)
  I[59].Anchored = true; I[59].CanCollide = false; I[59].CanQuery = false; I[59].CanTouch = false; I[59].CastShadow = false
  I[59].Parent = folder
  I[60] = Instance.new("SurfaceAppearance"); I[60].Name = "Look"
  I[60]:SetAttribute("SimPath", "ChipBit1.Look")
  soft(I[60], "Color", Color3.new(0.9296, 0.945, 1.0729))
  I[60].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[60], tex(assets, "sim:cc_ice__em"))
  soft(I[60], "EmissiveStrength", 1.1)
  soft(I[60], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[60].Parent = I[59]
  I[61] = meshPart(assets, "sim:cc_chunk_1"); I[61].Name = "ChipBit2"
  I[61]:SetAttribute("SimPath", "ChipBit2")
  soft(I[61], "CFrame", CFrame.new(-1.8318, 1.0961, -5.0439, 0.8327, 0, -0.5538, 0.5511, -0.0979, 0.8287, -0.0542, -0.9952, -0.0815))
  soft(I[61], "Size", Vector3.new(0.3895, 0.6053, 0.2996))
  soft(I[61], "Color", Color3.new(1, 1, 1))
  soft(I[61], "Material", Enum.Material.SmoothPlastic)
  soft(I[61], "Transparency", 1)
  pcall(function() I[61].DoubleSided = true end)
  I[61].Anchored = true; I[61].CanCollide = false; I[61].CanQuery = false; I[61].CanTouch = false; I[61].CastShadow = false
  I[61].Parent = folder
  I[62] = Instance.new("SurfaceAppearance"); I[62].Name = "Look"
  I[62]:SetAttribute("SimPath", "ChipBit2.Look")
  soft(I[62], "Color", Color3.new(1.0407, 1.0474, 0.9384))
  I[62].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[62], tex(assets, "sim:cc_ice__em"))
  soft(I[62], "EmissiveStrength", 1.1)
  soft(I[62], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[62].Parent = I[61]
  I[63] = meshPart(assets, "sim:cc_chunk_2"); I[63].Name = "ChipBit3"
  I[63]:SetAttribute("SimPath", "ChipBit3")
  soft(I[63], "CFrame", CFrame.new(-1.449, 1.0589, -5.5753, 0.8079, 0, -0.5893, 0.3956, 0.7411, 0.5424, 0.4367, -0.6714, 0.5988))
  soft(I[63], "Size", Vector3.new(0.5324, 0.7174, 0.4923))
  soft(I[63], "Color", Color3.new(1, 1, 1))
  soft(I[63], "Material", Enum.Material.SmoothPlastic)
  soft(I[63], "Transparency", 1)
  pcall(function() I[63].DoubleSided = true end)
  I[63].Anchored = true; I[63].CanCollide = false; I[63].CanQuery = false; I[63].CanTouch = false; I[63].CastShadow = false
  I[63].Parent = folder
  I[64] = Instance.new("SurfaceAppearance"); I[64].Name = "Look"
  I[64]:SetAttribute("SimPath", "ChipBit3.Look")
  soft(I[64], "Color", Color3.new(0.9653, 0.9919, 1.0801))
  I[64].ColorMap = tex(assets, "sim:cc_ice")
  emissiveMask(I[64], tex(assets, "sim:cc_ice__em"))
  soft(I[64], "EmissiveStrength", 1.1)
  soft(I[64], "EmissiveTint", Color3.new(0.35, 0.72, 1))
  I[64].Parent = I[63]
  I[65] = Instance.new("Part"); I[65].Name = "Ow"
  I[65]:SetAttribute("SimPath", "Ow")
  soft(I[65], "CFrame", CFrame.new(1.261, 1.468, -1.992, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[65], "Size", Vector3.new(0.9, 0.9, 0.9))
  soft(I[65], "Transparency", 1)
  soft(I[65], "Shape", Enum.PartType.Ball)
  I[65].Anchored = true; I[65].CanCollide = false; I[65].CanQuery = false; I[65].CanTouch = false; I[65].CastShadow = false
  I[65].Parent = folder
  I[66] = Instance.new("Attachment"); I[66].Name = "A"
  I[66]:SetAttribute("SimPath", "Ow.A")
  soft(I[66], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[66].Parent = I[65]
  I[67] = Instance.new("ParticleEmitter"); I[67].Name = "Throb"
  I[67]:SetAttribute("SimPath", "Ow.A.Throb")
  soft(I[67], "Brightness", 7)
  soft(I[67], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[67], "Enabled", true)
  soft(I[67], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[67], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[67], "FlipbookStartRandom", true)
  soft(I[67], "Lifetime", NumberRange.new(0.36, 0.36))
  soft(I[67], "LightInfluence", 0)
  soft(I[67], "LockedToPart", true)
  soft(I[67], "Rate", 0)
  soft(I[67], "Rotation", NumberRange.new(0, 90))
  soft(I[67], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2, 0), NumberSequenceKeypoint.new(0.3, 1.4, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[67], "Speed", NumberRange.new(0, 0))
  I[67].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[67], "ZOffset", 4)
  I[67].Rate = 0
  I[67].Parent = I[66]
  I[68] = Instance.new("ParticleEmitter"); I[68].Name = "Shake"
  I[68]:SetAttribute("SimPath", "Ow.Shake")
  soft(I[68], "Acceleration", Vector3.new(0, -7.318, 0))
  soft(I[68], "Brightness", 6)
  soft(I[68], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[68], "Enabled", true)
  soft(I[68], "Lifetime", NumberRange.new(0.6, 1.05))
  soft(I[68], "LightEmission", 0.4)
  soft(I[68], "LightInfluence", 0)
  soft(I[68], "Rate", 0)
  soft(I[68], "RotSpeed", NumberRange.new(-133.3333, 133.3333))
  soft(I[68], "Rotation", NumberRange.new(0, 360))
  soft(I[68], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[68], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[68], "Speed", NumberRange.new(2.9512, 6.6401))
  I[68].Texture = tex(assets, "sim:cc_flake")
  soft(I[68], "ZOffset", 2)
  I[68].Rate = 0
  I[68].Parent = I[65]
  I[69] = Instance.new("Part"); I[69].Name = "Lamp"
  I[69]:SetAttribute("SimPath", "Lamp")
  soft(I[69], "CFrame", CFrame.new(-1.45, 3, -4.6, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[69], "Size", Vector3.new(1, 1, 1))
  soft(I[69], "Transparency", 1)
  I[69].Anchored = true; I[69].CanCollide = false; I[69].CanQuery = false; I[69].CanTouch = false; I[69].CastShadow = false
  I[69].Parent = folder
  I[70] = Instance.new("PointLight"); I[70].Name = "L"
  I[70]:SetAttribute("SimPath", "Lamp.L")
  soft(I[70], "Brightness", 0)
  soft(I[70], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[70], "Enabled", true)
  soft(I[70], "Range", 18)
  I[70].Parent = I[69]
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fist.T0" then I[6].Attachment0 = d end end
  for _, d in folder:GetDescendants() do if d:GetAttribute("SimPath") == "Fist.T1" then I[6].Attachment1 = d end end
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(12.5, 6.4, 3.4), Vector3.new(-0.6, 2.9, -3)); cam.FieldOfView = 55 end
  task.delay(0.0529, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Rate = 45.17 end)
  task.delay(0.0529, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = true task.delay(0.3294, function() local x = find(h, "Pull.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.3667, function() local x = find(h, "Fist"); if not x then return end; x.CFrame = h.origin * CFrame.new(1.097, 1.546, 1.387, 1, 0, 0, 0, 1, 0, 0, 0, 1) end)
  task.delay(0.3667, function() local x = find(h, "Fist"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.984, 1.622, 1.491, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.984, 1.622, 1.491, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4000, function() local x = find(h, "Fist"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.903, 1.679, 1.555, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.903, 1.679, 1.555, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4333, function() local x = find(h, "Fist"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.994, 1.617, 1.481, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.994, 1.617, 1.481, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4667, function() local x = find(h, "Fist"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.376, 1.381, 1.08, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.376, 1.381, 1.08, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.4667, function() local x = find(h, "Fist.Trail"); if not x then return end; x.Enabled = true end)
  task.delay(0.5000, function() local x = find(h, "Fist"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.838, 1.111, 0.189, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.838, 1.111, 0.189, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5333, function() local x = find(h, "Fist"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.923, 1.038, -1.091, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.923, 1.038, -1.091, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.5667, function() local x = find(h, "Fist"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.392, 1.271, -2.333, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.392, 1.271, -2.333, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6000, function() local x = find(h, "Fist"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.123, 1.965, -3.294, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.123, 1.965, -3.294, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6000, function() local x = find(h, "Star.A.S0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6000, function() local x = find(h, "Star.A.S1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6000, function() local x = find(h, "Star.A.S2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6000, function() local x = find(h, "Snow.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(13) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6000, function() local x = find(h, "Snow.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(13) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6000, function() local x = find(h, "Hit.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6000, function() local x = find(h, "Hit.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6000, function() local x = find(h, "Hit.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6000, function() local x = find(h, "Hit.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6000, function() local x = find(h, "HitSky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6000, function() local x = find(h, "Lamp.L"); if not x then return end; x.Brightness = 1.4 end)
  task.delay(0.6000, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0.12 end)
  task.delay(0.6000, function() if h.screen == false then return end; camfx("shake", {amp = 0.3, freq = 28, time = 0.28}) end)
  task.delay(0.6225, function() local x = find(h, "Grade"); if not x then return end; x.Brightness = 0 end)
  task.delay(0.6270, function() local x = find(h, "Flakes.Flake"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6270, function() local x = find(h, "Halo.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6333, function() local x = find(h, "Fist"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.257, 3.074, -3.403, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.257, 3.074, -3.403, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6405, function() local x = find(h, "HitSky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6405, function() local x = find(h, "Floor.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6405, function() local x = find(h, "Floor.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(14) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6667, function() local x = find(h, "Fist"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.646, 3.548, -3.225, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.646, 3.548, -3.225, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.6675, function() local x = find(h, "FloorSnow.Puffs"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6675, function() local x = find(h, "Tooth0"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6675, function() local x = find(h, "Tooth0"); TweenService:Create(x, TweenInfo.new(0.162, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.159, 0.6142, -7.2478, 0.962, -0.1499, 0.2281, 0.0365, 0.8988, 0.4369, -0.2705, -0.4119, 0.8701) or CFrame.new(-2.159, 0.6142, -7.2478, 0.962, -0.1499, 0.2281, 0.0365, 0.8988, 0.4369, -0.2705, -0.4119, 0.8701)}):Play() end)
  task.delay(0.6810, function() local x = find(h, "Snow2.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6810, function() local x = find(h, "Snow2.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.6810, function() local x = find(h, "Lamp.L"); TweenService:Create(x, TweenInfo.new(0.994, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(0.6945, function() local x = find(h, "Tooth1"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.6945, function() local x = find(h, "Tooth1"); TweenService:Create(x, TweenInfo.new(0.162, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-3.4534, 0.7775, -5.4179, -0.1165, -0.4381, -0.8913, -0.0736, 0.8988, -0.4321, 0.9905, 0.0153, -0.1369) or CFrame.new(-3.4534, 0.7775, -5.4179, -0.1165, -0.4381, -0.8913, -0.0736, 0.8988, -0.4321, 0.9905, 0.0153, -0.1369)}):Play() end)
  task.delay(0.7000, function() local x = find(h, "Fist"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-1.57, 3.439, -3.272, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(-1.57, 3.439, -3.272, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.7215, function() local x = find(h, "Tooth2"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7215, function() local x = find(h, "Tooth2"); TweenService:Create(x, TweenInfo.new(0.166, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(-2.0011, 0.9042, -3.3662, -0.9906, -0.1208, 0.0639, -0.0819, 0.8988, 0.4307, -0.1095, 0.4214, -0.9003) or CFrame.new(-2.0011, 0.9042, -3.3662, -0.9906, -0.1208, 0.0639, -0.0819, 0.8988, 0.4307, -0.1095, 0.4214, -0.9003)}):Play() end)
  task.delay(0.7333, function() local x = find(h, "Fist.Trail"); if not x then return end; x.Enabled = false end)
  task.delay(0.7350, function() local x = find(h, "Halo.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7485, function() local x = find(h, "Tooth3"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7485, function() local x = find(h, "Tooth3"); TweenService:Create(x, TweenInfo.new(0.174, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.1952, 0.6594, -4.4021, -0.1157, 0.3634, -0.9244, -0.2175, 0.8988, 0.3806, 0.9692, 0.2451, -0.025) or CFrame.new(0.1952, 0.6594, -4.4021, -0.1157, 0.3634, -0.9244, -0.2175, 0.8988, 0.3806, 0.9692, 0.2451, -0.025)}):Play() end)
  task.delay(0.7755, function() local x = find(h, "Floor.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.7755, function() local x = find(h, "Tooth4"); if not x then return end; x.Transparency = 0 end)
  task.delay(0.7755, function() local x = find(h, "Tooth4"); TweenService:Create(x, TweenInfo.new(0.182, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.191, 0.7321, -6.7041, -0.7769, 0.3454, -0.5265, 0.4352, 0.8988, -0.0525, 0.4551, -0.2699, -0.8486) or CFrame.new(0.191, 0.7321, -6.7041, -0.7769, 0.3454, -0.5265, 0.4352, 0.8988, -0.0525, 0.4551, -0.2699, -0.8486)}):Play() end)
  task.delay(0.9333, function() local x = find(h, "Ow"); if not x then return end; x.CFrame = h.origin * CFrame.new(-1.183, 3.158, -2.822, 1, 0, 0, 0, 1, 0, 0, 0, 1) end)
  task.delay(0.9333, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.077, 2.712, -2.784, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.077, 2.712, -2.784, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(0.9667, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.11, 1.988, -2.151, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.11, 1.988, -2.151, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.0000, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.261, 1.868, -1.992, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.261, 1.868, -1.992, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.0200, function() local x = find(h, "Ow.A.Throb"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0200, function() local x = find(h, "Ow.Shake"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.0333, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.204, 1.945, -2.045, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.204, 1.945, -2.045, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.0667, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.251, 2.039, -2.089, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.251, 2.039, -2.089, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.1000, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.318, 1.806, -1.962, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.318, 1.806, -1.962, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.1333, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.329, 1.696, -1.828, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.329, 1.696, -1.828, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.1667, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.283, 1.77, -1.921, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.283, 1.77, -1.921, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.1900, function() local x = find(h, "Ow.A.Throb"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.1900, function() local x = find(h, "Ow.Shake"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.2000, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.252, 1.854, -1.967, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.252, 1.854, -1.967, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.2333, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.304, 1.93, -1.994, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.304, 1.93, -1.994, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.2667, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.309, 1.827, -1.993, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.309, 1.827, -1.993, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.3000, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.245, 1.668, -1.92, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.245, 1.668, -1.92, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.3333, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.13, 1.634, -1.995, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.13, 1.634, -1.995, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.3600, function() local x = find(h, "Ow.A.Throb"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3600, function() local x = find(h, "Ow.Shake"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3667, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(0.982, 1.637, -2.1, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(0.982, 1.637, -2.1, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.4000, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1, 1.527, -2.009, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1, 1.527, -2.009, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.4333, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.125, 1.372, -1.79, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.125, 1.372, -1.79, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.4667, function() local x = find(h, "Ow"); TweenService:Create(x, TweenInfo.new(0.03333333333333333, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false), {CFrame = h.origin and h.origin * CFrame.new(1.278, 1.247, -1.472, 1, 0, 0, 0, 1, 0, 0, 0, 1) or CFrame.new(1.278, 1.247, -1.472, 1, 0, 0, 0, 1, 0, 0, 0, 1)}):Play() end)
  task.delay(1.6225, function() local x = find(h, "Chip.Glint"); if x then if x:IsA("ParticleEmitter") then x:Emit(5) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8325, function() local x = find(h, "Tooth0"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.8675, function() local x = find(h, "Chip.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8675, function() local x = find(h, "Chip.Powder"); if x then if x:IsA("ParticleEmitter") then x:Emit(4) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.8850, function() local x = find(h, "Tooth1"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9375, function() local x = find(h, "Tooth2"); if not x then return end; x.Transparency = 1 end)
  task.delay(1.9900, function() local x = find(h, "Tooth3"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.0425, function() local x = find(h, "Tooth4"); if not x then return end; x.Transparency = 1 end)
  task.delay(2.1169, function() local x = find(h, "ChipBit0"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1169, function() toss(h, "ChipBit0", Vector3.new(7.97, 16.89, -10.03), Vector3.new(-1.487, 3.114, 6.909)) end)
  task.delay(2.1214, function() local x = find(h, "ChipBit2"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.1214, function() toss(h, "ChipBit2", Vector3.new(1.98, 22.06, 16.5), Vector3.new(3.004, -0.539, 0.424)) end)
  task.delay(2.2168, function() local x = find(h, "ChipBit3"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2168, function() toss(h, "ChipBit3", Vector3.new(11.71, 15.19, -1.95), Vector3.new(2.787, -4.663, 5.696)) end)
  task.delay(2.2394, function() local x = find(h, "ChipBit1"); if not x then return end; x.Transparency = 0 end)
  task.delay(2.2394, function() toss(h, "ChipBit1", Vector3.new(2.03, 10.38, -12.44), Vector3.new(-2.441, -5.073, 0.143)) end)
  task.delay(2.7203, function() local x = find(h, "ChipBit3"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0266, 0.0359, 0.0246)}):Play() end)
  task.delay(2.8755, function() local x = find(h, "ChipBit2"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0195, 0.0303, 0.015)}):Play() end)
  task.delay(3.1971, function() local x = find(h, "ChipBit0"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.0271, 0.0366, 0.0251)}):Play() end)
  task.delay(3.2316, function() local x = find(h, "ChipBit1"); TweenService:Create(x, TweenInfo.new(1.05, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Size = Vector3.new(0.017, 0.0273, 0.0154)}):Play() end)
  task.delay(4.4575, function() local x = find(h, "ChipBit0"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4575, function() local x = find(h, "ChipBit1"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4575, function() local x = find(h, "ChipBit2"); if not x then return end; x.Transparency = 1 end)
  task.delay(4.4575, function() local x = find(h, "ChipBit3"); if not x then return end; x.Transparency = 1 end)
  task.delay(3.15 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M