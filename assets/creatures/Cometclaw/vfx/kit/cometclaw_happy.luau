-- Happy: roblox-vfx Studio kit (generated). Two halves:
--   M.buildTemplate(assets, parent)  EDIT MODE from the command bar / a plugin (sets MeshId + ColorMap)
--   M.spawn(origin, template) then M.play(h)  RUNTIME from a LocalScript (clones only)
-- assets = {textures = {["sim:x"] = "rbxassetid://N"}, meshes = {["sim:y"] = "rbxassetid://MESH_ID"}}
-- meshes need the MESH id (insert the uploaded model once and read .MeshId), not the model id.
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local M = {NAME = "Happy", DURATION = 3.5}
M.NEEDS = {textures = {"sim:cc_flake", "sim:cc_frost", "sim:cc_frost__em", "sim:cc_splinter_2x2", "sim:glow_falloff", "sim:glow_falloff__em", "sim:glow_soft", "sim:impact_burst_4x4", "sim:impact_star4_2x2", "sim:ring_paint_4x4", "sim:smoke_cel_4x4", "sim:smoke_wisp_4x4", "sim:spark_needle"}, meshes = {"sim:plane"}}

local function tex(assets, id) local v = assets.textures[id]; if not v then warn("[Happy] missing texture " .. id) end; return v or "" end
-- emissive SurfaceAppearance properties differ between engine versions: try each spelling, report which failed once
M.PROP_FAILS = {}
local function soft(inst, prop, value) local ok = pcall(function() inst[prop] = value end); if not ok and not M.PROP_FAILS[inst.ClassName .. "." .. prop] then M.PROP_FAILS[inst.ClassName .. "." .. prop] = true; warn("[Happy] cannot set " .. inst.ClassName .. "." .. prop) end end
local function emissiveMask(sa, uri)
  if pcall(function() sa.EmissiveMaskContent = Content.fromUri(uri) end) then return end
  if pcall(function() sa.EmissiveMask = uri end) then return end
  if not M.PROP_FAILS.EmissiveMask then M.PROP_FAILS.EmissiveMask = true; warn("[Happy] no emissive mask property on SurfaceAppearance") end
end
local meshCache = {}
local function meshPart(assets, id)
  local uri = assets.meshes[id]
  if not uri then warn("[Happy] missing mesh " .. id); return Instance.new("Part") end
  if meshCache[uri] == nil then
    local ok, mp = pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync(uri) end)
    meshCache[uri] = ok and mp or false
    if not ok then warn("[Happy] CreateMeshPartAsync failed for " .. id .. " (" .. uri .. "): " .. tostring(mp)) end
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
  I[1] = Instance.new("Part"); I[1].Name = "Pull0"
  I[1]:SetAttribute("SimPath", "Pull0")
  soft(I[1], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[1], "Size", Vector3.new(5.2, 5.2, 5.2))
  soft(I[1], "Transparency", 1)
  soft(I[1], "Shape", Enum.PartType.Ball)
  I[1].Anchored = true; I[1].CanCollide = false; I[1].CanQuery = false; I[1].CanTouch = false; I[1].CastShadow = false
  I[1].Parent = folder
  I[2] = Instance.new("ParticleEmitter"); I[2].Name = "Pull"
  I[2]:SetAttribute("SimPath", "Pull0.Pull")
  soft(I[2], "Brightness", 4)
  soft(I[2], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[2], "Enabled", true)
  soft(I[2], "Lifetime", NumberRange.new(0.14, 0.2))
  soft(I[2], "LightEmission", 1)
  soft(I[2], "LightInfluence", 0)
  soft(I[2], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[2], "Rate", 0)
  soft(I[2], "Rotation", NumberRange.new(90, 90))
  soft(I[2], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[2], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[2], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[2], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[2], "Speed", NumberRange.new(10.4, 14.04))
  soft(I[2], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[2].Texture = tex(assets, "sim:spark_needle")
  I[2].Rate = 0
  I[2].Parent = I[1]
  I[3] = Instance.new("Part"); I[3].Name = "Star0"
  I[3]:SetAttribute("SimPath", "Star0")
  soft(I[3], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[3], "Size", Vector3.new(1, 1, 1))
  soft(I[3], "Transparency", 1)
  I[3].Anchored = true; I[3].CanCollide = false; I[3].CanQuery = false; I[3].CanTouch = false; I[3].CastShadow = false
  I[3].Parent = folder
  I[4] = Instance.new("Attachment"); I[4].Name = "A"
  I[4]:SetAttribute("SimPath", "Star0.A")
  soft(I[4], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[4].Parent = I[3]
  I[5] = Instance.new("ParticleEmitter"); I[5].Name = "S0"
  I[5]:SetAttribute("SimPath", "Star0.A.S0")
  soft(I[5], "Brightness", 9)
  soft(I[5], "Enabled", true)
  soft(I[5], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[5], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[5], "Lifetime", NumberRange.new(0.32, 0.32))
  soft(I[5], "LightInfluence", 0)
  soft(I[5], "Rate", 0)
  soft(I[5], "RotSpeed", NumberRange.new(60, 60))
  soft(I[5], "Rotation", NumberRange.new(8, 8))
  soft(I[5], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3953, 0), NumberSequenceKeypoint.new(0.18, 1.5151, 0), NumberSequenceKeypoint.new(0.35, 1.3175, 0), NumberSequenceKeypoint.new(0.8, 1.2516, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[5], "Speed", NumberRange.new(0, 0))
  I[5].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[5], "ZOffset", 5)
  I[5].Rate = 0
  I[5].Parent = I[4]
  I[6] = Instance.new("ParticleEmitter"); I[6].Name = "S1"
  I[6]:SetAttribute("SimPath", "Star0.A.S1")
  soft(I[6], "Brightness", 7)
  soft(I[6], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[6], "Enabled", true)
  soft(I[6], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[6], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[6], "Lifetime", NumberRange.new(0.36, 0.36))
  soft(I[6], "LightInfluence", 0)
  soft(I[6], "Rate", 0)
  soft(I[6], "RotSpeed", NumberRange.new(60, 60))
  soft(I[6], "Rotation", NumberRange.new(26, 26))
  soft(I[6], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.585, 0), NumberSequenceKeypoint.new(0.18, 2.2424, 0), NumberSequenceKeypoint.new(0.35, 1.9499, 0), NumberSequenceKeypoint.new(0.8, 1.8524, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[6], "Speed", NumberRange.new(0, 0))
  I[6].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[6], "ZOffset", 4)
  I[6].Rate = 0
  I[6].Parent = I[4]
  I[7] = Instance.new("ParticleEmitter"); I[7].Name = "S2"
  I[7]:SetAttribute("SimPath", "Star0.A.S2")
  soft(I[7], "Brightness", 4)
  soft(I[7], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.03, 0.09, 0.45))}))
  soft(I[7], "Enabled", true)
  soft(I[7], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[7], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[7], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[7], "LightInfluence", 0)
  soft(I[7], "Rate", 0)
  soft(I[7], "RotSpeed", NumberRange.new(60, 60))
  soft(I[7], "Rotation", NumberRange.new(44, 44))
  soft(I[7], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7114, 0), NumberSequenceKeypoint.new(0.18, 2.7272, 0), NumberSequenceKeypoint.new(0.35, 2.3715, 0), NumberSequenceKeypoint.new(0.8, 2.2529, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[7], "Speed", NumberRange.new(0, 0))
  I[7].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[7], "ZOffset", 3)
  I[7].Rate = 0
  I[7].Parent = I[4]
  I[8] = Instance.new("Part"); I[8].Name = "Snow0"
  I[8]:SetAttribute("SimPath", "Snow0")
  soft(I[8], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[8], "Size", Vector3.new(0.816, 0.816, 0.816))
  soft(I[8], "Transparency", 1)
  soft(I[8], "Shape", Enum.PartType.Ball)
  I[8].Anchored = true; I[8].CanCollide = false; I[8].CanQuery = false; I[8].CanTouch = false; I[8].CastShadow = false
  I[8].Parent = folder
  I[9] = Instance.new("ParticleEmitter"); I[9].Name = "Puff"
  I[9]:SetAttribute("SimPath", "Snow0.Puff")
  soft(I[9], "Acceleration", Vector3.new(0, 1.8, 0))
  soft(I[9], "Brightness", 4.5)
  soft(I[9], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[9], "Drag", 4)
  soft(I[9], "Enabled", true)
  soft(I[9], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[9], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[9], "FlipbookBlendFrames", false)
  soft(I[9], "Lifetime", NumberRange.new(0.585, 1.04))
  soft(I[9], "LightInfluence", 0)
  soft(I[9], "Rate", 0)
  soft(I[9], "RotSpeed", NumberRange.new(-70, 70))
  soft(I[9], "Rotation", NumberRange.new(0, 360))
  soft(I[9], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[9], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.272, 0), NumberSequenceKeypoint.new(0.25, 1.02, 0.306), NumberSequenceKeypoint.new(0.6, 0.816, 0.204), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[9], "Speed", NumberRange.new(4.76, 11.56))
  I[9].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[9], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[9].Rate = 0
  I[9].Parent = I[8]
  I[10] = Instance.new("ParticleEmitter"); I[10].Name = "Ball"
  I[10]:SetAttribute("SimPath", "Snow0.Ball")
  soft(I[10], "Acceleration", Vector3.new(0, -45, 0))
  soft(I[10], "Brightness", 7)
  soft(I[10], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[10], "Drag", 1.5)
  soft(I[10], "Enabled", true)
  soft(I[10], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[10], "LightInfluence", 0)
  soft(I[10], "Rate", 0)
  soft(I[10], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[10], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.255, 0.102), NumberSequenceKeypoint.new(0.8, 0.204, 0.068), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[10], "Speed", NumberRange.new(8.16, 20.4))
  I[10].Texture = tex(assets, "sim:glow_falloff")
  soft(I[10], "ZOffset", 1)
  I[10].Rate = 0
  I[10].Parent = I[8]
  I[11] = Instance.new("Part"); I[11].Name = "Flakes0"
  I[11]:SetAttribute("SimPath", "Flakes0")
  soft(I[11], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[11], "Size", Vector3.new(0.612, 0.612, 0.612))
  soft(I[11], "Transparency", 1)
  soft(I[11], "Shape", Enum.PartType.Ball)
  I[11].Anchored = true; I[11].CanCollide = false; I[11].CanQuery = false; I[11].CanTouch = false; I[11].CastShadow = false
  I[11].Parent = folder
  I[12] = Instance.new("ParticleEmitter"); I[12].Name = "Flake"
  I[12]:SetAttribute("SimPath", "Flakes0.Flake")
  soft(I[12], "Acceleration", Vector3.new(0, -4, 0))
  soft(I[12], "Brightness", 6)
  soft(I[12], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[12], "Drag", 4.5)
  soft(I[12], "Enabled", true)
  soft(I[12], "Lifetime", NumberRange.new(0.9, 1.6))
  soft(I[12], "LightEmission", 0.4)
  soft(I[12], "LightInfluence", 0)
  soft(I[12], "Rate", 0)
  soft(I[12], "RotSpeed", NumberRange.new(-160, 160))
  soft(I[12], "Rotation", NumberRange.new(0, 360))
  soft(I[12], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[12], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.12, 0.51, 0.204), NumberSequenceKeypoint.new(0.75, 0.3825, 0.153), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[12], "Speed", NumberRange.new(5.1, 12.24))
  I[12].Texture = tex(assets, "sim:cc_flake")
  soft(I[12], "ZOffset", 2)
  I[12].Rate = 0
  I[12].Parent = I[11]
  I[13] = Instance.new("Part"); I[13].Name = "Pop0"
  I[13]:SetAttribute("SimPath", "Pop0")
  soft(I[13], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[13], "Size", Vector3.new(0.4896, 0.4896, 0.4896))
  soft(I[13], "Transparency", 1)
  soft(I[13], "Shape", Enum.PartType.Ball)
  I[13].Anchored = true; I[13].CanCollide = false; I[13].CanQuery = false; I[13].CanTouch = false; I[13].CastShadow = false
  I[13].Parent = folder
  I[14] = Instance.new("Attachment"); I[14].Name = "A"
  I[14]:SetAttribute("SimPath", "Pop0.A")
  soft(I[14], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[14].Parent = I[13]
  I[15] = Instance.new("ParticleEmitter"); I[15].Name = "Flash"
  I[15]:SetAttribute("SimPath", "Pop0.A.Flash")
  soft(I[15], "Brightness", 4)
  soft(I[15], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[15], "Enabled", true)
  soft(I[15], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[15], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[15], "FlipbookStartRandom", true)
  soft(I[15], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[15], "LightEmission", 1)
  soft(I[15], "LightInfluence", 0)
  soft(I[15], "Rate", 0)
  soft(I[15], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.765, 0), NumberSequenceKeypoint.new(1, 1.377, 0)}))
  soft(I[15], "Speed", NumberRange.new(0, 0))
  I[15].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[15], "ZOffset", 6)
  I[15].Rate = 0
  I[15].Parent = I[14]
  I[16] = Instance.new("ParticleEmitter"); I[16].Name = "Star"
  I[16]:SetAttribute("SimPath", "Pop0.A.Star")
  soft(I[16], "Brightness", 7)
  soft(I[16], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[16], "Enabled", true)
  soft(I[16], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[16], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[16], "FlipbookBlendFrames", false)
  soft(I[16], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[16], "LightInfluence", 0)
  soft(I[16], "Rate", 0)
  soft(I[16], "Rotation", NumberRange.new(0, 360))
  soft(I[16], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.918, 0), NumberSequenceKeypoint.new(1, 2.295, 0)}))
  soft(I[16], "Speed", NumberRange.new(0, 0))
  I[16].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[16], "ZOffset", 3)
  I[16].Rate = 0
  I[16].Parent = I[14]
  I[17] = Instance.new("ParticleEmitter"); I[17].Name = "Dark"
  I[17]:SetAttribute("SimPath", "Pop0.A.Dark")
  soft(I[17], "Brightness", 3)
  soft(I[17], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[17], "Enabled", true)
  soft(I[17], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[17], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[17], "FlipbookBlendFrames", false)
  soft(I[17], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[17], "LightInfluence", 0)
  soft(I[17], "Rate", 0)
  soft(I[17], "Rotation", NumberRange.new(0, 360))
  soft(I[17], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.224, 0), NumberSequenceKeypoint.new(1, 2.6775, 0)}))
  soft(I[17], "Speed", NumberRange.new(0, 0))
  I[17].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[17], "ZOffset", 0.5)
  I[17].Rate = 0
  I[17].Parent = I[14]
  I[18] = Instance.new("ParticleEmitter"); I[18].Name = "Needles"
  I[18]:SetAttribute("SimPath", "Pop0.Needles")
  soft(I[18], "Brightness", 4.5)
  soft(I[18], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[18], "Drag", 5)
  soft(I[18], "Enabled", true)
  soft(I[18], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[18], "LightEmission", 0.5)
  soft(I[18], "LightInfluence", 0)
  soft(I[18], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[18], "Rate", 0)
  soft(I[18], "Rotation", NumberRange.new(90, 90))
  soft(I[18], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[18], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.3825, 0.1377), NumberSequenceKeypoint.new(0.6, 0.2601, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[18], "Speed", NumberRange.new(12.852, 25.704))
  soft(I[18], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[18].Texture = tex(assets, "sim:spark_needle")
  soft(I[18], "ZOffset", 2)
  I[18].Rate = 0
  I[18].Parent = I[13]
  I[19] = Instance.new("ParticleEmitter"); I[19].Name = "Slivers"
  I[19]:SetAttribute("SimPath", "Pop0.Slivers")
  soft(I[19], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[19], "Brightness", 6)
  soft(I[19], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[19], "Drag", 2.4)
  soft(I[19], "Enabled", true)
  soft(I[19], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[19], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[19], "FlipbookStartRandom", true)
  soft(I[19], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[19], "LightInfluence", 0)
  soft(I[19], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[19], "Rate", 0)
  soft(I[19], "Rotation", NumberRange.new(90, 90))
  soft(I[19], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[19], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.0765, 0), NumberSequenceKeypoint.new(0.12, 0.2601, 0.1071), NumberSequenceKeypoint.new(0.7, 0.2142, 0.0765), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[19], "Speed", NumberRange.new(6.12, 15.912))
  I[19].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[19], "ZOffset", 2.5)
  I[19].Rate = 0
  I[19].Parent = I[13]
  I[20] = Instance.new("ParticleEmitter"); I[20].Name = "Mist"
  I[20]:SetAttribute("SimPath", "Pop0.Mist")
  soft(I[20], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[20], "Brightness", 4)
  soft(I[20], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[20], "Drag", 3)
  soft(I[20], "Enabled", true)
  soft(I[20], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[20], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[20], "FlipbookBlendFrames", false)
  soft(I[20], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[20], "LightInfluence", 0.1)
  soft(I[20], "Rate", 0)
  soft(I[20], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[20], "Rotation", NumberRange.new(0, 360))
  soft(I[20], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[20], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2754, 0), NumberSequenceKeypoint.new(1, 0.918, 0.2142)}))
  soft(I[20], "Speed", NumberRange.new(1.836, 4.896))
  I[20].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[20], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[20], "ZOffset", -1)
  I[20].Rate = 0
  I[20].Parent = I[13]
  I[21] = Instance.new("Part"); I[21].Name = "Pop0Sky"
  I[21]:SetAttribute("SimPath", "Pop0Sky")
  soft(I[21], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[21], "Size", Vector3.new(1, 1, 1))
  soft(I[21], "Transparency", 1)
  I[21].Anchored = true; I[21].CanCollide = false; I[21].CanQuery = false; I[21].CanTouch = false; I[21].CastShadow = false
  I[21].Parent = folder
  I[22] = Instance.new("Attachment"); I[22].Name = "A"
  I[22]:SetAttribute("SimPath", "Pop0Sky.A")
  soft(I[22], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[22].Parent = I[21]
  I[23] = Instance.new("ParticleEmitter"); I[23].Name = "Up"
  I[23]:SetAttribute("SimPath", "Pop0Sky.A.Up")
  soft(I[23], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[23], "Brightness", 6)
  soft(I[23], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[23], "Drag", 1.6)
  soft(I[23], "Enabled", true)
  soft(I[23], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[23], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[23], "FlipbookStartRandom", true)
  soft(I[23], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[23], "LightInfluence", 0)
  soft(I[23], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[23], "Rate", 0)
  soft(I[23], "Rotation", NumberRange.new(90, 90))
  soft(I[23], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.0612, 0), NumberSequenceKeypoint.new(0.15, 0.2295, 0.0918), NumberSequenceKeypoint.new(0.7, 0.1683, 0.0612), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[23], "Speed", NumberRange.new(10.404, 21.42))
  soft(I[23], "SpreadAngle", Vector2.new(42, 42))
  I[23].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[23], "ZOffset", 1)
  I[23].Rate = 0
  I[23].Parent = I[22]
  I[24] = Instance.new("ParticleEmitter"); I[24].Name = "Glitter"
  I[24]:SetAttribute("SimPath", "Pop0Sky.A.Glitter")
  soft(I[24], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[24], "Brightness", 4)
  soft(I[24], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[24], "Drag", 1.6)
  soft(I[24], "Enabled", true)
  soft(I[24], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[24], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[24], "FlipbookStartRandom", true)
  soft(I[24], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[24], "LightEmission", 1)
  soft(I[24], "LightInfluence", 0)
  soft(I[24], "Rate", 0)
  soft(I[24], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[24], "Rotation", NumberRange.new(0, 360))
  soft(I[24], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.1071, 0.0383), NumberSequenceKeypoint.new(0.7, 0.0612, 0.0229), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[24], "Speed", NumberRange.new(4.284, 12.24))
  soft(I[24], "SpreadAngle", Vector2.new(70, 70))
  I[24].Texture = tex(assets, "sim:impact_star4_2x2")
  I[24].Rate = 0
  I[24].Parent = I[22]
  I[25] = Instance.new("Part"); I[25].Name = "Halo0"
  I[25]:SetAttribute("SimPath", "Halo0")
  soft(I[25], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[25], "Size", Vector3.new(1, 1, 1))
  soft(I[25], "Transparency", 1)
  I[25].Anchored = true; I[25].CanCollide = false; I[25].CanQuery = false; I[25].CanTouch = false; I[25].CastShadow = false
  I[25].Parent = folder
  I[26] = Instance.new("Attachment"); I[26].Name = "A"
  I[26]:SetAttribute("SimPath", "Halo0.A")
  soft(I[26], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[26].Parent = I[25]
  I[27] = Instance.new("ParticleEmitter"); I[27].Name = "Ring0"
  I[27]:SetAttribute("SimPath", "Halo0.A.Ring0")
  soft(I[27], "Brightness", 5)
  soft(I[27], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[27], "EmissionDirection", Enum.NormalId.Front)
  soft(I[27], "Enabled", true)
  soft(I[27], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[27], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[27], "FlipbookBlendFrames", false)
  soft(I[27], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[27], "LightEmission", 0.2)
  soft(I[27], "LightInfluence", 0)
  soft(I[27], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[27], "Rate", 0)
  soft(I[27], "Rotation", NumberRange.new(0, 360))
  soft(I[27], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4675, 0), NumberSequenceKeypoint.new(0.5, 1.9869, 0), NumberSequenceKeypoint.new(1, 2.3375, 0)}))
  soft(I[27], "Speed", NumberRange.new(0.01, 0.01))
  I[27].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[27], "ZOffset", 0.5)
  I[27].Rate = 0
  I[27].Parent = I[26]
  I[28] = Instance.new("ParticleEmitter"); I[28].Name = "Ring1"
  I[28]:SetAttribute("SimPath", "Halo0.A.Ring1")
  soft(I[28], "Brightness", 5)
  soft(I[28], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[28], "EmissionDirection", Enum.NormalId.Front)
  soft(I[28], "Enabled", true)
  soft(I[28], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[28], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[28], "FlipbookBlendFrames", false)
  soft(I[28], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[28], "LightEmission", 0.2)
  soft(I[28], "LightInfluence", 0)
  soft(I[28], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[28], "Rate", 0)
  soft(I[28], "Rotation", NumberRange.new(0, 360))
  soft(I[28], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7225, 0), NumberSequenceKeypoint.new(0.5, 3.0706, 0), NumberSequenceKeypoint.new(1, 3.6125, 0)}))
  soft(I[28], "Speed", NumberRange.new(0.01, 0.01))
  I[28].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[28], "ZOffset", 0.5)
  I[28].Rate = 0
  I[28].Parent = I[26]
  I[29] = Instance.new("Part"); I[29].Name = "Stamp0"
  I[29]:SetAttribute("SimPath", "Stamp0")
  soft(I[29], "CFrame", CFrame.new(0.5, 0.5, -0.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[29], "Size", Vector3.new(0.66, 0.66, 0.66))
  soft(I[29], "Transparency", 1)
  soft(I[29], "Shape", Enum.PartType.Ball)
  I[29].Anchored = true; I[29].CanCollide = false; I[29].CanQuery = false; I[29].CanTouch = false; I[29].CastShadow = false
  I[29].Parent = folder
  I[30] = Instance.new("ParticleEmitter"); I[30].Name = "Puff"
  I[30]:SetAttribute("SimPath", "Stamp0.Puff")
  soft(I[30], "Acceleration", Vector3.new(0, 1.8, 0))
  soft(I[30], "Brightness", 4.5)
  soft(I[30], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[30], "Drag", 4)
  soft(I[30], "Enabled", true)
  soft(I[30], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[30], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[30], "FlipbookBlendFrames", false)
  soft(I[30], "Lifetime", NumberRange.new(0.54, 0.96))
  soft(I[30], "LightInfluence", 0)
  soft(I[30], "Rate", 0)
  soft(I[30], "RotSpeed", NumberRange.new(-70, 70))
  soft(I[30], "Rotation", NumberRange.new(0, 360))
  soft(I[30], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[30], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.22, 0), NumberSequenceKeypoint.new(0.25, 0.825, 0.2475), NumberSequenceKeypoint.new(0.6, 0.66, 0.165), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[30], "Speed", NumberRange.new(3.85, 9.35))
  I[30].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[30], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[30].Rate = 0
  I[30].Parent = I[29]
  I[31] = Instance.new("ParticleEmitter"); I[31].Name = "Ball"
  I[31]:SetAttribute("SimPath", "Stamp0.Ball")
  soft(I[31], "Acceleration", Vector3.new(0, -45, 0))
  soft(I[31], "Brightness", 7)
  soft(I[31], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[31], "Drag", 1.5)
  soft(I[31], "Enabled", true)
  soft(I[31], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[31], "LightInfluence", 0)
  soft(I[31], "Rate", 0)
  soft(I[31], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[31], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2063, 0.0825), NumberSequenceKeypoint.new(0.8, 0.165, 0.055), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[31], "Speed", NumberRange.new(6.6, 16.5))
  I[31].Texture = tex(assets, "sim:glow_falloff")
  soft(I[31], "ZOffset", 1)
  I[31].Rate = 0
  I[31].Parent = I[29]
  I[32] = Instance.new("Part"); I[32].Name = "Ring0"
  I[32]:SetAttribute("SimPath", "Ring0")
  soft(I[32], "CFrame", CFrame.new(0.5, 0.45, -0.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[32], "Size", Vector3.new(1.08, 0.1, 1.08))
  soft(I[32], "Transparency", 1)
  I[32].Anchored = true; I[32].CanCollide = false; I[32].CanQuery = false; I[32].CanTouch = false; I[32].CastShadow = false
  I[32].Parent = folder
  I[33] = Instance.new("Attachment"); I[33].Name = "A"
  I[33]:SetAttribute("SimPath", "Ring0.A")
  soft(I[33], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[33].Parent = I[32]
  I[34] = Instance.new("ParticleEmitter"); I[34].Name = "Ring0"
  I[34]:SetAttribute("SimPath", "Ring0.A.Ring0")
  soft(I[34], "Brightness", 5)
  soft(I[34], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[34], "Enabled", true)
  soft(I[34], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[34], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[34], "FlipbookBlendFrames", false)
  soft(I[34], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[34], "LightEmission", 0.2)
  soft(I[34], "LightInfluence", 0)
  soft(I[34], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[34], "Rate", 0)
  soft(I[34], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9, 0), NumberSequenceKeypoint.new(1, 4.5, 0)}))
  soft(I[34], "Speed", NumberRange.new(0.01, 0.01))
  I[34].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[34], "ZOffset", 0.3)
  I[34].Rate = 0
  I[34].Parent = I[33]
  I[35] = Instance.new("ParticleEmitter"); I[35].Name = "Race"
  I[35]:SetAttribute("SimPath", "Ring0.Race")
  soft(I[35], "Brightness", 4)
  soft(I[35], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[35], "Drag", 5)
  soft(I[35], "Enabled", true)
  soft(I[35], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[35], "LightEmission", 0.6)
  soft(I[35], "LightInfluence", 0)
  soft(I[35], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[35], "Rate", 0)
  soft(I[35], "Rotation", NumberRange.new(90, 90))
  soft(I[35], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[35], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[35], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.576, 0.216), NumberSequenceKeypoint.new(0.5, 0.432, 0.144), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[35], "Speed", NumberRange.new(10.8, 23.76))
  soft(I[35], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[35].Texture = tex(assets, "sim:spark_needle")
  I[35].Rate = 0
  I[35].Parent = I[32]
  I[36] = Instance.new("Part"); I[36].Name = "Lamp0"
  I[36]:SetAttribute("SimPath", "Lamp0")
  soft(I[36], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[36], "Size", Vector3.new(1, 1, 1))
  soft(I[36], "Transparency", 1)
  I[36].Anchored = true; I[36].CanCollide = false; I[36].CanQuery = false; I[36].CanTouch = false; I[36].CastShadow = false
  I[36].Parent = folder
  I[37] = Instance.new("PointLight"); I[37].Name = "L"
  I[37]:SetAttribute("SimPath", "Lamp0.L")
  soft(I[37], "Brightness", 0)
  soft(I[37], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[37], "Enabled", true)
  soft(I[37], "Range", 14)
  I[37].Parent = I[36]
  I[38] = Instance.new("Part"); I[38].Name = "Pull1"
  I[38]:SetAttribute("SimPath", "Pull1")
  soft(I[38], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[38], "Size", Vector3.new(5.2, 5.2, 5.2))
  soft(I[38], "Transparency", 1)
  soft(I[38], "Shape", Enum.PartType.Ball)
  I[38].Anchored = true; I[38].CanCollide = false; I[38].CanQuery = false; I[38].CanTouch = false; I[38].CastShadow = false
  I[38].Parent = folder
  I[39] = Instance.new("ParticleEmitter"); I[39].Name = "Pull"
  I[39]:SetAttribute("SimPath", "Pull1.Pull")
  soft(I[39], "Brightness", 4)
  soft(I[39], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[39], "Enabled", true)
  soft(I[39], "Lifetime", NumberRange.new(0.14, 0.2))
  soft(I[39], "LightEmission", 1)
  soft(I[39], "LightInfluence", 0)
  soft(I[39], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[39], "Rate", 0)
  soft(I[39], "Rotation", NumberRange.new(90, 90))
  soft(I[39], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[39], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[39], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[39], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[39], "Speed", NumberRange.new(10.4, 14.04))
  soft(I[39], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[39].Texture = tex(assets, "sim:spark_needle")
  I[39].Rate = 0
  I[39].Parent = I[38]
  I[40] = Instance.new("Part"); I[40].Name = "Star1"
  I[40]:SetAttribute("SimPath", "Star1")
  soft(I[40], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[40], "Size", Vector3.new(1, 1, 1))
  soft(I[40], "Transparency", 1)
  I[40].Anchored = true; I[40].CanCollide = false; I[40].CanQuery = false; I[40].CanTouch = false; I[40].CastShadow = false
  I[40].Parent = folder
  I[41] = Instance.new("Attachment"); I[41].Name = "A"
  I[41]:SetAttribute("SimPath", "Star1.A")
  soft(I[41], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[41].Parent = I[40]
  I[42] = Instance.new("ParticleEmitter"); I[42].Name = "S0"
  I[42]:SetAttribute("SimPath", "Star1.A.S0")
  soft(I[42], "Brightness", 9)
  soft(I[42], "Enabled", true)
  soft(I[42], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[42], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[42], "Lifetime", NumberRange.new(0.32, 0.32))
  soft(I[42], "LightInfluence", 0)
  soft(I[42], "Rate", 0)
  soft(I[42], "RotSpeed", NumberRange.new(60, 60))
  soft(I[42], "Rotation", NumberRange.new(8, 8))
  soft(I[42], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4418, 0), NumberSequenceKeypoint.new(0.18, 1.6934, 0), NumberSequenceKeypoint.new(0.35, 1.4725, 0), NumberSequenceKeypoint.new(0.8, 1.3989, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[42], "Speed", NumberRange.new(0, 0))
  I[42].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[42], "ZOffset", 5)
  I[42].Rate = 0
  I[42].Parent = I[41]
  I[43] = Instance.new("ParticleEmitter"); I[43].Name = "S1"
  I[43]:SetAttribute("SimPath", "Star1.A.S1")
  soft(I[43], "Brightness", 7)
  soft(I[43], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[43], "Enabled", true)
  soft(I[43], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[43], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[43], "Lifetime", NumberRange.new(0.36, 0.36))
  soft(I[43], "LightInfluence", 0)
  soft(I[43], "Rate", 0)
  soft(I[43], "RotSpeed", NumberRange.new(60, 60))
  soft(I[43], "Rotation", NumberRange.new(26, 26))
  soft(I[43], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6538, 0), NumberSequenceKeypoint.new(0.18, 2.5062, 0), NumberSequenceKeypoint.new(0.35, 2.1793, 0), NumberSequenceKeypoint.new(0.8, 2.0703, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[43], "Speed", NumberRange.new(0, 0))
  I[43].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[43], "ZOffset", 4)
  I[43].Rate = 0
  I[43].Parent = I[41]
  I[44] = Instance.new("ParticleEmitter"); I[44].Name = "S2"
  I[44]:SetAttribute("SimPath", "Star1.A.S2")
  soft(I[44], "Brightness", 4)
  soft(I[44], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.03, 0.09, 0.45))}))
  soft(I[44], "Enabled", true)
  soft(I[44], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[44], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[44], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[44], "LightInfluence", 0)
  soft(I[44], "Rate", 0)
  soft(I[44], "RotSpeed", NumberRange.new(60, 60))
  soft(I[44], "Rotation", NumberRange.new(44, 44))
  soft(I[44], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7951, 0), NumberSequenceKeypoint.new(0.18, 3.0481, 0), NumberSequenceKeypoint.new(0.35, 2.6505, 0), NumberSequenceKeypoint.new(0.8, 2.518, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[44], "Speed", NumberRange.new(0, 0))
  I[44].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[44], "ZOffset", 3)
  I[44].Rate = 0
  I[44].Parent = I[41]
  I[45] = Instance.new("Part"); I[45].Name = "Snow1"
  I[45]:SetAttribute("SimPath", "Snow1")
  soft(I[45], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[45], "Size", Vector3.new(0.912, 0.912, 0.912))
  soft(I[45], "Transparency", 1)
  soft(I[45], "Shape", Enum.PartType.Ball)
  I[45].Anchored = true; I[45].CanCollide = false; I[45].CanQuery = false; I[45].CanTouch = false; I[45].CastShadow = false
  I[45].Parent = folder
  I[46] = Instance.new("ParticleEmitter"); I[46].Name = "Puff"
  I[46]:SetAttribute("SimPath", "Snow1.Puff")
  soft(I[46], "Acceleration", Vector3.new(0, 1.8, 0))
  soft(I[46], "Brightness", 4.5)
  soft(I[46], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[46], "Drag", 4)
  soft(I[46], "Enabled", true)
  soft(I[46], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[46], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[46], "FlipbookBlendFrames", false)
  soft(I[46], "Lifetime", NumberRange.new(0.585, 1.04))
  soft(I[46], "LightInfluence", 0)
  soft(I[46], "Rate", 0)
  soft(I[46], "RotSpeed", NumberRange.new(-70, 70))
  soft(I[46], "Rotation", NumberRange.new(0, 360))
  soft(I[46], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[46], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.304, 0), NumberSequenceKeypoint.new(0.25, 1.14, 0.342), NumberSequenceKeypoint.new(0.6, 0.912, 0.228), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[46], "Speed", NumberRange.new(5.32, 12.92))
  I[46].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[46], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[46].Rate = 0
  I[46].Parent = I[45]
  I[47] = Instance.new("ParticleEmitter"); I[47].Name = "Ball"
  I[47]:SetAttribute("SimPath", "Snow1.Ball")
  soft(I[47], "Acceleration", Vector3.new(0, -45, 0))
  soft(I[47], "Brightness", 7)
  soft(I[47], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[47], "Drag", 1.5)
  soft(I[47], "Enabled", true)
  soft(I[47], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[47], "LightInfluence", 0)
  soft(I[47], "Rate", 0)
  soft(I[47], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[47], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.285, 0.114), NumberSequenceKeypoint.new(0.8, 0.228, 0.076), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[47], "Speed", NumberRange.new(9.12, 22.8))
  I[47].Texture = tex(assets, "sim:glow_falloff")
  soft(I[47], "ZOffset", 1)
  I[47].Rate = 0
  I[47].Parent = I[45]
  I[48] = Instance.new("Part"); I[48].Name = "Flakes1"
  I[48]:SetAttribute("SimPath", "Flakes1")
  soft(I[48], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[48], "Size", Vector3.new(0.684, 0.684, 0.684))
  soft(I[48], "Transparency", 1)
  soft(I[48], "Shape", Enum.PartType.Ball)
  I[48].Anchored = true; I[48].CanCollide = false; I[48].CanQuery = false; I[48].CanTouch = false; I[48].CastShadow = false
  I[48].Parent = folder
  I[49] = Instance.new("ParticleEmitter"); I[49].Name = "Flake"
  I[49]:SetAttribute("SimPath", "Flakes1.Flake")
  soft(I[49], "Acceleration", Vector3.new(0, -4, 0))
  soft(I[49], "Brightness", 6)
  soft(I[49], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[49], "Drag", 4.5)
  soft(I[49], "Enabled", true)
  soft(I[49], "Lifetime", NumberRange.new(0.9, 1.6))
  soft(I[49], "LightEmission", 0.4)
  soft(I[49], "LightInfluence", 0)
  soft(I[49], "Rate", 0)
  soft(I[49], "RotSpeed", NumberRange.new(-160, 160))
  soft(I[49], "Rotation", NumberRange.new(0, 360))
  soft(I[49], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[49], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.12, 0.57, 0.228), NumberSequenceKeypoint.new(0.75, 0.4275, 0.171), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[49], "Speed", NumberRange.new(5.7, 13.68))
  I[49].Texture = tex(assets, "sim:cc_flake")
  soft(I[49], "ZOffset", 2)
  I[49].Rate = 0
  I[49].Parent = I[48]
  I[50] = Instance.new("Part"); I[50].Name = "Pop1"
  I[50]:SetAttribute("SimPath", "Pop1")
  soft(I[50], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[50], "Size", Vector3.new(0.5472, 0.5472, 0.5472))
  soft(I[50], "Transparency", 1)
  soft(I[50], "Shape", Enum.PartType.Ball)
  I[50].Anchored = true; I[50].CanCollide = false; I[50].CanQuery = false; I[50].CanTouch = false; I[50].CastShadow = false
  I[50].Parent = folder
  I[51] = Instance.new("Attachment"); I[51].Name = "A"
  I[51]:SetAttribute("SimPath", "Pop1.A")
  soft(I[51], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[51].Parent = I[50]
  I[52] = Instance.new("ParticleEmitter"); I[52].Name = "Flash"
  I[52]:SetAttribute("SimPath", "Pop1.A.Flash")
  soft(I[52], "Brightness", 4)
  soft(I[52], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[52], "Enabled", true)
  soft(I[52], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[52], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[52], "FlipbookStartRandom", true)
  soft(I[52], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[52], "LightEmission", 1)
  soft(I[52], "LightInfluence", 0)
  soft(I[52], "Rate", 0)
  soft(I[52], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.855, 0), NumberSequenceKeypoint.new(1, 1.539, 0)}))
  soft(I[52], "Speed", NumberRange.new(0, 0))
  I[52].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[52], "ZOffset", 6)
  I[52].Rate = 0
  I[52].Parent = I[51]
  I[53] = Instance.new("ParticleEmitter"); I[53].Name = "Star"
  I[53]:SetAttribute("SimPath", "Pop1.A.Star")
  soft(I[53], "Brightness", 7)
  soft(I[53], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[53], "Enabled", true)
  soft(I[53], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[53], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[53], "FlipbookBlendFrames", false)
  soft(I[53], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[53], "LightInfluence", 0)
  soft(I[53], "Rate", 0)
  soft(I[53], "Rotation", NumberRange.new(0, 360))
  soft(I[53], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.026, 0), NumberSequenceKeypoint.new(1, 2.565, 0)}))
  soft(I[53], "Speed", NumberRange.new(0, 0))
  I[53].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[53], "ZOffset", 3)
  I[53].Rate = 0
  I[53].Parent = I[51]
  I[54] = Instance.new("ParticleEmitter"); I[54].Name = "Dark"
  I[54]:SetAttribute("SimPath", "Pop1.A.Dark")
  soft(I[54], "Brightness", 3)
  soft(I[54], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[54], "Enabled", true)
  soft(I[54], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[54], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[54], "FlipbookBlendFrames", false)
  soft(I[54], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[54], "LightInfluence", 0)
  soft(I[54], "Rate", 0)
  soft(I[54], "Rotation", NumberRange.new(0, 360))
  soft(I[54], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.368, 0), NumberSequenceKeypoint.new(1, 2.9925, 0)}))
  soft(I[54], "Speed", NumberRange.new(0, 0))
  I[54].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[54], "ZOffset", 0.5)
  I[54].Rate = 0
  I[54].Parent = I[51]
  I[55] = Instance.new("ParticleEmitter"); I[55].Name = "Needles"
  I[55]:SetAttribute("SimPath", "Pop1.Needles")
  soft(I[55], "Brightness", 4.5)
  soft(I[55], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[55], "Drag", 5)
  soft(I[55], "Enabled", true)
  soft(I[55], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[55], "LightEmission", 0.5)
  soft(I[55], "LightInfluence", 0)
  soft(I[55], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[55], "Rate", 0)
  soft(I[55], "Rotation", NumberRange.new(90, 90))
  soft(I[55], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[55], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.4275, 0.1539), NumberSequenceKeypoint.new(0.6, 0.2907, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[55], "Speed", NumberRange.new(14.364, 28.728))
  soft(I[55], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[55].Texture = tex(assets, "sim:spark_needle")
  soft(I[55], "ZOffset", 2)
  I[55].Rate = 0
  I[55].Parent = I[50]
  I[56] = Instance.new("ParticleEmitter"); I[56].Name = "Slivers"
  I[56]:SetAttribute("SimPath", "Pop1.Slivers")
  soft(I[56], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[56], "Brightness", 6)
  soft(I[56], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[56], "Drag", 2.4)
  soft(I[56], "Enabled", true)
  soft(I[56], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[56], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[56], "FlipbookStartRandom", true)
  soft(I[56], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[56], "LightInfluence", 0)
  soft(I[56], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[56], "Rate", 0)
  soft(I[56], "Rotation", NumberRange.new(90, 90))
  soft(I[56], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[56], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.0855, 0), NumberSequenceKeypoint.new(0.12, 0.2907, 0.1197), NumberSequenceKeypoint.new(0.7, 0.2394, 0.0855), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[56], "Speed", NumberRange.new(6.84, 17.784))
  I[56].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[56], "ZOffset", 2.5)
  I[56].Rate = 0
  I[56].Parent = I[50]
  I[57] = Instance.new("ParticleEmitter"); I[57].Name = "Mist"
  I[57]:SetAttribute("SimPath", "Pop1.Mist")
  soft(I[57], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[57], "Brightness", 4)
  soft(I[57], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[57], "Drag", 3)
  soft(I[57], "Enabled", true)
  soft(I[57], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[57], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[57], "FlipbookBlendFrames", false)
  soft(I[57], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[57], "LightInfluence", 0.1)
  soft(I[57], "Rate", 0)
  soft(I[57], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[57], "Rotation", NumberRange.new(0, 360))
  soft(I[57], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[57], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3078, 0), NumberSequenceKeypoint.new(1, 1.026, 0.2394)}))
  soft(I[57], "Speed", NumberRange.new(2.052, 5.472))
  I[57].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[57], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[57], "ZOffset", -1)
  I[57].Rate = 0
  I[57].Parent = I[50]
  I[58] = Instance.new("Part"); I[58].Name = "Pop1Sky"
  I[58]:SetAttribute("SimPath", "Pop1Sky")
  soft(I[58], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[58], "Size", Vector3.new(1, 1, 1))
  soft(I[58], "Transparency", 1)
  I[58].Anchored = true; I[58].CanCollide = false; I[58].CanQuery = false; I[58].CanTouch = false; I[58].CastShadow = false
  I[58].Parent = folder
  I[59] = Instance.new("Attachment"); I[59].Name = "A"
  I[59]:SetAttribute("SimPath", "Pop1Sky.A")
  soft(I[59], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[59].Parent = I[58]
  I[60] = Instance.new("ParticleEmitter"); I[60].Name = "Up"
  I[60]:SetAttribute("SimPath", "Pop1Sky.A.Up")
  soft(I[60], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[60], "Brightness", 6)
  soft(I[60], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[60], "Drag", 1.6)
  soft(I[60], "Enabled", true)
  soft(I[60], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[60], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[60], "FlipbookStartRandom", true)
  soft(I[60], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[60], "LightInfluence", 0)
  soft(I[60], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[60], "Rate", 0)
  soft(I[60], "Rotation", NumberRange.new(90, 90))
  soft(I[60], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.0684, 0), NumberSequenceKeypoint.new(0.15, 0.2565, 0.1026), NumberSequenceKeypoint.new(0.7, 0.1881, 0.0684), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[60], "Speed", NumberRange.new(11.628, 23.94))
  soft(I[60], "SpreadAngle", Vector2.new(42, 42))
  I[60].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[60], "ZOffset", 1)
  I[60].Rate = 0
  I[60].Parent = I[59]
  I[61] = Instance.new("ParticleEmitter"); I[61].Name = "Glitter"
  I[61]:SetAttribute("SimPath", "Pop1Sky.A.Glitter")
  soft(I[61], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[61], "Brightness", 4)
  soft(I[61], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[61], "Drag", 1.6)
  soft(I[61], "Enabled", true)
  soft(I[61], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[61], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[61], "FlipbookStartRandom", true)
  soft(I[61], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[61], "LightEmission", 1)
  soft(I[61], "LightInfluence", 0)
  soft(I[61], "Rate", 0)
  soft(I[61], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[61], "Rotation", NumberRange.new(0, 360))
  soft(I[61], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.1197, 0.0427), NumberSequenceKeypoint.new(0.7, 0.0684, 0.0256), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[61], "Speed", NumberRange.new(4.788, 13.68))
  soft(I[61], "SpreadAngle", Vector2.new(70, 70))
  I[61].Texture = tex(assets, "sim:impact_star4_2x2")
  I[61].Rate = 0
  I[61].Parent = I[59]
  I[62] = Instance.new("Part"); I[62].Name = "Halo1"
  I[62]:SetAttribute("SimPath", "Halo1")
  soft(I[62], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[62], "Size", Vector3.new(1, 1, 1))
  soft(I[62], "Transparency", 1)
  I[62].Anchored = true; I[62].CanCollide = false; I[62].CanQuery = false; I[62].CanTouch = false; I[62].CastShadow = false
  I[62].Parent = folder
  I[63] = Instance.new("Attachment"); I[63].Name = "A"
  I[63]:SetAttribute("SimPath", "Halo1.A")
  soft(I[63], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[63].Parent = I[62]
  I[64] = Instance.new("ParticleEmitter"); I[64].Name = "Ring0"
  I[64]:SetAttribute("SimPath", "Halo1.A.Ring0")
  soft(I[64], "Brightness", 5)
  soft(I[64], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[64], "EmissionDirection", Enum.NormalId.Front)
  soft(I[64], "Enabled", true)
  soft(I[64], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[64], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[64], "FlipbookBlendFrames", false)
  soft(I[64], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[64], "LightEmission", 0.2)
  soft(I[64], "LightInfluence", 0)
  soft(I[64], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[64], "Rate", 0)
  soft(I[64], "Rotation", NumberRange.new(0, 360))
  soft(I[64], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5225, 0), NumberSequenceKeypoint.new(0.5, 2.2206, 0), NumberSequenceKeypoint.new(1, 2.6125, 0)}))
  soft(I[64], "Speed", NumberRange.new(0.01, 0.01))
  I[64].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[64], "ZOffset", 0.5)
  I[64].Rate = 0
  I[64].Parent = I[63]
  I[65] = Instance.new("ParticleEmitter"); I[65].Name = "Ring1"
  I[65]:SetAttribute("SimPath", "Halo1.A.Ring1")
  soft(I[65], "Brightness", 5)
  soft(I[65], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[65], "EmissionDirection", Enum.NormalId.Front)
  soft(I[65], "Enabled", true)
  soft(I[65], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[65], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[65], "FlipbookBlendFrames", false)
  soft(I[65], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[65], "LightEmission", 0.2)
  soft(I[65], "LightInfluence", 0)
  soft(I[65], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[65], "Rate", 0)
  soft(I[65], "Rotation", NumberRange.new(0, 360))
  soft(I[65], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8075, 0), NumberSequenceKeypoint.new(0.5, 3.4319, 0), NumberSequenceKeypoint.new(1, 4.0375, 0)}))
  soft(I[65], "Speed", NumberRange.new(0.01, 0.01))
  I[65].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[65], "ZOffset", 0.5)
  I[65].Rate = 0
  I[65].Parent = I[63]
  I[66] = Instance.new("Part"); I[66].Name = "Stamp1"
  I[66]:SetAttribute("SimPath", "Stamp1")
  soft(I[66], "CFrame", CFrame.new(-0.5, 0.5, -0.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[66], "Size", Vector3.new(0.66, 0.66, 0.66))
  soft(I[66], "Transparency", 1)
  soft(I[66], "Shape", Enum.PartType.Ball)
  I[66].Anchored = true; I[66].CanCollide = false; I[66].CanQuery = false; I[66].CanTouch = false; I[66].CastShadow = false
  I[66].Parent = folder
  I[67] = Instance.new("ParticleEmitter"); I[67].Name = "Puff"
  I[67]:SetAttribute("SimPath", "Stamp1.Puff")
  soft(I[67], "Acceleration", Vector3.new(0, 1.8, 0))
  soft(I[67], "Brightness", 4.5)
  soft(I[67], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[67], "Drag", 4)
  soft(I[67], "Enabled", true)
  soft(I[67], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[67], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[67], "FlipbookBlendFrames", false)
  soft(I[67], "Lifetime", NumberRange.new(0.54, 0.96))
  soft(I[67], "LightInfluence", 0)
  soft(I[67], "Rate", 0)
  soft(I[67], "RotSpeed", NumberRange.new(-70, 70))
  soft(I[67], "Rotation", NumberRange.new(0, 360))
  soft(I[67], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[67], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.22, 0), NumberSequenceKeypoint.new(0.25, 0.825, 0.2475), NumberSequenceKeypoint.new(0.6, 0.66, 0.165), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[67], "Speed", NumberRange.new(3.85, 9.35))
  I[67].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[67], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[67].Rate = 0
  I[67].Parent = I[66]
  I[68] = Instance.new("ParticleEmitter"); I[68].Name = "Ball"
  I[68]:SetAttribute("SimPath", "Stamp1.Ball")
  soft(I[68], "Acceleration", Vector3.new(0, -45, 0))
  soft(I[68], "Brightness", 7)
  soft(I[68], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[68], "Drag", 1.5)
  soft(I[68], "Enabled", true)
  soft(I[68], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[68], "LightInfluence", 0)
  soft(I[68], "Rate", 0)
  soft(I[68], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[68], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2063, 0.0825), NumberSequenceKeypoint.new(0.8, 0.165, 0.055), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[68], "Speed", NumberRange.new(6.6, 16.5))
  I[68].Texture = tex(assets, "sim:glow_falloff")
  soft(I[68], "ZOffset", 1)
  I[68].Rate = 0
  I[68].Parent = I[66]
  I[69] = Instance.new("Part"); I[69].Name = "Ring1"
  I[69]:SetAttribute("SimPath", "Ring1")
  soft(I[69], "CFrame", CFrame.new(-0.5, 0.45, -0.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[69], "Size", Vector3.new(1.2, 0.1, 1.2))
  soft(I[69], "Transparency", 1)
  I[69].Anchored = true; I[69].CanCollide = false; I[69].CanQuery = false; I[69].CanTouch = false; I[69].CastShadow = false
  I[69].Parent = folder
  I[70] = Instance.new("Attachment"); I[70].Name = "A"
  I[70]:SetAttribute("SimPath", "Ring1.A")
  soft(I[70], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[70].Parent = I[69]
  I[71] = Instance.new("ParticleEmitter"); I[71].Name = "Ring0"
  I[71]:SetAttribute("SimPath", "Ring1.A.Ring0")
  soft(I[71], "Brightness", 5)
  soft(I[71], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[71], "Enabled", true)
  soft(I[71], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[71], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[71], "FlipbookBlendFrames", false)
  soft(I[71], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[71], "LightEmission", 0.2)
  soft(I[71], "LightInfluence", 0)
  soft(I[71], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[71], "Rate", 0)
  soft(I[71], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1, 0), NumberSequenceKeypoint.new(1, 5, 0)}))
  soft(I[71], "Speed", NumberRange.new(0.01, 0.01))
  I[71].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[71], "ZOffset", 0.3)
  I[71].Rate = 0
  I[71].Parent = I[70]
  I[72] = Instance.new("ParticleEmitter"); I[72].Name = "Race"
  I[72]:SetAttribute("SimPath", "Ring1.Race")
  soft(I[72], "Brightness", 4)
  soft(I[72], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[72], "Drag", 5)
  soft(I[72], "Enabled", true)
  soft(I[72], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[72], "LightEmission", 0.6)
  soft(I[72], "LightInfluence", 0)
  soft(I[72], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[72], "Rate", 0)
  soft(I[72], "Rotation", NumberRange.new(90, 90))
  soft(I[72], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[72], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[72], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.64, 0.24), NumberSequenceKeypoint.new(0.5, 0.48, 0.16), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[72], "Speed", NumberRange.new(12, 26.4))
  soft(I[72], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[72].Texture = tex(assets, "sim:spark_needle")
  I[72].Rate = 0
  I[72].Parent = I[69]
  I[73] = Instance.new("Part"); I[73].Name = "Lamp1"
  I[73]:SetAttribute("SimPath", "Lamp1")
  soft(I[73], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[73], "Size", Vector3.new(1, 1, 1))
  soft(I[73], "Transparency", 1)
  I[73].Anchored = true; I[73].CanCollide = false; I[73].CanQuery = false; I[73].CanTouch = false; I[73].CastShadow = false
  I[73].Parent = folder
  I[74] = Instance.new("PointLight"); I[74].Name = "L"
  I[74]:SetAttribute("SimPath", "Lamp1.L")
  soft(I[74], "Brightness", 0)
  soft(I[74], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[74], "Enabled", true)
  soft(I[74], "Range", 14)
  I[74].Parent = I[73]
  I[75] = Instance.new("Part"); I[75].Name = "Pull2"
  I[75]:SetAttribute("SimPath", "Pull2")
  soft(I[75], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[75], "Size", Vector3.new(5.2, 5.2, 5.2))
  soft(I[75], "Transparency", 1)
  soft(I[75], "Shape", Enum.PartType.Ball)
  I[75].Anchored = true; I[75].CanCollide = false; I[75].CanQuery = false; I[75].CanTouch = false; I[75].CastShadow = false
  I[75].Parent = folder
  I[76] = Instance.new("ParticleEmitter"); I[76].Name = "Pull"
  I[76]:SetAttribute("SimPath", "Pull2.Pull")
  soft(I[76], "Brightness", 4)
  soft(I[76], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.05, 0.3, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[76], "Enabled", true)
  soft(I[76], "Lifetime", NumberRange.new(0.14, 0.2))
  soft(I[76], "LightEmission", 1)
  soft(I[76], "LightInfluence", 0)
  soft(I[76], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[76], "Rate", 0)
  soft(I[76], "Rotation", NumberRange.new(90, 90))
  soft(I[76], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[76], "ShapeInOut", Enum.ParticleEmitterShapeInOut.Inward)
  soft(I[76], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[76], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.4, 0.65, 0.2), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[76], "Speed", NumberRange.new(10.4, 14.04))
  soft(I[76], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.6, 0)}))
  I[76].Texture = tex(assets, "sim:spark_needle")
  I[76].Rate = 0
  I[76].Parent = I[75]
  I[77] = Instance.new("Part"); I[77].Name = "Star2"
  I[77]:SetAttribute("SimPath", "Star2")
  soft(I[77], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[77], "Size", Vector3.new(1, 1, 1))
  soft(I[77], "Transparency", 1)
  I[77].Anchored = true; I[77].CanCollide = false; I[77].CanQuery = false; I[77].CanTouch = false; I[77].CastShadow = false
  I[77].Parent = folder
  I[78] = Instance.new("Attachment"); I[78].Name = "A"
  I[78]:SetAttribute("SimPath", "Star2.A")
  soft(I[78], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[78].Parent = I[77]
  I[79] = Instance.new("ParticleEmitter"); I[79].Name = "S0"
  I[79]:SetAttribute("SimPath", "Star2.A.S0")
  soft(I[79], "Brightness", 9)
  soft(I[79], "Enabled", true)
  soft(I[79], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[79], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[79], "Lifetime", NumberRange.new(0.32, 0.32))
  soft(I[79], "LightInfluence", 0)
  soft(I[79], "Rate", 0)
  soft(I[79], "RotSpeed", NumberRange.new(60, 60))
  soft(I[79], "Rotation", NumberRange.new(8, 8))
  soft(I[79], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.5347, 0), NumberSequenceKeypoint.new(0.18, 2.0499, 0), NumberSequenceKeypoint.new(0.35, 1.7825, 0), NumberSequenceKeypoint.new(0.8, 1.6934, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[79], "Speed", NumberRange.new(0, 0))
  I[79].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[79], "ZOffset", 5)
  I[79].Rate = 0
  I[79].Parent = I[78]
  I[80] = Instance.new("ParticleEmitter"); I[80].Name = "S1"
  I[80]:SetAttribute("SimPath", "Star2.A.S1")
  soft(I[80], "Brightness", 7)
  soft(I[80], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[80], "Enabled", true)
  soft(I[80], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[80], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[80], "Lifetime", NumberRange.new(0.36, 0.36))
  soft(I[80], "LightInfluence", 0)
  soft(I[80], "Rate", 0)
  soft(I[80], "RotSpeed", NumberRange.new(60, 60))
  soft(I[80], "Rotation", NumberRange.new(26, 26))
  soft(I[80], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.7914, 0), NumberSequenceKeypoint.new(0.18, 3.0338, 0), NumberSequenceKeypoint.new(0.35, 2.6381, 0), NumberSequenceKeypoint.new(0.8, 2.5062, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[80], "Speed", NumberRange.new(0, 0))
  I[80].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[80], "ZOffset", 4)
  I[80].Rate = 0
  I[80].Parent = I[78]
  I[81] = Instance.new("ParticleEmitter"); I[81].Name = "S2"
  I[81]:SetAttribute("SimPath", "Star2.A.S2")
  soft(I[81], "Brightness", 4)
  soft(I[81], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.03, 0.09, 0.45))}))
  soft(I[81], "Enabled", true)
  soft(I[81], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[81], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[81], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[81], "LightInfluence", 0)
  soft(I[81], "Rate", 0)
  soft(I[81], "RotSpeed", NumberRange.new(60, 60))
  soft(I[81], "Rotation", NumberRange.new(44, 44))
  soft(I[81], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9625, 0), NumberSequenceKeypoint.new(0.18, 3.6898, 0), NumberSequenceKeypoint.new(0.35, 3.2085, 0), NumberSequenceKeypoint.new(0.8, 3.0481, 0), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[81], "Speed", NumberRange.new(0, 0))
  I[81].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[81], "ZOffset", 3)
  I[81].Rate = 0
  I[81].Parent = I[78]
  I[82] = Instance.new("Part"); I[82].Name = "Snow2"
  I[82]:SetAttribute("SimPath", "Snow2")
  soft(I[82], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[82], "Size", Vector3.new(1.104, 1.104, 1.104))
  soft(I[82], "Transparency", 1)
  soft(I[82], "Shape", Enum.PartType.Ball)
  I[82].Anchored = true; I[82].CanCollide = false; I[82].CanQuery = false; I[82].CanTouch = false; I[82].CastShadow = false
  I[82].Parent = folder
  I[83] = Instance.new("ParticleEmitter"); I[83].Name = "Puff"
  I[83]:SetAttribute("SimPath", "Snow2.Puff")
  soft(I[83], "Acceleration", Vector3.new(0, 1.8, 0))
  soft(I[83], "Brightness", 4.5)
  soft(I[83], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[83], "Drag", 4)
  soft(I[83], "Enabled", true)
  soft(I[83], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[83], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[83], "FlipbookBlendFrames", false)
  soft(I[83], "Lifetime", NumberRange.new(0.585, 1.04))
  soft(I[83], "LightInfluence", 0)
  soft(I[83], "Rate", 0)
  soft(I[83], "RotSpeed", NumberRange.new(-70, 70))
  soft(I[83], "Rotation", NumberRange.new(0, 360))
  soft(I[83], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[83], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.368, 0), NumberSequenceKeypoint.new(0.25, 1.38, 0.414), NumberSequenceKeypoint.new(0.6, 1.104, 0.276), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[83], "Speed", NumberRange.new(6.44, 15.64))
  I[83].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[83], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[83].Rate = 0
  I[83].Parent = I[82]
  I[84] = Instance.new("ParticleEmitter"); I[84].Name = "Ball"
  I[84]:SetAttribute("SimPath", "Snow2.Ball")
  soft(I[84], "Acceleration", Vector3.new(0, -45, 0))
  soft(I[84], "Brightness", 7)
  soft(I[84], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[84], "Drag", 1.5)
  soft(I[84], "Enabled", true)
  soft(I[84], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[84], "LightInfluence", 0)
  soft(I[84], "Rate", 0)
  soft(I[84], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[84], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.345, 0.138), NumberSequenceKeypoint.new(0.8, 0.276, 0.092), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[84], "Speed", NumberRange.new(11.04, 27.6))
  I[84].Texture = tex(assets, "sim:glow_falloff")
  soft(I[84], "ZOffset", 1)
  I[84].Rate = 0
  I[84].Parent = I[82]
  I[85] = Instance.new("Part"); I[85].Name = "Flakes2"
  I[85]:SetAttribute("SimPath", "Flakes2")
  soft(I[85], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[85], "Size", Vector3.new(0.828, 0.828, 0.828))
  soft(I[85], "Transparency", 1)
  soft(I[85], "Shape", Enum.PartType.Ball)
  I[85].Anchored = true; I[85].CanCollide = false; I[85].CanQuery = false; I[85].CanTouch = false; I[85].CastShadow = false
  I[85].Parent = folder
  I[86] = Instance.new("ParticleEmitter"); I[86].Name = "Flake"
  I[86]:SetAttribute("SimPath", "Flakes2.Flake")
  soft(I[86], "Acceleration", Vector3.new(0, -4, 0))
  soft(I[86], "Brightness", 6)
  soft(I[86], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[86], "Drag", 4.5)
  soft(I[86], "Enabled", true)
  soft(I[86], "Lifetime", NumberRange.new(0.9, 1.6))
  soft(I[86], "LightEmission", 0.4)
  soft(I[86], "LightInfluence", 0)
  soft(I[86], "Rate", 0)
  soft(I[86], "RotSpeed", NumberRange.new(-160, 160))
  soft(I[86], "Rotation", NumberRange.new(0, 360))
  soft(I[86], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[86], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.12, 0.69, 0.276), NumberSequenceKeypoint.new(0.75, 0.5175, 0.207), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[86], "Speed", NumberRange.new(6.9, 16.56))
  I[86].Texture = tex(assets, "sim:cc_flake")
  soft(I[86], "ZOffset", 2)
  I[86].Rate = 0
  I[86].Parent = I[85]
  I[87] = Instance.new("Part"); I[87].Name = "Pop2"
  I[87]:SetAttribute("SimPath", "Pop2")
  soft(I[87], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[87], "Size", Vector3.new(0.6624, 0.6624, 0.6624))
  soft(I[87], "Transparency", 1)
  soft(I[87], "Shape", Enum.PartType.Ball)
  I[87].Anchored = true; I[87].CanCollide = false; I[87].CanQuery = false; I[87].CanTouch = false; I[87].CastShadow = false
  I[87].Parent = folder
  I[88] = Instance.new("Attachment"); I[88].Name = "A"
  I[88]:SetAttribute("SimPath", "Pop2.A")
  soft(I[88], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[88].Parent = I[87]
  I[89] = Instance.new("ParticleEmitter"); I[89].Name = "Flash"
  I[89]:SetAttribute("SimPath", "Pop2.A.Flash")
  soft(I[89], "Brightness", 4)
  soft(I[89], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[89], "Enabled", true)
  soft(I[89], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[89], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[89], "FlipbookStartRandom", true)
  soft(I[89], "Lifetime", NumberRange.new(0.06, 0.06))
  soft(I[89], "LightEmission", 1)
  soft(I[89], "LightInfluence", 0)
  soft(I[89], "Rate", 0)
  soft(I[89], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.035, 0), NumberSequenceKeypoint.new(1, 1.863, 0)}))
  soft(I[89], "Speed", NumberRange.new(0, 0))
  I[89].Texture = tex(assets, "sim:impact_star4_2x2")
  soft(I[89], "ZOffset", 6)
  I[89].Rate = 0
  I[89].Parent = I[88]
  I[90] = Instance.new("ParticleEmitter"); I[90].Name = "Star"
  I[90]:SetAttribute("SimPath", "Pop2.A.Star")
  soft(I[90], "Brightness", 7)
  soft(I[90], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.45, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[90], "Enabled", true)
  soft(I[90], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[90], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[90], "FlipbookBlendFrames", false)
  soft(I[90], "Lifetime", NumberRange.new(0.34, 0.34))
  soft(I[90], "LightInfluence", 0)
  soft(I[90], "Rate", 0)
  soft(I[90], "Rotation", NumberRange.new(0, 360))
  soft(I[90], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.242, 0), NumberSequenceKeypoint.new(1, 3.105, 0)}))
  soft(I[90], "Speed", NumberRange.new(0, 0))
  I[90].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[90], "ZOffset", 3)
  I[90].Rate = 0
  I[90].Parent = I[88]
  I[91] = Instance.new("ParticleEmitter"); I[91].Name = "Dark"
  I[91]:SetAttribute("SimPath", "Pop2.A.Dark")
  soft(I[91], "Brightness", 3)
  soft(I[91], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.03, 0.09, 0.45)), ColorSequenceKeypoint.new(1, Color3.new(0.02, 0.04, 0.16))}))
  soft(I[91], "Enabled", true)
  soft(I[91], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[91], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[91], "FlipbookBlendFrames", false)
  soft(I[91], "Lifetime", NumberRange.new(0.28, 0.28))
  soft(I[91], "LightInfluence", 0)
  soft(I[91], "Rate", 0)
  soft(I[91], "Rotation", NumberRange.new(0, 360))
  soft(I[91], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.656, 0), NumberSequenceKeypoint.new(1, 3.6225, 0)}))
  soft(I[91], "Speed", NumberRange.new(0, 0))
  I[91].Texture = tex(assets, "sim:impact_burst_4x4")
  soft(I[91], "ZOffset", 0.5)
  I[91].Rate = 0
  I[91].Parent = I[88]
  I[92] = Instance.new("ParticleEmitter"); I[92].Name = "Needles"
  I[92]:SetAttribute("SimPath", "Pop2.Needles")
  soft(I[92], "Brightness", 4.5)
  soft(I[92], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.35, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[92], "Drag", 5)
  soft(I[92], "Enabled", true)
  soft(I[92], "Lifetime", NumberRange.new(0.2, 0.45))
  soft(I[92], "LightEmission", 0.5)
  soft(I[92], "LightInfluence", 0)
  soft(I[92], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[92], "Rate", 0)
  soft(I[92], "Rotation", NumberRange.new(90, 90))
  soft(I[92], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[92], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.25, 0), NumberSequenceKeypoint.new(0.25, 0.5175, 0.1863), NumberSequenceKeypoint.new(0.6, 0.3519, 0.25), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[92], "Speed", NumberRange.new(17.388, 34.776))
  soft(I[92], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.7, 0), NumberSequenceKeypoint.new(1, 1.7, 0)}))
  I[92].Texture = tex(assets, "sim:spark_needle")
  soft(I[92], "ZOffset", 2)
  I[92].Rate = 0
  I[92].Parent = I[87]
  I[93] = Instance.new("ParticleEmitter"); I[93].Name = "Slivers"
  I[93]:SetAttribute("SimPath", "Pop2.Slivers")
  soft(I[93], "Acceleration", Vector3.new(0, -38, 0))
  soft(I[93], "Brightness", 6)
  soft(I[93], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[93], "Drag", 2.4)
  soft(I[93], "Enabled", true)
  soft(I[93], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[93], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[93], "FlipbookStartRandom", true)
  soft(I[93], "Lifetime", NumberRange.new(0.45, 0.9))
  soft(I[93], "LightInfluence", 0)
  soft(I[93], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[93], "Rate", 0)
  soft(I[93], "Rotation", NumberRange.new(90, 90))
  soft(I[93], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[93], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1035, 0), NumberSequenceKeypoint.new(0.12, 0.3519, 0.1449), NumberSequenceKeypoint.new(0.7, 0.2898, 0.1035), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[93], "Speed", NumberRange.new(8.28, 21.528))
  I[93].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[93], "ZOffset", 2.5)
  I[93].Rate = 0
  I[93].Parent = I[87]
  I[94] = Instance.new("ParticleEmitter"); I[94].Name = "Mist"
  I[94]:SetAttribute("SimPath", "Pop2.Mist")
  soft(I[94], "Acceleration", Vector3.new(0, 2, 0))
  soft(I[94], "Brightness", 4)
  soft(I[94], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.3, 0.55, 0.95)), ColorSequenceKeypoint.new(1, Color3.new(0.12, 0.2, 0.5))}))
  soft(I[94], "Drag", 3)
  soft(I[94], "Enabled", true)
  soft(I[94], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[94], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[94], "FlipbookBlendFrames", false)
  soft(I[94], "Lifetime", NumberRange.new(0.7, 1.3))
  soft(I[94], "LightInfluence", 0.1)
  soft(I[94], "Rate", 0)
  soft(I[94], "RotSpeed", NumberRange.new(-40, 40))
  soft(I[94], "Rotation", NumberRange.new(0, 360))
  soft(I[94], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[94], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.3726, 0), NumberSequenceKeypoint.new(1, 1.242, 0.2898)}))
  soft(I[94], "Speed", NumberRange.new(2.484, 6.624))
  I[94].Texture = tex(assets, "sim:smoke_wisp_4x4")
  soft(I[94], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.45, 0), NumberSequenceKeypoint.new(0.5, 0.68, 0), NumberSequenceKeypoint.new(1, 1, 0)}))
  soft(I[94], "ZOffset", -1)
  I[94].Rate = 0
  I[94].Parent = I[87]
  I[95] = Instance.new("Part"); I[95].Name = "Pop2Sky"
  I[95]:SetAttribute("SimPath", "Pop2Sky")
  soft(I[95], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[95], "Size", Vector3.new(1, 1, 1))
  soft(I[95], "Transparency", 1)
  I[95].Anchored = true; I[95].CanCollide = false; I[95].CanQuery = false; I[95].CanTouch = false; I[95].CastShadow = false
  I[95].Parent = folder
  I[96] = Instance.new("Attachment"); I[96].Name = "A"
  I[96]:SetAttribute("SimPath", "Pop2Sky.A")
  soft(I[96], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[96].Parent = I[95]
  I[97] = Instance.new("ParticleEmitter"); I[97].Name = "Up"
  I[97]:SetAttribute("SimPath", "Pop2Sky.A.Up")
  soft(I[97], "Acceleration", Vector3.new(0, -60, 0))
  soft(I[97], "Brightness", 6)
  soft(I[97], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.3, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[97], "Drag", 1.6)
  soft(I[97], "Enabled", true)
  soft(I[97], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[97], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[97], "FlipbookStartRandom", true)
  soft(I[97], "Lifetime", NumberRange.new(0.6, 1.15))
  soft(I[97], "LightInfluence", 0)
  soft(I[97], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[97], "Rate", 0)
  soft(I[97], "Rotation", NumberRange.new(90, 90))
  soft(I[97], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.0828, 0), NumberSequenceKeypoint.new(0.15, 0.3105, 0.1242), NumberSequenceKeypoint.new(0.7, 0.2277, 0.0828), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[97], "Speed", NumberRange.new(14.076, 28.98))
  soft(I[97], "SpreadAngle", Vector2.new(42, 42))
  I[97].Texture = tex(assets, "sim:cc_splinter_2x2")
  soft(I[97], "ZOffset", 1)
  I[97].Rate = 0
  I[97].Parent = I[96]
  I[98] = Instance.new("ParticleEmitter"); I[98].Name = "Glitter"
  I[98]:SetAttribute("SimPath", "Pop2Sky.A.Glitter")
  soft(I[98], "Acceleration", Vector3.new(0, -26, 0))
  soft(I[98], "Brightness", 4)
  soft(I[98], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[98], "Drag", 1.6)
  soft(I[98], "Enabled", true)
  soft(I[98], "FlipbookFramerate", NumberRange.new(0, 0))
  soft(I[98], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid2x2)
  soft(I[98], "FlipbookStartRandom", true)
  soft(I[98], "Lifetime", NumberRange.new(0.7, 1.5))
  soft(I[98], "LightEmission", 1)
  soft(I[98], "LightInfluence", 0)
  soft(I[98], "Rate", 0)
  soft(I[98], "RotSpeed", NumberRange.new(-200, 200))
  soft(I[98], "Rotation", NumberRange.new(0, 360))
  soft(I[98], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1, 0), NumberSequenceKeypoint.new(0.2, 0.1449, 0.0518), NumberSequenceKeypoint.new(0.7, 0.0828, 0.0311), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[98], "Speed", NumberRange.new(5.796, 16.56))
  soft(I[98], "SpreadAngle", Vector2.new(70, 70))
  I[98].Texture = tex(assets, "sim:impact_star4_2x2")
  I[98].Rate = 0
  I[98].Parent = I[96]
  I[99] = Instance.new("Part"); I[99].Name = "Halo2"
  I[99]:SetAttribute("SimPath", "Halo2")
  soft(I[99], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[99], "Size", Vector3.new(1, 1, 1))
  soft(I[99], "Transparency", 1)
  I[99].Anchored = true; I[99].CanCollide = false; I[99].CanQuery = false; I[99].CanTouch = false; I[99].CastShadow = false
  I[99].Parent = folder
  I[100] = Instance.new("Attachment"); I[100].Name = "A"
  I[100]:SetAttribute("SimPath", "Halo2.A")
  soft(I[100], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[100].Parent = I[99]
  I[101] = Instance.new("ParticleEmitter"); I[101].Name = "Ring0"
  I[101]:SetAttribute("SimPath", "Halo2.A.Ring0")
  soft(I[101], "Brightness", 5)
  soft(I[101], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[101], "EmissionDirection", Enum.NormalId.Front)
  soft(I[101], "Enabled", true)
  soft(I[101], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[101], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[101], "FlipbookBlendFrames", false)
  soft(I[101], "Lifetime", NumberRange.new(0.4, 0.4))
  soft(I[101], "LightEmission", 0.2)
  soft(I[101], "LightInfluence", 0)
  soft(I[101], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[101], "Rate", 0)
  soft(I[101], "Rotation", NumberRange.new(0, 360))
  soft(I[101], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.6325, 0), NumberSequenceKeypoint.new(0.5, 2.6881, 0), NumberSequenceKeypoint.new(1, 3.1625, 0)}))
  soft(I[101], "Speed", NumberRange.new(0.01, 0.01))
  I[101].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[101], "ZOffset", 0.5)
  I[101].Rate = 0
  I[101].Parent = I[100]
  I[102] = Instance.new("ParticleEmitter"); I[102].Name = "Ring1"
  I[102]:SetAttribute("SimPath", "Halo2.A.Ring1")
  soft(I[102], "Brightness", 5)
  soft(I[102], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.15, Color3.new(0.16, 0.68, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[102], "EmissionDirection", Enum.NormalId.Front)
  soft(I[102], "Enabled", true)
  soft(I[102], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[102], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[102], "FlipbookBlendFrames", false)
  soft(I[102], "Lifetime", NumberRange.new(0.45, 0.45))
  soft(I[102], "LightEmission", 0.2)
  soft(I[102], "LightInfluence", 0)
  soft(I[102], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[102], "Rate", 0)
  soft(I[102], "Rotation", NumberRange.new(0, 360))
  soft(I[102], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.9775, 0), NumberSequenceKeypoint.new(0.5, 4.1544, 0), NumberSequenceKeypoint.new(1, 4.8875, 0)}))
  soft(I[102], "Speed", NumberRange.new(0.01, 0.01))
  I[102].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[102], "ZOffset", 0.5)
  I[102].Rate = 0
  I[102].Parent = I[100]
  I[103] = Instance.new("Part"); I[103].Name = "Stamp2"
  I[103]:SetAttribute("SimPath", "Stamp2")
  soft(I[103], "CFrame", CFrame.new(0.5, 0.5, -0.4, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[103], "Size", Vector3.new(0.66, 0.66, 0.66))
  soft(I[103], "Transparency", 1)
  soft(I[103], "Shape", Enum.PartType.Ball)
  I[103].Anchored = true; I[103].CanCollide = false; I[103].CanQuery = false; I[103].CanTouch = false; I[103].CastShadow = false
  I[103].Parent = folder
  I[104] = Instance.new("ParticleEmitter"); I[104].Name = "Puff"
  I[104]:SetAttribute("SimPath", "Stamp2.Puff")
  soft(I[104], "Acceleration", Vector3.new(0, 1.8, 0))
  soft(I[104], "Brightness", 4.5)
  soft(I[104], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.74, 0.9, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.3, 0.6, 1))}))
  soft(I[104], "Drag", 4)
  soft(I[104], "Enabled", true)
  soft(I[104], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[104], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[104], "FlipbookBlendFrames", false)
  soft(I[104], "Lifetime", NumberRange.new(0.54, 0.96))
  soft(I[104], "LightInfluence", 0)
  soft(I[104], "Rate", 0)
  soft(I[104], "RotSpeed", NumberRange.new(-70, 70))
  soft(I[104], "Rotation", NumberRange.new(0, 360))
  soft(I[104], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[104], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.22, 0), NumberSequenceKeypoint.new(0.25, 0.825, 0.2475), NumberSequenceKeypoint.new(0.6, 0.66, 0.165), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[104], "Speed", NumberRange.new(3.85, 9.35))
  I[104].Texture = tex(assets, "sim:smoke_cel_4x4")
  soft(I[104], "Transparency", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.7, 0.05, 0), NumberSequenceKeypoint.new(1, 0.4, 0)}))
  I[104].Rate = 0
  I[104].Parent = I[103]
  I[105] = Instance.new("ParticleEmitter"); I[105].Name = "Ball"
  I[105]:SetAttribute("SimPath", "Stamp2.Ball")
  soft(I[105], "Acceleration", Vector3.new(0, -45, 0))
  soft(I[105], "Brightness", 7)
  soft(I[105], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[105], "Drag", 1.5)
  soft(I[105], "Enabled", true)
  soft(I[105], "Lifetime", NumberRange.new(0.5, 0.9))
  soft(I[105], "LightInfluence", 0)
  soft(I[105], "Rate", 0)
  soft(I[105], "Shape", Enum.ParticleEmitterShape.Sphere)
  soft(I[105], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.2063, 0.0825), NumberSequenceKeypoint.new(0.8, 0.165, 0.055), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[105], "Speed", NumberRange.new(6.6, 16.5))
  I[105].Texture = tex(assets, "sim:glow_falloff")
  soft(I[105], "ZOffset", 1)
  I[105].Rate = 0
  I[105].Parent = I[103]
  I[106] = Instance.new("Part"); I[106].Name = "Ring2"
  I[106]:SetAttribute("SimPath", "Ring2")
  soft(I[106], "CFrame", CFrame.new(0.5, 0.45, -0.3, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[106], "Size", Vector3.new(1.32, 0.1, 1.32))
  soft(I[106], "Transparency", 1)
  I[106].Anchored = true; I[106].CanCollide = false; I[106].CanQuery = false; I[106].CanTouch = false; I[106].CastShadow = false
  I[106].Parent = folder
  I[107] = Instance.new("Attachment"); I[107].Name = "A"
  I[107]:SetAttribute("SimPath", "Ring2.A")
  soft(I[107], "CFrame", CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  I[107].Parent = I[106]
  I[108] = Instance.new("ParticleEmitter"); I[108].Name = "Ring0"
  I[108]:SetAttribute("SimPath", "Ring2.A.Ring0")
  soft(I[108], "Brightness", 5)
  soft(I[108], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.12, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.05, 0.3, 1))}))
  soft(I[108], "Enabled", true)
  soft(I[108], "FlipbookLayout", Enum.ParticleFlipbookLayout.Grid4x4)
  soft(I[108], "FlipbookMode", Enum.ParticleFlipbookMode.OneShot)
  soft(I[108], "FlipbookBlendFrames", false)
  soft(I[108], "Lifetime", NumberRange.new(0.42, 0.42))
  soft(I[108], "LightEmission", 0.2)
  soft(I[108], "LightInfluence", 0)
  soft(I[108], "Orientation", Enum.ParticleOrientation.VelocityPerpendicular)
  soft(I[108], "Rate", 0)
  soft(I[108], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.1, 0), NumberSequenceKeypoint.new(1, 5.5, 0)}))
  soft(I[108], "Speed", NumberRange.new(0.01, 0.01))
  I[108].Texture = tex(assets, "sim:ring_paint_4x4")
  soft(I[108], "ZOffset", 0.3)
  I[108].Rate = 0
  I[108].Parent = I[107]
  I[109] = Instance.new("ParticleEmitter"); I[109].Name = "Race"
  I[109]:SetAttribute("SimPath", "Ring2.Race")
  soft(I[109], "Brightness", 4)
  soft(I[109], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(0.4, Color3.new(0.68, 0.93, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.16, 0.68, 1))}))
  soft(I[109], "Drag", 5)
  soft(I[109], "Enabled", true)
  soft(I[109], "Lifetime", NumberRange.new(0.22, 0.46))
  soft(I[109], "LightEmission", 0.6)
  soft(I[109], "LightInfluence", 0)
  soft(I[109], "Orientation", Enum.ParticleOrientation.VelocityParallel)
  soft(I[109], "Rate", 0)
  soft(I[109], "Rotation", NumberRange.new(90, 90))
  soft(I[109], "Shape", Enum.ParticleEmitterShape.Cylinder)
  soft(I[109], "ShapeStyle", Enum.ParticleEmitterShapeStyle.Surface)
  soft(I[109], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0.704, 0.264), NumberSequenceKeypoint.new(0.5, 0.528, 0.176), NumberSequenceKeypoint.new(1, 0.05, 0)}))
  soft(I[109], "Speed", NumberRange.new(13.2, 29.04))
  soft(I[109], "Squash", NumberSequence.new({NumberSequenceKeypoint.new(0, 1.2, 0), NumberSequenceKeypoint.new(1, 1.5, 0)}))
  I[109].Texture = tex(assets, "sim:spark_needle")
  I[109].Rate = 0
  I[109].Parent = I[106]
  I[110] = Instance.new("Part"); I[110].Name = "Lamp2"
  I[110]:SetAttribute("SimPath", "Lamp2")
  soft(I[110], "CFrame", CFrame.new(0, 4.7, -0.55, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[110], "Size", Vector3.new(1, 1, 1))
  soft(I[110], "Transparency", 1)
  I[110].Anchored = true; I[110].CanCollide = false; I[110].CanQuery = false; I[110].CanTouch = false; I[110].CastShadow = false
  I[110].Parent = folder
  I[111] = Instance.new("PointLight"); I[111].Name = "L"
  I[111]:SetAttribute("SimPath", "Lamp2.L")
  soft(I[111], "Brightness", 0)
  soft(I[111], "Color", Color3.new(0.45, 0.8, 1))
  soft(I[111], "Enabled", true)
  soft(I[111], "Range", 14)
  I[111].Parent = I[110]
  I[112] = meshPart(assets, "sim:plane"); I[112].Name = "Floor0"
  I[112]:SetAttribute("SimPath", "Floor0")
  soft(I[112], "CFrame", CFrame.new(0, 0.22, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[112], "Size", Vector3.new(1.08, 0.05, 1.08))
  soft(I[112], "Color", Color3.new(1, 1, 1))
  soft(I[112], "Material", Enum.Material.SmoothPlastic)
  soft(I[112], "Transparency", 1)
  pcall(function() I[112].DoubleSided = true end)
  I[112].Anchored = true; I[112].CanCollide = false; I[112].CanQuery = false; I[112].CanTouch = false; I[112].CastShadow = false
  I[112].Parent = folder
  I[113] = Instance.new("SurfaceAppearance"); I[113].Name = "Look"
  I[113]:SetAttribute("SimPath", "Floor0.Look")
  soft(I[113], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[113], "Color", Color3.new(0.16, 0.68, 1))
  I[113].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[113], tex(assets, "sim:cc_frost__em"))
  soft(I[113], "EmissiveStrength", 1.6)
  soft(I[113], "EmissiveTint", Color3.new(0.16, 0.68, 1))
  I[113].Parent = I[112]
  I[114] = meshPart(assets, "sim:plane"); I[114].Name = "Floor1"
  I[114]:SetAttribute("SimPath", "Floor1")
  soft(I[114], "CFrame", CFrame.new(0, 0.245, 0, 0.3907, 0, 0.9205, 0, 1, 0, -0.9205, 0, 0.3907))
  soft(I[114], "Size", Vector3.new(0.7992, 0.05, 0.7992))
  soft(I[114], "Color", Color3.new(1, 1, 1))
  soft(I[114], "Material", Enum.Material.SmoothPlastic)
  soft(I[114], "Transparency", 1)
  pcall(function() I[114].DoubleSided = true end)
  I[114].Anchored = true; I[114].CanCollide = false; I[114].CanQuery = false; I[114].CanTouch = false; I[114].CastShadow = false
  I[114].Parent = folder
  I[115] = Instance.new("SurfaceAppearance"); I[115].Name = "Look"
  I[115]:SetAttribute("SimPath", "Floor1.Look")
  soft(I[115], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[115], "Color", Color3.new(0.68, 0.93, 1))
  I[115].ColorMap = tex(assets, "sim:cc_frost")
  emissiveMask(I[115], tex(assets, "sim:cc_frost__em"))
  soft(I[115], "EmissiveStrength", 2.1)
  soft(I[115], "EmissiveTint", Color3.new(0.68, 0.93, 1))
  I[115].Parent = I[114]
  I[116] = meshPart(assets, "sim:plane"); I[116].Name = "Floor2"
  I[116]:SetAttribute("SimPath", "Floor2")
  soft(I[116], "CFrame", CFrame.new(0, 0.27, 0, -0.6947, 0, 0.7193, 0, 1, 0, -0.7193, 0, -0.6947))
  soft(I[116], "Size", Vector3.new(1.242, 0.05, 1.242))
  soft(I[116], "Color", Color3.new(1, 1, 1))
  soft(I[116], "Material", Enum.Material.SmoothPlastic)
  soft(I[116], "Transparency", 1)
  pcall(function() I[116].DoubleSided = true end)
  I[116].Anchored = true; I[116].CanCollide = false; I[116].CanQuery = false; I[116].CanTouch = false; I[116].CastShadow = false
  I[116].Parent = folder
  I[117] = Instance.new("SurfaceAppearance"); I[117].Name = "Look"
  I[117]:SetAttribute("SimPath", "Floor2.Look")
  soft(I[117], "AlphaMode", Enum.AlphaMode.Transparency)
  soft(I[117], "Color", Color3.new(0.05, 0.3, 1))
  I[117].ColorMap = tex(assets, "sim:glow_falloff")
  emissiveMask(I[117], tex(assets, "sim:glow_falloff__em"))
  soft(I[117], "EmissiveStrength", 1.5)
  soft(I[117], "EmissiveTint", Color3.new(0.05, 0.3, 1))
  I[117].Parent = I[116]
  I[118] = Instance.new("Part"); I[118].Name = "Snow"
  I[118]:SetAttribute("SimPath", "Snow")
  soft(I[118], "CFrame", CFrame.new(0, 6.6, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1))
  soft(I[118], "Size", Vector3.new(6, 0.4, 6))
  soft(I[118], "Transparency", 1)
  I[118].Anchored = true; I[118].CanCollide = false; I[118].CanQuery = false; I[118].CanTouch = false; I[118].CastShadow = false
  I[118].Parent = folder
  I[119] = Instance.new("ParticleEmitter"); I[119].Name = "Snow"
  I[119]:SetAttribute("SimPath", "Snow.Snow")
  soft(I[119], "Acceleration", Vector3.new(1.5, -1, 0))
  soft(I[119], "Brightness", 6)
  soft(I[119], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[119], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[119], "Enabled", true)
  soft(I[119], "Lifetime", NumberRange.new(1, 1.7))
  soft(I[119], "LightEmission", 0.6)
  soft(I[119], "LightInfluence", 0)
  soft(I[119], "Rate", 0)
  soft(I[119], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.15, 0.18, 0.07), NumberSequenceKeypoint.new(0.8, 0.14, 0.05), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[119], "Speed", NumberRange.new(3, 7))
  soft(I[119], "SpreadAngle", Vector2.new(25, 25))
  I[119].Texture = tex(assets, "sim:glow_soft")
  I[119].Rate = 0
  I[119].Parent = I[118]
  I[120] = Instance.new("ParticleEmitter"); I[120].Name = "Flakes"
  I[120]:SetAttribute("SimPath", "Snow.Flakes")
  soft(I[120], "Brightness", 6)
  soft(I[120], "Color", ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.68, 0.93, 1))}))
  soft(I[120], "EmissionDirection", Enum.NormalId.Bottom)
  soft(I[120], "Enabled", true)
  soft(I[120], "Lifetime", NumberRange.new(1, 1.6))
  soft(I[120], "LightEmission", 0.6)
  soft(I[120], "LightInfluence", 0)
  soft(I[120], "Rate", 0)
  soft(I[120], "RotSpeed", NumberRange.new(-90, 90))
  soft(I[120], "Rotation", NumberRange.new(0, 360))
  soft(I[120], "Size", NumberSequence.new({NumberSequenceKeypoint.new(0, 0, 0), NumberSequenceKeypoint.new(0.2, 0.375, 0.15), NumberSequenceKeypoint.new(0.8, 0.3, 0.1), NumberSequenceKeypoint.new(1, 0, 0)}))
  soft(I[120], "Speed", NumberRange.new(3, 6))
  soft(I[120], "SpreadAngle", Vector2.new(30, 30))
  I[120].Texture = tex(assets, "sim:cc_flake")
  I[120].Rate = 0
  I[120].Parent = I[118]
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
  if h.screen ~= false then local cam = workspace.CurrentCamera; cam.CameraType = Enum.CameraType.Scriptable; cam.CFrame = (h.origin or CFrame.new()) * CFrame.lookAt(Vector3.new(5.6, 5.4, -10.6), Vector3.new(0, 3, 0)); cam.FieldOfView = 52 end
  task.delay(0.2222, function() local x = find(h, "Pull0.Pull"); if not x then return end; x.Rate = 45 end)
  task.delay(0.2222, function() local x = find(h, "Pull0.Pull"); if not x then return end; x.Enabled = true task.delay(0.16, function() local x = find(h, "Pull0.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.4622, function() local x = find(h, "Star0.A.S0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4622, function() local x = find(h, "Star0.A.S1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4622, function() local x = find(h, "Star0.A.S2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4622, function() local x = find(h, "Snow0.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4622, function() local x = find(h, "Snow0.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4622, function() local x = find(h, "Pop0.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4622, function() local x = find(h, "Pop0.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4622, function() local x = find(h, "Pop0.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4622, function() local x = find(h, "Pop0.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4622, function() local x = find(h, "Pop0Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4622, function() local x = find(h, "Lamp0.L"); if not x then return end; x.Brightness = 0.9 end)
  task.delay(0.4622, function() local x = find(h, "Floor0"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.4622, function() local x = find(h, "Floor0"); TweenService:Create(x, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(9, 0.05, 9)}):Play() end)
  task.delay(0.4622, function() local x = find(h, "Floor1"); if not x then return end; x.Transparency = 0.05 end)
  task.delay(0.4622, function() local x = find(h, "Floor1"); TweenService:Create(x, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(6.66, 0.05, 6.66)}):Play() end)
  task.delay(0.4622, function() local x = find(h, "Floor2"); if not x then return end; x.Transparency = 0.3 end)
  task.delay(0.4622, function() local x = find(h, "Floor2"); TweenService:Create(x, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, 0, false), {Size = Vector3.new(10.35, 0.05, 10.35)}):Play() end)
  task.delay(0.4822, function() local x = find(h, "Flakes0.Flake"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4822, function() local x = find(h, "Halo0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4922, function() local x = find(h, "Pop0Sky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4922, function() local x = find(h, "Stamp0.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4922, function() local x = find(h, "Stamp0.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4922, function() local x = find(h, "Ring0.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.4922, function() local x = find(h, "Ring0.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.5222, function() local x = find(h, "Lamp0.L"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(0.5622, function() local x = find(h, "Halo0.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(0.5622, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Rate = 20 end)
  task.delay(0.5622, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = true task.delay(2.2, function() local x = find(h, "Snow.Snow"); if not x then return end; x.Enabled = false end) end)
  task.delay(0.5622, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Rate = 5 end)
  task.delay(0.5622, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = true task.delay(2.2, function() local x = find(h, "Snow.Flakes"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.0889, function() local x = find(h, "Pull1.Pull"); if not x then return end; x.Rate = 45 end)
  task.delay(1.0889, function() local x = find(h, "Pull1.Pull"); if not x then return end; x.Enabled = true task.delay(0.16, function() local x = find(h, "Pull1.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(1.3289, function() local x = find(h, "Star1.A.S0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3289, function() local x = find(h, "Star1.A.S1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3289, function() local x = find(h, "Star1.A.S2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3289, function() local x = find(h, "Snow1.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3289, function() local x = find(h, "Snow1.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3289, function() local x = find(h, "Pop1.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3289, function() local x = find(h, "Pop1.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3289, function() local x = find(h, "Pop1.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3289, function() local x = find(h, "Pop1.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3289, function() local x = find(h, "Pop1Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3289, function() local x = find(h, "Lamp1.L"); if not x then return end; x.Brightness = 0.9 end)
  task.delay(1.3489, function() local x = find(h, "Flakes1.Flake"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3489, function() local x = find(h, "Halo1.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3589, function() local x = find(h, "Pop1Sky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3589, function() local x = find(h, "Stamp1.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3589, function() local x = find(h, "Stamp1.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3589, function() local x = find(h, "Ring1.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3589, function() local x = find(h, "Ring1.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.3889, function() local x = find(h, "Lamp1.L"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(1.4289, function() local x = find(h, "Halo1.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(1.9556, function() local x = find(h, "Pull2.Pull"); if not x then return end; x.Rate = 45 end)
  task.delay(1.9556, function() local x = find(h, "Pull2.Pull"); if not x then return end; x.Enabled = true task.delay(0.16, function() local x = find(h, "Pull2.Pull"); if not x then return end; x.Enabled = false end) end)
  task.delay(2.1956, function() local x = find(h, "Star2.A.S0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1956, function() local x = find(h, "Star2.A.S1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1956, function() local x = find(h, "Star2.A.S2"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1956, function() local x = find(h, "Snow2.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1956, function() local x = find(h, "Snow2.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(8) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1956, function() local x = find(h, "Pop2.A.Flash"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1956, function() local x = find(h, "Pop2.A.Star"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1956, function() local x = find(h, "Pop2.Needles"); if x then if x:IsA("ParticleEmitter") then x:Emit(12) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1956, function() local x = find(h, "Pop2.Slivers"); if x then if x:IsA("ParticleEmitter") then x:Emit(6) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1956, function() local x = find(h, "Pop2Sky.A.Up"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.1956, function() local x = find(h, "Lamp2.L"); if not x then return end; x.Brightness = 0.9 end)
  task.delay(2.2156, function() local x = find(h, "Flakes2.Flake"); if x then if x:IsA("ParticleEmitter") then x:Emit(15) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2156, function() local x = find(h, "Halo2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2256, function() local x = find(h, "Pop2Sky.A.Glitter"); if x then if x:IsA("ParticleEmitter") then x:Emit(10) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2256, function() local x = find(h, "Stamp2.Puff"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2256, function() local x = find(h, "Stamp2.Ball"); if x then if x:IsA("ParticleEmitter") then x:Emit(7) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2256, function() local x = find(h, "Ring2.A.Ring0"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2256, function() local x = find(h, "Ring2.Race"); if x then if x:IsA("ParticleEmitter") then x:Emit(9) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.2556, function() local x = find(h, "Lamp2.L"); TweenService:Create(x, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Brightness = 0}):Play() end)
  task.delay(2.2956, function() local x = find(h, "Halo2.A.Ring1"); if x then if x:IsA("ParticleEmitter") then x:Emit(1) else for _, d in x:GetDescendants() do if d:IsA("ParticleEmitter") then d:Emit(d:GetAttribute("EmitCount") or 1) end end end end end)
  task.delay(2.7000, function() local x = find(h, "Floor0"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.7000, function() local x = find(h, "Floor1"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(2.7000, function() local x = find(h, "Floor2"); TweenService:Create(x, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false), {Transparency = 1}):Play() end)
  task.delay(3.50 + 1, function() h.folder:Destroy(); for _, d in h.lighting do d:Destroy() end; if h.restoreStage then h.restoreStage() end end)
end
return M